<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Refix Entry form</title>

<link rel="stylesheet" href="//code.jquery.com/ui/1.12.1/themes/base/jquery-ui.css">
<link rel="stylesheet" href="/resources/demos/style.css">
<script src="https://code.jquery.com/jquery-1.12.4.js"></script>
<script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>

</head>
<style> 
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
.colr-new {
	float: left;
	width: 5%;
	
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
var DataMap="";
var product_nature="";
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
var availableTags=[];
/* $( function() {	 
	  $( "#PF" ).autocomplete({
	    source: availableTags
	  });
} );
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
					    availableTags.push(item_keyValue[0]);						    
				 }				 
			}
	});		  			
} */
function initValues(){
	var dt = new Date();
	var user = "<%= session.getAttribute("User_Id")%>";
	var usr_brn = "<%= session.getAttribute("BranchCode")%>";	
	/* document.getElementById("OfficeCode").value=usr_brn;
	fetchLoanData(); */
	document.getElementById("PF").value="";
	document.getElementById("name").value="";
	document.getElementById("SL").value="";
	document.getElementById("IssueDate").value="";
	document.getElementById("DeliveryDate").value="";
	document.getElementById("Amount").value="0";
	
	
	document.getElementById("PF").focus();
}


function refresh(){
	document.getElementById("IssueDate").value="";
	document.getElementById("name").value="";
	document.getElementById("DeliveryDate").value="";
	document.getElementById("Amount").value="0";
	document.getElementById("SL").focus();
	
}

function PFValidation(event){
	if(event.keycode == 13 || event.which == 13) {
		if(document.getElementById("PF")==""){
			document.getElementById("PF").focus();
		}else{
			if(isNaN(document.getElementById("PF").value)){
				alert('Please Enter correct PF');
				document.getElementById("PF").focus();
			}
			else{
				clear();
				SetValue("PF",document.getElementById("PF").value,"N");
				SetValue("Class","AdminOperation","N");
				SetValue("Method","FetchEmpName","L");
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
								document.getElementById("name").value='';
							} else {
								 document.getElementById("name").value=obj.EMP_NAME;
								 document.getElementById("AdvType").focus();    						 
							}   						    						
		 		    });	

			}
			
		}
	}
}
function AdvTypeValidation(event){
	if(event.keycode == 13 || event.which == 13) {
		if(document.getElementById("AdvType")==""){
			document.getElementById("AdvType").focus();
		}else{
				document.getElementById("SL").focus();
			}
			
		
	}
}

function SLValidation(event){
	if (event.keyCode == 13 || event.which == 13) {	
		if(document.getElementById("SL").value==""){
			 alert("SL no Should not be Blank !!");
			 document.getElementById("SL").focus();
		} 
		else if(isNaN(document.getElementById("SL").value)){
			alert("SL no Should be number !!");
			 document.getElementById("SL").focus();
		}
		else
		{
			/* var string=document.getElementById("PF").value;
			document.getElementById("PF").value=string.padStart(13, '0'); */
			clear();	
			SetValue("PF", document.getElementById("PF").value,"N");
			SetValue("AdvType", document.getElementById("AdvType").value,"N");
			SetValue("SL", document.getElementById("SL").value,"N");
			SetValue("Class", "AdminOperation","N");
			SetValue("Method", "FetchHblDisburseData","L");	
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
						var c = confirm("Do you Want to Insert new record?");
						 if (c == true){
							 document.getElementById("IssueDate").focus();		
						 }
						 else{
							 initValues();
						 }
						
					} else {
						if (obj.SL!=null) { 
							var r = confirm("Do you want to update previous values?");
							  if (r == true) {
								  
								  document.getElementById("IssueDate").value=obj.ISSUE_DATE;
								  document.getElementById("DeliveryDate").value=obj.DELIVERY_DATE;
								  document.getElementById("Amount").value=obj.AMOUNT;
								  
								  document.getElementById("IssueDate").focus();													   
							  }  
							  else
								  {
								  document.getElementById("SL").focus();
								  }
						
						}else{
							document.getElementById("IssueDate").focus();	
						} 
						
					}		
			  });
			}
	}
}

function IssueDateValidation(event){
	if (event.keyCode == 13 || event.which == 13) {	
		if(document.getElementById("IssueDate").value==""){
			 alert("Issue Date Should not be Blank !!");
			 document.getElementById("IssueDate").focus();
		} 
		else if(!IsValidDate(document.getElementById("IssueDate").value)){
			alert("Invalid Date Format !!");
			 document.getElementById("IssueDate").focus();
		}
		else
		{document.getElementById("DeliveryDate").focus();}	
	}
	
}
function DeliveryDateValidation(event){
	if (event.keyCode == 13 || event.which == 13) {	
		if(document.getElementById("DeliveryDate").value==""){
			 alert("Delivery Date Should not be Blank !!");
			 document.getElementById("DeliveryDate").focus();
		} 
		else if(!IsValidDate(document.getElementById("DeliveryDate").value)){
			alert("Invalid Date Format !!");
			 document.getElementById("DeliveryDate").focus();
		}
		else
		{document.getElementById("Amount").focus();}	
	}
	
}
function AmountValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("Amount").value==""){
			 alert("Amount Should not be blank !!");
			    document.getElementById("Amount").focus();
		}else{
			if (isNaN(document.getElementById("Amount").value)) {
			    alert("Amount Must be Number !!");
			    document.getElementById("Amount").focus();
			  }
			else{
				if(parseFloat(document.getElementById("Amount").value)<=0.00){
    				alert("Amount Should be Greater then Zero");
    				document.getElementById("Amount").focus();
    			}
    			else
    				{
    				document.getElementById("Amount").value=parseFloat(document.getElementById("Amount").value).toFixed(2);
    				document.getElementById("submit").focus();
    			}
			} 
		}
	}
			
}

