package project.Common.Service;

import java.io.Reader;
import java.sql.Clob;
import java.sql.ResultSet;
import java.sql.ResultSetMetaData;
import java.sql.SQLException;
import java.util.HashMap;
import java.util.LinkedList;
import java.util.Map;

import org.apache.commons.lang.StringUtils;

import project.Common.Interface.ConvertMetaData;

public class ConvertMetaDataImp implements ConvertMetaData {
	Map<String, String> ResultMap = new HashMap<String, String>();
	@SuppressWarnings("rawtypes")
	LinkedList<Map> BulkMetaData = new LinkedList<Map>();

	@Override
	public Map<String, String> ParseMetaData(ResultSet resultSet) {
		try {

			if (resultSet.next()) {
				ResultSetMetaData resultSetmeta = resultSet.getMetaData();
				for (int i = 1; i <= resultSetmeta.getColumnCount(); i++) {
					try {
						ResultMap.put(resultSetmeta.getColumnName(i),
								StringUtils.isBlank(resultSet.getObject(i).toString()) ? ""
										: resultSet.getObject(i).toString());
					} catch (Exception e) {
						ResultMap.put(resultSetmeta.getColumnName(i), "");
					}
				}
				ResultMap.put("ERROR_MSG", "");
			} else {
				ResultMap.put("ERROR_MSG", "NDF");
			}
		} catch (SQLException e) {
			e.printStackTrace();
		} finally {
			try {
				resultSet.close();
			} catch (SQLException e) {
				e.printStackTrace();
			}
		}
		return ResultMap;
	}

	public Map<String, String> ParseMetaClobData(Clob clob) {
		try {
			Reader r = clob.getCharacterStream();
			StringBuffer buffer = new StringBuffer();
			int ch;
			while ((ch = r.read()) != -1) {
				buffer.append("" + (char) ch);
			}
			ResultMap.put("LIST", buffer.toString());
		} catch (Exception e) {
			e.printStackTrace();
			ResultMap.put("ERROR_MSG", "NDF");
		}
		return ResultMap;
	}
	
	public Map<String, String> ParseMetaClobData(ResultSet resultSet) {
		try {
			if (resultSet.next()) {
				Clob clob = resultSet.getClob("LIST");
				Reader r = clob.getCharacterStream();
				StringBuffer buffer = new StringBuffer();
				int ch;
				while ((ch = r.read()) != -1) {
					buffer.append("" + (char) ch);
				}
				ResultMap.put("LIST", buffer.toString());
			}			
		} catch (Exception e) {
			e.printStackTrace();
			ResultMap.put("ERROR_MSG", "NDF");
		}
		return ResultMap;
	}
	
	

	@Override
	public LinkedList<Map> ParseBulkMetaData(ResultSet resultSet) {
		
		try {
			while (resultSet.next()) {
				Map<String, String> ResultMap = new HashMap<String, String>();
				ResultSetMetaData resultSetmeta = resultSet.getMetaData();
				for (int i = 1; i <= resultSetmeta.getColumnCount(); i++) {
					try {
						ResultMap.put(resultSetmeta.getColumnName(i),
								StringUtils.isBlank(resultSet.getObject(i).toString()) ? ""
										: resultSet.getObject(i).toString());
					} catch (Exception e) {
						ResultMap.put(resultSetmeta.getColumnName(i), "");
					}
				}
				BulkMetaData.add(ResultMap);
			}

		} catch (SQLException e) {
			e.printStackTrace();
		} finally {
			try {
				resultSet.close();
			} catch (SQLException e) {
				e.printStackTrace();
			}
		}
		return BulkMetaData;
	}
}
