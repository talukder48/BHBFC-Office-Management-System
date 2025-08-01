package project.Common.Service;

import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import javax.naming.Context;
import javax.naming.InitialContext;
import javax.naming.NamingException;
import javax.sql.DataSource;

import oracle.ucp.admin.UniversalConnectionPoolManagerImpl;
import oracle.ucp.jdbc.PoolDataSource;
import project.Common.Interface.DataSourceInf;

public class DataSourceInfImp implements DataSourceInf {

	private PoolDataSource getPoolInstance() throws NamingException {
		Context ctx;
		ctx = new InitialContext();
		Context envContext = (Context) ctx.lookup("java:/comp/env");

		// Look up a data source
		javax.sql.DataSource ds = (javax.sql.DataSource) envContext.lookup("tomcat/UCP_atp");
		PoolDataSource pds = (PoolDataSource) ds;

		return pds;
	}
	
	@Override
	public Connection OpenConnection() {
		Connection con = null;
		try {
			
			con =getPoolInstance().getConnection();
		} catch (SQLException e) {
			e.printStackTrace();

		} catch (Exception e) {
			e.getLocalizedMessage();
		}
		return con;
	}
	
	
	public Connection OpenConnection1() {
		Connection con = null;
		try {
			Context initContext = new InitialContext();
			Context envContext = (Context) initContext.lookup("java:/comp/env");
			DataSource datasource = (DataSource) envContext.lookup("jdbc/bhbfc_office");
			con = datasource.getConnection();
		} catch (SQLException e) {
			e.printStackTrace();

		} catch (Exception e) {
			e.getLocalizedMessage();
		}
		return con;
	}

	@Override
	public void CloseConnection(Connection conn) {
		try {
			conn.close();
		} catch (SQLException e) {
			e.printStackTrace();
		}
	}

	@Override
	public void CloseConnection(PreparedStatement stmt) {
		try {
			stmt.close();
		} catch (SQLException e) {
			e.printStackTrace();
		}

	}

	@Override
	public void CloseConnection(ResultSet rs) {
		try {
			rs.close();
		} catch (SQLException e) {
			e.printStackTrace();
		}

	}

	@Override
	public void CloseConnection(CallableStatement cstmt) {
		try {
			cstmt.close();
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
	}
	
	public void destroy() {
		try {

			UniversalConnectionPoolManagerImpl.getUniversalConnectionPoolManager()
					.destroyConnectionPool(getPoolInstance().getConnectionPoolName());
			System.out.println("Pool Destroyed");
		} catch (Exception e) {
			System.out.println("destroy pool got Exception:");
			e.printStackTrace();
		}

	}
}
