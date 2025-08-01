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
<title>Bangladesh House Building Finance Corporation</title>

<script type="text/javascript">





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
function clear(){
	DataMap="";
}

function InitValues(){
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
	else if(userRole!="0"){
		LogOut();	
	}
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
	overflow: auto;
	align: center;
	width: 100%;
	height:55px;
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
  
}

.dropdown .dropbtn {
  font-size: 16px;  
  border: none;
  outline: none;
  color: white;
  padding: 18px 16px;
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
</style>
</head>
<body onload="InitValues()">
	<center>
	 <!--Ref: ERA Info Tech
	 URL: 
	  -->
<div class="header">
    <img src="../../Media/HeaderNew.png" alt=""/>
    
</div>
		 
		 
		<div class="topnav" style="align: center">
		              <a class="active" href="BranchHome.jsp"><i class="fa fa-fw fa-home" ></i>Home</a> 	
		              
		      
		       <div class="dropdown">
					<button class="dropbtn">LMS[Report] <i class="fa fa-caret-down"></i></button>
					<div class="dropdown-content">	
					<a href="../LMS/LoanAccountsSerach.jsp" target="contents_1"><i class="fa fa-download" ></i> Find Loan A/C </a>
					<a href="../LMS/PersonalLedgerStmt.jsp" target="contents_1"><i class="fa fa-download" ></i> Personal Ledger Stmt. </a>
					<a href="../LMS/LoanLadgerSummary.jsp" target="contents_1"><i class="fa fa-download" ></i> Loan Ledger Stmt. </a>
					<a href="../LMS/DisburseValidation.jsp" target="contents_1"><i class="fa fa-download" ></i> Validation (Run Report) </a>
					<a href="../LMS/ClassificationReport.jsp" target="contents_1"><i class="fa fa-download" ></i> Report[16,25,59,Misc] </a>	
					<a href="../AIS/rlmsreport.jsp" target="contents_1"><i class="fa fa-download" ></i> Branch Balance Status </a>										
					<hr style="width:100%;text-align:left;margin-left:0">															
					<a href="CollectionByBEFTN.jsp" target="contents_1"><i class="fa fa-download" ></i> Bank Collection[HO]</a>
																					
					</div>
			   </div>
					  
			 
			
			
			<div class="dropdown">
				<button class="dropbtn">GAS[Report] <i class="fa fa-caret-down"></i></button>
				<div class="dropdown-content">									
					<a href="../AIS/rvoucherprintmodule.jsp" target="contents_1"><i class="fa fa-download" ></i> Voucher Print  </a>
					<a href="../AIS/rcashbookprint.jsp" target="contents_1"><i class="fa fa-download" ></i> Cash Book </a>	
					<a href="../AIS/rglstatementprint.jsp" target="contents_1"><i class="fa fa-download" ></i> GL Statement </a>
					<a href="../AIS/rinterbranchreconcilation.jsp" target="contents_1"><i class="fa fa-download" ></i>  Reconciliation </a>
					<a href="../AIS/rinterbranchGap.jsp" target="contents_1"><i class="fa fa-download" ></i>  Inter Office Balance  </a>			
					<a href="../AIS/rglregisterprint.jsp" target="contents_1"><i class="fa fa-download" ></i> GL Register </a>
					<a href="../AIS/rfinancialstatementcashbasis.jsp" target="contents_1"><i class="fa fa-download" ></i> Financial Statement(Cash Basis)</a>
					<a href="../AIS/rfinancialstatement.jsp" target="contents_1"><i class="fa fa-download" ></i> Financial Statement(Accrual Basis)</a>
					<hr style="width:100%;text-align:left;margin-left:0">
					 <a href="../AIS/rchartofaccounts.jsp" target="contents_1"> <i class="fa fa-download"></i> Chart of Accounts </a>
					 <a href="../AIS/rglregisterprintfinal.jsp" target="contents_1"><i class="fa fa-download" ></i> GL Register[Final]</a>								
					 <a href="../AIS/rfinancialstatementfinal.jsp" target="contents_1"><i class="fa fa-download" ></i> Financial Statement[Final]</a>			
								
				</div>
			</div>
			
			<div class="dropdown">
					<button class="dropbtn">Closing Report<i class="fa fa-caret-down"></i></button>
					<div class="dropdown-content">		
					    <a href="../LMS/ClosingReportByProduct.jsp" target="contents_1"><i class="fa fa-download" ></i> Product Wise  Report </a>
						<a href="../LMS/ClosingReportConsolidated.jsp" target="contents_1"><i class="fa fa-download" ></i> Branch Wise consolidated Report </a>
						<a href="../LMS/ClosingReportByNature.jsp" target="contents_1"><i class="fa fa-download" ></i> Branch Wise Report By Nature </a>						
						<a href="../LMS/ClosingReportByProduct.jsp" target="contents_1"><i class="fa fa-download" ></i> Product Wise  Report </a>
						
											    		
					</div>
				</div>
			<div class="dropdown">
				<button class="dropbtn"> Circular <i class="fa fa-caret-down"></i>
				</button>
				<div class="dropdown-content">
				    <a href="../HRM/DownloadOfficeOrder2.jsp" target="contents_1"><i class="fa fa-download" style="font-size: 15px"></i> View Office Order</a>
				</div>
				
				
			</div>
						
			  															
		</div>
		<div>
			<iframe height="800px" width="89.4%" src="../Welcome.jsp" name="contents_1" frameBorder="0" style="border: 1px solid green;"> </iframe>
			<iframe height="800px" width="10%" src="../Aside.jsp" name="contents_2" style="border: 1px solid green;"></iframe>
		</div>
		
	</center>
	<footer>
	<div style="text-align: center;">
            <p>Copyright &#xA9; 2019.
              <strong>Design & Developed By ICT Department, <a href="http://www.bhbfc.gov.bd/" target="_blank">BHBFC.</a></strong>
              All Rights Reserved.</p>              
        </div>
    </footer>
    
</body>
</html>