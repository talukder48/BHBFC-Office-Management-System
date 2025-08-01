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
<link rel="stylesheet" href="//code.jquery.com/ui/1.12.1/themes/base/jquery-ui.css">
<link rel="stylesheet" href="/resources/demos/style.css">
<script src="https://code.jquery.com/jquery-1.12.4.js"></script>
<script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>

<title>Entry Form</title>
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
	padding: 5px;
	border: 1px solid #ccc;
	border-radius: 4px;
	resize: vertical;
}

label {
	padding: 5px 5px 5px 0;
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
$( function() {
	 
	  $( "#DistrictCode" ).autocomplete({
	    source: availableTags1
	  });
	} );
$( function() {
	 
	  $( "#ThanaCode" ).autocomplete({
	    source: availableTags2
	  });
	} );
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
	
	var brn_code = "<%= session.getAttribute("BranchCode")%>";
	var availableTags1=[];
	var availableTags2=[];

	var gl_srting="";
	var gl_code_search_list=["{}"];
	var glcodelist;
	var thana;
	var district;
	
	function loadDistrictlist(){

		var loggedBranch="<%=session.getAttribute("BranchCode")%>";
			
		clear();		
		//SetValue("loggedBranch", loggedBranch,"N");
		SetValue("Class", "CFSValidation","N");
		SetValue("Method", "FetchDisData","L");	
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
						    availableTags1.push(gl_keyValue[0]+":"+gl_keyValue[1]);
						    //district = gl_keyValue[0].toString();
						 }
					}
			});		
			
	}
	function loadThanalist(){

		var loggedBranch="<%=session.getAttribute("BranchCode")%>";
			
		clear();		
		//SetValue("loggedBranch", loggedBranch,"N");
		SetValue("Class", "CFSValidation","N");
		SetValue("Method", "FetchThanaData","L");	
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
						    availableTags2.push(gl_keyValue[0]+":"+gl_keyValue[1]);
						    //thana = gl_keyvalue[0].toString();
						 }
					}
			});		
			
	}
function initValues(){
	loadDistrictlist();
	loadThanalist();
	document.getElementById("OfficeCode").value = brn_code;
	document.getElementById("LoanCode").value = "";
	document.getElementById("BorrowerName").value="";   //NAME1
	document.getElementById("JointBorrower").value="";  //NAME2
	document.getElementById("FatherName").value="";     //F_NAME
	document.getElementById("HusbandName").value="";    //H_NAME
	document.getElementById("MotherName").value="";     //M_NAME
	document.getElementById("MailingAddress").value=""; //M_ADD1
	document.getElementById("Name").value=""; 
	document.getElementById("LoanCode2").value=""; 
	document.getElementById("PhoneRes").value="";       //PHONE_RES
	document.getElementById("PhoneOff").value="";       //PHONE_OFF
	document.getElementById("MobileNo").value="";	    //CELL_NO				
	document.getElementById("SiteAddress").value="";    //S_ADD1
	document.getElementById("Email").value="";          //EMAIL
	//document.getElementById("ProjCode").value="";       //PROJ_CODE
	document.getElementById("NID1").value="";           //NID1
	document.getElementById("DistrictCode").value="";   //S_DIST_CODE
	document.getElementById("NID2").value="";           //NID2
	document.getElementById("TaxId").value="";      //S_THANA_CODE
	//document.getElementById("Profession").value="";    
	document.getElementById("BankName").value="";  
	
	document.getElementById("BankAccountNo").value="";  
	document.getElementById("ThanaCode").value="";
	document.getElementById("LoanCode").focus();
	   
}



