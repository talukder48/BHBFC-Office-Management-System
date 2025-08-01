package project.validators;

import java.io.IOException;
import java.io.Reader;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.sql.CallableStatement;
import java.sql.Clob;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.ResultSetMetaData;
import java.sql.SQLException;
import java.util.HashMap;
import java.util.LinkedList;
import java.util.ListIterator;
import java.util.Map;
import java.util.StringTokenizer;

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

public class InventoryValidation {
	Map<String, String> ResultMap = new HashMap<String, String>();
	ConvertMetaData ConvertMetaData=new ConvertMetaDataImp();
	FetchData  FetchDataImp=new FetchDataImp();
	DataSourceInf dataSourceInf=new DataSourceInfImp();
	public InventoryValidation() {
		ResultMap.clear();
	}
	
	public Map<String, String> FetchItemProductData(Map DataMap) throws Exception {

		ResultMap.put("ERROR_MSG", "");
		DBUtils ob = new DBUtils();
		
		String sql = "select rtrim(xmlagg(xmlelement(e, product_code || ':' || product_desc, ',').extract('//text()') order by product_desc)\r\n"
				+ "             .getclobval(),\r\n" + "             ',') product_list\r\n"
				+ "  from in_product where branch_code=? ORDER BY product_desc";
		
		Connection con = ob.GetConnection();
		ResultSet rs = null;
		PreparedStatement stmt = null;
		try {
			stmt = con.prepareStatement(sql);
			stmt.setString(1, DataMap.get("BranchCode").toString());
			rs = stmt.executeQuery();
			//System.out.println(rs);
			if (rs.next()) {
				Clob clob = rs.getClob("product_list");
				Reader r = clob.getCharacterStream();
				StringBuffer buffer = new StringBuffer();
				int ch;
				while ((ch = r.read()) != -1) {
					buffer.append("" + (char) ch);
				}
				ResultMap.put("PRODUCT_LIST", buffer.toString());
			}
		}catch(NullPointerException e) {
			ResultMap.put("ERROR_MSG", "No Data Found");
		} catch (SQLException e) {
			ResultMap.put("ERROR_MSG", e.getMessage().toString());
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

		return ResultMap;
	}
	
	
	public Map<String, String> ItemProductValidation(Map DataMap) throws Exception {
		ResultMap.put("ERROR_MSG", "");
		String itemname = null;
		String itemcode = null;
		try {
			StringTokenizer et = new StringTokenizer(DataMap.get("itemdescription").toString(), ":");
			 itemname = et.nextToken();
			 itemcode = et.nextToken();
			 
		}
		
		catch(Exception e) {
			ResultMap.put("ERROR_MSG", "Invalid Item Format");
		}
		
		if(ResultMap.get("ERROR_MSG").equals("")||ResultMap.get("ERROR_MSG")==null) {
			DBUtils ob = new DBUtils();
			//String sql = " SELECT * FROM as_glcodelist l where l.entity_num=1 and l.glcode=? and tran_YN='Y' ";
			String sql = " SELECT * FROM in_product i where i.product_desc=? and i.product_code=? and branch_code=?";
			Connection con = ob.GetConnection();
			ResultSet rs = null;
			PreparedStatement stmt = null;
			try {
				CallableStatement cstmt = null;
				stmt = con.prepareStatement(sql);
				stmt.setString(1, itemname);
				stmt.setString(2, itemcode);
				stmt.setString(3, DataMap.get("BranchCode").toString());
				rs = stmt.executeQuery();
				if (rs.next()) {
					ResultSetMetaData rsmd = rs.getMetaData();
					for (int i = 1; i <= rsmd.getColumnCount(); i++) {
						try {
							ResultMap.put(rsmd.getColumnName(i),
									StringUtils.isBlank(rs.getObject(i).toString()) ? "" : rs.getObject(i).toString());
						} catch (Exception e) {
							//System.out.println(rsmd.getColumnName(i) + "--" + e.getMessage());
						}
					}
					
					
				} else {
					ResultMap.put("ERROR_MSG", "Record not Found " + itemname + " ->" + itemcode);
				}
				
				///new
				cstmt = con.prepareCall("CALL PKG_INVENTORY.sp_quantity_check(?,?,?,?)");
				
				cstmt.setString(1, DataMap.get("BranchCode").toString());
				cstmt.setString(2, itemcode);
							
				cstmt.registerOutParameter(3, java.sql.Types.INTEGER);
				cstmt.registerOutParameter(4, java.sql.Types.VARCHAR);
				cstmt.execute();
				String quantity = cstmt.getString(3);
				String error = cstmt.getString(4);
				
				if (error != null) {
					ResultMap.put("ERROR_MSG", error);
				}
				else
				{
					ResultMap.put("QUANTITY", quantity);
				}
				

			} catch (SQLException e) {
				ResultMap.put("ERROR_MSG", e.getMessage().toString());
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
		}
		//System.out.println(ResultMap);
		return ResultMap;
	}
	
	//Purchase Page
	public Map<String, String> PurchaseEntryMethod(Map DataMap) {
		String itemname = null;
		String itemcode = null;
		ResultMap.put("ERROR_MSG", "");
		LinkedList<Map> GridMap = new LinkedList<Map>();
		GridMap = ProjectUtils.TransactionSplite(DataMap.get("gridData").toString());
		//System.out.println(DataMap.get("gridData").toString());
		DBUtils ob = new DBUtils();
		ResultSet resultset = null;
		Connection con = ob.GetConnection();

		int serial = 0;
		int productserial=1;
 
		PreparedStatement _stmt = null;
		PreparedStatement stmt = null;
		//CallableStatement cstmt = null;

		try {
			con = ob.GetConnection();
			
			
			if (DataMap.get("BranchCode").toString().equals("") || DataMap.get("BranchCode").toString() == null
					|| DataMap.get("BranchCode").toString() == "") {
				ResultMap.put("ERROR_MSG", "Session Time Out!! Prease log In Again");
			}

			_stmt = con.prepareStatement("SELECT nvl(MAX(P.purchase_sl),0)+1 serial FROM in_purchase_list P where branch_code=? and purchase_date=?");
			_stmt.setString(1, DataMap.get("BranchCode").toString());
			_stmt.setString(2, DataMap.get("PurchaseDate").toString());
			resultset = _stmt.executeQuery();
			if (resultset.next()) {
				serial = resultset.getInt("serial");
			}
			_stmt.close();
			
						
			con.setAutoCommit(false);
			
			stmt =con.prepareStatement("insert into in_purchase_list (purchase_sl, purchase_date, remarks, entry_by, entry_on, branch_code, memo_no,PURCHASE_HINTS)"
					+"values(?, ?, ?, ?, sysdate, ?, ?,?)");
			
			stmt.setInt(1, serial);
			stmt.setString(2, DataMap.get("PurchaseDate").toString());
			stmt.setString(3, DataMap.get("Remarks").toString());
			stmt.setString(4, DataMap.get("User_Id").toString());
			stmt.setString(5, DataMap.get("BranchCode").toString());
			stmt.setString(6, DataMap.get("MemoNo").toString());
			stmt.setString(7, DataMap.get("purchaseHint").toString());
			resultset = stmt.executeQuery();
			stmt.close();
							
			ListIterator<Map> tranItems = GridMap.listIterator(0);
			
			while (tranItems.hasNext()) {
				Map<String, String> TransactionClause = new HashMap<String, String>();
				TransactionClause.putAll((Map<? extends String, ? extends String>) tranItems.next());
			
				_stmt =con.prepareStatement("insert into in_purchase_details (purchase_sl, purchase_date, item_product, product_sl, number_of_item, price,total_amt, serial_from, serial_to, branch_code)"
						+"values(?, ?, ?, ?, ?, ?, ?,?, ?, ?)");

				_stmt.setInt(1, serial);
				_stmt.setString(2, DataMap.get("PurchaseDate").toString());
				
				
				StringTokenizer et = new StringTokenizer(TransactionClause.get("id1"), ":");
				 itemname = et.nextToken();
				 itemcode = et.nextToken();
				
				
				_stmt.setString(3, itemcode);//item_product
				_stmt.setInt(4, productserial);//product_sl
				_stmt.setString(5, TransactionClause.get("id2"));//number_of_item
				_stmt.setString(6, TransactionClause.get("id3"));//price
				_stmt.setString(7, TransactionClause.get("id4"));//price
				_stmt.setString(8, TransactionClause.get("id5"));//serial_from
				_stmt.setString(9, TransactionClause.get("id6"));//serial_to
				_stmt.setString(10, DataMap.get("BranchCode").toString());
				
				//System.out.println(TransactionClause.get("id1"));
				
				_stmt.executeUpdate();
				productserial=productserial+1;
			}
			_stmt.close();
			ResultMap.put("SUCCESS_MSG", "Insert Operation Successfull. Purchase Serial: " + serial);
				
		
		} catch (Exception e) {
			
			ResultMap.put("ERROR_MSG", "Error in PurchaseEntryMethod !!");
			
			e.printStackTrace();
			try {
				con.rollback();
				stmt.close();
				_stmt.close();
			} catch (SQLException e1) {
				e1.printStackTrace();
			}

		} 
		
		finally {
			try {
				con.commit();
				con.close();
				//cstmt.close();
				stmt.close();
				_stmt.close();
			} catch (SQLException e) {
				e.printStackTrace();
			}
		}
		
		return ResultMap;
	}

	
	
	///product entry

	
	public Map<String, String> FetchProductName(Map DataMap) {
		DBUtils ob = new DBUtils();
		Connection con = null;
		CallableStatement cstmt = null;
		ResultMap.put("ERROR_MSG", "");
		ResultMap.put("MSG", "");
		ResultSet rs = null;
		//System.out.println(DataMap);
		try {
			con = ob.GetConnection();
			cstmt = con.prepareCall("select * from table(PKG_INVENTORY.fn_get_product_info(?,?))");
			cstmt.setString(1, DataMap.get("ProductCode").toString());
			cstmt.setString(2, DataMap.get("BranchCode" ).toString());
			

			rs = cstmt.executeQuery();
			
			if (!rs.next()) {
				ResultMap.put("MSG", "No product exist for this code.Enter a new one.");
			}

			else {
				ResultSetMetaData rsmd = rs.getMetaData();
				for (int i = 1; i <= rsmd.getColumnCount(); i++) {
					try {
						ResultMap.put(rsmd.getColumnName(i),
								StringUtils.isBlank(rs.getObject(i).toString()) ? "" : rs.getObject(i).toString());
					} catch (Exception e) {
						//System.out.println(rsmd.getColumnName(i) + "--" + e.getMessage());
					}
				}
			}
				
		} catch(NullPointerException e) {
			ResultMap.put("ERROR_MSG", "No Data Found");
		}catch (SQLException e) {
			e.printStackTrace();
		} finally {
			try {
				con.close();
				cstmt.close();
			} catch (SQLException e) {
				e.printStackTrace();
			}
		}
		//System.out.println(ResultMap);
		return ResultMap;
	}
	
	
	public Map<String, String> InsertUpdateProduct(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
		//System.out.println(DataMap);
		
		DBUtils ob = new DBUtils();
		Connection con = null;
		CallableStatement cstmt = null;
		try {
			//ApplicationLog.LMSLoging(DataMap,"Disburse");
			con = ob.GetConnection();
			//cstmt = con.prepareCall("CALL PKG_INVENTORY.sp_loan_disburse_data(?,?,?,?,?,?,?,?,?,?,?)");
			cstmt = con.prepareCall("CALL PKG_INVENTORY.sp_product_entry(?,?,?,?,?,?,?,?,?)");
			
			cstmt.setString(1, DataMap.get("ProductCode").toString());
			cstmt.setString(2, DataMap.get("ProductDesc").toString());
			cstmt.setString(3, DataMap.get("Category").toString());
			cstmt.setString(4, DataMap.get("Serialability").toString());
			cstmt.setString(5, DataMap.get("User_Id").toString());
			cstmt.setString(6, DataMap.get("BranchCode").toString());
			cstmt.setString(7, DataMap.get("ProductLimit").toString());
						
			cstmt.registerOutParameter(8, java.sql.Types.VARCHAR);
			cstmt.registerOutParameter(9, java.sql.Types.VARCHAR);
			cstmt.execute();
			String Message = cstmt.getString(8);
			String error = cstmt.getString(9);
			
			if (error != null) {
				ResultMap.put("ERROR_MSG", error);
			}
			else
			{
				ResultMap.put("SUCCESS", Message);
			}
		} catch (SQLException e) {
			e.printStackTrace();
		} finally {
			try {
				con.close();
				cstmt.close();
			} catch (SQLException e) {
				e.printStackTrace();
			}
		}

		return ResultMap;
	}

	
	
	////////////View Page
		public Map<String, String> FetchProductall(Map DataMap) throws IOException {
				Map<String, String> ResultMap = new HashMap<String, String>();
				
				
				ResultMap.put("ERROR_MSG", "");
				DBUtils ob = new DBUtils();
				
				//String sql = "select rtrim(xmlagg(xmlelement(product, i.product_code || ',' || i.product_desc || ',' || i.category || ',' || i.product_serial || ',' || q.quantity || '.').extract('//text()') order by i.product_code).extract('//text()').getclobval()) product_list from in_product i INNER JOIN in_product_quantity q ON i.product_code=q.product_code where i.branch_code=?";
				String sql="select rtrim(xmlagg(xmlelement(product, q.product_code || ',' || i.product_desc || ',' || i.category || ',' || i.product_serial || ',' || (q.quantity-nvl(sum(d.no_of_items),0))|| ',' || q.t_price || '##').extract('//text()') order by q.product_code).extract('//text()').getclobval()) product_list from in_damaged_product d right  join in_product_quantity q on d.product_code=q.product_code join in_product i on i.product_code=q.product_code having q.branch_code=?  group by q.branch_code,d.product_code,q.quantity,q.t_price, i.product_desc,i.category,i.product_serial,q.product_code";
				
				Connection con = ob.GetConnection();
				ResultSet rs = null;
				PreparedStatement stmt = null;
				try {
					stmt = con.prepareStatement(sql);
					stmt.setInt(1, Integer.parseInt(DataMap.get("BranchCode").toString()));
					rs = stmt.executeQuery();
					//System.out.println(rs);
					if (rs.next()) {
						Clob clob = rs.getClob("product_list");
						Reader r = clob.getCharacterStream();
						StringBuffer buffer = new StringBuffer();
						int ch;
						while ((ch = r.read()) != -1) {
							buffer.append("" + (char) ch);
						}
						ResultMap.put("PRODUCT_LIST", buffer.toString());
					}  	
				}catch(NullPointerException e) {
					ResultMap.put("ERROR_MSG", "No Data Found");
				} catch (SQLException e) {
					ResultMap.put("ERROR_MSG", e.getMessage().toString());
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
				//System.out.println(ResultMap);
				return ResultMap;
		}
		public Map<String, String> FetchProduct(Map DataMap) throws IOException {
			Map<String, String> ResultMap = new HashMap<String, String>();
			
			
			ResultMap.put("ERROR_MSG", "");
			DBUtils ob = new DBUtils();
			
			//String sql = "select rtrim(xmlagg(xmlelement(product, i.product_code || ',' || i.product_desc || ',' || i.category || ',' || i.product_serial || ',' || q.quantity || '.').extract('//text()') order by i.product_code).extract('//text()').getclobval()) product_list from in_product i INNER JOIN in_product_quantity q ON i.product_code=q.product_code where i.branch_code=? and i.category=?";
			String sql = "select rtrim(xmlagg(xmlelement(product, q.product_code || ',' || i.product_desc || ',' || i.category || ',' || i.product_serial || ',' || (q.quantity-nvl(sum(d.no_of_items),0)) || ',' || q.t_price|| '##').extract('//text()') order by q.product_code).extract('//text()').getclobval()) product_list from in_damaged_product d right  join in_product_quantity q on d.product_code=q.product_code join in_product i on i.product_code=q.product_code having q.branch_code=? and i.category=?  group by q.branch_code,d.product_code,q.quantity, q.t_price, i.product_desc,i.category,i.product_serial,q.product_code";
			Connection con = ob.GetConnection();
			ResultSet rs = null;
			PreparedStatement stmt = null;
			try {
				stmt = con.prepareStatement(sql);
				stmt.setString(1, DataMap.get("BranchCode").toString());
				stmt.setString(2, DataMap.get("Category").toString());
				rs = stmt.executeQuery();
				//System.out.println(rs);
				if (rs.next()) {
					Clob clob = rs.getClob("product_list");
					Reader r = clob.getCharacterStream();
					StringBuffer buffer = new StringBuffer();
					int ch;
					while ((ch = r.read()) != -1) {
						buffer.append("" + (char) ch);
					}
					ResultMap.put("PRODUCT_LIST", buffer.toString());
				}  	
			} catch(NullPointerException e) {
				ResultMap.put("ERROR_MSG", "No Data Found");
			}  catch (SQLException e) {
				ResultMap.put("ERROR_MSG", e.getMessage().toString());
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
			//System.out.println(ResultMap);
			return ResultMap;
	}
		
		public Map<String, String> FetchProductCritical(Map DataMap) throws IOException {
			Map<String, String> ResultMap = new HashMap<String, String>();
			
			
			ResultMap.put("ERROR_MSG", "");
			DBUtils ob = new DBUtils();
			
			//String sql = "select rtrim(xmlagg(xmlelement(product, i.product_code || ',' || i.product_desc || ',' || i.category || ',' || i.product_serial || ',' || q.quantity || '.').extract('//text()') order by i.product_code).extract('//text()').getclobval()) product_list from in_product i INNER JOIN in_product_quantity q ON i.product_code=q.product_code where i.branch_code=? and q.quantity<i.product_limit";
			
			String sql = "select rtrim(xmlagg(xmlelement(product, q.product_code || ',' || i.product_desc || ',' || i.category || ',' || i.product_serial || ',' || (q.quantity-nvl(sum(d.no_of_items),0)) || ',' || q.t_price|| '##').extract('//text()') order by q.product_code).extract('//text()').getclobval()) product_list from in_damaged_product d right  join in_product_quantity q on d.product_code=q.product_code join in_product i on i.product_code=q.product_code having q.branch_code=? and (q.quantity-nvl(sum(d.no_of_items),0))<i.product_limit   group by q.branch_code,d.product_code,q.quantity,q.t_price,i.product_desc,i.category,i.product_serial,q.product_code,i.product_limit,d.no_of_items";
			Connection con = ob.GetConnection();
			ResultSet rs = null;
			PreparedStatement stmt = null;
			try {
				stmt = con.prepareStatement(sql);
				stmt.setString(1, DataMap.get("BranchCode").toString());
				/*stmt.setString(2, DataMap.get("Category").toString());*/
				rs = stmt.executeQuery();
				//System.out.println(rs);
				if (rs.next()) {
					Clob clob = rs.getClob("product_list");
					Reader r = clob.getCharacterStream();
					StringBuffer buffer = new StringBuffer();
					int ch;
					while ((ch = r.read()) != -1) {
						buffer.append("" + (char) ch);
					}
					ResultMap.put("PRODUCT_LIST", buffer.toString());
				}  	
			} catch(NullPointerException e) {
				ResultMap.put("ERROR_MSG", "No Data Found");
			}  catch (SQLException e) {
				ResultMap.put("ERROR_MSG", e.getMessage().toString());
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
			//System.out.println(ResultMap);
			return ResultMap;
	}
		
		
		
		/////////////Disburse Page//////////
		
		public Map<String, String> DisburseEntryMethod(Map DataMap) {
			String itemname = null;
			String itemcode = null;
			
			
			ResultMap.put("ERROR_MSG", "");
			LinkedList<Map> GridMap = new LinkedList<Map>();
			GridMap = ProjectUtils.TransactionSplite(DataMap.get("gridData").toString());
			//System.out.println(DataMap.get("gridData").toString());
			DBUtils ob = new DBUtils();
			ResultSet resultset = null;
			Connection con = ob.GetConnection();

			int serial = 0;
			int productserial=1;
	 
			PreparedStatement _stmt = null;
			PreparedStatement stmt = null;
			//CallableStatement cstmt = null;

			try {
				con = ob.GetConnection();
				con.setAutoCommit(false);
				
				if (DataMap.get("BranchCode").toString().equals("") || DataMap.get("BranchCode").toString() == null
						|| DataMap.get("BranchCode").toString() == "") {
					ResultMap.put("ERROR_MSG", "Session Time Out!! Prease log In Again");
				}

				//disburse serial
				//_stmt = con.prepareStatement("SELECT MAX(S.BATCH_SL)+1 BATCH_NO FROM AS_BATCH_SL S WHERE S.BRANCH_CODE=? AND S.TRAN_DATE =?");
				_stmt = con.prepareStatement("SELECT nvl(MAX(P.disburse_sl),0)+1 serial FROM in_disburse_list P where disburse_date=? and branch_code=?");
				_stmt.setString(1, DataMap.get("DisburseDate").toString());
				_stmt.setString(2, DataMap.get("BranchCode").toString());
				
				resultset = _stmt.executeQuery();
				if (resultset.next()) {
					serial = resultset.getInt("serial");
				}
				_stmt.close();
				
				//System.out.println(serial);
				
				

				//Data entry in in_disburse_list
				stmt =con.prepareStatement("insert into in_disburse_list (disburse_sl, disburse_date, remarks, entry_by, entry_on, branch_code, letter_ref, requisition_no, disbursed_branch, disbursed_dept)"
						+"values(?, ?, ?, ?, sysdate, ?,?,?,?,?)");
				
				stmt.setInt(1, serial);
				stmt.setString(2, DataMap.get("DisburseDate").toString());
				stmt.setString(3, DataMap.get("Remarks").toString());
				stmt.setString(4, DataMap.get("User_Id").toString());
				stmt.setString(5, DataMap.get("BranchCode").toString());
				stmt.setString(6, DataMap.get("LetterNo").toString());
				stmt.setString(7, DataMap.get("RequisitionNo").toString());
				stmt.setString(8, DataMap.get("DisbursedBranch").toString());
				stmt.setString(9, DataMap.get("DisbursedDept").toString());

				resultset = stmt.executeQuery();
				stmt.close();
					
				
				//Data entry in in_purchase_details
				ListIterator<Map> tranItems = GridMap.listIterator(0);
				
				while (tranItems.hasNext()) {
					Map<String, String> TransactionClause = new HashMap<String, String>();
					TransactionClause.putAll((Map<? extends String, ? extends String>) tranItems.next());				
					_stmt =con.prepareStatement("insert into in_disburse_details (disburse_sl, disburse_date, item_product, product_sl, number_of_item,UNITPRICE, TOTAL_AMT, serial_from, serial_to, branch_code)"
							+"values(?, ?, ?, ?, ?, ?, ?, ?,?,?)");

					_stmt.setInt(1, serial);
					_stmt.setString(2, DataMap.get("DisburseDate").toString());
										
					StringTokenizer et = new StringTokenizer(TransactionClause.get("id1"), ":");
					 itemname = et.nextToken();
					 itemcode = et.nextToken();
															
					_stmt.setString(3, itemcode);//item_product
					_stmt.setInt(4, productserial);//product_sl
					_stmt.setString(5, TransactionClause.get("id2"));//number_of_item					
					_stmt.setString(6, TransactionClause.get("id3"));//number_of_item
					_stmt.setString(7, TransactionClause.get("id4"));//number_of_item					
					_stmt.setString(8, TransactionClause.get("id5"));//serial_from
					_stmt.setString(9, TransactionClause.get("id6"));//serial_to
					_stmt.setString(10, DataMap.get("BranchCode").toString());//branch
															
					//System.out.println(TransactionClause.get("id1"));		
					
					_stmt.executeUpdate();
					productserial=productserial+1;
				}
				_stmt.close();

					
			
			} catch (Exception e) {
				ResultMap.put("ERROR_MSG", "Error in DisburseEntryMethod !!");
				e.printStackTrace();
				try {
					con.rollback();
					stmt.close();
					_stmt.close();
				} catch (SQLException e1) {
					e1.printStackTrace();
				}

			} finally {
				try {
					con.commit();
					con.close();
					//cstmt.close();
					stmt.close();
					_stmt.close();
				} catch (SQLException e) {
					e.printStackTrace();
				}
			}
			ResultMap.put("SUCCESS_MSG", "Insert Operation Successfull. Disburse Serial: "+serial);
			return ResultMap;
		}
		
		public Map<String, String> GetQuantity(Map DataMap) {
		     ResultMap.put("ERROR_MSG", "");
		    StringTokenizer et = new StringTokenizer(DataMap.get("ProductCode").toString(), ":");
			String itemname = et.nextToken();
			String itemcode = et.nextToken();
			String sql = "select quantity\n" + 
					"	      from in_product_quantity i\n" + 
					"	     where i.product_code = ?\n" + 
					"	           and i.branch_code = ?";
			Connection con = dataSourceInf.OpenConnection();
			PreparedStatement stmt = null;
			ResultSet rs = null;
			try {
				stmt = con.prepareStatement(sql);
				stmt.setString(1, itemcode);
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
				
		public Map<String, String> GetUnitPrice(Map DataMap) {
			     ResultMap.put("ERROR_MSG", "");
			    StringTokenizer et = new StringTokenizer(DataMap.get("ProductCode").toString(), ":");
				String itemname = et.nextToken();
				String itemcode = et.nextToken();
				String sql = "select  PKG_INVENTORY.fn_get_weighted_unit_price(?,?) UNITPRICE from dual";
				Connection con = dataSourceInf.OpenConnection();
				PreparedStatement stmt = null;
				ResultSet rs = null;
				try {
					stmt = con.prepareStatement(sql);
					stmt.setString(1, itemcode);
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
						
		public Map<String, String> CheckQuantity(Map DataMap) {
			ResultMap.put("ERROR_MSG", "");
			//System.out.println(DataMap);
			StringTokenizer et = new StringTokenizer(DataMap.get("ProductCode").toString(), ":");
			String itemname = et.nextToken();
			String itemcode = et.nextToken();

			DBUtils ob = new DBUtils();
			Connection con = null;
			CallableStatement cstmt = null;
			try {
				//ApplicationLog.LMSLoging(DataMap,"Disburse");
				con = ob.GetConnection();
				//cstmt = con.prepareCall("CALL PKG_INVENTORY.sp_loan_disburse_data(?,?,?,?,?,?,?,?,?,?,?)");
				cstmt = con.prepareCall("CALL PKG_INVENTORY.sp_quantity_check(?,?,?,?)");
				
				cstmt.setString(1, DataMap.get("BranchCode").toString());
				cstmt.setString(2, itemcode);
							
				cstmt.registerOutParameter(3, java.sql.Types.INTEGER);
				cstmt.registerOutParameter(4, java.sql.Types.VARCHAR);
				cstmt.execute();
				String quantity = cstmt.getString(3);
				String error = cstmt.getString(4);
				
				if (error != null) {
					ResultMap.put("ERROR_MSG", error);
				}
				else
				{
					ResultMap.put("QUANTITY", quantity);
				}
			}catch(NullPointerException e) {
				ResultMap.put("ERROR_MSG", "No Data Found");
			} catch (SQLException e) {
				e.printStackTrace();
			} finally {
				try {
					con.close();
					cstmt.close();
				} catch (SQLException e) {
					e.printStackTrace();
				}
			}
			//System.out.println(ResultMap);
			return ResultMap;
		}
		
		
		
		
		
		
		
		
		
		///////////Authorization Page
		
		///Disburse List Making Function
		public Map<String, String> FetchAuthorizationList(Map DataMap) throws IOException {
			Map<String, String> ResultMap = new HashMap<String, String>();
			
			String sql=null;
			ResultMap.put("ERROR_MSG", "");
			DBUtils ob = new DBUtils();


			
			Connection con = ob.GetConnection();
			ResultSet rs = null;
			PreparedStatement stmt = null;
			
			
			try {
				if(DataMap.get("Type").toString().matches("Unauthorized")) {
					if(DataMap.get("FromDate").toString().matches("") && DataMap.get("ToDate").toString().matches("")) {
						sql = "select rtrim(xmlagg(xmlelement(product, disburse_date || ',' || disburse_sl || ',' || REQUISITION_NO || ',' || DISBURSED_BRANCH || '-' || DISBURSED_DEPT || '.').extract('//text()') order by disburse_date,disburse_sl).extract('//text()').getclobval()) disburse_list from in_disburse_list where auth_by is null and reject_by is null and branch_code=?";
						stmt = con.prepareStatement(sql);
						stmt.setString(1, DataMap.get("BranchCode").toString());
					}else {	
						sql = "select rtrim(xmlagg(xmlelement(product, disburse_date || ',' || disburse_sl || ',' || REQUISITION_NO || ',' || DISBURSED_BRANCH || '-' || DISBURSED_DEPT || '.').extract('//text()') order by disburse_date,disburse_sl).extract('//text()').getclobval()) disburse_list from in_disburse_list where auth_by is null and reject_by is null and branch_code==? and disburse_date between ? and ?";
						stmt = con.prepareStatement(sql);
						stmt.setString(1, DataMap.get("BranchCode").toString());
						stmt.setString(2, DataMap.get("FromDate").toString());
						stmt.setString(3, DataMap.get("ToDate").toString());
					}
				}
				else
				{
					if(DataMap.get("FromDate").toString().matches("") && DataMap.get("ToDate").toString().matches("")) {
						sql = "select rtrim(xmlagg(xmlelement(product, disburse_date || ',' || disburse_sl || ',' || REQUISITION_NO || ',' || DISBURSED_BRANCH || '-' || DISBURSED_DEPT || '.').extract('//text()') order by disburse_date,disburse_sl).extract('//text()').getclobval()) disburse_list from in_disburse_list where auth_by is not null and reject_by is  null and branch_code=?";
						stmt = con.prepareStatement(sql);
						stmt.setString(1, DataMap.get("BranchCode").toString());
					}else {	
						sql = "select rtrim(xmlagg(xmlelement(product, disburse_date || ',' || disburse_sl || ',' || REQUISITION_NO || ',' || DISBURSED_BRANCH || '-' || DISBURSED_DEPT || '.').extract('//text()') order by disburse_date,disburse_sl).extract('//text()').getclobval()) disburse_list from in_disburse_list where auth_by is not null and reject_by is null and branch_code=? and disburse_date between ? and ?";
						stmt = con.prepareStatement(sql);
						stmt.setString(1, DataMap.get("BranchCode").toString());
						stmt.setString(2, DataMap.get("FromDate").toString());
						stmt.setString(3, DataMap.get("ToDate").toString());
					}
				}
				
				rs = stmt.executeQuery();
				if (rs.next()) {
					Clob clob = rs.getClob("disburse_list");
					Reader r = clob.getCharacterStream();
					StringBuffer buffer = new StringBuffer();
					int ch;
					while ((ch = r.read()) != -1) {
						buffer.append("" + (char) ch);
					}
					ResultMap.put("DISBURSE_LIST", buffer.toString());
				}  	
			}catch(NullPointerException e) {
				if(DataMap.get("Type").toString().matches("Unauthorized")) {
				ResultMap.put("ERROR_MSG", "No Pending Disburse Found");
				}
				else {
					ResultMap.put("ERROR_MSG", "No Authorized Disburse Found");
				}
			}   catch (SQLException e) {
				ResultMap.put("ERROR_MSG", e.getMessage().toString());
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
			//System.out.println(ResultMap);
			return ResultMap;
		}
		
		
		//Purchase Accepting function
	
		public Map<String, String> PurchaseAccept(Map DataMap) {
			ResultMap.put("ERROR_MSG", "");
			//System.out.println(DataMap);
			
			DBUtils ob = new DBUtils();
			Connection con = null;
			CallableStatement cstmt = null;
			try {
				//ApplicationLog.LMSLoging(DataMap,"Disburse");
				con = ob.GetConnection();
				//cstmt = con.prepareCall("CALL PKG_INVENTORY.sp_loan_disburse_data(?,?,?,?,?,?,?,?,?,?,?)");
				cstmt = con.prepareCall("CALL PKG_INVENTORY.sp_purchase_accept(?,?,?,?,?,?)");
				
				cstmt.setString(1, DataMap.get("BranchCode").toString());
				cstmt.setString(2, DataMap.get("User_ID").toString());
				cstmt.setString(3, DataMap.get("Date").toString());
				cstmt.setString(4, DataMap.get("Serial").toString());
							
				cstmt.registerOutParameter(5, java.sql.Types.VARCHAR);
				cstmt.registerOutParameter(6, java.sql.Types.VARCHAR);
				cstmt.execute();
				String Message = cstmt.getString(5);
				String error = cstmt.getString(6);
				
				if (error != null) {
					ResultMap.put("ERROR_MSG", error);
				}
				else
				{
					ResultMap.put("SUCCESS", Message);
				}
			} catch (SQLException e) {
				e.printStackTrace();
			} finally {
				try {
					con.close();
					cstmt.close();
				} catch (SQLException e) {
					e.printStackTrace();
				}
			}
			//System.out.println(ResultMap);
			return ResultMap;
		}
		
		///Purchase Reject function
		
		public Map<String, String> PurchaseReject(Map DataMap) {
			ResultMap.put("ERROR_MSG", "");
			//System.out.println(DataMap);
			
			DBUtils ob = new DBUtils();
			Connection con = null;
			CallableStatement cstmt = null;
			try {
				//ApplicationLog.LMSLoging(DataMap,"Disburse");
				con = ob.GetConnection();
				//cstmt = con.prepareCall("CALL PKG_INVENTORY.sp_loan_disburse_data(?,?,?,?,?,?,?,?,?,?,?)");
				cstmt = con.prepareCall("CALL PKG_INVENTORY.sp_purchase_reject(?,?,?,?,?,?)");
				
				cstmt.setString(1, DataMap.get("BranchCode").toString());
				cstmt.setString(2, DataMap.get("User_ID").toString());
				cstmt.setString(3, DataMap.get("Date").toString());
				cstmt.setString(4, DataMap.get("Serial").toString());
							
				cstmt.registerOutParameter(5, java.sql.Types.VARCHAR);
				cstmt.registerOutParameter(6, java.sql.Types.VARCHAR);
				cstmt.execute();
				String Message = cstmt.getString(5);
				String error = cstmt.getString(6);
				
				if (error != null) {
					ResultMap.put("ERROR_MSG", error);
				}
				else
				{
					ResultMap.put("SUCCESS", Message);
				}
			} catch (SQLException e) {
				e.printStackTrace();
			} finally {
				try {
					con.close();
					cstmt.close();
				} catch (SQLException e) {
					e.printStackTrace();
				}
			}
			//System.out.println(ResultMap);
			return ResultMap;
		}

		
		///Purchase List Making Function
				public Map<String, String> FetchPurchaseList(Map DataMap) throws IOException {
					Map<String, String> ResultMap = new HashMap<String, String>();
					
					
					ResultMap.put("ERROR_MSG", "");
					DBUtils ob = new DBUtils();
					String sql = null;
					
					Connection con = ob.GetConnection();
					ResultSet rs = null;
					PreparedStatement stmt = null;
					try {
						if(DataMap.get("Type").toString().matches("Unauthorized")) {
							if(DataMap.get("FromDate").toString().matches("") && DataMap.get("FromDate").toString().matches("")) {
								sql = "select rtrim(xmlagg(xmlelement(product, purchase_date || ',' || purchase_sl || '.').extract('//text()') order by purchase_date,purchase_sl).extract('//text()').getclobval()) purchase_list from in_purchase_list where auth_by is null and reject_by is null and branch_code=?";
								stmt = con.prepareStatement(sql);
								stmt.setString(1, DataMap.get("BranchCode").toString());
							}else {	
								sql = "select rtrim(xmlagg(xmlelement(product, purchase_date || ',' || purchase_sl || '.').extract('//text()') order by purchase_date,purchase_sl).extract('//text()').getclobval()) purchase_list from in_purchase_list where auth_by is null and reject_by is null and branch_code=? and purchase_date between ? and ?";
								stmt = con.prepareStatement(sql);
								stmt.setString(1, DataMap.get("BranchCode").toString());
								stmt.setString(2, DataMap.get("FromDate").toString());
								stmt.setString(3, DataMap.get("ToDate").toString());
							}
						}
						else {
							if(DataMap.get("FromDate").toString().matches("") && DataMap.get("FromDate").toString().matches("")) {
								sql = "select rtrim(xmlagg(xmlelement(product, purchase_date || ',' || purchase_sl || '.').extract('//text()') order by purchase_date,purchase_sl).extract('//text()').getclobval()) purchase_list from in_purchase_list where auth_by is not null and reject_by is null and branch_code=?";
								stmt = con.prepareStatement(sql);
								stmt.setString(1, DataMap.get("BranchCode").toString());
							}else {	
								sql = "select rtrim(xmlagg(xmlelement(product, purchase_date || ',' || purchase_sl || '.').extract('//text()') order by purchase_date,purchase_sl).extract('//text()').getclobval()) purchase_list from in_purchase_list where auth_by is not null and reject_by is null and branch_code=? and purchase_date between ? and ?";
								stmt = con.prepareStatement(sql);
								stmt.setString(1, DataMap.get("BranchCode").toString());
								stmt.setString(2, DataMap.get("FromDate").toString());
								stmt.setString(3, DataMap.get("ToDate").toString());
							}
						}
						rs = stmt.executeQuery();
						//System.out.println(rs);
						if (rs.next()) {
							Clob clob = rs.getClob("purchase_list");
							Reader r = clob.getCharacterStream();
							StringBuffer buffer = new StringBuffer();
							int ch;
							while ((ch = r.read()) != -1) {
								buffer.append("" + (char) ch);
							}
							ResultMap.put("PURCHASE_LIST", buffer.toString());
						}
						else {
							ResultMap.put("ERROR_MSG", "No pending purchase list");
						}
					} catch(NullPointerException e) {
						ResultMap.put("ERROR_MSG", "No pending purchase list");
					}catch (SQLException e) {
						ResultMap.put("ERROR_MSG", e.getMessage().toString());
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
					//System.out.println(ResultMap);
					return ResultMap;
				}
		
		//Disburse Accepting function
		
		public Map<String, String> DisburseAccept(Map DataMap) {
			ResultMap.put("ERROR_MSG", "");
			//System.out.println(DataMap);
			
			DBUtils ob = new DBUtils();
			Connection con = null;
			CallableStatement cstmt = null;
			try {
				//ApplicationLog.LMSLoging(DataMap,"Disburse");
				con = ob.GetConnection();
				//cstmt = con.prepareCall("CALL PKG_INVENTORY.sp_loan_disburse_data(?,?,?,?,?,?,?,?,?,?,?)");
				cstmt = con.prepareCall("CALL PKG_INVENTORY.sp_disburse_accept(?,?,?,?,?,?)");
				
				cstmt.setString(1, DataMap.get("BranchCode").toString());
				cstmt.setString(2, DataMap.get("User_ID").toString());
				cstmt.setString(3, DataMap.get("Date").toString());
				cstmt.setString(4, DataMap.get("Serial").toString());
							
				cstmt.registerOutParameter(5, java.sql.Types.VARCHAR);
				cstmt.registerOutParameter(6, java.sql.Types.VARCHAR);
				cstmt.execute();
				String Message = cstmt.getString(5);
				String error = cstmt.getString(6);
				
				if (error != null) {
					ResultMap.put("ERROR_MSG", error);
				}
				else
				{
					ResultMap.put("SUCCESS", Message);
				}
			} catch (SQLException e) {
				e.printStackTrace();
			} finally {
				try {
					con.close();
					cstmt.close();
				} catch (SQLException e) {
					e.printStackTrace();
				}
			}
			//System.out.println(ResultMap);
			return ResultMap;
		}
		
		
		///Disburse Reject function
		
		public Map<String, String> DisburseReject2(Map DataMap) throws IOException {
			Map<String, String> ResultMap = new HashMap<String, String>();
			
			
			ResultMap.put("ERROR_MSG", "");
			DBUtils ob = new DBUtils();
			PreparedStatement stmt = null;
			Connection con = ob.GetConnection();
			ResultSet rs = null;
					
			try {
				stmt =con.prepareStatement("update in_disburse_list set reject_by=?, reject_on=sysdate where disburse_date=? and disburse_sl=?");
				
				stmt.setString(1, DataMap.get("User_ID").toString());
				stmt.setString(2, DataMap.get("Date").toString());
				stmt.setString(3, DataMap.get("Serial").toString());
				rs = stmt.executeQuery();
				//System.out.println(rs);
 	
			} catch (SQLException e) {
				ResultMap.put("ERROR_MSG", e.getMessage().toString());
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
			//System.out.println(ResultMap);
			ResultMap.put("MSG", "Disburse is rejected.");
			return ResultMap;
		}
		public Map<String, String> DisburseReject(Map DataMap) {
			ResultMap.put("ERROR_MSG", "");
			//System.out.println(DataMap);
			
			DBUtils ob = new DBUtils();
			Connection con = null;
			CallableStatement cstmt = null;
			try {
				//ApplicationLog.LMSLoging(DataMap,"Disburse");
				con = ob.GetConnection();
				//cstmt = con.prepareCall("CALL PKG_INVENTORY.sp_loan_disburse_data(?,?,?,?,?,?,?,?,?,?,?)");
				cstmt = con.prepareCall("CALL PKG_INVENTORY.sp_disburse_reject(?,?,?,?,?,?)");
				
				cstmt.setString(1, DataMap.get("BranchCode").toString());
				cstmt.setString(2, DataMap.get("User_ID").toString());
				cstmt.setString(3, DataMap.get("Date").toString());
				cstmt.setString(4, DataMap.get("Serial").toString());
							
				cstmt.registerOutParameter(5, java.sql.Types.VARCHAR);
				cstmt.registerOutParameter(6, java.sql.Types.VARCHAR);
				cstmt.execute();
				String Message = cstmt.getString(5);
				String error = cstmt.getString(6);
				
				if (error != null) {
					ResultMap.put("ERROR_MSG", error);
				}
				else
				{
					ResultMap.put("SUCCESS", Message);
				}
			} catch (SQLException e) {
				e.printStackTrace();
			} finally {
				try {
					con.close();
					cstmt.close();
				} catch (SQLException e) {
					e.printStackTrace();
				}
			}
			//System.out.println(ResultMap);
			return ResultMap;
		}
		
		//ViewDisburse Page
		
		// List of individual product of a disburse list
		public Map<String, String> FetchProductList(Map DataMap) throws IOException {
			Map<String, String> ResultMap = new HashMap<String, String>();
			
			
			ResultMap.put("ERROR_MSG", "");
			DBUtils ob = new DBUtils();
			
			String sql = "select rtrim(xmlagg(xmlelement(product, d.product_sl || ',' || p.product_desc || ',' || d.number_of_item || ',' || e.disbursed_branch || '-' || e.disbursed_dept || ',' || UNITPRICE || ',' || TOTAL_AMT || ',' || decode(d.serial_from, '', 'N/A', d.serial_from) || ',' || decode(d.serial_to, '', 'N/A', serial_to) || '##').extract('//text()') order by product_sl).extract('//text()')\n" + 
					"             .getclobval()) product_list\n" + 
					"  from in_disburse_details d\n" + 
					"  join in_product p\n" + 
					"    on d.item_product = p.product_code join in_disburse_list e on\n" + 
					" d.disburse_sl = e.disburse_sl and d.disburse_date = e.disburse_date\n" + 
					" where d.disburse_date = ?\n" + 
					"   and d.disburse_sl = ?\n" + 
					"   and d.branch_code = ?";
			
			Connection con = ob.GetConnection();
			ResultSet rs = null;
			PreparedStatement stmt = null;
			try {
				stmt = con.prepareStatement(sql);
				stmt.setString(1, DataMap.get("date").toString());
				stmt.setString(2, DataMap.get("serial").toString());
				stmt.setString(3, DataMap.get("BranchCode").toString());
				
				rs = stmt.executeQuery();
				//System.out.println(rs);
				if (rs.next()) {
					Clob clob = rs.getClob("product_list");
					Reader r = clob.getCharacterStream();
					StringBuffer buffer = new StringBuffer();
					int ch;
					while ((ch = r.read()) != -1) {
						buffer.append("" + (char) ch);
					}
					ResultMap.put("PRODUCT_LIST", buffer.toString());
				}  	
			}catch(NullPointerException e) {
				ResultMap.put("ERROR_MSG", "No Data Found For This Date and Serial.");
			} catch (SQLException e) {
				ResultMap.put("ERROR_MSG", e.getMessage().toString());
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
			//System.out.println(ResultMap);
			return ResultMap;
		}
		
		
		//view purchase page
		
		// List of individual product of a disburse list
				public Map<String, String> FetchPurchaseProductList(Map DataMap) throws IOException {
					Map<String, String> ResultMap = new HashMap<String, String>();
					
					//view purchase page
						
					
					ResultMap.put("ERROR_MSG", "");
					DBUtils ob = new DBUtils();
					
					//String sql = "select rtrim(xmlagg(xmlelement(product, product_sl || ',' || item_product || ',' || number_of_item || ',' || serial_from || ',' || serial_to || ',' || price || '.').extract('//text()') order by product_sl).extract('//text()').getclobval()) product_list from in_purchase_details where purchase_sl=? and purchase_date=? and branch_code=?";
					String sql= "select rtrim(xmlagg(xmlelement(product, d.product_sl || ',' || p.product_desc || ',' || d.number_of_item || ',' || d.serial_from || ',' || d.serial_to || ',' || d.price ||','||TOTAL_AMT|| '.').extract('//text()') order by product_sl).extract('//text()').getclobval()) product_list from in_purchase_details d join in_product p on d.item_product=p.product_code  where d.purchase_date=? and d.purchase_sl=?  and d.branch_code=?";
					Connection con = ob.GetConnection();
					ResultSet rs = null;
					PreparedStatement stmt = null;
					try {
						stmt = con.prepareStatement(sql);
						stmt.setString(1, DataMap.get("date").toString());
						stmt.setString(2, DataMap.get("serial").toString());
						stmt.setString(3, DataMap.get("BranchCode").toString());
						rs = stmt.executeQuery();
						//System.out.println(rs);
						if (rs.next()) {
							Clob clob = rs.getClob("product_list");
							Reader r = clob.getCharacterStream();
							StringBuffer buffer = new StringBuffer();
							int ch;
							while ((ch = r.read()) != -1) {
								buffer.append("" + (char) ch);
							}
							ResultMap.put("PRODUCT_LIST", buffer.toString());
						}
						else {
							ResultMap.put("ERROR_MSG", "No data found for this date and serial");
						}
					} catch(NullPointerException e) {
						ResultMap.put("ERROR_MSG", "No data found for this date and serial");
					}catch (SQLException e) {
						ResultMap.put("ERROR_MSG", e.getMessage().toString());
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
					//System.out.println(ResultMap);
					return ResultMap;
				}
		
				public Map<String, String> FetchPurchaseAllList(Map DataMap) throws IOException {
					Map<String, String> ResultMap = new HashMap<String, String>();
					
					
					ResultMap.put("ERROR_MSG", "");
					DBUtils ob = new DBUtils();
					String sql = null;
					
					Connection con = ob.GetConnection();
					ResultSet rs = null;
					PreparedStatement stmt = null;
					try {						
						sql = "select rtrim(xmlagg(xmlelement(product, purchase_date||','||PURCHASE_HINTS || ',' || purchase_sl||','||to_char(i.remarks) || '.').extract('//text()') order by purchase_date, purchase_sl).extract('//text()')  .getclobval()) purchase_list   from in_purchase_list i where  reject_by is null   and branch_code = ?   and purchase_date between ? and ?\n" + 
								"";
						stmt = con.prepareStatement(sql);
						stmt.setString(1, DataMap.get("BranchCode").toString());
						stmt.setString(2, DataMap.get("FromDate").toString());
						stmt.setString(3, DataMap.get("ToDate").toString());
						rs = stmt.executeQuery();
						//System.out.println(rs);
						if (rs.next()) {
							Clob clob = rs.getClob("purchase_list");
							Reader r = clob.getCharacterStream();
							StringBuffer buffer = new StringBuffer();
							int ch;
							while ((ch = r.read()) != -1) {
								buffer.append("" + (char) ch);
							}
							ResultMap.put("PURCHASE_LIST", buffer.toString());
						}
						else {
							ResultMap.put("ERROR_MSG", "No purchase list Found");
						}
					} catch(NullPointerException e) {
						ResultMap.put("ERROR_MSG", "No purchase list Found");
					}catch (SQLException e) {
						ResultMap.put("ERROR_MSG", e.getMessage().toString());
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
					//System.out.println(ResultMap);
					return ResultMap;
				}			
				
				public Map<String, String> FetchDisburseAllList(Map DataMap) throws IOException {
					Map<String, String> ResultMap = new HashMap<String, String>();
					
					
					ResultMap.put("ERROR_MSG", "");
					DBUtils ob = new DBUtils();
					String sql = null;
					
					Connection con = ob.GetConnection();
					ResultSet rs = null;
					PreparedStatement stmt = null;
					try {						
						sql = "select rtrim(xmlagg(xmlelement(product, i.disburse_date || ',' || i.disburse_sl||','||to_char(i.remarks)||','||REQUISITION_NO||','|| DISBURSED_BRANCH||'-'||DISBURSED_DEPT  || '.').extract('//text()') order by i.disburse_date, i.disburse_sl).extract('//text()')  .getclobval()) purchase_list   from in_disburse_list i where  reject_by is null   and branch_code = ?   and disburse_date between ? and ?\n" + 
								"";
						stmt = con.prepareStatement(sql);
						stmt.setString(1, DataMap.get("BranchCode").toString());
						stmt.setString(2, DataMap.get("FromDate").toString());
						stmt.setString(3, DataMap.get("ToDate").toString());
						rs = stmt.executeQuery();
						//System.out.println(rs);
						if (rs.next()) {
							Clob clob = rs.getClob("purchase_list");
							Reader r = clob.getCharacterStream();
							StringBuffer buffer = new StringBuffer();
							int ch;
							while ((ch = r.read()) != -1) {
								buffer.append("" + (char) ch);
							}
							ResultMap.put("DISBURSE_LIST", buffer.toString());
						}
						else {
							ResultMap.put("ERROR_MSG", "No Disburse list Found");
						}
					} catch(NullPointerException e) {
						ResultMap.put("ERROR_MSG", "No Disburse list Found");
					}catch (SQLException e) {
						ResultMap.put("ERROR_MSG", e.getMessage().toString());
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
					//System.out.println(ResultMap);
					return ResultMap;
				}
				
				
				
				
				
				public Map<String, String> FetchDamagedProductData(Map DataMap) {
					ResultMap.put("ERROR_MSG", "");

					DBUtils ob = new DBUtils();
					String prodCode = DataMap.get("ProductCode").toString().substring(DataMap.get("ProductCode").toString().lastIndexOf(':') + 1);

					String sql = "select NO_OF_ITEMS from table(pkg_inventory.fn_get_DamagedProduct_Info(?,?,?))";

					Connection con = ob.GetConnection();
					PreparedStatement stmt = null;
					ResultSet rs = null;
					try {
						stmt = con.prepareStatement(sql);
						stmt.setString(1, DataMap.get("OfficeCode").toString());
						stmt.setString(2, prodCode);
						stmt.setString(3, DataMap.get("Date").toString());

						rs = stmt.executeQuery();
						if (rs.next()) {
							ResultSetMetaData rsmd = rs.getMetaData();
							for (int i = 1; i <= rsmd.getColumnCount(); i++) {
								try {
									ResultMap.put(rsmd.getColumnName(i),
											StringUtils.isBlank(rs.getObject(i).toString()) ? "" : rs.getObject(i).toString());
								} catch (Exception e) {
									System.out.println(rsmd.getColumnName(i) + "--" + e.getMessage());
									e.printStackTrace();
								}
							}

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

					//System.out.println("Here is the result map: " + ResultMap);
					return ResultMap;
				}
				
				
		
				public Map<String, String> InsertUpdateDamagedProductData(Map DataMap) {
					ResultMap.put("ERROR_MSG", "");
					
					String prodCode = DataMap.get("ProductCode").toString().substring(DataMap.get("ProductCode").toString().lastIndexOf(':') + 1);
					
					//ApplicationLog.LMSLoging(DataMap,"AccountDrop");
					DBUtils ob = new DBUtils();
					Connection con = null;
					CallableStatement cstmt = null;
					try {
						con = ob.GetConnection();
						cstmt = con.prepareCall("CALL pkg_inventory.sp_insert_update_damaged_prod(?,?,?,?,?,?,?)");
						cstmt.setString(1, DataMap.get("OfficeCode").toString());
						cstmt.setString(2, prodCode);
						cstmt.setString(3, DataMap.get("Date").toString());
						cstmt.setString(4, DataMap.get("NoOfItems").toString());
						cstmt.setString(5, DataMap.get("User_Id").toString());
						cstmt.registerOutParameter(6, java.sql.Types.VARCHAR);
						cstmt.registerOutParameter(7, java.sql.Types.VARCHAR);
						cstmt.execute();
						String error = cstmt.getString(6);
						String Message = cstmt.getString(7);
						if (error != null) {
							ResultMap.put("ERROR_MSG", error);
						} else {
							ResultMap.put("SUCCESS", Message);
						}
					} catch (SQLException e) {
						e.printStackTrace();
					} finally {
						try {
							con.close();
							cstmt.close();
						} catch (SQLException e) {
							e.printStackTrace();
						}
					}
					return ResultMap;
				}	
				
//Notification
				
	public Map<String, String> fetchnotification(Map DataMap) throws IOException {
		Map<String, String> ResultMap = new HashMap<String, String>();
		
/*		System.out.println(DataMap);*/
		ResultMap.put("ERROR_MSG", "");
		DBUtils ob = new DBUtils();
		
		String sql = "SELECT  ( SELECT COUNT(*) FROM   in_purchase_list where reject_by is null and auth_by is null and branch_code=?) AS purchase,\n" + 
				"        (SELECT COUNT(*) FROM   in_disburse_list where reject_by is null and auth_by is null and branch_code=?) AS disburse FROM    dual";
		
		Connection con = ob.GetConnection();
		ResultSet rs = null;
		PreparedStatement stmt = null;
		try {
			stmt = con.prepareStatement(sql);
			stmt.setString(1, DataMap.get("BranchCode").toString());
			stmt.setString(2, DataMap.get("BranchCode").toString());
			
			rs = stmt.executeQuery();
			//System.out.println(rs);
			if (!rs.next()) {
				ResultMap.put("MSG", "No product exist for this code.Enter a new one.");
			}

			else {
				ResultSetMetaData rsmd = rs.getMetaData();
				for (int i = 1; i <= rsmd.getColumnCount(); i++) {
					try {
						ResultMap.put(rsmd.getColumnName(i),
								StringUtils.isBlank(rs.getObject(i).toString()) ? "" : rs.getObject(i).toString());
					} catch (Exception e) {
						//System.out.println(rsmd.getColumnName(i) + "--" + e.getMessage());
					}
				}
			}  	
		}catch(NullPointerException e) {
			ResultMap.put("ERROR_MSG", "Error, contact with system admin.");
		} catch (SQLException e) {
			ResultMap.put("ERROR_MSG", e.getMessage().toString());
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
		
/*		System.out.println(ResultMap);*/
		return ResultMap;
	}
				
///Damage Authorization
	
	public Map<String, String> FetchDamageAuthorizationList(Map DataMap) throws IOException {
		Map<String, String> ResultMap = new HashMap<String, String>();
		
		String sql=null;
		ResultMap.put("ERROR_MSG", "");
		DBUtils ob = new DBUtils();


		
		Connection con = ob.GetConnection();
		ResultSet rs = null;
		PreparedStatement stmt = null;
		
		
		try {
			if(DataMap.get("Type").toString().matches("Unauthorized")) {
				if(DataMap.get("FromDate").toString().matches("") && DataMap.get("ToDate").toString().matches("")) {
					sql = "select rtrim(xmlagg(xmlelement(product, d.entry_date || ',' || d.product_code || ',' || i.product_desc || ',' || d.no_of_items || '.').extract('//text()') order by d.entry_date,d.product_code).extract('//text()').getclobval()) damage_list from in_damaged_product d join in_product i on i.product_code=d.product_code where d.approved_by is null and d.reject_by is null and d.loc_code=?";
					stmt = con.prepareStatement(sql);
					stmt.setString(1, DataMap.get("BranchCode").toString());
				}else {	
					sql = "select rtrim(xmlagg(xmlelement(product, d.entry_date || ',' || d.product_code || ',' ||  i.product_desc || ',' || d.no_of_items || '.').extract('//text()') order by d.entry_date,d.product_code).extract('//text()').getclobval()) damage_list from in_damaged_product d join in_product i on i.product_code=d.product_code where d.approved_by is null and d.reject_by is null and d.loc_code=? and d.entry_date between ? and ?";
					stmt = con.prepareStatement(sql);
					stmt.setString(1, DataMap.get("BranchCode").toString());
					stmt.setString(2, DataMap.get("FromDate").toString());
					stmt.setString(3, DataMap.get("ToDate").toString());
				}
			}
			else
			{
				if(DataMap.get("FromDate").toString().matches("") && DataMap.get("ToDate").toString().matches("")) {
					sql = "select rtrim(xmlagg(xmlelement(product, d.entry_date || ',' || d.product_code || ',' || i.product_desc || ',' || d.no_of_items || '.').extract('//text()') order by d.entry_date,d.product_code).extract('//text()').getclobval()) damage_list from in_damaged_product d join in_product i on i.product_code=d.product_code where d.approved_by is not null and d.reject_by is null and d.loc_code=?";
					stmt = con.prepareStatement(sql);
					stmt.setString(1, DataMap.get("BranchCode").toString());
				}else {	
					sql = "select rtrim(xmlagg(xmlelement(product, d.entry_date || ',' || d.product_code || ',' || i.product_desc || ',' || d.no_of_items || '.').extract('//text()') order by d.entry_date,d.product_code).extract('//text()').getclobval()) damage_list from in_damaged_product d join in_product i on i.product_code=d.product_code where d.approved_by is not null and d.reject_by is null and d.loc_code=? and d.entry_date between ? and ?";
					stmt = con.prepareStatement(sql);
					stmt.setString(1, DataMap.get("BranchCode").toString());
					stmt.setString(2, DataMap.get("FromDate").toString());
					stmt.setString(3, DataMap.get("ToDate").toString());
				}
			}
			
			rs = stmt.executeQuery();
			if (rs.next()) {
				Clob clob = rs.getClob("damage_list");
				Reader r = clob.getCharacterStream();
				StringBuffer buffer = new StringBuffer();
				int ch;
				while ((ch = r.read()) != -1) {
					buffer.append("" + (char) ch);
				}
				ResultMap.put("Damage_LIST", buffer.toString());
			}  	
		}catch(NullPointerException e) {
			if(DataMap.get("Type").toString().matches("Unauthorized")) {
			ResultMap.put("ERROR_MSG", "No Pending Unauthorized Damaged Product Found");
			}
			else {
				ResultMap.put("ERROR_MSG", "No Authorized Damaged Product Found");
			}
		}   catch (SQLException e) {
			ResultMap.put("ERROR_MSG", e.getMessage().toString());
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
		//System.out.println(ResultMap);
		return ResultMap;
	}
	
	///Damage Accept
	
	public Map<String, String> DamageAccept(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
		//System.out.println(DataMap);
		
		DBUtils ob = new DBUtils();
		Connection con = null;
		CallableStatement cstmt = null;
		try {
			//ApplicationLog.LMSLoging(DataMap,"Disburse");
			con = ob.GetConnection();
			//cstmt = con.prepareCall("CALL PKG_INVENTORY.sp_loan_disburse_data(?,?,?,?,?,?,?,?,?,?,?)");
			cstmt = con.prepareCall("CALL PKG_INVENTORY.sp_damage_accept(?,?,?,?,?,?,?)");
			
			cstmt.setString(1, DataMap.get("BranchCode").toString());
			cstmt.setString(2, DataMap.get("User_ID").toString());
			cstmt.setString(3, DataMap.get("Date").toString());
			cstmt.setString(4, DataMap.get("product_code").toString());
			cstmt.setString(5, DataMap.get("amount").toString());
						
			cstmt.registerOutParameter(6, java.sql.Types.VARCHAR);
			cstmt.registerOutParameter(7, java.sql.Types.VARCHAR);
			cstmt.execute();
			String Message = cstmt.getString(6);
			String error = cstmt.getString(7);
			
			if (error != null) {
				ResultMap.put("ERROR_MSG", error);
			}
			else
			{
				ResultMap.put("SUCCESS", Message);
			}
		} catch (SQLException e) {
			e.printStackTrace();
		} finally {
			try {
				con.close();
				cstmt.close();
			} catch (SQLException e) {
				e.printStackTrace();
			}
		}
		//System.out.println(ResultMap);
		return ResultMap;
	}
	
	public Map<String, String> DamageReject(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
		//System.out.println(DataMap);
		
		DBUtils ob = new DBUtils();
		Connection con = null;
		CallableStatement cstmt = null;
		try {
			//ApplicationLog.LMSLoging(DataMap,"Disburse");
			con = ob.GetConnection();
			//cstmt = con.prepareCall("CALL PKG_INVENTORY.sp_loan_disburse_data(?,?,?,?,?,?,?,?,?,?,?)");
			cstmt = con.prepareCall("CALL PKG_INVENTORY.sp_damage_reject(?,?,?,?,?,?)");
			
			cstmt.setString(1, DataMap.get("BranchCode").toString());
			cstmt.setString(2, DataMap.get("User_ID").toString());
			cstmt.setString(3, DataMap.get("Date").toString());
			cstmt.setString(4, DataMap.get("product_code").toString());
						
			cstmt.registerOutParameter(5, java.sql.Types.VARCHAR);
			cstmt.registerOutParameter(6, java.sql.Types.VARCHAR);
			cstmt.execute();
			String Message = cstmt.getString(5);
			String error = cstmt.getString(6);
			
			if (error != null) {
				ResultMap.put("ERROR_MSG", error);
			}
			else
			{
				ResultMap.put("SUCCESS", Message);
			}
		} catch (SQLException e) {
			e.printStackTrace();
		} finally {
			try {
				con.close();
				cstmt.close();
			} catch (SQLException e) {
				e.printStackTrace();
			}
		}
		//System.out.println(ResultMap);
		return ResultMap;
	}
}