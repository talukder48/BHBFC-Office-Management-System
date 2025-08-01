package project.validators;

/*need to Optimization */
import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.ResultSetMetaData;
import java.sql.SQLException;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.ListIterator;
import java.util.Map;

import org.apache.commons.lang.StringUtils;

import project.Common.Infos.MailConfiguration;
import project.Common.Interface.ConvertMetaData;
import project.Common.Interface.DataSourceInf;
import project.Common.Interface.FetchData;
import project.Common.Service.ConvertMetaDataImp;
import project.Common.Service.DataSourceInfImp;
import project.Common.Service.FetchDataImp;
import project.Utilities.ApplicationLog;
import project.Utilities.DBUtils;
import project.Utilities.ProjectUtils;
import project.api.Service.MailService;
import project.api.Service.ServiceManager;

public class AdminOperation {
	Map<String, String> ResultMap = new HashMap<String, String>();
	ConvertMetaData ConvertMetaData = new ConvertMetaDataImp();
	FetchData FetchDataImp = new FetchDataImp();
	DataSourceInf dataSourceInf = new DataSourceInfImp();

	public AdminOperation() {
		ResultMap.clear();
	}

	public Map<String, String> EmployeeInfoUpdation(Map DataMap) {

		Connection con = null;
		CallableStatement cstmt = null;
		ResultMap.put("ERROR_MSG", "");
		try {
			con = dataSourceInf.OpenConnection();
			cstmt = con.prepareCall("CALL PKG_PRMS.SP_EMPLOYEE_UPDATION(?,?,?,?,?,?)");
			cstmt.setString(1, DataMap.get("EmployeeId").toString());
			cstmt.setString(2, DataMap.get("new_branch").toString());
			cstmt.setString(3, DataMap.get("new_basic").toString());
			cstmt.setString(4, DataMap.get("new_designation").toString());
			cstmt.setString(5, DataMap.get("effective_date").toString());
			cstmt.registerOutParameter(6, java.sql.Types.VARCHAR);
			cstmt.execute();
			String error = cstmt.getString(6);
			if (error != null) {
				ResultMap.put("ERROR_MSG", "Error in  Updating Employee Information!");
			} else
				ResultMap.put("SUCCESS", "Data Successfully Updated!");
		} catch (SQLException e) {
			e.printStackTrace();
		}

		dataSourceInf.CloseConnection(con);
		dataSourceInf.CloseConnection(cstmt);
		return ResultMap;
	}

	public Map<String, String> PfActivationIMethod(Map DataMap) {

		Connection con = null;
		CallableStatement cstmt = null;
		ResultMap.put("ERROR_MSG", "");
		try {
			con = dataSourceInf.OpenConnection();
			cstmt = con.prepareCall("CALL PKG_PRMS.sp_emp_activation(?,?,?,?,?)");
			cstmt.setString(1, DataMap.get("EmployeeId").toString());
			cstmt.setString(2, DataMap.get("ActivationType").toString());
			cstmt.setString(3, DataMap.get("effective_date").toString());
			cstmt.setString(4, DataMap.get("AttachedBranch").toString());
			cstmt.registerOutParameter(5, java.sql.Types.VARCHAR);
			cstmt.execute();
			String error = cstmt.getString(5);
			if (error != null) {
				ResultMap.put("ERROR_MSG", "Error in  PF Activation Method!");
			} else
				ResultMap.put("SUCCESS", "PF Activation Successfully Updated!");
		} catch (SQLException e) {
			e.printStackTrace();
		}
		dataSourceInf.CloseConnection(con);
		dataSourceInf.CloseConnection(cstmt);

		return ResultMap;
	}

	public Map<String, String> AddNewEmployee(Map DataMap) {

		Connection con = null;
		CallableStatement cstmt = null;
		ResultMap.put("ERROR_MSG", "");
		try {

			con = dataSourceInf.OpenConnection();
			cstmt = con
					.prepareCall("CALL PKG_PRMS.SP_NEW_EMPLOYEE_INSERTION(?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)");
			cstmt.setString(1, DataMap.get("EmployeeId").toString());
			cstmt.setString(2, DataMap.get("EmployeeName").toString());
			cstmt.setString(3, DataMap.get("BranchCode").toString());
			cstmt.setString(4, DataMap.get("Designation").toString());
			cstmt.setString(5, DataMap.get("JoiningDate").toString());
			cstmt.setString(6, DataMap.get("DeptCode").toString());
			cstmt.setString(7, DataMap.get("GenderType").toString());
			cstmt.setString(8, DataMap.get("BloodGrp").toString());
			cstmt.setString(9, DataMap.get("Rhfactor").toString());
			cstmt.setString(10, DataMap.get("DOB").toString());
			cstmt.setString(11, DataMap.get("contactNo").toString());
			cstmt.setString(12, DataMap.get("TIN").toString());
			cstmt.setString(13, DataMap.get("email").toString());
			cstmt.setString(14, DataMap.get("SeniorityCode").toString());
			cstmt.setString(15, DataMap.get("Address").toString());
			cstmt.setString(16, DataMap.get("EntdBy").toString());
			cstmt.setString(17, DataMap.get("ReligionType").toString());
			cstmt.setString(18, DataMap.get("HighestDegree").toString());
			cstmt.setString(19, DataMap.get("homeDist").toString());
			cstmt.setString(20, DataMap.get("NID").toString());
			cstmt.registerOutParameter(21, java.sql.Types.VARCHAR);
			cstmt.execute();
			String error = cstmt.getString(21);
			if (error != null) {
				ResultMap.put("ERROR_MSG", "Error in  AddNewEmployee!\n" + error);
			} else
				ResultMap.put("SUCCESS", "Data Successfully Updated!");
		} catch (SQLException e) {
			e.printStackTrace();
		}
		dataSourceInf.CloseConnection(con);
		dataSourceInf.CloseConnection(cstmt);
		return ResultMap;
	}

	public Map<String, String> FetchEmpData(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
		ResultMap.put("ERROR_MSG", "");
		if (DataMap.get("UserBranchCode").toString().equals(null) || DataMap.get("UserBranchCode").toString().equals("")
				|| DataMap.get("UserBranchCode").toString() == "" || DataMap.get("UserBranchCode").toString() == null) {
			ResultMap.put("ERROR_MSG", "Session Time Out!! Please log In again");
		} else {

			ResultSet rs = null;
			String sql = "SELECT EMP_BRN_CODE,      " + "       EMP_NAME," + "       DESIG_CODE ,"
					+ "       TO_CHAR(JOINING_DATE,'dd-mon-yyyy') JOINING_DATE," + "       GENDER,"
					+ "       BLOOD_GRP," + "       RHFACTOR," + "       TIN_NO," + "       EMAIL,"
					+ "       CONTACT_NO," + "       TO_CHAR(DOB,'dd-mon-yyyy') DOB," + "       ADDRESS,"
					+ "       RELIGION," + "       EMP_DEPT_CODE,"
					+ "	DESIG_SENIORITY_CODE, HIGHEST_DEGREE,HOME_DISTRICT,NID " + "  FROM PRMS_EMPLOYEE E"
					+ "  JOIN PRMS_EMP_SAL S" + "    ON (E.EMP_ID = S.EMP_ID)" + " WHERE E.EMP_ID = ?";
			Connection con = dataSourceInf.OpenConnection();
			PreparedStatement stmt = null;
			try {
				stmt = con.prepareStatement(sql);
				stmt.setString(1, DataMap.get("EmployeeId").toString());
				rs = stmt.executeQuery();
				if (rs.next()) {
					if (rs.getString("EMP_BRN_CODE").equals(DataMap.get("UserBranchCode").toString())
							|| DataMap.get("UserBranchCode").toString().equals("9999")) {
						ResultSetMetaData rsmd = rs.getMetaData();
						for (int i = 1; i <= rsmd.getColumnCount(); i++) {
							try {
								ResultMap.put(rsmd.getColumnName(i),
										StringUtils.isBlank(rs.getObject(i).toString()) ? ""
												: rs.getObject(i).toString());
							} catch (Exception e) {
								System.out.println(rsmd.getColumnName(i) + "--" + e.getMessage());
							}
						}
					} else {
						ResultMap.put("ERROR_MSG", "Employee doesn't belong to this Branch!");
					}
				}
				System.out.println(ResultMap);
			} catch (SQLException e) {
				ResultMap.put("ERROR_MSG", "Error in FetchEmpData");
				e.printStackTrace();
			} finally {
				try {
					con.close();
					stmt.close();
					rs.close();
				} catch (SQLException e) {
					e.printStackTrace();
				}
			}
		}
		return ResultMap;
	}

