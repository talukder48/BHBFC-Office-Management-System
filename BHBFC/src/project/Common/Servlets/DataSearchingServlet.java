package project.Common.Servlets;

import java.io.File;
import java.io.IOException;
import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.ResultSetMetaData;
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

import org.apache.commons.lang.StringUtils;

import project.Common.Infos.CommonInfo;
import project.Common.Interface.DataSourceInf;
import project.Common.Service.DataSourceInfImp;
import project.Utilities.DBUtils;
import project.Utilities.ProjectUtils;
import project.validators.PRMSValidator;
import net.sf.jasperreports.engine.JasperRunManager;

/**
 * Servlet implementation class DataSearchingServlet
 */
@WebServlet("/DataSearchingServlet")
public class DataSearchingServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	Connection con = null;
	DataSourceInf dataSourceInf=new DataSourceInfImp();
	Map<String, Object> ReportList = new HashMap<String, Object>();

	/**
	 * @see HttpServlet#HttpServlet()
	 */

	void SetReportList() {
		ReportList.put("2017-2018", "PersonalLedger15_18");
		ReportList.put("2016-2017", "PersonalLedger15_18");
		ReportList.put("2015-2016", "PersonalLedger15_18");
		ReportList.put("2014-2015", "PersonalLedger13_15");
		ReportList.put("2013-2014", "PersonalLedger13_15");
		ReportList.put("2012-2013", "PersonalLedger12_13");
		ReportList.put("2011-2012", "PersonalLedger11_12");
		ReportList.put("2010-2011", "PersonalLedger01_11");
		ReportList.put("2009-2010", "PersonalLedger01_11");
		ReportList.put("2008-2009", "PersonalLedger01_11");
		ReportList.put("2007-2008", "PersonalLedger01_11");
		ReportList.put("2006-2007", "PersonalLedger01_11");
		ReportList.put("2005-2006", "PersonalLedger01_11");
		ReportList.put("2004-2005", "PersonalLedger01_11");
		ReportList.put("2003-2004", "PersonalLedger01_11");
		ReportList.put("2002-2003", "PersonalLedger01_11");
		ReportList.put("2001-2002", "PersonalLedger01_11");
		ReportList.put("2000-2001", "PersonalLedger01_11");
	}

	public DataSearchingServlet() {
		super();
		// TODO Auto-generated constructor stub
	}

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		SetReportList();
		
		Map<String, Object> parameter = new HashMap<String, Object>();
		String LoggedBranch = request.getParameter("loggedBranch");
		String Branchcode = request.getParameter("BranchCode");
		String ReportType = request.getParameter("ReportType");
		String ProductNature = "";
		String ProjectPath = ProjectUtils.GetProjectPath();
		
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

		if (ReportType.equals("PrintAccountList")) {
			parameter.put("P_branch_code", Branchcode);
		} else if (ReportType.equals("SonaliPaymentSlip")) {
			parameter.put("P_branch_code", Branchcode);
			parameter.put("p_loanCode", request.getParameter("LoanCode"));
			parameter.put("SONALI_LOGO", ProjectPath + CommonInfo.SONALIBANKLOGO);
			parameter.put("SONALIBANK_HEADER", ProjectPath + CommonInfo.SONALIBANKHEADER);
		} else if (ReportType.equals("FeesCollection") || ReportType.equals("FeesCollectionSummary")
				|| ReportType.equals("FeesCollectionPurpose")) {

			String BankId = request.getParameter("BankId");
			parameter.put("P_branch_code", Branchcode.equals("9999") ? "%" : Branchcode);
			parameter.put("p_BankId", BankId.equals("ALL") ? "%" : BankId);
			parameter.put("p_fromDate", request.getParameter("FromDate"));
			parameter.put("p_toDate", request.getParameter("ToDate"));
			parameter.put("p_bank", request.getParameter("BankCode"));

		} else if (ReportType.equals("BeftnCollection")) {
			parameter.put("P_branch_code", Branchcode.equals("9999") ? "%" : Branchcode);
			parameter.put("p_BankId", request.getParameter("BankId"));
			parameter.put("p_fromDate", request.getParameter("FromDate"));
			parameter.put("p_toDate", request.getParameter("ToDate"));
			parameter.put("p_bank", request.getParameter("BankCode"));

		}
		else if (ReportType.equals("ListLawsuit")) {
			parameter.put("P_BranchCode", Branchcode);
		}

		else if ( ReportType.equals("ExpiredLoanCase")
				|| ReportType.equals("CreditBalanceList") || ReportType.equals("ActiveLoanList")
				|| ReportType.equals("DebitBalanceList") || ReportType.equals("ZerotBalanceList")
				|| ReportType.equals("ExpiredLoanCaseUpto")) {
			parameter.put("p_BranchCode", Branchcode);
			parameter.put("P_FinYear", request.getParameter("FinYear"));
		} else if (ReportType.equals("AccountOverdue")) {
			String param = request.getParameter("param");
		//	parameter.put("p_BranchCode", Branchcode);
			parameter.put("p_BranchCode", Branchcode.equals("9999") ? "%" : Branchcode);
			parameter.put("P_FinYear", request.getParameter("FinYear"));
			parameter.put("param", param);
			parameter.put("p_amount", request.getParameter("OVAmt"));

			if (param.equals("1")) {
				parameter.put("p_header",
						"Account List Overdue Report(Overdue amount >= " + request.getParameter("OVAmt") + ")");
			} else {
				parameter.put("p_header",
						"Account List Overdue Report(No of installment due >= " + request.getParameter("OVAmt") + ")");
			}

		} else if (ReportType.equals("branchloanststusall") || ReportType.equals("branchloanststusNatue")
				|| ReportType.equals("branchloanststusall_slab") || ReportType.equals("branchloanststusNatue_slab")
				|| ReportType.equals("obsiConsolidate") || ReportType.equals("obsibyNature")
				|| ReportType.equals("branchRecoverable_slab") || ReportType.equals("consolidatedIntCharge")

		) {
			parameter.put("p_BranchCode", Branchcode);
			parameter.put("P_FinYear", request.getParameter("FinYear"));
			parameter.put("p_status", request.getParameter("StatusType"));

		}else if (ReportType.equals("lmsRecoveryClassificationStatus")) {
			parameter.put("p_BranchCode", Branchcode.equals("9999") ? "%" : Branchcode);
		}  
		else if (ReportType.equals("PeriodWiseLoanLedgerBalance") || ReportType.equals("LoanLedgerBalanceHO")) {

			parameter.put("p_BranchCode", Branchcode.equals("9999") ? "%" : Branchcode);
			parameter.put("p_from_date", request.getParameter("FromDate"));
			parameter.put("p_to_date", request.getParameter("ToDate"));

		}
		else if (ReportType.equals("SingleAccountRecovery")) {
			parameter.put("p_BranchCode", Branchcode);
			parameter.put("P_FinYear", request.getParameter("FinYear"));
			parameter.put("p_loanCode", request.getParameter("LoanCodeNo"));
		} else if (ReportType.equals("BankSummaryOutgoing") || ReportType.equals("BankSummaryOutgoingV0")
				|| ReportType.equals("TemporaryMemoListOutgoingV0") || ReportType.equals("BankSummaryIncoming")
				|| ReportType.equals("TemporaryMemoListOutgoing") || ReportType.equals("TemporaryMemoListIncoming")) {
			parameter.put("p_branch", Branchcode);
			parameter.put("p_product", request.getParameter("ProductType"));
			parameter.put("p_Nature", request.getParameter("ProductNature"));
			parameter.put("p_type", request.getParameter("LoanType"));
			parameter.put("p_from_date", request.getParameter("FromDate"));
			parameter.put("p_to_date", request.getParameter("ToDate"));
			String BankCode = request.getParameter("BankCode");
			parameter.put("p_Bank", BankCode.equals("0") ? "%%" : BankCode);
		} else if (ReportType.equals("ClassificationReport") || ReportType.equals("InterestWiseRecovery")
				|| ReportType.equals("RecoveryFromRecoverable") || ReportType.equals("LoanOverdueStatus")) {
			parameter.put("p_branch", Branchcode);
			parameter.put("p_product", request.getParameter("ProductType"));
			parameter.put("p_Nature", request.getParameter("ProductNature"));
			parameter.put("p_type", request.getParameter("LoanType"));
			parameter.put("P_FinYear", request.getParameter("FinYear"));
			parameter.put("p_prinType", request.getParameter("PrintType"));

		} 
		else if (ReportType.equals("branchloanststus")) {
			parameter.put("p_BranchCode", Branchcode);
			parameter.put("P_FinYear", request.getParameter("FinYear"));
			parameter.put("p_prinType", request.getParameter("PrintType"));
		}
		else if (ReportType.equals("BFCorrection")||ReportType.equals("AccDropByFinYear")) {
			parameter.put("p_branch", Branchcode);
			parameter.put("P_FinYear", request.getParameter("FinYear"));
		} 
		else if (ReportType.equals("DisburseList") || ReportType.equals("VoucherList")
				|| ReportType.equals("AccountValidationList") || ReportType.equals("RescheduledList") || ReportType.equals("RefixedList")
				|| ReportType.equals("LawsuitList") || ReportType.equals("AccDropList")) {
			parameter.put("p_branch", Branchcode);
			parameter.put("p_from_date", request.getParameter("FromDate"));
			parameter.put("p_to_date", request.getParameter("ToDate"));

		} 
		else if (ReportType.equals("DisburseList") || ReportType.equals("VoucherList")
				|| ReportType.equals("AccountValidationList") || ReportType.equals("RescheduledList") || ReportType.equals("RefixedList")
				|| ReportType.equals("LawsuitList") || ReportType.equals("AccDropList")) {
			parameter.put("p_branch", Branchcode);
			parameter.put("p_from_date", request.getParameter("FromDate"));
			parameter.put("p_to_date", request.getParameter("ToDate"));

		} else if (ReportType.equals("DisburseList") || ReportType.equals("VoucherList")
				|| ReportType.equals("AccountValidationList") || ReportType.equals("RescheduledList")
				|| ReportType.equals("RefixedList") || ReportType.equals("LawsuitList")
				|| ReportType.equals("AccDropList")) {

			parameter.put("p_branch", Branchcode);
			parameter.put("p_from_date", request.getParameter("FromDate"));
			parameter.put("p_to_date", request.getParameter("ToDate"));

		} else if (ReportType.equals("BankSuspense")) {
			parameter.put("p_branch", Branchcode.equals("9999") ? "%" : Branchcode);
			parameter.put("p_from_date", request.getParameter("FromDate"));
			parameter.put("p_to_date", request.getParameter("ToDate"));
			String BankCode = request.getParameter("BankCode");
			parameter.put("p_Bank", BankCode.equals("0") ? "%" : BankCode);
		} else if (ReportType.equals("rconsolidatedClassification") || ReportType.equals("rconsolidatedOverdue")
				|| ReportType.equals("rconsolidatedClassificationAbandone") || ReportType.equals("RecoveryBreak")
				|| ReportType.equals("PrinInt") || ReportType.equals("BalanceBreak")
				|| ReportType.equals("ProvisionBreak") || ReportType.equals("RecoverableBreak")
				|| ReportType.equals("OBSIBreak") || ReportType.equals("IntChargeBreak")
				|| ReportType.equalsIgnoreCase("rconsolidatedClassificationProvision")
				|| ReportType.equalsIgnoreCase("rconsolidatedClassificationProvisionAbandoned")
				|| ReportType.equals("rconsolidatedClassificationAccounts")
				|| ReportType.equals("rconsolidatedClassificationRecovery") || ReportType.equals("IntIncomeBreak")
				|| ReportType.equals("ConsolidatedIntIncomeBreak")) {

			parameter.put("p_branch", Branchcode.equals("9999") ? "%" : Branchcode);
			parameter.put("P_fin_year", request.getParameter("FinYear"));
			parameter.put("p_status", request.getParameter("StatusType"));
		} else if (ReportType.equals("LoanAccountSearch")) {
			parameter.put("p_loanCode", "%" + request.getParameter("LoanCodeNo") + "%");
		} else if (ReportType.equals("PersonalLedger01_18")) {
			String FinYear = request.getParameter("FinYear");
			ReportType = ReportList.get(FinYear).toString();
			String LoanAc = request.getParameter("LoanCodeNo");
			parameter.put("p_BranchCode", Branchcode);
			parameter.put("P_FinYear", FinYear);
			parameter.put("p_LoanAC", LoanAc);
			parameter.put("p_prinType", request.getParameter("PrintType"));

		}

		else if (ReportType.equals("PersonalLedgerBulk")) {
			ProductNature = request.getParameter("ProductNature");
			parameter.put("p_BranchCode", Branchcode.equals("9999") ? "%" : Branchcode);
			parameter.put("p_Nature", ProductNature);
			parameter.put("p_prinType", request.getParameter("PrintType"));
			parameter.put("P_FinYear", request.getParameter("FinYear"));
			if (ProductNature.equalsIgnoreCase("OLD")) {
				ReportType = "PersonalLedgerBulkOLD";
			} else if (ProductNature.equalsIgnoreCase("GOV")) {
				ReportType = "PersonalLedgerBulkGOV";
			} else {
				ReportType = "PersonalLedgerBulkEMI";
			}
		}

		else if (ReportType.equals("PersonalLedger")) {
			String LoanAc = request.getParameter("LoanCodeNo");
			CallableStatement cstmt = null;
			try {
				cstmt = con.prepareCall("CALL pkg_Report_LMS.sp_product_nature(?,?,?)");
				cstmt.setString(1, Branchcode);
				cstmt.setString(2, LoanAc);
				cstmt.registerOutParameter(3, java.sql.Types.VARCHAR);
				cstmt.execute();
				ProductNature = cstmt.getString(3);
				cstmt.close();

				if (ProductNature.equals("GOV")) {
					ReportType = "PersonalLedgerGov";
				} else if (ProductNature.equals("EMI")) {
					ReportType = "PersonalLedgerEmi";
				} else if (ProductNature.equals("ISF")) {
					ReportType = "PersonalLedgerIsf";
				} else if (ProductNature.equals("OCR")) {
					ReportType = "PersonalLedgerOcr";
				} else if (ProductNature.equals("MON")) {
					ReportType = "PersonalLedgerMon";
				} else {
					ReportType = "PersonalLedgerOld";
				}

			} catch (Exception e) {
				e.printStackTrace();
			}

			parameter.put("p_BranchCode", Branchcode);
			parameter.put("p_LoanAC", LoanAc);

			if (ReportType.equalsIgnoreCase("PersonalLedgerMon")) {
				String FromDate = null;
				String ToDate = null;
				String sql = "select to_char(y.start_date),to_char(y.end_date) from as_finyear y where y.fin_year=?";
				ResultSet rs = null;
				PreparedStatement stmt = null;
				try {
					stmt = con.prepareStatement(sql);
					stmt.setString(1, request.getParameter("FinYear"));
					rs = stmt.executeQuery();
					if (rs.next()) {
						FromDate = rs.getString(1);
						ToDate = rs.getString(2);
					}
				} catch (SQLException e) {
				}
				parameter.put("p_from_date", FromDate);
				parameter.put("p_to_date", ToDate);
			} else {
				parameter.put("P_FinYear", request.getParameter("FinYear"));
				parameter.put("p_prinType", request.getParameter("PrintType"));
			}
		}
		else if (ReportType.equals("LoanAcStatement")) {
			String LoanAc = request.getParameter("LoanCodeNo");			
			parameter.put("p_BranchCode", Branchcode);
			parameter.put("p_LoanAC", LoanAc);
			parameter.put("P_FinYear", request.getParameter("FinYear"));
			parameter.put("p_prinType", request.getParameter("PrintType"));
		}
		
		else if (ReportType.equals("PersonalLedgerDateRange")) {
			String LoanAc = request.getParameter("LoanCodeNo");
			CallableStatement cstmt = null;
			try {
				cstmt = con.prepareCall("CALL pkg_Report_LMS.sp_product_nature(?,?,?)");
				cstmt.setString(1, Branchcode);
				cstmt.setString(2, LoanAc);
				cstmt.registerOutParameter(3, java.sql.Types.VARCHAR);
				cstmt.execute();
				ProductNature = cstmt.getString(3);
				cstmt.close();

				if (ProductNature.equals("GOV")) {
					ReportType = "PersonalLedgerGov";
				} else if (ProductNature.equals("EMI")) {
					ReportType = "PersonalLedgerEmi";
				} else if (ProductNature.equals("ISF")) {
					ReportType = "PersonalLedgerIsf";
				} else if (ProductNature.equals("OCR")) {
					ReportType = "PersonalLedgerOcr";
				} else if (ProductNature.equals("MON")) {
					ReportType = "PersonalLedgerMon";
				} else {
					ReportType = "PersonalLedgerOld";
				}

			} catch (Exception e) {
				e.printStackTrace();
			}

			parameter.put("p_BranchCode", Branchcode);
			parameter.put("p_LoanAC", LoanAc);

			if (ReportType.equalsIgnoreCase("PersonalLedgerMon")) {

				parameter.put("p_from_date", request.getParameter("FromDate"));
				parameter.put("p_to_date", request.getParameter("ToDate"));
			} else {
				parameter.put("P_FinYear", request.getParameter("FinYear"));
				parameter.put("p_prinType", request.getParameter("PrintType"));
			}
		} else if (ReportType.equals("LoanLedgerSummary")) {
			String ProductType = request.getParameter("ProductType");
			if (ProductType.startsWith("3") || ProductType.startsWith("5")) {
				ReportType = "LoanLedgerSummaryMonzil";
			} else if (ProductType.equals("08")) {
				ReportType = "LoanLedgerSummary";
			} else if (ProductType.equals("00")) {
				ReportType = "LoanLedgerSummaryOld";
			} else {
				ReportType = "lms_LoanLedgerSummaryEMI";
			}

			parameter.put("p_BranchCode", Branchcode);
			parameter.put("p_product", ProductType);
			parameter.put("P_FinYear", request.getParameter("FinYear"));
			parameter.put("p_loanType", request.getParameter("LoanType"));
			parameter.put("p_prinType", request.getParameter("PrintType"));

		} else if (ReportType.equals("StdRescheduleCalculation")
				|| ReportType.equals("StdRescheduleCalculationClient")) {
			parameter.put("p_BranchCode", Branchcode);
			parameter.put("p_LoanAC", request.getParameter("LoanCode"));
			parameter.put("p_prin_bal", request.getParameter("PrincipalBal"));
			parameter.put("p_int_bal", request.getParameter("IntBalance"));
			parameter.put("p_int_rate", request.getParameter("IntRate"));
			parameter.put("p_Reschedule_date", request.getParameter("RescheduleDate"));
			parameter.put("p_TimeExtension", request.getParameter("TimeExtension"));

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
		if (ReportType.equals("BranchLoan")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "BranchWiseLoanAcc.jasper";
		} else if (ReportType.equals("SonaliPaymentSlip")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "SonaliMemoBook.jasper";
		} else if (ReportType.equals("FeesCollection")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "FeeCollectionReport.jasper";
		} else if (ReportType.equals("FeesCollectionSummary")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "FeeCollectionSummaryAPI.jasper";
		} else if (ReportType.equals("FeesCollectionPurpose")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "FeeCollectionReportByPurpose.jasper";
		} else if (ReportType.equals("FeesCollectionSummaryCutoff")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "FeeCollectionSummaryAPICutDate.jasper";
		} else if (ReportType.equals("BankSummaryOutgoing")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "BankSummaryOutgoing.jasper";
		} else if (ReportType.equals("BankSummaryOutgoingV0")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "BankSummaryOutgoingV0.jasper";
		} else if (ReportType.equals("PersonalLedgerBulkOLD")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "BulkLedgerOLD.jasper";
		} else if (ReportType.equals("PersonalLedgerBulkGOV")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "BulkLedgerGOV.jasper";
		} else if (ReportType.equals("PersonalLedgerBulkEMI")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "BulkLedgerEMI.jasper";
		} else if (ReportType.equals("PersonalLedger01_11")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "lms_personal_ledger_old_1_11.jasper";
		} else if (ReportType.equals("PersonalLedger11_12")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "lms_personal_ledger_old_11_12.jasper";
		} else if (ReportType.equals("PersonalLedger12_13")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "lms_personal_ledger_old_12_13.jasper";
		} else if (ReportType.equals("PersonalLedger13_15")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "lms_personal_ledger_old_13_15.jasper";
		} else if (ReportType.equals("PersonalLedger15_18")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "lms_personal_ledger_old_15_18.jasper";
		}
		else if (ReportType.equals("BankSummaryIncoming")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "BankSummaryIncomimg.jasper";
		} else if (ReportType.equals("TemporaryMemoListOutgoing")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "MemoListOutgoing.jasper";
		} else if (ReportType.equals("TemporaryMemoListOutgoingV0")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "MemoListOutgoingV0.jasper";
		} else if (ReportType.equals("TemporaryMemoListIncoming")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "MemoListIncoming.jasper";
		} else if (ReportType.equals("ClassificationReport")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "ClassificationReport.jasper";
		} else if (ReportType.equals("InterestWiseRecovery")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "InterestWiseRecoverableReport.jasper";
		}
		else if (ReportType.equals("BFCorrection")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "bf_correction.jasper";
		}else if (ReportType.equals("AccDropByFinYear")) {
				ReportPath = CommonInfo._REPORT_DIR_DST + "acc_drop_fin_year.jasper";
		}else if (ReportType.equals("RecoveryFromRecoverable")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "RecoveryFromODFD.jasper";
		} else if (ReportType.equals("LoanOverdueStatus")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "OverdueSlabWiseReport.jasper";
		} else if (ReportType.equals("DisburseList")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "DisburseValidation.jasper";
		} else if (ReportType.equals("VoucherList")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "VoucherValidation.jasper";
		} else if (ReportType.equals("AccountValidationList")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "account_validation.jasper";
		} else if (ReportType.equals("RescheduledList")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "reschedule_new.jasper";
		} else if (ReportType.equals("RefixedList")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "lms_refix.jasper";
		} else if (ReportType.equals("LawsuitList")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "lms_lawsuit.jasper";
		} else if (ReportType.equals("AccDropList")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "acc_drop.jasper";
		}else if (ReportType.equals("ListLawsuit")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "list_lawsuit.jasper";
		} 
		else if (ReportType.equals("BankSuspense")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "lmsMemoSuspenseList.jasper";
		} else if (ReportType.equals("PrintAccountList")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "BranchAccountList.jasper";
		} else if (ReportType.equals("branchloanststus")) {
			ReportPath = CommonInfo._REPORT_DIR_GA + "LoanRecoveryReport.jasper";
		} else if (ReportType.equals("branchloanststusall_slab")) {
			ReportPath = CommonInfo._REPORT_DIR_GA + "LoanRecoverySlabConsolidate.jasper";
		} else if (ReportType.equals("branchRecoverable_slab")) {
			ReportPath = CommonInfo._REPORT_DIR_GA + "LoanRecoverableSlabConsolidate.jasper";
		} else if (ReportType.equals("branchloanststusNatue_slab")) {
			ReportPath = CommonInfo._REPORT_DIR_GA + "LoanRecoverySlabByNature.jasper";
		} else if (ReportType.equals("branchloanststusall")) {
			ReportPath = CommonInfo._REPORT_DIR_GA + "LoanRecoveryReportConsolidate.jasper";
		} else if (ReportType.equals("rconsolidatedClassificationRecovery")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "lms_classification_recovery_report.jasper";
		} else if (ReportType.equals("BalanceBreak")) {
			ReportPath = CommonInfo._REPORT_DIR_GA + "BalanceBreakDown.jasper";
		} else if (ReportType.equals("RecoveryBreak")) {
			ReportPath = CommonInfo._REPORT_DIR_GA + "RecoveryBreakDown.jasper";
		} else if (ReportType.equals("PrinInt")) {
			ReportPath = CommonInfo._REPORT_DIR_GA + "RecoveryPrinIntBreakDown.jasper";
		} else if (ReportType.equals("ProvisionBreak")) {
			ReportPath = CommonInfo._REPORT_DIR_GA + "ProvisionBreakDown.jasper";

		} else if (ReportType.equals("RecoverableBreak")) {
			ReportPath = CommonInfo._REPORT_DIR_GA + "RecoverableBreakDown.jasper";

		} else if (ReportType.equals("OBSIBreak")) {
			ReportPath = CommonInfo._REPORT_DIR_GA + "OBSIBreakDown.jasper";

		} else if (ReportType.equals("IntChargeBreak")) {
			ReportPath = CommonInfo._REPORT_DIR_GA + "IntChgBreakDown.jasper";

		} else if (ReportType.equals("IntIncomeBreak")) {
			ReportPath = CommonInfo._REPORT_DIR_GA + "InterestIncome.jasper";

		} else if (ReportType.equals("ConsolidatedIntIncomeBreak")) {
			ReportPath = CommonInfo._REPORT_DIR_GA + "ConsolidatedInterestIncome.jasper";

		}

		else if (ReportType.equals("branchloanststusNatue")) {
			ReportPath = CommonInfo._REPORT_DIR_GA + "LoanRecoveryReportByNature.jasper";
		} else if (ReportType.equals("obsiConsolidate")) {
			ReportPath = CommonInfo._REPORT_DIR_GA + "LoanOBSIByConrolidated.jasper";
		} else if (ReportType.equals("consolidatedIntCharge")) {
			ReportPath = CommonInfo._REPORT_DIR_GA + "ConsolidatedInterestChg.jasper";
		} else if (ReportType.equals("obsibyNature")) {
			ReportPath = CommonInfo._REPORT_DIR_GA + "LoanOBSIByNature.jasper";
		} else if (ReportType.equals("ExpiredLoanCase")) {
			ReportPath = CommonInfo._REPORT_DIR_GA + "ExpiredLoanCase.jasper";
		} else if (ReportType.equals("ExpiredLoanCaseUpto")) {
			ReportPath = CommonInfo._REPORT_DIR_GA + "ExpiredLoanCaseUpto.jasper";
		} else if (ReportType.equals("lmsRecoveryClassificationStatus")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "lms_recovery_classification_status.jasper";
		}
		else if (ReportType.equals("BeftnCollection")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "BeftnCollection.jasper";
		}else if (ReportType.equals("SingleAccountRecovery")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "SingleAccountRecovery.jasper";
		} else if (ReportType.equals("ActiveLoanList")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "ActiveLoanAccountList.jasper";
		} else if (ReportType.equals("AccountOverdue")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "OverdueAccountList.jasper";
		} else if (ReportType.equals("CreditBalanceList")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "LoanAccountList_creditBalance.jasper";
		} else if (ReportType.equals("DebitBalanceList")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "LoanAccountList_With_balance.jasper";
		} else if (ReportType.equals("ZerotBalanceList")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "LoanAccountList_ZeroBalance.jasper";
		}  else if (ReportType.equals("PeriodWiseLoanLedgerBalance")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "PeriodWiseLoanLedgerBalance.jasper";
		}
		else if (ReportType.equals("LoanLedgerBalanceHO")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "PeriodWiseLoanLedgerBalance[HeadOffice].jasper";
		}else if (ReportType.equalsIgnoreCase("PersonalLedgerMon")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "PersonalLedgerMonzil.jasper";
		}

		else if (ReportType.equalsIgnoreCase("PersonalLedgerGov")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "lms_personal_ledger_gov.jasper";
		} else if (ReportType.equalsIgnoreCase("PersonalLedgerOld")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "lms_personal_ledger_old.jasper";
		} else if (ReportType.equalsIgnoreCase("PersonalLedgerEmi")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "lms_personal_ledger_emi.jasper";
		} else if (ReportType.equalsIgnoreCase("PersonalLedgerIsf")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "lms_personal_ledger_isf.jasper";
		} else if (ReportType.equalsIgnoreCase("PersonalLedgerOcr")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "lms_personal_ledger_ocr.jasper";
		} else if (ReportType.equalsIgnoreCase("LoanLedgerSummaryMonzil")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "lms_LoanLedgerSummaryMonzil.jasper";
		}
		else if (ReportType.equalsIgnoreCase("LoanAcStatement")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "LoanAcStatement.jasper";
		}
		
		else if (ReportType.equalsIgnoreCase("LoanLedgerSummary")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "lms_LoanLedgerSummary.jasper";
		} else if (ReportType.equalsIgnoreCase("LoanLedgerSummaryOld")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "lms_LoanLedgerSummaryOld.jasper";
		} else if (ReportType.equalsIgnoreCase("lms_LoanLedgerSummaryEMI")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "lms_LoanLedgerSummaryEMI.jasper";
		}

		else if (ReportType.equalsIgnoreCase("rconsolidatedClassification")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "lms_classification_report.jasper";
		} else if (ReportType.equalsIgnoreCase("rconsolidatedClassificationAbandone")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "lms_classification_reportWithAbandoneProperty.jasper";
		} else if (ReportType.equalsIgnoreCase("rconsolidatedClassificationAccounts")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "lms_classification_accounts_report.jasper";
		} else if (ReportType.equalsIgnoreCase("rconsolidatedClassificationProvision")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "lms_classification_provision_report.jasper";
		} else if (ReportType.equalsIgnoreCase("rconsolidatedClassificationProvisionAbandoned")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "lms_classification_provision_Abandone.jasper";
		}

		else if (ReportType.equalsIgnoreCase("rconsolidatedOverdue")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "ConsolidatedSlabWiseOvedue.jasper";
		}
		

		else if (ReportType.equalsIgnoreCase("StdRescheduleCalculation")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "Std_Resheduled_EMI.jasper";
		} else if (ReportType.equalsIgnoreCase("StdRescheduleCalculationClient")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "Std_Resheduled_EMI_Client.jasper";
		} else if (ReportType.equalsIgnoreCase("LoanAccountSearch")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "LoanAccountSearch.jasper";
		}else if (ReportType.equalsIgnoreCase("WomenEmpowerdDisbursementReportGulshan")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "WomenEmpowerdDisbursementReportGulshan.jasper";
		}else if (ReportType.equalsIgnoreCase("GovernmentLoanDisbursementReportPalton")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "GovernmentLoanDisbursementReportPalton.jasper";
		}else if (ReportType.equalsIgnoreCase("CasetoCaseCLRecovery")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "CasetoCaseCLRecovery.jasper";
		}else if (ReportType.equalsIgnoreCase("DisbursementReportRajbari")) {
			ReportPath = CommonInfo._REPORT_DIR_DST + "DisbursementReportRajbari.jasper";
		} else {
			ReportPath = CommonInfo._REPORT_DIR_DST + "SearchingTools.jasper";
		}
		return ReportPath;
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		doGet(request, response);
	}
}
