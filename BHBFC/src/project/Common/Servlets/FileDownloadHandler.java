package project.Common.Servlets;

import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.io.ObjectInputStream;
import java.net.URLEncoder;
import java.nio.file.Files;
import java.sql.Blob;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.ServletOutputStream;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import project.Common.Interface.DataSourceInf;
import project.Common.Service.DataSourceInfImp;
import project.Utilities.DBUtils;

/**
 * Servlet implementation class FileDownloadHandler
 */
@WebServlet("/FileDownloadHandler")
public class FileDownloadHandler extends HttpServlet {
	private static final long serialVersionUID = 1L;
	DataSourceInf dataSourceInf=new DataSourceInfImp();
	Connection con = null;  
    /**
     * @see HttpServlet#HttpServlet()
     */
    public FileDownloadHandler() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		con = dataSourceInf.OpenConnection();
		ResultSet result = null;
		PreparedStatement stmt = null;
		String fileName=null;
		String ext=null;
		byte[] bytes = null;
		String sql = " select k.order_number,k.file_name,k.file_doc from office_order  k where k.order_date=? and k.order_sl=?";
		try {
			stmt = con.prepareStatement(sql);
			stmt.setString(1, request.getParameter("OrderDate"));
			stmt.setString(2, request.getParameter("OrderSerial"));
			result = stmt.executeQuery();
			
			if (result.next()) {
				Blob blob = result.getBlob(3);
				bytes = blob.getBytes(1L, (int) blob.length());
				fileName=result.getString("file_name");
				System.out.println(fileName);
				int i = fileName.lastIndexOf('.');
				if (i >= 0) {
					ext = fileName.substring(i+1);
				}
				System.out.println(ext);
			} 
			
			
		}
		catch (Exception e) {

		} 
		dataSourceInf.CloseConnection(con);
		if(ext.matches("pdf")) {
		response.setContentType("application/pdf");
		}
		else if(ext.matches("jpg") ||ext.matches("jpeg") ||ext.matches("png")) {
			response.setContentType("image/jpeg");
		}
		else
		{
			response.setContentType("octet/stream");
		}
		response.setContentLength(bytes.length);
		ServletOutputStream outputStream = response.getOutputStream();
		outputStream.write(bytes, 0, bytes.length);
		outputStream.flush();
		outputStream.close();

	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
