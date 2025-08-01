package project.Common.Model;

public class ServiceUrl {
	private String userId;
	private String password;
	private String tokenUrl;
	private String bulkPayslipUrl;
	private String singlePayslipUrl;
	private String textMailUrl;
	private String textSMSUrl;
	private String incentiveSMSUrl;
	private String pensionSMSUrl;
	private String salarySMSUrl;
	private String SingleLoanStmtMailUrl;
	

	public ServiceUrl() {
		super();
		// TODO Auto-generated constructor stub
	}


	public String getUserId() {
		return userId;
	}


	public void setUserId(String userId) {
		this.userId = userId;
	}


	public String getPassword() {
		return password;
	}


	public void setPassword(String password) {
		this.password = password;
	}


	public String getTokenUrl() {
		return tokenUrl;
	}


	public void setTokenUrl(String tokenUrl) {
		this.tokenUrl = tokenUrl;
	}


	public String getBulkPayslipUrl() {
		return bulkPayslipUrl;
	}


	public void setBulkPayslipUrl(String bulkPayslipUrl) {
		this.bulkPayslipUrl = bulkPayslipUrl;
	}


	public String getSinglePayslipUrl() {
		return singlePayslipUrl;
	}


	public void setSinglePayslipUrl(String singlePayslipUrl) {
		this.singlePayslipUrl = singlePayslipUrl;
	}


	public String getTextMailUrl() {
		return textMailUrl;
	}


	public void setTextMailUrl(String textMailUrl) {
		this.textMailUrl = textMailUrl;
	}


	public String getTextSMSUrl() {
		return textSMSUrl;
	}


	public void setTextSMSUrl(String textSMSUrl) {
		this.textSMSUrl = textSMSUrl;
	}


	public String getIncentiveSMSUrl() {
		return incentiveSMSUrl;
	}


	public void setIncentiveSMSUrl(String incentiveSMSUrl) {
		this.incentiveSMSUrl = incentiveSMSUrl;
	}


	public String getPensionSMSUrl() {
		return pensionSMSUrl;
	}


	public void setPensionSMSUrl(String pensionSMSUrl) {
		this.pensionSMSUrl = pensionSMSUrl;
	}


	public String getSalarySMSUrl() {
		return salarySMSUrl;
	}


	public void setSalarySMSUrl(String salarySMSUrl) {
		this.salarySMSUrl = salarySMSUrl;
	}


	public String getSingleLoanStmtMailUrl() {
		return SingleLoanStmtMailUrl;
	}


	public void setSingleLoanStmtMailUrl(String singleLoanStmtMailUrl) {
		SingleLoanStmtMailUrl = singleLoanStmtMailUrl;
	}


	public ServiceUrl(String userId, String password, String tokenUrl) {
		super();
		this.userId = userId;
		this.password = password;
		this.tokenUrl = tokenUrl;
	}

}
