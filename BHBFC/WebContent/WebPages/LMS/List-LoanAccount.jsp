
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ page session="true"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<!-- bootstrap -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-1BmE4kWBq78iYhFldvKuhfTAU6auU8tT94WrHftjDbrCEXSU1oBoqyl2QvZ6jIW3"
	crossorigin="anonymous">


<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">

<link rel="stylesheet"
	href="//code.jquery.com/ui/1.12.1/themes/base/jquery-ui.css">
<link rel="stylesheet" href="/resources/demos/style.css">
<script src="https://code.jquery.com/jquery-1.12.4.js"></script>
<script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>
<title>Entry Form</title>
<link rel="stylesheet"
	href="//code.jquery.com/ui/1.12.1/themes/base/jquery-ui.css">
<link rel="stylesheet" href="/resources/demos/style.css">
<script src="https://code.jquery.com/jquery-1.12.4.js"></script>
<script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>





<title>Case to Case Law List</title>
<style>

/* .datepicker
{ 
    width: 10.5em;
    height: 2.5em;
} */
body {
	/*  background-image: url('../../Media/bg6.jpg') ;
  background-repeat: no-repeat;
  background-size:  /* 300px 100px    auto ; */
	background-color: #cccccc;
}

{
box-sizing




:


 


border-box




;
}
table {
	width: 100%;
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

input[type=buttonaccept] {
	background-color: #02a820;
	color: white;
	padding: 12px 20px;
	border: none;
	border-radius: 4px;
	cursor: pointer;
	float: middle;
	text-align: center;
	readonly: true;
}

input[type=buttondel] {
	background-color: #ff5e6b;
	color: white;
	padding: 12px 20px;
	border: none;
	border-radius: 4px;
	cursor: pointer;
	float: middle;
	text-align: center;
	readonly: true;
}

input[type=buttonview] {
	background-color: #006ff7;
	color: white;
	padding: 12px 20px;
	border: none;
	border-radius: 4px;
	cursor: pointer;
	float: middle;
	text-align: center;
	readonly: true;
	display: inline-block;
}

input[type=text], select, textarea {
	color: black;
	padding: 4px 4px;
	border: none;
	border-radius: 1px;
	width: 100%;
	cursor: pointer;
	float: left;
}

input[type=submit]:hover {
	background-color: #45a049;
}

table, th, td {
	border: solid 1px #000000;
	border-collapse: collapse;
	padding: 4px 8px;
	text-align: center;
	float: center;
}

.gridcontainer {
	/* 	background-color: #82a8bf;  */
	/* 	background-color: #ccddff; 
 */
	
}

.backButton {
	display: inline-block;
	border-radius: 4px;
	background-color: #4CAF50;
	border: none;
	color: #FFFFFF;
	text-align: center;
	font-size: 13px;
	padding: 2px;
	width: 150px;
	transition: all 0.5s;
	cursor: pointer;
	margin: 5px;
}

.backButton {
	background-color: #ffe6e6;
	color: black;
	border: 2px solid #008CBA;
}

.backButton span {
	cursor: pointer;
	display: inline-block;
	position: relative;
	transition: 0.3s;
}

.backButton span:after {
	content: '\00ab';
	position: absolute;
	opacity: 0;
	top: 0;
	left: -20px;
	transition: 0.3s;
}

.backButton:hover {
	background-color: #4CAF50;
	color: white;
}

.backButton:hover span {
	padding-left: 25px;
}

.backButton:hover span:after {
	opacity: 1;
	left: 0;
}

.containerheader {
	background-color: #586973; //#3
	CB371 border-radius: 2px;
	padding: 2px;
	color: white;
}

.container {
	/*  	background-color: #82a8bf;  */
	background-color: #FAE5D3;
	border-radius: 5px;
	padding: 20px;
}

.containerfooter {
	background-color: #82a8bf
}

.col-15 {
	float: left;
	width: 20%;
}

.col-20 {
	float: left;
	width: 20%;
}

.colr-15 {
	float: right;
	width: 15%;
	margin-right: 50px;
}

.colr-20 {
	float: left;
	width: 28%;
}

.col-25 {
	float: left;
	width: 40%;
}

.col-35 {
	float: left;
	width: 30%;
	margin-top: 6px;
}

.col-75 {
	float: left;
	width: 24%;
}

.col-50 {
	float: left;
	width: 13%;
}

.col-80 {
	float: left;
	width: 52%;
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
	.col-25, .col-75, input[type=submit] {
		width: 100%;
		margin-top: 0;
	}
}

.autocomplete-items {
	position: absolute;
	border: 1px solid #d4d4d4;
	border-bottom: none;
	border-top: none;
	z-index: 99;
	left: 40px;
	right: 0;
	width: 300px
}

.autocomplete-items div {
	padding: 10px;
	cursor: pointer;
	background-color: #fff;
	border-bottom: 1px solid #d4d4d4;
}

.autocomplete-items div:hover {
	background-color: #e9e9e9;
}

.autocomplete-active {
	background-color: DodgerBlue !important;
	color: #ffffff;
}

.autocomplete-items {
	position: absolute;
	border: 1px solid #d4d4d4;
	border-bottom: none;
	border-top: none;
	z-index: 99;
	top: 100%;
	left: 0;
	right: 0;
}

.autocomplete-items div {
	padding: 10px;
	cursor: pointer;
	background-color: #fff;
	border-bottom: 1px solid #d4d4d4;
}

.autocomplete-items div:hover {
	background-color: #e9e9e9;
}

.autocomplete-active {
	background-color: DodgerBlue !important;
	color: #ffffff;
}

#loaderDiv {
	position: absolute;
	left: 50%;
	top: 40%;
	z-index: 1;
	width: 120px;
	height: 120px;
	margin: -76px 0 0 -76px;
	border: 16px solid #f3f3f3;
	border-radius: 50%;
	border-top: 16px solid #3498db;
	-webkit-animation: spin 2s linear infinite;
	animation: spin 2s linear infinite;
}

