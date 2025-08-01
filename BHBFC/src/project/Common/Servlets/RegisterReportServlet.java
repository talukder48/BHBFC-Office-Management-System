package project.Common.Servlets;

import java.io.File;
import java.io.IOException;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.HashMap;
import java.util.Map;

import javax.servlet.ServletContext;
import javax.servlet.ServletException;
import javax.servlet.ServletOutputStream;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import net.sf.jasperreports.engine.JasperRunManager;
import project.Common.Infos.CommonInfo;
import project.Common.Interface.DataSourceInf;
import project.Common.Service.DataSourceInfImp;
import project.Utilities.DBUtils;
import project.Utilities.ProjectUtils;
import project.validators.PRMSValidator;

/**
 * Servlet implementation class RegisterReportServlet
 */
@WebServlet("/RegisterReportServlet")
public class RegisterReportServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	Connection con = null;
	DataSourceInf dataSourceInf=new DataSourceInfImp();
	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public RegisterReportServlet() {
		super();
		// TODO Auto-generated constructor stub
	}

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		
		
		Map<String, Object> parameter = new HashMap<String, Object>();
		String ReportType = request.getParameter("ReportType");
		String BranchCode = request.getParameter("BranchCode");
		String report_path = GetReportPath(ReportType);
		String ProjectPath = ProjectUtils.GetProjectPath();

		Map<String, String> brn_info = new HashMap<String, String>();
		brn_info.put("branch_code", BranchCode);
		PRMSValidator branValidator = new PRMSValidator();
		try {
			brn_info = branValidator.BranchKeyPress(brn_info);
			parameter.put("BRANCH_NAME", brn_info.get("BRN_NAME"));
			parameter.put("BRANCH_ADDRESS", brn_info.get("BRN_ADDRESS"));
		} catch (Exception e1) {
			e1.printStackTrace();
		}
		parameter.put("LOGO_PATH", ProjectPath + CommonInfo._LOGO_PATH);
		parameter.put("M_LOGO", ProjectPath + CommonInfo._LOGO_PATH3);
		parameter.put("SUBREPORT_DIR", ProjectPath + CommonInfo._REPORT_DIR_IT);		
		parameter.put("P_BRANCH", BranchCode);
		 if (ReportType.equals("NothiWiseDashBoard")) {
			    
				parameter.put("p_FromDate", request.getParameter("FromDate"));
				parameter.put("p_ToDate", request.getParameter("ToDate"));
				parameter.put("p_DeptCode", request.getParameter("DeptCode"));
				
		}
		 else {
			    parameter.put("p_FromDate", request.getParameter("FromDate"));
				parameter.put("p_ToDate", request.getParameter("ToDate"));
		 }

		try {
			File file = new File(ProjectPath + report_path);
			con = dataSourceInf.OpenConnection();
			byte[] bytes = JasperRunManager.runReportToPdf(file.getCanonicalPath(), parameter, con);

			response.setContentType("application/pdf");
			response.setContentLength(bytes.length);
			ServletOutputStream outputStream = response.getOutputStream();
			outputStream.write(bytes, 0, bytes.length);
			outputStream.flush();
			outputStream.close();
		} catch (Exception e) {
			e.printStackTrace();
		} 
		dataSourceInf.CloseConnection(con);
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

	private String GetReportPath(String ReportType) {
		String ReportPath = "";
		if (ReportType.equals("NothiWiseDashBoard")) {
			ReportPath = CommonInfo._REPORT_DIR_IT + "NothiWiseDashBoard.jasper";
		}
		else {
			ReportPath = CommonInfo._REPORT_DIR_IT + "DashBoard.jasper";
		}

		return ReportPath;
	}

}