function HB_Disburse_Insert(event)
{	
	 var c = confirm("Are you sure ?");
	  if (c == true) {		
		  var usr_brn = "<%= session.getAttribute("BranchCode")%>";	
				 var User_Id="<%=session.getAttribute("User_Id")%>";	
				 
			if (document.getElementById("PF").value==""||
					document.getElementById("AdvType").value==""||
					document.getElementById("SL").value==""||
					document.getElementById("IssueDate").value==""||
					document.getElementById("DeliveryDate").value==""||
					document.getElementById("Amount").value=="") {
				
				if(document.getElementById("PF").value==""){
					 alert("PF Should not be Blank !!");
					 document.getElementById("PF").focus();
				} 
				else if(document.getElementById("AdvType").value==""){
					 alert("Advance Type Should not be Blank !!");
					 document.getElementById("AdvType").focus();
				}
				else if(document.getElementById("SL").value==""){
					 alert("SL Should not be Blank !!");
					 document.getElementById("SL").focus();
				}
				else if(document.getElementById("IssueDate").value==""){
					 alert("Issue Date Should not be Blank !!");
					 document.getElementById("IssueDate").focus();
				}
				else if(document.getElementById("DeliveryDate").value==""){
					 alert("Delivery Date Should not be Blank !!");
					 document.getElementById("DeliveryDate").focus();
				}
				else if(document.getElementById("Amount").value==""){
					 alert("Amount Should not be Blank !!");
					 document.getElementById("Amount").focus();
				}
				
			}
			else if(isNaN(document.getElementById("PF").value)){
				alert('Please Enter correct PF');
				document.getElementById("PF").focus();
			}
			else if(isNaN(document.getElementById("SL").value)){
				alert("SL no Should be number !!");
				 document.getElementById("SL").focus();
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
				clear();
				
				document.getElementById("Amount").value=parseFloat(document.getElementById("Amount").value).toFixed(2);
				
				SetValue("OfficeCode", usr_brn,"N");
				SetValue("PF", document.getElementById("PF").value,"N");
				SetValue("SL", document.getElementById("SL").value,"N");
				SetValue("AdvType", document.getElementById("AdvType").value,"N");
				SetValue("IssueDate", document.getElementById("IssueDate").value,"N");
				SetValue("DeliveryDate", document.getElementById("DeliveryDate").value,"N");
				SetValue("Amount", document.getElementById("Amount").value,"N");
				
			
				SetValue("User_Id", User_Id,"N");
				
				SetValue("Class","AdminOperation","N");
				SetValue("Method","HB_Disburse_Insert","L");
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
						clear();
						initValues();						
					}		
	  		    });	
			}						
	  }					
}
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


</script>
</head>
<body onload="initValues()">
		<center>
		<h2 style="color:#006600;">Employee Loan Disburse Entry </h2>
		
		<div class="container">
		<fieldset>	
		   <legend> HBL Disburse Details </legend>
		      
		       <div class="row">
						<div class="col-15">
						<label for="PF"> Employee ID/PF </label>
					</div>
					<div class="col-20">
						<input type="text" id="PF" name="PF" onkeypress="PFValidation(event)">
					</div>
					<div class="colr-15">
						<label for="PF"> Name </label>
					</div>
					<div class="col-20">
						<input type="text" style='width:280px' id="name" readonly name="name" onkeypress="nameValidation(event)">
					</div>		
				 </div>	
				 
				 <div class="row">
					<div class="col-15">
						<label for="AdvType">Advance Type </label>
					</div>
					<div class="col-20">
					<select name="AdvType" id="AdvType" onkeypress="AdvTypeValidation(event)">
					  <option value="02" >HB Advance</option>
					  <option value="03" >Computer Advance</option>
					  <option value="04" >Motor Advance</option>
					  <option value="01" >PF Advance</option>
					</select>
				</div>
				<div class="colr-15">
						<label for="SL">No of Disburse</label>
					</div>
					<div class="colr-new">
						<input type="text" id="SL" name="SL" onkeypress="SLValidation(event)">
					</div>	
					<div class="colr-20">
						<label> NB: Please Enter No of Disburse !!!</label>
					</div>																												
				 </div>
				
				<div class="row">
					<div class="col-15">
						<label for="IssueDate">Issue Date </label>
					</div>
					<div class="col-20">
						<input type="text" id="IssueDate" name="IssueDate" onkeypress="IssueDateValidation(event)">
					</div>	
					
					<div class="colr-15">
						<label for="DeliveryDate">Delivery Date </label>
					</div>
					<div class="colr-20">
						<input type="text" id="DeliveryDate" name="DeliveryDate" onkeypress="DeliveryDateValidation(event)">
					</div>
																																	
				 </div>
				 
				 
				 <div class="row">
				 <div class="col-15">
						<label for="Amount"> Amount </label>
					</div>
					<div class="col-20">
						<input type="text" id="Amount" name="Amount"  onkeypress="AmountValidation(event)">
					</div>	
														
				 </div>	 
				
				</fieldset>
				<div class="col-75"></div>
			<div class="row">
				<input type="submit" id="submit" class="button" value="submit" onclick="HB_Disburse_Insert(event)" >
			</div>
					
		</div>													
		 	
	</center>
</body>
</html>