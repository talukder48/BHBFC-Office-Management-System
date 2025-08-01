<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
<%@ page session="true" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />

<link rel="stylesheet" href="//code.jquery.com/ui/1.12.1/themes/base/jquery-ui.css">
<link rel="stylesheet" href="/resources/demos/style.css">
<script src="https://code.jquery.com/jquery-1.12.4.js"></script>
<script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>
<script src="//ajax.googleapis.com/ajax/libs/jquery/1.12.4/jquery.min.js"></script>
<script src="//ajax.googleapis.com/ajax/libs/jqueryui/1.11.4/jquery-ui.min.js"></script>



<title>Nothi Creation</title>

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
  font-family: "Times New Roman", Times, serif;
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
	width: 15%;
}
.col-20 {
	float: left;
	width: 16%;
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
	
/* cause google chrome cant assign fetched data in front end form */

var userId="";

function IsValidDate(myDate) {
    var filter = /^([012]?\d|3[01])-([Jj][Aa][Nn]|[Ff][Ee][bB]|[Mm][Aa][Rr]|[Aa][Pp][Rr]|[Mm][Aa][Yy]|[Jj][Uu][Nn]|[Jj][u]l|[aA][Uu][gG]|[Ss][eE][pP]|[oO][Cc]|[Nn][oO][Vv]|[Dd][Ee][Cc])-(19|20)\d\d$/
    return filter.test(myDate);
}



function initValues(){	
	document.getElementById("NothiNumberEng").value = "";
	document.getElementById("NothiNumberBan").value =  "";
	/* document.getElementById("NothiNoEng").value = ""; */
	document.getElementById("NothiNoBan").value =  "";
	document.getElementById("NothiNumberEng").focus();
}


function SystemGeneratedNothi(event){
	if (event.keyCode == 13 || event.which == 13) {
	clear();
	SetValue("SystemNothiNumber", document.getElementById("SystemNothiNumber").value,"N");
	SetValue("Class","ITSupportValidator","N");
	SetValue("Method","FetchNothiDetails","L");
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
				if (obj.NOTHI_DESCRIPTION_BAN!=null) {
					var r = confirm("Nothi Data exists!\nDo you want to update?");
					  if (r == true) {	
						    document.getElementById("NothiNumberEng").value = obj.NOTHI_DESCRIPTION_ENG;
							document.getElementById("NothiNumberBan").value = obj.NOTHI_DESCRIPTION_BAN;
							document.getElementById("NothiNoBan").value = obj.NOTHI_NO_BAN;
							document.getElementById("NothiNumberEng").focus();	
					  }
				}
				else{
					    document.getElementById("NothiNumberEng").value = "";
						document.getElementById("NothiNumberBan").value =  "";
						document.getElementById("NothiNoBan").value = "";
						document.getElementById("NothiNumberEng").focus();	
				}
				
			}		
	  });						
	}
}

function NothiNumberEngValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		document.getElementById("NothiNumberBan").focus();		
	}
}


function NothiNumberBanValidation(event){			
if (event.keyCode == 13 || event.which == 13) {
	  document.getElementById("NothiNoBan").focus();
	}
}

function NothiNoBanValidation(event){			
	if (event.keyCode == 13 || event.which == 13) {
		  document.getElementById("submit").focus();
		}
	}


function NothiCreation(event)
{	
		var user = "<%= session.getAttribute("User_Id")%>";
		var UserBranch = "<%= session.getAttribute("BranchCode")%>";
		var UserDept = "<%= session.getAttribute("UserDept")%>";
		clear();
		SetValue("SystemNothiNumber",document.getElementById("SystemNothiNumber").value,"N");
		SetValue("NothiNumberEng",document.getElementById("NothiNumberEng").value,"N");
		SetValue("NothiNumberBan",document.getElementById("NothiNumberBan").value,"N");	
		SetValue("NothiNoBan",document.getElementById("NothiNoBan").value,"N");		
		SetValue("LoggedBranch",UserBranch,"N");	
		SetValue("LoggedDept",UserDept,"N");
		SetValue("User_Id",user,"N");
		SetValue("Class","ITSupportValidator","N");
		SetValue("Method","NothiCreation","L");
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
					}		
 		    });						
}


</script>

</head>
<body onload="initValues()">
	<center>
		<div class="container">
		   		
		    <fieldset>
		      <legend>Nothi Identifier</legend> 

		       <div class="row">
					<div class="col-80">
						<label for="SystemNothiNumber">System Generated Nothi Number (If modification required) and then press ENTER</label>
					</div>
					<div class="col-15">
						<input type="text" id="SystemNothiNumber" name="SystemNothiNumber" onkeypress="SystemGeneratedNothi(event)">
					</div>
			    </div>	
			     </fieldset>
			    <fieldset>
		      <legend>Nothi Details</legend> 	
				<div class="row">	
					<div class="col-15">
						<label for="NothiNumberEng">Nothi Name(English):</label>
					</div>
					<div class="col-80">
						<input type="text" id="NothiNumberEng" name="NothiNumberEng" onkeypress="NothiNumberEngValidation(event)" >
					</div>																				
				 </div>		      				
								
				<div class="row">				
					<div class="col-15">
						<label for="NothiNumberBan">নথির নাম (বাংলা) :</label>
					</div>
					<div class="col-80">
						<input type="text" id="NothiNumberBan" name="NothiNumberBan" onkeypress="NothiNumberBanValidation(event)" >
					</div>																				
				 </div>	
				 <div class="row">				
					<div class="col-15">
						<label for="NothiNoBan">নথির নম্বর (বাংলা) :</label>
					</div>
					<div class="col-80">
						<input type="text" id="NothiNoBan" name="NothiNoBan" onkeypress="NothiNoBanValidation(event)" >
					</div>																				
				 </div>		      				
				<!-- <div class="row">				
					<div class="col-15">
						<label for="NothiNoEng"> স্বারক File No (Eng) :</label>
					</div>
					<div class="col-80">
						<input type="text" id="NothiNoEng" name="NothiNoEng" onkeypress="NothiNoEngValidation(event)" >
					</div>																				
				 </div>	 -->
				
				</fieldset>	
																	
				<div>				
				<br>				
				<div class="col-75"></div>
				<div class="row">
					<input type="submit" id="submit" value="Submit" onclick="NothiCreation(event)" >
				</div>
			 </div>
			</div>
	</center>
</body>
</html>