#loaderDiv2 {
	position: absolute;
	left: 25%;
	top: 40%;
	z-index: 1;
	width: 120px;
	height: 120px;
	margin: -76px 0 0 -76px;
	border: 16px solid #f3f3f3;
	border-radius: 50%;
	border-top: 16px solid #3498db;
	-webkit-animation: spin 2s linear infinite;
	animation: spin 2s linear infinite;
}

@
-webkit-keyframes spin { 0% {
	-webkit-transform: rotate(0deg);
}

100%
{
-webkit-transform
:
 
rotate
(360deg);
 
}
}
@
keyframes spin { 0% {
	transform: rotate(0deg);
}

100%
{
transform
:
 
rotate
(360deg);
 
}
}

/* Add animation to "page content" */
.animate-bottom {
	position: relative;
	-webkit-animation-name: animatebottom;
	-webkit-animation-duration: 1s;
	animation-name: animatebottom;
	animation-duration: 1s
}

@
-webkit-keyframes animatebottom {from { bottom:-100px;
	opacity: 0
}

to {
	bottom: 0px;
	opacity: 1
}

}
@
keyframes animatebottom {from { bottom:-100px;
	opacity: 0
}

to {
	bottom: 0;
	opacity: 1
}

}
#inactiveDiv {
	display: none;
	text-align: center;
}
</style>

<link
	href="//ajax.googleapis.com/ajax/libs/jqueryui/1.11.4/themes/start/jquery-ui.min.css"
	rel="stylesheet">
<script
	src="//ajax.googleapis.com/ajax/libs/jquery/1.12.4/jquery.min.js"></script>
<script
	src="//ajax.googleapis.com/ajax/libs/jqueryui/1.11.4/jquery-ui.min.js"></script>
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
	
var availableTags=[];
var gl_srting="";
var gl_code_search_list=["{}"];
var glcodelist;

var arrHead = new Array();	
arrHead = ['SL.','Branch','Loan A/C', 'Borrower', 'Nature','Personal.Info','Loan.Info','Misc.Info','Govt(Loan)Misc','Stmt'];

function createTransactionTable() {
    var transactionTable = document.createElement('table');
    transactionTable.setAttribute('id', 'disbursetable'); // table id.

    var tr = transactionTable.insertRow(-1);
    for (var h = 0; h < arrHead.length; h++) {
        var th = document.createElement('th'); // create table headers
        th.innerHTML = arrHead[h];
        tr.appendChild(th);
    }

    var div = document.getElementById('gridContainer2');
    div.appendChild(transactionTable);  // add the TABLE to the container.
}

function clearTable(){
	var disbursetable = document.getElementById('disbursetable');              
	var sl = disbursetable.rows.length;

	var row=0;
	for (row = 1; row < sl ; row++) {		
		disbursetable.deleteRow(1);
	}     
}

