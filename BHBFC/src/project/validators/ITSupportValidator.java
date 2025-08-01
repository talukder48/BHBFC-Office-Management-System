package project.validators;
/*Optimization Done*/
import java.io.IOException;
import java.io.Reader;
import java.sql.CallableStatement;
import java.sql.Clob;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.ResultSetMetaData;
import java.sql.SQLException;
import java.util.HashMap;
import java.util.Map;

import org.apache.commons.lang.StringUtils;

import project.Common.Infos.MailConfiguration;
import project.Common.Interface.ConvertMetaData;
import project.Common.Interface.DataSourceInf;
import project.Common.Interface.FetchData;
import project.Common.Service.ConvertMetaDataImp;
import project.Common.Service.DataSourceInfImp;
import project.Common.Service.FetchDataImp;
import project.api.Service.MailService;

public class ITSupportValidator {
	Map<String, String> ResultMap = new HashMap<String, String>();
	ConvertMetaData ConvertMetaData=new ConvertMetaDataImp();
	FetchData  FetchDataImp=new FetchDataImp();
	DataSourceInf dataSourceInf=new DataSourceInfImp();
	
	public ITSupportValidator() {
		ResultMap.clear();
	}

	public Map<String, String> SubmitIssue(Map DataMap) {
		
		Connection con = null;
		CallableStatement cstmt = null;
		PreparedStatement stmt = null;
		ResultSet rs = null;
		ResultMap.put("ERROR_MSG", "");
		String _SQL = null;

		if (DataMap.get("IssueType").toString().equals("L")) {
			_SQL = "select k.supportid, k.email_id, k.phonenumber  from support_list k where k.support_branch = '"
					+ DataMap.get("OfficeCode").toString() + "' and k.supporttype = ?";
		} else {
			_SQL = "select k.supportid, k.email_id, k.phonenumber  from support_list k where   k.supporttype = ?";
		}
		try {
			con = dataSourceInf.OpenConnection();
			cstmt = con.prepareCall("CALL pkg_it.SP_ISSUES_ENTRY(?,?,?, ?,?,?, ?,?)");
			cstmt.setString(1, DataMap.get("OfficeCode").toString());
			cstmt.setString(2, DataMap.get("Subject").toString());
			cstmt.setString(3, DataMap.get("Details").toString());
			cstmt.setString(4, DataMap.get("IssueType").toString());
			cstmt.setString(5, DataMap.get("Priority").toString());
			cstmt.setString(6, DataMap.get("User_Id").toString());
			cstmt.registerOutParameter(7, java.sql.Types.VARCHAR);
			cstmt.registerOutParameter(8, java.sql.Types.VARCHAR);
			cstmt.execute();
			String error = cstmt.getString(7);
			String msg = cstmt.getString(8);
			if (error != null) {
				ResultMap.put("ERROR_MSG", error);
			} else {
				ResultMap.put("SUCCESS", msg + " Has Sucessfully Created !!");
				if (!DataMap.get("IssueType").toString().equals("S")) {
					stmt = con.prepareStatement(_SQL);
					stmt.setString(1, DataMap.get("IssueType").toString());
					rs = stmt.executeQuery();
					while (rs.next()) {
						MailService.SingleMailSend(rs.getString(2), msg, msg+ " has assigned to you.\n Please log in the OMS(IT Support Menu) and resolve the issue. ",MailConfiguration.SupportMail, MailConfiguration.SupportMailPassword);
					}
					rs.close();
					stmt.close();
				}
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}
		dataSourceInf.CloseConnection(con);
		dataSourceInf.CloseConnection(cstmt);
		return ResultMap;
	}
	public Map<String, String> FetchNothiDetails(Map DataMap) {
		ResultMap.put("ERROR_MSG", "");
		
			
			ResultSet rs = null;
			String sql = "SELECT NOTHI_NO, NOTHI_DESCRIPTION_BAN, NOTHI_DESCRIPTION_ENG, NOTHI_NO_BAN FROM NOTHI_DETAILLS k where k.nothi_no = ?";
			Connection con = dataSourceInf.OpenConnection();
			PreparedStatement stmt = null;
			try {
				stmt = con.prepareStatement(sql);
				stmt.setString(1, DataMap.get("SystemNothiNumber").toString());
				rs = stmt.executeQuery();				
				ResultMap.putAll(ConvertMetaData.ParseMetaData(rs));
				if(ResultMap.get("ERROR_MSG").equalsIgnoreCase("NDF")) {
					ResultMap.put("ERROR_MSG", "No Nothi is found for updation !!");
				}
			} 
			catch (SQLException e) {
				e.printStackTrace();
			} 
			
			dataSourceInf.CloseConnection(con);
			dataSourceInf.CloseConnection(stmt);
			return ResultMap;
		}
		
		public Map<String, String> NothiCreation(Map DataMap) {
			
			Connection con = null;
			CallableStatement cstmt = null;
			ResultMap.put("ERROR_MSG", "");
			try {
				con = dataSourceInf.OpenConnection();
				cstmt = con.prepareCall("CALL pkg_it.sp_Nothi_creation(?,?,?, ?,?,?, ?,?,?)");
				cstmt.setString(1, DataMap.get("SystemNothiNumber").toString());
				cstmt.setString(2, DataMap.get("LoggedBranch").toString());
				cstmt.setString(3, DataMap.get("LoggedDept").toString());
				cstmt.setString(4, DataMap.get("NothiNumberEng").toString());
				cstmt.setString(5, DataMap.get("NothiNumberBan").toString());
				cstmt.setString(6, DataMap.get("User_Id").toString());
				cstmt.registerOutParameter(7, java.sql.Types.VARCHAR);
				cstmt.registerOutParameter(8, java.sql.Types.VARCHAR);
				cstmt.setString(9, DataMap.get("NothiNoBan").toString());
				cstmt.execute();
				String error = cstmt.getString(7);
				String msg = cstmt.getString(8);
				if (error != null) {
					ResultMap.put("ERROR_MSG", error);
				} else {
				
					ResultMap.put("SUCCESS"," Nothi number "+ msg+" has sucessfully created for "+ DataMap.get("NothiNumberBan").toString());	
				}
			} catch (SQLException e) {
				e.printStackTrace();
			}
			
			dataSourceInf.CloseConnection(con);
			dataSourceInf.CloseConnection(cstmt);
			return ResultMap;
	}
		
		public Map<String, String> FetchRegisterDetails(Map DataMap) {
			ResultMap.put("ERROR_MSG", "");
			
				
				ResultSet rs = null;
				String sql = "select REGISTER_NO ,   REGISTER_DESCRIPTION_BAN   , REGISTER_DESCRIPTION_ENG		from REGISTER_DETAILLS where REGISTER_NO=?";
				Connection con = dataSourceInf.OpenConnection();
				PreparedStatement stmt = null;
				try {
					stmt = con.prepareStatement(sql);
					stmt.setString(1, DataMap.get("SystemRegisterNumber").toString());
					rs = stmt.executeQuery();
					ResultMap.putAll(ConvertMetaData.ParseMetaData(rs));
					if(ResultMap.get("ERROR_MSG").equalsIgnoreCase("NDF")) {
						ResultMap.put("ERROR_MSG", "No Nothi is found for updation !!");
					}
				} 
				catch (SQLException e) {
					e.printStackTrace();
				} 
				
				dataSourceInf.CloseConnection(con);
				dataSourceInf.CloseConnection(stmt);
				return ResultMap;
			}
			
			public Map<String, String> RegisterCreation(Map DataMap) {
				
				Connection con = null;
				CallableStatement cstmt = null;
				ResultMap.put("ERROR_MSG", "");
				try {
					con = dataSourceInf.OpenConnection();
					cstmt = con.prepareCall("CALL pkg_it.sp_Register_creation(?,?,?, ?,?,?, ?,?)");
					cstmt.setString(1, DataMap.get("SystemRegisterNumber").toString());
					cstmt.setString(2, DataMap.get("LoggedBranch").toString());
					cstmt.setString(3, DataMap.get("LoggedDept").toString());
					cstmt.setString(4, DataMap.get("RegisterNumberEng").toString());
					cstmt.setString(5, DataMap.get("RegisterNumberBan").toString());
					cstmt.setString(6, DataMap.get("User_Id").toString());
					cstmt.registerOutParameter(7, java.sql.Types.VARCHAR);
					cstmt.registerOutParameter(8, java.sql.Types.VARCHAR);
					cstmt.execute();
					String error = cstmt.getString(7);
					String msg = cstmt.getString(8);
					if (error != null) {
						ResultMap.put("ERROR_MSG", error);
					} else {
						ResultMap.put("SUCCESS"," Register number "+ msg+" has sucessfully created "+DataMap.get("RegisterNumberBan").toString());					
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
			
			public Map<String, String> SubmitNothiActivities(Map DataMap) {
		        
		        Connection con = null;
		        CallableStatement cstmt = null;
		        ResultMap.put("ERROR_MSG", "");
		        try {
		            con = dataSourceInf.OpenConnection();
		            cstmt = con.prepareCall("CALL pkg_it.SP_NOTHI_ENTRY(?,?,?, ?,?,?, ?,?,?,?,?)");
		            cstmt.setString(1, DataMap.get("File").toString());
		            cstmt.setString(2, DataMap.get("Date").toString());
		            cstmt.setString(3, DataMap.get("SL").toString());
		            cstmt.setString(4, DataMap.get("Subject").toString());
		            cstmt.setString(5, DataMap.get("ArticleType").toString());
		            cstmt.setString(6, DataMap.get("ArticleNo").toString());
		            cstmt.setString(7, DataMap.get("User_Id").toString());
		            cstmt.setString(8, DataMap.get("BranchCode").toString());
		            cstmt.setString(9, DataMap.get("DeptCode").toString());
		            cstmt.registerOutParameter(10, java.sql.Types.VARCHAR);
		            cstmt.registerOutParameter(11, java.sql.Types.VARCHAR);
		            cstmt.execute();
		            String error = cstmt.getString(10);
		            String msg = cstmt.getString(11);
		            if (error != null) {
		                ResultMap.put("ERROR_MSG", error);
		            } else {
		            	if(msg.equalsIgnoreCase("UP")) {
		            		 ResultMap.put("SUCCESS", "মন্তব্য সফল ভাবে আপডেটেড হয়েছে। ");
		            	}
		            	else {
		            		ResultMap.put("SUCCESS", "মন্তব্য সফল ভাবে এন্ট্রি হয়েছে এবং সিরিয়াল নম্বর :"+msg);
		            	}
		            }
		               
		        } catch (SQLException e) {
		            ResultMap.put("ERROR_MSG", e.getMessage().toString());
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
		    public Map<String, String> FetchNothiActivities(Map DataMap) {
		        ResultMap.put("ERROR_MSG", "");
		        
		        String sql="select NOTHI_NO,ARTICLE_DATE,ARTICLE_SL,dept_code  ,branch_code  ,SUBJECT,ARTICLE_NO,ATRICLE_TYPE from table(pkg_it.fn_fetch_nothi_activities(?,?,?))";
		       
		        Connection con = dataSourceInf.OpenConnection();
		        PreparedStatement cstmt = null;
		        ResultSet rs=null;
		        try {
		            cstmt = con.prepareStatement(sql);
		            cstmt.setString(1, DataMap.get("File").toString());
		            cstmt.setString(2, DataMap.get("Date").toString());
		            cstmt.setString(3, DataMap.get("SL").toString());
		           
		            rs = cstmt.executeQuery();
		            if(rs.next()) {
		                ResultSetMetaData rsmd = rs.getMetaData();
		                for (int i = 1; i <= rsmd.getColumnCount(); i++) {
		                    try {
		                        Object value = rs.getObject(i);
		                        if(value == null) {
		                            value = "N/A";
		                        }
		                        ResultMap.put(rsmd.getColumnName(i),
		                                StringUtils.isBlank(value.toString()) ? "" : value.toString());
		                    } catch (Exception e) {
		                        //System.out.println(rsmd.getColumnName(i) + "--" + e.getMessage());
		                    }
		                }
		            }
		            else {
		                ResultMap.put("ERROR_MSG", "Nothi not Found!");
		                }
		        }
		        catch(Exception e) {
		            e.printStackTrace();
		        }               
		        finally {
		            try {
		                con.close();
		                cstmt.close();
		                //rs.close();
		            } catch (SQLException e) {
		                e.printStackTrace();
		            }
		        }
		        System.out.println(ResultMap);
		        return ResultMap;
		    }
		    public Map<String, String> GetFileList(Map DataMap) throws Exception {
		        ResultMap.put("ERROR_MSG", "");
		        
		       
		        String sql = "select rtrim(xmlagg(xmlelement(e, nothi_description_ban || ':' || NOTHI_NO, '@').extract('//text()') order by NOTHI_NO) .getclobval(),'@') NOTHI_LIST\r\n" +
		        " from (select e.nothi_description_ban,e.NOTHI_NO from NOTHI_DETAILLS e  where branch  =? and dept_code =? ) ORDER BY NOTHI_NO\r\n";
		        Connection con = dataSourceInf.OpenConnection();
		        ResultSet rs = null;
		        PreparedStatement stmt = null;
		        try {
		            stmt = con.prepareStatement(sql);
		            stmt.setString(1, DataMap.get("LoggedBranch").toString());
		            stmt.setString(2, DataMap.get("LoggedDept").toString());
		            rs = stmt.executeQuery();

		            if (rs.next()) {
		                Clob clob = rs.getClob("NOTHI_LIST");
		                Reader r = clob.getCharacterStream();
		                StringBuffer buffer = new StringBuffer();
		                int ch;
		                while ((ch = r.read()) != -1) {
		                    buffer.append("" + (char) ch);
		                }
		                ResultMap.put("NOTHI_LIST", buffer.toString());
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
		        return ResultMap;
		    }
		    
		    public Map<String, String> GetRegisterList(Map DataMap) throws Exception {
		        ResultMap.put("ERROR_MSG", "");
		        
		       
		        String sql = "select rtrim(xmlagg(xmlelement(e, REGISTER_DESCRIPTION_BAN|| ':' || REGISTER_NO, '@').extract('//text()') order by REGISTER_NO) .getclobval(),'@') NOTHI_LIST\r\n" +
		        " from (select e.REGISTER_DESCRIPTION_BAN,e.REGISTER_NO from register_detaills e  where branch  =? and dept_code =? ) ORDER BY REGISTER_NO\r\n";
		        Connection con = dataSourceInf.OpenConnection();
		        ResultSet rs = null;
		        PreparedStatement stmt = null;
		        try {
		            stmt = con.prepareStatement(sql);
		            stmt.setString(1, DataMap.get("LoggedBranch").toString());
		            stmt.setString(2, DataMap.get("LoggedDept").toString());
		            rs = stmt.executeQuery();

		            if (rs.next()) {
		                Clob clob = rs.getClob("NOTHI_LIST");
		                Reader r = clob.getCharacterStream();
		                StringBuffer buffer = new StringBuffer();
		                int ch;
		                while ((ch = r.read()) != -1) {
		                    buffer.append("" + (char) ch);
		                }
		                ResultMap.put("NOTHI_LIST", buffer.toString());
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
		        return ResultMap;
		    }
		    public Map<String, String> SubmitRegisterActivities(Map DataMap) {
		        
		        Connection con = null;
		        CallableStatement cstmt = null;
		        ResultSet rs = null;
		        ResultMap.put("ERROR_MSG", "");
		        try {
		            con = dataSourceInf.OpenConnection();
		            cstmt = con.prepareCall("CALL pkg_it.sp_register_entry(?,?,?, ?,?,?, ?)");
		            cstmt.setString(1, DataMap.get("File").toString());
		            cstmt.setString(2, DataMap.get("Date").toString());
		            cstmt.setString(3, DataMap.get("SL").toString());
		            cstmt.setString(4, DataMap.get("Subject").toString());
		            cstmt.setString(5, DataMap.get("User_Id").toString());
		            cstmt.registerOutParameter(6, java.sql.Types.VARCHAR);
		            cstmt.registerOutParameter(7, java.sql.Types.VARCHAR);
		            cstmt.execute();
		            String error = cstmt.getString(6);
		            String msg = cstmt.getString(7);
		            if (error != null) {
		                ResultMap.put("ERROR_MSG", error);
		            } else
		                ResultMap.put("SUCCESS", msg);
		        } catch (SQLException e) {
		            ResultMap.put("ERROR_MSG", e.getMessage().toString());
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
		    public Map<String, String> FetchRegisterActivities(Map DataMap) {
		        ResultMap.put("ERROR_MSG", "");
		        
		        String sql="select REGISTER_NO, ARTICLE_DATE, ARTICLE_SL, ARTICLE_DETAILS from table(pkg_it.fn_fetch_register_activities(?,?,?))";
		       
		        Connection con = dataSourceInf.OpenConnection();
		        PreparedStatement cstmt = null;
		        ResultSet rs=null;
		        try {
		            cstmt = con.prepareStatement(sql);
		            cstmt.setString(1, DataMap.get("File").toString());
		            cstmt.setString(2, DataMap.get("Date").toString());
		            cstmt.setString(3, DataMap.get("SL").toString());
		           
		            rs = cstmt.executeQuery();
		            if(rs.next()) {
		                ResultSetMetaData rsmd = rs.getMetaData();
		                for (int i = 1; i <= rsmd.getColumnCount(); i++) {
		                    try {
		                        Object value = rs.getObject(i);
		                        if(value == null) {
		                            value = "N/A";
		                        }
		                        ResultMap.put(rsmd.getColumnName(i),
		                                StringUtils.isBlank(value.toString()) ? "" : value.toString());
		                    } catch (Exception e) {
		                        //System.out.println(rsmd.getColumnName(i) + "--" + e.getMessage());
		                    }
		                }
		            }
		            else {
		                ResultMap.put("ERROR_MSG", "Register not Found!");
		                }
		        }
		        catch(Exception e) {
		            e.printStackTrace();
		        }               
		        finally {
		            try {
		                con.close();
		                cstmt.close();
		                //rs.close();
		            } catch (SQLException e) {
		                e.printStackTrace();
		            }
		        }
		        System.out.println(ResultMap);
		        return ResultMap;
		    }
		    
		    
			//////Nothi
			
			public Map<String, String> FetchPendingNothies(Map DataMap) throws IOException {
				Map<String, String> ResultMap = new HashMap<String, String>();
				
				//System.out.println(DataMap);
				ResultMap.put("ERROR_MSG", "");
						
				Connection con = dataSourceInf.OpenConnection();
				ResultSet rs = null;
				PreparedStatement stmt = null;
				String type = DataMap.get("Type").toString();
				try {
					String sql="";
					if(type.equals("pending")) {
					 sql="select rtrim(xmlagg(xmlelement(product, a.article_date || '@@' || a.nothi_no || '@@' || d.nothi_description_ban || '@@' || a.article_no || '@@' || a.subject || '@@' || a.article_sl || '##').extract('//text()') order by a.article_date,a.article_sl).extract('//text()').getclobval())nothi_list from nothi_activities a join nothi_detaills d on a.nothi_no=d.nothi_no  where d.branch=? and d.dept_code=?  and approve_by is null and approve_on is null";

					}else if(type.equals("approved")) {
						 sql="select rtrim(xmlagg(xmlelement(product, a.article_date || '@@' || a.nothi_no || '@@' || d.nothi_description_ban || '@@' || a.article_no || '@@' || a.subject || '@@' || a.article_sl || '##').extract('//text()') order by a.article_date,a.article_sl).extract('//text()').getclobval())nothi_list from nothi_activities a join nothi_detaills d on a.nothi_no=d.nothi_no  where d.branch=? and d.dept_code=?  and approve_by is not null and approve_on is not null";
					}else
					{
						sql="select rtrim(xmlagg(xmlelement(product, a.article_date || '@@' || a.nothi_no || '@@' || d.nothi_description_ban || '@@' || a.article_no || '@@' || a.subject || '@@' || a.article_sl || '##').extract('//text()') order by a.article_date,a.article_sl).extract('//text()').getclobval())nothi_list from nothi_activities a join nothi_detaills d on a.nothi_no=d.nothi_no  where d.branch=? and d.dept_code=?";
					}
					stmt = con.prepareStatement(sql);
						stmt.setString(1, DataMap.get("BranchCode").toString());
						stmt.setInt(2, Integer.parseInt(DataMap.get("UserDept").toString()));
					rs = stmt.executeQuery();
					//System.out.println(rs);
					if (rs.next()) {
						Clob clob = rs.getClob("nothi_list");
						Reader r = clob.getCharacterStream();
						StringBuffer buffer = new StringBuffer();
						int ch;
						while ((ch = r.read()) != -1) {
							buffer.append("" + (char) ch);
						}
						ResultMap.put("NOTHI_LIST", buffer.toString());
					}
				}catch(NullPointerException e) {
					ResultMap.put("ERROR_MSG", "No Data Found");
				}
				catch (SQLException e) {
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
			
			public Map<String, String> FetchRegisterList(Map DataMap) throws IOException {
				Map<String, String> ResultMap = new HashMap<String, String>();
				
				//System.out.println(DataMap);
				ResultMap.put("ERROR_MSG", "");
						
				Connection con = dataSourceInf.OpenConnection();
				ResultSet rs = null;
				PreparedStatement stmt = null;
				String type = DataMap.get("Type").toString();
				try {
					String sql="";
					       sql="select rtrim(xmlagg(xmlelement(product, a.REGISTER_NO || '@@' || a.REGISTER_DESCRIPTION_BAN || '@@' || REGISTER_DESCRIPTION_ENG ||'##').extract('//text()') order by a.REGISTER_NO).extract('//text()')  .getclobval()) nothi_list  from register_detaills a where a.branch = ?  and a.dept_code = ?\r\n" ;
					stmt = con.prepareStatement(sql);
						stmt.setString(1, DataMap.get("BranchCode").toString());
						stmt.setInt(2, Integer.parseInt(DataMap.get("UserDept").toString()));
					rs = stmt.executeQuery();
					//System.out.println(rs);
					if (rs.next()) {
						Clob clob = rs.getClob("nothi_list");
						Reader r = clob.getCharacterStream();
						StringBuffer buffer = new StringBuffer();
						int ch;
						while ((ch = r.read()) != -1) {
							buffer.append("" + (char) ch);
						}
						ResultMap.put("NOTHI_LIST", buffer.toString());
					}
				}catch(NullPointerException e) {
					ResultMap.put("ERROR_MSG", "No Data Found");
				}
				catch (SQLException e) {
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
				
			
			public Map<String, String> FetchNothiInfo(Map DataMap) throws IOException {
				Map<String, String> ResultMap = new HashMap<String, String>();
				//System.out.println(DataMap);
				
				ResultMap.put("ERROR_MSG", "");
				
				
				String sql = "select rtrim(xmlagg(xmlelement(product, a.nothi_no || '@@' || d.nothi_description_ban || '@@' || a.article_no || '@@' || a.subject || '@@' || a.atricle_type || '@@' || a.comments || '##').extract('//text()') order by a.article_date,a.article_sl).extract('//text()').getclobval())nothi_list from nothi_activities a join nothi_detaills d on a.nothi_no=d.nothi_no  where d.branch=? and d.dept_code=? and a.nothi_no=? and a.article_date=? and a.article_sl=?";
				
				Connection con = dataSourceInf.OpenConnection();
				ResultSet rs = null;
				PreparedStatement stmt = null;
				try {
					stmt = con.prepareStatement(sql);
					stmt.setString(1, DataMap.get("BranchCode").toString());
					stmt.setInt(2, Integer.parseInt(DataMap.get("UserDept").toString()));
					stmt.setString(3, DataMap.get("nothi_no").toString());
					stmt.setString(4, DataMap.get("article_date").toString());
					stmt.setString(5, DataMap.get("article_sl").toString());
					rs = stmt.executeQuery();
					//System.out.println(rs);
					if (rs.next()) {
						Clob clob = rs.getClob("nothi_list");
						Reader r = clob.getCharacterStream();
						StringBuffer buffer = new StringBuffer();
						int ch;
						while ((ch = r.read()) != -1) {
							buffer.append("" + (char) ch);
						}
						ResultMap.put("NOTHI_LIST", buffer.toString());
					}
				}catch(NullPointerException e) {
					ResultMap.put("ERROR_MSG", "No Data Found");
				}  catch (SQLException e) {
					ResultMap.put("ERROR_MSG", e.getMessage().toString());
					e.printStackTrace();
				} finally {
					try {
						con.close();
						stmt.close();
						rs.close();
					}catch (SQLException e) {
						e.printStackTrace();
					}
				}
				//System.out.println(ResultMap);
				return ResultMap;
			}
			
			
			/// Nothi Approved
			public Map<String, String> NothiApproved(Map DataMap) {
				ResultMap.put("ERROR_MSG", "");
				//System.out.println(DataMap);
				
				
				Connection con = null;
				PreparedStatement  stmt=null;
				
				try {
					//ApplicationLog.LMSLoging(DataMap,"Disburse");
					con = dataSourceInf.OpenConnection();
					String sql="Update nothi_activities set approve_by=?, approve_on=sysdate, comments=? where nothi_no=? and article_date=? and article_sl=?";
					stmt = con.prepareStatement(sql);
					
					stmt.setString(1, DataMap.get("User_ID").toString());
					stmt.setString(2, DataMap.get("comment").toString());
					stmt.setString(3, DataMap.get("nothi_no").toString());
					stmt.setString(4, DataMap.get("article_date").toString());
					stmt.setInt(5, Integer.parseInt(DataMap.get("article_sl").toString()));
								

					stmt.executeUpdate();

					ResultMap.put("SUCCESS", "Status Updated Successfully");
					con.close();
				} catch (SQLException e) {
					e.printStackTrace();
				} finally {
					try {
						con.close();
						stmt.close();
					} catch (SQLException e) {
						e.printStackTrace();
					}
				}
				//System.out.println(ResultMap);
				return ResultMap;
			}
			
			/// Nothi Pending
				public Map<String, String> NothiPending(Map DataMap) {
					ResultMap.put("ERROR_MSG", "");
					//System.out.println(DataMap);
					
					
					Connection con = null;
					PreparedStatement  stmt=null;
					
					try {
						//ApplicationLog.LMSLoging(DataMap,"Disburse");
						con = dataSourceInf.OpenConnection();
						String sql="Update nothi_activities set approve_by='', approve_on='', comments=? where nothi_no=? and article_date=? and article_sl=?";
						stmt = con.prepareStatement(sql);
						
						//stmt.setString(1, DataMap.get("User_ID").toString());
						stmt.setString(1, DataMap.get("comment").toString());
						stmt.setString(2, DataMap.get("nothi_no").toString());
						stmt.setString(3, DataMap.get("article_date").toString());
						stmt.setInt(4, Integer.parseInt(DataMap.get("article_sl").toString()));
									

						stmt.executeUpdate();

						ResultMap.put("SUCCESS", "Status Updated Successfully");
						con.close();
					} catch (SQLException e) {
						e.printStackTrace();
					} finally {
						try {
							con.close();
							stmt.close();
						} catch (SQLException e) {
							e.printStackTrace();
						}
					}
					//System.out.println(ResultMap);
					return ResultMap;
				}

}