	public Map<String, String> FetchEmplpyeeData(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
		ResultMap.put("ERROR_MSG", "");
		if (DataMap.get("UserBranchCode").toString().equals(null) || DataMap.get("UserBranchCode").toString().equals("")
				|| DataMap.get("UserBranchCode").toString() == "" || DataMap.get("UserBranchCode").toString() == null) {
			ResultMap.put("ERROR_MSG", "Session Time Out!! Please log In again");
		} else {

			ResultSet rs = null;
			String sql = "select  EMP_ID,EMP_NAME,JOINING_DESIG, TO_CHAR(JOINING_DATE,'dd-mon-yyyy')JOINING_DATE, NAMEBANGLA,FATHERSNAMEBANGLA,MOTHERSNAMEBANGLA ,JOINING_QUOTA,GENDER,BLOOD_GRP,RHFACTOR,TIN_NO,EMAIL,CONTACT_NO,TO_CHAR(DOB,'dd-mon-yyyy')DOB  ,ADDRESS,RELIGION,HIGHEST_DEGREE,HOME_DISTRICT,NID,FATHERS_NAME,MOTHERS_NAME,JOINING_OFFICE,JOINING_GRADE,JOINING_SCAL,MARITAL_STATUS,PASSPORT_NUMBER,PERMANENT_ADDRESS,EMERGENCY_CONTACT,EMERGENCY_PHONE,JOINING_DEPT,SENIORITY_CODE\r\n"
					+ " from prms_employee e where e.emp_id=? ";
			Connection con = dataSourceInf.OpenConnection();
			PreparedStatement stmt = null;
			try {
				stmt = con.prepareStatement(sql);
				stmt.setString(1, DataMap.get("EmployeeId").toString());
				rs = stmt.executeQuery();
				ResultMap.putAll(ConvertMetaData.ParseMetaData(rs));

			} catch (SQLException e) {
				ResultMap.put("ERROR_MSG", "Error in FetchEmpData");
				e.printStackTrace();
			}

			finally {
				try {
					con.close();
					stmt.close();
					rs.close();
				} catch (SQLException e) {
					e.printStackTrace();
				}
			}
		}
		return ResultMap;
	}

	public Map<String, String> FetchOrderRelatedData(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
		ResultMap.put("ERROR_MSG", "");
		if (DataMap.get("UserBranchCode").toString().equals(null) || DataMap.get("UserBranchCode").toString().equals("")
				|| DataMap.get("UserBranchCode").toString() == "" || DataMap.get("UserBranchCode").toString() == null) {
			ResultMap.put("ERROR_MSG", "Session Time Out!! Please log In again");
		} else {

			ResultSet rs = null;
			String sql = "select s.emp_id,e.emp_name,s.new_basic,(select m.brn_name from prms_mbranch m where m.brn_code=s.emp_brn_code)||'('||s.emp_brn_code||')' branch_name,(select d.designation_desc from prms_designation d where d.designation_code = s.desig_code) Designation from prms_emp_sal s join prms_employee e   on (s.emp_id = e.emp_id) where e.emp_id = ?\r\n";
			Connection con = dataSourceInf.OpenConnection();
			PreparedStatement stmt = null;
			try {
				stmt = con.prepareStatement(sql);
				stmt.setString(1, DataMap.get("EmployeeId").toString());
				rs = stmt.executeQuery();
				if (rs.next()) {
					ResultSetMetaData rsmd = rs.getMetaData();
					for (int i = 1; i <= rsmd.getColumnCount(); i++) {
						try {
							ResultMap.put(rsmd.getColumnName(i),
									StringUtils.isBlank(rs.getObject(i).toString()) ? "" : rs.getObject(i).toString());
						} catch (Exception e) {
							System.out.println(rsmd.getColumnName(i) + "--" + e.getMessage());

						}
					}
				}
				System.out.println(ResultMap);
			} catch (SQLException e) {
				ResultMap.put("ERROR_MSG", "Error in FetchEmpData");
				e.printStackTrace();
			} finally {
				try {
					con.close();
					stmt.close();
					rs.close();
				} catch (SQLException e) {
					e.printStackTrace();
				}
			}
		}
		return ResultMap;
	}

	public Map<String, String> FetchEmpName(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
		ResultMap.put("ERROR_MSG", "");

		ResultSet rs = null;
		String sql = "select e.emp_id,e.emp_name from prms_employee e where e.emp_id = ?\r\n";
		Connection con = dataSourceInf.OpenConnection();
		PreparedStatement stmt = null;
		try {
			stmt = con.prepareStatement(sql);
			stmt.setString(1, DataMap.get("PF").toString());
			rs = stmt.executeQuery();
			if (!rs.next()) {
				ResultMap.put("ERROR_MSG", "Invalid PF NUmber !!");
			}

			else {
				ResultSetMetaData rsmd = rs.getMetaData();
				for (int i = 1; i <= rsmd.getColumnCount(); i++) {
					try {
						ResultMap.put(rsmd.getColumnName(i),
								StringUtils.isBlank(rs.getObject(i).toString()) ? "" : rs.getObject(i).toString());
					} catch (Exception e) {
						System.out.println(rsmd.getColumnName(i) + "--" + e.getMessage());
					}
				}
				System.out.println(ResultMap);

			}
		} catch (SQLException e) {
			e.printStackTrace();
		} finally {
			try {
				con.close();
				stmt.close();
				rs.close();
			} catch (SQLException e) {
				e.printStackTrace();
			}
		}
		return ResultMap;
	}

	public Map<String, String> SaveNewEmployee(Map DataMap) {

		Connection con = null;
		CallableStatement cstmt = null;
		ResultMap.put("ERROR_MSG", "");

		System.out.println(DataMap);
		try {
			con = dataSourceInf.OpenConnection();
			cstmt = con.prepareCall(
					"CALL pkg_hrm.SP_NEW_EMPLOYEE_INSERTION(?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)");
			cstmt.setString(1, DataMap.get("EmployeeId").toString());
			cstmt.setString(2, DataMap.get("EmployeeName").toString());
			cstmt.setString(3, DataMap.get("FatherName").toString());
			cstmt.setString(4, DataMap.get("MotherName").toString());
			cstmt.setString(5, DataMap.get("BranchCode").toString());
			cstmt.setString(6, DataMap.get("Designation").toString());
			cstmt.setString(7, DataMap.get("JoiningDate").toString());
			cstmt.setString(8, DataMap.get("DeptCode").toString());
			cstmt.setString(9, DataMap.get("Grade").toString());
			cstmt.setString(10, DataMap.get("Scale").toString());
			cstmt.setString(11, DataMap.get("Quota").toString());
			cstmt.setString(12, DataMap.get("GenderType").toString());
			cstmt.setString(13, DataMap.get("BloodGrp").toString());
			cstmt.setString(14, DataMap.get("Rhfactor").toString());
			cstmt.setString(15, DataMap.get("DOB").toString());
			cstmt.setString(16, DataMap.get("contactNo").toString());
			cstmt.setString(17, DataMap.get("TIN").toString());
			cstmt.setString(18, DataMap.get("email").toString());
			cstmt.setString(19, DataMap.get("SeniorityCode").toString());
			cstmt.setString(20, DataMap.get("Address").toString());
			cstmt.setString(21, DataMap.get("PermanentAddress").toString());
			cstmt.setString(22, DataMap.get("EntdBy").toString());
			cstmt.setString(23, DataMap.get("ReligionType").toString());
			cstmt.setString(24, DataMap.get("homeDist").toString());
			cstmt.setString(25, DataMap.get("NID").toString());
			cstmt.setString(26, DataMap.get("MaritalStatus").toString());
			cstmt.setString(27, DataMap.get("PassportNo").toString());
			cstmt.setString(28, DataMap.get("EmergencyContact").toString());
			cstmt.setString(29, DataMap.get("EmergencyPhone").toString());
			cstmt.setString(30, DataMap.get("EmployeeNameB").toString());
			cstmt.setString(31, DataMap.get("FatherNameB").toString());
			cstmt.setString(32, DataMap.get("MotherNameB").toString());

			cstmt.registerOutParameter(33, java.sql.Types.VARCHAR);
			cstmt.execute();
			String error = cstmt.getString(33);

			if (error != null) {
				ResultMap.put("ERROR_MSG", "Error in  AddNewEmployee!\n" + error);
			} else
				ResultMap.put("SUCCESS", "Data Successfully Updated!");
		} catch (Exception e) {
			e.printStackTrace();
		}
		dataSourceInf.CloseConnection(con);
		dataSourceInf.CloseConnection(cstmt);
		return ResultMap;
	}

