<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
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
	background-color: #85adad;
	padding: 20px;
}
.col-25 {
	float: left;
	width: 40%;
	margin-top: 6px;
}
.col-15{
float: left;
	width: 20%;
	margin-top: 6px;
}
.col-45{
float: left;
	width: 46%;
	margin-top: 6px;
}
.col-75 {
	float: left;
	width: 50%;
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
<link href="//ajax.googleapis.com/ajax/libs/jqueryui/1.11.4/themes/start/jquery-ui.min.css" rel="stylesheet">
<script src="//ajax.googleapis.com/ajax/libs/jquery/1.12.4/jquery.min.js"></script>
<script src="//ajax.googleapis.com/ajax/libs/jqueryui/1.11.4/jquery-ui.min.js"></script>
<script src="https://code.jquery.com/jquery-1.12.4.js"></script>
<script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>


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

	
	   function LoadBranchList(){

	    	clear();	
	    	SetValue("Class", "AccontingParameterSetup","N");
	    	SetValue("Method", "GetBranchList","L");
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
	    				var item_srting=obj.BRANCH_LIST;	
	    				var select = document.getElementById("NewBranch");                  
	    				 var item_arrayList = item_srting.split(',');
	    				 for(var i = 0; i < item_arrayList.length; i++) {
	    					 item_arrayList[i] = item_arrayList[i].replace("/^\s*/", "").replace("/^\s*/", "");							 
	    					    var item_keyValue = item_arrayList[i].split(':');
	    					    var option = document.createElement("option");
	    					    option.value=item_keyValue[0] +"#"+ item_keyValue[1];
	    					    option.text=item_keyValue[1];	
	    					    select.add(option, null);				   				   
	    				 }
	    			}
	    	});			
	    }	
	
function initValues(){
	LoadBranchList();
	var dt = new Date();
	var user = "<%= session.getAttribute("User_Id")%>";
	document.getElementById("BranchCode").value="<%= session.getAttribute("BranchCode")%>";	
	document.getElementById("Year").value=dt.getFullYear();	
	const months = ["JAN", "FEB", "MAR","APR", "MAY", "JUN", "JUL", "AUG", "SEP", "OCT", "NOV", "DEC"];
	var current_datetime = new Date()
	entdOn = current_datetime.getDate() + "-" + months[current_datetime.getMonth()] + "-" + current_datetime.getFullYear()
	document.getElementById("MonthCode").value = dt.getMonth()+1; 		
	document.getElementById("EmpID").focus();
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
	$("#ReleaseDate").datepicker({
		dateFormat : 'dd-M-yy'
	});
});
function GenerateReport(){
    
	   
	var usr_brn = "<%= session.getAttribute("BranchCode")%>";	
	var DataString="loggedBranch="+usr_brn+"&ReportType="+document.getElementById("ReportType").value+
	"&MonthCode="+document.getElementById("MonthCode").value+
	"&Year="+document.getElementById("Year").value+
	"&EmpID="+document.getElementById("EmpID").value+
	"&CLinDays="+document.getElementById("CLinDays").value+
	"&LunchSubdayinDays="+document.getElementById("LunchSubdayinDays").value+
	"&LunchSubdayinDetails="+document.getElementById("LunchSubdayinDetails").value+
	"&ReleaseDate="+document.getElementById("ReleaseDate").value+
	"&ReleaseType="+document.getElementById("ReleaseType").value+
	"&NewBranch="+document.getElementById("NewBranch").value;
	
	
		var xhttp = new XMLHttpRequest();		
		xhttp.open("POST", "AdminReportServlet?"+DataString, true);
		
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
		<h2 style="color:#006600;">Last Payment Certificate</h2>
		
		<div class="container">
		<fieldset>
				<div class="row">
					<div class="col-15">
						<label for="BranchCode">Branch Code</label>
					</div>
					<div class="col-15">
						<input type="text" id="BranchCode" name="BranchCode"  readonly>
					</div>
				 <div class="col-15">
						<label for="Year">Year</label>
					</div>
					<div class="col-15">
						<input type="text" id="Year" name="Year" onkeypress="YearValidation(event)">
					</div>	
					
				</div>
				<div class="row">
					<div class="col-15">
							<label for="MonthCode"> Payment Month</label>
					</div>
					<div class="col-15">
						<select id="MonthCode" name="MonthCode"  onkeypress="MonthCodeValidation(event)" style="width: 245px;">
							<option value="1">January</option>
							<option value="2">February</option>
							<option value="3">March</option>
							<option value="4">April</option>
							<option value="5">May</option>
							<option value="6">June</option>
							<option value="7">July</option>
							<option value="8">August</option>
							<option value="9">September</option>
							<option value="10">October</option>
							<option value="11">November</option>
							<option value="12">December</option>
							
						</select>
					</div>
				</div>	
				
				
				<div class="row">
					<div class="col-15">
						<label for="EmpID">PF No</label>
					</div>
					<div class="col-15">
						<input type="text" id="EmpID" name="EmpID" >
					</div>
					 <div class="col-15">
							<label for="NewBranch">Posting Branch</label>
						</div>
						<div class="col-15">
						<select id="NewBranch" name="NewBranch" style="width: 245px;">						
						</select>
					</div>
					
				</div>			
				
				<div class="row">
					<div class="col-15">
						<label for="CLinDays">CL(in Days)</label>
					</div>
					<div class="col-15">
						<input type="text" id="CLinDays" name="CLinDays" >
					</div>
				 <div class="col-15">
						<label for="LunchSubdayinDays">Lunch Subsidy(in Days)</label>
					</div>
					<div class="col-15">
						<input type="text" id="LunchSubdayinDays" name="LunchSubdayinDays">
					</div>						
				</div>
				
				<div class="row">
					<div class="col-15">
						<label for="LunchSubdayinDetails">Lunch Subsidy Details </label>
					</div>
					<div class="col-25">
						<input type="text" id="LunchSubdayinDetails" name="LunchSubdayinDetails" >
					</div>	
					<div class="col-25">
						<label for="LunchSubdayinDetails"> Comma separated Days(like 1,2,3 ...n; n=4||04/03/22) </label>
					</div>
				</div>
				
								
				<div class="row">
				
					<div class="col-15">
						<label for="ReleaseDate">Release Date </label>
					</div>
					<div class="col-15">
						<input type="text" id="ReleaseDate" name="ReleaseDate" >
					</div>	
					
					<div class="col-15">
							<label for="ReleaseType">Release Type</label>
					</div>
					<div class="col-15">
						<select id="ReleaseType" name="ReleaseType" style="width: 245px;">
							<option value="B">Before Noon</option>
							<option value="A">After Noon</option>
						</select>
					</div>
				</div>
				
				<div class="row">
					<div class="col-15">
							<label for="ReportType">Report Type</label>
					</div>
					<div class="col-15">
						<select id="ReportType" name="ReportType"   style="width: 240px;">	
						   <option value="rLPC">LPC</option>	
						</select>
					</div>
				</div>
				
				
				</fieldset>
				<div class="row">
					<div class="col-25">
						<label for="report_download"></label>
					</div>
					<div class="col-75">
						<input type="submit" id="report_download" value="Download" onclick="GenerateReport()" > <br>
					</div>
				</div>													
		</div>
		<br><br><br>
			
	</center>
</body>
</html>