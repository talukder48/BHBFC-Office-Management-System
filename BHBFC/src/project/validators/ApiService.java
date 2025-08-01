package project.validators;
/*Optimization Done*/
import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.ResultSetMetaData;
import java.sql.SQLException;
import java.util.Base64;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.Map;

import org.apache.commons.lang.StringUtils;
import project.Common.Interface.ConvertMetaData;
import project.Common.Interface.DataSourceInf;
import project.Common.Interface.FetchData;
import project.Common.Service.ConvertMetaDataImp;
import project.Common.Service.DataSourceInfImp;
import project.Common.Service.FetchDataImp;
import project.Utilities.ApplicationLog;
import project.Utilities.DBUtils;
import project.Utilities.ProjectUtils;
import project.api.Service.RestAPIClient;

public class ApiService {
	Map<String, String> ResultMap = new HashMap<String, String>();
	ConvertMetaData ConvertMetaData=new ConvertMetaDataImp();
	FetchData  FetchDataImp=new FetchDataImp();
	DataSourceInf dataSourceInf=new DataSourceInfImp();
	public ApiService() {
		ResultMap.clear();
	}

	public Map<String, String> FetchAPIData(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");

		if (DataMap.get("OfficeCode").toString().equals(null) || DataMap.get("OfficeCode").toString().equals("")
				|| DataMap.get("OfficeCode").toString() == "" || DataMap.get("OfficeCode").toString() == null) {
			ResultMap.put("ERROR_MSG", "Session Time Out!! Please log In again");
		} else {
			
			String sql = "select a.loc_code,a.loan_code,a.product_nature,a.borrower_name,a.ln_status,decode(a.mobile_no,'','NF',a.MOBILE_NO)MOBILE_NO from loan_account a where loc_code = ?  and loan_code = ?";			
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
				} catch (SQLException e) {
					e.printStackTrace();
				}
			}
		}
		return ResultMap;
	}


	public LinkedList GetApiBankList(Map DataMap) {
		String ProductNature="NF";
		LinkedList<Map> BankList = new LinkedList<Map>();
		String sql=null;
			
		Connection con = dataSourceInf.OpenConnection();
		CallableStatement cstmt = null;
		try {
			cstmt = con.prepareCall("CALL pkg_Report_LMS.sp_product_nature(?,?,?)");
			cstmt.setString(1, DataMap.get("OfficeCode").toString());
			cstmt.setString(2, DataMap.get("LoanCode").toString());
			cstmt.registerOutParameter(3, java.sql.Types.VARCHAR);
			cstmt.execute();
			ProductNature = cstmt.getString(3);
			cstmt.close();
		}catch(Exception e) {
			
		}
		try {
			cstmt.close();
		} catch (SQLException e1) {
			e1.printStackTrace();
		}
		
		
		
		if (ProductNature.equals("NF")) {
			ProductNature=DataMap.get("ProductNature").toString();
		}
		if (ProductNature.equals("MON")) {
			sql = "select *from api_banklist y where y.status='S'";
		}		
		else {
			sql = "select *from api_banklist y where y.status='Y'";
		}		 
		
		PreparedStatement stmt = null;
		ResultSet rs = null;
		try {
			stmt = con.prepareStatement(sql);
			rs = stmt.executeQuery();
			while (rs.next()) {
				Map<String, String> BankInfo = new HashMap<String, String>();
				ResultSetMetaData rsmd = rs.getMetaData();
				for (int i = 1; i <= rsmd.getColumnCount(); i++) {
					try {
						BankInfo.put(rsmd.getColumnName(i),
								StringUtils.isBlank(rs.getObject(i).toString()) ? "" : rs.getObject(i).toString());
					} catch (Exception e) {
						System.out.println(rsmd.getColumnName(i) + "--" + e.getMessage());
					}
				}
				BankList.add(BankInfo);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		try {
			con.close();
		} catch (SQLException e) {
			e.printStackTrace();
		}
        
		
		return BankList;
	}
	
	
	public String PostToAPIList(@SuppressWarnings("rawtypes") Map DataMap, String SentReference) {
		
		Connection con = null;
		CallableStatement cstmt = null;
		String ReturnCheck = "TRUE";
		try {
			con = dataSourceInf.OpenConnection();
			cstmt = con.prepareCall("CALL PKG_API.sp_loan_account_info(?,?,?,?,?,?,?,?)");
			cstmt.setString(1, DataMap.get("OfficeCode").toString());
			cstmt.setString(2, DataMap.get("LoanCode").toString());
			cstmt.setString(3, DataMap.get("ProductNature").toString());
			cstmt.setString(4, DataMap.get("BorrowerName").toString());
			cstmt.setString(5, DataMap.get("lnstatus").toString());
			cstmt.setString(6, DataMap.get("PhoneNumber").toString());
			cstmt.setString(7, SentReference);
			cstmt.registerOutParameter(8, java.sql.Types.VARCHAR);
			cstmt.execute();
			String error = cstmt.getString(8);
			if (error != null) {
				ReturnCheck = "FALSE";
			}

		} catch (Exception e) {
			ReturnCheck = "FALSE";
		} finally {
			try {
				con.close();
				cstmt.close();
			} catch (SQLException e) {
				e.printStackTrace();
			}
		}

		return ReturnCheck;
	}

	public String PostBankList(Map DataMap, String EntryType, String BankID, String Status) {
		
		Connection con = null;
		CallableStatement cstmt = null;
		String ReturnCheck = "TRUE";
		try {
			con = dataSourceInf.OpenConnection();
			cstmt = con.prepareCall("CALL PKG_API.sp_loan_account_bank(?,?,?,?,?,?,?,?,?)");
			cstmt.setString(1, DataMap.get("OfficeCode").toString());
			cstmt.setString(2, DataMap.get("LoanCode").toString());
			cstmt.setString(3, DataMap.get("BorrowerName").toString());
			cstmt.setString(4, DataMap.get("lnstatus").toString());
			cstmt.setString(5, DataMap.get("PhoneNumber").toString());
			cstmt.setString(6, BankID);
			cstmt.setString(7, EntryType);
			cstmt.setString(8, Status);
			cstmt.registerOutParameter(9, java.sql.Types.VARCHAR);
			cstmt.execute();
			String error = cstmt.getString(9);
			if (error != null) {
				ReturnCheck = "FALSE";
			}

		} catch (Exception e) {
			ReturnCheck = "FALSE";
		} finally {
			try {
				con.close();
				cstmt.close();
			} catch (SQLException e) {
				e.printStackTrace();
			}
		}

		return ReturnCheck;
	}
	public int PostingCheck(@SuppressWarnings("rawtypes") Map DataMap,String BankID) {
		int BankPostingStatus=0;
			
			String sql = "select distinct a.loc_code,a.loan_code  from loan_account_bank a where a.loan_code = ? and a.loc_code = ? and a.bankid=? and a.entry_status='Sucess'";
			Connection con = dataSourceInf.OpenConnection();
			PreparedStatement stmt = null;
			ResultSet rs = null;
			try {
				stmt = con.prepareStatement(sql);				
				stmt.setString(1, DataMap.get("LoanCode").toString());
				stmt.setString(2, DataMap.get("OfficeCode").toString());
				stmt.setString(3, BankID);
				rs = stmt.executeQuery();
				if (rs.next()) {
					BankPostingStatus=1;
				}
				else {
					BankPostingStatus=0;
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
		return BankPostingStatus;
	}
	
	private static final String getBasicAuthenticationHeader(String username, String password) {
	    String valueToEncode = username + ":" + password;
	    return "Basic " + Base64.getEncoder().encodeToString(valueToEncode.getBytes());
	}
	
@SuppressWarnings("unchecked")
	public Map<String, String> AccountSentToListedBank(@SuppressWarnings("rawtypes") Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
		String SentReference = "";
		int isPosting = 0;
		@SuppressWarnings("rawtypes")
		LinkedList<Map> BankList = new LinkedList<Map>();
		Map<String, String> ADATA_REQ = new HashMap<String, String>();
		Map<String, String> TOKEN_REQ = new HashMap<String, String>();
		Map<String, String> DATA_RES = new HashMap<String, String>();
		Map<String, String> TOK_RES = new HashMap<String, String>();
		ApplicationLog.LMSLoging(DataMap, "API-Call");
		BankList = GetApiBankList(DataMap);
		@SuppressWarnings("rawtypes")
		Iterator it = BankList.iterator();
		while (it.hasNext()) {
			Map<String, String> BankInfo = new HashMap<String, String>();
			BankInfo = (Map<String, String>) it.next();
			DATA_RES.clear();
			TOK_RES.clear();
			try {
				if (BankInfo.get("BANK_ID").equals("IBBL")) {
					isPosting = PostingCheck(DataMap, BankInfo.get("BANK_ID"));
					
					if (isPosting == 0) {
						try {						
							try {
								TOK_RES = ProjectUtils.JasonStringToHashMap(new RestAPIClient(BankInfo.get("TOKEN_LINK")).APICalltoIBBL(getBasicAuthenticationHeader(BankInfo.get("USER_NAME"),BankInfo.get("USER_PASSWORD")), TOKEN_REQ));
								ApplicationLog.API_responseTracer(DataMap.get("OfficeCode").toString(),DataMap.get("LoanCode").toString(), BankInfo.get("BANK_ID"), "Token", TOKEN_REQ,TOK_RES);
								ADATA_REQ.clear();
								ADATA_REQ.put("token", TOK_RES.get("token"));
								ADATA_REQ.put("accountNo", DataMap.get("LoanCode").toString());
								ADATA_REQ.put("branchCode", DataMap.get("OfficeCode").toString());
								ADATA_REQ.put("branchName", DataMap.get("branchName").toString());
								ADATA_REQ.put("accountName", DataMap.get("BorrowerName").toString());							
								ADATA_REQ.put("mobileNo", DataMap.get("PhoneNumber").toString());
								DATA_RES = ProjectUtils.JasonStringToHashMap(new RestAPIClient(BankInfo.get("ACCOUNTSAVE_LINK")).APICalltoIBBL(getBasicAuthenticationHeader(BankInfo.get("USER_NAME"),BankInfo.get("USER_PASSWORD")), ADATA_REQ));
								ApplicationLog.API_responseTracer(DataMap.get("OfficeCode").toString(),DataMap.get("LoanCode").toString(), BankInfo.get("BANK_ID"), "AccountAdd", ADATA_REQ,DATA_RES);				
							}catch(Exception e) {
								DATA_RES.clear();
							}		
							if (DATA_RES.isEmpty() || !String.valueOf(TOK_RES.get("statusCode")).equals("200.0")) {
								PostBankList(DataMap, "API-Add", BankInfo.get("BANK_ID"), "Fail");
								SentReference = SentReference + BankInfo.get("BANK_ID") + ":201||";
							} else {
								PostBankList(DataMap, "API-Add", BankInfo.get("BANK_ID"), "Sucess");
								SentReference = SentReference + BankInfo.get("BANK_ID") + ":200||";
							}
						} catch (Exception e) {
							e.getStackTrace();
							PostBankList(DataMap, "API-Add", BankInfo.get("BANK_ID"), "Fail");
							SentReference = SentReference + BankInfo.get("BANK_ID") + ":201||";
						}
					}
					else {
						try {						
							try {
								TOK_RES = ProjectUtils.JasonStringToHashMap(new RestAPIClient(BankInfo.get("TOKEN_LINK")).APICalltoIBBL(getBasicAuthenticationHeader(BankInfo.get("USER_NAME"),BankInfo.get("USER_PASSWORD")), TOKEN_REQ));
								ApplicationLog.API_responseTracer(DataMap.get("OfficeCode").toString(),DataMap.get("LoanCode").toString(), BankInfo.get("BANK_ID"), "Token", TOKEN_REQ,TOK_RES);
								ADATA_REQ.clear();
								ADATA_REQ.put("token", TOK_RES.get("token"));
								ADATA_REQ.put("accountNo", DataMap.get("LoanCode").toString());
								ADATA_REQ.put("branchCode", DataMap.get("OfficeCode").toString());
								ADATA_REQ.put("branchName", DataMap.get("branchName").toString());
								ADATA_REQ.put("accountName", DataMap.get("BorrowerName").toString());	
								ADATA_REQ.put("accountStatus", DataMap.get("lnstatus").toString());
								ADATA_REQ.put("mobileNo", DataMap.get("PhoneNumber").toString());
								DATA_RES = ProjectUtils.JasonStringToHashMap(new RestAPIClient(BankInfo.get("ACCOUNTMODIFY_LINK")).APICalltoIBBL(getBasicAuthenticationHeader(BankInfo.get("USER_NAME"),BankInfo.get("USER_PASSWORD")), ADATA_REQ));
								ApplicationLog.API_responseTracer(DataMap.get("OfficeCode").toString(),DataMap.get("LoanCode").toString(), BankInfo.get("BANK_ID"), "AccountModify", ADATA_REQ,DATA_RES);				
							}catch(Exception e) {
								DATA_RES.clear();
							}		
							if (DATA_RES.isEmpty() || !String.valueOf(TOK_RES.get("statusCode")).equals("200.0")) {
								PostBankList(DataMap, "API-Mod", BankInfo.get("BANK_ID"), "Fail");
								SentReference = SentReference + BankInfo.get("BANK_ID") + ":201||";
							} else {
								PostBankList(DataMap, "API-Mod", BankInfo.get("BANK_ID"), "Sucess");
								SentReference = SentReference + BankInfo.get("BANK_ID") + ":200||";
							}
						} catch (Exception e) {
							e.getStackTrace();
							PostBankList(DataMap, "API-Mod", BankInfo.get("BANK_ID"), "Fail");
							SentReference = SentReference + BankInfo.get("BANK_ID") + ":201||";
						}
					}
					
					
				} else if (BankInfo.get("BANK_ID").equals("NBL")) {
					isPosting = PostingCheck(DataMap, BankInfo.get("BANK_ID"));
					if (isPosting == 0) {
						try {
							TOKEN_REQ.put("Username", BankInfo.get("USER_NAME"));
							TOKEN_REQ.put("password", BankInfo.get("USER_PASSWORD"));
							TOK_RES = ProjectUtils.JasonStringToHashMap(new RestAPIClient(BankInfo.get("TOKEN_LINK")).APICalltoBank(TOKEN_REQ));
							ApplicationLog.API_responseTracer(DataMap.get("OfficeCode").toString(),DataMap.get("LoanCode").toString(), BankInfo.get("BANK_ID"), "Token", TOKEN_REQ,TOK_RES);
							ADATA_REQ.clear();
							ADATA_REQ.putAll(TOK_RES);
							ADATA_REQ.put("accountNo", DataMap.get("LoanCode").toString());
							ADATA_REQ.put("branchCode", DataMap.get("OfficeCode").toString());
							ADATA_REQ.put("branchName", DataMap.get("branchName").toString());
							ADATA_REQ.put("accountName", DataMap.get("BorrowerName").toString());
							ADATA_REQ.put("mobileNo", DataMap.get("PhoneNumber").toString());
							DATA_RES = ProjectUtils.JasonStringToHashMap(new RestAPIClient(BankInfo.get("ACCOUNTSAVE_LINK")).APICalltoBank(ADATA_REQ));
							ApplicationLog.API_responseTracer(DataMap.get("OfficeCode").toString(),DataMap.get("LoanCode").toString(), BankInfo.get("BANK_ID"), "AccountAdd",ADATA_REQ, DATA_RES);
							
							if (DATA_RES.isEmpty() || !DATA_RES.get("StatusCode").equals("200")) {
								PostBankList(DataMap, "API-Add", BankInfo.get("BANK_ID"), "Fail");
								SentReference = SentReference + BankInfo.get("BANK_ID") + ":201||";
							} else {
								PostBankList(DataMap, "API-Add", BankInfo.get("BANK_ID"), "Sucess");
								SentReference = SentReference + BankInfo.get("BANK_ID") + ":200||";
							}
						} catch (Exception e) {
							PostBankList(DataMap, "API-Add", BankInfo.get("BANK_ID"), "Fail");
							SentReference = SentReference + BankInfo.get("BANK_ID") + ":201||";
						}
					} else {

						try {
							TOKEN_REQ.put("Username", BankInfo.get("USER_NAME"));
							TOKEN_REQ.put("password", BankInfo.get("USER_PASSWORD"));
							TOK_RES = ProjectUtils.JasonStringToHashMap(new RestAPIClient(BankInfo.get("TOKEN_LINK")).APICalltoBank(TOKEN_REQ));
							ApplicationLog.API_responseTracer(DataMap.get("OfficeCode").toString(),DataMap.get("LoanCode").toString(), BankInfo.get("BANK_ID"), "Token", TOKEN_REQ,TOK_RES);
							ADATA_REQ.clear();
							ADATA_REQ.putAll(TOK_RES);
							ADATA_REQ.put("accountNo", DataMap.get("LoanCode").toString());
							ADATA_REQ.put("branchCode", DataMap.get("OfficeCode").toString());
							ADATA_REQ.put("accountName", DataMap.get("BorrowerName").toString());
							ADATA_REQ.put("accountStatus", DataMap.get("lnstatus").toString());
							ADATA_REQ.put("mobileNo", DataMap.get("PhoneNumber").toString());
							DATA_RES = ProjectUtils.JasonStringToHashMap(new RestAPIClient(BankInfo.get("ACCOUNTMODIFY_LINK")).APICalltoBank(ADATA_REQ));
							ApplicationLog.API_responseTracer(DataMap.get("OfficeCode").toString(),DataMap.get("LoanCode").toString(), BankInfo.get("BANK_ID"), "AccountModify",ADATA_REQ, DATA_RES);
							
							if (DATA_RES.isEmpty() || !DATA_RES.get("StatusCode").equals("200")) {
								PostBankList(DataMap, "API-Mod", BankInfo.get("BANK_ID"), "Fail");
								SentReference = SentReference + BankInfo.get("BANK_ID") + ":201||";
							} else {
								PostBankList(DataMap, "API-Mod", BankInfo.get("BANK_ID"), "Sucess");
								SentReference = SentReference + BankInfo.get("BANK_ID") + ":200||";
							}
						} catch (Exception e) {
							PostBankList(DataMap, "API-Mod", BankInfo.get("BANK_ID"), "Fail");
							SentReference = SentReference + BankInfo.get("BANK_ID") + ":201||";
						}
					}
				} else if (BankInfo.get("BANK_ID").equals("SONALI")) {
					isPosting = PostingCheck(DataMap, BankInfo.get("BANK_ID"));
					if (isPosting == 0) {
						try {
							TOKEN_REQ.put("Username", BankInfo.get("USER_NAME"));
							TOKEN_REQ.put("password", BankInfo.get("USER_PASSWORD"));
							TOK_RES = ProjectUtils.JasonStringToHashMap(new RestAPIClient(BankInfo.get("TOKEN_LINK")).APICalltoBank(TOKEN_REQ));
							ApplicationLog.API_responseTracer(DataMap.get("OfficeCode").toString(),DataMap.get("LoanCode").toString(), BankInfo.get("BANK_ID"), "Token", TOKEN_REQ,TOK_RES);
							ADATA_REQ.clear();
							ADATA_REQ.putAll(TOK_RES);
							ADATA_REQ.put("accountNo", DataMap.get("LoanCode").toString());
							ADATA_REQ.put("branchCode", DataMap.get("OfficeCode").toString());
							ADATA_REQ.put("branchName", DataMap.get("branchName").toString());
							ADATA_REQ.put("accountName", DataMap.get("BorrowerName").toString());
							ADATA_REQ.put("mobileNo", DataMap.get("PhoneNumber").toString());
							DATA_RES = ProjectUtils.JasonStringToHashMap(new RestAPIClient(BankInfo.get("ACCOUNTSAVE_LINK")).APICalltoBank(ADATA_REQ));
							ApplicationLog.API_responseTracer(DataMap.get("OfficeCode").toString(),DataMap.get("LoanCode").toString(), BankInfo.get("BANK_ID"), "AccountAdd",ADATA_REQ, DATA_RES);
							
							if (DATA_RES.isEmpty() || !DATA_RES.get("StatusCode").equals("200")) {
								PostBankList(DataMap, "API-Add", BankInfo.get("BANK_ID"), "Fail");
								SentReference = SentReference + BankInfo.get("BANK_ID") + ":201||";
							} else {
								PostBankList(DataMap, "API-Mod", BankInfo.get("BANK_ID"), "Sucess");
								SentReference = SentReference + BankInfo.get("BANK_ID") + ":200||";
							}
						} catch (Exception e) {
							PostBankList(DataMap, "API-Add", BankInfo.get("BANK_ID"), "Fail");
							SentReference = SentReference + BankInfo.get("BANK_ID") + ":201||";
						}
					} else {

						try {
							TOKEN_REQ.put("Username", BankInfo.get("USER_NAME"));
							TOKEN_REQ.put("password", BankInfo.get("USER_PASSWORD"));
							TOK_RES = ProjectUtils.JasonStringToHashMap(new RestAPIClient(BankInfo.get("TOKEN_LINK")).APICalltoBank(TOKEN_REQ));
							ApplicationLog.API_responseTracer(DataMap.get("OfficeCode").toString(),DataMap.get("LoanCode").toString(), BankInfo.get("BANK_ID"), "Token", TOKEN_REQ,TOK_RES);
							
							ADATA_REQ.clear();
							ADATA_REQ.putAll(TOK_RES);
							ADATA_REQ.put("accountNo", DataMap.get("LoanCode").toString());
							ADATA_REQ.put("branchCode", DataMap.get("OfficeCode").toString());
							ADATA_REQ.put("accountName", DataMap.get("BorrowerName").toString());
							ADATA_REQ.put("accountStatus", DataMap.get("lnstatus").toString());
							ADATA_REQ.put("mobileNo", DataMap.get("PhoneNumber").toString());
							DATA_RES = ProjectUtils.JasonStringToHashMap(new RestAPIClient(BankInfo.get("ACCOUNTMODIFY_LINK")).APICalltoBank(ADATA_REQ));
							ApplicationLog.API_responseTracer(DataMap.get("OfficeCode").toString(),DataMap.get("LoanCode").toString(), BankInfo.get("BANK_ID"), "AccountModify",ADATA_REQ, DATA_RES);
							
							if (DATA_RES.isEmpty() || !DATA_RES.get("StatusCode").equals("200")) {
								PostBankList(DataMap, "API-Mod", BankInfo.get("BANK_ID"), "Fail");
								SentReference = SentReference + BankInfo.get("BANK_ID") + ":201||";
							} else {
								PostBankList(DataMap, "API-Mod", BankInfo.get("BANK_ID"), "Sucess");
								SentReference = SentReference + BankInfo.get("BANK_ID") + ":200||";
							}
						} catch (Exception e) {
							PostBankList(DataMap, "API-Mod", BankInfo.get("BANK_ID"), "Fail");
							SentReference = SentReference + BankInfo.get("BANK_ID") + ":201||";
						}
					}
				} else if (BankInfo.get("BANK_ID").equals("JBL")) {
					isPosting = PostingCheck(DataMap, BankInfo.get("BANK_ID"));
					if (isPosting == 0) {

						try {
							TOK_RES = ProjectUtils.JasonStringToHashMap(new RestAPIClient(BankInfo.get("TOKEN_LINK")).APICalltoJanata(BankInfo.get("USER_PASSWORD"), BankInfo.get("USER_NAME"), "","TOKEN", TOKEN_REQ));
							ApplicationLog.API_responseTracer(DataMap.get("OfficeCode").toString(),DataMap.get("LoanCode").toString(), BankInfo.get("BANK_ID"), "Token", TOKEN_REQ,TOK_RES);
							TOK_RES = (Map) ((Object) TOK_RES.get("data"));
							String JBLToken = TOK_RES.get("JBLToken").toString();
							ADATA_REQ.put("accountNo", DataMap.get("LoanCode").toString());
							ADATA_REQ.put("branchCode", DataMap.get("OfficeCode").toString());
							ADATA_REQ.put("borrowerName", DataMap.get("BorrowerName").toString());
							ADATA_REQ.put("mobileNo", DataMap.get("PhoneNumber").toString());
							DATA_RES = ProjectUtils.JasonStringToHashMap(new RestAPIClient(BankInfo.get("ACCOUNTSAVE_LINK")).APICalltoJanata(BankInfo.get("USER_PASSWORD"), BankInfo.get("USER_NAME"),JBLToken, "ADD", ADATA_REQ));
							ApplicationLog.API_responseTracer(DataMap.get("OfficeCode").toString(),
									DataMap.get("LoanCode").toString(), BankInfo.get("BANK_ID"), "AccountAdd",
									ADATA_REQ, DATA_RES);
							if (DATA_RES.isEmpty() || !DATA_RES.get("StatusCode").equals("200")) {
								PostBankList(DataMap, "API-Add", BankInfo.get("BANK_ID"), "Fail");
								SentReference = SentReference + BankInfo.get("BANK_ID") + ":201||";
							} else {
								PostBankList(DataMap, "API-Add", BankInfo.get("BANK_ID"), "Sucess");
								SentReference = SentReference + BankInfo.get("BANK_ID") + ":200||";
							}
						} catch (Exception e) {
							PostBankList(DataMap, "API-Add", BankInfo.get("BANK_ID"), "Fail");
							SentReference = SentReference + BankInfo.get("BANK_ID") + ":201||";
						}

					} else {

						try {
							TOK_RES = ProjectUtils.JasonStringToHashMap(new RestAPIClient(BankInfo.get("TOKEN_LINK")).APICalltoJanata(BankInfo.get("USER_PASSWORD"), BankInfo.get("USER_NAME"), "","TOKEN", TOKEN_REQ));
							ApplicationLog.API_responseTracer(DataMap.get("OfficeCode").toString(),DataMap.get("LoanCode").toString(), BankInfo.get("BANK_ID"), "Token", TOKEN_REQ,TOK_RES);
							TOK_RES = (Map) ((Object) TOK_RES.get("data"));
							String JBLToken = TOK_RES.get("JBLToken").toString();
							ADATA_REQ.put("accountNo", DataMap.get("LoanCode").toString());
							ADATA_REQ.put("branchCode", DataMap.get("OfficeCode").toString());
							ADATA_REQ.put("borrowerName", DataMap.get("BorrowerName").toString());
							ADATA_REQ.put("loanStatus", DataMap.get("lnstatus").toString());
							ADATA_REQ.put("mobileNo", DataMap.get("PhoneNumber").toString());
							DATA_RES = ProjectUtils.JasonStringToHashMap(new RestAPIClient(BankInfo.get("ACCOUNTMODIFY_LINK")).APICalltoJanata(BankInfo.get("USER_PASSWORD"), BankInfo.get("USER_NAME"),JBLToken, "ADD", ADATA_REQ));
							ApplicationLog.API_responseTracer(DataMap.get("OfficeCode").toString(),DataMap.get("LoanCode").toString(), BankInfo.get("BANK_ID"), "AccountModify",ADATA_REQ, DATA_RES);
							
							if (DATA_RES.isEmpty() || !DATA_RES.get("StatusCode").equals("200")) {
								PostBankList(DataMap, "API-Mod", BankInfo.get("BANK_ID"), "Fail");
								SentReference = SentReference + BankInfo.get("BANK_ID") + ":201||";
							} else {
								PostBankList(DataMap, "API-Mod", BankInfo.get("BANK_ID"), "Sucess");
								SentReference = SentReference + BankInfo.get("BANK_ID") + ":200||";
							}
						} catch (Exception e) {
							PostBankList(DataMap, "API-Mod", BankInfo.get("BANK_ID"), "Fail");
							SentReference = SentReference + BankInfo.get("BANK_ID") + ":201||";
						}
					}
				}

			} catch (Exception e) {
				System.out.println(e.getMessage());
			}
		}
		if (SentReference.contains("200")) {
			ResultMap.put("SUCCESS", "Record Successfully Updated and Posted this accounts to Bank");
			PostToAPIList(DataMap, SentReference);
		} else {
			ResultMap.put("ERROR_MSG", "Record not Successfully Updated");
		}

		return ResultMap;
	} 
}
