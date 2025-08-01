package project.Common.Servlets;

import java.io.File;
import java.io.IOException;
import java.sql.CallableStatement;
import java.sql.Connection;
import java.util.HashMap;
import java.util.Map;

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
import project.Common.Service.FetchDataImp;
import project.Utilities.ProjectUtils;
import project.query.utils.QueryData;
import project.validators.PRMSValidator;

/**
 * Servlet implementation class CFSServlet
 */
@WebServlet("/CFSServlet")
public class CFSServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	Connection con = null;
	DataSourceInf dataSourceInf = new DataSourceInfImp();
	QueryData querydata = new QueryData();

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public CFSServlet() {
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
		String LoggedBranch = request.getParameter("loggedBranch");
		String Branchcode = request.getParameter("BranchCode");
		String ReportType = request.getParameter("ReportType");
		String ProjectPath = ProjectUtils.GetProjectPath();
		Map<String, String> DateSlab = new HashMap<String, String>();
		Map<String, String> brn_info = new HashMap<String, String>();
		brn_info.put("branch_code", Branchcode);
		PRMSValidator branValidator = new PRMSValidator();
		try {
			brn_info = branValidator.BranchKeyPress(brn_info);
			parameter.put("BRANCH_NAME", brn_info.get("BRN_NAME"));
			parameter.put("BRANCH_ADDRESS", brn_info.get("BRN_ADDRESS"));
		} catch (Exception e1) {
			e1.printStackTrace();
		}
		con = dataSourceInf.OpenConnection();
		parameter.put("LOGO_PATH", ProjectPath + CommonInfo._LOGO_PATH);
		parameter.put("M_LOGO", ProjectPath + CommonInfo._LOGO_PATH_2);
		parameter.put("SUBREPORT_DIR", ProjectPath + CommonInfo._REPORT_DIR_PN);
		if (ReportType.equalsIgnoreCase("ReportType")) {

		} else if (ReportType.equalsIgnoreCase("LoanAndInvestmentACStatement")) {
			String LoanAc = request.getParameter("LoanCodeNo");
			ReportType = querydata.GetProductNature(Branchcode, LoanAc);
			parameter.put("p_BranchCode", Branchcode);
			parameter.put("p_LoanAC", LoanAc);
			parameter.put("p_from_date", request.getParameter("FromDate"));
			parameter.put("p_to_date", request.getParameter("ToDate"));
			
		} else if (ReportType.equalsIgnoreCase("LoanAndInvestmentACStatementFromList")) {
			String LoanAc = request.getParameter("LoanCodeNo");
			ReportType = querydata.GetProductNature(Branchcode, LoanAc);
			DateSlab = querydata.GetCurrentFinYearDate();
			parameter.put("p_BranchCode", Branchcode);
			parameter.put("p_LoanAC", LoanAc);
			parameter.put("p_from_date", DateSlab.get("START_DATE"));
			parameter.put("p_to_date", DateSlab.get("END_DATE"));
		}

		else if (ReportType.equalsIgnoreCase("CFSLoanLedgerSummary")) {
			
			
			parameter.put("p_BranchCode", Branchcode);
			parameter.put("p_product", request.getParameter("ProductType"));
			parameter.put("p_loanType", request.getParameter("LoanType"));
			parameter.put("P_FinYear", request.getParameter("FinYear"));
		}
		else if (ReportType.equalsIgnoreCase("ClassificationReport")) {
			
			
			parameter.put("p_Branch", Branchcode);
			parameter.put("p_product", request.getParameter("ProductType"));
			parameter.put("p_type", request.getParameter("LoanType"));
			parameter.put("P_FinYear", request.getParameter("FinYear"));
			parameter.put("p_prinType", request.getParameter("PrintType"));
		}
		else if (ReportType.equalsIgnoreCase("MemoCollectionList")) {
			
			String BankCode= request.getParameter("BankCode").equals("0")?"%":request.getParameter("BankCode");
			parameter.put("p_Branch", Branchcode);
			parameter.put("p_product", request.getParameter("ProductType"));
			parameter.put("p_type", request.getParameter("LoanType"));
			parameter.put("p_from_date", request.getParameter("FromDate"));
			parameter.put("p_to_date", request.getParameter("ToDate"));
			parameter.put("p_Bank", BankCode);
		}
else if (ReportType.equalsIgnoreCase("MemoCollectionHO")) {
			
			parameter.put("p_Branch", Branchcode.equals("9999") ? "%" : Branchcode);
			parameter.put("p_from_date", request.getParameter("FromDate"));
			parameter.put("p_to_date", request.getParameter("ToDate"));
			parameter.put("p_Bank", request.getParameter("BankCode"));
			
			}
else if (ReportType.equals("101:PrinInt") || ReportType.equals("102:BalanceBreak") || ReportType.equals("103:ProvisionBreak")
		|| ReportType.equals("104:RecoveryBreak") || ReportType.equals("106:OBSIBreak") || ReportType.equals("107:IntChargeBreak")
		|| ReportType.equals("108:IntIncomeBreak")) {

	parameter.put("p_branch", Branchcode.equals("9999") ? "%" : Branchcode);
	parameter.put("P_fin_year", request.getParameter("FinYear"));
	parameter.put("p_status", request.getParameter("StatusType"));
}
		

		parameter.put("LOGO_PATH", ProjectPath + CommonInfo._LOGO_PATH);
		parameter.put("M_LOGO", ProjectPath + CommonInfo._LOGO_PATH_2);
		parameter.put("SUBREPORT_DIR", ProjectPath + CommonInfo._REPORT_DIR_CFS);

		String report_path = GetReportPath(ReportType);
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

	private String GetReportPath(String ReportType) {
		String ReportPath = "";
		if (ReportType.equalsIgnoreCase("Islamic")) {
			ReportPath = CommonInfo._REPORT_DIR_CFS + "cfc_PersonalLedgerMonzil.jasper";
		} else if (ReportType.equalsIgnoreCase("GeneralEMI")) {
			ReportPath = CommonInfo._REPORT_DIR_CFS + "cfc_PersonalLedgerGeneralEMIl.jasper";
		}

		else if (ReportType.equalsIgnoreCase("CFSLoanLedgerSummary")) {
			ReportPath = CommonInfo._REPORT_DIR_CFS + "CFS_LoanLedgerSummary.jasper";
		}
		else if (ReportType.equalsIgnoreCase("ClassificationReport")) {
			ReportPath = CommonInfo._REPORT_DIR_CFS + "CFS_ClassificationReport.jasper";
		}else if (ReportType.equalsIgnoreCase("MemoCollectionList")) {
			ReportPath = CommonInfo._REPORT_DIR_CFS + "CFS_MemoCollectionList.jasper";
		}else if (ReportType.equalsIgnoreCase("MemoCollectionHO")) {
			ReportPath = CommonInfo._REPORT_DIR_CFS + "CFS_MemoCollectionList_HO.jasper";
		}else if (ReportType.equals("101:PrinInt")) {
			ReportPath = CommonInfo._REPORT_DIR_CFS + "101_RecoveryPrinIntBreakDown.jasper";
		}else if (ReportType.equals("102:BalanceBreak")) {
			ReportPath = CommonInfo._REPORT_DIR_CFS + "102_BalanceBreakDown.jasper";
		}else if (ReportType.equals("103:ProvisionBreak")) {
			ReportPath = CommonInfo._REPORT_DIR_CFS + "103_ProvisionBreakDown.jasper";

		}else if (ReportType.equals("104:RecoveryBreak")) {
			ReportPath = CommonInfo._REPORT_DIR_CFS + "104_RecoveryBreakDown.jasper";
		}else if (ReportType.equals("106:OBSIBreak")) {
			ReportPath = CommonInfo._REPORT_DIR_CFS + "106_OBSIBreakDown.jasper";

		} else if (ReportType.equals("107:IntChargeBreak")) {
			ReportPath = CommonInfo._REPORT_DIR_CFS + "107_IntChgBreakDown.jasper";

		} else if (ReportType.equals("108:IntIncomeBreak")) {
			ReportPath = CommonInfo._REPORT_DIR_CFS + "108_InterestIncome.jasper";

		} 

		return ReportPath;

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

}
