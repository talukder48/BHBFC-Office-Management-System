<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>

<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Lawsuits Entry form</title>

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
$( function() {	 
	  $( "#LoanCode" ).autocomplete({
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
}
function initValues(){
	var dt = new Date();
	var user = "<%= session.getAttribute("User_Id")%>";
	var usr_brn = "<%= session.getAttribute("BranchCode")%>";	
	document.getElementById("OfficeCode").value=usr_brn;
	fetchLoanData();
	document.getElementById("LoanCode").value="";
	document.getElementById("BorrowerName").value="";
	document.getElementById("SerialNo").value="";
	document.getElementById("Status").value="";
	document.getElementById("LawsuitType").value="";
	document.getElementById("LawsuitFileDate").value="";
	document.getElementById("NextHearingDate").value="";
	document.getElementById("CourtName").value="";
	document.getElementById("SuitValue").value="";
	document.getElementById("PLname").value="";
	document.getElementById("LawsuitNo").value="";
	document.getElementById("Remarks").value="";
	
	document.getElementById("LoanCode").focus();
}
function refresh(){
	var usr_brn = "<%= session.getAttribute("BranchCode")%>";	
	document.getElementById("OfficeCode").value=usr_brn;
	document.getElementById("BorrowerName").value="";
	document.getElementById("SerialNo").value="";
	document.getElementById("Status").value="";
	document.getElementById("LawsuitType").value="";
	document.getElementById("LawsuitFileDate").value="";
	document.getElementById("NextHearingDate").value="";
	document.getElementById("CourtName").value="";
	document.getElementById("SuitValue").value="";
	document.getElementById("PLname").value="";
	document.getElementById("LawsuitNo").value="";
	document.getElementById("Remarks").value="";
}

function LoanCodeValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
	clear();
	var string=document.getElementById("LoanCode").value;
	var slno = document.getElementById("SerialNo").value;
	slno = (slno==='')?0:slno;
	document.getElementById("LoanCode").value=string.padStart(13, '0');
	SetValue("OfficeCode", document.getElementById("OfficeCode").value,"N");
	SetValue("LoanCode", document.getElementById("LoanCode").value,"N");
	SetValue("SerialNo", slno,"N");
	//alert(slno);
	SetValue("Class", "LmsEntryValidation","N");
	SetValue("Method", "FetchLawsuitInfo","L");	
	xmlFinal();				
	$.ajax({
		  method: "POST",
		  url: "TransactionServlet",
		  data: { DataString: DataMap }
		})
		  .done(function( responseMessage ) {
		    var obj = JSON.parse(responseMessage);
		    var name = "";
		    name = obj.BORROWER_NAME;
		    if (obj.ERROR_MSG != "") {
				alert(obj.ERROR_MSG);
				refresh();
			} else {
				if (obj.LAWSUIT_NO!=null) {
					refresh();
					var c = confirm("Latest information alredy exists!! Do you Want to Update?");
					if (c == true){
						document.getElementById("BorrowerName").value=obj.BORROWER_NAME;
						
						document.getElementById("SerialNo").value=obj.SL_NO;
						document.getElementById("Status").value=obj.STATUS;
						  document.getElementById("LawsuitType").value=obj.LAWSUIT_TYPE;
							document.getElementById("LawsuitFileDate").value=obj.L_FILE_DATE;
							document.getElementById("CourtName").value=obj.COURT_NAME;
							document.getElementById("SuitValue").value=obj.SUIT_VALUE;
							document.getElementById("PLname").value=obj.PL_NAME;
							document.getElementById("LawsuitNo").value=obj.LAWSUIT_NO;
							document.getElementById("NextHearingDate").value = obj.NEXT_H_DATE;
							document.getElementById("Remarks").value = obj.REMARKS;
							document.getElementById("Status").focus();
					  }
					else{
						initValues();
						}
					}
				 else if(obj.BORROWER_NAME !=null)
					{
					 refresh();
					 var c = confirm("No infomation found for this loan case!!! Do you Want to Insert new record?");
					 if (c == true){
					 document.getElementById("BorrowerName").value=obj.BORROWER_NAME;
					document.getElementById("SerialNo").value = 1;
					document.getElementById("Status").value = obj.STATUS;
					document.getElementById("Status").focus();
					 }
					 else{
							initValues();
							}
					}  
				
				else{
					    alert("Invalid account number");
						document.getElementById("LoanCode").focus();	
				}
				
			}		
	  });												
}
}
function StatusValidation(event){
	if(event.keycode == 13 || event.which == 13) {
		if(document.getElementById(" Status")==""){
			document.getElementById(" Status").focus();
		}else{
			
				document.getElementById("LawsuitType").focus();
			
		}
	}
}
function LawsuitTypeValidation(event){
	if(event.keycode == 13 || event.which == 13) {
		if(document.getElementById("LawsuitType")==""){
			document.getElementById("LawsuitType").focus();
		}else{
			
				document.getElementById("LawsuitFileDate").focus();
			
		}
	}
}
function LawsuitFileDateValidation(event){
	if (event.keyCode == 13 || event.which == 13) {	
		if(document.getElementById("LawsuitFileDate").value==""){
			 alert("Lawsuit File Date Should not be Blank !!");
			 document.getElementById("LawsuitFileDate").focus();
		} 
		else if(!IsValidDate(document.getElementById("LawsuitFileDate").value)){
			alert("Invalid Date Format !!");
			 document.getElementById("LawsuitFileDate").focus();
		}
		else
		{document.getElementById("CourtName").focus();}	
	}
	
}

function CourtNameValidation(event){
	if(event.keycode == 13 || event.which == 13) {
		if(document.getElementById("CourtName")==""){
			document.getElementById("CourtName").focus();
		}else{
			
				document.getElementById("SuitValue").focus();
			
		}
	}
}

function SuitValueValidation(event){
	if(event.keycode == 13 || event.which == 13) {
		if(document.getElementById("SuitValue")==""){
			document.getElementById("SuitValue").focus();
		}else{
			
				document.getElementById("PLname").focus();
			
		}
	}
}

function PLnameValidation(event){
	if(event.keycode == 13 || event.which == 13) {
		if(document.getElementById("PLname")==""){
			document.getElementById("PLname").focus();
		}else{
			
				document.getElementById("LawsuitNo").focus();
			
		}
	}
}


function LawsuitNoValidation(event){
	if(event.keycode == 13 || event.which == 13) {
		if(document.getElementById("LawsuitNo")==""){
			document.getElementById("LawsuitNo").focus();
		}else{
			
				document.getElementById("NextHearingDate").focus();
			
		}
	}
			
}
function NextHearingDateValidation(event){
	if (event.keyCode == 13 || event.which == 13) {	
		if(document.getElementById("NextHearingDate").value==""){
			 alert("Next Hearing Date Should not be Blank !!");
			 document.getElementById("NextHearingDate").focus();
		} 
		else if(!IsValidDate(document.getElementById("NextHearingDate").value)){
			alert("Invalid Date Format !!");
			 document.getElementById("NextHearingDate").focus();
		}
		else
		{document.getElementById("Remarks").focus();}	
	}
	
}


function SerialNoValidation(event){
	if (event.keyCode == 13 || event.which == 13) {	
		if(document.getElementById("SerialNo").value==""){
			 alert("Serial no Should not be Blank !!");
			 document.getElementById("SerialNo").focus();
		} 
		else if(isNaN(document.getElementById("SerialNo").value)){
			alert("Refix no Should be number !!");
			 document.getElementById("SerialNo").focus();
		}
		else
		{
			
			document.getElementById("LoanCode").focus();	
						
		}
	}
}


function InsertUpdateLawsuit(event)
{	
	 var c = confirm("Are you sure ?");
	  if (c == true) {		
				 var branchName= "<%= session.getAttribute("BRN_NAME")%>";
				 var User_Id="<%=session.getAttribute("User_Id")%>";	
				 
				 if(document.getElementById("SerialNo").value != "" && isNaN(document.getElementById("SerialNo").value)){
						alert("Serial No Should be number !!");
						 document.getElementById("SerialNo").focus();
				}
			if (document.getElementById("Status").value==""||
					document.getElementById("LawsuitFileDate").value==""||
					document.getElementById("CourtName").value==""||
					document.getElementById("LawsuitNo").value==""||
					document.getElementById("LawsuitType").value=="") {
				
				if(document.getElementById("Status").value==""){
					 alert("Status Should not be Blank !!");
					 document.getElementById("Status").focus();
				}
				else if(document.getElementById("LawsuitFileDate").value==""){
					 alert("File Date Should not be Blank !!");
					 document.getElementById("LawsuitFileDate").focus();
				} 
				else if(document.getElementById("CourtName").value==""){
					 alert("Court Name Should not be Blank !!");
					 document.getElementById("CourtName").focus();
				}
				else if(document.getElementById("SuitValue").value==""){
					 alert("Suit Value Should not be Blank !!");
					 document.getElementById("SuitValue").focus();
				}
				else if(document.getElementById("PLname").value==""){
					 alert("PL name Should not be Blank !!");
					 document.getElementById("PLname").focus();
				}
				if(document.getElementById("LawsuitNo").value==""){
					 alert("Lawsuit No Should not be Blank !!");
					 document.getElementById("LawsuitNo").focus();
				}
				else if(document.getElementById("LawsuitType").value==""){
					 alert("Lawsuit Type Should not be Blank !!");
					 document.getElementById("LawsuitType").focus();
				}
				
			}
			
			/* else if(!IsValidDate(document.getElementById("LawsuitFileDate").value)){
				alert("Invalid File Date Format !!");
				 document.getElementById("LawsuitFileDate").focus();
			}
			else if(!IsValidDate(document.getElementById("NextHearingDate").value)){
				alert("Invalid Next Hearing Date Format !!");
				 document.getElementById("NextHearingDate").focus();
			} */
				
			else
				{
				clear();
				
				SetValue("OfficeCode", document.getElementById("OfficeCode").value,"N");
				SetValue("LoanCode", document.getElementById("LoanCode").value,"N");
				SetValue("SerialNo", document.getElementById("SerialNo").value,"N");
				SetValue("Status", document.getElementById("Status").value,"N");
				SetValue("LawsuitFileDate", document.getElementById("LawsuitFileDate").value,"N");
				SetValue("CourtName", document.getElementById("CourtName").value,"N");
				
				SetValue("SuitValue", document.getElementById("SuitValue").value,"N");
				SetValue("PLname", document.getElementById("PLname").value,"N");
				
				SetValue("LawsuitNo", document.getElementById("LawsuitNo").value,"N");
				SetValue("LawsuitType", document.getElementById("LawsuitType").value,"N");
				
				SetValue("NextHearingDate", document.getElementById("NextHearingDate").value,"N");
				SetValue("Remarks", document.getElementById("Remarks").value,"N");
				
				SetValue("User_Id", User_Id,"N");
				
				SetValue("Class","LmsEntryValidation","N");
				SetValue("Method","LawsuitInsertUpdate","L");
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
	$("#LawsuitFileDate").datepicker({
		dateFormat : 'dd-M-yy'
	});
});

$(function() {
	$("#NextHearingDate").datepicker({
		dateFormat : 'dd-M-yy'
	});
});

</script>
</head>
<body onload="initValues()">
		<center>
		<h2 style="color:#006600;">Loan Lawsuits Activities Entry </h2>
		
		<div class="container">
		<fieldset>	
		   <legend>Borrower Loan Case</legend> 
		   
		     <div class="row">
					<div class="col-15">
						<label for="OfficeCode">Office Code</label>
					</div>
					<div class="col-20">
						<input type="text" id="OfficeCode" name="OfficeCode" >
					</div>	
					<div class="colr-15">
						<label for="BorrowerName">Borrower Name</label>
					</div>
					<div class="colr-20">
						<input type="text" id="BorrowerName" name="BorrowerName" readonly style="width: 280px;" >
					</div>																													
				 </div>
 
		      
		       <div class="row">
						<div class="col-15">
						<label for="LoanCode">Loan Code[13 digit]</label>
					</div>
					<div class="col-20">
						<input type="text" id="LoanCode" name="LoanCode" onkeypress="LoanCodeValidation(event)">
					</div>
					<div class="colr-15">
						<label for="SerialNo">Observation Serial No. </label>
					</div>
					<div class="colr-new">
						<input type="text" id="SerialNo" name="SerialNo" onkeypress="SerialNoValidation(event)">
					</div>	
					 <div class="colr-15" style="width: 200px;">
						<label> NB: Please Enter !!!</label>
					</div>			
				 </div>	
				</fieldset>
				<fieldset>
				<legend>Lawsuit Information</legend>
				 <div class="row">
				<div class="col-15">
					<label for="Status">Legal Status: </label>
				</div>
				<div class="col-20">
					<select name="Status" id="Status" onkeypress="StatusValidation(event)">
					  <option value="Y" >Y-Yes</option>
					  <option value="N" >N-No</option>
					</select>
				</div>
				<div class="colr-15">
					<label for="LawsuitType">Case Type: </label>
				</div>
				<div class="colr-20">
					<select name="LawsuitType" id="LawsuitType" onkeypress="LawsuitTypeValidation(event)">
					  <option value="M" >M-Misc Case</option>
					  <option value="E" >E-Execution Case</option>
					  <option value="W" >W-Writ Case</option>
					  <option value="C" >C-Civil Case</option>
					  <option value="A" >A-Appeal Case</option>
					  <option value="R" >R-Revision Case</option>
					  <option value="I" >I-Review Case</option>
					  <option value="O" >O-Others</option>
					</select>
				</div>										
			 </div>	
				<div class="row">
					<div class="col-15">
						<label for="LawsuitFileDate"> Filing Date </label>
					</div>
					<div class="col-20">
						<input required type="text" id="LawsuitFileDate" name="LawsuitFileDate" onkeypress="LawsuitFileDateValidation(event)">
					</div>	
					
					<div class="colr-15">
						<label for="CourtName">Court Name</label>
					</div>
					<div class="colr-20">
						<input type="text" id="CourtName" name="CourtName" onkeypress="CourtNameValidation(event)">
					</div>
																																	
				 </div>
				 
				 <div class="row">
				 <div class="col-15">
						<label for="SuitValue"> Suit Value </label>
					</div>
					<div class="col-20">
						<input type="text" id="SuitValue" name="SuitValue"  onkeypress="SuitValueValidation(event)">
					</div>	
					
					<div class="colr-15">
						<label for="PLname"> PL Name </label>
					</div>
					<div class="colr-20">
						<input type="text" id="PLname" name="PLname" onkeypress="PLnameValidation(event)">
					</div>	
														
				 </div>	 
				 
				 <div class="row">
				 <div class="col-15">
						<label for="LawsuitNo"> Case Number </label>
					</div>
					<div class="col-20">
						<input type="text" id="LawsuitNo" name="LawsuitNo"  onkeypress="LawsuitNoValidation(event)">
					</div>	
					<div class="colr-15">
						<label for="NextHearingDate"> Next Hearing Date </label>
					</div>
					<div class="colr-20">
						<input type="text" id="NextHearingDate" name="NextHearingDate" onkeypress="NextHearingDateValidation(event)">
					</div>	
					
														
				 </div>	 
				 
				 <div class="row">
					
					
					<div class="col-15">
						<label for="Remarks">Comments by Lawyer</label>
					</div>
					<div class="col-20">
					<textarea id="Remarks"  name="Remarks" rows="4" cols="40" style="width: 553px;" onkeypress="RemarksValidation(event)"></textarea>
						<!--<input type="text" id="Remarks" name="Remarks" style="width: 553px;" onkeypress="RemarksValidation(event)">-->
					</div>
																																	
				 </div>
				
				</fieldset>
				<div class="col-75"></div>
			<div class="row">
				<input type="submit" id="submit" class="button" value="submit" onclick="InsertUpdateLawsuit(event)" >
			</div>
					
		</div>													
		 	
	</center>
</body>
</html>