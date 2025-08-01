package project.Common.Interface;

import java.sql.Clob;
import java.sql.ResultSet;
import java.util.LinkedList;
import java.util.Map;

public interface ConvertMetaData {
	 Map<String, String>ParseMetaData(ResultSet resultSet);
	 LinkedList<Map> ParseBulkMetaData(ResultSet resultSet);
	 Map<String, String> ParseMetaClobData(Clob clob);
	 Map<String, String> ParseMetaClobData(ResultSet resultSet);
}
 