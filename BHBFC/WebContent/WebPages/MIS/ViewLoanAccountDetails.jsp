<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>
<%@ page session="true"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title></title>

<link rel="stylesheet"
	href="//code.jquery.com/ui/1.12.1/themes/base/jquery-ui.css">
<link rel="stylesheet" href="/resources/demos/style.css">
<script src="https://code.jquery.com/jquery-1.12.4.js"></script>
<script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>
 

</head>
<style>
<
style> /* .datepicker
{ 
    width: 10.5em;
    height: 2.5em;
} */ body {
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
input[type=text], select, textarea {
	width: 90%;
	padding: 5px;
	border: 1px solid #ccc;
	border-radius: 4px;
	resize: vertical;
}

label {
	padding: 5px 5px 5px 0;
	display: inline-block;
}

.Authorize {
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
	padding: 10px;
}
.containerx {
	border-radius: 5px;
	background-color:  #5cd6d6;
	padding: 10px;
}

.container2 {
	border-radius: 5px;
	background-color: #d0f2bb;
	padding: 5px;
}
.container4 {
	border-radius: 5px;
	background-color: #ffffcc;
	padding: 5px;
}
.container5 {
	border-radius: 5px;
	background-color: #ffcccc;
	padding: 5px;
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
	float: left;
	width: 15%;
	margin-left: 50px;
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
	width: 50%;
	margin-top: 6px;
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

.button {
	display: inline-block;
	padding: 10px 16px;
	font-size: 16px;
	cursor: pointer;
	text-align: center;
	text-decoration: none;
	outline: none;
	color: #fff;
	background-color: #4CAF50;
	border: none;
	border-radius: 15px;
	box-shadow: 0 6px #999;
}

.button1 {
	background-color: white;
	color: black;
	border: 2px solid #4CAF50;
}

.button1:hover {
	background-color: #4CAF50;
	color: white;
}

.button2 {
	background-color: white;
	color: black;
	border: 2px solid #008CBA;
}

.button2:hover {
	background-color: #008CBA;
	color: white;
}

.button3 {
	background-color: white;
	color: black;
	border: 2px solid #f44336;
}

.button3:hover {
	background-color: #f44336;
	color: white;
}

.button4 {
	background-color: white;
	color: black;
	border: 2px solid #e7e7e7;
}

.button4:hover {
	background-color: #e7e7e7;
}

.button5 {
	background-color: white;
	color: black;
	border: 2px solid #555555;
}

.button5:hover {
	background-color: #555555;
	color: white;
}

table, th, td {
	border: .5px solid;
}

th, td {
	height: 50px;
}

table {
	width: 100%;
}

#value {
	width: 25%;
}

#lebel {
	width: 6%;
}

.column {
	float: left;
	width: 49%;
	padding: 5px;
	height: 400px;
	overflow: scroll;
}

.col-lebel {
	float: left;
	width: 35%;
}
.col-value {
	float: left;
	width: 65%;
}

.columnK {
	float: left;
	width: 24%;
	padding: 1px;
	height: 25px;
}
.columnT {
	float: left;
	width: 48%;
	padding: 1px;
	height: 30px;
}
.columnW {
	float: left;
	width: 24%;
	padding: 1px;
	height: 40px;
}
.columnP {
	float: left;
	width: 24%;
	padding: 1px;
	height: 30px;
}


