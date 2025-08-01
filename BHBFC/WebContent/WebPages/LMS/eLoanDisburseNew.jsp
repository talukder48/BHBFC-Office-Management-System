<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page session="true" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">

<link rel="stylesheet" href="//code.jquery.com/ui/1.12.1/themes/base/jquery-ui.css">
<link rel="stylesheet" href="/resources/demos/style.css">
<script src="https://code.jquery.com/jquery-1.12.4.js"></script>
<script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>
<%@ page import = "java.io.*,java.util.*" %>
<%@ page import = "javax.servlet.*,java.text.*" %>
<title>Insert title here</title>

<style>


.datepicker
{ 
    width: 10.5em;
    height: 2.5em;
} 
body {
 /*  background-image: url('../../Media/bg6.jpg') ;
  background-repeat: no-repeat;
  background-size:  /* 300px 100px    auto ; */
  background-color: #cccccc; 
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

.col-35{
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
	.col-25,.col-75,input[type=submit] {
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
  width:300px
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
</style>
<script type="text/javascript">
var operation="";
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
	
	var availableTags1=[];
	var availableTags2=[];
	$( function() {	 
		  $( "#LoanCode" ).autocomplete({
		    source: availableTags1
		  });
	} );
	/* $( function() {
		 
		  $( "#glcode" ).autocomplete({
		    source: availableTags2
		  });
		} );
		 */
	
	<%-- var gl_srting="";
	var gl_code_search_list=["{}"];
	var glcodelist;
	function loadgllist(){

		var loggedBranch="<%=session.getAttribute("BranchCode")%>";
			
		clear();		
		SetValue("loggedBranch", loggedBranch,"N");
		SetValue("Class", "LmsEntryValidation","N");
		SetValue("Method", "FetchGLDataNew","L");	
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
						gl_srting=obj.GL_LIST;					
						 var gl_arrayList = gl_srting.split(',');
						 for(var i = 0; i < gl_arrayList.length; i++) {
							 gl_arrayList[i] = gl_arrayList[i].replace("/^\s*/", "").replace("/^\s*/", "");				
						    var gl_keyValue = gl_arrayList[i].split(':');
						    availableTags2.push(gl_keyValue[1]+":"+gl_keyValue[0]);
						 }
					}
			});		
			
	} --%>
/* cause google chrome cant assign fetched data in front end form */

var userId="";

function IsValidDate(myDate) {
    var filter = /^([012]?\d|3[01])-([Jj][Aa][Nn]|[Ff][Ee][bB]|[Mm][Aa][Rr]|[Aa][Pp][Rr]|[Mm][Aa][Yy]|[Jj][Uu][Nn]|[Jj][u]l|[aA][Uu][gG]|[Ss][eE][pP]|[oO][Cc]|[Nn][oO][Vv]|[Dd][Ee][Cc])-(19|20)\d\d$/
    return filter.test(myDate);
}
function fetchGLData(){
	var branchCode ="<%= session.getAttribute("BranchCode")%>";
    clear();	
	SetValue("loggedBranch", branchCode,"N");
	SetValue("Class", "LmsEntryValidation","N");
	SetValue("Method", "FetchGLDataDisburse","L");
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
				var gl_srting=obj.GL_LIST;	
				var select1 = document.getElementById("glcode");                  
				 var item_glList = gl_srting.split('#');
				 for(var i = 0; i < item_glList.length; i++) {
					// item_glList[i] = item_glList[i].replace("/^\s*/", "").replace("/^\s*/", "");							 
					    var item_glValue = item_glList[i].split(':');
					    var option1 = document.createElement("option");
					    option1.value=item_glValue[0] ;
					    option1.text=item_glValue[1];	
					    select1.add(option1, null);				   				   
				 }
			}
	});		  
			
}

function fetchLoanData(){
	
    clear();	
	SetValue("LoggedBranch", document.getElementById("OfficeCode").value,"N");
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
					    availableTags1.push(item_keyValue[0]);						    
				 }				 
			}
	});		  			
}
function initValues(){	
	
	document.getElementById("OfficeCode").value = "<%= session.getAttribute("BranchCode")%>";	
	fetchLoanData();
	/* loadgllist(); */
	fetchGLData();
	document.getElementById("BorrowerName").value="";
	document.getElementById("LoanCode").value="";
	/* document.getElementById("NoOfDisburse").value=""; */
	document.getElementById("IssueDate").value="";
	document.getElementById("DeliveryDate").value="";
	document.getElementById("Amount").value="";
	document.getElementById("ChequeNo").value="";
	document.getElementById("glcode").value = "";
	document.getElementById("LoanCode").focus();		
}
var select = '';
$(function() {
for (i=1;i<=15;i++){
    select += '<option val=' + i + '>' + i + '</option>';
}
select += '<option val=' + 99 + '>' + 99 + '</option>';
$('#NoOfDisburse').html(select);
});
$(function() {
	$("#IssueDate").datepicker({
		dateFormat : 'dd-M-yy'
	});
});
$(function() {
	$("#DeliveryDate").datepicker({
		dateFormat : 'dd-M-yy'
		
	});
});
function upperCase(a){
    setTimeout(function(){
        a.value = a.value.toUpperCase();
    }, 1);
}
function LoanCodeValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		clear();
		var string=document.getElementById("LoanCode").value;
		document.getElementById("LoanCode").value=string.padStart(13, '0');
		SetValue("OfficeCode", document.getElementById("OfficeCode").value,"N");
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
								document.getElementById("NoOfDisburse").focus();
						  }						
					else{
						    alert("Invalid account number");
							document.getElementById("LoanCode").focus();	
					}
					
				}		
		  });												
  }
}

