package project.validators;
/*Optimization Done*/
import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.HashMap;
import java.util.Map;
import project.Common.Interface.ConvertMetaData;
import project.Common.Interface.DataSourceInf;
import project.Common.Interface.FetchData;
import project.Common.Service.ConvertMetaDataImp;
import project.Common.Service.DataSourceInfImp;
import project.Common.Service.FetchDataImp;

public class MISDataValidation {
	Map<String, String> ResultMap = new HashMap<String, String>();
	ConvertMetaData ConvertMetaData=new ConvertMetaDataImp();
	FetchData  FetchDataImp=new FetchDataImp();
	DataSourceInf dataSourceInf=new DataSourceInfImp();
	public MISDataValidation() {
		ResultMap.clear();
	}
	
	
	public Map<String, String> FetchBranchData(Map DataMap) throws Exception {

		ResultMap.put("ERROR_MSG", "");
		String sql = "SELECT listagg(BRANCH_OFFICE, ',') WITHIN GROUP(ORDER BY BRANCH_OFFICE) BRANCH_OFFICE\r\n" + 
				"  from (SELECT BRANCH_OFFICE\r\n" + 
				"          FROM (SELECT g.branch_off_code || ':' || (SELECT b.brn_name FROM prms_mbranch b where b.brn_code=G.branch_off_code) BRANCH_OFFICE\r\n" + 
				"                  FROM zonal_branch_mapping g\r\n" + 
				"                 where G.ZONAL_OFF_CODE = ?))";			
		Connection con = dataSourceInf.OpenConnection();
		ResultSet rs = null;
		PreparedStatement stmt = null;
		try {
			stmt = con.prepareStatement(sql);
			stmt.setString(1, DataMap.get("BranchCode").toString());
			rs = stmt.executeQuery();
			ResultMap.putAll(ConvertMetaData.ParseMetaData(rs));
			

		} catch (Exception e) {
			ResultMap.put("ERROR_MSG", e.getMessage().toString());
			e.printStackTrace();
		} 
		dataSourceInf.CloseConnection(con);
		dataSourceInf.CloseConnection(stmt);
		return ResultMap;
	}
	
	public Map<String, String> FetchSenctionAndDisburseData(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
			String sql = "SELECT * FROM mis_loan_sanction_disburse m where m.branch_code=? and m.entry_date=?";
			Connection con = dataSourceInf.OpenConnection();
			PreparedStatement stmt = null;
			ResultSet rs = null;
			try {
				stmt = con.prepareStatement(sql);
				stmt.setString(1, DataMap.get("BranchCode").toString());
				stmt.setString(2, DataMap.get("EntyDate").toString());				
				rs = stmt.executeQuery();
				ResultMap.putAll(ConvertMetaData.ParseMetaData(rs));
			} catch (Exception e) {
				e.printStackTrace();
			} 
			dataSourceInf.CloseConnection(con);
			dataSourceInf.CloseConnection(stmt);
		
		return ResultMap;
	}
	
	
	public Map<String, String> FetchTargetData(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
			
			String sql = "SELECT * FROM mis_goal_setup s where s.target_code=?\r\n" + 
					"and s.branch_code=?";
			Connection con = dataSourceInf.OpenConnection();
			PreparedStatement stmt = null;
			ResultSet rs = null;
			try {
				stmt = con.prepareStatement(sql);
				stmt.setString(1, DataMap.get("TargetCode").toString());	
				stmt.setString(2, DataMap.get("BranchCode").toString());
				
				rs = stmt.executeQuery();
				ResultMap.putAll(ConvertMetaData.ParseMetaData(rs));
			} catch (Exception e) {
				e.printStackTrace();
			} 
			dataSourceInf.CloseConnection(con);
			dataSourceInf.CloseConnection(stmt);
		
		return ResultMap;
	}
	
	
	public Map<String, String> FetchLoanRecoveryData(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
			
			String sql = "SELECT * FROM mis_loan_recovery  m where m.branch_code=? and m.entry_date=?";
			Connection con = dataSourceInf.OpenConnection();
			PreparedStatement stmt = null;
			ResultSet rs = null;
			try {
				stmt = con.prepareStatement(sql);
				stmt.setString(1, DataMap.get("BranchCode").toString());
				stmt.setString(2, DataMap.get("EntyDate").toString());				
				rs = stmt.executeQuery();
				ResultMap.putAll(ConvertMetaData.ParseMetaData(rs));
			} catch (Exception e) {
				e.printStackTrace();
			} 
			dataSourceInf.CloseConnection(con);
			dataSourceInf.CloseConnection(stmt);
		
		return ResultMap;
	}
	