function FetchData(){
		
												
		var loan = document.getElementById("LoanCode").value;
		if(loan.toString().length != 13 && isNaN(loan))
		{
			confirm("Loan Code should be 13 digit");
			document.getElementById("LoanCode").focus();
		}
		else if(isNaN(document.getElementById("LoanCode").value))
		{
		confirm("Loan Code should be only numbers");
		document.getElementById("LoanCode").focus();
		}
		else
		{	
			clear();
			var string=document.getElementById("LoanCode").value;
			//document.getElementById("LoanCode").value=string.padStart(13, '0');
			SetValue("Page","1", "N"); 
			SetValue("OfficeCode", document.getElementById("OfficeCode").value,"N");
			SetValue("LoanCode", document.getElementById("LoanCode").value,"N");
			SetValue("Class", "CFSValidation","N");
			SetValue("Method", "FetchLoanData","L");	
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
						if (obj.LOAN_CODE!=null) {
							var c = confirm("Profile already initialized!! Do you Want to Update?");
							if (c == true){
							document.getElementById("BorrowerName").value = obj.NAME1;
							document.getElementById("JointBorrower").value= obj.NAME2;
							document.getElementById("FatherName").value=obj.F_NAME;
							document.getElementById("HusbandName").value=obj.H_NAME;
							document.getElementById("MotherName").value=obj.M_NAME;
							document.getElementById("MailingAddress").value=obj.M_ADD;
							document.getElementById("PhoneRes").value=obj.PHONE_RES;
							document.getElementById("PhoneOff").value=obj.PHONE_OFF;
							document.getElementById("MobileNo").value=obj.CELL_NO;						
							document.getElementById("SiteAddress").value=obj.S_ADD;
							document.getElementById("Email").value=obj.EMAIL;
							document.getElementById("ProjCode").value=obj.PROJ_CODE;
							document.getElementById("NID1").value=obj.NID1;
							document.getElementById("DistrictCode").value=obj.S_DIST_CODE;
							document.getElementById("NID2").value=obj.NID2;
							document.getElementById("ThanaCode").value=obj.S_THANA_CODE;
							document.getElementById("TaxId").value=obj.TIN_NO;
							//document.getElementById("ProductNature").value=obj.PRODUCT_NATURE;
							document.getElementById("Gender").value=obj.GENDER;
							document.getElementById("deed").value=obj.DEED;
							document.getElementById("Name").value=obj.DEED_BORROWER_NAME;
							document.getElementById("LoanCode2").value=obj.DEED_LOAN_CODE; 
							document.getElementById("Profession").value=obj.PROFESSION;
							document.getElementById("BankName").value=obj.BANK_NAME;
							document.getElementById("BankAccountNo").value=obj.BANK_ACCOUNT_NO;
							document.getElementById("BorrowerName").focus();
							  }	
						}
						else{
							document.getElementById("BorrowerName").value = "";
							document.getElementById("JointBorrower").value= "";
							document.getElementById("FatherName").value="";
							document.getElementById("HusbandName").value="";
							document.getElementById("MotherName").value="";
							document.getElementById("MailingAddress").value="";
							document.getElementById("PhoneRes").value="";
							document.getElementById("PhoneOff").value="";
							document.getElementById("MobileNo").value="";	
							document.getElementById("Name").value="";
							document.getElementById("LoanCode2").value="";	
							document.getElementById("SiteAddress").value="";
							document.getElementById("Email").value="";
							//document.getElementById("ProjCode").value="";
							document.getElementById("NID1").value="";
							document.getElementById("DistrictCode").value="";
							document.getElementById("NID2").value="";
							document.getElementById("ThanaCode").value="";
							document.getElementById("Gender").value="";
							document.getElementById("TaxId").value="";      //S_THANA_CODE
							//document.getElementById("Profession").value="";    
							document.getElementById("BankName").value="";    
							document.getElementById("BankAccountNo").value="";
							document.getElementById("BorrowerName").focus();
						}
						
					}		
			  });		
		}
	
}



function LoanCodeValidation(event){
	clear();
	if (event.keyCode == 13 || event.which == 13) 
	{
		if(document.getElementById("LoanCode").value.toString().length != 13)
		{
			confirm("Loan Code should be 13 digit");
			document.getElementById("LoanCode").focus();
		}
		else
		{	
			document.getElementById("ProductNature").focus();
		}
	}
}

