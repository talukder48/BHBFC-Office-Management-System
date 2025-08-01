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
import project.Utilities.AESEncrypt;

public class LoginValidation {
	Map<String, String> ResultMap = new HashMap<String, String>();
	ConvertMetaData ConvertMetaData=new ConvertMetaDataImp();
	FetchData  FetchDataImp=new FetchDataImp();
	DataSourceInf dataSourceInf=new DataSourceInfImp();
	private static String secretKey = "DarkHorse";

	public LoginValidation() {
		ResultMap.clear();
	}
	
	public Map<String, String> FetchUserData(Map DataMap) throws Exception {
		ResultMap.put("ERROR_MSG", "");
		String sql = "select * from erp_user t where t.user_id=?";
		Connection con = dataSourceInf.OpenConnection();
		ResultSet rs = null;
		PreparedStatement stmt = null;
		try {
			stmt = con.prepareStatement(sql);
			stmt.setString(1, DataMap.get("UserId").toString());
			rs = stmt.executeQuery();
			ResultMap.putAll(ConvertMetaData.ParseMetaData(rs));			

		} catch (SQLException e) {
			ResultMap.put("ERROR_MSG", e.getMessage().toString());
			e.printStackTrace();
		}
		dataSourceInf.CloseConnection(con);
		dataSourceInf.CloseConnection(stmt);
		
		return ResultMap;
	}
	public Map<String, String> UserCreationFunction(Map DataMap) throws Exception {
		Connection con = null;
		CallableStatement cstmt = null;
		ResultMap.put("ERROR_MSG", "");
		try {
			con = dataSourceInf.OpenConnection();
			cstmt = con.prepareCall("CALL pkg_user.sp_user_creation(?,?,?,?,?,?,?,?,?,?,?)");
			cstmt.setString(1, DataMap.get("UserId").toString());
			cstmt.setString(2, DataMap.get("userName").toString());
			cstmt.setString(3, DataMap.get("UserRole").toString());
			cstmt.setString(4, DataMap.get("branch_code").toString());
			cstmt.setString(5, AESEncrypt.encrypt(DataMap.get("UserPass").toString(), secretKey));
			cstmt.setString(6, DataMap.get("checkRole").toString());
			cstmt.setString(7, DataMap.get("AuthRole").toString());
			cstmt.setString(8, DataMap.get("DeptName").toString());
			cstmt.setString(9, DataMap.get("UserStatus").toString());
			cstmt.setString(10, DataMap.get("loggeduser").toString());
			cstmt.registerOutParameter(11, java.sql.Types.VARCHAR);
			cstmt.execute();
			String error = cstmt.getString(11);

			if (error != null) {
				ResultMap.put("ERROR_MSG", error);
			} else
				ResultMap.put("SUCCESS", "User Sucessfully Created/update for this " + DataMap.get("UserId").toString());
		} catch (SQLException e) {
			ResultMap.put("ERROR_MSG", e.getMessage().toString());
			e.printStackTrace();
		}
		dataSourceInf.CloseConnection(cstmt);
		dataSourceInf.CloseConnection(con);
		
		return ResultMap;
	}

	public Map<String, String> UserIdValidation(Map DataMap) throws Exception {

		ResultMap.put("ERROR_MSG", "");
		String sql = "select * from erp_user t where t.user_id=?";
		Connection con = dataSourceInf.OpenConnection();
		ResultSet rs = null;
		PreparedStatement stmt = null;
		try {
			stmt = con.prepareStatement(sql);
			stmt.setString(1, DataMap.get("user").toString());
			rs = stmt.executeQuery();
			if (!rs.next()) {
				ResultMap.put("ERROR_MSG", "User not Found!");
			} else {
				ResultMap.put("USER_ROLE", rs.getString("USER_ROLE").trim());
				ResultMap.put("USER_NAME", rs.getString("USER_NAME"));
			}

		} catch (SQLException e) {
			ResultMap.put("ERROR_MSG", e.getMessage().toString());
			e.printStackTrace();
		} 
		dataSourceInf.CloseConnection(con);
		dataSourceInf.CloseConnection(stmt);
		dataSourceInf.CloseConnection(rs);
		
		return ResultMap;
	}

	public Map<String, String> ValidateOldPassword(Map DataMap) throws Exception {
		ResultMap.put("ERROR_MSG", "");
		String sql = "select * from erp_user t where t.user_id=?";
		Connection con = dataSourceInf.OpenConnection();
		ResultSet rs = null;
		PreparedStatement stmt = null;
		try {
			stmt = con.prepareStatement(sql);
			stmt.setString(1, DataMap.get("UserId").toString());
			rs = stmt.executeQuery();
			if (rs.next()) {
				String password = rs.getString("USER_PASSWORD");
				if (!password.equals(AESEncrypt.encrypt(DataMap.get("currPassword").toString(), secretKey))) {
					ResultMap.put("ERROR_MSG", "Wrong Password");
				}
			}
		} catch (SQLException e) {
			ResultMap.put("ERROR_MSG", e.getMessage().toString());
			e.printStackTrace();
		} 
		dataSourceInf.CloseConnection(con);
		dataSourceInf.CloseConnection(stmt);
		dataSourceInf.CloseConnection(rs);
		return ResultMap;
	}

