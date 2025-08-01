package project.Common.Servlets;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.io.PrintWriter;
import java.nio.file.Paths;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

import org.apache.commons.fileupload.FileItem;
import org.apache.commons.fileupload.FileUploadException;
import org.apache.commons.fileupload.disk.DiskFileItemFactory;
import org.apache.commons.fileupload.servlet.ServletFileUpload;
import org.apache.commons.io.FilenameUtils;

import project.Common.Interface.DataSourceInf;
import project.Common.Service.DataSourceInfImp;
import project.Utilities.DBUtils;


@WebServlet("/FileUploadServlet")
@MultipartConfig
public class FileUploadServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;     
	DataSourceInf dataSourceInf=new DataSourceInfImp();
    public FileUploadServlet() {
        super();
    }
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

			HttpSession session = request.getSession();
			String BranchCode = (String) session.getAttribute("BranchCode");
			String User_Id = (String) session.getAttribute("User_Id");

			Connection con = null;
			ResultSet resultset = null;
			int serial=1;
				
			con = dataSourceInf.OpenConnection();
			final String path = request.getRemoteAddr();
			if (ServletFileUpload.isMultipartContent(request)) {				
				try {
					
					List<FileItem> multiparts = new ServletFileUpload(new DiskFileItemFactory()).parseRequest(request);
					//System.out.println(multiparts);
					ArrayList<String> arlist = new ArrayList<String>();
					int i=0;
					PreparedStatement pstmt = con.prepareStatement("insert into  office_order (entity_num, subject, order_number, order_date, order_sl,  dept, type, entry_by, entry_on, branch, file_name, file_doc) values (?,?,?,?,?,?,?,?,sysdate,?,?,?)");		 
					for (FileItem item : multiparts) {

						if (!item.isFormField()) {
							String filename = new File(item.getName()).getName();
							InputStream fileContent = item.getInputStream();
							if(arlist.size()<5 || filename=="")
							{
						        PrintWriter writer = response.getWriter();
						        writer.println("<html><script>alert('Please, fill up all input fields!');history.back();</script></html>");
						        writer.flush();  
							}
							else {
							 ///find max serial
							 PreparedStatement _stmt = con.prepareStatement("SELECT nvl(MAX(P.order_sl),0)+1 serial FROM office_order P where  order_date=?");
								_stmt.setString(1, arlist.get(2));
								resultset = _stmt.executeQuery();
								if (resultset.next()) {
									serial = resultset.getInt("serial");
								}
								_stmt.close();
								
								
								
							///insert data 
							 pstmt.setString(1, "1");

							 pstmt.setString(2, arlist.get(0));//subject
							 pstmt.setString(3, arlist.get(1));//order_number
							 pstmt.setString(4, arlist.get(2));//order_date
							 pstmt.setInt(5, serial);//order_sl
							 pstmt.setString(6, arlist.get(3));//dept
							 pstmt.setString(7, arlist.get(4));//type

							 pstmt.setString(8, BranchCode);//entry_by
							 //pstmt.setString(9, sysdate);//entry_on
							 pstmt.setString(9, User_Id);//branch
							 
							 pstmt.setString(10, filename);//file_name
							 pstmt.setBinaryStream(11, fileContent, item.getSize());//file_doc
									pstmt.execute();
							        PrintWriter writer = response.getWriter();
							        writer.println("<html><center>File uploaded successfully!<center></html>");
							        //writer.println("<html><script>alert('File uploaded successfully!');</script></html>");
							        writer.flush();
								}

						}
						else {

/*			                String fieldName = item.getFieldName();
			                String fileName = FilenameUtils.getName(item.getName());
			                InputStream fileContent = item.getInputStream();*/
							if(item.getString().equals("")) {
							//do nothing
							}
							else {
							arlist.add(item.getString());
							}
		
						}
						i=i+1;
					}
					request.setAttribute("message", "File Uploaded Successfully");
					dataSourceInf.CloseConnection(con);
				} catch (Exception ex) {
					request.setAttribute("message", "File Upload Failed due to " + ex);
				}

			}else{
	            request.setAttribute("message", "Sorry this Servlet only handles file upload request");
	        }
	     

	}

}
