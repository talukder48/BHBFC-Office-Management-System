<!-- ***************************************************************************
|*			Project Name: 	Pension Management System						  *|
|*			Developer	: 	1. Mosharraf Hossain Talukder					  *|
|*					 		------------------------------					  *|
|*					      	ICT Department, HO BHBFC.						  *|
|*		    																  *|
|*																			  *|
*****************************************************************************-->

<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ page session="true" %>	
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<meta name="viewport" content="width=device-width, initial-scale=1">
<script src='https://kit.fontawesome.com/a076d05399.js'></script>
<link rel="shortcut icon" href="../../Media/bhbfc_icon.ico"> 
<script src="https://code.jquery.com/jquery-1.12.4.js"></script>
<script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>
<title>Bangladesh House Building Finance Corporation</title>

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
	height: 30px;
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
  padding: 3px 4px;
  text-decoration: none;
  display: block;
  text-align: left;
  min-width: 250px;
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
  background-color: #555;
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
  right: -25px;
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

<script type="text/javascript">
var operation="";
var DataMap="";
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
function initValues(){
	Redirect();
	fetchnotification();
}

function LogOut()
{
	var xhttp = new XMLHttpRequest();
	xhttp.onreadystatechange = function() {
		if (this.readyState == 4 && this.status == 200) {
			top.location = self.location.href = "../../";
		}
	};
	var DataString = "data=Class*LoginValidation,Method*LogOut";
	xhttp.open("POST", "HTTPValidator?" + DataString, true);
	xhttp.send();
		
}
function Redirect(){
	var userRole = "<%= session.getAttribute("USER_ROLE")%>";
	if(userRole=="null"){
		top.location = self.location.href = "../../";
	}
	else if(userRole=="A"||userRole=="F"){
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
/*     						document.getElementById("notification").innerHTML =obj.NOTIFICATION; */
    						document.getElementById("notification_transaction").innerHTML =obj.NOTIFICATION2;
    						//document.getElementById("notification").innerHTML =Number(obj.PURCHASE)+Number(obj.DISBURSE);
    					}   						
    			});  

    }

</script>
</head>
<body onload="initValues()">
	<center>
	<div class="header">
    <img src="../../Media/Header.png" alt=""/>
    
