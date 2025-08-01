package project.Common.Service;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.HashMap;
import java.util.LinkedList;
import java.util.Map;
import project.Common.Interface.ConvertMetaData;
import project.Common.Interface.DataSourceInf;
import project.Common.Interface.FetchData;

public class FetchDataImp implements FetchData {
	Map<String, String> ResultMap = new HashMap<String, String>();
	LinkedList<Map> DataList = new LinkedList<Map>();
	ConvertMetaData ConvertMetaData=new ConvertMetaDataImp();
	DataSourceInf dataSourceInf=new DataSourceInfImp();
	@Override
	
	public Map<String, String> FetchQueryData(String Query) {
		Connection con = dataSourceInf.OpenConnection();
		ResultSet rs = null;
		PreparedStatement stmt = null;
		try {
			stmt = con.prepareStatement(Query);
			rs = stmt.executeQuery();
			ResultMap.putAll(ConvertMetaData.ParseMetaData(rs));			
		} catch (SQLException e) {
			e.printStackTrace();
		} 
		dataSourceInf.CloseConnection(con);
		dataSourceInf.CloseConnection(stmt);
		return ResultMap;
	}
	@Override
	public LinkedList<Map> FetchQueryDataBulk(String Query) {
		Connection con = dataSourceInf.OpenConnection();
		ResultSet rs = null;
		PreparedStatement stmt = null;
		try {
			stmt = con.prepareStatement(Query);
			rs = stmt.executeQuery();
			DataList=(ConvertMetaData.ParseBulkMetaData(rs));			
		} catch (SQLException e) {
			e.printStackTrace();
		} 
		dataSourceInf.CloseConnection(con);
		dataSourceInf.CloseConnection(stmt);
		return DataList;
	
	}

}