function FetchBranchList(){

	clear();	
	var branch_code = "<%= session.getAttribute("BranchCode")%>";
	SetValue("BranchCode", branch_code,"N");
	SetValue("Class", "AccontingParameterSetup","N");
	SetValue("Method", "GetBranchListRecovery","L");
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
				var select = document.getElementById("BranchCode");                  
				 var item_arrayList = item_srting.split(',');
				 for(var i = 0; i < item_arrayList.length; i++) {
					 item_arrayList[i] = item_arrayList[i].replace("/^\s*/", "").replace("/^\s*/", "");							 
					    var item_keyValue = item_arrayList[i].split(':');
					    var option = document.createElement("option");
					    option.value=item_keyValue[0];
					    option.text=item_keyValue[1]+"("+item_keyValue[0]+")";	
					    select.add(option, null);				   				   
				 }
			}
	});			
}

function FetchRecoveryLoanList() {
	  setTimeout(LoadLawInfo, 1000);
} 

function LoadLawInfo(){
	clearTable();

	var UserID= "<%= session.getAttribute("User_Id")%>";
	var branch_code = "<%= session.getAttribute("BranchCode")%>";	
	clear();
	SetValue("BranchCode", document.getElementById("BranchCode").value,"N");
	SetValue("Class","LmsEntryValidation","N");
	SetValue("Method","LoanAccountList","L");//need to change here/ 
	
	
	xmlFinal();       	
	$.ajax({
		  method: "POST",
		  url: "TransactionServlet",
		  data: { DataString: DataMap }
		})
		  .done(function( responseMessage ) {
			  document.getElementById("loaderDiv").style.display = "none";
			  document.getElementById("inactiveDiv").style.display = "block";	
			  clearTable();  
		    var obj = JSON.parse(responseMessage);
		  if (obj.ERROR_MSG != "") {
			alert(obj.ERROR_MSG);
		} else {
			var list_srting=obj.LIST;
			
			 var arrayList = list_srting.split('**');
			 var balance=0 ;
			 var ovedue=0;
			 var recovery=0;
			 var table = document.getElementById("disbursetable");
			 var sl=arrayList.length-1;
			 var sl=1;
			 for(var i = 0; i < arrayList.length-1; i++) {
			    var keyValue =arrayList[i].split('@');
			    
			    var rowcnt=table.rows.length;
			    var row = table.insertRow(rowcnt);
			    
			    var cell0 = row.insertCell(0);			    
			    var cell1 = row.insertCell(1);
			    var cell2 = row.insertCell(2);
			    var cell3 = row.insertCell(3);
			    var cell4 = row.insertCell(4);
			    var cell5 = row.insertCell(5);
			    var cell6 = row.insertCell(6);
			    var cell7 = row.insertCell(7);
			    var cell8 = row.insertCell(8);
			    var cell9 = row.insertCell(9);
			    
			   
			    
			    
			    cell0.innerHTML = sl++;		
			    cell1.innerHTML = keyValue[3];//loan code
			    cell2.innerHTML = keyValue[0];//loan code
			    cell3.innerHTML = keyValue[1];
			    cell4.innerHTML = keyValue[2];
			    //4,5
			    
			    var button1 = document.createElement('input');
	            button1.setAttribute('type', 'button');	            
	            button1.setAttribute('class', 'btn btn-info');
	            button1.setAttribute('value', 'Modify');

	           	button1.setAttribute('onclick', 'viewPersonalData(this)');
			    cell5.appendChild(button1); 
			    
			    
			    var button2 = document.createElement('input');
	            button2.setAttribute('type', 'button');	            
	            if (parseFloat(keyValue[4])>0){
			    	button2.setAttribute('class', 'btn btn-info');
		            button2.setAttribute('value', 'Modify');
			    }
			    else{
			    	button2.setAttribute('class', 'btn btn-danger');
		            button2.setAttribute('value', 'Add');
			    }
	           	button2.setAttribute('onclick', 'ViewLoanData(this)');
			    cell6.appendChild(button2); 
			    
			    
			    var button3 = document.createElement('input');
	            button3.setAttribute('type', 'button');
	            button3.setAttribute('class', 'btn btn-warning');
	            button3.setAttribute('value', 'Update');
	           	button3.setAttribute('onclick', 'ViewMiscData(this)');
			    cell7.appendChild(button3); 
			    
			    if(keyValue[2]=="GOV"){			    				    	
			    	 var button4 = document.createElement('input');
			            button4.setAttribute('type', 'button');
			            if(keyValue[5]=="NF"){		
			            	 button4.setAttribute('class', 'btn btn-danger');
					         button4.setAttribute('value', 'Add');
					        
			            }
			            else{
			            	 button4.setAttribute('class', 'btn btn-info');
					         button4.setAttribute('value', 'Modify');
			            }
			           
			            
			           	button4.setAttribute('onclick', 'ViewGovData(this)');
					    cell8.appendChild(button4); 
					    
			    }
			    else{
			    	cell8.innerHTML = "";
			    }
			    
			   
			    
			    
			    
			    var button5 = document.createElement('input');
	            button5.setAttribute('type', 'button');
	            button5.setAttribute('class', 'btn btn-success');
	            button5.setAttribute('value', 'Stmt.');
	           	button5.setAttribute('onclick', 'ViewStatement(this)');
			    cell9.appendChild(button5);	
			    
			   	
			 }
 
		  }		
	    });	 		
}




