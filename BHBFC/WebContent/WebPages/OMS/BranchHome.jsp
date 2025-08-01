<!-- ***************************************************************************
|*			Project Name: 	Payroll Management System						  *|
|*			Developer	: 	1. Mosharraf Hossain Talukder	       		      *|
|*					   							  							  *|
|*					 		------------------------------					  *|
|*					      	ICT Department, HO BHBFC.						  *|
|*		                                         							  *|
|*																			  *|
*****************************************************************************-->
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ page session="true" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<link rel="shortcut icon" href="../../Media/bhbfc_icon.ico"> 
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<meta name="viewport" content="width=device-width, initial-scale=1">
<script src="https://code.jquery.com/jquery-1.12.4.js"></script>
<script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>
<title>Bangladesh House Building Finance Corporation</title>

<script type="text/javascript">



var operation="";

var DataMap="";
function SetValue(key,value){
	var Node = key+"*"+value;
	if(DataMap!=""){
		DataMap=DataMap+"$"+Node;
	}
	else{
		DataMap="data="+Node;
	}
}
function SetValue2(key,value,itemsl){
	if(itemsl=='L'){
		var Node ='"'+ key+'"'+":"+'"'+value+'"';
	}
	else{
		var Node ='"'+ key+'"'+":"+'"'+value+'"'+",";
	}
	DataMap=DataMap+Node;
   }

	function xmlFinal(){
		DataMap="{"+DataMap+"}";
  }
function clear(){
	DataMap="";
}

function InitValues(){
	fetchnotification();
	Redirect();
}
function LogOut()
{
	clear();
	SetValue("Class","LoginValidation");
	SetValue("Method","LogOut");
	var xhttp = new XMLHttpRequest();
	xhttp.onreadystatechange = function() {
		if (this.readyState == 4 && this.status == 200) {
			top.location = self.location.href = "../../";
		}
	};
	xhttp.open("POST", "HTTPValidator?" + DataMap, true);
	xhttp.send();
		
}
function Redirect(){
	var userRole = "<%= session.getAttribute("USER_ROLE")%>";
	if(userRole=="null"){
		top.location = self.location.href = "../../";
	}
	else if(userRole!="K"){
		LogOut();	
	}
}
function fetchnotification() {
	var User_Id="<%=session.getAttribute("User_Id")%>";
	var branch_code = "<%= session.getAttribute("BranchCode")%>";	

    			clear();
    			SetValue2("BranchCode", branch_code,"N");
        		SetValue2("User_ID",User_Id,"N");
    			SetValue2("Class", "LmsEntryValidation","N");
    			SetValue2("Method", "fetchnotification","L");	
    			xmlFinal();
    			$.ajax({
    				  method: "POST",
    				  url: "TransactionServlet",
    				  data: { DataString: DataMap }
    				})
    				  .done(function( responseMessage ) {
    				    var obj = JSON.parse(responseMessage);
    				    if (obj.ERROR_MSG != "") {
    						alert(obj.ERROR_MSG);
    					} else {
    						//alert(obj.notification);
    						document.getElementById("notification_todo").innerHTML="*";
    						document.getElementById("notification").innerHTML =obj.NOTIFICATION;
    						document.getElementById("notification_transaction").innerHTML =obj.NOTIFICATION2;
    						document.getElementById("notification3").innerHTML =obj.NOTIFICATION3;
    						document.getElementById("notification4").innerHTML =obj.NOTIFICATION4;
    						
    					}   						
    			});  

    }

</script>
<style>
.header {
    position: relative;
    font-family: sans-serif;
    font-size: 12px;
    
}

.header > img {
    width: 100%;
}


.rectangle {  
    background-color: #FAE5D3;
	overflow: auto;
	align: left;
	height: 80;
	width: 100%;
}
.topnav {
	overflow: hidden;
	background-color: #004d4d;
	align: center;
	width: 100%;
	height:40px;
}

.topnav a {
	float: left;
	color: #ffffff;
	text-align: center;
	padding: 14px 16px;
	text-decoration: none;
	font-size: 15px;
	width: 10%;
}

.topnav a:hover {
	background-color: #004d4d;
	color: white;
}

.topnav a.active {
	background-color: #004d4d;
	color: white;
}
.navbar a:hover, .dropdown:hover .dropbtn {
  background-color: #004d4d;
	color: coral;
	height: 40px;
	
	
}

.dropdown {
  float: left;
  overflow: hidden;
  width:125px;
  
}

