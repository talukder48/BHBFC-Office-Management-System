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
 * Servlet implementation class InventoryReportServlet
 */
@WebServlet("/InventoryReportServlet")
public class InventoryReportServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;
	DataSourceInf dataSourceInf=new DataSourceInfImp();
	Connection con = null;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public InventoryReportServlet() {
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
		//String Branchcode = request.getParameter("BranchCode");
		String ReportType = request.getParameter("ReportType");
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
		con = dataSourceInf.OpenConnection();
		parameter.put("LOGO_PATH", ProjectPath + CommonInfo._LOGO_PATH);
		parameter.put("M_LOGO", ProjectPath + CommonInfo._LOGO_PATH_2);
		parameter.put("SUBREPORT_DIR", ProjectPath + CommonInfo._REPORT_DIR_PN);

	    if (ReportType.equals("PurchaseList") || ReportType.equals("DisburseList")) {
           String date = request.getParameter("PurchaseDate");
           String sl= request.getParameter("PurchaseSL");
            parameter.put("p_BranchCode", LoggedBranch);
            parameter.put("p_date", date);
            parameter.put("p_sl", sl);
            
        }
	    else if (ReportType.equals("ProductRegister")) {
	    	String code = request.getParameter("ProductCode");
	    	String FiYear = request.getParameter("FiYear");
	            parameter.put("p_BranchCode", LoggedBranch);
	            parameter.put("p_code",code );
	            parameter.put("P_FinYear", FiYear);
	            
	           
	        }
	    else if (ReportType.equals("DisbursedOffice")) {
	    	String from_date = request.getParameter("FromDate");
		    String to_date = request.getParameter("ToDate");
		   String brn = request.getParameter("DisbursedBranch");
		   String dept = request.getParameter("DisbursedDept");
		   System.out.println(brn + " " + dept);
	    	parameter.put("p_BranchCode",brn );
            parameter.put("p_dept", dept );
            parameter.put("p_start_date",from_date);
            parameter.put("p_end_date",  to_date);
            }
	    
	    else if (ReportType.equals("PurchaseDetails")||ReportType.equals("DisburseDetails")) {
	    	String from_date = request.getParameter("FromDate");
	    String to_date = request.getParameter("ToDate");
	            parameter.put("p_start_date", from_date);
	            parameter.put("p_end_date",  to_date);
	            }
	    
	    
	    
	    else if (ReportType.equals("StockRegister")) {
            parameter.put("p_BranchCode", LoggedBranch);
            parameter.put("p_category", request.getParameter("category"));
           
        }
	
		System.out.println(ReportType);

		String report_path = GetReportPath(ReportType);
		try {
			File file = new File(ProjectPath + report_path);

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
		if (ReportType.equals("PurchaseList")) {
			ReportPath = CommonInfo._REPORT_DIR_INVENTORY + "in_purchase.jasper";
		}
		else if (ReportType.equals("DisburseList")) {
			ReportPath = CommonInfo._REPORT_DIR_INVENTORY + "in_disburse.jasper";
		}
		else if (ReportType.equals("ProductRegister")) {
			ReportPath = CommonInfo._REPORT_DIR_INVENTORY + "product_statement.jasper";
		}
		else if (ReportType.equals("StockRegister")) {
			ReportPath = CommonInfo._REPORT_DIR_INVENTORY + "product_view.jasper";
		}
		else if (ReportType.equals("PurchaseDetails")) {
			ReportPath = CommonInfo._REPORT_DIR_INVENTORY + "purchase_details.jasper";
		}
		else if (ReportType.equals("DisburseDetails")) {
			ReportPath = CommonInfo._REPORT_DIR_INVENTORY + "disburse_list.jasper";
		}
		else if (ReportType.equals("DisbursedOffice")) {
			ReportPath = CommonInfo._REPORT_DIR_INVENTORY + "disbursed_office.jasper";
		}
		return ReportPath;
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		doGet(request, response);
	}

}