function viewPersonalData(oButton){ 	
			var User_Id="<%=session.getAttribute("User_Id")%>";
	  	var myTab = document.getElementById('disbursetable');
	  	var row=oButton.parentNode.parentNode.rowIndex;
		window.open("../LMS/eloanAccountOpen1modify.jsp", "_blank", "toolbar=yes,scrollbars=yes,resizable=yes,top=0,left=0,width=1350,height=1200");			
		var LoanDetails = myTab.rows.item(row).cells[2].innerHTML;
		LoanDetails=LoanDetails.replace("/^\s*/", "").replace("/^\s*/", "");
		var LoanDetailsList = LoanDetails.split('-');
		var Branch=LoanDetailsList[0];
		var LoanAC=LoanDetailsList[1];
		for(var i = 0; i < LoanDetailsList.length; i++) {
			if (i==0){
				Branch=LoanDetailsList[i]
			}
			else{
				LoanAC=LoanDetailsList[i]
			}		
		}	
		window.LoanAcc= LoanAC;
		window.BranchCode=Branch;		
  }
  
function ViewLoanData(oButton){ 	
	var User_Id="<%=session.getAttribute("User_Id")%>";
			var myTab = document.getElementById('disbursetable');
			var row=oButton.parentNode.parentNode.rowIndex;
		window.open("../LMS/eloanAccountOpen2modify.jsp", "_blank", "toolbar=yes,scrollbars=yes,resizable=yes,top=0,left=0,width=1350,height=1200");			
		var LoanDetails = myTab.rows.item(row).cells[2].innerHTML;
		LoanDetails=LoanDetails.replace("/^\s*/", "").replace("/^\s*/", "");
		var LoanDetailsList = LoanDetails.split('-');
		var Branch=LoanDetailsList[0];
		var LoanAC=LoanDetailsList[1];
		for(var i = 0; i < LoanDetailsList.length; i++) {
			if (i==0){
				Branch=LoanDetailsList[i]
			}
			else{
				LoanAC=LoanDetailsList[i]
			}		
		}	
		window.LoanAcc= LoanAC;
		window.BranchCode=Branch;		
}
    
function ViewMiscData(oButton){ 	
	var User_Id="<%=session.getAttribute("User_Id")%>";
	var myTab = document.getElementById('disbursetable');
	var row=oButton.parentNode.parentNode.rowIndex;
	window.open("../LMS/eloanAccountOpen3modify.jsp", "_blank", "toolbar=yes,scrollbars=yes,resizable=yes,top=0,left=0,width=1350,height=1200");			
	var LoanDetails = myTab.rows.item(row).cells[2].innerHTML;
	LoanDetails=LoanDetails.replace("/^\s*/", "").replace("/^\s*/", "");
	var LoanDetailsList = LoanDetails.split('-');
	var Branch=LoanDetailsList[0];
	var LoanAC=LoanDetailsList[1];
	for(var i = 0; i < LoanDetailsList.length; i++) {
		if (i==0){
			Branch=LoanDetailsList[i]
		}
		else{
			LoanAC=LoanDetailsList[i]
		}		
	}	
	window.LoanAcc= LoanAC;
	window.BranchCode=Branch;		
}

function ViewGovData(oButton){ 	
	var User_Id="<%=session.getAttribute("User_Id")%>";
	var myTab = document.getElementById('disbursetable');
	var row=oButton.parentNode.parentNode.rowIndex;
	window.open("../LMS/eGovt(Miscellaneous)Modify.jsp", "_blank", "toolbar=yes,scrollbars=yes,resizable=yes,top=0,left=0,width=1350,height=1200");			
	var LoanDetails = myTab.rows.item(row).cells[2].innerHTML;
	LoanDetails=LoanDetails.replace("/^\s*/", "").replace("/^\s*/", "");
	var LoanDetailsList = LoanDetails.split('-');
	var Branch=LoanDetailsList[0];
	var LoanAC=LoanDetailsList[1];
	for(var i = 0; i < LoanDetailsList.length; i++) {
		if (i==0){
			Branch=LoanDetailsList[i]
		}
		else{
			LoanAC=LoanDetailsList[i]
		}		
	}	
	window.LoanAcc= LoanAC;
	window.BranchCode=Branch;		
}