/* Clear floats after the columns */
.row:after {
	content: "";
	display: table;
	clear: both;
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
function IsValidDate(myDate) {
	    var filter = /^([012]?\d|3[01])-([Jj][Aa][Nn]|[Ff][Ee][bB]|[Mm][Aa][Rr]|[Aa][Pp][Rr]|[Mm][Aa][Yy]|[Jj][Uu][Nn]|[Jj][u]l|[aA][Uu][gG]|[Ss][eE][pP]|[oO][Cc]|[Nn][oO][Vv]|[Dd][Ee][Cc])-(19|20)\d\d$/
	    return filter.test(myDate);
	}
function IsValidInteger(myNum) {
    var filter = /^[0-9]$/;
    return filter.test(myNum);
}

function refreshParent() {
    window.opener.location.reload();
    window.close();
}

var availableTags=[];



function initValues(){	
	LoadData();
	createIndividualTable();	
	FetchIndividualActionData();
	createManagementTable();
	FetchManagementActionData();
	
}

function LoadData(){
	var UserID= "<%=session.getAttribute("User_Id")%>";
	var branch_code = "<%= session.getAttribute("BranchCode")%>";	
	var LoanAcc = window.opener.LoanAcc;
	var BranchCode = window.opener.BranchCode;
	
	clear();				
	SetValue("OfficeCode", window.opener.BranchCode,"N");
	SetValue("LoanCode",window.opener.LoanAcc,"N");
	SetValue("Class","LmsEntryValidation","N");
	SetValue("Method","FetchLoanAccountsatus","L");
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
			document.getElementById("LoanCode").value=obj.LOAN_CODE;
			document.getElementById("BorrowerName").value=obj.NAME1;
			document.getElementById("LegalAct").value=obj.LEGAL_ACT;
			document.getElementById("LoanPeriod").value=obj.LOAN_PERIOD;
			document.getElementById("RepayDate").value=obj.REPAY_DATE;
			document.getElementById("LnActionType").value=obj.LN_CRITERIA;
			document.getElementById("MailAddess").value=obj.MAIL_ADD;
			document.getElementById("SiteAddress").value=obj.SITE_ADD;		
			document.getElementById("ContactNo").value=obj.CELL_NO;
			document.getElementById("ProductNature").value=obj.DB_TYPE;
			document.getElementById("PrinInst").value=obj.PRIN_INST;
			document.getElementById("IntInst").value=obj.INT_INST;			
			document.getElementById("PrinBal").value=obj.CUM_PRIN_BAL;
			document.getElementById("IntBal").value=obj.CUM_INT_BAL;
			document.getElementById("PrinOD").value=obj.CUM_PRIN_INST_OV;
			document.getElementById("IntOD").value=obj.CUM_INT_INST_OV;
			document.getElementById("TotalBal").value=parseFloat(parseFloat(obj.CUM_PRIN_BAL)+parseFloat(obj.CUM_INT_BAL)).toFixed(2);
			document.getElementById("TotalOD").value= parseFloat(parseFloat(obj.CUM_PRIN_INST_OV)+parseFloat(obj.CUM_INT_INST_OV)).toFixed(2);
			
		}		
 });	 			
}

$(function() {
	$("#CommitDate").datepicker({
		dateFormat : 'dd-M-yy'
	});
});

$(function() {
	$("#ActionDate").datepicker({
		dateFormat : 'dd-M-yy'
	});
});

</script>
<script type="text/javascript">

function clearIndivudalTable(){
	var transactiontableIndividual = document.getElementById('transactiontableIndividual');              
	var sl = transactiontableIndividual.rows.length;
	var row=0;
	for (row = 1; row < sl ; row++) {		
		transactiontableIndividual.deleteRow(1);
	}     
} 
	
	var arrHead = new Array();	
    arrHead = ['SL.','Commitment & Date','Note','Noting Date','Action & Actor'];
    
    function createIndividualTable() {
        var transactionTable = document.createElement('table');
        transactionTable.setAttribute('id', 'transactiontableIndividual'); // table id.
        var tr = transactionTable.insertRow(-1);
        for (var h = 0; h < arrHead.length; h++) {
            var th = document.createElement('th'); // create table headers
            th.innerHTML = arrHead[h];
            tr.appendChild(th);
        }
        var div = document.getElementById('gridContainerIndividual');
        div.appendChild(transactionTable);  // add the TABLE to the container.
    }
function clearIndivudalTable(){
	var transactiontableIndividual = document.getElementById('transactiontableIndividual');              
	var sl = transactiontableIndividual.rows.length;
	var row=0;
	for (row = 1; row < sl ; row++) {		
		transactiontableIndividual.deleteRow(1);
	}     
} 