function BorrowerNameValidation(event){
	if(event.keycode == 13 || event.which == 13){
		if(document.getElementById("BorrowerName").value==""){
			alert("Borrower Name shouldn't be empty!!!");
			document.getElementById("BorrowerName").focus();
		}else{
			document.getElementById("JointBorrower").focus();
		}
		
	}
}
function JointBorrowerValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		document.getElementById("FatherName").focus();
	}
}
function FatherNameValidation(event){
	if(event.keycode == 13 || event.which == 13){
		if(document.getElementById("FatherName").value==""){
			alert("Father Name shouldn't be empty!!!");
			document.getElementById("FatherName").focus();
		}else{
			document.getElementById("MotherName").focus();
		}
		
	}
}
function HusbandNameValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		document.getElementById("MobileNo").focus();
	}
}
function MotherNameValidation(event){
	if(event.keycode == 13 || event.which == 13){
		if(document.getElementById("MotherName").value==""){
			alert("Mother Name shouldn't be empty!!!");
			document.getElementById("MotherName").focus();
		}else{
			document.getElementById("HusbandName").focus();
		}
		
	}
}
function MailingAddressValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("MailingAddress").value == ""){
		document.getElementById("MailingAddress").focus();
		}
		else{
			document.getElementById("SiteAddress").focus();
		}
	}
}
function SiteAddressValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("SiteAddress").value == ""){
		document.getElementById("SiteAddress").focus();
		}
		else{
			document.getElementById("submit").focus();
		}
	}
}
function DistrictCodeValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("DistrictCode").value == ""){
		document.getElementById("DistrictCode").focus();
		}
		else{
			document.getElementById("ThanaCode").focus();
		}
	}
}
function ThanaCodeValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("ThanaCode").value == ""){
		document.getElementById("ThanaCode").focus();
		}
		else{
			document.getElementById("TaxId").focus();
		}
	}
}
function TaxIdValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		var taxid = document.getElementById("TaxId").value;
		var l = taxid.toString().length;
		if(isNaN(taxid)){
			alert("Enter a valid TIN No!!!");
		}
		else if(l == 12)
		{
			document.getElementById("Profession").focus();
		}
		else
		{
			alert("Please enter 12 digit TIN No");
			document.getElementById("TaxId").focus();
		}
	}
}



function ProfessionValidation(event){
	if(event.keycode == 13 || event.which == 13){
		if(document.getElementById("Profession")==""){
			document.getElementById("Profession").focus();
		}else{
			document.getElementById("BankName").focus();
		}
	}
}

function BankNameValidation(event){
	if(event.keycode == 13 || event.which == 13){
		if(document.getElementById("BankName").value==""){
			document.getElementById("BankName").focus();
		}else{
			document.getElementById("BankAccountNo").focus();
		}
		
	}
}

function BankAccountNoValidation(event){
	if(event.keycode == 13 || event.which == 13){
		if(document.getElementById("BankAccountNo").value==""){
			document.getElementById("BankAccountNo").focus();
		}else{
			document.getElementById("MailingAddress").focus();
		}
		
	}
}
function GenderValidation(event){
	if(event.keycode == 13 || event.which == 13){
		if(document.getElementById("Gender").value==""){
			document.getElementById("Gender").focus();
		}else{
			document.getElementById("PhoneRes").focus();
		}
		
	}
}

