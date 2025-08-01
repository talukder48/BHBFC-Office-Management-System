
package project.validators;
/*Optimization Done*/
import project.Common.Interface.*;
import project.Common.Model.ServiceUrl;
import project.Common.Service.BhbfcServiceImp;
import project.Common.Service.ConvertMetaDataImp;
import project.Common.Service.DataSourceInfImp;
import project.Common.Service.FetchDataImp;
import project.Common.Service.ServicePropertiesImp;

import java.io.IOException;
import java.io.Reader;
import java.sql.CallableStatement;
import java.sql.Clob;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.ResultSetMetaData;
import java.sql.SQLException;
import java.sql.Types;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.Map;
import java.util.StringTokenizer;

import org.apache.commons.lang.StringUtils;
import project.Utilities.ApplicationLog;

public class LmsEntryValidation {
	Map<String, String> ResultMap = new HashMap<String, String>();
	ConvertMetaData ConvertMetaData=new ConvertMetaDataImp();
	FetchData  FetchDataImp=new FetchDataImp();
	DataSourceInf dataSourceInf=new DataSourceInfImp();
	BhbfcService bhbfcService=new BhbfcServiceImp();
	ServiceProperties servicePropertiesImp=new ServicePropertiesImp();
	public LmsEntryValidation() {
		ResultMap.clear();
	}

	public Map<String, String> FetchBorrowerName(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
		
		String sql = "select name1,PRODUCT_NATURE,resc_no from " + "table(pkg_loan_entry.fn_get_loan_info(?,?))";
		Connection con = dataSourceInf.OpenConnection();
		PreparedStatement cstmt = null;
		ResultSet rs = null;

		try {
			cstmt = con.prepareStatement(sql);
			cstmt.setString(1, DataMap.get("OfficeCode").toString());
			cstmt.setString(2, DataMap.get("LoanCode").toString());
			rs = cstmt.executeQuery();
			ResultMap.putAll(ConvertMetaData.ParseMetaData(rs));
			if (ResultMap.get("ERROR_MSG").equalsIgnoreCase("NDF")) {
				ResultMap.put("ERROR_MSG", "Invalid Account NUmber !!");
			}			
		} catch (SQLException e) {
			e.printStackTrace();
		} finally {
			try {
				con.close();
				cstmt.close();
				rs.close();
			} catch (SQLException e) {
				e.printStackTrace();
			}
		}
		return ResultMap;
	}