	public Map<String, String> UserCreation(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
		Connection con = dataSourceInf.OpenConnection();
		PreparedStatement stmt = null;
		PreparedStatement stmt1 = null;
		String sql = "select USER_ID, USER_NAME, USER_PASSWORD  from prms_user m where m.user_id not in('S9999' ,'F9999') ";
		ResultSet rs = null;
		try {
			stmt = con.prepareStatement(sql);
			rs = stmt.executeQuery();
			while (rs.next()) {
				String SQL = "UPDATE erp_user U SET U.USER_PASSWORD = ? WHERE U.USER_ID= ?";
				stmt1 = con.prepareStatement(SQL);
				stmt1.setString(1, AESEncrypt.encrypt(rs.getString("USER_PASSWORD").toString(), secretKey));
				stmt1.setString(2, rs.getString("USER_ID").toString());
				stmt1.executeUpdate();
				System.out.println(rs.getString("USER_PASSWORD").toString() + "-"
						+ AESEncrypt.encrypt(rs.getString("USER_PASSWORD").toString(), secretKey));
			}
		} catch (Exception e) {
			ResultMap.put("ERROR_MSG", e.getMessage().toString());
			e.printStackTrace();
		} 
		dataSourceInf.CloseConnection(con);
		dataSourceInf.CloseConnection(stmt);
		dataSourceInf.CloseConnection(stmt1);
		dataSourceInf.CloseConnection(rs);
		return ResultMap;
	}

	public Map<String, String> ResetPassword(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
		Connection con = dataSourceInf.OpenConnection();
		PreparedStatement stmt = null;
		try {
			String SQL = "UPDATE erp_user U SET U.USER_PASSWORD = ? WHERE U.USER_ID= ?";
			stmt = con.prepareStatement(SQL);
			stmt.setString(1, AESEncrypt.encrypt(DataMap.get("newPassword").toString(), secretKey));
			stmt.setString(2, DataMap.get("UserId").toString());
			stmt.executeUpdate();
			ResultMap.put("SUCCESS", "Password Sucessfully Updated");
		} catch (SQLException e) {
			ResultMap.put("ERROR_MSG", e.getMessage().toString());
			e.printStackTrace();
		} 
		dataSourceInf.CloseConnection(con);
		dataSourceInf.CloseConnection(stmt);
		return ResultMap;
	}


	public Map<String, String> LoginMethod(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
		Connection con = dataSourceInf.OpenConnection();
		ResultSet rs = null;
		String sql = "SELECT T.USER_ID, T.USER_NAME,(SELECT BRAN_CAT_CODE  \n" + 
				" FROM prms_mbranch  b where b.brn_code=t.user_branch) br_type, T.USER_BRANCH,CHECK_ROLE, (select k.dept_name from prms_brn_department k where k.dept_code=T.DEPT_CODE)DEPT_NAME,  T.DEPT_CODE,USER_STATUS,AUTH_ROLE, T.USER_ROLE, (SELECT M.BRN_NAME FROM PRMS_MBRANCH M WHERE M.BRN_CODE = T.USER_BRANCH) BRN_NAME FROM erp_user T WHERE T.USER_ID=? AND T.USER_PASSWORD=?";
		PreparedStatement stmt = null;
		try {
			stmt = con.prepareStatement(sql);
			stmt.setString(1, DataMap.get("user").toString());			
			stmt.setString(2, AESEncrypt.encrypt(DataMap.get("password").toString(), secretKey));
			rs = stmt.executeQuery();
			
			ResultMap.putAll(ConvertMetaData.ParseMetaData(rs));			
			if (ResultMap.get("ERROR_MSG").equalsIgnoreCase("NDF")) {
				ResultMap.put("ERROR_MSG", "User Id Or Password not Valid!");
			} 
			else {				
				if(!ResultMap.get("USER_STATUS").equals("A")) {
					ResultMap.put("ERROR_MSG", "This User Id Locked or Inactive !!");
				}				
			}
		} catch (SQLException e) {
			ResultMap.put("ERROR_MSG", e.getMessage().toString());
			e.printStackTrace();
		} 
		dataSourceInf.CloseConnection(stmt);
		dataSourceInf.CloseConnection(con);				
		return ResultMap;
	}

	public Map<String, String> LogOut(Map DataMap) {
		return ResultMap;
	}
}