/* function DisbursementTypeValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		document.getElementById("NoOfDisburse").focus();
	}
}
 */
 function IssueDateValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("IssueDate").value==""){
			alert("Issue date should not Blank!!");
			document.getElementById("IssueDate").focus();
		}
		else{
			document.getElementById("DeliveryDate").focus();
		}
		
	}
}
 
function DeliveryDateValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("DeliveryDate").value==""){
			alert("Delivery date should not Blank!!");
			document.getElementById("DeliveryDate").focus();
		}
		else{
			document.getElementById("Amount").focus();
		}
		
	}
}

function AmountValidation(event){
	if (event.keyCode == 13 || event.which == 13) {		
		if(document.getElementById("Amount").value==""){
			alert("Amount Should not be blank");
			document.getElementById("Amount").focus();
		}
		else{			
			if (isNaN(document.getElementById("Amount").value)) {
			    alert("Pay Amount Must be Number !!");
			    document.getElementById("Amount").focus();
			  }
			else{
				document.getElementById("ChequeNo").focus();
			}
		}
		
	}
}

function GLCodeValidation(event){   	
	if (event.keyCode == 13 || event.which == 13) {   		
		if(document.getElementById("glcode").value!=""){   			   		
			clear();
			SetValue("gldescription", document.getElementById("glcode").value,"N");
			SetValue("Class", "LmsEntryValidation","N");
			SetValue("Method", "GLCodeValidation","L");	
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
						document.getElementById("glcode").focus();
					} else {				 
						document.getElementById("submit").focus();
					}   						
			}); 
	  }
   }   
	
}

function ChequeNoValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("ChequeNo").value==""){
			alert("Cheque No. Should not be Blank!!");
			document.getElementById("ChequeNo").focus();
		}
		else{
			document.getElementById("glcode").focus();
		}		
	}
}
function DateValidation(){
    clear();
	SetValue("PayDate", document.getElementById("DeliveryDate").value,"N");	
	SetValue("Class","LmsEntryValidation","N");
	SetValue("Method","PaymentDateValidation","L");
	xmlFinal();       	
 	$.ajax({
		  method: "POST",
		  url: "TransactionServlet",
		  data: { DataString: DataMap }
		})
		  .done(function( responseMessage ) {
		    var obj = JSON.parse(responseMessage);
		  if (obj.ERROR_MSG != "") {
				return false;
			} else {
				return true;
			}		
	 });		
}

function UpdateLoanDisburseData(event)
{	
	 var c = confirm("Are you sure ?");
	  if (c == true) {		  	
		  /* var gl_head = document.getElementById("glcode").value.toString();
		  var gl = gl_head.split(":"); */
		  if (document.getElementById("NoOfDisburse").value==""
				  ||document.getElementById("IssueDate").value==""
				  ||document.getElementById("DeliveryDate").value==""
				  ||document.getElementById("ChequeNo").value==""
				  ||document.getElementById("Amount").value==""
				  ||document.getElementById("glcode").value=="")  {
			  
				if(document.getElementById("NoOfDisburse").value==""){
					 alert("No of Disburse Should not be Blank !!");
					 document.getElementById("NoOfDisburse").focus();
				}
				else if(document.getElementById("IssueDate").value==""){
					 alert("Issue Date  Should not be Blank !!");
					 document.getElementById("IssueDate").focus();
				} 
				else if(document.getElementById("DeliveryDate").value==""){
					 alert("Delivery Date  Should not be Blank !!");
					 document.getElementById("DeliveryDate").focus();
				} 
				
				else if(document.getElementById("Amount").value==""){
					 alert("Disburse Amount not be Blank !!");
					 document.getElementById("Amount").focus();
				} 
				
				else if(document.getElementById("ChequeNo").value==""){
					 alert("ChequeNo  Should not be Blank !!");
					 document.getElementById("ChequeNo").focus();
				}
				else if(document.getElementById("glcode").value==""){
					alert("GL Head  must be included !!");
					 document.getElementById("glcode").focus();
				}
					
			}
		  else if (isNaN(document.getElementById("Amount").value)) {
			    alert("Amount Must be Number !!");
			    document.getElementById("Amount").focus();
			  }
			else if(parseFloat(document.getElementById("Amount").value)<=0.00){
				alert("Amount Should be Greater then Zero");
				document.getElementById("Amount").focus();
			}
			else
				{

		 		var UserID= "<%= session.getAttribute("User_Id")%>";
		 		clear();			    
				SetValue("LoanCode", document.getElementById("LoanCode").value,"N");
				SetValue("OfficeCode", document.getElementById("OfficeCode").value,"N");
				SetValue("User_Id", UserID,"N");
				/* SetValue("DisbursementType", document.getElementById("DisbursementType").value,"N"); */			
				SetValue("NoOfDisburse", document.getElementById("NoOfDisburse").value,"N");
				SetValue("IssueDate", document.getElementById("IssueDate").value,"N");						
				SetValue("DeliveryDate", document.getElementById("DeliveryDate").value,"N");			
				SetValue("Amount", document.getElementById("Amount").value,"N");
				SetValue("ChequeNo", document.getElementById("ChequeNo").value,"N");
				SetValue("glcode", document.getElementById("glcode").value,"N");
				SetValue("Class","LmsEntryValidation","N");
				SetValue("Method","UpdateLoanDisburseDatanew","L");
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
						initValues();
						window.close();
					}		
	  		    });	 			 		
			}
  							
	   }					
}


