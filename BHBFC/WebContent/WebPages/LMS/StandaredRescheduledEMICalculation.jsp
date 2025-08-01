<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>

<link rel="stylesheet" href="//code.jquery.com/ui/1.12.1/themes/base/jquery-ui.css">
<link rel="stylesheet" href="/resources/demos/style.css">
<script src="https://code.jquery.com/jquery-1.12.4.js"></script>
<script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>

</head>
<style> 
body {
  background-color: #cccccc;
 /*  background-image: url('../../Media/bg6.jpg') ;
  background-repeat: repeat;
  background-size: /* 300px 100px   auto ; */
}

 {
	box-sizing: border-box;
}

input[type=text],select,textarea {
	width: 100%;
	padding: 12px;
	border: 1px solid #ccc;
	border-radius: 4px;
	resize: vertical;
}

label {
	padding: 12px 12px 12px 0;
	display: inline-block;
}

input[type=submit] {
	background-color: #4CAF50;
	color: white;
	padding: 12px 20px;
	border: none;
	border-radius: 4px;
	cursor: pointer;
	float: left;
}

input[type=submit]:hover {
	background-color: #45a049;
}

.container {
	border-radius: 5px;
	background-color: #FAE5D3;
	padding: 20px;
}

.col-25 {
	float: left;
	width: 15%;
	margin-top: 6px;
}
.col-15{
float: left;
	width: 20%;
	margin-top: 6px;
}
.col-45{
float: left;
	width: 20%;
	margin-top: 6px;
}

.col-75 {
	float: left;
	width: 40%;
	margin-top: 6px;
}



/* Clear floats after the columns */
.row:after {
	content: "";
	display: table;
	clear: both;
}

/* Responsive layout - when the screen is less than 600px wide, make the two columns stack on top of each other instead of next to each other */
@media screen and (max-width: 600px) {
	.col-25,.col-75,input[type=submit] {
		width: 100%;
		margin-top: 0;
	}
}


.alert {
	padding: 20px;
	background-color: #f44336;
	color: white;
}

.closebtn {
	margin-left: 15px;
	color: white;
	font-weight: bold;
	float: right;
	font-size: 22px;
	line-height: 20px;
	cursor: pointer;
	transition: 0.3s;
}

.closebtn:hover {
	color: black;
}

.alert {
	padding: 20px;
	background-color: #f44336;
	color: white;
}

.closebtn {
	margin-left: 15px;
	color: white;
	font-weight: bold;
	float: right;
	font-size: 22px;
	line-height: 20px;
	cursor: pointer;
	transition: 0.3s;
}

.closebtn:hover {
	color: black;
}

/* Tax Button  */

.taxButton {
  display: inline-block;
  border-radius: 4px;
  background-color: #4CAF50;
  border: none;
  color: #FFFFFF;
  text-align: center;
  font-size: 15px;
  padding: 10px;
  width: 150px;
  transition: all 0.5s;
  cursor: pointer;
  margin: 5px;
}

.taxButton {
  background-color: #ffe6e6; 
  color: black; 
  border: 2px solid #008CBA;
}

.taxButton span {
  cursor: pointer;
  display: inline-block;
  position: relative;
  transition: 0.3s;
}

.taxButton span:after {
  content: '\00bb';
  position: absolute;
  opacity: 0;
  top: 0;
  right: -20px;
  transition: 0.3s;
  
}

.taxButton:hover {
  background-color: #4CAF50;
  color: white;
}
.taxButton:hover span {
  padding-right: 25px;
}

.taxButton:hover span:after {
  opacity: 1;
  right: 0;
}

</style> 

<script type="text/javascript">
var DataMap="";
function SetValue(key,value,itemsl){
	if(itemsl=='L'){
		var Node ='"'+ key+'"'+":"+'"'+value+'"';
	}
	else{
		var Node ='"'+ key+'"'+":"+'"'+value+'"'+",";
	}
	DataMap=DataMap+Node;
   }
	function clear(){
		DataMap="";
	}
	function xmlFinal(){
		DataMap="{"+DataMap+"}";
  }
	var availableTags=[];
	$( function() {	 
		  $( "#LoanCode" ).autocomplete({
		    source: availableTags
		  });
	} );
	function fetchLoanData(){
		
	    clear();	
		SetValue("LoggedBranch", document.getElementById("BranchCode").value,"N");
		SetValue("Class", "LmsEntryValidation","N");
		SetValue("Method", "FetchLoanAccountList","L");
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
					var item_srting=obj.ACCOUNTSLIST;	
					 var item_arrayList = item_srting.split('#');
					 for(var i = 0; i < item_arrayList.length; i++) {
						    var item_keyValue = item_arrayList[i].split(':');
						    availableTags.push(item_keyValue[0]);						    
					 }				 
				}
		});		  			
	}
function initValues(){
	var dt = new Date();
	var user = "<%= session.getAttribute("User_Id")%>";
	var usr_brn = "<%= session.getAttribute("BranchCode")%>";	
	document.getElementById("BranchCode").value=usr_brn;
	fetchLoanData();
	document.getElementById("LoanCode").focus();
}

function LoanCodeValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
	clear();
	var string=document.getElementById("LoanCode").value;
	document.getElementById("LoanCode").value=string.padStart(13, '0');
	SetValue("OfficeCode", document.getElementById("BranchCode").value,"N");
	SetValue("LoanCode", document.getElementById("LoanCode").value,"N");
	SetValue("Class", "LmsEntryValidation","N");
	SetValue("Method", "FetchBorrowerName","L");	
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
				document.getElementById("LoanCode").focus();	
			} else {
				if (obj.NAME1!=null) {
						    document.getElementById("BorrowerName").value=obj.NAME1;								    
							document.getElementById("PrincipalBal").focus();
					  }						
				else{
					    alert("Invalid account number");
						document.getElementById("LoanCode").focus();	
				}
				
			}		
	  });												
}
}