	public Map<String, String> SaveEducation(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");

		Connection con = null;
		CallableStatement cstmt = null;
		con = dataSourceInf.OpenConnection();
		LinkedList<Map> GridMap = new LinkedList<Map>();
		GridMap = ProjectUtils.TransactionSplite(DataMap.get("gridData").toString());
		ListIterator<Map> tranItems = GridMap.listIterator(0);
		try {
			while (tranItems.hasNext()) {
				Map<String, String> TransactionClause = new HashMap<String, String>();
				TransactionClause.putAll((Map<? extends String, ? extends String>) tranItems.next());
				cstmt = con.prepareCall("CALL pkg_hrm.sp_education_data(?,?,?,?,?,?,?,?,?,?)");
				cstmt.setString(1,
						TransactionClause.get("id1").substring(0, TransactionClause.get("id1").indexOf("#")));
				cstmt.setString(2,
						TransactionClause.get("id2").substring(0, TransactionClause.get("id2").indexOf("#")));
				cstmt.setString(3, TransactionClause.get("id3"));
				cstmt.setString(4, TransactionClause.get("id4"));
				cstmt.setString(5, TransactionClause.get("id5"));
				cstmt.setString(6, TransactionClause.get("id6"));
				cstmt.setString(7, TransactionClause.get("id7"));
				cstmt.setString(8, TransactionClause.get("id8"));
				cstmt.setString(9, DataMap.get("User_Id").toString());
				cstmt.registerOutParameter(10, java.sql.Types.VARCHAR);
				cstmt.execute();
				String error = cstmt.getString(10);
				if (error != null) {
					ResultMap.put("ERROR_MSG", "Error in  SaveEducation!\n" + error);
					break;
				}
				dataSourceInf.CloseConnection(cstmt);
			}
		}

		catch (Exception e) {
			ResultMap.put("ERROR_MSG", "Error in  SaveEducation!");
		}
		dataSourceInf.CloseConnection(con);
		dataSourceInf.CloseConnection(cstmt);
		ResultMap.put("SUCCESS", "Data Successfully Updated!");
		return ResultMap;
	}

	public Map<String, String> saveTransferHistory(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");

		Connection con = null;
		CallableStatement cstmt = null;
		con = dataSourceInf.OpenConnection();
		LinkedList<Map> GridMap = new LinkedList<Map>();
		GridMap = ProjectUtils.TransactionSplite(DataMap.get("gridData").toString());
		ListIterator<Map> tranItems = GridMap.listIterator(0);
		try {
			while (tranItems.hasNext()) {
				Map<String, String> TransactionClause = new HashMap<String, String>();
				TransactionClause.putAll((Map<? extends String, ? extends String>) tranItems.next());
				cstmt = con.prepareCall("CALL pkg_hrm.sp_TransferHistory_data(?,?,?,?,?,?,?,?)");
				cstmt.setString(1,
						TransactionClause.get("id1").substring(0, TransactionClause.get("id1").indexOf("#")));
				cstmt.setString(2, TransactionClause.get("id2"));
				cstmt.setString(3, TransactionClause.get("id3"));
				cstmt.setString(4,
						TransactionClause.get("id4").substring(0, TransactionClause.get("id4").indexOf("#")));
				cstmt.setString(5,
						TransactionClause.get("id5").substring(0, TransactionClause.get("id5").indexOf("#")));
				cstmt.setString(6,
						TransactionClause.get("id6").substring(0, TransactionClause.get("id6").indexOf("#")));
				cstmt.setString(7, DataMap.get("User_Id").toString());
				cstmt.registerOutParameter(8, java.sql.Types.VARCHAR);
				cstmt.execute();
				String error = cstmt.getString(8);
				if (error != null) {
					ResultMap.put("ERROR_MSG", "Error in  saveTransferHistory!\n" + error);
					break;
				}
				dataSourceInf.CloseConnection(cstmt);
			}
		}

		catch (Exception e) {
			ResultMap.put("ERROR_MSG", "Error in  saveTransferHistory!");
		} finally {
			try {
				con.close();
			} catch (SQLException e) {
				e.printStackTrace();
			}

		}
		ResultMap.put("SUCCESS", "Data Successfully Updated!");
		return ResultMap;
	}

	public Map<String, String> SavePromotionHistory(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");

		Connection con = null;
		CallableStatement cstmt = null;
		con = dataSourceInf.OpenConnection();

		LinkedList<Map> GridMap = new LinkedList<Map>();
		GridMap = ProjectUtils.TransactionSplite(DataMap.get("gridData").toString());

		ListIterator<Map> tranItems = GridMap.listIterator(0);
		try {
			while (tranItems.hasNext()) {
				Map<String, String> TransactionClause = new HashMap<String, String>();
				TransactionClause.putAll((Map<? extends String, ? extends String>) tranItems.next());

				cstmt = con.prepareCall("CALL pkg_hrm.sp_SalaryPromotionHistory_data(?,?,?,?,?)");
				cstmt.setString(1, TransactionClause.get("id1"));
				cstmt.setString(2,
						TransactionClause.get("id3").substring(0, TransactionClause.get("id3").indexOf("#")));
				cstmt.setString(3, TransactionClause.get("id4"));
				cstmt.setString(4, DataMap.get("User_Id").toString());
				cstmt.registerOutParameter(5, java.sql.Types.VARCHAR);
				cstmt.execute();
				String error = cstmt.getString(5);
				if (error != null) {
					ResultMap.put("ERROR_MSG", "Error in  SaveSalaryIncrementInfo!\n" + error);
					break;
				}
				dataSourceInf.CloseConnection(cstmt);
			}
		}

		catch (Exception e) {
			ResultMap.put("ERROR_MSG", "Error in  SaveSalaryIncrementInfo!");
		} finally {
			try {
				con.close();
			} catch (SQLException e) {
				e.printStackTrace();
			}

		}
		ResultMap.put("SUCCESS", "Data Successfully Updated!");
		return ResultMap;
	}

	public Map<String, String> SaveSalaryIncrementInfo(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");

		Connection con = null;
		CallableStatement cstmt = null;
		con = dataSourceInf.OpenConnection();

		LinkedList<Map> GridMap = new LinkedList<Map>();
		GridMap = ProjectUtils.TransactionSplite(DataMap.get("gridData").toString());

		ListIterator<Map> tranItems = GridMap.listIterator(0);
		try {
			while (tranItems.hasNext()) {
				Map<String, String> TransactionClause = new HashMap<String, String>();
				TransactionClause.putAll((Map<? extends String, ? extends String>) tranItems.next());

				cstmt = con.prepareCall("CALL pkg_hrm.sp_SalaryIncrementHistory_data(?,?,?,?,?)");
				cstmt.setString(1, TransactionClause.get("id1"));
				cstmt.setString(2, TransactionClause.get("id3"));
				cstmt.setString(3, TransactionClause.get("id4"));
				cstmt.setString(4, DataMap.get("User_Id").toString());
				cstmt.registerOutParameter(5, java.sql.Types.VARCHAR);
				cstmt.execute();
				String error = cstmt.getString(5);
				if (error != null) {
					ResultMap.put("ERROR_MSG", "Error in  SaveSalaryIncrementInfo!\n" + error);
					break;
				}
				dataSourceInf.CloseConnection(cstmt);
			}
		}

		catch (Exception e) {
			ResultMap.put("ERROR_MSG", "Error in  SaveSalaryIncrementInfo!");
		} finally {
			try {
				con.close();
			} catch (SQLException e) {
				e.printStackTrace();
			}

		}
		ResultMap.put("SUCCESS", "Data Successfully Updated!");
		return ResultMap;
	}

	public Map<String, String> SaveProfessional(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");

		Connection con = null;
		CallableStatement cstmt = null;
		con = dataSourceInf.OpenConnection();
		LinkedList<Map> GridMap = new LinkedList<Map>();
		GridMap = ProjectUtils.TransactionSplite(DataMap.get("gridData").toString());
		ListIterator<Map> tranItems = GridMap.listIterator(0);
		try {
			while (tranItems.hasNext()) {
				Map<String, String> TransactionClause = new HashMap<String, String>();
				TransactionClause.putAll((Map<? extends String, ? extends String>) tranItems.next());
				cstmt = con.prepareCall("CALL pkg_hrm.sp_Profession_data(?,?,?,?,?,?,?)");
				cstmt.setString(1,
						TransactionClause.get("id1").substring(0, TransactionClause.get("id1").indexOf("#")));
				cstmt.setString(2,
						TransactionClause.get("id2").substring(0, TransactionClause.get("id2").indexOf("#")));
				cstmt.setString(3, TransactionClause.get("id3"));
				cstmt.setString(4, TransactionClause.get("id4"));
				cstmt.setString(5, TransactionClause.get("id5"));
				cstmt.setString(6, DataMap.get("User_Id").toString());
				cstmt.registerOutParameter(7, java.sql.Types.VARCHAR);
				cstmt.execute();
				String error = cstmt.getString(7);
				if (error != null) {
					ResultMap.put("ERROR_MSG", "Error in  SaveProfessional!\n" + error);
					break;
				}
				dataSourceInf.CloseConnection(cstmt);
			}
		}

		catch (Exception e) {
			ResultMap.put("ERROR_MSG", "Error in  SaveProfessional!");
		} finally {
			try {
				con.close();
			} catch (SQLException e) {
				e.printStackTrace();
			}

		}
		ResultMap.put("SUCCESS", "Data Successfully Updated!");
		return ResultMap;
	}