</script>

</head>
<body onload="initValues()">
	<center>
	<label>Loan Disburse Entry</label>
		<div class="container">
		   	
		      <fieldset>
		      <legend>Borrower Loan Case </legend> 
		      
		       <div class="row">
					<div class="col-15">
						<label for="OfficeCode">Office Code</label>
					</div>
					<div class="col-20">
						<input type="text" id="OfficeCode" name="OfficeCode" readonly>
					</div>	
										
					<div class="col-15">
						<label for="BorrowerName">Name</label>
					</div>
					<div class="col-20">
						<input type="text" id="BorrowerName" name="BorrowerName"   readonly style="width: 320px;" >
					</div>																									
				 </div>		
		      
		       <div class="row">
					<div class="col-15">
						<label for="LoanCode">Loan Code[13 digit]</label>
					</div>
					<div class="col-20">
						<input type="text" id="LoanCode" name="LoanCode" onkeypress="LoanCodeValidation(event)">
					</div>
					 <div class="col-75">
						<label>NB: Please Enter after giving 13 digit LOAN CODE !!!</label>
					</div>														
				 </div>	
				
				 
				 	      				
				</fieldset>	
					
				<fieldset>	
				<legend>Disbursement Details </legend>
				<div class="row">
				<div class="col-15">
						<label for="NoOfDisburse">No. of Disburse</label>
					</div>
					<div class="col-20">
					<select id='NoOfDisburse' name='NoOfDisburse'></select>
					</div>	
					<!-- <div class="col-20">
						<input type="text" id="NoOfDisburse" name="NoOfDisburse"  onkeypress="NoOfDisburseValidation(event)">
					</div>	 -->
					 <!-- <div class="col-25"> -->
					<!-- 	<label>NB:Please enter to fetch information!!!</label>
					</div>	 -->												
				 </div>
				<!--  <div class="row">
				     <div class="col-15">
						<label for="DisbursementType">Disbursement Type</label>
					</div>
					<div class="col-20">
						<select id="DisbursementType" name="DisbursementType"   style="width: 247px;">	
						    <option value="I">Incomplete</option>					   
							<option value="C">Complete</option>
						</select>
					</div>		
					
													
				 </div>	 -->


				 				 
				 <div class="row">
					<div class="col-15">
						<label for="IssueDate">Issue Date</label>
					</div>
					<div class="col-20">
						<input type="text" id="IssueDate" name="IssueDate" onkeypress="IssueDateValidation(event)">
					</div>
					
					<div class="col-15">
						<label for="DeliveryDate">Delivery Date</label>
					</div>
					<div class="col-20">
						<input type="text" id="DeliveryDate" name="DeliveryDate"  onkeypress="DeliveryDateValidation(event)">
					</div>										
				 </div>	
				
				 <div class="row">
					<div class="col-15">
						<label for="Amount">Amount</label>
					</div>
					<div class="col-20">
						<input type="text" id="Amount" name="Amount" onkeypress="AmountValidation(event)" ></input>
					</div>
					
					<div class="col-15">
						<label for="ChequeNo">Cheque No</label>
					</div>
					<div class="col-20">
						<input type="text" id="ChequeNo" name="ChequeNo"  onkeypress="ChequeNoValidation(event)"></input>
					</div>										
				 </div>	
				
				<div class="row">
									  
				   <div class="col-15">
					<label for="glcode">GL Head (Bank) </label>
				</div>
				  <div class="col-20">
					<select id="glcode" name="glcode" style="width: 670px;" ></select>
					</div>	
				  
			
			</div>
			
				</fieldset>	
																	
				<div>				
				<br>				
				<div class="col-75"></div>
				<div class="row">
					<input type="submit" id="submit" value="Submit" onclick="UpdateLoanDisburseData(event)" >
				</div>
			 </div>
			</div>
	</center>
</body>
</html>