.dropdown .dropbtn {
  font-size: 16px;  
  border: none;
  outline: none;
  color: white;
  padding: 8px 4px;
  background-color: inherit;
  font-family: inherit;
}

.dropdown-content {
  display: none;
  position: absolute;
  background-color: #004d4d;
  min-width: 150px;
  z-index: 1;
}

.dropdown-content a {
  float: none;
  color: white;
  padding: 4px 3px;
  text-decoration: none;
  display: block;
  text-align: left;
  min-width: 300px;

}

.dropdown-content a:hover {
  background-color: #004d4d;
  height: 20px;
}

.dropdown:hover .dropdown-content {
  display: block;
}

.notification2 {
  background-color: #555;
  color: white;
  text-decoration: none;
  padding: 15px 26px;
  position: relative;
  display: inline-block;
  border-radius: 5px;

}
.notification {
  background-color: #004d4d;
  color: white;
  text-decoration: none;
  padding: 15px 26px;
  position: relative;
  display: inline-block;
  border-radius: 5px;
  width:25px;
}

.notification:hover {
  background: red;
}

.notification .badge {
  position: absolute;
  top: -5px;
  right: -5px;
  padding: 5px 10px;
  border-radius: 50%;
  background: red;
  color: white;
}
.notification2 .badge {
  position: absolute;
  top: 0px;
  right: -5px;
  padding: 5px 10px;
  border-radius: 50%;
  background: red;
  color: white;
}
</style>
</head>
<body onload="InitValues()">
	<center>
	 <!--Ref: ERA Info Tech
	 URL: 
	  -->

		 
		 
		<div class="topnav" style="align: center">
		              <a class="active" href="BranchHome.jsp"><i class="fa fa-fw fa-home" ></i>Home</a> 	
		              
		              
		        <div class="dropdown">
					<button class="dropbtn">LMS[Entry] <i class="fa fa-caret-down"></i></button>
					<div class="dropdown-content">	
					
					<a href="../LMS/List-SearchAccount.jsp" target="contents_1"><i class="fa fa-plus-circle" ></i> Find Loan A/C </a>
					<a href="../LMS/List-LoanAccount.jsp" target="contents_1"><i class="fa fa-plus-circle" ></i> Loan AC Open </a>
					<hr style="width:100%;text-align:left;margin-left:0">
					<a href="../LMS/eloanAccountOpen1.jsp" target="contents_1"><i class="fa fa-plus-circle" ></i> Borrower Basic Info </a>
					<a href="../LMS/eloanAccountOpen2.jsp" target="contents_1"><i class="fa fa-plus-circle" ></i> Borrower Loan Info  </a>
					<a href="../LMS/eloanAccountOpen3.jsp" target="contents_1"><i class="fa fa-plus-circle" ></i> Borrower Misc. Info </a>	
					<a href="../LMS/eGovt(Miscellaneous).jsp" target="contents_1"><i class="fa fa-plus-circle" ></i> Govt Loan Misc. Info </a>
					<!-- <a href="../LMS/List-LoanAccount.jsp" target="contents_1"><i class="fa fa-plus-circle" ></i> Loan AC Open </a> -->
					
					<a href="../LMS/List-Lawsuit.jsp" target="contents_1"><i class="fa fa-plus-circle" ></i> Loan Lawsuits  </a>
					<a href="../LMS/List-Refix.jsp" target="contents_1"><i class="fa fa-plus-circle" ></i> Loan Refix  </a>
					<a href="../LMS/List-Reschedule.jsp" target="contents_1"><i class="fa fa-plus-circle" ></i> Loan Reschedule  </a>
					<a href="../LMS/List-bfcorrection.jsp" target="contents_1"><i class="fa fa-plus-circle" ></i> BF Correction  </a>
					<a href="../LMS/List-AccountDrop.jsp" target="contents_1"><i class="fa fa-plus-circle" ></i> Account Drop  </a>
										
						
					<!-- 
					<a href="../LMS/eloanAccountOpen1.jsp" target="contents_1"><i class="fa fa-plus-circle" ></i> Borrower Basic Info </a>
					<a href="../LMS/eloanAccountOpen2.jsp" target="contents_1"><i class="fa fa-plus-circle" ></i> Borrower Loan Info  </a>
					<a href="../LMS/eloanAccountOpen3.jsp" target="contents_1"><i class="fa fa-plus-circle" ></i> Borrower Misc. Info </a>	
					<a href="../LMS/eGovt(Miscellaneous).jsp" target="contents_1"><i class="fa fa-plus-circle" ></i> Govt Loan Misc. Info </a>
					
					<a href="../LMS/MonzilClosingBalance.jsp" target="contents_1"><i class="fa fa-plus-circle" ></i> Monzil Closing Balance </a>  -->
									
					<hr style="width:100%;text-align:left;margin-left:0">	
					<!-- <a href="../LMS/eLoanDisburseNew.jsp" target="contents_1"><i class="fa fa-plus-circle" ></i> Loan Disburse Entry </a>  -->					
					<a href="../LMS/List-Disburse.jsp" target="contents_1" class="notification"><i class="fa fa-plus-circle" ></i> Loan Disburse  <span class="badge" id="notification"></span></a>			
					<!-- <a href="../LMS/eLoanDisburse.jsp" target="contents_1"><i class="fa fa-plus-circle" ></i> Loan Disburse Entry </a> -->					
					<!-- <a href="../LMS/eLoanInstallment.jsp" target="contents_1"><i class="fa fa-plus-circle" ></i> Loan Installment Entry </a> -->
					<a href="../LMS/List-Installment.jsp" target="contents_1" class="notification"><i class="fa fa-plus-circle" ></i> Loan Installment <span class="badge" id="notification3"></span></a>
					
					<a href="../LMS/List-Voucher.jsp" target="contents_1" class="notification"><i class="fa fa-plus-circle" ></i> Loan Voucher <span class="badge" id="notification4"></span> </a>
					<!-- <a href="../LMS/VoucherEntryForm.jsp" target="contents_1"><i class="fa fa-plus-circle" ></i> Loan Voucher Entry </a> -->
					<!--  
					
					<hr style="width:100%;text-align:left;margin-left:0">
					<a href="../LMS/eLoanRefix.jsp" target="contents_1"><i class="fa fa-plus-circle" ></i> Loan Refix Entry </a>
					
					
					<a href="../LMS/StandaredRescheduledEntry.jsp" target="contents_1"><i class="fa fa-plus-circle" ></i> Reschedule Entry[EMI] </a>
					<a href="../LMS/DefRescheduledEntry.jsp" target="contents_1"><i class="fa fa-plus-circle" ></i> Reschedule Entry[DEF] </a>					
					<a href="../LMS/BFCorrection.jsp" target="contents_1"><i class="fa fa-plus-circle" ></i> BF Correction </a>
					<a href="../LMS/AccountDrop.jsp" target="contents_1"><i class="fa fa-plus-circle" ></i> Account Drop </a>
					
					-->
					
																					
					</div>
			   </div>
					        
				       
		       <div class="dropdown">
					<button class="dropbtn">LMS[Report] <i class="fa fa-caret-down"></i></button>
					<div class="dropdown-content">	
					<a href="../LMS/StandaredRescheduledEMICalculation.jsp" target="contents_1"><i class="fa fa-download" ></i> Reschedule Calculation </a>					
					<hr style="width:100%;text-align:left;margin-left:0">	
					
					<!--  <a href="../LMS/LoanAccountsSerach.jsp" target="contents_1"><i class="fa fa-download" ></i> Find Loan A/C </a>
					<a href="../AIS/rrecoverybyloancase.jsp" target="contents_1"><i class="fa fa-download" ></i> Single Loan A/C Recovery </a>	  -->
					
					<a href="../LMS/PersonalLedgerStmt.jsp" target="contents_1"><i class="fa fa-download" ></i> Personal Ledger Stmt. </a>
					<a href="../LMS/PersonalLedgerStmtBulk.jsp" target="contents_1"><i class="fa fa-download" ></i> Personal Ledger Stmt. [Bulk] </a>
					<a href="../LMS/PersonalLedgerStmtBulk110.jsp" target="contents_1"><i class="fa fa-download" ></i> Personal Ledger Stmt. [2001-2018] </a>
					<a href="../LMS/LoanLadgerSummary.jsp" target="contents_1"><i class="fa fa-download" ></i> Loan Ledger Stmt. </a>
					<a href="../LMS/DisburseValidation.jsp" target="contents_1"><i class="fa fa-download" ></i> Validation (Run Report) </a>
					<a href="../LMS/OverdueReport.jsp" target="contents_1"><i class="fa fa-download" ></i> Overdue Report </a>	
					<a href="../LMS/ClassificationReport.jsp" target="contents_1"><i class="fa fa-download" ></i> Report[16,25,59,Misc] </a>	
														

					<hr style="width:100%;text-align:left;margin-left:0">					
					<a href="../AIS/rlmsreport.jsp" target="contents_1"><i class="fa fa-download" ></i> Branch Balance Status </a>						
					<a href="../LMS/ClosingReportBranch.jsp" target="contents_1"><i class="fa fa-download" ></i> Closing  Report </a>
					
					
					<hr style="width:100%;text-align:left;margin-left:0">
					<!-- <a href="CollectionByBEFTN.jsp" target="contents_1"><i class="fa fa-download" ></i> Bank Collection[HO]</a> -->
					<!-- <a href="../AIS/rrecoverybyloancase.jsp" target="contents_1"><i class="fa fa-download" ></i> Single Loan Case Recovery </a>	 -->
					<a href="../CFS/cfsCollectionHO.jsp" target="contents_1"><i class="fa fa-download" ></i> Bank Collection[HO]</a> 
																																			
					</div>
			   </div>
					  
			 
			 <div class="dropdown">
				<button class="dropbtn"> API  <i class="fa fa-caret-down"></i>
				</button>
				<div class="dropdown-content">
				<!-- <a href="../LMS/List-LoanEmail.jsp" target="contents_1"><i class="fa fa-plus-circle" ></i> Statement[Mail]  </a>	 -->
				    <a href="APIDataEntry.jsp" target="contents_1"><i class="fa fa-plus-circle" style="font-size: 15px"></i>  Send Account to Banks</a>
				    <a href="APIDataReport.jsp" target="contents_1"><i class="fa fa-download" style="font-size: 15px"></i> Already Sent A/C Lists</a>
				    <a href="CollectionByAPI.jsp" target="contents_1"><i class="fa fa-download" style="font-size: 15px"></i> API Collection Report</a>
				    
				    
				    
				    <!--  <a href="APIBankPaymentSlip.jsp" target="contents_1"><i class="fa fa-download" style="font-size: 15px"></i> Sonali Payment </a> -->
				   
				</div>
			</div>  
			
			<div class="dropdown">
				<button class="dropbtn"> PRMS <i class="fa fa-caret-down"></i>
				</button>
				<div class="dropdown-content">
				    <a href="InitProfile.jsp" target="contents_1"><i class="fa fa-plus-circle" style="font-size: 15px"></i> Basic Profile</a>
					<a href="AddAllowance.jsp" target="contents_1"><i class="fa fa-plus-circle" style="font-size: 15px"></i> Allowance Data</a>
					<a href="AddDeduction.jsp" target="contents_1"><i class="fa fa-minus-circle" style="font-size: 15px"></i> Deduction Data</a>
					<a href="IncentiveDataEntry.jsp" target="contents_1"><i class="fa fa-plus-circle" style="font-size: 15px"></i> Incentive Data</a>
					<!-- <a href="UpdateBasicSalary.jsp" target="contents_1"><i class="fa fa-plus-circle" style="font-size: 15px"></i> Annual Increment</a> -->
					
					<a href="ReportModule.jsp" target="contents_1"><i class="fa fa-download" style="font-size: 15px"></i> All Salary Report</a> 
					<a href="../HRM/rLPC.jsp" target="contents_1"><i class="fa fa-download" style="font-size: 15px"></i> Last Payment Certificate(LPC)</a> 		
				</div>
			</div>
			
			 
			
			 		   			   
			<div class="dropdown">
				<button class="dropbtn">GAS[Entry] <i class="fa fa-caret-down"></i></button>
				<div class="dropdown-content">	
				   <!-- <a href="../AIS/ebranchwiseitemcreation.jsp" target="contents_1"><i class="fa fa-user-plus" ></i> Item Creation Entry </a>
				   <a href="../AIS/ebranchglcreation.jsp" target="contents_1"><i class="fa fa-user-plus" ></i> GL Creation Entry </a>	
				   
				    -->
						
					<!-- 
					
					<a href="eglopeningbalance.jsp" target="contents_1"><i class="fa fa-user-plus" ></i>GL Opening Balance 
					<a href="../AIS/evoucherentryformselect.jsp" target="contents_1"><i class="fa fa-user-plus" ></i> Head Wise Entry [Select]</a>	
					<a href="../AIS/evoucherentryformsearch.jsp" target="contents_1"><i class="fa fa-user-plus" ></i> Head Wise Entry [Search]</a>
					
					</a> -->
						
					<a href="../AIS/ebranchglcreation.jsp" target="contents_1"><i class="fa fa-user-plus" ></i> GL Creation Entry </a>										
					<a href="../AIS/etransactionentityedit.jsp" target="contents_1"><i class="fa fa-user-plus" ></i> Transaction Entity Edit</a>
					<a href="../AIS/evoucherentryformselect.jsp" target="contents_1"><i class="fa fa-user-plus" ></i> Head Wise Entry [Select]</a>	
					<a href="../AIS/evoucherentryformsearch.jsp" target="contents_1"><i class="fa fa-user-plus" ></i> Head Wise Entry [Search]</a>
					<hr style="width:100%;text-align:left;margin-left:0">
					<a  href="../AIS/etransactionauthorization.jsp" target="contents_1" class="notification"><i class="fa fa-user-plus" ></i>Entry Authorization <span class="badge" id="notification_transaction"></span></a>
						
 						
 					<!-- 
 					 <a href="../AIS/evoucherentryitem.jsp" target="contents_1"><i class="fa fa-user-plus" ></i> Item Wise Entry </a>  -->											
					 	
					
					<!-- <a  href="../AIS/etransactionvalidation.jsp" target="contents_1"><i class="fa fa-user-plus" ></i>Entry Validation </a>	 -->				
  <!-- 				 	<a href="../LMS/List-Disburse.jsp" target="contents_1" class="notification"><i class="fa fa-plus-circle" ></i> Loan Disburse  <span class="badge" id="notification"></span></a>		 -->																		 					
					<!-- <a href="eautopostprms.jsp" target="contents_1"><i class="fa fa-user-plus" ></i> Auto Posting[PRMS] </a> -->
					
				</div>
			</div>
		    	
			
			
			<div class="dropdown">
				<button class="dropbtn">GAS[Report] <i class="fa fa-caret-down"></i></button>
				<div class="dropdown-content">			
					<a href="../AIS/rvoucherprintmodule.jsp" target="contents_1"><i class="fa fa-download" ></i> Voucher Print(Single & Bulk)  </a>	
					<a href="../AIS/List-VoucherGas.jsp" target="contents_1"><i class="fa fa-download" ></i> Cash Book (Details & Summary) </a>
					
													
					<!-- <a href="../AIS/rcashbookprint.jsp" target="contents_1"><i class="fa fa-download" ></i> Cash Book </a> -->
											
					<a href="../AIS/rglstatementprint.jsp" target="contents_1"><i class="fa fa-download" ></i> GL Statement </a>
					<a href="../AIS/rglregisterprint.jsp" target="contents_1"><i class="fa fa-download" ></i> GL Register[Group GL Balance]</a>
					<a href="../AIS/rfinancialstatement.jsp" target="contents_1"><i class="fa fa-download" ></i> Financial Statements</a>
					<hr style="width:100%;text-align:left;margin-left:0">			
						<a href="../AIS/rinterbranchreconcilation.jsp" target="contents_1"><i class="fa fa-download" ></i>  Reconciliation -Others Office Voucher</a>
					<a href="../AIS/rinterbranchGap.jsp" target="contents_1"><i class="fa fa-download" ></i>  Inter Office Balance Checking </a>
					<hr style="width:100%;text-align:left;margin-left:0">
					 <a href="../AIS/rchartofaccounts.jsp" target="contents_1"> <i class="fa fa-download"></i> Chart of Accounts </a>
					 <hr style="width:100%;text-align:left;margin-left:0">	
					 <a href="../AIS/rglregisterprintfinal.jsp" target="contents_1"><i class="fa fa-download" ></i> GL Register[Final]</a>								
					 <a href="../AIS/rfinancialstatementfinal.jsp" target="contents_1"><i class="fa fa-download" ></i> Financial Statement[Final]-Accrual</a>
					 <a href="../AIS/rfinancialstatementcashbasisFinal.jsp" target="contents_1"><i class="fa fa-download" ></i> Financial Statement[Final]-Cash</a>
					 												
				</div>
			</div>
			
			<div class="dropdown">
				<button class="dropbtn"> MIS <i class="fa fa-caret-down"></i>
				</button>
				<div class="dropdown-content">
				<!--  <a href="MISLoanDIsburse.jsp" target="contents_1"><i class="fa fa-plus-circle" style="font-size: 15px"></i> Loan Disbursement</a>
					<a href="MISLoanRecovery.jsp" target="contents_1"><i class="fa fa-plus-circle" style="font-size: 15px"></i> Loan Recovery</a> -->
				    
					<a href="MISKharidabari.jsp" target="contents_1"><i class="fa fa-plus-circle" style="font-size: 15px"></i> Kharidabari</a>
					<a href="MISCourtCaseSettlement.jsp" target="contents_1"><i class="fa fa-plus-circle" style="font-size: 15px"></i> Court Case Settlement</a>
					<a href="MISDeedReturnFaultyCases.jsp" target="contents_1"><i class="fa fa-plus-circle" style="font-size: 15px"></i> Deed Return From Faulty Loan Cases</a> 
					<a href="MISAllItemReport.jsp" target="contents_1"><i class="fa fa-download" style="font-size: 15px"></i> Item Wise Report</a>
				    <a href="MISBranchSummaryReport.jsp" target="contents_1"><i class="fa fa-download" style="font-size: 15px"></i> Branch Summary </a> 
				</div>
			</div>
			
			
			    <div class="dropdown">
					<button class="dropbtn">Smart-Recovery<i class="fa fa-caret-down"></i> 
					</button>
					<div class="dropdown-content">
					
					<a href="../MIS/MyLoanFile.jsp" target="contents_1"><i class="fa fa-plus-circle" ></i> My Loan Files</a>
					<hr style="width:100%;text-align:left;margin-left:0">	
					<a href="../MIS/LoanFileAssignment.jsp" target="contents_1"><i class="fa fa-plus-circle" ></i> Loan File Assignment</a>				
					<a href="../MIS/RecoveryAccountList.jsp" target="contents_1"><i class="fa fa-plus-circle" ></i> Case to Case OD Analysis (Default)</a>
					<a href="../MIS/RecoveryAccountListByInstallment.jsp" target="contents_1"><i class="fa fa-plus-circle" ></i> Case to Case OD Analysis By Installment</a>
					<a href="../MIS/RecoveryAccountListByAmount.jsp" target="contents_1"><i class="fa fa-plus-circle" ></i> Case to Case OD Analysis By Amount</a>		
					<a href="../MIS/RecoveryAccountListByExpiryDate.jsp" target="contents_1"><i class="fa fa-plus-circle" ></i> Case to Case OD Analysis By Expiry Date</a>	
					<a href="../MIS/SIngleAccountAction.jsp" target="contents_1"><i class="fa fa-plus-circle" ></i> Single Account Action</a>
					<a href="../MIS/RecoveryAccountByTodo.jsp" target="contents_1"><i class="fa fa-download" ></i> WCL,NCL & Others</a>					
			        <a href="../LMS/OverdueReport.jsp" target="contents_1"><i class="fa fa-download" ></i> Overdue Report </a>			       	
			        <a href="../MIS/ToDOList.jsp" target="contents_1" class="notification"><i class="fa fa-user-plus" ></i>To Do List <span class="badge" id="notification_todo"></span></a>
			        
					</div>
			   </div>
			   
			<div class="dropdown">
				<button class="dropbtn"> Circular <i class="fa fa-caret-down"></i>
				</button>
				<div class="dropdown-content">
				    <a href="../HRM/OfficeOrder.jsp" target="contents_1"><i class="fa fa-user-plus" style="font-size: 15px"></i>Upload Office Order</a>
				    <a href="../HRM/DownloadOfficeOrder2.jsp" target="contents_1"><i class="fa fa-download" style="font-size: 15px"></i> View Office Order</a>
				    <!-- <a href="../HRM/DownloadOfficeOrder.jsp" target="contents_1"><i class="fa fa-download" style="font-size: 15px"></i> View Office Order(Search)</a> -->
				     
				    
				</div>
				
				
			</div>
						
			  															
		</div>
		<div>
			<iframe height="800px" width="89.4%" src="../MIS/ToDOList.jsp" name="contents_1" frameBorder="0" style="border: 1px solid green;"> </iframe>
			<iframe height="800px" width="10%" src="../Aside.jsp" name="contents_2" style="border: 1px solid green;"></iframe>
		</div>
		
	</center>
	<footer>
	<div style="text-align: center;">
            <p>Copyright &#xA9; 2023.
              <strong>Design & Developed By ICT Department, <a href="http://www.bhbfc.gov.bd/" target="_blank">BHBFC.</a></strong>
              All Rights Reserved.</p>              
        </div>
    </footer>
    
</body>
</html>