	public Map<String, String> SaveAwardData(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");

		Connection con = null;
		CallableStatement cstmt = null;
		con = dataSourceInf.OpenConnection();
		LinkedList<Map> GridMap = new LinkedList<Map>();
		GridMap = ProjectUtils.TransactionSplite(DataMap.get("gridData").toString());
		ListIterator<Map> tranItems = GridMap.listIterator(0);
		try {
			while (tranItems.hasNext()) {
				Map<String, String> TransactionClause = new HashMap<String, String>();
				TransactionClause.putAll((Map<? extends String, ? extends String>) tranItems.next());
				cstmt = con.prepareCall("CALL pkg_hrm.sp_Reward_data(?,?,?,?,?,?,?)");
				cstmt.setString(1,
						TransactionClause.get("id1").substring(0, TransactionClause.get("id1").indexOf("#")));
				cstmt.setString(2, TransactionClause.get("id2"));
				cstmt.setString(3, TransactionClause.get("id3"));
				cstmt.setString(4, TransactionClause.get("id4"));
				cstmt.setString(5, TransactionClause.get("id5"));
				cstmt.setString(6, DataMap.get("User_Id").toString());
				cstmt.registerOutParameter(7, java.sql.Types.VARCHAR);
				cstmt.execute();
				String error = cstmt.getString(7);
				if (error != null) {
					ResultMap.put("ERROR_MSG", "Error in  SaveAwardData!\n" + error);
					break;
				}
				dataSourceInf.CloseConnection(cstmt);
			}
		}

		catch (Exception e) {
			ResultMap.put("ERROR_MSG", "Error in  SaveAwardData!");
		} finally {
			try {
				con.close();
			} catch (SQLException e) {
				e.printStackTrace();
			}

		}
		ResultMap.put("SUCCESS", "Data Successfully Updated!");
		return ResultMap;
	}

	@SuppressWarnings("unchecked")
	public Map<String, String> RejectOrder(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
		ResultMap.put("SUCCESS", "");

		Connection con = null;
		CallableStatement cstmt = null;
		ResultSet rs = null;
		PreparedStatement stmt = null;
		con = dataSourceInf.OpenConnection();
		Map<String, String> OrderDetailsmap = new HashMap<String, String>();
		OrderDetailsmap = ProjectUtils.OrderTokenizer(DataMap.get("OrderDetails").toString());
		String Message = null;
		try {
			con.setAutoCommit(false);
			cstmt = con.prepareCall("CALL pkg_hrm.sp_order_Rejection(?,?,?,?,?)");
			cstmt.setString(1, OrderDetailsmap.get("OT"));
			cstmt.setString(2, OrderDetailsmap.get("OD"));
			cstmt.setString(3, OrderDetailsmap.get("SL"));
			cstmt.setString(4, DataMap.get("User_Id").toString());
			cstmt.registerOutParameter(5, java.sql.Types.VARCHAR);
			cstmt.execute();
			Message = cstmt.getString(5);
			if (Message.equalsIgnoreCase("200")) {
				ResultMap.put("SUCCESS", "Office Order Sucessfully Rejected !");
			} else if (Message.equalsIgnoreCase("202")) {
				ResultMap.put("ERROR_MSG", "Office Order Already Rejected !!!");
			} else if (Message.equalsIgnoreCase("204")) {
				ResultMap.put("ERROR_MSG", "Office Order Already Authorized !!!");
			} else if (Message.equalsIgnoreCase("201")) {
				ResultMap.put("ERROR_MSG", " System Error !!");
			}
			con.commit();

		} catch (Exception e) {
			try {
				con.rollback();
			} catch (SQLException e1) {
				e1.printStackTrace();
			}
			ResultMap.put("ERROR_MSG", "Error in  RejectOrder!");
		}

		finally {
			try {
				con.close();
				cstmt.close();
			} catch (SQLException e) {
				e.printStackTrace();
			}

		}

		return ResultMap;
	}

	public void CallSMSAPI(String OrderDate, String OrderType, int OrderSL, String pf_no, String mobile, String sms) {
		ServiceManager smsService = new ServiceManager();
		try {
			Map<String, String> smsmap = new HashMap<String, String>();
			smsmap = smsService.sendsms(pf_no + OrderType + OrderSL, mobile, sms);

		} catch (Exception e) {
			e.printStackTrace();
		}
	}

	public void CallMailAPI(String OrderDate, String OrderType, int OrderSL, String pf_no, String EmailSubject,
			String emailID, String emailBody) {
		ServiceManager smsService = new ServiceManager();
		try {
			Map<String, String> ResponseMap = new HashMap<String, String>();
			ResponseMap = smsService.sendemail(emailID, EmailSubject, emailBody,
					pf_no + "|" + OrderDate + "|" + OrderSL);
		} catch (Exception e) {
			e.printStackTrace();
		}
	}

	String GetOrderSMSQuery(String QueryType) {
		String Query = null;

		if (QueryType.equals("PO")) {
			Query = "";
		} else if (QueryType.equals("IO")) {
			Query = "select s.emp_id,\r\n" + "       s.EMAIL,\r\n" + "       s.contact_no,\r\n"
					+ "       'Congratulations; Dear,' || chr(10) || 'Mr. ' || s.emp_name || '(' || s.emp_id ||\r\n"
					+ "       '),' || (select b.short_Designation\r\n"
					+ "                   from prms_designation b\r\n"
					+ "                  where b.designation_code = x.desig_code) ||\r\n"
					+ "       case x.emp_dept_code\r\n" + "         when 0 then\r\n" + "          ''\r\n"
					+ "         else\r\n" + "          '(' || (select m.dept_name\r\n"
					+ "                    from prms_brn_department m\r\n"
					+ "                   where m.dept_code = x.emp_dept_code) || ')'\r\n"
					+ "       end || chr(10) || 'Your basic has been fixed from ' || TO_CHAR(k.pre_basic, '99,999')  ||\r\n"
					+ "       '/- to' || TO_CHAR(k.post_basic, '99,999') || '/- as on ' ||\r\n"
					+ "       to_char(k.effective_date, 'DD.MM.YYYY') || '.' || chr(10) ||\r\n"
					+ "       'Thanking You'|| chr(10) ||'Department of Administration,BHBFC.' EmailMessage,\r\n"
					+ "       \r\n" + "       ' Congratulations;  Dear,'  || 'Mr. ' || s.emp_name || '(' || s.emp_id ||\r\n"
					+ "       '),' || (select b.short_Designation\r\n"
					+ "                   from prms_designation b\r\n"
					+ "                  where b.designation_code = x.desig_code)  || ', Your basic has been fixed from ' || TO_CHAR(k.pre_basic, '99,999') ||\r\n"
					+ "       '/- to' || TO_CHAR(k.post_basic, '99,999') || '/- as on ' ||\r\n"
					+ "       to_char(k.effective_date, 'DD.MM.YYYY') || '.' || chr(10) ||\r\n"
					+ "       'Thanking You'|| chr(10) ||'Admin Dept.' SMS\r\n" + "       \r\n"
					+ "  from hr_increment_order k\r\n" + "  join prms_employee s\r\n"
					+ "    on (k.empid = s.emp_id)\r\n" + "  join prms_emp_sal x\r\n"
					+ "    on (s.emp_id = x.emp_id)\r\n" + " where k.order_date =?\r\n" + " and k.ordersl= ?";
		} else if (QueryType.equals("TO")) {
			Query = "select s.emp_id,       \r\n" + "       s.Email,\r\n" + "       s.contact_no,\r\n"
					+ "       'Dear,' || chr(10) || ' Mr.' || s.emp_name ||\r\n"
					+ "       ',You has been transfered to ' || b.brn_name ||\r\n"
					+ "       case k.attach_dept_code\r\n" + "         when 0 then\r\n" + "          ''\r\n"
					+ "         else\r\n" + "          ' (' || (select m.dept_name\r\n"
					+ "                     from prms_brn_department m\r\n"
					+ "                    where m.dept_code = k.attach_dept_code) || ')'\r\n"
					+ "       end Mail_body,\r\n"
					+ "        'Dear, Mr.' || s.emp_name || ' has been transfered to ' ||\r\n"
					+ "       b.brn_name ||\r\n" + "       case k.attach_dept_code\r\n" + "         when 0 then\r\n"
					+ "          ''\r\n" + "         else\r\n" + "          ' (' || (select m.dept_name\r\n"
					+ "                     from prms_brn_department m\r\n"
					+ "                    where m.dept_code = k.attach_dept_code) || ')'\r\n"
					+ "       end SMS_body\r\n" + "  from hr_transfer_order k\r\n" + "  join prms_employee s\r\n"
					+ "    on (k.empid = s.emp_id)\r\n" + "  join prms_mbranch b\r\n"
					+ "    on (k.post_branch_code = b.brn_code)\r\n" + " where k.order_date = ?\r\n"
					+ "   and k.ordersl = ?";
		}

		return Query;

	}

