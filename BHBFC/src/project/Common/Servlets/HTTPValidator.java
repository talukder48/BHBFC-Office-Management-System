/***************************************************************
* Payroll Management System for BHBFC						   *
* @author   Md. Rubel Talukder & Mosharraf Hossain Talukder	   *
* @division ICT Operation									   *
* @version  1.0												   *
* @date     Feb 10, 2019 									   *
****************************************************************/
package project.Common.Servlets;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileNotFoundException;
import java.io.FileReader;
import java.io.FileWriter;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.PrintWriter;
import java.net.InetAddress;
import java.net.NetworkInterface;
import java.util.HashMap;
import java.util.Map;
import java.util.Properties;
import java.util.Scanner;
import java.util.Set;
import java.util.Date;
import java.util.Enumeration;
import java.text.SimpleDateFormat;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import com.google.gson.Gson;

import project.Common.Interface.DataSourceInf;
import project.Common.Service.DataSourceInfImp;
import project.Delegators.CommonFacade;
import project.Utilities.ProjectUtils;


/**
 * Servlet implementation class HTTPValidator
 */
@WebServlet("/HTTPValidator")
public class HTTPValidator extends HttpServlet {
	private static final long serialVersionUID = 1L;
	DataSourceInf dataSourceInf=new DataSourceInfImp();

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public HTTPValidator() {
		super();
		// TODO Auto-generated constructor stub
	}

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */

	public String getARPTable(String cmd) throws IOException {
        Scanner s = new Scanner(Runtime.getRuntime().exec(cmd).getInputStream()).useDelimiter("\\A");
             return s.hasNext() ? s.next() : "";
 }
	
	protected void doTrace(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		System.out.println(request.getRemoteAddr());
		InetAddress address = InetAddress.getByName(request.getRemoteAddr());
		System.out.println(address.getHostName());		
		final String ARP_GET_IP_HW = "arp -a";
		System.out.println(getARPTable(ARP_GET_IP_HW ));			
		Enumeration<NetworkInterface> networkInterfaces = NetworkInterface.getNetworkInterfaces();
		while (networkInterfaces.hasMoreElements()) {
		    NetworkInterface ni = networkInterfaces.nextElement();
		    byte[] hardwareAddress = ni.getHardwareAddress();
		    if (hardwareAddress != null) {
		        String[] hexadecimalFormat = new String[hardwareAddress.length];
		        for (int i = 0; i < hardwareAddress.length; i++) {
		            hexadecimalFormat[i] = String.format("%02X", hardwareAddress[i]);
		        }
		        System.out.println(String.join("-", hexadecimalFormat));
		    }
		}
		
		
	}
		
	
	
	@SuppressWarnings("unchecked")
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		//doTrace(request,response);
		
		
		String Data = request.getParameter("data");
		String ProjectPath=ProjectUtils.GetProjectPath();
		Map<String, String> inmap = new HashMap<String, String>();
		Map<String, String> outmap = new HashMap<String, String>();
		String GsonString = "";
		try {
			inmap = ProjectUtils.DataTokenizer(Data);
			
			inmap.put("ProjectPath", ProjectPath);
			outmap = CommonFacade.SessionFacade(inmap);
			if (inmap.get("Method").equals("LoginMethod")) {				
				HttpSession sessionParam = request.getSession();
				sessionParam.setAttribute("User_Id", inmap.get("user"));
				sessionParam.setAttribute("USER_NAME ", outmap.get("USER_NAME"));
				sessionParam.setAttribute("BranchCode", outmap.get("USER_BRANCH"));
				sessionParam.setAttribute("UserDept", outmap.get("DEPT_CODE"));	
				sessionParam.setAttribute("UserDeptName", outmap.get("DEPT_NAME"));
				sessionParam.setAttribute("CheckRole", outmap.get("CHECK_ROLE"));
				sessionParam.setAttribute("AuthRole", outmap.get("AUTH_ROLE"));				
				sessionParam.setMaxInactiveInterval(24*60* 60);
				System.out.println(outmap);
				
				SimpleDateFormat sdf = new SimpleDateFormat("E, dd MMM yyyy HH:mm:ss z");
				String date = sdf.format(new Date());
				sessionParam.setAttribute("LogOnTime", "");
				sessionParam.setAttribute("LogOnDate", date);
				sessionParam.setAttribute("USER_ROLE", outmap.get("USER_ROLE"));
				sessionParam.setAttribute("BRN_NAME", outmap.get("BRN_NAME"));

				
			} else if (inmap.get("Method").equals("LogOut")) {	
				HttpSession sessionParam = request.getSession();
				sessionParam.invalidate();
			}
		}
		catch (Exception e) {
			outmap.put("ERROR_MSG", "Please fill up all the fields!");
		}
		
		Gson gsonObj = new Gson();
		GsonString = gsonObj.toJson(outmap);
		
		PrintWriter out = response.getWriter();
		out.println(GsonString);
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doPost(HttpServletRequest request,
			HttpServletResponse response) throws ServletException, IOException {
			doGet(request, response);
			//API.CallAPI();
	}
}