function FetchIndividualActionData(){
	clearIndivudalTable();	
	var branch_code = "<%= session.getAttribute("BranchCode")%>";
	var UserDept = "<%= session.getAttribute("UserDept")%>";  
	clear();	
	SetValue("OfficeCode",window.opener.BranchCode,"N");		
    SetValue("LoanCode",window.opener.LoanAcc,"N");		
	SetValue("Class", "LmsEntryValidation","N");
	SetValue("Method", "ViewActionList","L");	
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
					var transaction_srting=obj.LIST;
					
					 var transaction_arrayList = transaction_srting.split('**');
					 var table = document.getElementById("transactiontableIndividual");

					 //var sl=transaction_arrayList.length-1;
					 var sl=1;
					 for(var i = 0; i < transaction_arrayList.length-1; i++) {
					    var transaction_keyValue =transaction_arrayList[i].split('@@');
					    var rowcnt=table.rows.length;

					    var row = table.insertRow(sl);
					    
					    var cell0 = row.insertCell(0);
					    var cell1 = row.insertCell(1);
					    var cell2 = row.insertCell(2);
					    var cell3 = row.insertCell(3);
					    var cell4 = row.insertCell(4);
					  
					    if(i%2==0){row.style.backgroundColor = "White";}
					    else {row.style.backgroundColor = "LightSteelBlue";}					    
					    cell0.innerHTML = sl++;					    
					    cell1.innerHTML = transaction_keyValue[0];//date
					    cell2.innerHTML = transaction_keyValue[1];//Nothi no
					    cell3.innerHTML = transaction_keyValue[2];//Nothi Description
					    cell4.innerHTML = transaction_keyValue[3];//Article No
					  
					    				    
					 }
				}
		});		
		
}


function createManagementTable() {
    var transactionTable = document.createElement('table');
    transactionTable.setAttribute('id', 'transactiontableManagement'); // table id.
    var tr = transactionTable.insertRow(-1);
    for (var h = 0; h < arrHead.length; h++) {
        var th = document.createElement('th'); // create table headers
        th.innerHTML = arrHead[h];
        tr.appendChild(th);
    }
    var div = document.getElementById('gridContainerManagement');
    div.appendChild(transactionTable);  // add the TABLE to the container.
}
function clearManagementTable(){
var transactiontableManagement = document.getElementById('transactiontableManagement');              
var sl = transactiontableManagement.rows.length;
var row=0;
for (row = 1; row < sl ; row++) {		
	transactiontableManagement.deleteRow(1);
}     
} 



function FetchManagementActionData(){
	clearManagementTable();	
	var branch_code = "<%= session.getAttribute("BranchCode")%>";
	var UserDept = "<%= session.getAttribute("UserDept")%>";  
	clear();	
	SetValue("OfficeCode",window.opener.BranchCode,"N");		
    SetValue("LoanCode",window.opener.LoanAcc,"N");		
	SetValue("Class", "LmsEntryValidation","N");
	SetValue("Method", "ViewActionListManagement","L");	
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
					var transaction_srting=obj.LIST;
					
					 var transaction_arrayList = transaction_srting.split('**');
					 var table = document.getElementById("transactiontableManagement");

					 //var sl=transaction_arrayList.length-1;
					 var sl=1;
					 for(var i = 0; i < transaction_arrayList.length-1; i++) {
					    var transaction_keyValue =transaction_arrayList[i].split('@@');
					    var rowcnt=table.rows.length;

					    var row = table.insertRow(sl);
					    
					    var cell0 = row.insertCell(0);
					    var cell1 = row.insertCell(1);
					    var cell2 = row.insertCell(2);
					    var cell3 = row.insertCell(3);
					    var cell4 = row.insertCell(4);
					  
					    if(i%2==0){row.style.backgroundColor = "White";}
					    else {row.style.backgroundColor = "LightSteelBlue";}					    
					    cell0.innerHTML = sl++;					    
					    cell1.innerHTML = transaction_keyValue[0];//date
					    cell2.innerHTML = transaction_keyValue[1];//Nothi no
					    cell3.innerHTML = transaction_keyValue[2];//Nothi Description
					    cell4.innerHTML = transaction_keyValue[3];//Article No
					  
					    				    
					 }
				}
		});		
		
}