	public Map<String, String> AuthorizeOrder(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");

		Connection con = null;
		CallableStatement cstmt = null;
		ResultSet rs = null;
		PreparedStatement stmt = null;
		con = dataSourceInf.OpenConnection();
		Map<String, String> OrderDetailsmap = new HashMap<String, String>();
		OrderDetailsmap = ProjectUtils.OrderTokenizer(DataMap.get("OrderDetails").toString());
		String sql = GetOrderSMSQuery(OrderDetailsmap.get("OT"));
		LinkedList<Map> AdvList = new LinkedList<Map>();
		String StatusCode = null;
		try {
			cstmt = con.prepareCall("CALL pkg_hrm.sp_order_Authorization(?,?,?,?,?)");
			cstmt.setString(1, OrderDetailsmap.get("OT"));
			cstmt.setString(2, OrderDetailsmap.get("OD"));
			cstmt.setString(3, OrderDetailsmap.get("SL"));
			cstmt.setString(4, DataMap.get("User_Id").toString());
			cstmt.registerOutParameter(5, java.sql.Types.VARCHAR);
			cstmt.execute();
			StatusCode = cstmt.getString(5);
			if (StatusCode.contains("200")) {
				stmt = con.prepareStatement(sql);
				stmt.setString(1, OrderDetailsmap.get("OD"));
				stmt.setString(2, OrderDetailsmap.get("SL"));
				rs = stmt.executeQuery();
				AdvList = ConvertMetaData.ParseBulkMetaData(rs);
				Iterator it = AdvList.iterator();
				while (it.hasNext()) {
					try {
						Map<String, String> OrderResult = new HashMap<String, String>();
						OrderResult = (Map<String, String>) it.next();
						System.out.println(OrderResult);
						String MailHeader = "";
						if (OrderDetailsmap.get("OT").equalsIgnoreCase("IO")) {
							MailHeader = "Salary Increment PF No : " + OrderResult.get("EMP_ID");
						} else if (OrderDetailsmap.get("OT").equalsIgnoreCase("TO")) {
							MailHeader = "Transfer Order PF No : " + OrderResult.get("EMP_ID");
						} else {
							MailHeader = "Promotion Order PF No : " + OrderResult.get("EMP_ID");
						}
						if (!OrderResult.get("CONTACT_NO").equals("NF")) {
							CallSMSAPI(OrderDetailsmap.get("OD"), OrderDetailsmap.get("OT"),Integer.parseInt(OrderDetailsmap.get("SL")), OrderResult.get("EMP_ID"),OrderResult.get("CONTACT_NO"), OrderResult.get("SMS"));
						}
						if (!OrderResult.get("EMAIL").equals("NF")) {
							CallMailAPI(OrderDetailsmap.get("OD"), OrderDetailsmap.get("OT"),Integer.parseInt(OrderDetailsmap.get("SL")), OrderResult.get("EMP_ID"), MailHeader,OrderResult.get("EMAIL"), OrderResult.get("EMAILMESSAGE"));
						}

					} catch (Exception e) {
						e.printStackTrace();
					}
				}

				ResultMap.put("SUCCESS","Office Order Sucessfully Authorized && SMS,Email Has been sent to Respected Eployee");

			} else if (StatusCode.contains("202")) {
				ResultMap.put("ERROR_MSG", "Office Order Already Rejected !!!");
			} else if (StatusCode.contains("204")) {
				ResultMap.put("ERROR_MSG", "Office Order Already Authorized !!!");
			} else if (StatusCode.contains("201")) {
				ResultMap.put("ERROR_MSG", " System Error !!");
			}
		} catch (Exception e) {
			ResultMap.put("ERROR_MSG", "Error in  AuthorizeOrder!");
		}
		dataSourceInf.CloseConnection(cstmt);
		dataSourceInf.CloseConnection(stmt);
		dataSourceInf.CloseConnection(con);
				
		return ResultMap;
	}

	public Map<String, String> SaveTrainingData(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");

		Connection con = null;
		CallableStatement cstmt = null;
		con = dataSourceInf.OpenConnection();
		LinkedList<Map> GridMap = new LinkedList<Map>();
		GridMap = ProjectUtils.TransactionSplite(DataMap.get("gridData").toString());
		ListIterator<Map> tranItems = GridMap.listIterator(0);
		try {
			while (tranItems.hasNext()) {
				Map<String, String> TransactionClause = new HashMap<String, String>();
				TransactionClause.putAll((Map<? extends String, ? extends String>) tranItems.next());
				cstmt = con.prepareCall("CALL pkg_hrm.sp_Training_data(?,?,?,?,?,?,?)");
				cstmt.setString(1,
						TransactionClause.get("id1").substring(0, TransactionClause.get("id1").indexOf("#")));
				cstmt.setString(2,
						TransactionClause.get("id2").substring(0, TransactionClause.get("id2").indexOf("#")));
				cstmt.setString(3,
						TransactionClause.get("id5").substring(0, TransactionClause.get("id5").indexOf("#")));
				cstmt.setString(4, TransactionClause.get("id3"));
				cstmt.setString(5, TransactionClause.get("id4"));
				cstmt.setString(6, DataMap.get("User_Id").toString());
				cstmt.registerOutParameter(7, java.sql.Types.VARCHAR);
				cstmt.execute();
				String error = cstmt.getString(7);
				if (error != null) {
					ResultMap.put("ERROR_MSG", "Error in  SaveTrainingData!\n" + error);
					break;
				}
				dataSourceInf.CloseConnection(cstmt);
			}
		}

		catch (Exception e) {
			ResultMap.put("ERROR_MSG", "Error in  SaveTrainingData!");
		} finally {
			try {
				con.close();
			} catch (SQLException e) {
				e.printStackTrace();
			}

		}
		ResultMap.put("SUCCESS", "Data Successfully Updated!");
		return ResultMap;
	}

	public Map<String, String> SaveLeaveData(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");

		Connection con = null;
		CallableStatement cstmt = null;
		con = dataSourceInf.OpenConnection();
		LinkedList<Map> GridMap = new LinkedList<Map>();
		GridMap = ProjectUtils.TransactionSplite(DataMap.get("gridData").toString());
		ListIterator<Map> tranItems = GridMap.listIterator(0);
		try {
			while (tranItems.hasNext()) {
				Map<String, String> TransactionClause = new HashMap<String, String>();
				TransactionClause.putAll((Map<? extends String, ? extends String>) tranItems.next());
				cstmt = con.prepareCall("CALL pkg_hrm.sp_leave_data(?,?,?,?,?,?,?,?)");
				cstmt.setString(1,
						TransactionClause.get("id1").substring(0, TransactionClause.get("id1").indexOf("#")));
				cstmt.setString(2,
						TransactionClause.get("id2").substring(0, TransactionClause.get("id2").indexOf("#")));
				cstmt.setString(3, TransactionClause.get("id3"));
				cstmt.setString(4, TransactionClause.get("id4"));
				cstmt.setString(5, TransactionClause.get("id5"));
				cstmt.setString(6,
						TransactionClause.get("id6").substring(0, TransactionClause.get("id6").indexOf("#")));
				cstmt.setString(7, DataMap.get("User_Id").toString());
				cstmt.registerOutParameter(8, java.sql.Types.VARCHAR);
				cstmt.execute();
				String error = cstmt.getString(8);
				if (error != null) {
					ResultMap.put("ERROR_MSG", "Error in  SaveTrainingData!\n" + error);
					break;
				}
				dataSourceInf.CloseConnection(cstmt);
			}
		}

		catch (Exception e) {
			ResultMap.put("ERROR_MSG", "Error in  SaveLeaveData!");
		} finally {
			try {
				con.close();
			} catch (SQLException e) {
				e.printStackTrace();
			}
		}
		ResultMap.put("SUCCESS", "Data Successfully Updated!");
		return ResultMap;
	}

