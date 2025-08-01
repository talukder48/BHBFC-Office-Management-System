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
	//Redirect();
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

		 
		 
		<div class="topnav" style="align: center">
		              <a class="active" href="ManagementInformationMDs.jsp"><i class="fa fa-fw fa-home" ></i>Home</a> 	
		        <div class="dropdown">
				<button class="dropbtn"> Law  <i class="fa fa-caret-down"></i>
				</button>
				<div class="dropdown-content">								
			       <a href="../LMS/List-Lawsuit.jsp" target="contents_1"><i class="fa fa-plus-circle" ></i> Loan Lawsuits  </a>
				</div>
			</div>	      
		              
		       <div class="dropdown">
					<button class="dropbtn">LMS Report<i class="fa fa-caret-down"></i></button>
					<div class="dropdown-content">
					<a href="../LMS/List-SearchAccount.jsp" target="contents_1"><i class="fa fa-plus-circle" ></i> Find Loan A/C </a>
					<a href="../LMS/PersonalLedgerStmt.jsp" target="contents_1"><i class="fa fa-download" ></i> Personal Ledger Stmt </a>
					<a href="../LMS/PersonalLedgerStmtBulk.jsp" target="contents_1"><i class="fa fa-download" ></i> Personal Ledger Stmt. [Bulk] </a>
					<a href="../LMS/StandaredRescheduledEMICalculation.jsp" target="contents_1"><i class="fa fa-download" ></i> RS Calculation Sheet</a>						
					<a href="../LMS/PersonalLedgerStmtBulk110.jsp" target="contents_1"><i class="fa fa-download" ></i> Personal Ledger Stmt. [2001-2018] </a>									
					<a href="../LMS/ClosingReportConsolidated.jsp" target="contents_1"><i class="fa fa-download" ></i> Branch Wise consolidated Report </a>
					<a href="../LMS/ClosingReportBranch.jsp" target="contents_1"><i class="fa fa-download" ></i> Product Wise  Report </a>
											
					<a href="../OMS/CollectionByAPI.jsp" target="contents_1"><i class="fa fa-download" ></i> Online Collection Report</a>			
					</div>
			   </div>
			   
			   
			   <div class="dropdown">
					<button class="dropbtn">Management Information System<i class="fa fa-caret-down"></i></button>
					<div class="dropdown-content">
					<a href="AchivementData.jsp" target="contents_1"><i class="fa fa-download" ></i> Achievement Data</a>			
			        <a href="BranchWiseReporting.jsp" target="contents_1"><i class="fa fa-download" ></i> Branch Wise Report</a>								
					<a href="ZoneWiseReporting.jsp" target="contents_1"><i class="fa fa-download" ></i> Zone Wise Report</a>	
					<a href="SummaryReportItemWise.jsp" target="contents_1"><i class="fa fa-download" ></i> Summary Report</a>  
					<a href="PerformanceSummary.jsp" target="contents_1"><i class="fa fa-download" ></i> Top 10 Summary</a> 
					<a href="Others.jsp" target="contents_1"><i class="fa fa-download" ></i> Other Reports</a> 
					</div>
			   </div>
			   
			    <div class="dropdown">
					<button class="dropbtn">Smart Recovery <i class="fa fa-caret-down"></i></button>
					<div class="dropdown-content">
					<a href="RecoveryAccountList.jsp" target="contents_1"><i class="fa fa-download" ></i> Case to Case OD Analysis (Default)</a>
					<a href="RecoveryAccountListByInstallment.jsp" target="contents_1"><i class="fa fa-download" ></i> Case to Case OD Analysis By Installment</a>
					<a href="RecoveryAccountListByAmount.jsp" target="contents_1"><i class="fa fa-download" ></i> Case to Case OD Analysis By Amount</a>	
					<a href="RecoveryAccountListByExpiryDate.jsp" target="contents_1"><i class="fa fa-download" ></i> Case to Case OD Analysis By Expiry Date</a>
					<a href="../MIS/RecoveryAccountByTodo.jsp" target="contents_1"><i class="fa fa-download" ></i> WCL,NCL & Others</a>
					<a href="../MIS/SIngleAccountAction.jsp" target="contents_1"><i class="fa fa-download" ></i> Single Account Action</a>
					<a href="../LMS/ClosingReportByProduct.jsp" target="contents_1"><i class="fa fa-download" ></i> Branch Status </a>						
			        <a href="../LMS/OverdueReport.jsp" target="contents_1"><i class="fa fa-download" ></i> Overdue Report </a>	
			        <a href="../MIS/ToDOList.jsp" target="contents_1" class="notification"><i class="fa fa-user-plus" ></i>To Do List </a>
					</div>
			   </div>
			   
			   
			   
			<div class="dropdown">
				<button class="dropbtn"> Circular <i class="fa fa-caret-down"></i>
				</button>
				<div class="dropdown-content">
				    <a href="../HRM/OfficeOrder.jsp" target="contents_1"><i class="fa fa-user-plus" style="font-size: 15px"></i>Upload Office Order</a>
				    <a href="../HRM/DownloadOfficeOrder2.jsp" target="contents_1"><i class="fa fa-download" style="font-size: 15px"></i> View Office Order</a>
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
            <p>Copyright &#xA9; 2019.
              <strong>Design & Developed By ICT Department, <a href="http://www.bhbfc.gov.bd/" target="_blank">BHBFC.</a></strong>
              All Rights Reserved.</p>              
        </div>
    </footer>
    
</body>
</html>