function ViewRecentPayment(){
	window.open(window.location+ "../../PaymentDetails.jsp", "_blank", "toolbar=yes,scrollbars=yes,resizable=yes,top=200,left=200,width=800,height=300");
	window.LoanAcc=window.opener.LoanAcc;
	window.BranchCode=window.opener.BranchCode;	
}
function refresh(){
	document.getElementById("CommitAmt").value="";
	document.getElementById("CommitDate").value="";
	document.getElementById("ActionDate").value="";
	document.getElementById("Remarks").value="";
}
function UpdateActionData(){
	  
	  if (document.getElementById("ActionDate").value=="" ||document.getElementById("Remarks").value=="" ){
		  if(document.getElementById("Remarks").value==""){
			  alert("Notes Should not be blank !!")
			  document.getElementById("Remarks").focus()
		  }
		  else if(document.getElementById("ActionDate").value==""){
			  alert("Action Date Should not be blank !!")
			  document.getElementById("ActionDate").focus()
		  }		  		  
	  }
	  else{
		  let text = "Your Notes is "+ document.getElementById("Remarks").value +" !?\n  Are You Confirm?";
		  if (confirm(text) == true) {
			    clear();	    
				var User_Id="<%=session.getAttribute("User_Id")%>";
				SetValue("User_Id",User_Id,"N");		
			    SetValue("OfficeCode",window.opener.BranchCode,"N");		
			    SetValue("LoanCode",window.opener.LoanAcc,"N");		    
				SetValue("CommitAmt",document.getElementById("CommitAmt").value,"N");
				SetValue("CommitDate",document.getElementById("CommitDate").value,"N");
				SetValue("ActionDate",document.getElementById("ActionDate").value,"N");
				SetValue("ActionType",document.getElementById("ActionType").value,"N");
				SetValue("Remarks", document.getElementById("Remarks").value,"N");
				SetValue("Class","LmsEntryValidation","N");
				SetValue("Method","UpdateActionData","L");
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
							alert(obj.SUCCESS);		
							FetchIndividualActionData();
							FetchManagementActionData();
							refresh();
						}		
				    });						
		  }	
	  }
		 
}






</script>

</head>
<body onload="initValues()">
<div class="container">

   <div class="row">
   
   	<div class="columnK"> 
	   	<div class="col-lebel"> <label for="LoanCode"> Loan A/C </label></div>
		<div class="col-value"> <input type="text" id="LoanCode" name="LoanCode" readonly></div>
	</div>
	
	<div class="columnK"> 
	   	<div class="col-lebel"> <label for="BorrowerName">  Name </label></div>
	    <div class="col-value"> <input type="text" id="BorrowerName" name="BorrowerName" readonly></div>
	</div>
	
	<div class="columnK"> 
	   	<div class="col-lebel"> <label for="LegalAct"> Legal Act </label></div>
	<div class="col-value"> <input type="text" id="LegalAct" name="LegalAct" readonly></div>
	</div>
	
	
	<div class="columnK"> 
	  <div class="col-lebel"> <label for="LoanPeriod"> Loan Period </label></div>
	  <div class="col-value"> <input type="text" id="LoanPeriod" name="LoanPeriod" readonly></div>
	</div>
	
   </div>
   
   
   
   <div class="row">
   <div class="columnK"> 
	  <div class="col-lebel"> <label for="RepayDate"> Repay Date </label></div>
	  <div class="col-value"> <input type="text" id="RepayDate" name="RepayDate" readonly></div>
	</div>
	<div class="columnK"> 
	  <div class="col-lebel"> <label for="LnActionType"> Status </label></div>
	  <div class="col-value"> <input type="text" id="LnActionType" name="LnActionType" readonly></div>
	</div>   
   	<div class="columnT"> 
	   	<div class="col-lebel"> <label for="MailAddess"> Mail Address </label></div>
		<div class="col-value"> <input type="text" id="MailAddess" name="MailAddess" readonly></div>
	</div>	
   </div>
   
   
   
   <div class="row">
   
   <div class="columnK"> 
	  <div class="col-lebel"> <label for="ContactNo"> Contact </label></div>
	  <div class="col-value"> <input type="text" id="ContactNo" name="ContactNo" readonly></div>
	</div>
	<div class="columnK"> 
	  <div class="col-lebel"> <label for="ProductNature"> Nature </label></div>
	  <div class="col-value"> <input type="text" id="ProductNature" name="ProductNature" readonly></div>
	</div>
	<div class="columnT"> 
	   	<div class="col-lebel"> <label for="SiteAddress">  Site Address </label></div>
	    <div class="col-value"> <input type="text" id="SiteAddress" name="SiteAddress" readonly></div>
	</div>

   </div>
   
    <div class="row">
   
   	<div class="columnK"> 
	   	<div class="col-lebel"> <label for="PrinBal"> Prin. Bal. </label></div>
		<div class="col-value"> <input type="text" id="PrinBal" name="PrinBal" readonly></div>
	</div>
	
	<div class="columnK"> 
	   	<div class="col-lebel"> <label for="IntBal">  Int Bal. </label></div>
	    <div class="col-value"> <input type="text" id="IntBal" name="IntBal" readonly></div>
	</div>
	
	<div class="columnK"> 
	   	<div class="col-lebel"> <label for="TotalBal"> Total Bal. </label></div>
	<div class="col-value"> <input type="text" id="TotalBal" name="TotalBal" readonly></div>
	</div>
	
	
	<div class="columnK"> 
	  <div class="col-lebel"> <label for="PrinInst"> Prin. Inst </label></div>
	  <div class="col-value"> <input type="text" id="PrinInst" name="PrinInst" readonly></div>
	</div>
	
   </div>
   
   
   <div class="row">
   
   	<div class="columnK"> 
	   	<div class="col-lebel"> <label for="PrinOD"> Prin. OD. </label></div>
		<div class="col-value"> <input type="text" id="PrinOD" name="PrinOD" readonly></div>
	</div>
	
	<div class="columnK"> 
	   	<div class="col-lebel"> <label for="IntOD">  Int OD. </label></div>
	    <div class="col-value"> <input type="text" id="IntOD" name="IntOD" readonly></div>
	</div>
	
	<div class="columnK"> 
	   	<div class="col-lebel"> <label for="TotalOD"> Total OD. </label></div>
	<div class="col-value"> <input type="text" id="TotalOD" name="TotalOD" readonly></div>
	</div>
	
	
	<div class="columnK"> 
	  <div class="col-lebel"> <label for="IntInst"> Int. Inst </label></div>
	  <div class="col-value"> <input type="text" id="IntInst" name="IntInst" readonly></div>
	</div>
	
   </div>
   
        