	public Map<String, String> TransferOrderPosting(Map DataMap) {

		Connection con = null;
		CallableStatement cstmt = null;
		PreparedStatement _stmt = null;
		int Batch_sl = 0;
		con = dataSourceInf.OpenConnection();
		ResultMap.put("ERROR_MSG", "");
		LinkedList<Map> GridMap = new LinkedList<Map>();

		try {
			con.setAutoCommit(false);
			cstmt = con.prepareCall("CALL pkg_hrm.sp_get_order_serial(?,?)");
			cstmt.setString(1, DataMap.get("orderDate").toString());
			cstmt.registerOutParameter(2, java.sql.Types.INTEGER);
			cstmt.execute();
			Batch_sl = cstmt.getInt(2);
			cstmt.close();

			GridMap = ProjectUtils.TransactionSplite(DataMap.get("gridData").toString());
			ListIterator<Map> tranItems = GridMap.listIterator(0);
			while (tranItems.hasNext()) {
				Map<String, String> TransactionClause = new HashMap<String, String>();
				TransactionClause.putAll((Map<? extends String, ? extends String>) tranItems.next());
				cstmt = con.prepareCall("CALL pkg_hrm.sp_order_transfer(?,?,?,?,?,?)");
				cstmt.setString(1,
						TransactionClause.get("id1").substring(0, TransactionClause.get("id1").indexOf("#")));
				cstmt.setString(2, DataMap.get("orderDate").toString());
				cstmt.setInt(3, Batch_sl);
				cstmt.setString(4,
						TransactionClause.get("id4").substring(0, TransactionClause.get("id4").indexOf("#")));
				cstmt.setString(5,
						TransactionClause.get("id5").substring(0, TransactionClause.get("id5").indexOf("#")));
				cstmt.registerOutParameter(6, java.sql.Types.VARCHAR);
				cstmt.execute();
				String message = cstmt.getString(6);
				dataSourceInf.CloseConnection(cstmt);
				if (!(message == null || message.equalsIgnoreCase(""))) {
					throw new Exception(message);
				}
			}
			_stmt = con.prepareStatement(
					"insert into hr_order_list (ORDER_DATE, ORDERSL, ORDER_TYPE, MANUAL_ORDER_NUMBER,effective_date, REMARKS, ENTRY_BY ,ENTRY_ON) values(?,?,?,?,?,?,?,sysdate)");
			_stmt.setString(1, DataMap.get("orderDate").toString());
			_stmt.setInt(2, Batch_sl);
			_stmt.setString(3, "TO");
			_stmt.setString(4, DataMap.get("OfficeOrderNo").toString());
			_stmt.setString(5, DataMap.get("EffectiveDate").toString());
			_stmt.setString(6, DataMap.get("Remarks").toString());
			_stmt.setString(7, DataMap.get("User_Id").toString());
			_stmt.executeUpdate();
			_stmt.close();
			dataSourceInf.CloseConnection(_stmt);
			con.commit();

		} catch (Exception e) {
			try {
				con.rollback();
			} catch (SQLException e1) {
				// TODO Auto-generated catch block
				e1.printStackTrace();
			}
			ResultMap.put("ERROR_MSG", "Error in TransferOrderPosting");
		} finally {
			try {
				con.close();
			} catch (SQLException e) {
				e.printStackTrace();
			}

		}

		ResultMap.put("SUCCESS", "Transfer order Successfully Updated and Sytem Order serial: " + Batch_sl
				+ " Dated on " + DataMap.get("orderDate").toString());
		return ResultMap;
	}

	public Map<String, String> PromotionOrderPosting(Map DataMap) {

		Connection con = null;
		CallableStatement cstmt = null;
		PreparedStatement _stmt = null;
		int Batch_sl = 0;
		con = dataSourceInf.OpenConnection();
		ResultMap.put("ERROR_MSG", "");
		LinkedList<Map> GridMap = new LinkedList<Map>();

		try {

			con.setAutoCommit(false);
			cstmt = con.prepareCall("CALL pkg_hrm.sp_get_order_serial(?,?)");
			cstmt.setString(1, DataMap.get("orderDate").toString());
			cstmt.registerOutParameter(2, java.sql.Types.INTEGER);
			cstmt.execute();
			Batch_sl = cstmt.getInt(2);
			cstmt.close();

			GridMap = ProjectUtils.TransactionSplite(DataMap.get("gridData").toString());
			ListIterator<Map> tranItems = GridMap.listIterator(0);
			while (tranItems.hasNext()) {
				Map<String, String> TransactionClause = new HashMap<String, String>();
				TransactionClause.putAll((Map<? extends String, ? extends String>) tranItems.next());
				cstmt = con.prepareCall("CALL pkg_hrm.sp_order_promotion(?,?,?,?,?,?,?,?)");
				cstmt.setString(1,
						TransactionClause.get("id1").substring(0, TransactionClause.get("id1").indexOf("#")));
				cstmt.setString(2, DataMap.get("orderDate").toString());
				cstmt.setInt(3, Batch_sl);
				cstmt.setString(4,
						TransactionClause.get("id2").substring(0, TransactionClause.get("id2").indexOf("#")));
				cstmt.setString(5,
						TransactionClause.get("id3").substring(0, TransactionClause.get("id3").indexOf("#")));
				cstmt.setString(6,
						TransactionClause.get("id4").substring(0, TransactionClause.get("id4").indexOf("#")));
				cstmt.setString(7,
						TransactionClause.get("id5").substring(0, TransactionClause.get("id5").indexOf("#")));
				cstmt.registerOutParameter(8, java.sql.Types.VARCHAR);
				cstmt.execute();
				String message = cstmt.getString(8);
				dataSourceInf.CloseConnection(cstmt);
				if (!(message == null || message.equalsIgnoreCase(""))) {
					throw new Exception(message);
				}
			}
			_stmt = con.prepareStatement(
					"insert into hr_order_list (ORDER_DATE, ORDERSL, ORDER_TYPE, MANUAL_ORDER_NUMBER,effective_date, REMARKS, ENTRY_BY ,ENTRY_ON) values(?,?,?,?,?,?,?,sysdate)");
			_stmt.setString(1, DataMap.get("orderDate").toString());
			_stmt.setInt(2, Batch_sl);
			_stmt.setString(3, "PO");
			_stmt.setString(4, DataMap.get("OfficeOrderNo").toString());
			_stmt.setString(5, DataMap.get("EffectiveDate").toString());
			_stmt.setString(6, DataMap.get("Remarks").toString());
			_stmt.setString(7, DataMap.get("User_Id").toString());
			_stmt.executeUpdate();
			dataSourceInf.CloseConnection(_stmt);
			con.commit();

		} catch (Exception e) {
			try {
				con.rollback();
			} catch (SQLException e1) {
				// TODO Auto-generated catch block
				e1.printStackTrace();
			}
			ResultMap.put("ERROR_MSG", "Error in PromotionOrderPosting");
		} finally {
			try {
				con.close();
			} catch (SQLException e) {
				e.printStackTrace();
			}

		}

		ResultMap.put("SUCCESS", "Promotion Data  Successfully Updated and Sytem Order serial: " + Batch_sl
				+ " Dated on " + DataMap.get("orderDate").toString());
		return ResultMap;
	}

	public Map<String, String> SalaryIncrementPosting(Map DataMap) {

		Connection con = null;
		CallableStatement cstmt = null;
		PreparedStatement _stmt = null;
		int Batch_sl = 0;
		con = dataSourceInf.OpenConnection();
		ResultMap.put("ERROR_MSG", "");
		LinkedList<Map> GridMap = new LinkedList<Map>();

		try {

			con.setAutoCommit(false);
			cstmt = con.prepareCall("CALL pkg_hrm.sp_get_order_serial(?,?)");
			cstmt.setString(1, DataMap.get("orderDate").toString());
			cstmt.registerOutParameter(2, java.sql.Types.INTEGER);
			cstmt.execute();
			Batch_sl = cstmt.getInt(2);
			cstmt.close();
			GridMap = ProjectUtils.TransactionSplite(DataMap.get("gridData").toString());

			ListIterator<Map> tranItems = GridMap.listIterator(0);
			while (tranItems.hasNext()) {
				Map<String, String> TransactionClause = new HashMap<String, String>();
				TransactionClause.putAll((Map<? extends String, ? extends String>) tranItems.next());
				cstmt = con.prepareCall("CALL pkg_hrm.sp_order_increment(?,?,?,?,?,?)");
				cstmt.setString(1,
						TransactionClause.get("id1").substring(0, TransactionClause.get("id1").indexOf("#")));
				cstmt.setString(2, DataMap.get("orderDate").toString());
				cstmt.setInt(3, Batch_sl);
				cstmt.setString(4, TransactionClause.get("id2"));
				cstmt.setString(5, TransactionClause.get("id5"));
				cstmt.registerOutParameter(6, java.sql.Types.VARCHAR);
				cstmt.execute();
				String message = cstmt.getString(6);
				cstmt.close();
				if (!(message == null || message.equalsIgnoreCase(""))) {
					throw new Exception(message);
				}
			}
			_stmt = con.prepareStatement(
					"insert into hr_order_list (ORDER_DATE, ORDERSL, ORDER_TYPE, MANUAL_ORDER_NUMBER,effective_date, REMARKS, ENTRY_BY ,ENTRY_ON) values(?,?,?,?,?,?,?,sysdate)");
			_stmt.setString(1, DataMap.get("orderDate").toString());
			_stmt.setInt(2, Batch_sl);
			_stmt.setString(3, "IO");
			_stmt.setString(4, DataMap.get("OfficeOrderNo").toString());
			_stmt.setString(5, "");
			_stmt.setString(6, DataMap.get("Remarks").toString());
			_stmt.setString(7, DataMap.get("User_Id").toString());
			_stmt.executeUpdate();
			_stmt.close();
			con.commit();

		} catch (Exception e) {
			try {
				con.rollback();
			} catch (SQLException e1) {
				// TODO Auto-generated catch block
				e1.printStackTrace();
			}
			ResultMap.put("ERROR_MSG", "Error in SalaryIncrementPosting");
		} finally {
			try {
				con.close();
			} catch (SQLException e) {
				e.printStackTrace();
			}

		}

		ResultMap.put("SUCCESS", "Salary Increment Data Successfully Updated and Sytem Order serial: " + Batch_sl
				+ " Dated on " + DataMap.get("orderDate").toString());
		return ResultMap;
	}