	public Map<String, String> FetchAuditDisposalData(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
			
			String sql = "SELECT * FROM mis_audit_ob_disposal  m where m.branch_code=? and m.entry_date=?";
			Connection con = dataSourceInf.OpenConnection();
			PreparedStatement stmt = null;
			ResultSet rs = null;
			try {
				stmt = con.prepareStatement(sql);
				stmt.setString(1, DataMap.get("BranchCode").toString());
				stmt.setString(2, DataMap.get("EntyDate").toString());				
				rs = stmt.executeQuery();
				ResultMap.putAll(ConvertMetaData.ParseMetaData(rs));
			} catch (Exception e) {
				e.printStackTrace();
			} 
			dataSourceInf.CloseConnection(con);
			dataSourceInf.CloseConnection(stmt);
		
		return ResultMap;
	}
	
	public Map<String, String> FetchKharidaBariData(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
			
			String sql = "SELECT * FROM mis_kharidabari  m where m.branch_code=? and m.entry_date=?";
			Connection con = dataSourceInf.OpenConnection();
			PreparedStatement stmt = null;
			ResultSet rs = null;
			try {
				stmt = con.prepareStatement(sql);
				stmt.setString(1, DataMap.get("BranchCode").toString());
				stmt.setString(2, DataMap.get("EntyDate").toString());				
				rs = stmt.executeQuery();
				ResultMap.putAll(ConvertMetaData.ParseMetaData(rs));
			} catch (Exception e) {
				e.printStackTrace();
			} 
			dataSourceInf.CloseConnection(con);
			dataSourceInf.CloseConnection(stmt);
		
		return ResultMap;
	}
	
	public Map<String, String> FetchCourtCaseSettlementData(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
			
			String sql = "SELECT * FROM mis_court_case_settle  m where m.branch_code=? and m.entry_date=?";
			Connection con = dataSourceInf.OpenConnection();
			PreparedStatement stmt = null;
			ResultSet rs = null;
			try {
				stmt = con.prepareStatement(sql);
				stmt.setString(1, DataMap.get("BranchCode").toString());
				stmt.setString(2, DataMap.get("EntyDate").toString());				
				rs = stmt.executeQuery();
				ResultMap.putAll(ConvertMetaData.ParseMetaData(rs));
			} catch (Exception e) {
				e.printStackTrace();
			} 
			dataSourceInf.CloseConnection(con);
			dataSourceInf.CloseConnection(stmt);
		
		return ResultMap;
	}
	