function ViewStatement(oButton) {	
	var myTab = document.getElementById('disbursetable');
  	var row=oButton.parentNode.parentNode.rowIndex;

	var LoanDetails = myTab.rows.item(row).cells[2].innerHTML;
	LoanDetails=LoanDetails.replace("/^\s*/", "").replace("/^\s*/", "");
	var LoanDetailsList = LoanDetails.split('-');
	var Branch=LoanDetailsList[0];
	var LoanAC=LoanDetailsList[1];
	for(var i = 0; i < LoanDetailsList.length; i++) {
		if (i==0){
			Branch=LoanDetailsList[i]
		}
		else{
			LoanAC=LoanDetailsList[i]
		}		
	}	
	window.LoanAcc= LoanAC;
	window.BranchCode=Branch;
  	
	
	
	var usr_brn = "<%= session.getAttribute("BranchCode")%>";	
	var DataString="loggedBranch="+usr_brn+"&ReportType=PersonalLedger"+
	"&FinYear="+"2023-2024"+
	"&BranchCode="+Branch+
	"&PrintType=P"+
	"&LoanCodeNo="+LoanAcc;
	
		var xhttp = new XMLHttpRequest();		
		xhttp.open("POST", "DataSearchingServlet?"+DataString, true);
		
		xhttp.responseType = "blob";
		xhttp.onreadystatechange = function () {
		    if (xhttp.readyState === 4 && xhttp.status === 200) {
		        var filename = "Report_"+ Branch +".pdf";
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

function initValues(){
	createTransactionTable();
	FetchBranchList();
	FetchRecoveryLoanList();
}
function OpenLawPage(){
	 window.open(window.location+ "../../eloanAccountOpen1.jsp", "_blank", "toolbar=yes,scrollbars=yes,resizable=yes,top=0,left=0,width=1200,height=1000");
} 

function ModifyLawInfo(oButton){ 	
	var User_Id="<%=session.getAttribute("User_Id")%>";
	var myTab = document.getElementById('disbursetable');
	var row=oButton.parentNode.parentNode.rowIndex;
	window.open("../LMS/eLawSuitInfoModify.jsp", "_blank", "toolbar=yes,scrollbars=yes,resizable=yes,top=0,left=0,width=1350,height=1200");			
	var LoanDetails = myTab.rows.item(row).cells[2].innerHTML;
	LoanDetails=LoanDetails.replace("/^\s*/", "").replace("/^\s*/", "");
	var LoanDetailsList = LoanDetails.split('-');
	var Branch=LoanDetailsList[0];
	var LoanAC=LoanDetailsList[1];
	for(var i = 0; i < LoanDetailsList.length; i++) {
		if (i==0){
			Branch=LoanDetailsList[i]
		}
		else{
			LoanAC=LoanDetailsList[i]
		}		
	}	
	window.LoanAcc= LoanAC;
	window.BranchCode=Branch;		
}

function DownloadLoanAccount(){
	alert("Not Developed Yet!!");
}

</script>
</head>





<!-- ##### New JSP Code ####-->
<body onload="initValues()">


	<div class="container" style="height: 70px">

		<div class="row">
			<div class="col-75">
				<label for="FetchBatch" class="btn btn-primary"
					onclick="OpenLawPage(event)">Add Personal Info</label>
			</div>
			<div class="col-75">
				<select id="BranchCode" name="BranchCode" style="width: 220px;">

				</select>
			</div>
			<div class="col-75">
				<label for="FetchBatch" class="btn btn-primary"
					onclick="FetchRecoveryLoanList()">Fetch List</label>
			</div>
			<div class="col-75">
				<label for="FetchBatch" class="btn btn-primary"
					onclick="DownloadLoanAccount()">Download as PDF</label>
			</div>


		</div>
	</div>


	<br>
	<fieldset>

		<div class="gridcontainer">
			<div id="loaderDiv"></div>

			<div style="display: none;" id="inactiveDiv" class="animate-bottom">
				<fieldset>
					<div id="gridContainer2"></div>
					<br>
				</fieldset>

			</div>
		</div>

	</fieldset>
	<br>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-ka7Sk0Gln4gmtz2MlQnikT1wXgYsOg+OMhuP+IlRH9sENBO0LRn5q+8nbTov4+1p"
		crossorigin="anonymous"></script>
</body>

</html>