	public Map<String, String> FetchHBAdvanceData(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");

		String sql = "select CAT, AMOUNT, PURPOSE, MORT_INFO, DEED_NO, TO_CHAR(REG_DATE,'DD-Mon-YYYY')REG_DATE, SUB_REG_OFFICE, GUARANTOR_NAME, GUARANTOR_PF, GUARANTOR_DESG, GUARANTOR_POSTING, PROPERTY_ADD, NUM_OF_MORT_CHNG, INT_RATE, TO_CHAR(REPAY_START_DATE,'DD-Mon-YYYY')REPAY_START_DATE, TO_CHAR(LAST_DATE_ADV_GRNT,'DD-Mon-YYYY')LAST_DATE_ADV_GRNT, INSTALLMENT_PERCENTAGE from table(pkg_hrm.fn_get_HBAdvanceInfo(?,?,?))";

		Connection con = dataSourceInf.OpenConnection();
		PreparedStatement stmt = null;
		ResultSet rs = null;
		try {
			stmt = con.prepareStatement(sql);
			stmt.setString(1, DataMap.get("EmployeeId").toString());
			stmt.setString(2, DataMap.get("Category").toString());
			stmt.setString(3, DataMap.get("SerialNo").toString());
			rs = stmt.executeQuery();
			if (rs.next()) {
				ResultSetMetaData rsmd = rs.getMetaData();
				for (int i = 1; i <= rsmd.getColumnCount(); i++) {
					try {
						ResultMap.put(rsmd.getColumnName(i),
								StringUtils.isBlank(rs.getObject(i).toString()) ? "" : rs.getObject(i).toString());
					} catch (Exception e) {
						System.out.println(rsmd.getColumnName(i) + "--" + e.getMessage());
						e.printStackTrace();
					}
				}

			}
		} catch (SQLException e) {
			e.printStackTrace();
		} finally {
			try {
				con.close();
				stmt.close();
				rs.close();
			} catch (SQLException e) {
				e.printStackTrace();
			}
		}

		System.out.println("Here is the result map: " + ResultMap);
		return ResultMap;
	}

	public Map<String, String> FetchOtherAdvanceData(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");

		String sql = "select ADVANCE_CAT, AMOUNT, NO_OF_TIMES_AD_TAKEN, INT_RATE, TO_CHAR(REPAY_START_DATE,'DD-Mon-YYYY')REPAY_START_DATE, TO_CHAR(LAST_DATE_ADV_GRNT,'DD-Mon-YYYY')LAST_DATE_ADV_GRNT, GUARANTOR_NAME, GUARANTOR_PF, GUARANTOR_DESG, GUARANTOR_POSTING, INSTALLMENT_AMT from table(pkg_hrm.fn_get_OtherAdvanceInfo(?,?,?))";

		Connection con = dataSourceInf.OpenConnection();
		PreparedStatement stmt = null;
		ResultSet rs = null;
		try {
			stmt = con.prepareStatement(sql);
			stmt.setString(1, DataMap.get("EmployeeId").toString());
			stmt.setString(2, DataMap.get("AdvanceCategory").toString());
			stmt.setString(3, DataMap.get("SerialNo").toString());
			rs = stmt.executeQuery();
			if (rs.next()) {
				ResultSetMetaData rsmd = rs.getMetaData();
				for (int i = 1; i <= rsmd.getColumnCount(); i++) {
					try {
						ResultMap.put(rsmd.getColumnName(i),
								StringUtils.isBlank(rs.getObject(i).toString()) ? "" : rs.getObject(i).toString());
					} catch (Exception e) {
						System.out.println(rsmd.getColumnName(i) + "--" + e.getMessage());
						e.printStackTrace();
					}
				}

			}
		} catch (SQLException e) {
			e.printStackTrace();
		} finally {
			try {
				con.close();
				stmt.close();
				rs.close();
			} catch (SQLException e) {
				e.printStackTrace();
			}
		}

		System.out.println("Here is the result map: " + ResultMap);
		return ResultMap;
	}

