package project.validators;
/*Optimization Done*/
import java.io.IOException;
import java.io.Reader;
import java.sql.Clob;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.HashMap;
import java.util.Map;
import java.util.StringTokenizer;
import project.Common.Interface.ConvertMetaData;
import project.Common.Interface.DataSourceInf;
import project.Common.Interface.FetchData;
import project.Common.Service.ConvertMetaDataImp;
import project.Common.Service.DataSourceInfImp;
import project.Common.Service.FetchDataImp;

public class OfficeOrderManagement {
	Map<String, String> ResultMap = new HashMap<String, String>();
	ConvertMetaData ConvertMetaData=new ConvertMetaDataImp();
	FetchData  FetchDataImp=new FetchDataImp();
	DataSourceInf dataSourceInf=new DataSourceInfImp();
	private static String secretKey = "DarkHorse";

	public OfficeOrderManagement() {
		ResultMap.clear();
	}
	
	public Map<String, String> FetchOrderList(Map DataMap) throws IOException {
		Map<String, String> ResultMap = new HashMap<String, String>();		
		ResultMap.put("ERROR_MSG", "");				
		Connection con = dataSourceInf.OpenConnection();
		ResultSet rs = null;
		PreparedStatement stmt = null;
		String dept=DataMap.get("Dept").toString();
		try {
			if(!DataMap.get("Dept").toString().equals("0")) {
				String sql="select rtrim(xmlagg(xmlelement(product, o.order_date || '@@' || o.order_sl || '@@' || o.subject || '@@' || o.order_number || '@@' || d.dept_name || '@@' || o.type || '##').extract('//text()') order by o.order_date,o.order_sl).extract('//text()').getclobval()) order_list from office_order o join prms_brn_department d on o.dept=d.dept_code  where o.order_date between ? and ? and o.dept=?";
				stmt = con.prepareStatement(sql);
				stmt.setString(1, DataMap.get("FromDate").toString());
				stmt.setString(2, DataMap.get("ToDate").toString());
				stmt.setString(3, DataMap.get("Dept").toString());
			}
			else {
			String sql="select rtrim(xmlagg(xmlelement(product, o.order_date || '@@' || o.order_sl || '@@' || o.subject || '@@' || o.order_number || '@@' || d.dept_name || '@@' || o.type || '##').extract('//text()') order by o.order_date,o.order_sl).extract('//text()').getclobval()) order_list from office_order o join prms_brn_department d on o.dept=d.dept_code  where o.order_date between ? and ?";
			stmt = con.prepareStatement(sql);
			stmt.setString(1, DataMap.get("FromDate").toString());
			stmt.setString(2, DataMap.get("ToDate").toString());
			}
			rs = stmt.executeQuery();
			if (rs.next()) {
				Clob clob = rs.getClob("order_list");
				Reader r = clob.getCharacterStream();
				StringBuffer buffer = new StringBuffer();
				int ch;
				while ((ch = r.read()) != -1) {
					buffer.append("" + (char) ch);
				}
				ResultMap.put("ORDER_LIST", buffer.toString());
			}
		}catch(NullPointerException e) {
			ResultMap.put("ERROR_MSG", "No Data Found");
		}
		catch (SQLException e) {
			ResultMap.put("ERROR_MSG", e.getMessage().toString());
			e.printStackTrace();
		}
		dataSourceInf.CloseConnection(con);
		dataSourceInf.CloseConnection(stmt);
		dataSourceInf.CloseConnection(rs);
		return ResultMap;
	}

	public Map<String, String> FetchOrder(Map DataMap) throws IOException {
		Map<String, String> ResultMap = new HashMap<String, String>();				
		String order_no = null;
		String subject = null;
		String filename= null;
		try {
			StringTokenizer et = new StringTokenizer(DataMap.get("SearchOrder").toString(), ":");
			order_no = et.nextToken();
			subject = et.nextToken();
			filename = et.nextToken();			 
		}		
		catch(Exception e) {
			ResultMap.put("ERROR_MSG", "Invalid Order Format");
		}				
		System.out.println(order_no+" "+subject+" "+filename);
		ResultMap.put("ERROR_MSG", "");						
		Connection con = dataSourceInf.OpenConnection();
		ResultSet rs = null;
		PreparedStatement stmt = null;

		try {
			String sql="select rtrim(xmlagg(xmlelement(product, o.order_date || '@@' || o.order_sl || '@@' || o.subject || '@@' || o.order_number || '@@' || d.dept_name || '@@' || o.type || '##').extract('//text()') order by o.order_date,o.order_sl).extract('//text()').getclobval()) order_list from office_order o join prms_brn_department d on o.dept=d.dept_code  where o.order_number=? and o.subject=? and o.file_name=?";
			stmt = con.prepareStatement(sql);
			stmt.setInt(1, Integer.parseInt(order_no));
			stmt.setString(2, subject);
			stmt.setString(3, filename);
			rs = stmt.executeQuery();			
			ResultMap.putAll(ConvertMetaData.ParseMetaClobData(rs));
			
		}catch(NullPointerException e) {
			ResultMap.put("ERROR_MSG", "No Data Found");
		}
		catch (SQLException e) {
			ResultMap.put("ERROR_MSG", e.getMessage().toString());
			e.printStackTrace();
		} 
		dataSourceInf.CloseConnection(con);
		dataSourceInf.CloseConnection(stmt);
		dataSourceInf.CloseConnection(rs);
		return ResultMap;
	}
	
	public Map<String, String> SearchOrderList(Map DataMap) throws Exception {
		ResultMap.put("ERROR_MSG", "");				
		String sql = "select rtrim(xmlagg(xmlelement(e, order_number || ':' || subject || ':' || file_name, ',').extract('//text()') order by order_date).extract('//text()').getclobval()) order_list from office_order";		
		Connection con = dataSourceInf.OpenConnection();
		ResultSet rs = null;
		PreparedStatement stmt = null;
		try {
			stmt = con.prepareStatement(sql);
			rs = stmt.executeQuery();
			ResultMap.putAll(ConvertMetaData.ParseMetaClobData(rs));
		}catch(NullPointerException e) {
			ResultMap.put("ERROR_MSG", "No Data Found");
		} catch (SQLException e) {
			ResultMap.put("ERROR_MSG", e.getMessage().toString());
			e.printStackTrace();
		}
		dataSourceInf.CloseConnection(con);
		dataSourceInf.CloseConnection(stmt);
		dataSourceInf.CloseConnection(rs);
		return ResultMap;
	}
}
    