</div>
	
	<div class="row">

		<center>

			<input type="submit" id="viewRecent" value="View Recent Payment"
				onclick="ViewRecentPayment(event)">
		</center>


	</div>
	
	
	<div class="container4">
  <fieldset>
					<legend>Action</legend>
   <div class="row">
   			<div class="columnP"> 
	   	<div class="col-lebel"> <label for="ActionDate"> Action Date </label></div>
		<div class="col-value"> <input type="text" id="ActionDate" name="ActionDate" ></div>
	</div>
	
	<div class="columnP"> 
	   	<div class="col-lebel"> <label for="ActionType">  Action Type </label></div>
	    <div class="col-value"> 
	    					<select name="ActionType" id="ActionType"
								onkeypress="ActionTypeValidation(event)">
								<option value="01">SMS Contacted</option>
								<option value="02">Telephonic Contacted</option>
								<option value="03">Personal Contacted</option>
								<option value="04">First Warning Issued</option>
								<option value="05">Final Warning Issued</option>
								<option value="06">Legal Notice Issued</option>
								<option value="07">Misc. Case File</option>
								<option value="08">Solenama Completed</option>
								<option value="09">Reschedule</option>
								<option value="10">Show Case Noticed</option>
								<option value="11">Action For Dirrect Sale</option>
								<option value="12">Others Instruction</option>
							</select>
	    </div>
	</div>
	
	<div class="columnP"> 
	   	<div class="col-lebel"> <label for="CommitAmt"> Commit. Amt </label></div>
	<div class="col-value"> <input type="text" id="CommitAmt" name="CommitAmt" ></div>
	</div>
	
	
	<div class="columnP"> 
	  <div class="col-lebel"> <label for="CommitDate"> Commit. Date </label></div>
	  <div class="col-value"> <input type="text" id="CommitDate" name="CommitDate" ></div>
	</div>
   			
   
   </div>
   
   <div class="row">
     
	<div class="columnW"> 
	   	<div class="col-lebel"> <label for="Remarks">  Notes </label></div>
	     <div class="col-value"> <textarea id="Remarks" name="Remarks" rows="2" cols="150" style="width: 1000px;" onkeypress="RemarksValidation(event)"></textarea></div>
	</div>
	
	
   </div>
   
   
   <div class="row">
      <center> <input type="submit" id="submit" value="Submit" onclick="UpdateActionData(event)"> </center>	
   </div>
   </fieldset>
	</div>
	
	
	
	<div class="row">

		<div class="column" style="background-color: #bbb;">
			<div class="container5">
				<fieldset>
					<legend>Action By Management</legend>
						<div id="gridContainerManagement"></div>
					
				</fieldset>

			</div>
		</div>

		<div class="column" style="background-color: #aaa;">


			<fieldset>
				<div class="containerx">
					<div class="gridcontainer">

						<fieldset>
							<legend>Action By Branch</legend>
							<div id="gridContainerIndividual"></div>
							
						</fieldset>

					</div>

				</div>
			</fieldset>

		</div>

	</div>


</body>
</html>