	public Map<String, String> InsertUpdateHBAdvance(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
		// System.out.println(DataMap);

		Connection con = null;
		CallableStatement cstmt = null;
		try {
			// ApplicationLog.LMSLoging(DataMap,"Disburse");
			con = dataSourceInf.OpenConnection();
			cstmt = con
					.prepareCall("CALL pkg_hrm.sp_insert_update_hb_advance(?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)");
			cstmt.setString(1, DataMap.get("EmployeeId").toString());
			// cstmt.setString(2, DataMap.get("EmpName").toString());
			cstmt.setString(2, DataMap.get("Category").toString());
			cstmt.setString(3, DataMap.get("SerialNo").toString());
			cstmt.setString(4, DataMap.get("Amount").toString());
			cstmt.setString(5, DataMap.get("Purpose").toString());
			cstmt.setString(6, DataMap.get("MortgageInfo").toString());
			cstmt.setString(7, DataMap.get("DeedNo").toString());
			cstmt.setString(8, DataMap.get("DateOfReg").toString());
			cstmt.setString(9, DataMap.get("SubRegiOffice").toString());
			cstmt.setString(10, DataMap.get("GuarantorName").toString());
			cstmt.setString(11, DataMap.get("GuarantorPF").toString());
			cstmt.setString(12, DataMap.get("Designation").toString());
			cstmt.setString(13, DataMap.get("Posting").toString());
			cstmt.setString(14, DataMap.get("AddressOfProperty").toString());
			cstmt.setString(15, DataMap.get("NoOfMortgageChange").toString());
			cstmt.setString(16, DataMap.get("RateOfInterest").toString());
			cstmt.setString(17, DataMap.get("RepaymentStartDate").toString());
			cstmt.setString(18, DataMap.get("LastDateOfAdvanceGrant").toString());
			cstmt.setString(19, DataMap.get("Installment").toString());
			cstmt.registerOutParameter(20, java.sql.Types.VARCHAR);
			cstmt.registerOutParameter(21, java.sql.Types.VARCHAR);
			cstmt.execute();
			String error = cstmt.getString(20);
			String Message = cstmt.getString(21);
			if (error != null) {
				ResultMap.put("ERROR_MSG", error);
			} else {
				ResultMap.put("SUCCESS", Message);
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

	public Map<String, String> InsertUpdateOtherAdvance(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
		// System.out.println("!!!Into the method: "+DataMap);

		Connection con = null;
		CallableStatement cstmt = null;
		try {
			// ApplicationLog.LMSLoging(DataMap,"Disburse");
			con = dataSourceInf.OpenConnection();
			cstmt = con.prepareCall("CALL pkg_hrm.sp_insert_update_other_advance(?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)");
			cstmt.setString(1, DataMap.get("EmployeeId").toString());
			cstmt.setString(2, DataMap.get("AdvanceCategory").toString());
			cstmt.setString(3, DataMap.get("SerialNo").toString());
			cstmt.setString(4, DataMap.get("Amount").toString());
			cstmt.setString(5, DataMap.get("NoOfTimesAdvanceTaken").toString());
			cstmt.setString(6, DataMap.get("RateOfInterest").toString());
			cstmt.setString(7, DataMap.get("RepaymentStartDate").toString());
			cstmt.setString(8, DataMap.get("LastDateOfAdvanceGrant").toString());
			cstmt.setString(9, DataMap.get("GuarantorName").toString());
			cstmt.setString(10, DataMap.get("GuarantorPF").toString());
			cstmt.setString(11, DataMap.get("Designation").toString());
			cstmt.setString(12, DataMap.get("Posting").toString());
			cstmt.setString(13, DataMap.get("InstallmentAmount").toString());
			cstmt.registerOutParameter(14, java.sql.Types.VARCHAR);
			cstmt.registerOutParameter(15, java.sql.Types.VARCHAR);
			cstmt.execute();
			String error = cstmt.getString(14);
			String Message = cstmt.getString(15);
			if (error != null) {
				ResultMap.put("ERROR_MSG", error);
			} else {
				ResultMap.put("SUCCESS", Message);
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
		System.out.println("Here is the datamap :" + DataMap);
		return ResultMap;
	}

	public Map<String, String> FetchDeductionData(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");

		String sql = "select * from table(pkg_hrm.fn_get_DeductionInfo(?,?,?,?,?))";

		Connection con = dataSourceInf.OpenConnection();
		PreparedStatement stmt = null;
		ResultSet rs = null;
		try {
			stmt = con.prepareStatement(sql);
			stmt.setString(1, DataMap.get("EmployeeId").toString());
			stmt.setString(2, DataMap.get("Year").toString());
			stmt.setString(3, DataMap.get("Month").toString());
			stmt.setString(4, DataMap.get("DeductionType").toString());
			stmt.setString(5, DataMap.get("SerialNo").toString());
			rs = stmt.executeQuery();
			if (rs.next()) {
				ResultSetMetaData rsmd = rs.getMetaData();
				for (int i = 1; i <= rsmd.getColumnCount(); i++) {
					try {
						ResultMap.put(rsmd.getColumnName(i),
								StringUtils.isBlank(rs.getObject(i).toString()) ? "" : rs.getObject(i).toString());
					} catch (Exception e) {
						System.out.println(rsmd.getColumnName(i) + "--" + e.getMessage());
						e.printStackTrace();
					}
				}

			}
		} catch (SQLException e) {
			e.printStackTrace();
		} finally {
			try {
				con.close();
				stmt.close();
				rs.close();
			} catch (SQLException e) {
				e.printStackTrace();
			}
		}

		System.out.println("Here is the result map: " + ResultMap);
		return ResultMap;
	}

	public Map<String, String> InsertUpdateDeduction(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
		// System.out.println("!!!Into the method: "+DataMap);

		Connection con = null;
		CallableStatement cstmt = null;
		try {
			// ApplicationLog.LMSLoging(DataMap,"Disburse");
			con = dataSourceInf.OpenConnection();
			cstmt = con.prepareCall("CALL pkg_hrm.sp_insert_update_deduction(?,?,?,?,?,?,?,?,?,?,?)");
			cstmt.setString(1, DataMap.get("EmployeeId").toString());
			cstmt.setString(2, DataMap.get("Year").toString());
			cstmt.setString(3, DataMap.get("Month").toString());
			cstmt.setString(4, DataMap.get("EffectiveDate").toString());
			cstmt.setString(5, DataMap.get("SerialNo").toString());
			cstmt.setString(6, DataMap.get("DeductionType").toString());
			cstmt.setString(7, DataMap.get("Deduction").toString());
			cstmt.setString(8, DataMap.get("PFAdvanceDeduction").toString());
			cstmt.setString(9, DataMap.get("User_Id").toString());
			cstmt.registerOutParameter(10, java.sql.Types.VARCHAR);
			cstmt.registerOutParameter(11, java.sql.Types.VARCHAR);
			cstmt.execute();
			String error = cstmt.getString(10);
			String Message = cstmt.getString(11);
			if (error != null) {
				ResultMap.put("ERROR_MSG", error);
			} else {
				ResultMap.put("SUCCESS", Message);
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
		System.out.println("Here is the datamap :" + DataMap);
		return ResultMap;
	}

	public Map<String, String> FetchVoucherData(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");

		String sql = "select to_char(CAL_DATE,'DD-MON-YYYY')CAL_DATE,PRIN_DB,PRIN_CR,INT_DB,INT_CR,PURPOSE from table(pkg_elms.fn_get_VoucherInfo(?,?,?,?))";

		Connection con = dataSourceInf.OpenConnection();
		PreparedStatement stmt = null;
		ResultSet rs = null;
		try {
			stmt = con.prepareStatement(sql);
			stmt.setString(1, DataMap.get("EmployeeId").toString());
			stmt.setString(2, DataMap.get("AdvanceType").toString());
			stmt.setString(3, DataMap.get("VoucherDate").toString());
			stmt.setString(4, DataMap.get("AdvanceCategory").toString());
			rs = stmt.executeQuery();
			if (rs.next()) {
				ResultSetMetaData rsmd = rs.getMetaData();
				for (int i = 1; i <= rsmd.getColumnCount(); i++) {
					try {
						ResultMap.put(rsmd.getColumnName(i),
								StringUtils.isBlank(rs.getObject(i).toString()) ? "" : rs.getObject(i).toString());
					} catch (Exception e) {
						System.out.println(rsmd.getColumnName(i) + "--" + e.getMessage());
						e.printStackTrace();
					}
				}

			}
		} catch (SQLException e) {
			e.printStackTrace();
		} finally {
			try {
				con.close();
				stmt.close();
				// rs.close();
			} catch (SQLException e) {
				e.printStackTrace();
			}
		}

		System.out.println("Here is the result map: " + ResultMap);
		return ResultMap;
	}

	public Map<String, String> InsertUpdateVoucher(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
		// System.out.println("!!!Into the method: "+DataMap);

		Connection con = null;
		CallableStatement cstmt = null;
		try {
			// ApplicationLog.LMSLoging(DataMap,"Disburse");
			con = dataSourceInf.OpenConnection();
			cstmt = con.prepareCall("CALL pkg_elms.sp_insert_update_voucher(?,?,?,?,?,?,?,?,?,?,?,?,?)");
			cstmt.setString(1, DataMap.get("EmployeeId").toString());
			cstmt.setString(2, DataMap.get("AdvanceType").toString());
			cstmt.setString(3, DataMap.get("VoucherDate").toString());
			cstmt.setString(4, DataMap.get("AdvanceCategory").toString());
			cstmt.setString(5, DataMap.get("CalDate").toString());
			cstmt.setString(6, DataMap.get("PrinDb").toString());
			cstmt.setString(7, DataMap.get("PrinCr").toString());
			cstmt.setString(8, DataMap.get("IntDb").toString());
			cstmt.setString(9, DataMap.get("IntCr").toString());
			cstmt.setString(10, DataMap.get("Purpose").toString());
			cstmt.setString(11, DataMap.get("User_Id").toString());
			cstmt.registerOutParameter(12, java.sql.Types.VARCHAR);
			cstmt.registerOutParameter(13, java.sql.Types.VARCHAR);
			cstmt.execute();
			String error = cstmt.getString(12);
			String Message = cstmt.getString(13);
			if (error != null) {
				ResultMap.put("ERROR_MSG", error);
			} else {
				ResultMap.put("SUCCESS", Message);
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
		System.out.println("Here is the datamap :" + DataMap);
		return ResultMap;
	}

	public Map<String, String> FetchHblDisburseData(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");

		String sql = "select SL, TO_CHAR(ISSUE_DATE,'DD-MON-YYYY')ISSUE_DATE,   \r\n"
				+ "TO_CHAR(DELIVERY_DATE,'DD-MON-YYYY')DELIVERY_DATE,   \r\n" + "AMOUNT    \r\n"
				+ "from table(PKG_ELMS.fn_get_hb_disburse_info(?,?,?))";
		Connection con = dataSourceInf.OpenConnection();

		PreparedStatement cstmt = null;
		ResultSet rs = null;

		try {
			cstmt = con.prepareStatement(sql);
			cstmt.setString(1, DataMap.get("PF").toString());
			cstmt.setString(2, DataMap.get("AdvType").toString());
			cstmt.setString(3, DataMap.get("SL").toString());
			rs = cstmt.executeQuery();
			if (rs.next()) {
				ResultSetMetaData rsmd = rs.getMetaData();
				for (int i = 1; i <= rsmd.getColumnCount(); i++) {
					try {
						Object value = rs.getObject(i);
						/*
						 * if (value == null) { value = "N/A"; }
						 */
						ResultMap.put(rsmd.getColumnName(i),
								StringUtils.isBlank(value.toString()) ? "" : value.toString());
					} catch (Exception e) {
						// System.out.println(rsmd.getColumnName(i) + "--" + e.getMessage());
					}
				}
			} else {
				ResultMap.put("ERROR_MSG", "HB Disburse Details not Found!");
			}
		} catch (SQLException e) {
			e.printStackTrace();
		} finally {
			try {
				con.close();
				cstmt.close();
				// rs.close();
			} catch (SQLException e) {
				e.printStackTrace();
			}
		}
		return ResultMap;
	}

	public Map<String, String> HB_Disburse_Insert(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
		ResultMap.put("SUCCESS", "");

		// ApplicationLog.LMSLoging(DataMap,"HbDisburseInfo");
		Connection con = null;
		CallableStatement cstmt = null;
		try {
			con = dataSourceInf.OpenConnection();
			cstmt = con.prepareCall("CALL PKG_ELMS.sp_hb_disburse(?,?,?,?,?, ?,?,?,?,?)");

			cstmt.setString(1, DataMap.get("OfficeCode").toString());
			cstmt.setString(2, DataMap.get("PF").toString());
			cstmt.setString(3, DataMap.get("SL").toString());
			cstmt.setString(4, DataMap.get("AdvType").toString());
			cstmt.setString(5, DataMap.get("IssueDate").toString());
			cstmt.setString(6, DataMap.get("DeliveryDate").toString());
			cstmt.setString(7, DataMap.get("Amount").toString());

			cstmt.setString(8, DataMap.get("User_Id").toString());

			cstmt.registerOutParameter(9, java.sql.Types.VARCHAR);
			cstmt.registerOutParameter(10, java.sql.Types.VARCHAR);
			cstmt.execute();
			String error = cstmt.getString(9);
			String message = cstmt.getString(10);
			if (error != null) {
				ResultMap.put("ERROR_MSG", error);
			} else
				ResultMap.put("SUCCESS", message);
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

}