</div>
		
		<div class="topnav" style="height: 100%">
			  <a class="active" href="Pension.jsp"><i class="fa fa-fw fa-home" ></i>Home</a> 	
			
			<div class="dropdown">
				<button class="dropbtn">PPS[Entry]<i class="fa fa-caret-down"></i> </button>
				<div class="dropdown-content">
				    <a href="AddPenEmployee.jsp" target="contents_1"><i class="fa fa-user-plus" style="font-size: 15px"></i> Add Info (Pension)</a>
				    <a href="AddInharitance.jsp" target="contents_1"><i class="fa fa-user-plus" style="font-size: 15px"></i> Add Info (Inheritance)</a>
					<a href="AddPensionAllowance.jsp" target="contents_1"><i class="fa fa-plus-circle" ></i>Allowance</a>
					<a href="AddPensionDeduction.jsp" target="contents_1"> <i class="fa fa-minus-circle"></i>Deduction</a> 
				</div>
			</div>
									
			<div class="dropdown">
				<button class="dropbtn">PPS[Report] <i class="fa fa-caret-down"></i></button>
				<div class="dropdown-content">									
					<a href="DownloadPensionReport.jsp" target="contents_1"><i class="fa fa-download" style="font-size: 15px"></i> Monthly Report</a>
					<a href="PensionCertificate.jsp" target="contents_1"><i class="fa fa-download" style="font-size: 15px"></i> Yearly Report</a>	
					<a href="DownloadPensionBonusReport.jsp" target="contents_1"><i class="fa fa-download" style="font-size: 15px"></i> Bonus Report</a>
					<a href="../OMS/ReportModule.jsp" target="contents_1"><i class="fa fa-download" style="font-size: 15px"></i> All Salary Report</a> 							
				</div>
			</div>		
			
			<div class="dropdown">
					<button class="dropbtn">ELMS<i class="fa fa-caret-down"></i></button>
					<div class="dropdown-content">							
					    <a href="../ELMS/eEmployeeLoanDisburse.jsp" target="contents_1"><i class="fa fa-plus-circle" ></i> Disburse Entry </a>
						<a href="../ELMS/eDeductionEntry.jsp" target="contents_1"> <i class="fa fa-plus-circle"></i> Re-Payment Entry</a>
						<a href="../ELMS/eVoucherEntry.jsp" target="contents_1"> <i class="fa fa-plus-circle"></i> Voucher Entry</a>
						<a href="../ELMS/elmsValidation.jsp" target="contents_1"> <i class="fa fa-download"></i> Validation Report</a>	
						<a href="../ELMS/ElmsStatement.jsp" target="contents_1"> <i class="fa fa-download"></i> Statement</a>	
						
					</div>
			</div>
			
			<div class="dropdown">
				<button class="dropbtn">GAS[Entry] <i class="fa fa-caret-down"></i></button>
				<div class="dropdown-content">	
				   <!-- <a href="../AIS/ebranchwiseitemcreation.jsp" target="contents_1"><i class="fa fa-user-plus" ></i> Item Creation Entry </a> -->
					<a href="../AIS/ebranchglcreation.jsp" target="contents_1"><i class="fa fa-user-plus" ></i> GL Creation Entry </a>		
					<!-- <a href="eglopeningbalance.jsp" target="contents_1"><i class="fa fa-user-plus" ></i>GL Opening Balance </a> -->
					<hr style="width:100%;text-align:left;margin-left:0">						
					<a href="../AIS/evoucherentryformselect.jsp" target="contents_1"><i class="fa fa-user-plus" ></i> Head Wise Entry [Select]</a>	
					<a href="../AIS/evoucherentryformsearch.jsp" target="contents_1"><i class="fa fa-user-plus" ></i> Head Wise Entry [Search]</a>	
 					<a href="../AIS/etransactionentityedit.jsp" target="contents_1"><i class="fa fa-user-plus" ></i> Transaction Entity Edit</a> 	
 					<!-- <a href="../AIS/evoucherentryitem.jsp" target="contents_1"><i class="fa fa-user-plus" ></i> Item Wise Entry </a>  -->											
					 	
					<hr style="width:100%;text-align:left;margin-left:0">
					<a  href="../AIS/etransactionvalidation.jsp" target="contents_1"><i class="fa fa-user-plus" ></i>Entry Validation </a>
					<a  href="../AIS/etransactionauthorization.jsp" target="contents_1" class="notification"><i class="fa fa-user-plus" ></i>Entry Authorization <span class="badge" id="notification_transaction"></span></a>																		 					
					<!-- <a href="eautopostprms.jsp" target="contents_1"><i class="fa fa-user-plus" ></i> Auto Posting[PRMS] </a> -->
					
				</div>
			</div>
		    	
			
			
			<div class="dropdown">
				<button class="dropbtn">GAS[Report] <i class="fa fa-caret-down"></i></button>
				<div class="dropdown-content">									
					<a href="../AIS/rvoucherprintmodule.jsp" target="contents_1"><i class="fa fa-download" ></i> Voucher Print  </a>
					<a href="../AIS/rcashbookprint.jsp" target="contents_1"><i class="fa fa-download" ></i> Cash Book </a>	
					<a href="../AIS/rglstatementprint.jsp" target="contents_1"><i class="fa fa-download" ></i> GL Statement </a>
					<a href="../AIS/rglregisterprint.jsp" target="contents_1"><i class="fa fa-download" ></i> GL Register </a>
					<a href="../AIS/rfinancialstatement.jsp" target="contents_1"><i class="fa fa-download" ></i> Financial Statement</a>
					<hr style="width:100%;text-align:left;margin-left:0">
					 <a href="../AIS/rchartofaccounts.jsp" target="contents_1"> <i class="fa fa-download"></i> Chart of Accounts </a>
					 <a href="../AIS/rglregisterprintfinal.jsp" target="contents_1"><i class="fa fa-download" ></i> GL Register[Final]</a>	
					 <a href="../AIS/rfinancialstatementfinal.jsp" target="contents_1"><i class="fa fa-download" ></i> Financial Statement[Final]-Accrual</a>
					 															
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
            <p>Copyright &#xA9; 2020-21.
              <strong>Design & Developed By ICT Department, <a href="http://www.bhbfc.gov.bd/" target="_blank">BHBFC.</a></strong>
              All Rights Reserved.</p>              
        </div>
    </footer>
</body>
</html>
