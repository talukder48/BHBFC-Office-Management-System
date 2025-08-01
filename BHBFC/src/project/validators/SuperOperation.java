package project.validators;
/*Optimization Done*/
import java.io.File;
import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.Map;
import net.sf.jasperreports.engine.JasperRunManager;
import project.Common.Infos.CommonInfo;
import project.Common.Interface.*;
import project.Common.Model.ServiceUrl;
import project.Common.Service.*;
import project.Utilities.AESEncrypt;
import project.Utilities.DBUtils;
import project.api.Service.MailService;
import project.api.Service.PostScheduller;

public class SuperOperation {
	Map<String, String> ResultMap = new HashMap<String, String>();
	BhbfcService bhbfcService=new BhbfcServiceImp();
	FetchData  FetchDataImp=new FetchDataImp();
	ServiceProperties servicePropertiesImp=new ServicePropertiesImp();
	DataSourceInf dataSourceInf=new DataSourceInfImp();
	private static String secretKey = "DarkHorse";

	public SuperOperation() {
		ResultMap.clear();
	}

	public Map<String, String> CreateUser(Map DataMap) throws Exception {
		ResultMap.put("ERROR_MSG", "");
		DBUtils ob = new DBUtils();
		String UserId = DataMap.get("UserRole").toString() + DataMap.get("branch_code").toString();
		String sql = "INSERT INTO PRMS_USER (USER_ID ,USER_NAME,USER_PASSWORD,USER_BRANCH,USER_ROLE,ENTD_BY)  VALUES(?,?,?,?,?,?) ";
		Connection con = ob.GetConnection();
		PreparedStatement stmt = null;
		try {
			stmt = con.prepareStatement(sql);
			stmt.setString(1, UserId);
			stmt.setString(2, DataMap.get("Branch_name").toString());
			stmt.setString(3, AESEncrypt.encrypt(DataMap.get("Password").toString(), secretKey));
			stmt.setString(4, DataMap.get("branch_code").toString());
			stmt.setString(5, DataMap.get("UserRole").toString());
			stmt.setString(6, "BHBFC");
			int res = stmt.executeUpdate();
			if (res == 1) {
				ResultMap.put("SUCCESS", " User Id : " + UserId + "\n Data Sucessfully Updated");
			} else {
				ResultMap.put("ERROR_MSG", "Data Not Updated");
			}
		} catch (SQLException e) {
			e.printStackTrace();
		} finally {
			try {
				con.close();
				stmt.close();
			} catch (SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
		}
		return ResultMap;
	}

	public Map<String, String> InitProcess(Map DataMap) throws Exception {
		DBUtils ob = new DBUtils();
		Connection con = null;
		CallableStatement cstmt = null;
		ResultMap.put("ERROR_MSG", "");
		try {
			con = ob.GetConnection();
			cstmt = con.prepareCall("CALL PKG_PRMS.SP_INIT_VALUES(?)");
			cstmt.registerOutParameter(1, java.sql.Types.VARCHAR);
			cstmt.execute();
			String msg = cstmt.getString(1);
			if (msg.equalsIgnoreCase("EXPIRED")) {
				ResultMap.put("ERROR_MSG", "Can't Initialize! \n Date Expired!!");
			} else if (msg.equalsIgnoreCase("SUCCESS")) {
				ResultMap.put("SUCCESS", "Initialization Successfully Completed!");
			} else
				ResultMap.put("ERROR_MSG", "");
		} catch (SQLException e) {
			e.printStackTrace();
		} finally {
			try {
				con.close();
				cstmt.close();
			} catch (SQLException e) {
				e.printStackTrace();
			}
		}
		return ResultMap;
	}

	public Map<String, String> RunProcess(Map DataMap) throws Exception {
		DBUtils ob = new DBUtils();
		Connection con = null;
		CallableStatement cstmt = null;
		ResultMap.put("ERROR_MSG", "");
		try {

			con = ob.GetConnection();
			cstmt = con.prepareCall("CALL PKG_PRMS.SP_SALARY_CALCULATION_NEW(?,?,?,?)");
			cstmt.setInt(1, 1);
			cstmt.setString(2, DataMap.get("User_Id").toString());
			cstmt.setString(3, DataMap.get("SalaryCode").toString());
			cstmt.registerOutParameter(4, java.sql.Types.VARCHAR);
			cstmt.execute();
			String error = cstmt.getString(4);
			if (error != null) {
				ResultMap.put("ERROR_MSG", "Error in  RunProcess!");
			} else
				ResultMap.put("SUCCESS", "Salary Process Successfully Completed!");
		} catch (SQLException e) {
			e.printStackTrace();
		} finally {
			try {
				con.close();
				cstmt.close();
			} catch (SQLException e) {
				e.printStackTrace();
			}
		}
		return ResultMap;
	}

	public Map<String, String> FractionSalaryMathod(Map DataMap) throws Exception {
		DBUtils ob = new DBUtils();
		Connection con = null;
		CallableStatement cstmt = null;
		ResultMap.put("ERROR_MSG", "");
		try {

			con = ob.GetConnection();
			cstmt = con.prepareCall("CALL PKG_PRMS.sp_fraction_salary_calculation(?,?,?,?,?,?,?)");
			cstmt.setInt(1, 1);
			cstmt.setString(2, DataMap.get("EmployeeId").toString());
			cstmt.setString(3, DataMap.get("NoOfDay").toString());
			cstmt.setString(4, DataMap.get("TotalDays").toString());
			cstmt.setString(5, DataMap.get("SalaryType").toString());
			cstmt.setString(6, DataMap.get("User_Id").toString());
			cstmt.registerOutParameter(7, java.sql.Types.VARCHAR);
			cstmt.execute();
			String error = cstmt.getString(7);
			if (error != null) {
				ResultMap.put("ERROR_MSG", "Error in  FractionSalaryMathod!");
			} else if (DataMap.get("SalaryType").toString().equalsIgnoreCase("C")) {
				ResultMap.put("SUCCESS", "Fraction Salary  Canceled  ! " + " -" + DataMap.get("EmployeeId").toString());
			} else {
				ResultMap.put("SUCCESS",
						"Fraction Salary  Successfully Completed ! " + " -" + DataMap.get("EmployeeId").toString());
			}

		} catch (SQLException e) {
			e.printStackTrace();
		} finally {
			try {
				con.close();
				cstmt.close();
			} catch (SQLException e) {
				e.printStackTrace();
			}
		}
		return ResultMap;
	}

	public Map<String, String> SalaryDataBackup(Map DataMap) throws Exception {
		DBUtils ob = new DBUtils();
		Connection con = null;
		CallableStatement cstmt = null;
		ResultMap.put("ERROR_MSG", "");
		try {
			con = ob.GetConnection();
			cstmt = con.prepareCall("CALL PKG_PRMS.sp_data_backup(?,?,?)");
			cstmt.setInt(1, 1);
			cstmt.setString(2, DataMap.get("EffectiveDate").toString());
			cstmt.registerOutParameter(3, java.sql.Types.VARCHAR);
			cstmt.execute();
			String error = cstmt.getString(3);
			if (error != null) {
				ResultMap.put("ERROR_MSG", "Error in  SalaryDataBackup!");
			} else
				ResultMap.put("SUCCESS", "Data-Backup Process Successfully Completed!");
		} catch (SQLException e) {
			e.printStackTrace();
		} finally {
			try {
				con.close();
				cstmt.close();
			} catch (SQLException e) {
				e.printStackTrace();
			}
		}
		return ResultMap;
	}

	public Map<String, String> BonusProcess(Map DataMap) throws Exception {
		DBUtils ob = new DBUtils();
		Connection con = null;
		CallableStatement cstmt = null;
		ResultMap.put("ERROR_MSG", "");
		try {
			con = ob.GetConnection();
			cstmt = con.prepareCall("CALL PKG_PRMS.SP_BONUS_CAL(?,?,?,?,?,?,?,?)");
			cstmt.setInt(1, 1);
			cstmt.setString(2, DataMap.get("User_Id").toString());
			cstmt.setString(3, DataMap.get("Year").toString());
			cstmt.setString(4, DataMap.get("MonthCode").toString());
			cstmt.setString(5, DataMap.get("bonusType").toString());
			cstmt.setString(6, DataMap.get("bonusPct").toString());
			cstmt.setString(7, DataMap.get("orderNo").toString());
			cstmt.registerOutParameter(8, java.sql.Types.VARCHAR);
			cstmt.execute();
			String error = cstmt.getString(8);
			if (error != null) {
				ResultMap.put("ERROR_MSG", "Error in  Bonus Process!\n" + error);
			} else
				ResultMap.put("SUCCESS", "Bonus/Incentive Process Successfully Completed!");
		} catch (SQLException e) {
			e.printStackTrace();
		} finally {
			try {
				con.close();
				cstmt.close();
			} catch (SQLException e) {
				e.printStackTrace();
			}
		}
		return ResultMap;
	}

	public Map<String, String> PensionProcess(Map DataMap) throws Exception {
		DBUtils ob = new DBUtils();
		Connection con = null;
		CallableStatement cstmt = null;
		ResultMap.put("ERROR_MSG", "");
		try {

			con = ob.GetConnection();
			cstmt = con.prepareCall("CALL pkg_pension.sp_PensionCalculation_new(?,?,?,?)");
			cstmt.setInt(1, 1);
			cstmt.setString(2, DataMap.get("User_Id").toString());
			cstmt.setString(3, DataMap.get("SalaryCode").toString());
			cstmt.registerOutParameter(4, java.sql.Types.VARCHAR);
			cstmt.execute();
			String error = cstmt.getString(4);
			if (error != null) {
				ResultMap.put("ERROR_MSG", "Error in  PensionProcess!");
			} else
				ResultMap.put("SUCCESS", "Pension Calculation Process Successfully Completed!");
		} catch (SQLException e) {
			e.printStackTrace();
		} finally {
			try {
				con.close();
				cstmt.close();
			} catch (SQLException e) {
				e.printStackTrace();
			}
		}
		return ResultMap;
	}

	public Map<String, String> PensionDataBackup(Map DataMap) throws Exception {
		DBUtils ob = new DBUtils();
		Connection con = null;
		CallableStatement cstmt = null;
		ResultMap.put("ERROR_MSG", "");
		try {
			con = ob.GetConnection();
			cstmt = con.prepareCall("CALL pkg_pension.sp_pension_data_backup(?,?)");
			cstmt.setString(1, DataMap.get("asonDate").toString());
			cstmt.registerOutParameter(2, java.sql.Types.VARCHAR);
			cstmt.execute();
			String error = cstmt.getString(2);
			if (error != null) {
				ResultMap.put("ERROR_MSG", "Error in  Pension BackUp Process! " + error);
			} else
				ResultMap.put("SUCCESS", "Pension Data Backup Process Successfully Completed!");

		} catch (SQLException e) {
			e.printStackTrace();
		} finally {
			try {
				con.close();
				cstmt.close();
			} catch (SQLException e) {
				e.printStackTrace();
			}
		}
		return ResultMap;
	}

	public Map<String, String> PostScheduller(Map DataMap) throws Exception {
		String Status;
		ResultMap.put("ERROR_MSG", "");
		try {
			if (DataMap.get("SchedulerStatus").equals("Start")) {
				Status = PostScheduller.startScheduller();
				if (Status.equalsIgnoreCase("S")) {
					ResultMap.put("SUCCESS", "Scheduller Started Now !!");
				} else {
					ResultMap.put("SUCCESS", "Scheduller Already Running Now !!");
				}

			} else {
				Status = PostScheduller.endScheduller();
				if (Status.equalsIgnoreCase("E")) {
					ResultMap.put("SUCCESS", "Scheduller Stopped Now !!");
				} else {
					ResultMap.put("SUCCESS", "Scheduller Already Stopped !!");
				}

			}

		} catch (Exception e) {
			ResultMap.put("ERROR_MSG", "PostScheduller" + e.getMessage());
			e.printStackTrace();
		}
		return ResultMap;
	}

	public Map<String, String> InitPensionProcess(Map DataMap) throws Exception {
		DBUtils ob = new DBUtils();
		Connection con = null;
		CallableStatement cstmt = null;
		ResultMap.put("ERROR_MSG", "");
		try {
			con = ob.GetConnection();
			cstmt = con.prepareCall("CALL pkg_pension.SP_INIT_VALUES(?)");
			cstmt.registerOutParameter(1, java.sql.Types.VARCHAR);
			cstmt.execute();
			String msg = cstmt.getString(1);
			if (msg.equalsIgnoreCase("EXPIRED")) {
				ResultMap.put("ERROR_MSG", "Can't Initialize! \n Date Expired!!");
			} else if (msg.equalsIgnoreCase("SUCCESS")) {
				ResultMap.put("SUCCESS", "Initialization Successfully Completed!");
			} else
				ResultMap.put("ERROR_MSG", "");
		} catch (SQLException e) {
			e.printStackTrace();
		} finally {
			try {
				con.close();
				cstmt.close();
			} catch (SQLException e) {
				e.printStackTrace();
			}
		}
		return ResultMap;
	}

	public Map<String, String> PaySlipSend(Map DataMap) throws Exception {
		ServiceUrl ServiceUrl =servicePropertiesImp.GetAPIproperties();
		Map<String, String> TokenRequest = new HashMap<String, String>();
		Map<String, String> DataRequest = new HashMap<String, String>();
		Map<String, String> ResponseMap = new HashMap<String, String>();		
		TokenRequest.put("email", ServiceUrl.getUserId());
		TokenRequest.put("password", ServiceUrl.getPassword());		
		ResponseMap=bhbfcService.GetRequestToken(TokenRequest, ServiceUrl.getTokenUrl());		
		DataRequest.put("year", DataMap.get("Year").toString());
		DataRequest.put("month", DataMap.get("MonthCode").toString());
		ResponseMap=bhbfcService.MakeApiCall(DataRequest, ServiceUrl.getBulkPayslipUrl(),"Bearer "+ResponseMap.get("accessToken").toString());			
		ResultMap.put("SUCCESS", "Bulk Email Sucessfully Sent");
		ResultMap.put("ERROR_MSG", "");
		return ResultMap;		
	}
	
		
	

	public Map<String, String> IncentiveSmsSend(Map DataMap) throws Exception {
		ServiceUrl ServiceUrl =servicePropertiesImp.GetAPIproperties();
		Map<String, String> TokenRequest = new HashMap<String, String>();
		Map<String, String> DataRequest = new HashMap<String, String>();
		Map<String, String> ResponseMap = new HashMap<String, String>();		
		TokenRequest.put("email", ServiceUrl.getUserId());
		TokenRequest.put("password", ServiceUrl.getPassword());		
		ResponseMap=bhbfcService.GetRequestToken(TokenRequest, ServiceUrl.getTokenUrl());		
		DataRequest.put("finYear", DataMap.get("FinYear").toString());
		ResponseMap=bhbfcService.MakeApiCall(DataRequest, ServiceUrl.getIncentiveSMSUrl(),"Bearer "+ResponseMap.get("accessToken").toString());			
		ResultMap.put("SUCCESS", "Bulk Incentive SMS Sucessfully Sent!!");
		ResultMap.put("ERROR_MSG", "");
		return ResultMap;	
		
	}
	
	
	
	public Map<String, String> PensionSmsSend(Map DataMap) throws Exception {
		ServiceUrl ServiceUrl =servicePropertiesImp.GetAPIproperties();
		Map<String, String> TokenRequest = new HashMap<String, String>();
		Map<String, String> DataRequest = new HashMap<String, String>();
		Map<String, String> ResponseMap = new HashMap<String, String>();		
		TokenRequest.put("email", ServiceUrl.getUserId());
		TokenRequest.put("password", ServiceUrl.getPassword());		
		ResponseMap=bhbfcService.GetRequestToken(TokenRequest, ServiceUrl.getTokenUrl());		
		DataRequest.put("year", DataMap.get("Year").toString());
		DataRequest.put("month", DataMap.get("MonthCode").toString());
		ResponseMap=bhbfcService.MakeApiCall(DataRequest, ServiceUrl.getPensionSMSUrl(),"Bearer "+ResponseMap.get("accessToken").toString());			
		ResultMap.put("SUCCESS", "Bulk Pension SMS Sucessfully Sent!!");
		ResultMap.put("ERROR_MSG", "");
		return ResultMap;	
		
	}
		

}