	public Map<String, String> FetchFaultyLoanData(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
			
			String sql = "SELECT * FROM mis_faulty_ln_case  m where m.branch_code=? and m.entry_date=?";
			Connection con = dataSourceInf.OpenConnection();
			PreparedStatement stmt = null;
			ResultSet rs = null;
			try {
				stmt = con.prepareStatement(sql);
				stmt.setString(1, DataMap.get("BranchCode").toString());
				stmt.setString(2, DataMap.get("EntyDate").toString());				
				rs = stmt.executeQuery();
				ResultMap.putAll(ConvertMetaData.ParseMetaData(rs));
			} catch (Exception e) {
				e.printStackTrace();
			} 
			dataSourceInf.CloseConnection(con);
			dataSourceInf.CloseConnection(stmt);
		
		return ResultMap;
	}
	
	
	public Map<String, String> AddDisburseData(Map DataMap) {
		
		Connection con = null;
		CallableStatement cstmt = null;
		ResultMap.put("ERROR_MSG", "");
		try {
			con = dataSourceInf.OpenConnection();
			cstmt = con.prepareCall("CALL PKG_MIS_ENTRY.sp_loan_disburse(?,?,?,?,?,?)");
			cstmt.setString(1, DataMap.get("BranchCode").toString());
			cstmt.setString(2, DataMap.get("EntyDate").toString());
			cstmt.setString(3, DataMap.get("govtDisburse").toString());
			cstmt.setString(4, DataMap.get("ZeroEquityDisburse").toString());
			cstmt.setString(5, DataMap.get("OthersDisburse").toString());
			cstmt.registerOutParameter(6, java.sql.Types.VARCHAR);
			cstmt.execute();
			String error = cstmt.getString(6);
			if (error != null) {
				ResultMap.put("ERROR_MSG", error);
			} else
				ResultMap.put("SUCCESS", "Record Successfully Completed!");
		} catch (SQLException e) {
			 ResultMap.put("ERROR_MSG", " Error in AddDisburseData");
			e.printStackTrace();
		} 
		dataSourceInf.CloseConnection(con);
		dataSourceInf.CloseConnection(cstmt);
		return ResultMap;
	}
	
	
	public Map<String, String> AddLoanRecoveryData(Map DataMap) {
		
		Connection con = null;
		CallableStatement cstmt = null;
		ResultMap.put("ERROR_MSG", "");
		try {
			con = dataSourceInf.OpenConnection();
			cstmt = con.prepareCall("CALL PKG_MIS_ENTRY.SP_LOAN_RECOVERY(?,?,?,?,?)");
			cstmt.setString(1, DataMap.get("BranchCode").toString());
			cstmt.setString(2, DataMap.get("EntyDate").toString());
			cstmt.setString(3, DataMap.get("CLAmount").toString());
			cstmt.setString(4, DataMap.get("UCAmount").toString());
			cstmt.registerOutParameter(5, java.sql.Types.VARCHAR);
			cstmt.execute();
			String error = cstmt.getString(5);
			if (error != null) {
				ResultMap.put("ERROR_MSG", error);
			} else
				ResultMap.put("SUCCESS", "Record Successfully Completed!");
		} catch (SQLException e) {
			ResultMap.put("ERROR_MSG", " Error in AddLoanRecoveryData: ");
			e.printStackTrace();
		} 
		dataSourceInf.CloseConnection(con);
		dataSourceInf.CloseConnection(cstmt);
		return ResultMap;
	}
	
	
	public Map<String, String> AddCourtCaseSettlementData(Map DataMap) {
		
		Connection con = null;
		CallableStatement cstmt = null;
		ResultMap.put("ERROR_MSG", "");
		try {
			con = dataSourceInf.OpenConnection();
			cstmt = con.prepareCall("CALL PKG_MIS_ENTRY.SP_CC_SETTLEMENT(?,?,?,?,?)");
			cstmt.setString(1, DataMap.get("BranchCode").toString());
			cstmt.setString(2, DataMap.get("EntyDate").toString());
			cstmt.setString(3, DataMap.get("ExecutiveCase").toString());
			cstmt.setString(4, DataMap.get("MiscCase").toString());
			cstmt.registerOutParameter(5, java.sql.Types.VARCHAR);
			cstmt.execute();
			String error = cstmt.getString(5);
			if (error != null) {
				ResultMap.put("ERROR_MSG",error);
			} else
				
				ResultMap.put("SUCCESS", "Record Successfully Completed!");
		} catch (SQLException e) {
			ResultMap.put("ERROR_MSG", " Error in AddCourtCaseSettlementData ");
			e.printStackTrace();
		} 
		dataSourceInf.CloseConnection(con);
		dataSourceInf.CloseConnection(cstmt);
		return ResultMap;
	}
	
	public Map<String, String> AddKharidabariData(Map DataMap) {
		
		Connection con = null;
		CallableStatement cstmt = null;
		ResultMap.put("ERROR_MSG", "");
		try {
			con = dataSourceInf.OpenConnection();
			cstmt = con.prepareCall("CALL PKG_MIS_ENTRY.SP_LOAN_KHARIDABARI(?,?,?,?,?)");
			cstmt.setString(1, DataMap.get("BranchCode").toString());
			cstmt.setString(2, DataMap.get("EntyDate").toString());
			cstmt.setString(3, DataMap.get("Possession").toString());
			cstmt.setString(4, DataMap.get("SaleCase").toString());
			cstmt.registerOutParameter(5, java.sql.Types.VARCHAR);
			cstmt.execute();
			String error = cstmt.getString(5);
			if (error != null) {
				ResultMap.put("ERROR_MSG",  error);
			} else
				ResultMap.put("SUCCESS", "Record Successfully Completed!");
		} catch (SQLException e) {
			  ResultMap.put("ERROR_MSG", " Error in AddKharidabariData" );
			e.printStackTrace();
		} 
		dataSourceInf.CloseConnection(con);
		dataSourceInf.CloseConnection(cstmt);
		return ResultMap;
	}
	
	public Map<String, String>  AddDisposalAuditObjection(Map DataMap) {
		
		Connection con = null;
		CallableStatement cstmt = null;
		ResultMap.put("ERROR_MSG", "");
		try {
			con = dataSourceInf.OpenConnection();
			cstmt = con.prepareCall("CALL PKG_MIS_ENTRY.SP_LOAN_AUDIT_OBJECTION(?,?,?,?,?)");
			cstmt.setString(1, DataMap.get("BranchCode").toString());
			cstmt.setString(2, DataMap.get("EntyDate").toString());
			cstmt.setString(3, DataMap.get("CommercialAudit").toString());
			cstmt.setString(4, DataMap.get("PostAudit").toString());
			cstmt.registerOutParameter(5, java.sql.Types.VARCHAR);
			cstmt.execute();
			String error = cstmt.getString(5);
			if (error != null) {
				ResultMap.put("ERROR_MSG",  error);
			} else
				ResultMap.put("SUCCESS", "Record Successfully Completed!");
		} catch (SQLException e) {
			ResultMap.put("ERROR_MSG", " Error in AddCourtCaseSettlementData");
			e.printStackTrace();
		} 
		dataSourceInf.CloseConnection(con);
		dataSourceInf.CloseConnection(cstmt);
		return ResultMap;
	}
	
