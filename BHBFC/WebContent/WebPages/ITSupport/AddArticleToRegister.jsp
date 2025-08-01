<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<link rel="stylesheet" href="//code.jquery.com/ui/1.12.1/themes/base/jquery-ui.css">
<link rel="stylesheet" href="/resources/demos/style.css">
<script src="https://code.jquery.com/jquery-1.12.4.js"></script>
<script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Add Register</title>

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
function refreshParent() {
    window.opener.location.reload();
    window.close();
}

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
	
$(function() {
	$("#Date").datepicker({
		dateFormat : 'dd-M-yy'
	});
});

var User_Id="<%=session.getAttribute("User_Id")%>";
var office_code = "<%= session.getAttribute("BranchCode")%>";

function LoadFileList(){
	var user = "<%= session.getAttribute("User_Id")%>";
	var UserBranch = "<%= session.getAttribute("BranchCode")%>";
	var UserDept = "<%= session.getAttribute("UserDept")%>";
	clear();	
	SetValue("LoggedBranch",UserBranch,"N");	
	SetValue("LoggedDept",UserDept,"N");
	SetValue("User_Id",user,"N");
	SetValue("Class", "ITSupportValidator","N");
	SetValue("Method", "GetRegisterList","L");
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
				var item_srting=obj.NOTHI_LIST;	
				var select = document.getElementById("File");                  
				 var item_arrayList = item_srting.split('@');
				 
				 for(var i = 0; i < item_arrayList.length; i++) {
					 item_arrayList[i] = item_arrayList[i].replace("/^\s*/", "").replace("/^\s*/", "");							 
					    var item_keyValue = item_arrayList[i].split(':');
					    var option = document.createElement("option");
					    option.text=item_keyValue[0];
					    option.value=item_keyValue[1];	
					    select.add(option, null);				   				   
				 }
			}
	});			
}

function RefreshPage(){
	
	document.getElementById("Subject").value="";
	document.getElementById("Date").value="";
	document.getElementById("SL").value="";
	document.getElementById("File").focus();
}
function FileValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("File").value==""){
		document.getElementById("File").focus();
		}
		else
			{
			document.getElementById("Date").focus();
			}
	}
}
function DateValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("Date").value==""){
		document.getElementById("Date").focus();
		}
		else
			{
			document.getElementById("Subject").focus();
			}
	}
}
function SLValidation(event){
	if (event.keyCode == 13 || event.which == 13) {	
		if(document.getElementById("SL").value==""){
			 alert("SL Should not be Blank !!");
			 document.getElementById("SL").focus();
		} 
		else if(isNaN(document.getElementById("SL").value)){
			alert("SL Should be number !!");
			 document.getElementById("SL").focus();
		}
		else
		{
			var user = "<%= session.getAttribute("User_Id")%>";
			var UserBranch = "<%= session.getAttribute("BranchCode")%>";
			var UserDept = "<%= session.getAttribute("UserDept")%>";
			
			clear();
			
			SetValue("File", document.getElementById("File").value,"N");
			SetValue("Date", document.getElementById("Date").value,"N");
			SetValue("SL", document.getElementById("SL").value,"N");
			SetValue("Class", "ITSupportValidator","N");
			SetValue("Method", "FetchRegisterActivities","L");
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
						initValues();
						}
						
				
					 else {
						if (SL!=null) { 
							var r = confirm("Register exists!!! \nDo you want to update?");
							  if (r == true) {
								  
								  document.getElementById("SL").value=obj.ARTICLE_SL;
								  document.getElementById("Subject").value=obj.ARTICLE_DETAILS;
								  document.getElementById("Subject").focus();													   
							  }  
							  else
								  {
								  document.getElementById("Subject").focus();
								  }
						
						}else{
							document.getElementById("Subject").focus();	
						} 
						
					}		
			  });
			}
	}
}
function SubjectValidation(event){
	clear();
	if (event.keyCode == 13 || event.which == 13) 
	{
		if(document.getElementById("Subject").value == '')
		{
			document.getElementById("Subject").focus();
		}
		else
		{	
			document.getElementById("submit").focus();
		}
	}
}

function initValues(){
	RefreshPage();
	LoadFileList();	   
}

 
function SubmitValidation(event)
{	
	 var c = confirm("Are you sure ?");
	  if (c == true) {		
		  var User_Id = "<%= session.getAttribute("User_Id")%>";
			
				 if(document.getElementById("File").value=="" || 
						 document.getElementById("Date").value=="" ||
						 document.getElementById("Subject").value==""){
					 if(document.getElementById("File").value==""){
						 alert("File Should not be Blank !!");
						 document.getElementById("File").focus();
					 }
					 else if(document.getElementById("Date").value==""){
						 alert("Article Date Should not be Blank !!");
						 document.getElementById("Date").focus();
					 }
					 else if(document.getElementById("Subject").value==""){
						 alert("Subject Should not be Blank !!");
						 document.getElementById("Subject").focus();
					 }
				 }
				 else{
				 
				clear();
				SetValue("File",document.getElementById("File").value,"N");
				SetValue("Date",document.getElementById("Date").value,"N");
				SetValue("SL",document.getElementById("SL").value,"N");
				SetValue("Subject",document.getElementById("Subject").value,"N");	
				SetValue("User_Id",User_Id,"N");
				SetValue("Class","ITSupportValidator", "N");
				SetValue("Method","SubmitRegisterActivities", "L");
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
						//clear();
						RefreshPage();						
					}		
	  		    });	}						
	  }	}

</script>
</head>
<body onload="initValues()">

	<center>
	<h2 style="color:#006600;"> Article Entry Page</h2>
		<div class="container">
		<fieldset>
		<div class="row">
			<div class="col-15">
					<label for="File">Register Name :</label>
				</div>
				<div class="col-20">
						<select id="File" name="File" style="width:590px" onkeypress="FileValidation(event)">						
					</select>
				</div>
		</div>
		
			<div class="row">
			 <div class="col-15">
					<label for="Date">Article Date</label>
				</div>
				<div class="col-20">
					<input type="text" id="Date" name="Date" onkeypress="DateValidation(event)">
				</div>
				<div class="colr-15">
					<label for="SL">Article SL</label>
				</div>
				<div class="colr-new">
						<input type="text" id="SL" name="SL" onkeypress="SLValidation(event)">
					</div>	
					 <div class="colr-15" style="width: 200px;">
						<label> NB: For modification !!!</label>
					</div>
			 </div>
			 
			 <div class="row">
				<div class="col-15">
						<label for="Subject">Article Details</label>
					</div>
					<div class="col-20">
						<!-- <textarea id="Subject" name="Subject" rows="2" cols="40" style="width:590px" onkeypress="SubjectValidation(event)" ></textarea> -->
						<input type="text" id="Subject" name="Subject" style="width: 563px;" onkeypress="SubjectValidation(event)" >
					</div>
					
													
			 </div>
			 
			 
			
		</fieldset>	
									
			<div class="col-75"></div>
			<div class="row">
				<input type="submit" id="submit" class="button" value="Submit" onclick="SubmitValidation(event)" >
			</div>
		</div>
	</center>
</body>
</html>