function deedValidation(event){
	if(event.keycode == 13 || event.which == 13){
		if(document.getElementById("deed").value==""){
			document.getElementById("deed").focus();
		}else{
			if(document.getElementById("deed").value=="Y"){
				document.getElementById("PhoneRes").focus();
			}
			else
			{document.getElementById("LoanCode2").focus();
			}
		}
		
	}
}
function LoanCode2Validation(event){
	if(event.keycode == 13 || event.which == 13){
		var loan = document.getElementById("LoanCode2").value;
		if(document.getElementById("LoanCode2").value.toString().length != 13)
		{
			confirm("Loan Code should be 13 digit");
			document.getElementById("LoanCode2").focus();
		}
		else if(isNaN(document.getElementById("LoanCode2").value))
		{
		confirm("Loan Code should be only numbers");
		document.getElementById("LoanCode2").focus();
		}
		else
		{	
			clear();
			SetValue("OfficeCode", document.getElementById("OfficeCode").value,"N");
			SetValue("LoanCode2", document.getElementById("LoanCode2").value,"N");
			SetValue("Class", "CFSValidation","N");
			SetValue("Method", "FetchDeedLoanData","L");	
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
						document.getElementById("LoanCode2").focus();	
					} else {
						if (obj.NAME1!=null) {
							document.getElementById("Name").value = obj.NAME1;
							
							document.getElementById("PhoneRes").focus();
							  }	
						else{
						
							document.getElementById("PhoneRes").value="";
						}
						
					}		
			  });		
		}
	
		}
	}
function NameValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		document.getElementById("PhoneRes").focus();
	}
}
function PhoneResValidation(event){
	if(event.keycode == 13 || event.which == 13){
			document.getElementById("PhoneOff").focus();
		
	}
}
function PhoneOffValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		document.getElementById("NID1").focus();
	}
}

function MobileNoValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		var phoneno = /^\d{11}$/;
		var inputText=document.getElementById("MobileNo").value;
		if((inputText.match(phoneno))){
			document.getElementById("Gender").focus();
		}else{
			alert("Mobile no: " + document.getElementById("MobileNo").value + " is not valid\nMobile No shoud be 11 digit! ");
		    document.getElementById("MobileNo").focus();
		}
	}
}
function validateEmail(email) {
	  const re = /^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$/;
	  return re.test(email);
	}

function EmailValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("Email").value != ""){
		 if (validateEmail(document.getElementById("Email").value)) {
			 document.getElementById("NID2").focus();
			  } else {
			    alert(document.getElementById("Email").value + " is not valid ");
			    document.getElementById("Email").focus();
			  }
	}
		else
		{
			document.getElementById("NID2").focus();
		}}
}

function ProductNatureValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		document.getElementById("FetchInfo").focus();
	}
}
function ProjCodeValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		document.getElementById("DistrictCode").focus();
	}
}

function NID1Validation(event){
	if (event.keyCode == 13 || event.which == 13) {
		var nid1 = document.getElementById("NID1").value;
		var l = nid1.toString().length;
		if(isNaN(nid1)){
			alert("Enter a valid NID number");
			document.getElementById("NID1").focus();
		}
		else if(l == 10 || l== 13 || l==17)
		{
			document.getElementById("Email").focus();
		}
		else
		{
			alert("Please enter 10 / 13 / 17 digit NID number");
			document.getElementById("NID1").focus();
		}
	}
}
function NID2Validation(event){
	if (event.keyCode == 13 || event.which == 13) {
		
		if(document.getElementById("NID2").value != "")
		{
			var nid2 = document.getElementById("NID2").value;
			var l = nid2.toString().length;
			if(isNaN(nid2)){
				alert("Enter a valid NID number");
			}
			else if(l == 10 || l== 13 || l==17)
			{
				document.getElementById("ProjCode").focus();
			}
			else
			{
				alert("Please enter 10 / 13 / 17 digit NID number");
				document.getElementById("NID2").focus();
			}
		}
		else {
		document.getElementById("ProjCode").focus();
		}
	}
}