	public Map<String, String> AddFaultyLoanCaseData(Map DataMap) {
		
		Connection con = null;
		CallableStatement cstmt = null;
		ResultMap.put("ERROR_MSG", "");
		try {
			con = dataSourceInf.OpenConnection();
			cstmt = con.prepareCall("CALL PKG_MIS_ENTRY.SP_DEED_RETURN_FL(?,?,?,?)");
			cstmt.setString(1, DataMap.get("BranchCode").toString());
			cstmt.setString(2, DataMap.get("EntyDate").toString());
			cstmt.setString(3, DataMap.get("LoanCaseNumber").toString());
			cstmt.registerOutParameter(4, java.sql.Types.VARCHAR);
			cstmt.execute();
			String error = cstmt.getString(4);
			if (error != null) {
				ResultMap.put("ERROR_MSG", error);
			} else
				ResultMap.put("SUCCESS", "Record Successfully Completed!");
		} catch (SQLException e) {
			ResultMap.put("ERROR_MSG", " Error in AddFaultyLoanCaseData");
			e.printStackTrace();
		} 
		dataSourceInf.CloseConnection(con);
		dataSourceInf.CloseConnection(cstmt);
		return ResultMap;
	}
	
	public Map<String, String> TargetValueSetup(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
		
		Connection con = dataSourceInf.OpenConnection();
		PreparedStatement stmt = null;		
		try {
			String query = " update mis_goal_setup \r\n" + 
					"   set ZERO_EQ_SANCTION       = ?,\r\n" + 
					"       OTHS_PD_SANCTION       = ?,\r\n" + 
					"       ZERO_EQ_DISBURSE       = ?,\r\n" + 
					"       OTHS_PD_DISBURSE       = ?,\r\n" + 
					"       LOAN_UC_RECOVERY       = ?,\r\n" + 
					"       LOAN_CL_RECOVERY       = ?,\r\n" + 
					"       AUDIT_COMMERCIAL       = ?,\r\n" + 
					"       AUDIT_POST_AUDIT       = ?,\r\n" + 
					"       KHARIDABARI_PROCESSION = ?,\r\n" + 
					"       KHARIDABARI_SALE       = ?,\r\n" + 
					"       SETTLE_EXECUTIVE_CASE  = ?,\r\n" + 
					"       SETTLE_WRIT_CASE       = ?,\r\n" + 
					"       DEED_RETURN_FL         = ?, gov_loan=?\r\n" + 
					" where TARGET_CODE = ?\r\n" + 
					"   and BRANCH_CODE = ?";
			
			 stmt = con.prepareStatement(query);
			stmt.setString(1, DataMap.get("ZeroEquitySanction").toString());
			stmt.setString(2, DataMap.get("OthersSanction").toString());
			stmt.setString(3, DataMap.get("ZeroEquityDisburse").toString());
			stmt.setString(4, DataMap.get("OthersDisburse").toString());
			stmt.setString(5, DataMap.get("UCAmount").toString());
			stmt.setString(6, DataMap.get("CLAmount").toString());
			stmt.setString(7, DataMap.get("CommercialAudit").toString());
			stmt.setString(8, DataMap.get("PostAudit").toString());
			stmt.setString(9, DataMap.get("Possession").toString());
			stmt.setString(10, DataMap.get("SaleCase").toString());
			stmt.setString(11, DataMap.get("ExecutiveCase").toString());
			stmt.setString(12, DataMap.get("MiscCase").toString());
			stmt.setString(13, DataMap.get("LoanCaseNumber").toString());
			stmt.setString(14, DataMap.get("govtloan").toString());
			stmt.setString(15, DataMap.get("TargetCode").toString());
			stmt.setString(16, DataMap.get("BranchCode").toString());
			stmt.executeUpdate();
			ResultMap.put("SUCCESS", "Data Sucessfully Updated");
			stmt.close();
			
		} catch (SQLException e) {
			ResultMap.put("ERROR_MSG", "Error in Updating TargetValueSetup");
			e.printStackTrace();
		} 
		dataSourceInf.CloseConnection(con);
		dataSourceInf.CloseConnection(stmt);
		return ResultMap;
	}
	
	
}
