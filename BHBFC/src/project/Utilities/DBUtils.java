/***************************************************************
* Payroll Management System for BHBFC						   *
* @author   Md. Rubel Talukder & Mosharraf Hossain Talukder	   *
* @division ICT Operation									   *
* @version  1.0												   *
* @date     Feb 10, 2019 									   *
****************************************************************/

package project.Utilities;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import javax.naming.Context;
import javax.naming.InitialContext;
import javax.naming.NamingException;
import javax.sql.DataSource;

import oracle.ucp.admin.UniversalConnectionPoolManagerImpl;
import oracle.ucp.jdbc.PoolDataSource;
import oracle.ucp.jdbc.PoolDataSourceFactory;

public class DBUtils {
	public Connection GetConnection1() {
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

	private PoolDataSource getPoolInstance() throws NamingException {
		Context ctx;
		ctx = new InitialContext();
		Context envContext = (Context) ctx.lookup("java:/comp/env");

		// Look up a data source
		javax.sql.DataSource ds = (javax.sql.DataSource) envContext.lookup("tomcat/UCP_atp");
		PoolDataSource pds = (PoolDataSource) ds;

		return pds;
	}

	public Connection GetConnection() {
		Connection con = null;
		try {
			con = getPoolInstance().getConnection();
		} catch (SQLException e) {
			e.printStackTrace();

		} catch (Exception e) {
			e.getLocalizedMessage();
		}
		return con;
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