function InsertUpdateLoanDataFunc(event)
{	
	 var c = confirm("Are you sure ?");
	  if (c == true) {
		  
		 var branchName= "<%= session.getAttribute("BRN_NAME")%>";
		 var User_Id="<%=session.getAttribute("User_Id")%>";
		 var office_code = "<%= session.getAttribute("BranchCode")%>";
		 
		 district = document.getElementById("DistrictCode").value.toString();
		 thana = document.getElementById("ThanaCode").value.toString();
		 var dis = district.split(":");
		 var tha = thana.split(":");
		 var loan = document.getElementById("LoanCode").value;
		 var loanstr = loan.substr(11,2);

		 var taxid = document.getElementById("TaxId").value;
		 var l = taxid.toString().length;
		 var phoneno = /^\d{11}$/;
		 var inputText=document.getElementById("MobileNo").value;
		 var nid1 = document.getElementById("NID1").value;
		 var ln = nid1.toString().length;
		 var email = document.getElementById("Email").value;
		 var nature = document.getElementById("ProductNature").value;
		 const LoanCode2 = document.getElementById("LoanCode2").value;
		 clear();
		 if(loan.toString().length != 13 && !isNaN(loan) )
			{
				confirm("Loan Code should be 13 digit");
				document.getElementById("LoanCode").focus();
			}
		 else if(parseInt(loanstr)>=30 && (parseInt(loanstr)<60) &&
				 nature != 'MON'){
			 alert("Please select correct Product Nature!");
			 document.getElementById("ProductNature").focus();
		 }
		 else if(document.getElementById("BorrowerName").value==""){
				alert("Borrower Name shouldn't be empty!!!");
				document.getElementById("BorrowerName").focus();
			}
		 else if(document.getElementById("FatherName").value==""){
				alert("Father Name shouldn't be empty!!!");
				document.getElementById("FatherName").focus();
			}
		 else if(document.getElementById("MotherName").value==""){
				alert("Mother Name shouldn't be empty!!!");
				document.getElementById("MotherName").focus();
			}
		 else if(document.getElementById("Gender").value==""){
				alert("Please fill the gender option!!!");
				document.getElementById("Gender").focus();
			}
		 /* else if(document.getElementById("deed").value==""){
			 alert("Please fill the Main Deed option!!!");
			 document.getElementById("deed").focus();
		 } */
		 /* else if((LoanCode2==="" || LoanCode2==="N/A") && document.getElementById("deed").value==="N"){
			 alert("Please fill the Deed Holder's Loan Code!!!");
			 document.getElementById("LoanCode2").focus();
		 } */
		 else if(document.getElementById("MailingAddress").value == ""){
				document.getElementById("MailingAddress").focus();
				}
		 else if(document.getElementById("SiteAddress").value == ""){
				 alert("Site address needs to be filled!!!");
				document.getElementById("SiteAddress").focus();
				}
		 else if(document.getElementById("DistrictCode").value == ""){
				document.getElementById("DistrictCode").focus();
				}
		 else if(document.getElementById("ThanaCode").value == ""){
				document.getElementById("ThanaCode").focus();
				}
		 /* else if(isNaN(taxid) ){
					alert("Enter a valid TIN No!!!");
				} */
		 /* else if(l != 12)
			{
			 alert("Please enter 12 digit TIN No");
				document.getElementById("TaxId").focus();
			} */
		 else if(document.getElementById("BankName").value==""){
				document.getElementById("BankName").focus();
			}
		 else if(document.getElementById("BankAccountNo").value==""){
				document.getElementById("BankAccountNo").focus();
			}
		 /* else if(isNaN(nid1)){
				alert("Enter a valid NID number");
				document.getElementById("NID1").focus();
			}
		else if((ln != 10) && (ln != 13) && (ln != 17))
			{	
			alert("Please enter 10 / 13 / 17 digit NID number");
				document.getElementById("NID1").focus();
			} */
		else if(document.getElementById("Email").value != "" && !validateEmail(document.getElementById("Email").value) && document.getElementById("Email").value != "N/A"){
			alert(document.getElementById("Email").value + " is not valid ");
		    document.getElementById("Email").focus();
				 
		}
		 else if((!inputText.match(phoneno))){
			 alert("Mobile no: " + document.getElementById("MobileNo").value + " is not valid\nMobile No shoud be 11 digit! ");
			    document.getElementById("MobileNo").focus();
			}
		 
		 else{
		    SetValue("OfficeCode",office_code,"N");
			SetValue("LoanCode",document.getElementById("LoanCode").value,"N");
			SetValue("ProductNature",document.getElementById("ProductNature").value,"N");
			SetValue("BorrowerName",document.getElementById("BorrowerName").value,"N");
			SetValue("JointBorrower",document.getElementById("JointBorrower").value,"N");
			SetValue("FatherName",document.getElementById("FatherName").value,"N");
			SetValue("HusbandName",document.getElementById("HusbandName").value,"N");
			SetValue("MotherName",document.getElementById("MotherName").value,"N");
			SetValue("MailingAddress",document.getElementById("MailingAddress").value,"N");
			SetValue("Gender",document.getElementById("Gender").value,"N");
			SetValue("deed",document.getElementById("deed").value,"N");
			
			SetValue("LoanCode2",document.getElementById("LoanCode2").value,"N");
			SetValue("Name",document.getElementById("Name").value,"N");
			
			SetValue("PhoneRes",document.getElementById("PhoneRes").value,"N");
			SetValue("PhoneOff",document.getElementById("PhoneOff").value,"N");
			SetValue("MobileNo",document.getElementById("MobileNo").value,"N");
			SetValue("SiteAddress",document.getElementById("SiteAddress").value,"N");
			SetValue("Email",document.getElementById("Email").value,"N");
			SetValue("ProjCode",document.getElementById("ProjCode").value,"N");
			SetValue("NID1",document.getElementById("NID1").value,"N");
			SetValue("DistrictCode",dis[0],"N");
			SetValue("NID2",document.getElementById("NID2").value,"N");
			SetValue("ThanaCode",tha[0],"N");
			SetValue("TaxId",document.getElementById("TaxId").value,"N");
			SetValue("Profession",document.getElementById("Profession").value,"N");
			SetValue("BankName",document.getElementById("BankName").value,"N");
			SetValue("BankAccountNo",document.getElementById("BankAccountNo").value,"N");
			SetValue("User_Id",User_Id,"N");
			SetValue("Class","CFSValidation","N");
			SetValue("Method","InsertUpdateLoanData","L");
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
					//initValues();
				} else {
					alert(obj.SUCCESS);
					clear();
					initValues();
					//document.getElementById("BankCode").focus();	
					
				}		
  		    });											
	   }	}				
}