function YearValidation(event)
{
	if (event.keyCode == 13 || event.which == 13) {
		document.getElementById("MonthCode").focus();
	}
}

function MonthCodeValidation(event)
{
	if (event.keyCode == 13 || event.which == 13) {
		document.getElementById("ReportType").focus();
	}
}
$(function() {
	$("#RescheduleDate").datepicker({
		dateFormat : 'dd-M-yy'
	});
});

function ViewAllReport()
{	    
	   
	var usr_brn = "<%= session.getAttribute("BranchCode")%>";	
	var DataString="loggedBranch="+usr_brn+
	"&BranchCode="+document.getElementById("BranchCode").value+
	"&ReportType="+document.getElementById("ReportType").value+
	"&LoanCode="+document.getElementById("LoanCode").value+
	"&PrincipalBal="+document.getElementById("PrincipalBal").value+
	"&IntBalance="+document.getElementById("IntBalance").value+
	"&IntRate="+document.getElementById("IntRate").value+
	"&RescheduleDate="+document.getElementById("RescheduleDate").value+
	"&TimeExtension="+document.getElementById("TimeExtension").value;
	
		var xhttp = new XMLHttpRequest();		
		xhttp.open("POST", "DataSearchingServlet?"+DataString, true);
		
		xhttp.responseType = "blob";
		xhttp.onreadystatechange = function () {
		    if (xhttp.readyState === 4 && xhttp.status === 200) {
		        var filename = "Report_"+ document.getElementById("ReportType").value +".pdf";
		        if (typeof window.chrome !== 'undefined') {
		            // Chrome version
		            var link = document.createElement('a');
		            link.href = window.URL.createObjectURL(xhttp.response);		       
		            window.open(link.href);		            
		            //link.download = "PdfName-" + new Date().getTime() + ".pdf";
		            //link.click();
		        } else if (typeof window.navigator.msSaveBlob !== 'undefined') {
		            // IE version
		            var blob = new Blob([xhttp.response], { type: 'application/pdf' });
		            window.navigator.msSaveBlob(blob, filename);
		           // window.open(window.navigator.msSaveBlob(blob, filename));
		        } else {
		            // Firefox version
		            var file = new File([xhttp.response], filename, { type: 'application/force-download' });
		            window.open(URL.createObjectURL(file));		            
		        }
		    }
		};
		xhttp.send();			
}
</script>
</head>
<body onload="initValues()">
		<center>
		<h2 style="color:#006600;">Reschedule Calculation Sheet </h2>
		
		<div class="container">
		<fieldset>	
		   <legend>Report Parameter</legend> 
		   
		     <div class="row">
					<div class="col-15">
						<label for="BranchCode">Office Code</label>
					</div>
					<div class="col-25">
						<input type="text" id="BranchCode" name="BranchCode" >
					</div>	
					<div class="col-15">
						<label for="BorrowerName">Borrower Name</label>
					</div>
					<div class="col-25">
						<input type="text" id="BorrowerName" name="BorrowerName" readonly style="width: 320px;" >
					</div>																													
				 </div>
 
		      
		       <div class="row">
						<div class="col-15">
						<label for="LoanCode">Loan Code[13 digit]</label>
					</div>
					<div class="col-25">
						<input type="text" id="LoanCode" name="LoanCode" onkeypress="LoanCodeValidation(event)">
					</div>
					 <div class="col-75">
						<label> NB: Please Enter after giving 13 digit LOAN CODE !!!</label>
					</div>			
				 </div>	
				
				<div class="row">
					<div class="col-15">
						<label for="PrincipalBal">Principal Balance</label>
					</div>
					<div class="col-25">
						<input type="text" id="PrincipalBal" name="PrincipalBal" >
					</div>	
					<div class="col-15">
						<label for="IntBalance">Interest Balance</label>
					</div>
					<div class="col-25">
						<input type="text" id="IntBalance" name="IntBalance"  >
					</div>																													
				 </div>
				 
				 
				 <div class="row">
					<div class="col-15">
						<label for="IntRate">Interest Rate(%)</label>
					</div>
					<div class="col-25">
						<input type="text" id="IntRate" name="IntRate" >
					</div>	
					<div class="col-15">
						<label for="RescheduleDate">Re-Schedule Start Date</label>
					</div>
					<div class="col-25">
						<input type="text" id="RescheduleDate" name="RescheduleDate"  >
					</div>																													
				 </div>
				
				<div class="row">
					<div class="col-15">
						<label for="TimeExtension">Time Extension(Months)</label>
					</div>
					<div class="col-25">
						<input type="text" id="TimeExtension" name="TimeExtension" >
					</div>																																	
				 </div>
																				
				<div class="row">
					<div class="col-15">
							<label for="ReportType">Report Type</label>
					</div>
					<div class="col-45">
						<select id="ReportType" name="ReportType"   style="width: 320px;">							
							<option value="StdRescheduleCalculation">View Reschedule Calculation(Office Part)</option>
							<option value="StdRescheduleCalculationClient">View Reschedule Calculation(Borrower Part)</option>
						</select>
					</div>
				</div>
				
				</fieldset>
				<div class="row">
					<div class="col-25">
						<label for="report_download"></label>
					</div>
					<div class="col-25">
						<label for="report_download"></label>
					</div>
					<div class="col-25">
						<label for="report_download"></label>
					</div>
					<div class="col-75">
						<input type="submit" id="report_download" value="View Calculation" onclick="ViewAllReport()" > <br>
					</div>
					
				</div>													
		</div>
 	
	</center>
</body>
</html>