	public Map<String, String> FetchBankName(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
		
		String sql = "select k.bk_code,k.bk_desc||' ('||BK_ADD1||')' bk_desc from lms_bank k where k.bk_code=?";
		Connection con = dataSourceInf.OpenConnection();
		PreparedStatement cstmt = null;
		ResultSet rs = null;

		try {
			cstmt = con.prepareStatement(sql);
			cstmt.setString(1, DataMap.get("BankCode").toString());

			rs = cstmt.executeQuery();
			ResultMap.putAll(ConvertMetaData.ParseMetaData(rs));			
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

	public Map<String, String> FetchinstallmentData(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
		
		String sql = "select BANK,MEMO_NO," + "TO_CHAR(PAY_DATE, 'DD-MON-YYYY')PAY_DATE," + "PAY_AMT," + "PURPOSE,IDCP"
				+ " from table(pkg_loan_entry.fn_fetch_memo_info(?,?,?,?))";
		Connection con = dataSourceInf.OpenConnection();
		PreparedStatement cstmt = null;
		ResultSet rs = null;

		try {
			cstmt = con.prepareStatement(sql);
			cstmt.setString(1, DataMap.get("OfficeCode").toString());
			cstmt.setString(2, DataMap.get("LoanCode").toString());
			cstmt.setString(3, DataMap.get("MemoNo").toString());
			cstmt.setString(4, DataMap.get("PayDate").toString());

			rs = cstmt.executeQuery();
			ResultMap.putAll(ConvertMetaData.ParseMetaData(rs));
			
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

	public Map<String, String> FetchinstallmentDataNew(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
		
		String sql = "select BANK,MEMO_NO," + "TO_CHAR(PAY_DATE, 'DD-MON-YYYY')PAY_DATE," + "PAY_AMT," + "PURPOSE,IDCP,((select d.glname from as_glcodelist d where d.glcode=BANKHEAD)|| ':' || BANKHEAD) BANKHEAD "
				+ " from table(pkg_loan_entry.fn_fetch_memo_info_new(?,?,?,?))";
		Connection con = dataSourceInf.OpenConnection();
		PreparedStatement cstmt = null;
		ResultSet rs = null;

		try {
			cstmt = con.prepareStatement(sql);
			cstmt.setString(1, DataMap.get("OfficeCode").toString());
			cstmt.setString(2, DataMap.get("LoanCode").toString());
			cstmt.setString(3, DataMap.get("MemoNo").toString());
			cstmt.setString(4, DataMap.get("PayDate").toString());

			rs = cstmt.executeQuery();
			ResultMap.putAll(ConvertMetaData.ParseMetaData(rs));
					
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

	public Map<String, String> InsertUpdateMemoData(Map DataMap) {
		
		Connection con = null;
		CallableStatement cstmt = null;
		ResultMap.put("ERROR_MSG", "");
		try {
			ApplicationLog.LMSLoging(DataMap, "Installment");
			con = dataSourceInf.OpenConnection();
			cstmt = con.prepareCall("CALL pkg_loan_entry.sp_memo_insert_update(?,?,?, ?,?,?, ?,?,?, ?,?)");
			cstmt.setString(1, DataMap.get("BankCode").toString());
			cstmt.setString(2, DataMap.get("LoanCode").toString());
			cstmt.setString(3, DataMap.get("OfficeCode").toString());
			cstmt.setString(4, DataMap.get("MemoNo").toString());
			cstmt.setString(5, DataMap.get("PayDate").toString());
			cstmt.setString(6, DataMap.get("PayAmount").toString());
			cstmt.setString(7, DataMap.get("Purpose").toString());
			cstmt.setString(8, DataMap.get("User_Id").toString());
			cstmt.setString(9, DataMap.get("Idcp").toString());
			cstmt.registerOutParameter(10, java.sql.Types.VARCHAR);
			cstmt.registerOutParameter(11, java.sql.Types.VARCHAR);
			cstmt.execute();
			String error = cstmt.getString(10);
			String msg = cstmt.getString(11);
			
			if (error != null) {
				ResultMap.put("ERROR_MSG", error);
			} else
				ResultMap.put("SUCCESS", msg);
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
	
	public Map<String, String> InsertUpdateMemoDataNew(Map DataMap) {
		
		Connection con = null;
		CallableStatement cstmt = null;
		ResultMap.put("ERROR_MSG", "");
		try {
			ApplicationLog.LMSLoging(DataMap, "Installment");
			con = dataSourceInf.OpenConnection();
			cstmt = con.prepareCall("CALL pkg_loan_entry.sp_memo_insert_update_new(?,?,?, ?,?,?, ?,?,?, ?,?,?,?)");
			cstmt.setString(1, DataMap.get("BankCode").toString());
			cstmt.setString(2, DataMap.get("LoanCode").toString());
			cstmt.setString(3, DataMap.get("OfficeCode").toString());
			cstmt.setString(4, DataMap.get("MemoNo").toString());
			cstmt.setString(5, DataMap.get("PayDate").toString());
			cstmt.setString(6, DataMap.get("PayAmount").toString());
			cstmt.setString(7, DataMap.get("Purpose").toString());
			cstmt.setString(8, DataMap.get("User_Id").toString());
			cstmt.setString(9, DataMap.get("Idcp").toString());
			cstmt.registerOutParameter(10, java.sql.Types.VARCHAR);
			cstmt.registerOutParameter(11, java.sql.Types.VARCHAR);
			cstmt.setString(12, DataMap.get("glcode").toString());
			cstmt.setString(13, DataMap.get("LoggedBranch").toString());
			cstmt.execute();
			String error = cstmt.getString(10);
			String msg = cstmt.getString(11);
			if (error != null) {
				ResultMap.put("ERROR_MSG", error);
			} else
				ResultMap.put("SUCCESS", msg);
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

	public Map<String, String> FetchLoanCodeValidationData(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");

		if (DataMap.get("OfficeCode").toString().equals(null) || DataMap.get("OfficeCode").toString().equals("")
				|| DataMap.get("OfficeCode").toString() == "" || DataMap.get("OfficeCode").toString() == null) {
			ResultMap.put("ERROR_MSG", "Session Time Out!! Please log In again");
		} else {
			

			String sql = "select NAME1 from table(pkg_loan_entry.fn_get_loan_info(?,?))";

			Connection con = dataSourceInf.OpenConnection();
			PreparedStatement stmt = null;
			ResultSet rs = null;
			try {
				stmt = con.prepareStatement(sql);
				stmt.setString(1, DataMap.get("OfficeCode").toString());
				stmt.setString(2, DataMap.get("LoanCode").toString());
				rs = stmt.executeQuery();
				ResultMap.putAll(ConvertMetaData.ParseMetaData(rs));
				
			} catch (SQLException e) {
				e.printStackTrace();
			} finally {
				try {
					con.close();
					stmt.close();
					//rs.close();
				} catch (SQLException e) {
					e.printStackTrace();
				}
			}
		}
		System.out.println(ResultMap);
		return ResultMap;
	}

	public Map<String, String> FetchLoanDisburseData(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");

		if (DataMap.get("OfficeCode").toString().equals(null) || DataMap.get("OfficeCode").toString().equals("")
				|| DataMap.get("OfficeCode").toString() == "" || DataMap.get("OfficeCode").toString() == null) {
			ResultMap.put("ERROR_MSG", "Session Time Out!! Please log In again");
		} else {
			
			System.out.println("new");
			String sql = "select  NO_OF_DISB, DISB_COMP, TO_CHAR(ISSU_DATE,'DD-Mon-YYYY')ISSU_DATE, TO_CHAR(DELV_DATE,'DD-Mon-YYYY')DELV_DATE, DISB_AMT, CHEQUE_NO  from table(pkg_loan_entry.fn_get_disburse_info(?, ?, ?, ?))";

			Connection con = dataSourceInf.OpenConnection();
			PreparedStatement stmt = null;
			ResultSet rs = null;
			try {
				stmt = con.prepareStatement(sql);
				stmt.setString(1, DataMap.get("OfficeCode").toString());
				stmt.setString(2, DataMap.get("LoanCode").toString());
				stmt.setString(3, DataMap.get("DisbursementType").toString());
				stmt.setString(4, DataMap.get("NoOfDisburse").toString());
				rs = stmt.executeQuery();
				ResultMap.putAll(ConvertMetaData.ParseMetaData(rs));
			} catch (SQLException e) {
				e.printStackTrace();
			} finally {
				try {
					con.close();
					stmt.close();
					//rs.close();
				} catch (SQLException e) {
					e.printStackTrace();
				}
			}
		}
		System.out.println(ResultMap);
		return ResultMap;
	}

	public Map<String, String> FetchLoanDisburseDatanew(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");

		if (DataMap.get("OfficeCode").toString().equals(null) || DataMap.get("OfficeCode").toString().equals("")
				|| DataMap.get("OfficeCode").toString() == "" || DataMap.get("OfficeCode").toString() == null) {
			ResultMap.put("ERROR_MSG", "Session Time Out!! Please log In again");
		} else {
			

			String sql = "select  NO_OF_DISB, DISB_COMP, TO_CHAR(ISSU_DATE,'DD-Mon-YYYY')ISSU_DATE, TO_CHAR(DELV_DATE,'DD-Mon-YYYY')DELV_DATE, DISB_AMT, CHEQUE_NO,((select d.glname from as_glcodelist d where d.glcode=BANKHEAD)|| ':' || BANKHEAD) BANKHEAD,AUTH_ON  from table(pkg_loan_entry.fn_get_disburse_info_new(?, ?, ?, ?))";

			Connection con = dataSourceInf.OpenConnection();
			PreparedStatement stmt = null;
			ResultSet rs = null;
			try {
				stmt = con.prepareStatement(sql);
				stmt.setString(1, DataMap.get("OfficeCode").toString());
				stmt.setString(2, DataMap.get("LoanCode").toString());
				stmt.setString(3, DataMap.get("DisbursementType").toString());
				stmt.setString(4, DataMap.get("NoOfDisburse").toString());
				rs = stmt.executeQuery();
				ResultMap.putAll(ConvertMetaData.ParseMetaData(rs));
				
			} catch (SQLException e) {
				e.printStackTrace();
			} finally {
				try {
					con.close();
					stmt.close();
					//rs.close();
				} catch (SQLException e) {
					e.printStackTrace();
				}
			}
		}
		System.out.println(ResultMap);
		return ResultMap;
	}

	public Map<String, String> LastCheckValidation(Map DataMap) throws Exception {
		
		Connection con = null;
		CallableStatement cstmt = null;
		ResultMap.put("ERROR_MSG", "");
		try {
			con = dataSourceInf.OpenConnection();
			cstmt = con.prepareCall("CALL pkg_loan_entry.sp_Disburse_check(?,?,?)");
			cstmt.setString(1, DataMap.get("OfficeCode").toString());
			cstmt.setString(2, DataMap.get("LoanCode").toString());
			cstmt.registerOutParameter(3, java.sql.Types.VARCHAR);
			cstmt.execute();
			String msg = cstmt.getString(3);
			if (msg.equals("Complete")) {
				ResultMap.put("ERROR_MSG", "Disbursement Already Complete !!");
			} else {
				ResultMap.put("SUCCESS", "Disbursement Not Complete !!");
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

	public Map<String, String> PaymentDateValidation(Map DataMap) throws Exception {
		ResultMap.put("ERROR_MSG", "");
		
		String sql = " select f.activatation from as_finyear f where ? between f.start_date and f.end_date";
		Connection con = dataSourceInf.OpenConnection();
		ResultSet rs = null;
		PreparedStatement stmt = null;
		try {
			stmt = con.prepareStatement(sql);
			stmt.setString(1, DataMap.get("PayDate").toString());
			rs = stmt.executeQuery();
			if (rs.next()) {
				String activitation = rs.getString(1);
				if (!activitation.equals("Y")) {
					ResultMap.put("ERROR_MSG", "Payment Date does not exist in Fin year ");
				}
			} else {
				ResultMap.put("ERROR_MSG", "Payment Date does not exist in Fin year ");
			}

		} catch (SQLException e) {
			ResultMap.put("ERROR_MSG", e.getMessage().toString());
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

	public Map<String, String> FetchBankInfo(Map DataMap) throws Exception {

		ResultMap.put("ERROR_MSG", "");
		

		String sql = "select rtrim(xmlagg(xmlelement(e, bk_code || ':' || bk_desc, '#').extract('//text()') order by bk_code)\r\n"
				+ "             .getclobval(),\r\n" + "             '#') BANK_LIST\r\n"
				+ "  from (select bk_code, bk_desc\r\n"
				+ "          from (select k.bk_code, k.bk_desc || ' (' || BK_ADD1 || ')' bk_desc\r\n"
				+ "                  from lms_bank k\r\n" + "                 where k.loc_code = ?\r\n"
				+ "                   and PHY_LOG_FLAG = 'P'\r\n" + "                   union\r\n"
				+ "                   select k.bk_code, k.bk_desc || ' (' || BK_ADD1 || ')' bk_desc\r\n"
				+ "                  from lms_bank k\r\n" + "                 where PHY_LOG_FLAG = 'M'\r\n"
				+ "                   \r\n" + "                   ))\r\n" + " ORDER BY bk_code";
		Connection con = dataSourceInf.OpenConnection();
		ResultSet rs = null;
		PreparedStatement stmt = null;
		try {
			stmt = con.prepareStatement(sql);
			stmt.setString(1, DataMap.get("LoggedBranch").toString());
			rs = stmt.executeQuery();

			if (rs.next()) {
				Clob clob = rs.getClob("BANK_LIST");
				Reader r = clob.getCharacterStream();
				StringBuffer buffer = new StringBuffer();
				int ch;
				while ((ch = r.read()) != -1) {
					buffer.append("" + (char) ch);
				}
				ResultMap.put("BANK_LIST", buffer.toString());
			}

		} catch (SQLException e) {
			ResultMap.put("ERROR_MSG", e.getMessage().toString());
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

	public Map<String, String> UpdateLoanDisburseData(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
		System.out.println(DataMap);
		
		Connection con = null;
		CallableStatement cstmt = null;
		try {
			ApplicationLog.LMSLoging(DataMap, "Disburse");
			con = dataSourceInf.OpenConnection();
			cstmt = con.prepareCall("CALL pkg_loan_entry.sp_loan_disburse_data(?,?,?,?,?,?,?,?,?,?,?)");
			cstmt.setString(1, DataMap.get("OfficeCode").toString());
			cstmt.setString(2, DataMap.get("LoanCode").toString());
			cstmt.setString(3, DataMap.get("IssueDate").toString());
			cstmt.setString(4, DataMap.get("Amount").toString());
			cstmt.setString(5, DataMap.get("ChequeNo").toString());
			cstmt.setString(6, DataMap.get("NoOfDisburse").toString());
			cstmt.setString(7, DataMap.get("DeliveryDate").toString());
			cstmt.setString(8, DataMap.get("DisbursementType").toString());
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

		return ResultMap;
	}

	public Map<String, String> UpdateLoanDisburseDatanew(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
		System.out.println(DataMap);
		
		Connection con = null;
		CallableStatement cstmt = null;
		try {
			ApplicationLog.LMSLoging(DataMap, "Disburse");
			con = dataSourceInf.OpenConnection();
			cstmt = con.prepareCall("CALL pkg_loan_entry.sp_loan_disburse_data_new(?,?,?,?,?,?,?,?,?,?,?)");
			cstmt.setString(1, DataMap.get("OfficeCode").toString());
			cstmt.setString(2, DataMap.get("LoanCode").toString());
			cstmt.setString(3, DataMap.get("IssueDate").toString());
			cstmt.setString(4, DataMap.get("Amount").toString());
			cstmt.setString(5, DataMap.get("ChequeNo").toString());
			cstmt.setString(6, DataMap.get("NoOfDisburse").toString());
			cstmt.setString(7, DataMap.get("DeliveryDate").toString());
			/*cstmt.setString(8, DataMap.get("DisbursementType").toString());*/
			cstmt.setString(8, DataMap.get("User_Id").toString());
			cstmt.registerOutParameter(9, java.sql.Types.VARCHAR);
			cstmt.registerOutParameter(10, java.sql.Types.VARCHAR);
			cstmt.setString(11, DataMap.get("glcode").toString());
			cstmt.execute();
			String error = cstmt.getString(9);
			String Message = cstmt.getString(10);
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

	public Map<String, String> FetchLoanData(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
		
		String sql = "select LOAN_CODE, NAME1, NAME2, F_NAME, H_NAME, M_NAME,GENDER,DEED, DEED_BORROWER_NAME, DEED_LOAN_CODE,\r\n"
				+ "       M_ADD1||M_ADD2||M_ADD3 M_ADD, PHONE_RES, PHONE_OFF, CELL_NO,\r\n"
				+ "       S_ADD1||S_ADD2||S_ADD3 S_ADD, EMAIL, PROJ_CODE, NID1,S_DIST_CODE || ':' || ( select d.dist_desc from lms_district d where d.dist_code=S_DIST_CODE) S_DIST_CODE,\r\n"
				+ "       NID2, S_THANA_CODE || ':' ||  (select t.thana_desc from lms_thana t where t.dist_code=S_DIST_CODE and t.thana_code=S_THANA_CODE) S_THANA_CODE,TIN_NO,PROFESSION,BANK_NAME,BANK_ACCOUNT_NO from table(pkg_loan_entry.fn_get_loan_info(?,?))\r\n"
				+ "       ";
		Connection con = dataSourceInf.OpenConnection();
		PreparedStatement cstmt = null;
		ResultSet rs = null;

		try {
			cstmt = con.prepareStatement(sql);
			cstmt.setString(1, DataMap.get("OfficeCode").toString());
			cstmt.setString(2, DataMap.get("LoanCode").toString());

			rs = cstmt.executeQuery();
			if (rs.next()) {
				ResultSetMetaData rsmd = rs.getMetaData();
				for (int i = 1; i <= rsmd.getColumnCount(); i++) {
					try {
						Object value = rs.getObject(i);
						if (value == null) {
							value = "N/A";
						}
						ResultMap.put(rsmd.getColumnName(i),StringUtils.isBlank(value.toString()) ? "" : value.toString());
					} catch (Exception e) {
						// System.out.println(rsmd.getColumnName(i) + "--" + e.getMessage());
					}
				}
			} else {
				ResultMap.put("ERROR_MSG", "Personal Information not Found!");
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

	public Map<String, String> FetchDeedLoanData(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
		
		String sql = "select LOAN_CODE, NAME1, NAME2\r\n" + "   from table(pkg_loan_entry.fn_get_loan_info(?,?))\r\n"
				+ "       ";
		Connection con = dataSourceInf.OpenConnection();
		PreparedStatement cstmt = null;
		ResultSet rs = null;

		try {
			cstmt = con.prepareStatement(sql);
			cstmt.setString(1, DataMap.get("OfficeCode").toString());
			cstmt.setString(2, DataMap.get("LoanCode2").toString());
			rs = cstmt.executeQuery();
			
			
			
			if (rs.next()) {
				ResultSetMetaData rsmd = rs.getMetaData();
				for (int i = 1; i <= rsmd.getColumnCount(); i++) {
					try {
						Object value = rs.getObject(i);
						ResultMap.put(rsmd.getColumnName(i),
								StringUtils.isBlank(value.toString()) ? "" : value.toString());
					} catch (Exception e) {
						// System.out.println(rsmd.getColumnName(i) + "--" + e.getMessage());
					}
				}
			} else {
				ResultMap.put("ERROR_MSG", "No Such LoanCode Exists!");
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

	public Map<String, String> InsertUpdateData(Map DataMap) {
		
		Connection con = null;
		CallableStatement cstmt = null;
		ResultMap.put("ERROR_MSG", "");
		ApplicationLog.LMSLoging(DataMap, "GovtLoanMisc");

		try {
			con = dataSourceInf.OpenConnection();
			cstmt = con.prepareCall("CALL pkg_loan_entry.sp_govt_insert_update(?,?,?, ?,?,?, ?,?,?,?,?)");

			cstmt.setString(1, DataMap.get("OfficeCode").toString());
			// cstmt.setString(2, DataMap.get("BranchName").toString());
			cstmt.setString(2, DataMap.get("LoanCode").toString());
			cstmt.setString(3, DataMap.get("PrinInst").toString());
			cstmt.setString(4, DataMap.get("IntInst").toString());
			cstmt.setString(5, DataMap.get("RepayDate").toString());
			cstmt.setString(6, DataMap.get("G_IntRate").toString());
			cstmt.setString(7, DataMap.get("G_IntAmount").toString());
			cstmt.setString(8, DataMap.get("GracePeriod").toString());
			cstmt.setString(9, DataMap.get("PRLDate").toString());

			cstmt.registerOutParameter(10, java.sql.Types.VARCHAR);
			cstmt.registerOutParameter(11, java.sql.Types.VARCHAR);
			cstmt.execute();
			String error = cstmt.getString(10);
			String msg = cstmt.getString(11);
			if (error != null) {
				ResultMap.put("ERROR_MSG", "Error in insert/Update");
			} else
				ResultMap.put("SUCCESS", msg);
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

	public Map<String, String> InsertUpdateLoanData(Map DataMap) {
		
		Connection con = null;
		CallableStatement cstmt = null;
		ResultMap.put("ERROR_MSG", "");
		ApplicationLog.LMSLoging(DataMap, "BorrowerBasicInfo");

		try {
			con = dataSourceInf.OpenConnection();
			cstmt = con.prepareCall(
					"CALL pkg_loan_entry.sp_loan_personal_data(?,?,?, ?,?,?, ?,?,?, ?,?,?, ?,?,?, ?,?,?, ?,?,?, ?,?,?, ?,?,?, ?,?,?)");

			cstmt.setString(1, DataMap.get("OfficeCode").toString());
			cstmt.setString(2, DataMap.get("LoanCode").toString());
			cstmt.setString(3, DataMap.get("BorrowerName").toString());
			cstmt.setString(4, DataMap.get("JointBorrower").toString());
			cstmt.setString(5, DataMap.get("FatherName").toString());
			cstmt.setString(6, DataMap.get("HusbandName").toString());
			cstmt.setString(7, DataMap.get("MotherName").toString());
			cstmt.setString(8, DataMap.get("MailingAddress").toString());
			cstmt.setString(9, DataMap.get("PhoneRes").toString());
			cstmt.setString(10, DataMap.get("PhoneOff").toString());
			cstmt.setString(11, DataMap.get("MobileNo").toString());
			cstmt.setString(12, DataMap.get("SiteAddress").toString());
			cstmt.setString(13, DataMap.get("Email").toString());
			cstmt.setString(14, DataMap.get("ProjCode").toString());
			cstmt.setString(15, DataMap.get("NID1").toString());
			cstmt.setString(16, DataMap.get("DistrictCode").toString());
			cstmt.setString(17, DataMap.get("NID2").toString());
			cstmt.setString(18, DataMap.get("ThanaCode").toString());

			cstmt.registerOutParameter(19, java.sql.Types.VARCHAR);
			cstmt.registerOutParameter(20, java.sql.Types.VARCHAR);
			cstmt.setString(21, DataMap.get("ProductNature").toString());
			cstmt.setString(22, DataMap.get("User_Id").toString());
			cstmt.setString(23, DataMap.get("TaxId").toString());
			cstmt.setString(24, DataMap.get("Profession").toString());
			cstmt.setString(25, DataMap.get("BankName").toString());
			cstmt.setString(26, DataMap.get("BankAccountNo").toString());
			cstmt.setString(27, DataMap.get("Gender").toString());
			cstmt.setString(28, DataMap.get("deed").toString());
			cstmt.setString(29, DataMap.get("Name").toString());
			cstmt.setString(30, DataMap.get("LoanCode2").toString());
			cstmt.execute();
			String error = cstmt.getString(19);
			String msg = cstmt.getString(20);
			if (error != null) {
				ResultMap.put("ERROR_MSG", error);
			} else
				ResultMap.put("SUCCESS", msg);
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

	public Map<String, String> FetchLoanData2(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");

		
		String sql = "";
		System.out.println("Page = " + DataMap.get("Page").toString());
		if (DataMap.get("Page").toString().equals("2")) {
			sql = "Select LOC_CODE, NAME1, LOAN_CODE, TO_CHAR(OPEN_DATE,'DD-MON-YYYY')OPEN_DATE, SANC_AMT, TO_CHAR(SANC_DATE,'DD-Mon-YYYY')SANC_DATE, LOAN_PERIOD, INT_RATE, SOURCE_LAND, FLAT,AREA_BUILD, NO_FLOOR, NO_UNIT, HB_EMPL, TO_CHAR(MORT_DATE,'DD-Mon-YYYY')MORT_DATE, MORT_DESC, GRATUITY, GA_REBATE, ADDITIONAL_INT, PROFESSION, BANK_NAME, BANK_ACCOUNT_NO, REFIX from table(pkg_loan_entry.fn_get_loan_info(?,?))";

		} else if (DataMap.get("Page").equals("3")) {
			sql = "Select LOC_CODE, NAME1, LOAN_CODE, OB_DESC, SECOND_MOD,TO_CHAR(SM_SANC_DT,'DD-MON-YYYY') SM_SANC_DT, SM_SAN_AMT, SM_BANK, (SM_BK_ADD1||SM_BK_ADD2||SM_BK_Add2) SM_BK_ADD1 from table(pkg_loan_entry.fn_get_loan_info(?,?))";

		}
		;

		// String sql = "Select LOC_CODE, LOAN_CODE,
		// TO_CHAR(OPEN_DATE,'DD-MON-YYYY')OPEN_DATE,SANC_AMT,
		// TO_CHAR(SANC_DATE,'DD-MON-YYYY')SANC_DATE, LOAN_PERIOD,INT_RATE, SOURCE_LAND,
		// FLAT, AREA_BUILD,NO_FLOOR, NO_UNIT, HB_EMPL,
		// TO_CHAR(MORT_DATE,'DD-Mon-YYYY')MORT_DATE,MORT_DESC, GRATUITY, GA_REBATE,
		// ADDITIONAL_INT, REFIX from table(pkg_loan_entry.fn_get_loan_info(?,?))";
		Connection con = dataSourceInf.OpenConnection();
		PreparedStatement cstmt = null;
		ResultSet rs = null;
		try {

			cstmt = con.prepareStatement(sql);
			cstmt.setString(1, DataMap.get("OfficeCode").toString());
			cstmt.setString(2, DataMap.get("LoanCode").toString());

			rs = cstmt.executeQuery();
			if (rs.next()) {
				ResultSetMetaData rsmd = rs.getMetaData();
				for (int i = 1; i <= rsmd.getColumnCount(); i++) {
					try {
						Object value = rs.getObject(i);
						System.out.println(value);
						if (value == null) {
							value = "N/A";
						}
						ResultMap.put(rsmd.getColumnName(i),
								StringUtils.isBlank(value.toString()) ? "" : value.toString());
					} catch (Exception e) {
						System.out.println(rsmd.getColumnName(i) + "--" + e.getMessage());
					}
				}
			} else {
				ResultMap.put("ERROR_MSG", "Invalid Account Number!");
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

	public Map<String, String> FetchGovtInformation(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
		
		String sql = "select name1,loan_code,prin_inst, int_inst,TO_CHAR(repay_date,'DD-MON-YYYY')repay_date,gov_int_rate_sub,\r\n"
				+ "gov_int_amt_sub,grace_period, TO_CHAR(prl_date,'DD-MON-YYYY')prl_date \r\n"
				+ "from table(pkg_loan_entry.fn_fetch_gov_misc_info(?,?))";

		Connection con = dataSourceInf.OpenConnection();
		PreparedStatement cstmt = null;
		ResultSet rs = null;
		try {
			cstmt = con.prepareStatement(sql);
			cstmt.setString(1, DataMap.get("OfficeCode").toString());
			cstmt.setString(2, DataMap.get("LoanCode").toString());

			rs = cstmt.executeQuery();
			if (rs.next()) {
				ResultSetMetaData rsmd = rs.getMetaData();
				for (int i = 1; i <= rsmd.getColumnCount(); i++) {
					try {
						Object value = rs.getObject(i);
						if (value == null) {
							value = "N/A";
						}
						ResultMap.put(rsmd.getColumnName(i),
								StringUtils.isBlank(value.toString()) ? "" : value.toString());
					} catch (Exception e) {
						// System.out.println(rsmd.getColumnName(i) + "--" + e.getMessage());
					}
				}
			} else {
				ResultMap.put("ERROR_MSG", "Personal Information not Found!");
			}
		} catch (Exception e) {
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
		System.out.println(ResultMap);
		return ResultMap;
	}

	public Map<String, String> UpdateInformation2(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
		
		System.out.println(DataMap);

		Connection con = null;
		CallableStatement cstmt = null;
		ApplicationLog.LMSLoging(DataMap, "BorrowerLoanInfo");
		try {
			con = dataSourceInf.OpenConnection();
			cstmt = con.prepareCall(
					"CALL pkg_loan_entry.SP_LOAN_INFORMATION(?,?,?,?, ?,?,?,?, ?,?,?,?, ?,?,?,?, ?,?,?,?,?)");
			cstmt.setString(1, DataMap.get("OfficeCode").toString());
			cstmt.setString(2, DataMap.get("LoanCode").toString());
			cstmt.setString(3, DataMap.get("AccountOpeningDate").toString());
			cstmt.setString(4, DataMap.get("SanctionAmount").toString());
			cstmt.setString(5, DataMap.get("SanctionDate").toString());
			cstmt.setString(6, DataMap.get("LoanPeriod").toString());
			cstmt.setString(7, DataMap.get("InterestRate").toString());
			cstmt.setString(8, DataMap.get("SourceOfLand").toString());
			cstmt.setString(9, DataMap.get("FlatLoan").toString());
			cstmt.setString(10, DataMap.get("AreaOfBuilding").toString());
			cstmt.setString(11, DataMap.get("NoOfFloor").toString());
			cstmt.setString(12, DataMap.get("TotalUnits").toString());
			cstmt.setString(13, DataMap.get("HbfcEmployee").toString());
			cstmt.setString(14, DataMap.get("AdditionalInterest").toString());
			cstmt.setString(15, DataMap.get("MortgageDate").toString());
			cstmt.setString(16, DataMap.get("MortgageDescription").toString());
			cstmt.setString(17, DataMap.get("Graduation").toString());
			cstmt.setString(18, DataMap.get("GaRebate").toString());
			cstmt.setString(19, DataMap.get("Refix").toString());
			cstmt.registerOutParameter(20, java.sql.Types.VARCHAR);
			cstmt.registerOutParameter(21, java.sql.Types.VARCHAR);
			cstmt.execute();
			String error = cstmt.getString(20);
			String message = cstmt.getString(21);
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

	public Map<String, String> UpdateInformation3(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
		ResultMap.put("SUCCESS", "");
		

		ApplicationLog.LMSLoging(DataMap, "BorrowerMiscInfo");
		Connection con = null;
		CallableStatement cstmt = null;
		try {
			con = dataSourceInf.OpenConnection();
			cstmt = con.prepareCall("CALL pkg_loan_entry.SP_LOAN_CRITERIA(?,?,?,?, ?,?,?,?, ?,?)");
			cstmt.setString(1, DataMap.get("OfficeCode").toString());
			cstmt.setString(2, DataMap.get("LoanCode").toString());
			double date = 0;
			double a = 0.0;

			cstmt.setString(3, DataMap.get("ObjectDescription").toString());
			cstmt.setString(4, DataMap.get("SecondMortgage").toString());

			cstmt.setString(5, DataMap.get("SecMortSanctionDate").toString());

			cstmt.setString(6, DataMap.get("SecMortSanctionAmount").toString());

			cstmt.setString(7, DataMap.get("SecMortBank").toString());
			cstmt.setString(8, DataMap.get("SecMortBankAddress").toString());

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

	public Map<String, String> FetchDisData(Map DataMap) throws Exception {

		ResultMap.put("ERROR_MSG", "");
		

		String sql = "select rtrim(xmlagg(xmlelement(e, dist_code || ':' || dist_desc, ',')"
				+ ".extract('//text()') order by dist_desc).getclobval(),',') "
				+ "district_code from lms_district ORDER BY dist_desc";
		Connection con = dataSourceInf.OpenConnection();
		ResultSet rs = null;
		PreparedStatement stmt = null;
		try {
			stmt = con.prepareStatement(sql);
			// stmt.setString(1, DataMap.get("loggedBranch").toString());
			rs = stmt.executeQuery();

			if (rs.next()) {
				Clob clob = rs.getClob("district_code");
				Reader r = clob.getCharacterStream();
				StringBuffer buffer = new StringBuffer();
				int ch;
				while ((ch = r.read()) != -1) {
					buffer.append("" + (char) ch);
				}
				ResultMap.put("GL_LIST", buffer.toString());
			}

		} catch (SQLException e) {
			ResultMap.put("ERROR_MSG", e.getMessage().toString());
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

	public Map<String, String> FetchThanaData(Map DataMap) throws Exception {

		ResultMap.put("ERROR_MSG", "");
		

		String sql = "select rtrim(xmlagg(xmlelement(e, thana_code || ':' || thana_desc, ',').extract('//text()') order by thana_desc).getclobval(),',') thana_code from lms_thana ORDER BY thana_desc";
		Connection con = dataSourceInf.OpenConnection();
		ResultSet rs = null;
		PreparedStatement stmt = null;
		try {
			stmt = con.prepareStatement(sql);
			rs = stmt.executeQuery();

			if (rs.next()) {
				Clob clob = rs.getClob("thana_code");
				Reader r = clob.getCharacterStream();
				StringBuffer buffer = new StringBuffer();
				int ch;
				while ((ch = r.read()) != -1) {
					buffer.append("" + (char) ch);
				}
				ResultMap.put("GL_LIST", buffer.toString());
			}

		} catch (SQLException e) {
			ResultMap.put("ERROR_MSG", e.getMessage().toString());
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

	public Map<String, String> FetchMaxSLData(Map DataMap) {
		// System.out.println(DataMap);
		ResultMap.put("ERROR_MSG", "");
		

		Connection con = dataSourceInf.OpenConnection();
		CallableStatement cstmt = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		try {
			cstmt = con.prepareCall("call pkg_loan_entry.sp_fetch_max_reshedule_sl(?,?,?)");

			cstmt.setString(1, DataMap.get("OfficeCode").toString());
			cstmt.setString(2, DataMap.get("LoanCode").toString());
			cstmt.registerOutParameter(3, Types.INTEGER);

			String sl = DataMap.get("ResSL").toString();
			// System.out.println(sl);
			int cur_sl = Integer.parseInt(sl);

			cstmt.executeUpdate();
			int max_sl = 0;
			max_sl = cstmt.getInt(3);

			cstmt.close();

			/// 2nd db call
			String sql = "select TO_CHAR(reshedule_start_date,'DD-MON-YYYY')reshedule_start_date,emi_amt,\r\n"
					+ "overdue_int_repay,reshedule_sl,time_extension from table(pkg_loan_entry.fn_fetch_reshedule_info(?,?,?))";
			pstmt = con.prepareStatement(sql);
			pstmt.setString(1, DataMap.get("OfficeCode").toString());
			pstmt.setString(2, DataMap.get("LoanCode").toString());
			pstmt.setInt(3, cur_sl);
			/*
			 * String sl =DataMap.get("ResSL").toString(); System.out.println(s); int cur_sl
			 * = Integer.parseInt(sl);
			 */

			if (max_sl == 0) {
				ResultMap.put("ERROR_MSG", "Borrower didn't rescheduled the account!");
			} else if (cur_sl == max_sl) {
				rs = pstmt.executeQuery();

				if (rs.next()) {
					ResultSetMetaData rsmd = rs.getMetaData();
					for (int i = 1; i <= rsmd.getColumnCount(); i++) {
						try {
							Object value = rs.getObject(i);
							if (value == null) {
								value = "N/A";
							}
							ResultMap.put(rsmd.getColumnName(i),
									StringUtils.isBlank(value.toString()) ? "" : value.toString());
						} catch (Exception e) {
							System.out.println(rsmd.getColumnName(i) + "--" + e.getMessage());
						}
					}
				} else {
					ResultMap.put("ERROR_MSG", "Something Went Wrong Fetching The Details!!!");
				}
			} else {
				ResultMap.put("ERROR_MSG", "SL No should be greater or equal to " + max_sl + "!");
			}

		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			try {
				con.close();
				cstmt.close();
				// pstmt.close();
				// rs.close();
			} catch (SQLException e) {
				e.printStackTrace();
			}
		}
		System.out.println(ResultMap);
		return ResultMap;
	}
	
	
	public Map<String, String> FetchMaxSLDataModify(Map DataMap) {
		// System.out.println(DataMap);
		ResultMap.put("ERROR_MSG", "");
		

		Connection con = dataSourceInf.OpenConnection();
		CallableStatement cstmt = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		try {
			cstmt = con.prepareCall("call pkg_loan_entry.sp_fetch_max_reshedule_sl(?,?,?)");

			cstmt.setString(1, DataMap.get("OfficeCode").toString());
			cstmt.setString(2, DataMap.get("LoanCode").toString());
			cstmt.registerOutParameter(3, Types.INTEGER);

			cstmt.executeUpdate();
			int max_sl = 0;
			max_sl = cstmt.getInt(3);

			cstmt.close();

			/// 2nd db call
			String sql = "select TO_CHAR(reshedule_start_date,'DD-MON-YYYY')reshedule_start_date,emi_amt,\r\n"
					+ "overdue_int_repay,reshedule_sl,time_extension from table(pkg_loan_entry.fn_fetch_reshedule_info(?,?,?))";
			pstmt = con.prepareStatement(sql);
			pstmt.setString(1, DataMap.get("OfficeCode").toString());
			pstmt.setString(2, DataMap.get("LoanCode").toString());
			pstmt.setInt(3, max_sl);
			/*
			 * String sl =DataMap.get("ResSL").toString(); System.out.println(s); int cur_sl
			 * = Integer.parseInt(sl);
			 */

			if (max_sl == 0) {
				ResultMap.put("ERROR_MSG", "Borrower didn't rescheduled the account!");
			} else  {
				rs = pstmt.executeQuery();

				if (rs.next()) {
					ResultSetMetaData rsmd = rs.getMetaData();
					for (int i = 1; i <= rsmd.getColumnCount(); i++) {
						try {
							Object value = rs.getObject(i);
							if (value == null) {
								value = "N/A";
							}
							ResultMap.put(rsmd.getColumnName(i),
									StringUtils.isBlank(value.toString()) ? "" : value.toString());
						} catch (Exception e) {
							System.out.println(rsmd.getColumnName(i) + "--" + e.getMessage());
						}
					}
				} else {
					ResultMap.put("ERROR_MSG", "Something Went Wrong Fetching The Details!!!");
				}
			} 

		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			try {
				con.close();
				cstmt.close();
				// pstmt.close();
				// rs.close();
			} catch (SQLException e) {
				e.printStackTrace();
			}
		}
		System.out.println(ResultMap);
		return ResultMap;
	}

	public Map<String, String> FetchDefRSData(Map DataMap) {
		// System.out.println(DataMap);
		ResultMap.put("ERROR_MSG", "");
		

		Connection con = dataSourceInf.OpenConnection();
		CallableStatement cstmt = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		try {
			cstmt = con.prepareCall("call pkg_loan_entry.sp_fetch_max_reshedule_sl(?,?,?)");

			cstmt.setString(1, DataMap.get("OfficeCode").toString());
			cstmt.setString(2, DataMap.get("LoanCode").toString());
			cstmt.registerOutParameter(3, Types.INTEGER);

			String sl = DataMap.get("ResSL").toString();

			int cur_sl = Integer.parseInt(sl);

			cstmt.executeUpdate();
			int max_sl = 0;
			max_sl = cstmt.getInt(3);
			// System.out.println(max_sl);
			ResultMap.put("MAX_SL", Integer.toString(max_sl));
			cstmt.close();

			/// 2nd db call
			String sql = "select TO_CHAR(reshedule_start_date,'DD-MON-YYYY')reshedule_start_date,emi_amt,\r\n"
					+ "overdue_int_repay,reshedule_sl,time_extension from table(pkg_loan_entry.fn_fetch_reshedule_info(?,?,?))";
			pstmt = con.prepareStatement(sql);
			pstmt.setString(1, DataMap.get("OfficeCode").toString());
			pstmt.setString(2, DataMap.get("LoanCode").toString());
			pstmt.setInt(3, cur_sl);

			if (max_sl == 0) {
				ResultMap.put("ERROR_MSG", "Borrower didn't rescheduled the account!");
			} else if (cur_sl == max_sl) {
				rs = pstmt.executeQuery();

				if (rs.next()) {
					ResultSetMetaData rsmd = rs.getMetaData();
					for (int i = 1; i <= rsmd.getColumnCount(); i++) {
						try {
							Object value = rs.getObject(i);
							if (value == null) {
								value = "N/A";
							}
							ResultMap.put(rsmd.getColumnName(i),
									StringUtils.isBlank(value.toString()) ? "" : value.toString());
						} catch (Exception e) {
							System.out.println(rsmd.getColumnName(i) + "--" + e.getMessage());
						}
					}
				} else {
					ResultMap.put("ERROR_MSG", "Recheduled SL can't be updated.!!!");
				}
			} else if (cur_sl == max_sl + 1) {
				ResultMap.put("ERROR_MSG", "No entries for this sl.!!!");

			} else {
				ResultMap.put("ERROR_MSG", "SL No should be greater or equal to " + max_sl + "!");
			}

		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			try {
				con.close();
				cstmt.close();
				// pstmt.close();
				// rs.close();
			} catch (SQLException e) {
				e.printStackTrace();
			}
		}
		System.out.println(ResultMap);
		return ResultMap;
	}
	
	public Map<String, String> FetchDefRSDataModify(Map DataMap) {
		// System.out.println(DataMap);
		ResultMap.put("ERROR_MSG", "");
		

		Connection con = dataSourceInf.OpenConnection();
		CallableStatement cstmt = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		try {
			cstmt = con.prepareCall("call pkg_loan_entry.sp_fetch_max_reshedule_sl(?,?,?)");

			cstmt.setString(1, DataMap.get("OfficeCode").toString());
			cstmt.setString(2, DataMap.get("LoanCode").toString());
			cstmt.registerOutParameter(3, Types.INTEGER);
			cstmt.executeUpdate();
			int max_sl = 0;
			max_sl = cstmt.getInt(3);
			// System.out.println(max_sl);
			ResultMap.put("MAX_SL", Integer.toString(max_sl));
			cstmt.close();

			/// 2nd db call
			String sql = "select TO_CHAR(reshedule_start_date,'DD-MON-YYYY')reshedule_start_date,emi_amt,\r\n"
					+ "overdue_int_repay,reshedule_sl,time_extension from table(pkg_loan_entry.fn_fetch_reshedule_info(?,?,?))";
			pstmt = con.prepareStatement(sql);
			pstmt.setString(1, DataMap.get("OfficeCode").toString());
			pstmt.setString(2, DataMap.get("LoanCode").toString());
			pstmt.setInt(3, max_sl);

			if (max_sl == 0) {
				ResultMap.put("ERROR_MSG", "Borrower didn't rescheduled the account!");
			} else  {
				rs = pstmt.executeQuery();

				if (rs.next()) {
					ResultSetMetaData rsmd = rs.getMetaData();
					for (int i = 1; i <= rsmd.getColumnCount(); i++) {
						try {
							Object value = rs.getObject(i);
							if (value == null) {
								value = "N/A";
							}
							ResultMap.put(rsmd.getColumnName(i),
									StringUtils.isBlank(value.toString()) ? "" : value.toString());
						} catch (Exception e) {
							System.out.println(rsmd.getColumnName(i) + "--" + e.getMessage());
						}
					}
				} else {
					ResultMap.put("ERROR_MSG", "Recheduled SL can't be updated.!!!");
				}
			} 

		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			try {
				con.close();
				cstmt.close();
				// pstmt.close();
				// rs.close();
			} catch (SQLException e) {
				e.printStackTrace();
			}
		}
		System.out.println(ResultMap);
		return ResultMap;
	}

	public Map<String, String> FetchMaxRFSLData(Map DataMap) {
		// System.out.println(DataMap);
		ResultMap.put("ERROR_MSG", "");
		

		Connection con = dataSourceInf.OpenConnection();
		CallableStatement cstmt = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		try {
			cstmt = con.prepareCall("call pkg_loan_entry.sp_fetch_max_rf_sl(?,?,?)");

			cstmt.setString(1, DataMap.get("OfficeCode").toString());
			cstmt.setString(2, DataMap.get("LoanCode").toString());
			cstmt.registerOutParameter(3, Types.INTEGER);

			cstmt.executeUpdate();
			int max_sl = 0;
			max_sl = cstmt.getInt(3);
			cstmt.close();
			// System.out.println(max_sl);

			/// 2nd db call
			String sql = "select TO_CHAR(effective_date,'DD-MON-YYYY')effective_date,rf_sl,\r\n"
					+ "prin_inst,int_sub_gov_amt,int_inst,int_rate from table(pkg_loan_entry.fn_fetch_refix_info(?,?,?))";
			pstmt = con.prepareStatement(sql);
			pstmt.setString(1, DataMap.get("OfficeCode").toString());
			pstmt.setString(2, DataMap.get("LoanCode").toString());
			pstmt.setString(3, DataMap.get("RfSL").toString());
			String sl = DataMap.get("RfSL").toString();
			int cur_sl = Integer.parseInt(sl);

			if (max_sl == 0) {
				ResultMap.put("ERROR_MSG", "No refix entry for this account!");
			} else if (cur_sl == max_sl) {
				rs = pstmt.executeQuery();

				if (rs.next()) {
					ResultSetMetaData rsmd = rs.getMetaData();
					for (int i = 1; i <= rsmd.getColumnCount(); i++) {
						try {
							Object value = rs.getObject(i);
							if (value == null) {
								value = "N/A";
							}
							ResultMap.put(rsmd.getColumnName(i),
									StringUtils.isBlank(value.toString()) ? "" : value.toString());
						} catch (Exception e) {
							System.out.println(rsmd.getColumnName(i) + "--" + e.getMessage());
						}
					}
				} else {
					ResultMap.put("ERROR_MSG", "Something went wrong fetching the details!");
				}
			} else {
				ResultMap.put("ERROR_MSG", "SL No should be greater or equal to " + max_sl + "!");
			}

		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			try {
				con.close();
				cstmt.close();
				// pstmt.close();
				// rs.close();
			} catch (SQLException e) {
				e.printStackTrace();
			}
		}
		System.out.println(ResultMap);
		return ResultMap;
	}
	
	
	public Map<String, String> FetchRFSLData(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");		
		Connection con = dataSourceInf.OpenConnection();
		CallableStatement cstmt = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		try {
			cstmt = con.prepareCall("call pkg_loan_entry.sp_fetch_max_rf_sl(?,?,?)");

			cstmt.setString(1, DataMap.get("OfficeCode").toString());
			cstmt.setString(2, DataMap.get("LoanCode").toString());
			cstmt.registerOutParameter(3, Types.INTEGER);

			cstmt.executeUpdate();
			int max_sl = 0;
			max_sl = cstmt.getInt(3);
			cstmt.close();

			String sql = "select TO_CHAR(effective_date,'DD-MON-YYYY')effective_date,rf_sl,\r\n"
					+ "prin_inst,int_sub_gov_amt,int_inst,int_rate from table(pkg_loan_entry.fn_fetch_refix_info(?,?,?))";
			pstmt = con.prepareStatement(sql);
			pstmt.setString(1, DataMap.get("OfficeCode").toString());
			pstmt.setString(2, DataMap.get("LoanCode").toString());
			pstmt.setInt(3, max_sl);
			
			if (max_sl == 0) {
				ResultMap.put("ERROR_MSG", "No refix entry for this account!");
			} 
			else {
				rs = pstmt.executeQuery();

				if (rs.next()) {
					ResultSetMetaData rsmd = rs.getMetaData();
					for (int i = 1; i <= rsmd.getColumnCount(); i++) {
						try {
							Object value = rs.getObject(i);
							if (value == null) {
								value = "N/A";
							}
							ResultMap.put(rsmd.getColumnName(i),
									StringUtils.isBlank(value.toString()) ? "" : value.toString());
						} catch (Exception e) {
							System.out.println(rsmd.getColumnName(i) + "--" + e.getMessage());
						}
					}
				} else {
					ResultMap.put("ERROR_MSG", "Something went wrong fetching the details!");
				}
			} 

		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			try {
				con.close();
				cstmt.close();
				rs.close();
				
			} catch (SQLException e) {
				e.printStackTrace();
			}
		}
		System.out.println(ResultMap);
		return ResultMap;
	}
	

	public Map<String, String> RescheduledInsertUpdate(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
		ResultMap.put("SUCCESS", "");
		

		ApplicationLog.LMSLoging(DataMap, "RescheduleInfo");
		Connection con = null;
		CallableStatement cstmt = null;
		try {
			con = dataSourceInf.OpenConnection();
			cstmt = con.prepareCall("CALL pkg_loan_entry.sp_loan_reschedule(?,?,?,?, ?,?,?,?,?, ?)");
			cstmt.setString(1, DataMap.get("OfficeCode").toString());
			cstmt.setString(2, DataMap.get("LoanCode").toString());

			cstmt.setString(3, DataMap.get("ResSL").toString());
			cstmt.setString(4, DataMap.get("ResStartDate").toString());

			cstmt.setString(5, DataMap.get("EMIResAmt").toString());

			cstmt.setString(6, DataMap.get("OvIntRpy").toString());

			cstmt.setString(7, DataMap.get("TimeExtension").toString());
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

	public Map<String, String> DefRescheduledInsertUpdate(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
		ResultMap.put("SUCCESS", "");
		

		ApplicationLog.LMSLoging(DataMap, "DefRescheduleInfo");
		Connection con = null;
		CallableStatement cstmt = null;
		try {
			con = dataSourceInf.OpenConnection();
			cstmt = con.prepareCall("CALL pkg_loan_entry.sp_def_reschedule(?,?,?,?, ?,?,?,?,?, ?)");
			cstmt.setString(1, DataMap.get("OfficeCode").toString());
			cstmt.setString(2, DataMap.get("LoanCode").toString());

			cstmt.setString(3, DataMap.get("ResSL").toString());
			cstmt.setString(4, DataMap.get("ResStartDate").toString());

			cstmt.setString(5, DataMap.get("PrinInst").toString());

			cstmt.setString(6, DataMap.get("IntInst").toString());

			cstmt.setString(7, DataMap.get("TimeExtension").toString());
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

	public Map<String, String> InsertUpdateRefix(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
		ResultMap.put("SUCCESS", "");
		

		ApplicationLog.LMSLoging(DataMap, "RefixInfo");
		Connection con = null;
		CallableStatement cstmt = null;
		try {
			con = dataSourceInf.OpenConnection();
			cstmt = con.prepareCall("CALL pkg_loan_entry.sp_loan_refix(?,?,?,?, ?,?,?,?,?, ?,?)");
			cstmt.setString(1, DataMap.get("OfficeCode").toString());
			cstmt.setString(2, DataMap.get("LoanCode").toString());

			cstmt.setString(3, DataMap.get("RfSL").toString());
			cstmt.setString(4, DataMap.get("EffectiveDate").toString());

			cstmt.setString(5, DataMap.get("IntRate").toString());
			cstmt.setString(6, DataMap.get("G_IntAmount").toString());

			cstmt.setString(7, DataMap.get("PrinInst").toString());

			cstmt.setString(8, DataMap.get("IntInst").toString());
			cstmt.setString(9, DataMap.get("User_Id").toString());
			cstmt.registerOutParameter(10, java.sql.Types.VARCHAR);
			cstmt.registerOutParameter(11, java.sql.Types.VARCHAR);
			cstmt.execute();
			String error = cstmt.getString(10);
			String message = cstmt.getString(11);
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

	public Map<String, String> LawsuitInsertUpdate(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
		ResultMap.put("SUCCESS", "");
		

		ApplicationLog.LMSLoging(DataMap, "LawsuitInfo");
		Connection con = null;
		CallableStatement cstmt = null;
		try {
			con = dataSourceInf.OpenConnection();
			cstmt = con.prepareCall("CALL pkg_loan_entry.sp_loan_lawsuit(?,?,?,?, ?,?,?,?, ?,?,?,?, ?,?,?)");
			cstmt.setString(1, DataMap.get("OfficeCode").toString());
			cstmt.setString(2, DataMap.get("LoanCode").toString());

			cstmt.setString(3, DataMap.get("SerialNo").toString());
			cstmt.setString(4, DataMap.get("Status").toString());

			cstmt.setString(5, DataMap.get("LawsuitFileDate").toString());

			cstmt.setString(6, DataMap.get("CourtName").toString());
			
			cstmt.setString(7, DataMap.get("SuitValue").toString());
			cstmt.setString(8, DataMap.get("PLname").toString());

			cstmt.setString(9, DataMap.get("LawsuitNo").toString());
			cstmt.setString(10, DataMap.get("LawsuitType").toString());

			cstmt.setString(11, DataMap.get("NextHearingDate").toString());
			cstmt.setString(12, DataMap.get("Remarks").toString());
			cstmt.setString(13, DataMap.get("User_Id").toString());

			cstmt.registerOutParameter(14, java.sql.Types.VARCHAR);
			cstmt.registerOutParameter(15, java.sql.Types.VARCHAR);
			cstmt.execute();
			String error = cstmt.getString(14);
			String message = cstmt.getString(15);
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

	public Map<String, String> FetchLoanAccountList(Map DataMap) throws Exception {

		ResultMap.put("ERROR_MSG", "");
		

		String sql = "select rtrim(xmlagg(xmlelement(e, LOAN_CODE || ':' || NAME1, '#').extract('//text()') order by LOAN_CODE)\r\n"
				+ "             .getclobval(),\r\n" + "             ',') ACCOUNTSLIST\r\n"
				+ "  from (select LOAN_CODE, NAME1\r\n"
				+ "          from table(pkg_report_lms.fn_loan_AccountList(?)))\r\n" + " ORDER BY LOAN_CODE ";
		Connection con = dataSourceInf.OpenConnection();
		ResultSet rs = null;
		PreparedStatement stmt = null;
		try {
			stmt = con.prepareStatement(sql);
			stmt.setString(1, DataMap.get("LoggedBranch").toString());
			rs = stmt.executeQuery();

			if (rs.next()) {
				Clob clob = rs.getClob("ACCOUNTSLIST");
				Reader r = clob.getCharacterStream();
				StringBuffer buffer = new StringBuffer();
				int ch;
				while ((ch = r.read()) != -1) {
					buffer.append("" + (char) ch);
				}
				ResultMap.put("ACCOUNTSLIST", buffer.toString());
			}

		} catch (Exception e) {
			ResultMap.put("ERROR_MSG", "No Account Found");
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
		return ResultMap;
	}

	public Map<String, String> FetchVoucherData(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
		
		String sql = "select loc_code,\r\n" + "           loan_code,\r\n" + "           vouch_no,\r\n"
				+ "           TO_CHAR(v_date,'DD-MON-YYYY')v_date,\r\n" + "           purpose,\r\n"
				+ "           prn_debit,\r\n" + "           prn_credit,\r\n" + "           int_debit,\r\n"
				+ "           int_credit,\r\n" + "           inc_debit,\r\n"
				+ "           inc_credit,UNEARNED_RENT_DEBIT , UNEARNED_RENT_CREDIT , ADDITIOAL_RENT_DEBIT , ADDITIOAL_RENT_CREDIT, \r\n"
				+ "           remarks from table(pkg_loan_entry.fn_fetch_voucher_info(?,?,?,?))";
		Connection con = dataSourceInf.OpenConnection();
		PreparedStatement cstmt = null;
		ResultSet rs = null;

		try {
			cstmt = con.prepareStatement(sql);
			cstmt.setString(1, DataMap.get("OfficeCode").toString());
			cstmt.setString(2, DataMap.get("LoanCode").toString());
			cstmt.setString(3, DataMap.get("VouchNo").toString());
			cstmt.setString(4, DataMap.get("VoucherDate").toString());
			rs = cstmt.executeQuery();
			if (rs.next()) {
				ResultSetMetaData rsmd = rs.getMetaData();
				for (int i = 1; i <= rsmd.getColumnCount(); i++) {
					try {
						Object value = rs.getObject(i);
						if (value == null) {
							value = "N/A";
						}
						ResultMap.put(rsmd.getColumnName(i),
								StringUtils.isBlank(value.toString()) ? "" : value.toString());
					} catch (Exception e) {
						// System.out.println(rsmd.getColumnName(i) + "--" + e.getMessage());
					}
				}
			} else {
				ResultMap.put("ERROR_MSG", "Voucher Details not Found!");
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

	public Map<String, String> VoucherInsertUpdate(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
		ResultMap.put("SUCCESS", "");
		

		ApplicationLog.LMSLoging(DataMap, "VoucherInfo");
		Connection con = null;
		CallableStatement cstmt = null;
		try {
			con = dataSourceInf.OpenConnection();
			cstmt = con.prepareCall(
					"CALL pkg_loan_entry.sp_voucher_insert_update(?,?,?,?, ?,?,?,?,?, ?,?,?,?,?,?,?,?,?,?)");
			cstmt.setString(1, DataMap.get("OfficeCode").toString());
			cstmt.setString(2, DataMap.get("LoanCode").toString());

			cstmt.setString(3, DataMap.get("VouchNo").toString());
			cstmt.setString(4, DataMap.get("VoucherDate").toString());

			cstmt.setString(5, DataMap.get("PrDebit").toString());
			cstmt.setString(6, DataMap.get("PrCredit").toString());

			cstmt.setString(7, DataMap.get("IntDebit").toString());
			cstmt.setString(8, DataMap.get("IntCredit").toString());

			cstmt.setString(9, DataMap.get("IncomeDebit").toString());
			cstmt.setString(10, DataMap.get("IncomeCredit").toString());

			cstmt.setString(11, DataMap.get("Purpose").toString());
			cstmt.setString(12, DataMap.get("Remarks").toString());

			cstmt.setString(13, DataMap.get("User_Id").toString());

			cstmt.setString(14, DataMap.get("UnearnedDebit").toString());
			cstmt.setString(15, DataMap.get("UnearnedCredit").toString());
			cstmt.setString(16, DataMap.get("AdditioanlDebit").toString());
			cstmt.setString(17, DataMap.get("AdditioanlCredit").toString());

			cstmt.registerOutParameter(18, java.sql.Types.VARCHAR);
			cstmt.registerOutParameter(19, java.sql.Types.VARCHAR);
			cstmt.execute();
			String error = cstmt.getString(18);
			String message = cstmt.getString(19);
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

	public Map<String, String> FetchLawsuitInfo(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
		
		String sql = "select Borrower_name, \r\n" + "loc_code,      \r\n" + "loan_code,     \r\n"
				+ "sl_no,         \r\n" + "status,        \r\n"
				+ "TO_CHAR(l_file_date,'DD-MON-YYYY')l_file_date,   \r\n" + "court_name,    \r\n"
				+ "lawsuit_no,    \r\n" + "lawsuit_type,  \r\n"
				+ "TO_CHAR(next_h_date,'DD-MON-YYYY')next_h_date,   \r\n" + "remarks    ,   \r\n"
				+ "suit_value,    \r\n" + "pl_name  \r\n"
				+ "from table(pkg_loan_entry.fn_fetch_lawsuit_info(?,?,?))";
		Connection con = dataSourceInf.OpenConnection();

		PreparedStatement cstmt = null;
		ResultSet rs = null;

		try {
			cstmt = con.prepareStatement(sql);
			cstmt.setString(1, DataMap.get("OfficeCode").toString());
			cstmt.setString(2, DataMap.get("LoanCode").toString());
			cstmt.setString(3, DataMap.get("SerialNo").toString());
			rs = cstmt.executeQuery();
			if (rs.next()) {
				ResultSetMetaData rsmd = rs.getMetaData();
				for (int i = 1; i <= rsmd.getColumnCount(); i++) {
					try {
						Object value = rs.getObject(i);
						
						  if (value == null) { value = "N/A"; }
						 
						ResultMap.put(rsmd.getColumnName(i),
								StringUtils.isBlank(value.toString()) ? "" : value.toString());
					} catch (Exception e) {
						// System.out.println(rsmd.getColumnName(i) + "--" + e.getMessage());
					}
				}
			} else {
				ResultMap.put("ERROR_MSG", "Lawsuit Details not Found!");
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

	public Map<String, String> FetchFinYearData(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
		
		String sql = "select * \r\n" + "from table(pkg_loan_entry.fn_get_monzil_bal(?,?,?))";
		Connection con = dataSourceInf.OpenConnection();

		PreparedStatement cstmt = null;
		ResultSet rs = null;

		try {
			cstmt = con.prepareStatement(sql);
			cstmt.setString(1, DataMap.get("OfficeCode").toString());
			cstmt.setString(2, DataMap.get("LoanCode").toString());
			cstmt.setString(3, DataMap.get("FinYear").toString());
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
				ResultMap.put("ERROR_MSG", "Invalid Account!!!");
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

	public Map<String, String> MonzilClosingBalance(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
		ResultMap.put("SUCCESS", "");
		

		ApplicationLog.LMSLoging(DataMap, "MonzilClosingBalInfo");
		Connection con = null;
		CallableStatement cstmt = null;
		try {
			con = dataSourceInf.OpenConnection();
			cstmt = con.prepareCall(
					"CALL pkg_loan_entry.sp_monzil_closing_bal(?,?,?,?,?, ?,?,?,?,?, ?,?,?,?,?, ?,?,?,?,?, ?)");

			cstmt.setString(1, DataMap.get("OfficeCode").toString());
			cstmt.setString(2, DataMap.get("LoanCode").toString());
			cstmt.setString(3, DataMap.get("FinYear").toString());

			cstmt.setString(4, DataMap.get("PrinBalance").toString());
			cstmt.setString(5, DataMap.get("UnProfitBalance").toString());
			cstmt.setString(6, DataMap.get("RentBalance").toString());
			cstmt.setString(7, DataMap.get("AddRentBalance").toString());

			cstmt.setString(8, DataMap.get("Principal").toString());
			cstmt.setString(9, DataMap.get("UnProfit").toString());
			cstmt.setString(10, DataMap.get("ProfitRent").toString());
			cstmt.setString(11, DataMap.get("AddRent").toString());

			cstmt.setString(12, DataMap.get("PrinReal").toString());
			cstmt.setString(13, DataMap.get("UnProfitReal").toString());
			cstmt.setString(14, DataMap.get("ProfitRentReal").toString());
			cstmt.setString(15, DataMap.get("AddRentReal").toString());

			cstmt.setString(16, DataMap.get("UnProfitCharged").toString());
			cstmt.setString(17, DataMap.get("RentEarned").toString());
			cstmt.setString(18, DataMap.get("AddRentCharged").toString());

			cstmt.setString(19, DataMap.get("User_Id").toString());

			cstmt.registerOutParameter(20, java.sql.Types.VARCHAR);
			cstmt.registerOutParameter(21, java.sql.Types.VARCHAR);
			cstmt.execute();
			String error = cstmt.getString(20);
			String message = cstmt.getString(21);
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

	public Map<String, String> SubmitIssue(Map DataMap) {
		
		Connection con = null;
		CallableStatement cstmt = null;
		ResultMap.put("ERROR_MSG", "");
		try {
			// ApplicationLog.LMSLoging(DataMap,"IssueTracker");
			con = dataSourceInf.OpenConnection();
			cstmt = con.prepareCall("CALL pkg_it.SP_ISSUES_ENTRY(?,?,?, ?,?,?, ?,?)");
			cstmt.setString(1, DataMap.get("OfficeCode").toString());
			cstmt.setString(2, DataMap.get("Subject").toString());
			cstmt.setString(3, DataMap.get("Details").toString());
			cstmt.setString(4, DataMap.get("IssueType").toString());
			cstmt.setString(5, DataMap.get("Priority").toString());
			cstmt.setString(6, DataMap.get("User_Id").toString());

			cstmt.registerOutParameter(7, java.sql.Types.VARCHAR);
			cstmt.registerOutParameter(8, java.sql.Types.VARCHAR);
			cstmt.execute();
			String error = cstmt.getString(7);
			String msg = cstmt.getString(8);
			if (error != null) {
				ResultMap.put("ERROR_MSG", error);
			} else
				ResultMap.put("SUCCESS", msg);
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

	public Map<String, String> FetchBFCorrectionData(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");

		

		String sql = "select PRINCIPAL_OD, INTEREST_OD, PRIN_INST,INT_INST,to_char(REPAY_DATE,'DD-MON-YYYY')REPAY_DATE,INT_RATE,LOAN_PERIOD from table(pkg_loan_entry.fn_get_BFCorrection_Info(?,?,?))";

		Connection con = dataSourceInf.OpenConnection();
		PreparedStatement stmt = null;
		ResultSet rs = null;
		try {
			stmt = con.prepareStatement(sql);
			stmt.setString(1, DataMap.get("OfficeCode").toString());
			stmt.setString(2, DataMap.get("LoanCode").toString());
			stmt.setString(3, DataMap.get("FinYear").toString());

			rs = stmt.executeQuery();
			ResultMap.putAll(ConvertMetaData.ParseMetaData(rs));
		} catch (SQLException e) {
			e.printStackTrace();
		} finally {
			try {
				con.close();
				stmt.close();
				//rs.close();
			} catch (SQLException e) {
				e.printStackTrace();
			}
		}

		// System.out.println("Here is the result map: " + ResultMap);
		return ResultMap;
	}

	public Map<String, String> FetchBFCorrectionDataModify(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");

		

		String sql = "select PRINCIPAL_OD, INTEREST_OD, PRIN_INST,INT_INST,to_char(REPAY_DATE,'DD-MON-YYYY')REPAY_DATE,INT_RATE,LOAN_PERIOD,(select a.fin_year from as_finyear a where a.activatation='Y')FIN_YEAR from table(pkg_loan_entry.fn_get_BFCorrection_Info(?,?,(select a.fin_year from as_finyear a where a.activatation='Y')))";

		Connection con = dataSourceInf.OpenConnection();
		PreparedStatement stmt = null;
		ResultSet rs = null;
		try {
			stmt = con.prepareStatement(sql);
			stmt.setString(1, DataMap.get("OfficeCode").toString());
			stmt.setString(2, DataMap.get("LoanCode").toString());
			rs = stmt.executeQuery();
			ResultMap.putAll(ConvertMetaData.ParseMetaData(rs));
		} catch (SQLException e) {
			e.printStackTrace();
		} finally {
			try {
				con.close();
				stmt.close();
				//rs.close();
			} catch (SQLException e) {
				e.printStackTrace();
			}
		}

		// System.out.println("Here is the result map: " + ResultMap);
		return ResultMap;
	}
	public Map<String, String> InsertUpdateBFCorrectionData(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
		// System.out.println("!!!Into the method: "+DataMap);

		ApplicationLog.LMSLoging(DataMap, "bfcorrection");
		
		Connection con = null;
		CallableStatement cstmt = null;
		try {
			con = dataSourceInf.OpenConnection();
			cstmt = con.prepareCall("CALL pkg_loan_entry.sp_insert_update_bf_correction(?,?,? ,?,?,? ,?,?,?,?,?,?,?)");
			cstmt.setString(1, DataMap.get("OfficeCode").toString());
			cstmt.setString(2, DataMap.get("LoanCode").toString());
			cstmt.setString(3, DataMap.get("FinYear").toString());
			cstmt.setString(4, DataMap.get("PrincipalOverdue").toString());
			cstmt.setString(5, DataMap.get("InterestOverdue").toString());
			cstmt.setString(6, DataMap.get("PrinInst").toString());
			cstmt.setString(7, DataMap.get("IntInst").toString());
			cstmt.setString(8, DataMap.get("RepayDate").toString());
			cstmt.setString(9, DataMap.get("IntRate").toString());
			cstmt.setString(10, DataMap.get("LoanPeriod").toString());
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
		return ResultMap;
	}

	public Map<String, String> InsertUpdateAccountDropData(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");

		ApplicationLog.LMSLoging(DataMap, "AccountDrop");
		
		Connection con = null;
		CallableStatement cstmt = null;
		try {
			con = dataSourceInf.OpenConnection();
			cstmt = con.prepareCall("CALL pkg_loan_entry.sp_insert_update_acc_drop(?,?,?,?,?,?,?,?)");
			cstmt.setString(1, DataMap.get("OfficeCode").toString());
			cstmt.setString(2, DataMap.get("LoanCode").toString());
			cstmt.setString(3, DataMap.get("FinYear").toString());
			cstmt.setString(4, DataMap.get("Status").toString());
			cstmt.setString(5, DataMap.get("Remarks").toString());
			cstmt.setString(6, DataMap.get("User_Id").toString());
			cstmt.registerOutParameter(7, java.sql.Types.VARCHAR);
			cstmt.registerOutParameter(8, java.sql.Types.VARCHAR);
			cstmt.execute();
			String error = cstmt.getString(7);
			String Message = cstmt.getString(8);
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

	public Map<String, String> FetchAccountDropData(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");

		

		String sql = "select REMARKS from table(pkg_loan_entry.fn_get_AccountDrop_Info(?,?,?))";

		Connection con = dataSourceInf.OpenConnection();
		PreparedStatement stmt = null;
		ResultSet rs = null;
		try {
			stmt = con.prepareStatement(sql);
			stmt.setString(1, DataMap.get("OfficeCode").toString());
			stmt.setString(2, DataMap.get("LoanCode").toString());
			stmt.setString(3, DataMap.get("FinYear").toString());

			rs = stmt.executeQuery();
			ResultMap.putAll(ConvertMetaData.ParseMetaData(rs));
		} catch (SQLException e) {
			e.printStackTrace();
		} finally {
			try {
				con.close();
				stmt.close();
				//rs.close();
			} catch (SQLException e) {
				e.printStackTrace();
			}
		}

		// System.out.println("Here is the result map: " + ResultMap);
		return ResultMap;
	}
	
	public Map<String, String> FetchAccountDropDataModify(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");

		

		String sql = "select LOC_CODE,LOAN_CODE,FIN_YEAR,STATUS,REMARKS from table(pkg_loan_entry.fn_get_AccountDrop_Info(?,?,(select a.fin_year from as_finyear a where a.activatation='Y')))";

		Connection con = dataSourceInf.OpenConnection();
		PreparedStatement stmt = null;
		ResultSet rs = null;
		try {
			stmt = con.prepareStatement(sql);
			stmt.setString(1, DataMap.get("OfficeCode").toString());
			stmt.setString(2, DataMap.get("LoanCode").toString());
			rs = stmt.executeQuery();
			ResultMap.putAll(ConvertMetaData.ParseMetaData(rs));
		} catch (SQLException e) {
			e.printStackTrace();
		} finally {
			try {
				con.close();
				stmt.close();
				//rs.close();
			} catch (SQLException e) {
				e.printStackTrace();
			}
		}

		// System.out.println("Here is the result map: " + ResultMap);
		return ResultMap;
	}

	public Map<String, String> FetchDisburseAllList(Map DataMap) throws IOException {
		Map<String, String> ResultMap = new HashMap<String, String>();

		ResultMap.put("ERROR_MSG", "");
		
		String sql = null;

		Connection con = dataSourceInf.OpenConnection();
		ResultSet rs = null;
		PreparedStatement stmt = null;
		try {
			/*
			 * if (DataMap.get("FromDate").toString().equals("") &&
			 * DataMap.get("ToDate").toString().equals("")) { System.out.println(DataMap);
			 * sql =
			 * "select rtrim(xmlagg(xmlelement(product, LOAN_CODE || '@' || BORROWER_NAME || '@' ||NO_OF_DISB||'@'||DISB_AMT || '**').extract('//text()') order by LOAN_CODE,NO_OF_DISB).extract('//text()').getclobval()) purchase_list from table(pkg_report_lms.fn_get_disburse(?))"
			 * ; stmt.setString(1, DataMap.get("BranchCode").toString()); }else {
			 */
			sql = "select rtrim(xmlagg(xmlelement(product, LOAN_CODE || '@' || BORROWER_NAME || '@' ||NO_OF_DISB||'@'||DISB_AMT || '**').extract('//text()') order by LOAN_CODE,NO_OF_DISB).extract('//text()').getclobval()) purchase_list from table(pkg_report_lms.fn_get_disburse_List_byData(?,?,?))";
			stmt = con.prepareStatement(sql);
			stmt.setString(1, DataMap.get("BranchCode").toString());
			stmt.setString(2, DataMap.get("FromDate").toString());
			stmt.setString(3, DataMap.get("ToDate").toString());
			/* } */
			rs = stmt.executeQuery();
			// System.out.println(rs);
			if (rs.next()) {
				Clob clob = rs.getClob("purchase_list");
				Reader r = clob.getCharacterStream();
				StringBuffer buffer = new StringBuffer();
				int ch;
				while ((ch = r.read()) != -1) {
					buffer.append("" + (char) ch);
				}
				ResultMap.put("DISBURSE_LIST", buffer.toString());
			} else {
				ResultMap.put("ERROR_MSG", "No Disburse list Found");
			}
		} catch (NullPointerException e) {
			ResultMap.put("ERROR_MSG", "No Disburse list Found");
		} catch (SQLException e) {
			ResultMap.put("ERROR_MSG", e.getMessage().toString());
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
		// System.out.println(ResultMap);
		return ResultMap;
	}

	public Map<String, String> fetchnotification(Map DataMap) throws IOException {
		Map<String, String> ResultMap = new HashMap<String, String>();

		/* System.out.println(DataMap); */
		ResultMap.put("ERROR_MSG", "");
		/*

		
		String sql = "select (select nvl(count(*),0) from as_disburse where auth_by is null and auth_on is null and loc_code=?) as notification,\r\n" + 
				"(select nvl(count(*),0) from as_transaction_list where orginated_branch=? and auth_on is null and rej_on is null) as notification2,\r\n" + 
				"(select nvl(count(*),0) from as_receipt where LOGGED_BRANCH=? and auth_by is null and auth_on is null) as notification3,\r\n" + 
				"(select nvl(count(*),0) from as_voucher k where k.loc_code=? and auth_by is null and auth_on is null) as notification4\r\n" + 
				" from dual";
		Connection con = dataSourceInf.OpenConnection();
		ResultSet rs = null;
		PreparedStatement stmt = null;
		try {
			stmt = con.prepareStatement(sql);
			stmt.setString(1, DataMap.get("BranchCode").toString());
			stmt.setString(2, DataMap.get("BranchCode").toString());
			stmt.setString(3, DataMap.get("BranchCode").toString());
			stmt.setString(4, DataMap.get("BranchCode").toString());
			rs = stmt.executeQuery();
			// System.out.println(rs);
			if (!rs.next()) {
				ResultMap.put("MSG", "No Pending Notification.");
			}

			else {
				ResultSetMetaData rsmd = rs.getMetaData();
				for (int i = 1; i <= rsmd.getColumnCount(); i++) {
					try {
						ResultMap.put(rsmd.getColumnName(i),
								StringUtils.isBlank(rs.getObject(i).toString()) ? "" : rs.getObject(i).toString());
					} catch (Exception e) {
						// System.out.println(rsmd.getColumnName(i) + "--" + e.getMessage());
					}
				}
			}
		} catch (NullPointerException e) {
			ResultMap.put("ERROR_MSG", "Error, contact with system admin.");
		} catch (SQLException e) {
			ResultMap.put("ERROR_MSG", e.getMessage().toString());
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
*/
		ResultMap.put("notification", "0");
		ResultMap.put("notification2", "0");
		ResultMap.put("notification3", "0");
		ResultMap.put("notification4", "0");
		
		
		
		/* System.out.println(ResultMap); */
		return ResultMap;
	}

	public Map<String, String> FetchSingleVoucher(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");

		

		String sql = "select PURPOSE,REMARKS,PRN_DEBIT,PRN_CREDIT,RENT_DEBIT,RENT_CREDIT,INC_DEBIT,INC_CREDIT,UNEARNEDRENT_DEBIT,UNEARNEDRENT_CREDIT,ADDITIONALRENT_DEBIT,ADDITIONALRENT_CREDIT,GLHEAD \r\n" + 
				" from as_voucher k where k.loc_code=? and k.loan_code=? and k.v_date=? and k.vouch_no=?";

		Connection con = dataSourceInf.OpenConnection();
		PreparedStatement stmt = null;
		ResultSet rs = null;
		try {
			stmt = con.prepareStatement(sql);
			stmt.setString(1, DataMap.get("OfficeCode").toString());
			stmt.setString(2, DataMap.get("LoanCode").toString());
			stmt.setString(3, DataMap.get("VoucherDate").toString());
			stmt.setString(4, DataMap.get("VouchNo").toString());
			rs = stmt.executeQuery();
			ResultMap.putAll(ConvertMetaData.ParseMetaData(rs));
		} catch (SQLException e) {
			e.printStackTrace();
		} finally {
			try {
				con.close();
				stmt.close();
				//rs.close();
			} catch (SQLException e) {
				e.printStackTrace();
			}
		}

		// System.out.println("Here is the result map: " + ResultMap);
		return ResultMap;
	}
	public Map<String, String> FetchVoucherListAll(Map DataMap) throws IOException {
		Map<String, String> ResultMap = new HashMap<String, String>();

		ResultMap.put("ERROR_MSG", "");
		
		String sql = null;

		Connection con = dataSourceInf.OpenConnection();
		ResultSet rs = null;
		PreparedStatement stmt = null;
		try {
				
			sql = "select rtrim(xmlagg(xmlelement(product, LOAN_CODE || '@' || borrower_name || '@' || V_DATE ||"
					+ " '@' || VOUCH_NO|| '**').extract('//text()')"
					+ " order by V_DATE,VOUCH_NO).extract('//text()').getclobval()) LIST from table(pkg_lms_entry.fn_get_VoucherList(?,?,?))";
		
			stmt = con.prepareStatement(sql);
			stmt.setString(1, DataMap.get("BranchCode").toString());
			stmt.setString(2, DataMap.get("FromDate").toString());
			stmt.setString(3, DataMap.get("ToDate").toString());
			rs = stmt.executeQuery();

			if (rs.next()) {
				Clob clob = rs.getClob("LIST");
				Reader r = clob.getCharacterStream();
				StringBuffer buffer = new StringBuffer();
				int ch;
				while ((ch = r.read()) != -1) {
					buffer.append("" + (char) ch);
				}
				ResultMap.put("LIST", buffer.toString());
				// System.out.println(ResultMap);
			} else {
				ResultMap.put("ERROR_MSG", "No Voucher list Found");
			}

		} catch (NullPointerException e) {
			ResultMap.put("ERROR_MSG", "No Voucher list Found");
		} catch (SQLException e) {
			ResultMap.put("ERROR_MSG", e.getMessage().toString());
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
	
	@SuppressWarnings("null")
	public Map<String, String> FetchDisburseAll(Map DataMap) throws IOException {
		Map<String, String> ResultMap = new HashMap<String, String>();

		ResultMap.put("ERROR_MSG", "");
		
		String sql = null;

		Connection con = dataSourceInf.OpenConnection();
		ResultSet rs = null;
		PreparedStatement stmt = null;
		try {
			if (DataMap.get("FromDate").toString().equals("") && DataMap.get("ToDate").toString().equals("")) {
				sql = "select rtrim(xmlagg(xmlelement(product, LOAN_CODE || '@' || borrower_name || '@' || DELV_DATE || '@' || NO_OF_DISB||'@'||DISB_AMT || '**').extract('//text()') order by LOAN_CODE,NO_OF_DISB).extract('//text()').getclobval()) LIST from table(pkg_lms_entry.fn_get_disburse('"
						+ DataMap.get("BranchCode").toString() + "'))";
			} else {
				sql = "select rtrim(xmlagg(xmlelement(product, LOAN_CODE || '@' || borrower_name || '@' || DELV_DATE || '@' || NO_OF_DISB||'@'||DISB_AMT || '**').extract('//text()') order by LOAN_CODE,NO_OF_DISB).extract('//text()').getclobval()) list from table(pkg_lms_entry.fn_get_disburse_List_byData('"
						+ DataMap.get("BranchCode").toString() + "','" + DataMap.get("FromDate").toString() + "','"
						+ DataMap.get("ToDate").toString() + "'))";

			}
			stmt = con.prepareStatement(sql);
			rs = stmt.executeQuery();

			if (rs.next()) {
				Clob clob = rs.getClob("LIST");
				Reader r = clob.getCharacterStream();
				StringBuffer buffer = new StringBuffer();
				int ch;
				while ((ch = r.read()) != -1) {
					buffer.append("" + (char) ch);
				}
				ResultMap.put("LIST", buffer.toString());
				// System.out.println(ResultMap);
			} else {
				ResultMap.put("ERROR_MSG", "No Disburse list Found");
			}

		} catch (NullPointerException e) {
			ResultMap.put("ERROR_MSG", "No Disburse list Found");
		} catch (SQLException e) {
			ResultMap.put("ERROR_MSG", e.getMessage().toString());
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

	public Map<String, String> FetchDisburseSingle(Map DataMap) throws IOException {
		Map<String, String> ResultMap = new HashMap<String, String>();

		ResultMap.put("ERROR_MSG", "");
		
		String sql = null;

		Connection con = dataSourceInf.OpenConnection();
		ResultSet rs = null;
		PreparedStatement stmt = null;
		try {
			sql = "select a.NO_OF_DISB,\r\n" + "       TO_CHAR(a.ISSU_DATE, 'DD-MON-YYYY') ISSU_DATE,\r\n"
					+ "       a.DISB_AMT,\r\n" + "       a.CHEQUE_NO,\r\n"
					+ "       TO_CHAR(a.DELV_DATE, 'DD-MON-YYYY') DELV_DATE,\r\n"
					+ "       (select g.glname from as_glcodelist g where g.glcode=a.bankhead) || ':' || a.bankhead BANKHEAD,\r\n"
					+ "       a.DISB_COMP\r\n" + "  from as_disburse a\r\n" + " where a.loc_code = ?\r\n"
					+ "   and a.loan_code = ?\r\n" + "   and a.no_of_disb = ?";

			stmt = con.prepareStatement(sql);
			stmt.setString(1, DataMap.get("BranchCode").toString());
			stmt.setString(2, DataMap.get("acc").toString());
			stmt.setString(3, DataMap.get("disburse_no").toString());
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
		} catch (NullPointerException e) {
			ResultMap.put("ERROR_MSG", "No Disburse Found");
		} catch (Exception e) {
			ResultMap.put("ERROR_MSG", e.getMessage().toString());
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
		/* System.out.println(ResultMap); */
		return ResultMap;
	}

	// Authorize Disburse
	public Map<String, String> AuthDisburse(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
		// System.out.println(DataMap);

		
		Connection con = null;
		CallableStatement cstmt = null;
		try {
			DataMap.put("OfficeCode", DataMap.get("BranchCode").toString());
			DataMap.put("LoanCode", DataMap.get("Acc").toString());
			ApplicationLog.LMSLoging(DataMap,"AuthDisburse");
			con = dataSourceInf.OpenConnection();
			// cstmt = con.prepareCall("CALL
			// PKG_INVENTORY.sp_loan_disburse_data(?,?,?,?,?,?,?,?,?,?,?)");
			cstmt = con.prepareCall("CALL PKG_LMS_ENTRY.sp_disburse_auth(?,?,?,?,?,?)");

			cstmt.setString(1, DataMap.get("BranchCode").toString());
			cstmt.setString(2, DataMap.get("User_Id").toString());
			cstmt.setString(3, DataMap.get("Acc").toString());
			cstmt.setString(4, DataMap.get("Disburse_No").toString());

			cstmt.registerOutParameter(5, java.sql.Types.VARCHAR);
			cstmt.registerOutParameter(6, java.sql.Types.VARCHAR);
			cstmt.execute();
			String Message = cstmt.getString(5);
			String error = cstmt.getString(6);

			if (error != null) {
				ResultMap.put("ERROR_MSG", error);
			} else {
				ResultMap.put("SUCCESS", "Disbursement Authorized Sucessfully & Posted to LMS");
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
		// System.out.println(ResultMap);
		return ResultMap;
	}

	// Update Disburse

	public Map<String, String> UpdateDisburse(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");

		
		Connection con = null;
		CallableStatement cstmt = null;
		String glname = null;
		String glcode = null;
		try {
			StringTokenizer et = new StringTokenizer(DataMap.get("gldescription").toString(), ":");
			glname = et.nextToken();
			glcode = et.nextToken();

			// ApplicationLog.LMSLoging(DataMap,"Disburse");
			con = dataSourceInf.OpenConnection();
			// cstmt = con.prepareCall("CALL
			// PKG_INVENTORY.sp_loan_disburse_data(?,?,?,?,?,?,?,?,?,?,?)");
			cstmt = con.prepareCall("CALL PKG_LMS_ENTRY.sp_disburse_update(?,?,?,?,?,?,?,?,?,?,?,?)");

			cstmt.setString(1, DataMap.get("BranchCode").toString());
			cstmt.setString(2, DataMap.get("User_ID").toString());
			cstmt.setString(3, DataMap.get("acc").toString());
			cstmt.setString(4, DataMap.get("disburse_no").toString());

			cstmt.setString(5, DataMap.get("issue_date").toString());
			cstmt.setString(6, DataMap.get("amount").toString());
			cstmt.setString(7, DataMap.get("cheque_no").toString());
			cstmt.setString(8, DataMap.get("delivery_date").toString());
			cstmt.setString(9, glcode);
			cstmt.setString(10, DataMap.get("disb_comp").toString());

			cstmt.registerOutParameter(11, java.sql.Types.VARCHAR);
			cstmt.registerOutParameter(12, java.sql.Types.VARCHAR);
			cstmt.execute();
			String Message = cstmt.getString(11);
			String error = cstmt.getString(12);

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
		// System.out.println(ResultMap);
		return ResultMap;
	}

	// Delete Disburse

	public Map<String, String> DeleteDisburse(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
		// System.out.println(DataMap);

		
		Connection con = null;
		CallableStatement cstmt = null;
		try {
			DataMap.put("OfficeCode", DataMap.get("BranchCode").toString());
			DataMap.put("LoanCode", DataMap.get("Acc").toString());
			ApplicationLog.LMSLoging(DataMap,"DeleteDisburse");
			con = dataSourceInf.OpenConnection();
			cstmt = con.prepareCall("CALL PKG_LMS_ENTRY.sp_disburse_delete(?,?,?,?,?)");
			cstmt.setString(1, DataMap.get("BranchCode").toString());
			/* cstmt.setString(2, DataMap.get("User_ID").toString()); */
			cstmt.setString(2, DataMap.get("Acc").toString());
			cstmt.setString(3, DataMap.get("Disburse_No").toString());

			cstmt.registerOutParameter(4, java.sql.Types.VARCHAR);
			cstmt.registerOutParameter(5, java.sql.Types.VARCHAR);
			cstmt.execute();
			String Message = cstmt.getString(4);
			String error = cstmt.getString(5);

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
		// System.out.println(ResultMap);
		return ResultMap;
	}

	public Map<String, String> FetchGLDataDisburse(Map DataMap) throws Exception {

		ResultMap.put("ERROR_MSG", "");
		

		String sql = "select rtrim(xmlagg(xmlelement(e, glcode || ':' || glname, '#').extract('//text()') order by glname).getclobval(), '#') gl_list from (SELECT * FROM table(pkg_param.fn_get_glcode_Disburse(?))) ORDER BY glname";
		Connection con = dataSourceInf.OpenConnection();
		ResultSet rs = null;
		PreparedStatement stmt = null;
		try {
			stmt = con.prepareStatement(sql);
			stmt.setString(1, DataMap.get("loggedBranch").toString());
			rs = stmt.executeQuery();

			if (rs.next()) {
				Clob clob = rs.getClob("GL_LIST");
				Reader r = clob.getCharacterStream();
				StringBuffer buffer = new StringBuffer();
				int ch;
				while ((ch = r.read()) != -1) {
					buffer.append("" + (char) ch);
				}
				ResultMap.put("GL_LIST", buffer.toString());
			}

		} catch (SQLException e) {
			ResultMap.put("ERROR_MSG", e.getMessage().toString());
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
	public Map<String, String> FetchGLData(Map DataMap) throws Exception {

		ResultMap.put("ERROR_MSG", "");
		

		String sql = "select rtrim(xmlagg(xmlelement(e, glcode || ':' || glname, ',').extract('//text()') order by glname)\r\n"
				+ "             .getclobval(),\r\n" + "             ',') gl_list\r\n"
				+ "  from (SELECT * FROM table(pkg_param.fn_get_glcode(?))) ORDER BY glname ";
		Connection con = dataSourceInf.OpenConnection();
		ResultSet rs = null;
		PreparedStatement stmt = null;
		try {
			stmt = con.prepareStatement(sql);
			stmt.setString(1, DataMap.get("loggedBranch").toString());
			rs = stmt.executeQuery();

			if (rs.next()) {
				Clob clob = rs.getClob("gl_list");
				Reader r = clob.getCharacterStream();
				StringBuffer buffer = new StringBuffer();
				int ch;
				while ((ch = r.read()) != -1) {
					buffer.append("" + (char) ch);
				}
				ResultMap.put("GL_LIST", buffer.toString());
			}

		} catch (SQLException e) {
			ResultMap.put("ERROR_MSG", e.getMessage().toString());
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

	public Map<String, String> FetchGLDataInstallment(Map DataMap) throws Exception {

		ResultMap.put("ERROR_MSG", "");
		

		String sql = "select rtrim(xmlagg(xmlelement(e, glcode || ':' || glname, '#').extract('//text()') order by glname).getclobval(), '#') gl_list from (SELECT * FROM table(pkg_param.fn_get_glcode_Collection(?))) ORDER BY glname";
		Connection con = dataSourceInf.OpenConnection();
		ResultSet rs = null;
		PreparedStatement stmt = null;
		try {
			stmt = con.prepareStatement(sql);
			stmt.setString(1, DataMap.get("loggedBranch").toString());
			rs = stmt.executeQuery();

			if (rs.next()) {
				Clob clob = rs.getClob("gl_list");
				Reader r = clob.getCharacterStream();
				StringBuffer buffer = new StringBuffer();
				int ch;
				while ((ch = r.read()) != -1) {
					buffer.append("" + (char) ch);
				}
				ResultMap.put("GL_LIST", buffer.toString());
			}

		} catch (SQLException e) {
			ResultMap.put("ERROR_MSG", e.getMessage().toString());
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

	public Map<String, String> GLCodeValidation(Map DataMap) throws Exception {
		ResultMap.put("ERROR_MSG", "");
		String glname = null;
		String glcode = null;
		try {
			StringTokenizer et = new StringTokenizer(DataMap.get("gldescription").toString(), ":");
			glname = et.nextToken();
			glcode = et.nextToken();
		} catch (Exception e) {
			ResultMap.put("ERROR_MSG", "Invalid GL Format");
		}

		if (ResultMap.get("ERROR_MSG").equals("") || ResultMap.get("ERROR_MSG") == null) {
			
			String sql = " SELECT * FROM as_glcodelist l where l.entity_num=1 and l.glcode=? and tran_YN='Y' ";
			Connection con = dataSourceInf.OpenConnection();
			ResultSet rs = null;
			PreparedStatement stmt = null;
			try {
				stmt = con.prepareStatement(sql);
				stmt.setString(1, glcode);
				rs = stmt.executeQuery();
				if (rs.next()) {
					ResultMap.put("ERROR_MSG", "");
				} else {
					ResultMap.put("ERROR_MSG", "Record not Found " + glname + " ->" + glcode);
				}

			} catch (SQLException e) {
				ResultMap.put("ERROR_MSG", e.getMessage().toString());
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
	
	
	//Installment Related Functions
	
	public Map<String, String> FetchInstallmentAll(Map DataMap) throws IOException {
		Map<String, String> ResultMap = new HashMap<String, String>();

		ResultMap.put("ERROR_MSG", "");
		
		String sql = null;

		Connection con = dataSourceInf.OpenConnection();
		ResultSet rs = null;
		PreparedStatement stmt = null;
		try {
			if (DataMap.get("FromDate").toString().equals("") && DataMap.get("ToDate").toString().equals("")) {
				sql = "select rtrim(xmlagg(xmlelement(product,loc_code||'@'|| LOAN_CODE || '@' || BORROWER_NAME || '@' || PAY_DATE || '@' || MEMO_NO||'@'||PAY_AMT || '**').extract('//text()') order by LOAN_CODE,MEMO_NO).extract('//text()').getclobval()) LIST from table(pkg_lms_entry.fn_get_installment('"+DataMap.get("BranchCode").toString()+"'))";
			} else {
				sql = "select rtrim(xmlagg(xmlelement(product,loc_code||'@'|| LOAN_CODE || '@' || BORROWER_NAME || '@' || PAY_DATE || '@' || MEMO_NO||'@'||PAY_AMT || '**').extract('//text()') order by LOAN_CODE,MEMO_NO).extract('//text()').getclobval()) LIST from table(pkg_lms_entry.fn_get_installment_by_date('"
						+ DataMap.get("BranchCode").toString() + "','" + DataMap.get("FromDate").toString() + "','"
						+ DataMap.get("ToDate").toString() + "'))";

			}
			stmt = con.prepareStatement(sql);
			rs = stmt.executeQuery();

			if (rs.next()) {
				Clob clob = rs.getClob("LIST");
				Reader r = clob.getCharacterStream();
				StringBuffer buffer = new StringBuffer();
				int ch;
				while ((ch = r.read()) != -1) {
					buffer.append("" + (char) ch);
				}
				ResultMap.put("LIST", buffer.toString());
				// System.out.println(ResultMap);
			} else {
				ResultMap.put("ERROR_MSG", "No Installment list Found");
			}

		} catch (NullPointerException e) {
			ResultMap.put("ERROR_MSG", "No Installment list Found");
		} catch (SQLException e) {
			ResultMap.put("ERROR_MSG", e.getMessage().toString());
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

	public Map<String, String> FetchInstallmentSingle(Map DataMap) throws IOException {
		Map<String, String> ResultMap = new HashMap<String, String>();

		ResultMap.put("ERROR_MSG", "");
		
		String sql = null;

		Connection con = dataSourceInf.OpenConnection();
		ResultSet rs = null;
		PreparedStatement stmt = null;
		try {
			sql = "select (select b.bk_desc from lms_bank b where b.bk_code=a.bank) || ':' || a.bank bank,a.idcp, (select g.glname from as_glcodelist g where g.glcode=a.bankhead) || ':' || a.BANKHEAD BANKHEAD from as_receipt a where a.LOC_CODE = ? and a.LOAN_CODE = ? and a.MEMO_NO = ?";

			stmt = con.prepareStatement(sql);
			stmt.setString(1, DataMap.get("BranchCode").toString());
			stmt.setString(2, DataMap.get("acc").toString());
			stmt.setString(3, DataMap.get("memo_no").toString());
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
		} catch (NullPointerException e) {
			ResultMap.put("ERROR_MSG", "No Disburse Found");
		} catch (SQLException e) {
			ResultMap.put("ERROR_MSG", e.getMessage().toString());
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
		/* System.out.println(ResultMap); */
		return ResultMap;
	}

	// Authorize Disburse
	public Map<String, String> AuthInstallment(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
		
		Connection con = null;
		CallableStatement cstmt = null;
		try {
			DataMap.put("OfficeCode", DataMap.get("BranchCode").toString());
			DataMap.put("LoanCode", DataMap.get("Acc").toString());
			ApplicationLog.LMSLoging(DataMap,"AuthInstallment");
			con = dataSourceInf.OpenConnection();
			cstmt = con.prepareCall("CALL PKG_LMS_ENTRY.sp_installment_auth(?,?,?,?,?,?,?)");
			cstmt.setString(1, DataMap.get("BranchCode").toString());
			cstmt.setString(2, DataMap.get("User_Id").toString());
			cstmt.setString(3, DataMap.get("Acc").toString());
			cstmt.setString(4, DataMap.get("memo_no").toString());
			cstmt.registerOutParameter(5, java.sql.Types.VARCHAR);
			cstmt.registerOutParameter(6, java.sql.Types.VARCHAR);
			cstmt.setString(7, DataMap.get("PayDate").toString());
			cstmt.execute();
			String Message = cstmt.getString(5);
			String error = cstmt.getString(6);
			if (error != null) {
				ResultMap.put("ERROR_MSG", error);
			} else {
				ResultMap.put("SUCCESS", "Installment Authorized Sucessfully & Posted to LMS");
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
		// System.out.println(ResultMap);
		return ResultMap;
	}

	// Update Disburse

	public Map<String, String> UpdateInstallment(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");

		
		Connection con = null;
		CallableStatement cstmt = null;
		String glname = null;
		String glcode = null;
		String bankname = null;
		String bankcode = null;
		try {
			StringTokenizer et = new StringTokenizer(DataMap.get("gldescription").toString(), ":");
			glname = et.nextToken();
			glcode = et.nextToken();
			
			StringTokenizer et2 = new StringTokenizer(DataMap.get("bank").toString(), ":");
			bankname = et2.nextToken();
			bankcode = et2.nextToken();
			//System.out.println(bankcode);

			// ApplicationLog.LMSLoging(DataMap,"Disburse");
			con = dataSourceInf.OpenConnection();
			// cstmt = con.prepareCall("CALL
			// PKG_INVENTORY.sp_loan_disburse_data(?,?,?,?,?,?,?,?,?,?,?)");
			cstmt = con.prepareCall("CALL PKG_LMS_ENTRY.sp_installment_update(?,?,?,?,?,?,?,?,?,?)");

			cstmt.setString(1, DataMap.get("BranchCode").toString());
			cstmt.setString(2, DataMap.get("User_Id").toString());
			cstmt.setString(3, DataMap.get("acc").toString());
			cstmt.setString(4, DataMap.get("memo_no").toString());

			//cstmt.setString(5, DataMap.get("issue_date").toString());
			cstmt.setString(5, DataMap.get("amount").toString());
			cstmt.setString(6, DataMap.get("idcp").toString());
			cstmt.setString(7, bankcode);
			cstmt.setString(8, glcode);
			//cstmt.setString(10, DataMap.get("disb_comp").toString());

			cstmt.registerOutParameter(9, java.sql.Types.VARCHAR);
			cstmt.registerOutParameter(10, java.sql.Types.VARCHAR);
			cstmt.execute();
			String Message = cstmt.getString(9);
			String error = cstmt.getString(10);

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
		// System.out.println(ResultMap);
		return ResultMap;
	}

	// Delete Disburse

	public Map<String, String> DeleteInstallment(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
		// System.out.println(DataMap);

		
		Connection con = null;
		CallableStatement cstmt = null;
		try {
			DataMap.put("OfficeCode", DataMap.get("BranchCode").toString());
			DataMap.put("LoanCode", DataMap.get("Acc").toString());
			ApplicationLog.LMSLoging(DataMap,"DeleteInstallment");
			con = dataSourceInf.OpenConnection();
			// cstmt = con.prepareCall("CALL
			// PKG_INVENTORY.sp_loan_disburse_data(?,?,?,?,?,?,?,?,?,?,?)");
			cstmt = con.prepareCall("CALL PKG_LMS_ENTRY.sp_installment_delete(?,?,?,?,?)");

			cstmt.setString(1, DataMap.get("BranchCode").toString());
			/* cstmt.setString(2, DataMap.get("User_ID").toString()); */
			cstmt.setString(2, DataMap.get("Acc").toString());
			cstmt.setString(3, DataMap.get("memo_no").toString());

			cstmt.registerOutParameter(4, java.sql.Types.VARCHAR);
			cstmt.registerOutParameter(5, java.sql.Types.VARCHAR);
			cstmt.execute();
			String Message = cstmt.getString(4);
			String error = cstmt.getString(5);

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
		// System.out.println(ResultMap);
		return ResultMap;
	}
	public Map<String, String> VoucherInsertUpdateNew(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
		ResultMap.put("SUCCESS", "");
		

		ApplicationLog.LMSLoging(DataMap, "VoucherInfo");
		Connection con = null;
		CallableStatement cstmt = null;
		try {
			con = dataSourceInf.OpenConnection();
			cstmt = con.prepareCall(
					"CALL pkg_loan_entry.sp_voucher_insert_update_new(?,?,?,?, ?,?,?,?,?, ?,?,?,?,?,?,?,?,?,?,?)");
			cstmt.setString(1, DataMap.get("OfficeCode").toString());
			cstmt.setString(2, DataMap.get("LoanCode").toString());

			cstmt.setString(3, DataMap.get("VouchNo").toString());
			cstmt.setString(4, DataMap.get("VoucherDate").toString());

			cstmt.setString(5, DataMap.get("PrDebit").toString());
			cstmt.setString(6, DataMap.get("PrCredit").toString());

			cstmt.setString(7, DataMap.get("IntDebit").toString());
			cstmt.setString(8, DataMap.get("IntCredit").toString());

			cstmt.setString(9, DataMap.get("IncomeDebit").toString());
			cstmt.setString(10, DataMap.get("IncomeCredit").toString());

			cstmt.setString(11, DataMap.get("Purpose").toString());
			cstmt.setString(12, DataMap.get("Remarks").toString());

			cstmt.setString(13, DataMap.get("User_Id").toString());

			cstmt.setString(14, DataMap.get("UnearnedDebit").toString());
			cstmt.setString(15, DataMap.get("UnearnedCredit").toString());
			cstmt.setString(16, DataMap.get("AdditioanlDebit").toString());
			cstmt.setString(17, DataMap.get("AdditioanlCredit").toString());

			cstmt.registerOutParameter(18, java.sql.Types.VARCHAR);
			cstmt.registerOutParameter(19, java.sql.Types.VARCHAR);
			cstmt.setString(20, DataMap.get("glcode").toString());
			cstmt.execute();
			String error = cstmt.getString(18);
			String message = cstmt.getString(19);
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
	
	public Map<String, String> VoucherUpdate(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
		ResultMap.put("SUCCESS", "");
		

		ApplicationLog.LMSLoging(DataMap, "VoucherInfo");
		Connection con = null;
		CallableStatement cstmt = null;
		try {
			con = dataSourceInf.OpenConnection();
			cstmt = con.prepareCall(
					"CALL pkg_loan_entry.sp_voucher_update(?,?,?,?, ?,?,?,?,?, ?,?,?,?,?,?,?,?,?,?,?)");
			cstmt.setString(1, DataMap.get("OfficeCode").toString());
			cstmt.setString(2, DataMap.get("LoanCode").toString());

			cstmt.setString(3, DataMap.get("VouchNo").toString());
			cstmt.setString(4, DataMap.get("VoucherDate").toString());

			cstmt.setString(5, DataMap.get("PrDebit").toString());
			cstmt.setString(6, DataMap.get("PrCredit").toString());

			cstmt.setString(7, DataMap.get("IntDebit").toString());
			cstmt.setString(8, DataMap.get("IntCredit").toString());

			cstmt.setString(9, DataMap.get("IncomeDebit").toString());
			cstmt.setString(10, DataMap.get("IncomeCredit").toString());

			cstmt.setString(11, DataMap.get("Purpose").toString());
			cstmt.setString(12, DataMap.get("Remarks").toString());

			cstmt.setString(13, DataMap.get("User_Id").toString());

			cstmt.setString(14, DataMap.get("UnearnedDebit").toString());
			cstmt.setString(15, DataMap.get("UnearnedCredit").toString());
			cstmt.setString(16, DataMap.get("AdditioanlDebit").toString());
			cstmt.setString(17, DataMap.get("AdditioanlCredit").toString());

			cstmt.registerOutParameter(18, java.sql.Types.VARCHAR);
			cstmt.registerOutParameter(19, java.sql.Types.VARCHAR);
			cstmt.setString(20, DataMap.get("glcode").toString());
			cstmt.execute();
			String error = cstmt.getString(18);
			String message = cstmt.getString(19);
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
	
	
	public Map<String, String> AuthorizeVoucher(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
		
		Connection con = null;
		CallableStatement cstmt = null;
		try {
			DataMap.put("OfficeCode", DataMap.get("BranchCode").toString());
			ApplicationLog.LMSLoging(DataMap,"AuthorizeVoucher");
			con = dataSourceInf.OpenConnection();
			cstmt = con.prepareCall("CALL PKG_LMS_ENTRY.sp_voucher_auth(?,?,?,?,?,?)");
			cstmt.setString(1, DataMap.get("BranchCode").toString());
			cstmt.setString(2, DataMap.get("LoanCode").toString());
			cstmt.setString(3, DataMap.get("VouchNo").toString());
			cstmt.setString(4, DataMap.get("VoucherDate").toString());	
			cstmt.setString(5, DataMap.get("User_Id").toString());
			cstmt.registerOutParameter(6, java.sql.Types.VARCHAR);
			cstmt.execute();
			String error = cstmt.getString(6);
			if (error != null) {
				ResultMap.put("ERROR_MSG", error);
			} else {
				ResultMap.put("SUCCESS", "Voucher Authorized Sucessfully & Posted to LMS");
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
		// System.out.println(ResultMap);
		return ResultMap;
	}
	
	
	public Map<String, String> DeleteVoucher(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
		
		Connection con = null;
		CallableStatement cstmt = null;
		try {
			DataMap.put("OfficeCode", DataMap.get("BranchCode").toString());
			ApplicationLog.LMSLoging(DataMap,"DeleteVoucher");
			con = dataSourceInf.OpenConnection();
			cstmt = con.prepareCall("CALL PKG_LMS_ENTRY.sp_voucher_delete(?,?,?,?,?,?)");
			cstmt.setString(1, DataMap.get("BranchCode").toString());
			cstmt.setString(2, DataMap.get("LoanCode").toString());
			cstmt.setString(3, DataMap.get("VouchNo").toString());
			cstmt.setString(4, DataMap.get("VoucherDate").toString());			
			cstmt.setString(5, DataMap.get("User_Id").toString());
			cstmt.registerOutParameter(6, java.sql.Types.VARCHAR);
			cstmt.execute();
			String error = cstmt.getString(6);
			if (error != null) {
				ResultMap.put("ERROR_MSG", error);
			} else {
				ResultMap.put("SUCCESS", "Voucher Delete Sucessfully !!");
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
		// System.out.println(ResultMap);
		return ResultMap;
	}
	
	
	public Map<String, String> FetchGLDataVoucher(Map DataMap) throws Exception {

		ResultMap.put("ERROR_MSG", "");
		

		String sql = "select rtrim(xmlagg(xmlelement(e, glcode || ':' || glname, '#').extract('//text()') order by glname).getclobval(), '#') gl_list from (SELECT * FROM table(pkg_param.fn_get_glcode_voucher(?))) ORDER BY glname";
		Connection con = dataSourceInf.OpenConnection();
		ResultSet rs = null;
		PreparedStatement stmt = null;
		try {
			stmt = con.prepareStatement(sql);
			stmt.setString(1, DataMap.get("loggedBranch").toString());
			rs = stmt.executeQuery();

			if (rs.next()) {
				Clob clob = rs.getClob("gl_list");
				Reader r = clob.getCharacterStream();
				StringBuffer buffer = new StringBuffer();
				int ch;
				while ((ch = r.read()) != -1) {
					buffer.append("" + (char) ch);
				}
				ResultMap.put("GL_LIST", buffer.toString());
			}

		} catch (SQLException e) {
			ResultMap.put("ERROR_MSG", e.getMessage().toString());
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
	public Map<String, String> FetchRecoveryAccountList(Map DataMap) throws IOException {
		Map<String, String> ResultMap = new HashMap<String, String>();

		ResultMap.put("ERROR_MSG", "");
		
		String sql = null;

		Connection con = dataSourceInf.OpenConnection();
		ResultSet rs = null;
		PreparedStatement stmt = null;
		try {
				
			sql = "select rtrim(xmlagg(xmlelement(product, LOAN_CODE || '@' || NAME1 || '@' || BALANCE ||\r\n" + 
					"            '@' || OVERDUE||'@'||LN_CRITERIA ||'@'||inst_due||'@'||pkg_lms_consolidated.fn_get_recovery_byLoan(LOC_CODE,LOAN_CODE)||'@'||to_char(add_months(REPAY_DATE,LOAN_PERIOD),'DD/MM/YYYY')||'@'||pkg_mis_rpt.fn_get_Assignment(LOC_CODE,LOAN_CODE)|| '**').extract('//text()')\r\n" + 
					"					  order by LN_CRITERIA,LOAN_CODE,OVERDUE).extract('//text()').getclobval()) LIST\r\n" + 
					"           from (pkg_LMS_Consolidated.fn_LoanStatusList_data(?,?,?))";
		
			stmt = con.prepareStatement(sql);
			stmt.setString(1, DataMap.get("BranchCode").toString());
			stmt.setString(2, DataMap.get("OverdueType").toString());
			stmt.setString(3, DataMap.get("ClassificationStatus").toString());
			rs = stmt.executeQuery();

			if (rs.next()) {
				Clob clob = rs.getClob("LIST");
				Reader r = clob.getCharacterStream();
				StringBuffer buffer = new StringBuffer();
				int ch;
				while ((ch = r.read()) != -1) {  
					buffer.append("" + (char) ch);
				}
				ResultMap.put("LIST", buffer.toString());
				// System.out.println(ResultMap);
			} else {
				ResultMap.put("ERROR_MSG", "No Account list Found");
			}

		} catch (NullPointerException e) {
			ResultMap.put("ERROR_MSG", "No Account list Found");
		} catch (SQLException e) {
			ResultMap.put("ERROR_MSG", e.getMessage().toString());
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
	
	
	public Map<String, String> FetchRecoveryAccountListInstallment(Map DataMap) throws IOException {
		Map<String, String> ResultMap = new HashMap<String, String>();

		ResultMap.put("ERROR_MSG", "");
		
		String sql = null;

		Connection con = dataSourceInf.OpenConnection();
		ResultSet rs = null;
		PreparedStatement stmt = null;
		try {
				
			sql = "select rtrim(xmlagg(xmlelement(product, LOAN_CODE || '@' || NAME1 || '@' || BALANCE ||\r\n" + 
					"            '@' || OVERDUE||'@'||LN_CRITERIA ||'@'||inst_due||'@'||pkg_lms_consolidated.fn_get_recovery_byLoan(LOC_CODE,LOAN_CODE)||'@'||to_char(add_months(REPAY_DATE,LOAN_PERIOD),'DD/MM/YYYY')||'@'||pkg_mis_rpt.fn_get_Assignment(LOC_CODE,LOAN_CODE)|| '**').extract('//text()')\r\n" + 
					"					  order by LN_CRITERIA,LOAN_CODE,OVERDUE).extract('//text()').getclobval()) LIST\r\n" + 
					"           from (pkg_LMS_Consolidated.fn_LoanStatusList_data_installment(?,?,?,?))";
		
			stmt = con.prepareStatement(sql);
			stmt.setString(1, DataMap.get("BranchCode").toString());
			stmt.setString(2, DataMap.get("FromInst").toString());
			stmt.setString(3, DataMap.get("ToInst").toString());
			stmt.setString(4, DataMap.get("ClassificationStatus").toString());
			rs = stmt.executeQuery();

			if (rs.next()) {
				Clob clob = rs.getClob("LIST");
				Reader r = clob.getCharacterStream();
				StringBuffer buffer = new StringBuffer();
				int ch;
				while ((ch = r.read()) != -1) {  
					buffer.append("" + (char) ch);
				}
				ResultMap.put("LIST", buffer.toString());
				// System.out.println(ResultMap);
			} else {
				ResultMap.put("ERROR_MSG", "No Account list Found");
			}

		} catch (NullPointerException e) {
			ResultMap.put("ERROR_MSG", "No Account list Found");
		} catch (SQLException e) {
			ResultMap.put("ERROR_MSG", e.getMessage().toString());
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
	
	
	public Map<String, String> MyloanFiles(Map DataMap) throws IOException {
		Map<String, String> ResultMap = new HashMap<String, String>();

		ResultMap.put("ERROR_MSG", "");
		
		String sql = null;

		Connection con = dataSourceInf.OpenConnection();
		ResultSet rs = null;
		PreparedStatement stmt = null;
		try {
				
			sql = "select rtrim(xmlagg(xmlelement(product, LOAN_CODE || '@' || NAME1 || '@' || BALANCE ||\r\n" + 
					"            '@' || OVERDUE||'@'||LN_CRITERIA ||'@'||inst_due||'@'||pkg_lms_consolidated.fn_get_recovery_byLoan(LOC_CODE,LOAN_CODE)||'@'||to_char(add_months(REPAY_DATE,LOAN_PERIOD),'DD/MM/YYYY')||'@'||pkg_mis_rpt.fn_get_Assignment(LOC_CODE,LOAN_CODE)|| '**').extract('//text()')\r\n" + 
					"					  order by LN_CRITERIA,LOAN_CODE,OVERDUE).extract('//text()').getclobval()) LIST\r\n" + 
					"           from (pkg_LMS_Consolidated.fn_LoanStatusList_MyLoan(?,?))";
		
			stmt = con.prepareStatement(sql);
			stmt.setString(1, DataMap.get("BranchCode").toString());
			stmt.setString(2, DataMap.get("UserId").toString());
			rs = stmt.executeQuery();

			if (rs.next()) {
				Clob clob = rs.getClob("LIST");
				Reader r = clob.getCharacterStream();
				StringBuffer buffer = new StringBuffer();
				int ch;
				while ((ch = r.read()) != -1) {  
					buffer.append("" + (char) ch);
				}
				ResultMap.put("LIST", buffer.toString());
				// System.out.println(ResultMap);
			} else {
				ResultMap.put("ERROR_MSG", "No Account list Found");
			}

		} catch (NullPointerException e) {
			ResultMap.put("ERROR_MSG", "No Account list Found");
		} catch (SQLException e) {
			ResultMap.put("ERROR_MSG", e.getMessage().toString());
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
	
	
	public Map<String, String> FetchRecoveryAccountListAmount(Map DataMap) throws IOException {
		Map<String, String> ResultMap = new HashMap<String, String>();

		ResultMap.put("ERROR_MSG", "");
		
		String sql = null;

		Connection con = dataSourceInf.OpenConnection();
		ResultSet rs = null;
		PreparedStatement stmt = null;
		try {
				
			sql = "select rtrim(xmlagg(xmlelement(product, LOAN_CODE || '@' || NAME1 || '@' || BALANCE ||\r\n" + 
					"            '@' || OVERDUE||'@'||LN_CRITERIA ||'@'||inst_due||'@'||pkg_lms_consolidated.fn_get_recovery_byLoan(LOC_CODE,LOAN_CODE)|| '@'||to_char(add_months(REPAY_DATE,LOAN_PERIOD),'DD/MM/YYYY')||'@'||pkg_mis_rpt.fn_get_Assignment(LOC_CODE,LOAN_CODE)||'**').extract('//text()')\r\n" + 
					"					  order by LN_CRITERIA,LOAN_CODE,OVERDUE).extract('//text()').getclobval()) LIST\r\n" + 
					"           from (pkg_LMS_Consolidated.fn_LoanStatusList_data_Amount(?,?,?,?))";
		
			stmt = con.prepareStatement(sql);
			stmt.setString(1, DataMap.get("BranchCode").toString());
			stmt.setString(2, DataMap.get("FromInst").toString());
			stmt.setString(3, DataMap.get("ToInst").toString());
			stmt.setString(4, DataMap.get("ClassificationStatus").toString());
			rs = stmt.executeQuery();

			if (rs.next()) {
				Clob clob = rs.getClob("LIST");
				Reader r = clob.getCharacterStream();
				StringBuffer buffer = new StringBuffer();
				int ch;
				while ((ch = r.read()) != -1) {  
					buffer.append("" + (char) ch);
				}
				ResultMap.put("LIST", buffer.toString());
				// System.out.println(ResultMap);
			} else {
				ResultMap.put("ERROR_MSG", "No Account list Found");
			}

		} catch (NullPointerException e) {
			ResultMap.put("ERROR_MSG", "No Account list Found");
		} catch (SQLException e) {
			ResultMap.put("ERROR_MSG", e.getMessage().toString());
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
	
	public Map<String, String> FetchLMSAccountAssignment(Map DataMap) throws IOException {
		Map<String, String> ResultMap = new HashMap<String, String>();

		ResultMap.put("ERROR_MSG", "");
		
		String sql = null;

		Connection con = dataSourceInf.OpenConnection();
		ResultSet rs = null;
		PreparedStatement stmt = null;
		try {
				
			sql = "select rtrim(xmlagg(xmlelement(product, LOAN_CODE || '@' || NAME1 || '@' || BALANCE ||\r\n" + 
					"            '@' || OVERDUE||'@'||LN_CRITERIA ||'@'||inst_due|| '@'||pkg_mis_rpt.fn_get_Assignment(LOC_CODE,LOAN_CODE)||'**').extract('//text()')\r\n" + 
					"					  order by LN_CRITERIA,LOAN_CODE,OVERDUE).extract('//text()').getclobval()) LIST\r\n" + 
					"           from (pkg_LMS_Consolidated.fn_LoanStatusList_data_installment(?,?,?,?))";
		
			stmt = con.prepareStatement(sql);
			stmt.setString(1, DataMap.get("BranchCode").toString());
			stmt.setString(2, DataMap.get("FromInst").toString());
			stmt.setString(3, DataMap.get("ToInst").toString());
			stmt.setString(4, DataMap.get("ClassificationStatus").toString());
			rs = stmt.executeQuery();

			if (rs.next()) {
				Clob clob = rs.getClob("LIST");
				Reader r = clob.getCharacterStream();
				StringBuffer buffer = new StringBuffer();
				int ch;
				while ((ch = r.read()) != -1) {  
					buffer.append("" + (char) ch);
				}
				ResultMap.put("LIST", buffer.toString());
				// System.out.println(ResultMap);
			} else {
				ResultMap.put("ERROR_MSG", "No Account list Found");
			}

		} catch (NullPointerException e) {
			ResultMap.put("ERROR_MSG", "No Account list Found");
		} catch (SQLException e) {
			ResultMap.put("ERROR_MSG", e.getMessage().toString());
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
	
	public Map<String, String> FetchRecoveryExpiryDate(Map DataMap) throws IOException {
		Map<String, String> ResultMap = new HashMap<String, String>();

		ResultMap.put("ERROR_MSG", "");
		
		String sql = null;

		Connection con = dataSourceInf.OpenConnection();
		ResultSet rs = null;
		PreparedStatement stmt = null;
		try {
				
			sql = "select rtrim(xmlagg(xmlelement(product, LOAN_CODE || '@' || NAME1 || '@' || BALANCE ||\r\n" + 
					"            '@' || OVERDUE||'@'||LN_CRITERIA ||'@'||inst_due||'@'||pkg_lms_consolidated.fn_get_recovery_byLoan(LOC_CODE,LOAN_CODE) ||'@'||to_char(add_months(REPAY_DATE,LOAN_PERIOD),'DD/MM/YYYY')||'@'||pkg_mis_rpt.fn_get_Assignment(LOC_CODE,LOAN_CODE)||'**').extract('//text()')\r\n" + 
					"					  order by LN_CRITERIA,LOAN_CODE,OVERDUE).extract('//text()').getclobval()) LIST\r\n" + 
					"           from (pkg_LMS_Consolidated.fn_LoanStatusList_data_ExpDate(?,?,?,?))";
		
			stmt = con.prepareStatement(sql);
			stmt.setString(1, DataMap.get("BranchCode").toString());
			stmt.setString(2, DataMap.get("FromDate").toString());
			stmt.setString(3, DataMap.get("ToDate").toString());
			stmt.setString(4, DataMap.get("ClassificationStatus").toString());
			rs = stmt.executeQuery();

			if (rs.next()) {
				Clob clob = rs.getClob("LIST");
				Reader r = clob.getCharacterStream();
				StringBuffer buffer = new StringBuffer();
				int ch;
				while ((ch = r.read()) != -1) {  
					buffer.append("" + (char) ch);
				}
				ResultMap.put("LIST", buffer.toString());
				// System.out.println(ResultMap);
			} else {
				ResultMap.put("ERROR_MSG", "No Account list Found");
			}

		} catch (NullPointerException e) {
			ResultMap.put("ERROR_MSG", "No Account list Found");
		} catch (SQLException e) {
			ResultMap.put("ERROR_MSG", e.getMessage().toString());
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
	
	public Map<String, String> FetchRecoveryToDoList(Map DataMap) throws IOException {
		Map<String, String> ResultMap = new HashMap<String, String>();

		ResultMap.put("ERROR_MSG", "");
		
		String sql = null;

		Connection con = dataSourceInf.OpenConnection();
		ResultSet rs = null;
		PreparedStatement stmt = null;
		try {
				
			sql = "select rtrim(xmlagg(xmlelement(product, LOC_CODE||'-'||LOAN_CODE || '@' || NAME1 || '@' || BALANCE ||\r\n" + 
					"            '@' || OVERDUE||'@'||LN_CRITERIA ||'@'||inst_due||'@'|| (select b.brn_name from prms_mbranch b where b.brn_code=LOC_CODE)||'@'||pkg_lms_consolidated.fn_get_recovery_byLoan(LOC_CODE,LOAN_CODE) ||'@'||to_char(add_months(REPAY_DATE,LOAN_PERIOD),'DD/MM/YYYY')||'@'||pkg_mis_rpt.fn_get_Assignment(LOC_CODE,LOAN_CODE)||'**').extract('//text()')\r\n" + 
					"					  order by LOC_CODE, LOAN_CODE,LN_CRITERIA).extract('//text()').getclobval()) LIST\r\n" + 
					"           from (pkg_LMS_Consolidated.fn_LoanTODOACList_data(?,?))";
		
			stmt = con.prepareStatement(sql);
			stmt.setString(1, DataMap.get("BranchCode").toString());
			stmt.setString(2, DataMap.get("Type").toString());
			rs = stmt.executeQuery();

			if (rs.next()) {
				Clob clob = rs.getClob("LIST");
				Reader r = clob.getCharacterStream();
				StringBuffer buffer = new StringBuffer();
				int ch;
				while ((ch = r.read()) != -1) {  
					buffer.append("" + (char) ch);
				}
				ResultMap.put("LIST", buffer.toString());
				// System.out.println(ResultMap);
			} else {
				ResultMap.put("ERROR_MSG", "No Account list Found");
			}

		} catch (NullPointerException e) {
			ResultMap.put("ERROR_MSG", "No Account list Found");
		} catch (SQLException e) {
			ResultMap.put("ERROR_MSG", e.getMessage().toString());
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
	
	
	
	public Map<String, String> FetchLoanAccountsatus(Map DataMap) throws IOException {
		Map<String, String> ResultMap = new HashMap<String, String>();

		ResultMap.put("ERROR_MSG", "");
		
		String sql = null;

		Connection con = dataSourceInf.OpenConnection();
		ResultSet rs = null;
		PreparedStatement stmt = null;
		try {
			sql = "select DB_TYPE,\r\n" + 
					"       LOC_CODE,\r\n" + 
					"       LOAN_CODE,\r\n" + 
					"       NAME1,\r\n" + 
					"       LOAN_PERIOD,\r\n" + 
					"       LEGAL_ACT,\r\n" + 
					"       to_char(REPAY_DATE, 'DD/MM/YYYY')||'' REPAY_DATE,\r\n" + 
					"       SITE_ADD,\r\n" + 
					"       MAIL_ADD,\r\n" + 
					"       CELL_NO,\r\n" + 
					"       LN_CRITERIA,\r\n" + 
					"       PRIN_INST,\r\n" + 
					"       INT_INST,\r\n" + 
					"       CUM_PRIN_BAL,\r\n" + 
					"       CUM_INT_BAL,\r\n" + 
					"       CUM_PRIN_INST_OV,\r\n" + 
					"       CUM_INT_INST_OV\r\n" + 
					"  from pkg_LMS_Consolidated.fn_GetLoanAccountStatus(?, ?)";

			stmt = con.prepareStatement(sql);
			stmt.setString(1, DataMap.get("OfficeCode").toString());
			stmt.setString(2, DataMap.get("LoanCode").toString());
			rs = stmt.executeQuery();
			ResultMap.putAll(ConvertMetaData.ParseMetaData(rs));
			
		} catch (Exception e) {
			ResultMap.put("ERROR_MSG", e.getMessage().toString());
			
		} finally {
			try {
				con.close();
				stmt.close();
			} catch (SQLException e) {
				
			}
		}
		return ResultMap;
	}
	
	
	public Map<String, String> ViewActionList(Map DataMap) throws IOException {
		Map<String, String> ResultMap = new HashMap<String, String>();

		ResultMap.put("ERROR_MSG", "");
		
		String sql = null;

		Connection con = dataSourceInf.OpenConnection();
		ResultSet rs = null;
		PreparedStatement stmt = null;
		try {
				
			sql = "select rtrim(xmlagg(xmlelement(product, Commitment || '@@' || COMMENT_DESCRIPTION || '@@' || COMMENT_DATE || '@@' || ACTION || '**').extract('//text()') order by comment_date desc).extract('//text()')\r\n" + 
					"             .getclobval()) LIST\r\n" + 
					"  from (select decode(k.COMMITMENT_AMT, '', 'No Commitment', K.COMMITMENT_AMT || ' By ' || k.COMMITMENT_DATE) Commitment,\r\n" + 
					"               to_char(k.comment_description) comment_description,\r\n" + 
					"               k.comment_date,\r\n" + 
					"               decode(k.comment_type,\r\n" + 
					"                      '01',\r\n" + 
					"                      'SMS Contacted',\r\n" + 
					"                      '02',\r\n" + 
					"                      'Telephonic Contacted',\r\n" + 
					"                      '03',\r\n" + 
					"                      'Personal Contacted',\r\n" + 
					"                      '04',\r\n" + 
					"                      'First Warning Issued',\r\n" + 
					"                      '05',\r\n" + 
					"                      'Final Warning Issued',\r\n" + 
					"                      '06',\r\n" + 
					"                      'Legal Notice Issued',\r\n" + 
					"                      '07',\r\n" + 
					"                      'Misc. Case File',\r\n" + 
					"                      '08',\r\n" + 
					"                      'Solenama Completed',\r\n" + 
					"                      '09',\r\n" + 
					"                      'Reschedule',\r\n" + 
					"                      '10',\r\n" + 
					"                      'Show Case Noticed',\r\n" + 
					"                      '11',\r\n" + 
					"                      'Action For Dirrect Sale',\r\n" + 
					"                      '12',\r\n" + 
					"                      'Others Instruction') || ' By: ' || (select u.user_name from erp_user u where u.user_id =k.enty_by)\r\n" + 
					"                      ||','||(select d.designation_desc from prms_designation d where d.designation_code=k.designation) Action\r\n" + 
					"          from lms_ac_comments k \r\n" + 
					"         where k.loc_code = ?\r\n" + 
					"            and k.loan_code = ?\r\n" + 
					"            and  actor_type = 'I')\r\n" + 
					"";
		
			stmt = con.prepareStatement(sql);
			stmt.setString(1, DataMap.get("OfficeCode").toString());
			stmt.setString(2, DataMap.get("LoanCode").toString());
			rs = stmt.executeQuery();

			if (rs.next()) {
				Clob clob = rs.getClob("LIST");
				Reader r = clob.getCharacterStream();
				StringBuffer buffer = new StringBuffer();
				int ch;
				while ((ch = r.read()) != -1) {  
					buffer.append("" + (char) ch);
				}
				ResultMap.put("LIST", buffer.toString());
				// System.out.println(ResultMap);
			} else {
				ResultMap.put("ERROR_MSG", "");
			}

		} catch (NullPointerException e) {
			ResultMap.put("ERROR_MSG", "");
		} catch (Exception e) {
			ResultMap.put("ERROR_MSG", e.getMessage().toString());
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
	
	
	public Map<String, String> ViewActionListManagement(Map DataMap) throws IOException {
		Map<String, String> ResultMap = new HashMap<String, String>();

		ResultMap.put("ERROR_MSG", "");
		
		String sql = null;

		Connection con = dataSourceInf.OpenConnection();
		ResultSet rs = null;
		PreparedStatement stmt = null;
		try {
				
			sql = "select rtrim(xmlagg(xmlelement(product, Commitment || '@@' || COMMENT_DESCRIPTION || '@@' || COMMENT_DATE || '@@' || ACTION || '**').extract('//text()') order by comment_date desc).extract('//text()')\r\n" + 
					"             .getclobval()) LIST\r\n" + 
					"  from (select decode(k.COMMITMENT_AMT, '', 'No Commitment', K.COMMITMENT_AMT || ' By ' || k.COMMITMENT_DATE) Commitment,\r\n" + 
					"               to_char(k.comment_description) comment_description,\r\n" + 
					"               k.comment_date,\r\n" + 
					"               decode(k.comment_type,\r\n" + 
					"                      '01',\r\n" + 
					"                      'SMS Contacted',\r\n" + 
					"                      '02',\r\n" + 
					"                      'Telephonic Contacted',\r\n" + 
					"                      '03',\r\n" + 
					"                      'Personal Contacted',\r\n" + 
					"                      '04',\r\n" + 
					"                      'First Warning Issued',\r\n" + 
					"                      '05',\r\n" + 
					"                      'Final Warning Issued',\r\n" + 
					"                      '06',\r\n" + 
					"                      'Legal Notice Issued',\r\n" + 
					"                      '07',\r\n" + 
					"                      'Misc. Case File',\r\n" + 
					"                      '08',\r\n" + 
					"                      'Solenama Completed',\r\n" + 
					"                      '09',\r\n" + 
					"                      'Reschedule',\r\n" + 
					"                      '10',\r\n" + 
					"                      'Show Case Noticed',\r\n" + 
					"                      '11',\r\n" + 
					"                      'Action For Dirrect Sale',\r\n" + 
					"                      '12',\r\n" + 
					"                      'Others Instruction') || ' By: ' || (select u.user_name from erp_user u where u.user_id =k.enty_by)\r\n" + 
					"                      ||','||(select d.designation_desc from prms_designation d where d.designation_code=k.designation) Action\r\n" + 
					"          from lms_ac_comments k \r\n" + 
					"         where k.loc_code = ?\r\n" + 
					"            and k.loan_code = ?\r\n" + 
					"            and  actor_type = 'M')\r\n" + 
					"";
		
			stmt = con.prepareStatement(sql);
			stmt.setString(1, DataMap.get("OfficeCode").toString());
			stmt.setString(2, DataMap.get("LoanCode").toString());
			rs = stmt.executeQuery();

			if (rs.next()) {
				Clob clob = rs.getClob("LIST");
				Reader r = clob.getCharacterStream();
				StringBuffer buffer = new StringBuffer();
				int ch;
				while ((ch = r.read()) != -1) {  
					buffer.append("" + (char) ch);
				}
				ResultMap.put("LIST", buffer.toString());
				// System.out.println(ResultMap);
			} else {
				ResultMap.put("ERROR_MSG", "");
			}

		} catch (NullPointerException e) {
			ResultMap.put("ERROR_MSG", "");
		} catch (Exception e) {
			ResultMap.put("ERROR_MSG", e.getMessage().toString());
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
	
	public Map<String, String> UpdateActionData(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
		Connection con = null;
		CallableStatement cstmt = null;
		try {
			ApplicationLog.LMSLoging(DataMap, "RecoveryActivity");
			con = dataSourceInf.OpenConnection();
			cstmt = con.prepareCall("CALL pkg_mis_entry.sp_update_action(?,?,?,?,?,?,?,?,?)");
			cstmt.setString(1, DataMap.get("OfficeCode").toString());
			cstmt.setString(2, DataMap.get("LoanCode").toString());
			cstmt.setString(3, DataMap.get("CommitAmt").toString());
			cstmt.setString(4, DataMap.get("CommitDate").toString());
			cstmt.setString(5, DataMap.get("ActionType").toString());
			cstmt.setString(6, DataMap.get("ActionDate").toString());
			cstmt.setString(7, DataMap.get("Remarks").toString());
			cstmt.setString(8, DataMap.get("User_Id").toString());
			cstmt.registerOutParameter(9, java.sql.Types.VARCHAR);
			cstmt.execute();
			String error = cstmt.getString(9);
			if (error != null) {
				ResultMap.put("ERROR_MSG", error); 
			} else {
				ResultMap.put("SUCCESS", "Action Sucessfully Updated!!");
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
	
	public Map<String, String> ViewRecentPaymentData(Map DataMap) throws IOException {
		ResultMap.put("ERROR_MSG", "");
		String sql = null;
		Connection con = dataSourceInf.OpenConnection();
		ResultSet rs = null;
		PreparedStatement stmt = null;
		try {
				
			sql = "  select rtrim(xmlagg(xmlelement(product, TRANS_DATE || '@@' || BK_CODE || '@@' || REF_NO || '@@' || REAL_AMT || '**').extract('//text()') order by TRANS_DATE desc).extract('//text()')\r\n" + 
					"                     .getclobval()) LIST\r\n" + 
					"          from (select TRANS_DATE,BK_CODE,REF_NO,REAL_AMT from pkg_LMS_Consolidated.fn_GetpaymentInfo(?,?))";
		
			stmt = con.prepareStatement(sql);
			stmt.setString(1, DataMap.get("OfficeCode").toString());
			stmt.setString(2, DataMap.get("LoanCode").toString());
			rs = stmt.executeQuery();

			if (rs.next()) {
				Clob clob = rs.getClob("LIST");
				ResultMap.putAll(ConvertMetaData.ParseMetaClobData(clob));
			} else {
				ResultMap.put("ERROR_MSG", "");
			}

		} catch (NullPointerException e) {
			ResultMap.put("ERROR_MSG", "");
		} catch (SQLException e) {
			ResultMap.put("ERROR_MSG", e.getMessage().toString());
			e.printStackTrace();
		} 
		dataSourceInf.CloseConnection(con);
		dataSourceInf.CloseConnection(stmt);
		dataSourceInf.CloseConnection(rs);
		return ResultMap;
	}
	
	
	public Map<String, String> FetchBranchDashBoard(Map DataMap) throws IOException {
		ResultMap.put("ERROR_MSG", "");
		String TargetCode=null;
		if (DataMap.get("TargetCode").toString().equals("Default")) {
			TargetCode="2023-2024";
		}
		else {
			TargetCode=DataMap.get("TargetCode").toString();
		}
		
		String sql = null;
			if (DataMap.get("OfficeCode").toString().equals("9999")||DataMap.get("OfficeCode").toString().equals("9998")) {
				sql = "select 'BHBFC' BRANCH_NAME,sum(TARGET_LOAN_SANC) TARGET_LOAN_SANC,\r\n" + 
						"       sum(TARGET_LOAN_DISB) TARGET_LOAN_DISB,\r\n" + 
						"       sum(ACHIVE_LOAN_SANC) ACHIVE_LOAN_SANC,\r\n" + 
						"       sum(ACHIVE_LOAN_DISB) ACHIVE_LOAN_DISB,\r\n" + 
						"       sum(TARGET_UC) TARGET_UC,\r\n" + 
						"       sum(TARGET_CL) TARGET_CL,\r\n" + 
						"       sum(CL_RECOVERY) CL_RECOVERY,\r\n" + 
						"       sum(UC_RECOVERY) UC_RECOVERY,\r\n" + 
						"       sum(TARGET_RECOVERY) TARGET_RECOVERY,\r\n" + 
						"       sum(ACHIVE_RECOVERY) ACHIVE_RECOVERY\r\n" + 
						"  from (select TARGET_LOAN_SANC,\r\n" + 
						"               TARGET_LOAN_DISB,\r\n" + 
						"               ACHIVE_LOAN_SANC,\r\n" + 
						"               ACHIVE_LOAN_DISB,\r\n" + 
						"               ACHIVE_LOAN_SANC_PCT,\r\n" + 
						"               ACHIVE_LOAN_DISB_PCT,\r\n" + 
						"               TARGET_UC,\r\n" + 
						"               TARGET_CL,\r\n" + 
						"               CL_RECOVERY,\r\n" + 
						"               UC_RECOVERY,\r\n" + 
						"               UC_RECOVERY_PCT,\r\n" + 
						"               CL_RECOVERY_PCT,\r\n" + 
						"               \r\n" + 
						"               TARGET_UC + TARGET_CL target_recovery,\r\n" + 
						"               CL_RECOVERY + UC_RECOVERY achive_recovery,\r\n" + 
						"               case TARGET_UC + TARGET_CL\r\n" + 
						"                 when 0 then\r\n" + 
						"                  0\r\n" + 
						"                 else\r\n" + 
						"                  (CL_RECOVERY + UC_RECOVERY) / (TARGET_UC + TARGET_CL) * 100\r\n" + 
						"               end achive_recovery_pct\r\n" + 
						"          from table(pkg_mis_rpt_ho.fn_get_LOAN_details_data('"+TargetCode+"')) natural\r\n" + 
						"          join table(pkg_mis_rpt_ho.fn_get_LOAN_data('"+TargetCode+"')) natural\r\n" + 
						"          join table(pkg_mis_rpt_ho.fn_get_recovery_data('"+TargetCode+"'))\r\n" + 
						"         order by branch_code)";
			}
			else if (DataMap.get("OfficeCode").toString().startsWith(("77"))) {
				sql = "select ZONAL_OFFICE_NAME BRANCH_NAME, sum(TARGET_LOAN_SANC) TARGET_LOAN_SANC,\r\n" + 
						"       sum(TARGET_LOAN_DISB) TARGET_LOAN_DISB,\r\n" + 
						"       sum(ACHIVE_LOAN_SANC) ACHIVE_LOAN_SANC,\r\n" + 
						"       sum(ACHIVE_LOAN_DISB) ACHIVE_LOAN_DISB,\r\n" + 
						"       sum(TARGET_UC) TARGET_UC,\r\n" + 
						"       sum(TARGET_CL) TARGET_CL,\r\n" + 
						"       sum(CL_RECOVERY) CL_RECOVERY,\r\n" + 
						"       sum(UC_RECOVERY) UC_RECOVERY,\r\n" + 
						"       sum(TARGET_RECOVERY) TARGET_RECOVERY,\r\n" + 
						"       sum(ACHIVE_RECOVERY) ACHIVE_RECOVERY\r\n" + 
						"  from (select ZONAL_OFFICE,ZONAL_OFFICE_NAME,TARGET_LOAN_SANC,\r\n" + 
						"               TARGET_LOAN_DISB,\r\n" + 
						"               ACHIVE_LOAN_SANC,\r\n" + 
						"               ACHIVE_LOAN_DISB,\r\n" + 
						"               ACHIVE_LOAN_SANC_PCT,\r\n" + 
						"               ACHIVE_LOAN_DISB_PCT,\r\n" + 
						"               TARGET_UC,\r\n" + 
						"               TARGET_CL,\r\n" + 
						"               CL_RECOVERY,\r\n" + 
						"               UC_RECOVERY,\r\n" + 
						"               UC_RECOVERY_PCT,\r\n" + 
						"               CL_RECOVERY_PCT,\r\n" + 
						"               \r\n" + 
						"               TARGET_UC + TARGET_CL target_recovery,\r\n" + 
						"               CL_RECOVERY + UC_RECOVERY achive_recovery,\r\n" + 
						"               case TARGET_UC + TARGET_CL\r\n" + 
						"                 when 0 then\r\n" + 
						"                  0\r\n" + 
						"                 else\r\n" + 
						"                  (CL_RECOVERY + UC_RECOVERY) / (TARGET_UC + TARGET_CL) * 100\r\n" + 
						"               end achive_recovery_pct\r\n" + 
						"          from table(pkg_mis_rpt_ho.fn_get_LOAN_details_data('"+TargetCode+"')) natural\r\n" + 
						"          join table(pkg_mis_rpt_ho.fn_get_LOAN_data('"+TargetCode+"')) natural\r\n" + 
						"          join table(pkg_mis_rpt_ho.fn_get_recovery_data('"+TargetCode+"'))\r\n" + 
						"        ) where ZONAL_OFFICE='"+DataMap.get("OfficeCode").toString()+"' group by ZONAL_OFFICE,ZONAL_OFFICE_NAME order by ZONAL_OFFICE";
			}
			else {
				sql = "SELECT TARGET_DESCRIPTION,\r\n" + 
						"       ZONAL_OFFICE,\r\n" + 
						"       ZONAL_OFFICE_NAME,\r\n" + 
						"       BRANCH_CODE,\r\n" + 
						"       BRANCH_NAME,\r\n" + 
						"       \r\n" + 
						"       TARGET_LOAN_SANC,\r\n" + 
						"       TARGET_LOAN_DISB,\r\n" + 
						"       ACHIVE_LOAN_SANC,\r\n" + 
						"       ACHIVE_LOAN_DISB,\r\n" + 
						"       ACHIVE_LOAN_SANC_PCT,\r\n" + 
						"       ACHIVE_LOAN_DISB_PCT,\r\n" + 
						"       TARGET_UC,\r\n" + 
						"       TARGET_CL,\r\n" + 
						"       CL_RECOVERY,\r\n" + 
						"       UC_RECOVERY,\r\n" + 
						"       UC_RECOVERY_PCT,\r\n" + 
						"       CL_RECOVERY_PCT,\r\n" + 
						"\r\n" + 
						"       TARGET_UC + TARGET_CL target_recovery,\r\n" + 
						"       CL_RECOVERY + UC_RECOVERY achive_recovery,\r\n" + 
						"       case TARGET_UC + TARGET_CL\r\n" + 
						"         when 0 then\r\n" + 
						"          0\r\n" + 
						"         else\r\n" + 
						"          (CL_RECOVERY + UC_RECOVERY )/ (TARGET_UC + TARGET_CL) * 100\r\n" + 
						"       end achive_recovery_pct\r\n" + 
						"\r\n" + 
						"          from table(pkg_mis_rpt_ho.fn_get_LOAN_details_data('"+TargetCode+"')) natural\r\n" + 
						"          join table(pkg_mis_rpt_ho.fn_get_LOAN_data('"+TargetCode+"')) natural\r\n" + 
						"          join table(pkg_mis_rpt_ho.fn_get_recovery_data('"+TargetCode+"'))\r\n" + 
						" where branch_code = '"+DataMap.get("OfficeCode").toString()+"'\r\n" + 
						" ORDER BY branch_code";
			}
			

			ResultMap.putAll(FetchDataImp.FetchQueryData(sql));
		return ResultMap;
	}
	
	public Map<String, String> FetchHODashBoard(Map DataMap) throws IOException {
		ResultMap.put("ERROR_MSG", "");
		String sql = "select sum(TARGET_LOAN_SANC) TARGET_LOAN_SANC,\r\n" + 
				"       sum(TARGET_LOAN_DISB) TARGET_LOAN_DISB,\r\n" + 
				"       sum(ACHIVE_LOAN_SANC) ACHIVE_LOAN_SANC,\r\n" + 
				"       sum(ACHIVE_LOAN_DISB) ACHIVE_LOAN_DISB,\r\n" + 
				"       sum(TARGET_UC) TARGET_UC,\r\n" + 
				"       sum(TARGET_CL) TARGET_CL,\r\n" + 
				"       sum(CL_RECOVERY) CL_RECOVERY,\r\n" + 
				"       sum(UC_RECOVERY) UC_RECOVERY,\r\n" + 
				"       sum(TARGET_RECOVERY) TARGET_RECOVERY,\r\n" + 
				"       sum(ACHIVE_RECOVERY) ACHIVE_RECOVERY\r\n" + 
				"  from (select TARGET_LOAN_SANC,\r\n" + 
				"               TARGET_LOAN_DISB,\r\n" + 
				"               ACHIVE_LOAN_SANC,\r\n" + 
				"               ACHIVE_LOAN_DISB,\r\n" + 
				"               ACHIVE_LOAN_SANC_PCT,\r\n" + 
				"               ACHIVE_LOAN_DISB_PCT,\r\n" + 
				"               TARGET_UC,\r\n" + 
				"               TARGET_CL,\r\n" + 
				"               CL_RECOVERY,\r\n" + 
				"               UC_RECOVERY,\r\n" + 
				"               UC_RECOVERY_PCT,\r\n" + 
				"               CL_RECOVERY_PCT,\r\n" + 
				"               \r\n" + 
				"               TARGET_UC + TARGET_CL target_recovery,\r\n" + 
				"               CL_RECOVERY + UC_RECOVERY achive_recovery,\r\n" + 
				"               case TARGET_UC + TARGET_CL\r\n" + 
				"                 when 0 then\r\n" + 
				"                  0\r\n" + 
				"                 else\r\n" + 
				"                  (CL_RECOVERY + UC_RECOVERY) / (TARGET_UC + TARGET_CL) * 100\r\n" + 
				"               end achive_recovery_pct\r\n" + 
				"          from table(pkg_mis_rpt_ho.fn_get_LOAN_details_data('2023-2024')) natural\r\n" + 
				"          join table(pkg_mis_rpt_ho.fn_get_LOAN_data('2023-2024')) natural\r\n" + 
				"          join table(pkg_mis_rpt_ho.fn_get_recovery_data('2023-2024'))\r\n" + 
				"         order by branch_code)";
		ResultMap.putAll(FetchDataImp.FetchQueryData(sql));
		return ResultMap;
	}
	
	public Map<String, String> FetchZODashBoard(Map DataMap) throws IOException {
		ResultMap.put("ERROR_MSG", "");
		String sql = "select ZONAL_OFFICE,ZONAL_OFFICE_NAME,sum(TARGET_LOAN_SANC) TARGET_LOAN_SANC,\r\n" + 
				"       sum(TARGET_LOAN_DISB) TARGET_LOAN_DISB,\r\n" + 
				"       sum(ACHIVE_LOAN_SANC) ACHIVE_LOAN_SANC,\r\n" + 
				"       sum(ACHIVE_LOAN_DISB) ACHIVE_LOAN_DISB,\r\n" + 
				"       sum(TARGET_UC) TARGET_UC,\r\n" + 
				"       sum(TARGET_CL) TARGET_CL,\r\n" + 
				"       sum(CL_RECOVERY) CL_RECOVERY,\r\n" + 
				"       sum(UC_RECOVERY) UC_RECOVERY,\r\n" + 
				"       sum(TARGET_RECOVERY) TARGET_RECOVERY,\r\n" + 
				"       sum(ACHIVE_RECOVERY) ACHIVE_RECOVERY\r\n" + 
				"  from (select ZONAL_OFFICE,ZONAL_OFFICE_NAME,TARGET_LOAN_SANC,\r\n" + 
				"               TARGET_LOAN_DISB,\r\n" + 
				"               ACHIVE_LOAN_SANC,\r\n" + 
				"               ACHIVE_LOAN_DISB,\r\n" + 
				"               ACHIVE_LOAN_SANC_PCT,\r\n" + 
				"               ACHIVE_LOAN_DISB_PCT,\r\n" + 
				"               TARGET_UC,\r\n" + 
				"               TARGET_CL,\r\n" + 
				"               CL_RECOVERY,\r\n" + 
				"               UC_RECOVERY,\r\n" + 
				"               UC_RECOVERY_PCT,\r\n" + 
				"               CL_RECOVERY_PCT,\r\n" + 
				"               \r\n" + 
				"               TARGET_UC + TARGET_CL target_recovery,\r\n" + 
				"               CL_RECOVERY + UC_RECOVERY achive_recovery,\r\n" + 
				"               case TARGET_UC + TARGET_CL\r\n" + 
				"                 when 0 then\r\n" + 
				"                  0\r\n" + 
				"                 else\r\n" + 
				"                  (CL_RECOVERY + UC_RECOVERY) / (TARGET_UC + TARGET_CL) * 100\r\n" + 
				"               end achive_recovery_pct\r\n" + 
				"          from table(pkg_mis_rpt_ho.fn_get_LOAN_details_data('2023-2024')) natural\r\n" + 
				"          join table(pkg_mis_rpt_ho.fn_get_LOAN_data('2023-2024')) natural\r\n" + 
				"          join table(pkg_mis_rpt_ho.fn_get_recovery_data('2023-2024'))\r\n" + 
				"        ) where ZONAL_OFFICE=? group by ZONAL_OFFICE,ZONAL_OFFICE_NAME order by ZONAL_OFFICE";

		ResultMap.putAll(FetchDataImp.FetchQueryData(sql));		
		return ResultMap;
	}
	
	
	public Map<String, String> FetchToDOList(Map DataMap) throws IOException {
		ResultMap.put("ERROR_MSG", "");
		String sql = null;
		Connection con = dataSourceInf.OpenConnection();
		ResultSet rs = null;
		PreparedStatement stmt = null;
		try {
				
			sql = "  select rtrim(xmlagg(xmlelement(product, DESCRIPTION || '@@' || TO_DO_TYPE || '**').extract('//text()') ).extract('//text()')\r\n" + 
					"                     .getclobval()) LIST\r\n" + 
					"          from (select DESCRIPTION,TO_DO_TYPE from pkg_LMS_Consolidated.fn_get_todo(?))";
		
			stmt = con.prepareStatement(sql);
			stmt.setString(1, DataMap.get("OfficeCode").toString());
			rs = stmt.executeQuery();

			if (rs.next()) {
				Clob clob = rs.getClob("LIST");
				ResultMap.putAll(ConvertMetaData.ParseMetaClobData(clob));
			} else {
				ResultMap.put("ERROR_MSG", "No Data Fund");
			}

		} catch (NullPointerException e) {
			ResultMap.put("ERROR_MSG", "");
		} catch (SQLException e) {
			ResultMap.put("ERROR_MSG", e.getMessage().toString());
			e.printStackTrace();
		} 
		
		dataSourceInf.CloseConnection(con);
		dataSourceInf.CloseConnection(stmt);
		dataSourceInf.CloseConnection(rs);

		return ResultMap;
	}
	
	
	public Map<String, String> GeemployeeList(Map DataMap) throws Exception {

		ResultMap.put("ERROR_MSG", "");
		
		String sql = "select rtrim(xmlagg(xmlelement(e, emp_id || '@@' || Name_Details, ',').extract('//text()') order by desig_code)\r\n"
				+ "              .getclobval(), + ',') LIST\r\n"
				+ "  from (select s.emp_id, desig_code, 'PF: ' || e.emp_id || ' ' || e.emp_name || ' (' || d.designation_desc || ')' Name_Details\r\n"
				+ "           from prms_emp_sal s\r\n"
				+ "           join prms_employee e\r\n"
				+ "             on (s.emp_id = e.emp_id)\r\n"
				+ "           join prms_designation d\r\n"
				+ "             on (d.designation_code = s.desig_code)\r\n"
				+ "          where (s.emp_brn_code in ((select ZONAL_OFF_CODE from branch_zonal where BRANCH_OFF_CODE = ?)) or\r\n"
				+ "                s.emp_brn_code = ?)\r\n"
				+ "                and s.desig_code < 65\r\n"
				+ "                and s.acc_no_active = 'Y'\r\n"
				+ "          order by desig_code)\r\n"
				+ "";
		Connection con = dataSourceInf.OpenConnection();
		ResultSet rs = null;
		PreparedStatement stmt = null;
		try {
			stmt = con.prepareStatement(sql);
			stmt.setString(1, DataMap.get("BranchCode").toString());
			stmt.setString(2, DataMap.get("BranchCode").toString());
			rs = stmt.executeQuery();

			if (rs.next()) {
				Clob clob = rs.getClob("LIST");
				ResultMap.putAll(ConvertMetaData.ParseMetaClobData(clob));
			} else {
				ResultMap.put("ERROR_MSG", "No Data Fund");
			}

		} catch (SQLException e) {
			ResultMap.put("ERROR_MSG", e.getMessage().toString());
			e.printStackTrace();
		} finally {
			try {
				con.close();
				stmt.close();
			} catch (SQLException e) {
				e.printStackTrace();
			}
		}
		return ResultMap;
	}
	
	public Map<String, String> UpdateAssignmentData(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
		Connection con = null;
		CallableStatement cstmt = null;
		try {
			ApplicationLog.LMSLoging(DataMap, "LoanAssignment");
			con = dataSourceInf.OpenConnection();
			cstmt = con.prepareCall("CALL pkg_mis_entry.sp_loan_Assignment(?,?,?,?,?,?)");
			cstmt.setString(1, DataMap.get("OfficeCode").toString());
			cstmt.setString(2, DataMap.get("LoanCode").toString());
			cstmt.setString(3, DataMap.get("EmployeeId").toString());
			cstmt.setString(4, DataMap.get("Remarks").toString());
			cstmt.setString(5, DataMap.get("User_Id").toString());
			cstmt.registerOutParameter(6, java.sql.Types.VARCHAR);
			cstmt.execute();
			String error = cstmt.getString(6);
			if (error != null) {
				ResultMap.put("ERROR_MSG", error); 
			} else {
				ResultMap.put("SUCCESS", "Loan Assisnment Sucessfully Updated!!");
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
	
	public Map<String, String> LawsuitInfo(Map DataMap) throws IOException {
		Map<String, String> ResultMap = new HashMap<String, String>();

		ResultMap.put("ERROR_MSG", "");
		
		String sql = null;

		Connection con = dataSourceInf.OpenConnection();
		ResultSet rs = null;
		PreparedStatement stmt = null;
		try {
				
			sql = "select rtrim(xmlagg(xmlelement(product, LOC_CODE||'-'||LOAN_CODE || '@' || NAME1 || '@' || BALANCE ||\r\n" + 
					"            '@' || OVERDUE||'@'||LN_CRITERIA ||'@'||inst_due||'@'|| (select b.brn_name from prms_mbranch b where b.brn_code=LOC_CODE)||'@'||pkg_lms_consolidated.fn_get_recovery_byLoan(LOC_CODE,LOAN_CODE) ||'@'||to_char(add_months(REPAY_DATE,LOAN_PERIOD),'DD/MM/YYYY')||'@'||pkg_mis_rpt.fn_get_Assignment(LOC_CODE,LOAN_CODE)||'**').extract('//text()')\r\n" + 
					"					  order by LOC_CODE, LOAN_CODE,LN_CRITERIA).extract('//text()').getclobval()) LIST\r\n" + 
					"           from (pkg_lms.fn_getLegalAccountData(?))";
		
			stmt = con.prepareStatement(sql);
			stmt.setString(1, DataMap.get("BranchCode").toString());
			rs = stmt.executeQuery();

			if (rs.next()) {
				Clob clob = rs.getClob("LIST");
				Reader r = clob.getCharacterStream();
				StringBuffer buffer = new StringBuffer();
				int ch;
				while ((ch = r.read()) != -1) {  
					buffer.append("" + (char) ch);
				}
				ResultMap.put("LIST", buffer.toString());
				// System.out.println(ResultMap);
			} else {
				ResultMap.put("ERROR_MSG", "No Account list Found");
			}

		} catch (NullPointerException e) {
			ResultMap.put("ERROR_MSG", "No Account list Found");
		} catch (SQLException e) {
			ResultMap.put("ERROR_MSG", e.getMessage().toString());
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
	
	
	public Map<String, String> LoanAccountList(Map DataMap) throws IOException {
		Map<String, String> ResultMap = new HashMap<String, String>();

		ResultMap.put("ERROR_MSG", "");
		
		String sql = null;

		Connection con = dataSourceInf.OpenConnection();
		ResultSet rs = null;
		PreparedStatement stmt = null;
		try {
				
			sql = "select rtrim(xmlagg(xmlelement(product, LOC_CODE||'-'||LOAN_CODE || '@' || NAME1 || '@' || PRODUCT_NATURE ||\r\n" + 
					"            '@'||(select b.brn_name from prms_mbranch b where b.brn_code=LOC_CODE)||'@' || SANC_AMT||'@'||decode(REPAY_DATE,'','NF',REPAY_DATE)||'**').extract('//text()')\r\n" + 
					"					  ).extract('//text()').getclobval()) LIST\r\n" + 
					"           from (pkg_lms.fn_getLoanAcList(?) )";
		
			stmt = con.prepareStatement(sql);
			stmt.setString(1, DataMap.get("BranchCode").toString());
			rs = stmt.executeQuery();

			if (rs.next()) {
				Clob clob = rs.getClob("LIST");
				Reader r = clob.getCharacterStream();
				StringBuffer buffer = new StringBuffer();
				int ch;
				while ((ch = r.read()) != -1) {  
					buffer.append("" + (char) ch);
				}
				ResultMap.put("LIST", buffer.toString());
				// System.out.println(ResultMap);
			} else {
				ResultMap.put("ERROR_MSG", "No Account list Found");
			}

		} catch (NullPointerException e) {
			ResultMap.put("ERROR_MSG", "No Account list Found");
		} catch (SQLException e) {
			ResultMap.put("ERROR_MSG", e.getMessage().toString());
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
	
	
	public Map<String, String> getRefixList(Map DataMap) throws IOException {
		Map<String, String> ResultMap = new HashMap<String, String>();

		ResultMap.put("ERROR_MSG", "");
		
		String sql = null;

		Connection con = dataSourceInf.OpenConnection();
		ResultSet rs = null;
		PreparedStatement stmt = null;
		try {
				
			sql = "select rtrim(xmlagg(xmlelement(product, LOC_CODE||'-'||LOAN_CODE || '@' || NAME1 || '@' || PRODUCT_NATURE ||\r\n" + 
					"            '@'||(select b.brn_name from prms_mbranch b where b.brn_code=LOC_CODE)||'@' || SANC_AMT||'@'||decode(REPAY_DATE,'','NF',REPAY_DATE)||'**').extract('//text()')\r\n" + 
					"					  ).extract('//text()').getclobval()) LIST\r\n" + 
					"           from (pkg_lms.fn_getLoanRefixAcList(?) )";
		
			stmt = con.prepareStatement(sql);
			stmt.setString(1, DataMap.get("BranchCode").toString());
			rs = stmt.executeQuery();

			if (rs.next()) {
				Clob clob = rs.getClob("LIST");
				Reader r = clob.getCharacterStream();
				StringBuffer buffer = new StringBuffer();
				int ch;
				while ((ch = r.read()) != -1) {  
					buffer.append("" + (char) ch);
				}
				ResultMap.put("LIST", buffer.toString());
				// System.out.println(ResultMap);
			} else {
				ResultMap.put("ERROR_MSG", "No Account list Found");
			}

		} catch (NullPointerException e) {
			ResultMap.put("ERROR_MSG", "No Account list Found");
		} catch (SQLException e) {
			ResultMap.put("ERROR_MSG", e.getMessage().toString());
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
	
	public Map<String, String> getRSList(Map DataMap) throws IOException {
		Map<String, String> ResultMap = new HashMap<String, String>();

		ResultMap.put("ERROR_MSG", "");
		
		String sql = null;

		Connection con = dataSourceInf.OpenConnection();
		ResultSet rs = null;
		PreparedStatement stmt = null;
		try {
				
			sql = "select rtrim(xmlagg(xmlelement(product, LOC_CODE||'-'||LOAN_CODE || '@' || NAME1 || '@' || PRODUCT_NATURE ||\r\n" + 
					"            '@'||(select b.brn_name from prms_mbranch b where b.brn_code=LOC_CODE)||'@' || SANC_AMT||'@'||decode(REPAY_DATE,'','NF',REPAY_DATE)||'**').extract('//text()')\r\n" + 
					"					  ).extract('//text()').getclobval()) LIST\r\n" + 
					"           from (pkg_lms.fn_getLoanRSList(?) )";
		
			stmt = con.prepareStatement(sql);
			stmt.setString(1, DataMap.get("BranchCode").toString());
			rs = stmt.executeQuery();

			if (rs.next()) {
				Clob clob = rs.getClob("LIST");
				Reader r = clob.getCharacterStream();
				StringBuffer buffer = new StringBuffer();
				int ch;
				while ((ch = r.read()) != -1) {  
					buffer.append("" + (char) ch);
				}
				ResultMap.put("LIST", buffer.toString());
				// System.out.println(ResultMap);
			} else {
				ResultMap.put("ERROR_MSG", "No Account list Found");
			}

		} catch (NullPointerException e) {
			ResultMap.put("ERROR_MSG", "No Account list Found");
		} catch (SQLException e) {
			ResultMap.put("ERROR_MSG", e.getMessage().toString());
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
	
	public Map<String, String> getBFList(Map DataMap) throws IOException {
		Map<String, String> ResultMap = new HashMap<String, String>();

		ResultMap.put("ERROR_MSG", "");
		
		String sql = null;

		Connection con = dataSourceInf.OpenConnection();
		ResultSet rs = null;
		PreparedStatement stmt = null;
		try {
				
			sql = "select rtrim(xmlagg(xmlelement(product, LOC_CODE||'-'||LOAN_CODE || '@' || NAME1 || '@' || PRODUCT_NATURE ||\r\n" + 
					"            '@'||(select b.brn_name from prms_mbranch b where b.brn_code=LOC_CODE)||'@' || SANC_AMT||'@'||decode(REPAY_DATE,'','NF',REPAY_DATE)||'**').extract('//text()')\r\n" + 
					"					  ).extract('//text()').getclobval()) LIST\r\n" + 
					"           from (pkg_lms.fn_getLoanBFList(?) )";
		
			stmt = con.prepareStatement(sql);
			stmt.setString(1, DataMap.get("BranchCode").toString());
			rs = stmt.executeQuery();

			if (rs.next()) {
				Clob clob = rs.getClob("LIST");
				Reader r = clob.getCharacterStream();
				StringBuffer buffer = new StringBuffer();
				int ch;
				while ((ch = r.read()) != -1) {  
					buffer.append("" + (char) ch);
				}
				ResultMap.put("LIST", buffer.toString());
				// System.out.println(ResultMap);
			} else {
				ResultMap.put("ERROR_MSG", "No Account list Found");
			}

		} catch (NullPointerException e) {
			ResultMap.put("ERROR_MSG", "No Account list Found");
		} catch (SQLException e) {
			ResultMap.put("ERROR_MSG", e.getMessage().toString());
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

	public Map<String, String> getADList(Map DataMap) throws IOException {
		Map<String, String> ResultMap = new HashMap<String, String>();

		ResultMap.put("ERROR_MSG", "");
		
		String sql = null;

		Connection con = dataSourceInf.OpenConnection();
		ResultSet rs = null;
		PreparedStatement stmt = null;
		try {
				
			sql = "select rtrim(xmlagg(xmlelement(product, LOC_CODE||'-'||LOAN_CODE || '@' || NAME1 || '@' || PRODUCT_NATURE ||\r\n" + 
					"            '@'||(select b.brn_name from prms_mbranch b where b.brn_code=LOC_CODE)||'@' || SANC_AMT||'@'||decode(REPAY_DATE,'','NF',REPAY_DATE)||'**').extract('//text()')\r\n" + 
					"					  ).extract('//text()').getclobval()) LIST\r\n" + 
					"           from (pkg_lms.fn_getLoanADList(?) )";
		
			stmt = con.prepareStatement(sql);
			stmt.setString(1, DataMap.get("BranchCode").toString());
			rs = stmt.executeQuery();

			if (rs.next()) {
				Clob clob = rs.getClob("LIST");
				Reader r = clob.getCharacterStream();
				StringBuffer buffer = new StringBuffer();
				int ch;
				while ((ch = r.read()) != -1) {  
					buffer.append("" + (char) ch);
				}
				ResultMap.put("LIST", buffer.toString());
				// System.out.println(ResultMap);
			} else {
				ResultMap.put("ERROR_MSG", "No Account list Found");
			}

		} catch (NullPointerException e) {
			ResultMap.put("ERROR_MSG", "No Account list Found");
		} catch (SQLException e) {
			ResultMap.put("ERROR_MSG", e.getMessage().toString());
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
	
	public Map<String, String> GetSerachList(Map DataMap) throws IOException {
		Map<String, String> ResultMap = new HashMap<String, String>();

		ResultMap.put("ERROR_MSG", "");
		
		String sql = null;

		Connection con = dataSourceInf.OpenConnection();
		ResultSet rs = null;
		PreparedStatement stmt = null;
		try {
				
			sql = "select rtrim(xmlagg(xmlelement(product, LOC_CODE||'-'||LOAN_CODE || '@' || NAME1 || '@' || PRODUCT_NATURE ||\r\n" + 
					"            '@'||(select b.brn_name from prms_mbranch b where b.brn_code=LOC_CODE)||'@' || SANC_AMT||'@'||decode(REPAY_DATE,'','NF',REPAY_DATE)||'**').extract('//text()')\r\n" + 
					"					  ).extract('//text()').getclobval()) LIST\r\n" + 
					"           from (pkg_lms.fn_getFindAccount(?) )";
		
			stmt = con.prepareStatement(sql);
			stmt.setString(1, DataMap.get("LoanCode").toString());
			rs = stmt.executeQuery();

			if (rs.next()) {
				Clob clob = rs.getClob("LIST");
				Reader r = clob.getCharacterStream();
				StringBuffer buffer = new StringBuffer();
				int ch;
				while ((ch = r.read()) != -1) {  
					buffer.append("" + (char) ch);
				}
				ResultMap.put("LIST", buffer.toString());
				// System.out.println(ResultMap);
			} else {
				ResultMap.put("ERROR_MSG", "No Account list Found");
			}

		} catch (NullPointerException e) {
			ResultMap.put("ERROR_MSG", "No Account list Found");
		} catch (SQLException e) {
			ResultMap.put("ERROR_MSG", e.getMessage().toString());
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
	
	
	public Map<String, String> GetLoanEmailList(Map DataMap) throws IOException {
		Map<String, String> ResultMap = new HashMap<String, String>();

		ResultMap.put("ERROR_MSG", "");
		
		String sql = null;

		Connection con = dataSourceInf.OpenConnection();
		ResultSet rs = null;
		PreparedStatement stmt = null;
		try {
				
			sql = "select rtrim(xmlagg(xmlelement(product, LOC_CODE||'-'||LOAN_CODE || ',' || NAME1 || ',' || PRODUCT_NATURE ||\r\n" + 
					"            ','||(select b.brn_name from prms_mbranch b where b.brn_code=LOC_CODE)||',' || EMAIL||','||FIN_YEAR||'**').extract('//text()')\r\n" + 
					"					  ).extract('//text()').getclobval()) LIST\r\n" + 
					"           from (pkg_lms.fn_getLoanEmail(?,?))";
		
			stmt = con.prepareStatement(sql);
			stmt.setString(1, DataMap.get("BranchCode").toString());
			stmt.setString(2, DataMap.get("LoanCode").toString());
			rs = stmt.executeQuery();

			if (rs.next()) {
				Clob clob = rs.getClob("LIST");
				Reader r = clob.getCharacterStream();
				StringBuffer buffer = new StringBuffer();
				int ch;
				while ((ch = r.read()) != -1) {  
					buffer.append("" + (char) ch);
				}
				ResultMap.put("LIST", buffer.toString());
				// System.out.println(ResultMap);
			} else {
				ResultMap.put("ERROR_MSG", "No Account list Found");
			}

		} catch (NullPointerException e) {
			ResultMap.put("ERROR_MSG", "No Account list Found");
		} catch (SQLException e) {
			ResultMap.put("ERROR_MSG", e.getMessage().toString());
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
	
	
	public Map<String, String> EmailPersonalLedgerToBorrower(Map DataMap) throws Exception {
		ServiceUrl ServiceUrl =servicePropertiesImp.GetAPIproperties();
		Map<String, String> TokenRequest = new HashMap<String, String>();
		Map<String, String> DataRequest = new HashMap<String, String>();
		Map<String, String> ResponseMap = new HashMap<String, String>();
		
		TokenRequest.put("email", ServiceUrl.getUserId());
		TokenRequest.put("password", ServiceUrl.getPassword());		
		ResponseMap=bhbfcService.GetRequestToken(TokenRequest, ServiceUrl.getTokenUrl());			
		DataRequest.put("branchCode", DataMap.get("branchCode").toString());
		DataRequest.put("loanAc", DataMap.get("loanAc").toString());
		DataRequest.put("finYear",DataMap.get("finYear").toString());
		DataRequest.put("type", DataMap.get("type").toString());
		DataRequest.put("emailId", DataMap.get("emailId").toString());
		ResponseMap=bhbfcService.MakeApiCall(DataRequest, ServiceUrl.getSingleLoanStmtMailUrl(),"Bearer "+ResponseMap.get("accessToken").toString());		
		ResultMap.put("SUCCESS", "Email Sucessfully Sent");
		ResultMap.put("ERROR_MSG", "");
		return ResultMap;
		
	}
	
	
}
