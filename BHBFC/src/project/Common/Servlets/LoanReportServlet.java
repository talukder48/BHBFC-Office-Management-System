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

import project.Common.Infos.CommonInfo;
import project.Common.Interface.DataSourceInf;
import project.Common.Service.DataSourceInfImp;
import project.Utilities.DBUtils;
import project.Utilities.ProjectUtils;
import project.validators.PRMSValidator;
import net.sf.jasperreports.engine.JasperRunManager;

/**
 * Servlet implementation class LoanReportServlet
 */
@WebServlet("/LoanReportServlet")
public class LoanReportServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	Connection con = null;
	DataSourceInf dataSourceInf=new DataSourceInfImp();
	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public LoanReportServlet() {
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
		String LoggedBranch = request.getParameter("loggedBranch");
		String branchCode = request.getParameter("BranchCode");
		parameter.put("p_branch", branchCode);
		String report_path = GetReportPath(ReportType);
		String ProjectPath = ProjectUtils.GetProjectPath();

		Map<String, String> brn_info = new HashMap<String, String>();
		brn_info.put("branch_code", LoggedBranch);
		PRMSValidator branValidator = new PRMSValidator();
		try {
			brn_info = branValidator.BranchKeyPress(brn_info);
			parameter.put("BRANCH_NAME", brn_info.get("BRN_NAME"));
			parameter.put("BRANCH_ADDRESS", brn_info.get("BRN_ADDRESS"));
		} catch (Exception e1) {
			e1.printStackTrace();
		}
		
		if (ReportType.equalsIgnoreCase("pfContributionDetails") ||ReportType.equalsIgnoreCase("pfSummaryReport")  ) {
			parameter.put("p_empId", request.getParameter("EmployeeId"));
			parameter.put("p_FinYear", request.getParameter("FinYear"));
						
		} else if (ReportType.equalsIgnoreCase("ELMSDisburseData") || ReportType.equalsIgnoreCase("ELMSRepaymentData")
				|| ReportType.equalsIgnoreCase("ELMSVoucherData")) {
			parameter.put("AdvType", request.getParameter("AdvType"));
			parameter.put("FromDate", request.getParameter("FromDate"));
			parameter.put("ToDate", request.getParameter("ToDate"));
		}

		parameter.put("LOGO_PATH", ProjectPath + CommonInfo._LOGO_PATH);
		parameter.put("M_LOGO", ProjectPath + CommonInfo._LOGO_PATH_2);
		parameter.put("SUBREPORT_DIR", ProjectPath + CommonInfo._REPORT_DIR_ELMS);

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
	private String GetReportPath(String ReportType) {
		String ReportPath = "";
		if (ReportType.equalsIgnoreCase("pfContributionDetails")) {
			ReportPath = CommonInfo._REPORT_DIR_ELMS + "pf_statement_new.jasper";

		} else if (ReportType.equalsIgnoreCase("pfSummaryReport")) {
			ReportPath = CommonInfo._REPORT_DIR_PRMS + "pf_summaryReport.jasper";
		} else if (ReportType.equalsIgnoreCase("ELMSDisburseData")) {
			ReportPath = CommonInfo._REPORT_DIR_ELMS + "elms_disburse.jasper";

		} else if (ReportType.equalsIgnoreCase("ELMSRepaymentData")) {
			ReportPath = CommonInfo._REPORT_DIR_ELMS + "elms_repayment.jasper";

		} else if (ReportType.equalsIgnoreCase("ELMSVoucherData")) {
			ReportPath = CommonInfo._REPORT_DIR_ELMS + "elms_voucher_new.jasper";
		} else {
			ReportPath = CommonInfo._REPORT_DIR_ELMS + "LoanStatement.jasper";
		}
		return ReportPath;

	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		doGet(request, response);
	}
}
