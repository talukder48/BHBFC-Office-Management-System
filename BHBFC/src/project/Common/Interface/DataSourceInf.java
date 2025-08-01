package project.Common.Interface;

import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public interface DataSourceInf {
	
	Connection OpenConnection();
	void CloseConnection(Connection conn);
	void CloseConnection(PreparedStatement stmt);
	void CloseConnection(ResultSet rs);
	void CloseConnection(CallableStatement cstmt);
}