</script>
</head>
<body onload="initValues()">
	<center>
	<label>Borrower Basic Information(EMI,ISF,OCR,GOV,Monzil)</label>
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
				<div class="colr-15">
					<label for="LoanCode">Loan Code</label>
				</div>
				<div class="colr-20">
					<input type="text" id="LoanCode" name="LoanCode" onkeypress="LoanCodeValidation(event)" >
				</div>	
			</div>
				
			<div class="row">
				<div class="col-15">
							<label for="ProductNature">Product Nature</label>
					</div>
					<div class="col-20" style="width: 300px; color :red">
						<select id="ProductNature" name="ProductNature" >							
							<option value="EMI" style="color:green" >BHBFC-EMI</option>
							<option value="GOV" style="color:green">BHBFC-GOV </option>
							<option value="OLD" style="color:green" >BHBFC-OLD</option>
							<option value="ISF" style="color:blue">Project-ISF </option>
							<option value="OCR" style="color:blue">Project-OCR </option>
							<option value="MON" style="color:red;background-color: powderblue" >Monzil </option>
							
						</select>
					</div>

					<div class="colr-20">
						<input type="submit" id="fetchInfo" value="Fetch Information" onclick="FetchData()" > <br>
					</div>
			</div>
			<input type="hidden" name="User" id="User"></input>	
			 
		</fieldset>
		
		
		<fieldset>
		<legend>Borrower Details </legend>	
			<div class="row">
				<div class="col-15">
					<label for="BorrowerName">Borrower Name: </label>
				</div>
				<div class="col-20">
					<input type="text" id="BorrowerName" name="BorrowerName" onkeypress="BorrowerNameValidation(event)" >
				</div>
				<div class="colr-15">
					<label for="JointBorrower">Joint borrower: </label>
				</div>
				<div class="colr-20">
					<input type="text" id="JointBorrower" name="JointBorrower"  onkeypress="JointBorrowerValidation(event)" >
				</div>	
			</div>
				
					
			<div class="row">
				<div class="col-15">
					<label for="FatherName">Father Name: </label>
				</div>
				<div class="col-20">
					<input type="text" id="FatherName" name="FatherName"  onkeypress="FatherNameValidation(event)" >
				</div>
				<div class="colr-15">
					<label for="MotherName">Mother Name: </label>
				</div>
				<div class="colr-20">
					<input type="text" id="MotherName" name="MotherName" onkeypress="MotherNameValidation(event)">
				</div>
			</div>
				
			<div class="row">
				<div class="col-15">
					<label for="HusbandName">Husband Name: </label>
				</div>
				<div class="col-20">
					<input type="text" id="HusbandName" name="HusbandName"  onkeypress="HusbandNameValidation(event)" >
				</div>
				<div class="colr-15">
					<label for="MobileNo">Mobile no: </label>
				</div>
				<div class="colr-20">
					<input type="text" id="MobileNo" name="MobileNo" onkeypress="MobileNoValidation(event)">
				</div>											
			 </div>	
			<div class="row">
				<div class="col-15">
					<label for="Gender">Gender: </label>
				</div>
				<div class="col-20">
					<select name="Gender" id="Gender" onkeypress="GenderValidation(event)">
					  <option value="M" >Male</option>
					  <option value="F" >Female</option>
					  <option value="O" >Others(If joint Loan)</option>
					</select>
				</div>	
				
				<div class="colr-15">
					<label for="deed"> Have Main Deed? </label>
				</div>
				<div class="colr-20">
					<select name="deed" id="deed" onkeypress="DeedValidation(event)">
					  <option value="Y" >Y-Yes</option>
					  <option value="N" >N-No</option>
					</select>
				</div>									
			 </div>		
			<div class="row">
			<div class="col-15">
					<label for="LoanCode2">Holder's Loan Code: </label>
				</div>
				<div class="col-20">
					<input type="text" id="LoanCode2" name="LoanCode2"  onkeypress="LoanCode2Validation(event)">
				</div>
				<div class="colr-15">
					<label for="Name">Deed Holder's Name: </label>
				</div>
				<div class="colr-20">
					<input type="text" id="Name" name="Name" readonly  onkeypress="NameValidation(event)">
				</div>		
											
				
			</div>
			
			<div class="row">		
				<div class="col-15">
					<label for="PhoneRes">Phone (Res): </label>
				</div>
				<div class="col-20">
					<input type="text" id="PhoneRes" name="PhoneRes"  onkeypress="PhoneResValidation(event)">
				</div>							
				<div class="colr-15">
					<label for="PhoneOff">Phone (Off): </label>
				</div>
				<div class="colr-20">
					<input type="text" id="PhoneOff" name="PhoneOff"  onkeypress="PhoneOffValidation(event)">
				</div>
			</div>
			
			<div class="row">	
				<div class="col-15">
					<label for="NID1">NID1: </label>
				</div>
				<div class="col-20">
					<input type="text" id="NID1" name="NID1" onkeypress="return NID1Validation(event)">
				</div>
				<div class="colr-15">
					<label for="Email">Email: </label>
				</div>
				<div class="colr-20">
					<input type="text" id="Email" name="Email"  onkeypress="EmailValidation(event)">
				</div>									
				
			</div>
			
			<div class="row">
				<div class="col-15">
					<label for="NID2">NID2: </label>
				</div>
				<div class="col-20">
					<input type="text" id="NID2" name="NID2"  onkeypress="NID2Validation(event)">
				</div>	
				<div class="colr-15">
					<label for="ProjCode">Proj code: </label>
				</div>
				<%/*
				<div class="col-1">
					<input type="text" id="ProjName" name="ProjName"  onkeypress="ProjValidation(event)">
				</div>
				*/%>
				<div class="colr-20">
				<select name="ProjCode" id="ProjCode" onkeypress="ProjCodeValidation(event)">
					  <option value="01" >01-Bhbfc Own</option>
					  <option value="02" >02-Project</option>
					</select>
					<!-- <input type="text" id="ProjCode" name="ProjCode"  onkeypress="ProjCodeValidation(event)"> -->
				</div>
				
			</div>
			
			<div class="row">									
				<div class="col-15">
					<label for="DistrictCode">District Code: </label>
				</div>
				<div class="col-20">
					<input type="text" id="DistrictCode" name="DistrictCode"  onkeypress="DistrictCodeValidation(event)">
				</div>	
				<div class="colr-15">
					<label for="ThanaCode">Thana Code: </label>
				</div>
				<%/*
				<div class="col-3">
					<input type="text" id="ThanaName" name="ThanaName"   onkeypress="ThanaNameValidation(event)">
				</div>	
				*/%>
				<div class="colr-20">
					<input type="text" id="ThanaCode" name="ThanaCode"  onkeypress="ThanaCodeValidation(event)">
				</div>	
				
			</div>
			<div class="row">
				<div class="col-15">
					<label for="TaxId">TAX ID No. (TIN):</label>
				</div>
				<div class="col-20">
					<input type="text" id="TaxId" name="TaxId" onkeypress="TaxIdValidation(event)" >
				</div>
				<div class="colr-15">
					<label for="Profession">Profession:</label>
				</div>
				<div class="colr-20">
					<select name="Profession" id="Profession" onkeypress="ProfessionValidation(event)">
					  <option value="Private Employee" selected>Private Employee</option>
					  <option value="Govt. Employee" >Govt. Employee</option>
					  <option value="Businessman" >Businessman</option>
					  <option value="others" >Others</option>
					</select>
				</div>											
			 </div>
			<div class="row">
				<div class="col-15">
					<label for="BankName">Bank Name:</label>
				</div>
				<div class="col-20">
					<input type="text" id="BankName"  name="BankName" onkeypress="BankNameValidation(event)" >
				</div>
				<div class="colr-15">
					<label for="BankAccountNo">Bank Account No:</label>
				</div>
				<div class="colr-20">
					<input type="text" id="BankAccountNo"  name="BankAccountNo" onkeypress="BankAccountNoValidation(event)" >
				</div>
															
			 </div>
			<div class="row">
				<div class="col-15">
					<label for="MailingAddress">Mailing address: </label>
				</div>
				<div class="col-20">
					<textarea id="MailingAddress"  name="MailingAddress" rows="2" cols="40" onkeypress="MailingAddressValidation(event)"></textarea>
				</div>										
				<div class="colr-15">
						<label for="SiteAddress">Site address: </label>
					</div>
					<div class="colr-20">
						<textarea id="SiteAddress" name="SiteAddress"  rows="2" cols="40" onkeypress="SiteAddressValidation(event)"></textarea>
					</div>
			</div>
	
		</fieldset>			  			  			  															

			<div>				
				<br>				
				<div class="col-75"></div>
				<div class="row">
					<input type="submit" id="submit" value="Submit" onclick="InsertUpdateLoanDataFunc(event)">
				</div>
			 </div>
		</div>
	</center>
</body>
</html>