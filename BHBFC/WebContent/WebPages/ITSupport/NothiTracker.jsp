<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<link rel="stylesheet" href="//code.jquery.com/ui/1.12.1/themes/base/jquery-ui.css">
<link rel="stylesheet" href="/resources/demos/style.css">
<script src="https://code.jquery.com/jquery-1.12.4.js"></script>
<script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<title>Nothi Tracker</title>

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
	background-color: #FAE5D3;
	padding: 20px;
}

.col-15 {
	float: left;
	width: 20%;
	text-align: right;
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
	SetValue("Method", "GetFileList","L");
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
			clear();	
			SetValue("File", document.getElementById("File").value,"N");
			SetValue("Date", document.getElementById("Date").value,"N");
			SetValue("SL", document.getElementById("SL").value,"N");
			SetValue("Class", "ITSupportValidator","N");
			SetValue("Method", "FetchNothiActivities","L");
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
						
						}
						
				
					 else {
						if (SL!=null) { 
							var r = confirm("আপনি কি মন্তব্য আপডেট করতে চান ?");
							  if (r == true) {
								  
								  document.getElementById("SL").value=obj.ARTICLE_SL;
								  document.getElementById("Subject").value=obj.SUBJECT;
							      document.getElementById("DeptCode").value=obj.DEPT_CODE;
							      document.getElementById("BranchCode").value = obj.BRANCH_CODE;							      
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


function LoadDeptList(){

	clear();	
	SetValue("Class", "AccontingParameterSetup","N");
	SetValue("Method", "GetDepartmentList","L");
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
				var item_srting=obj.DEPT_LIST;	
				var select = document.getElementById("DeptCode");                  
				 var item_arrayList = item_srting.split('@');
				 for(var i = 0; i < item_arrayList.length; i++) {
					 item_arrayList[i] = item_arrayList[i].replace("/^\s*/", "").replace("/^\s*/", "");							 
					    var item_keyValue = item_arrayList[i].split(':');
					    var option = document.createElement("option");
					    option.value=item_keyValue[0] ;
					    option.text=item_keyValue[1];	
					    select.add(option, null);				   				   
				 }
			}
	});			
} 

function initValues(){
	RefreshPage();
	LoadFileList();	  
	LoadDeptList();	
}

 
function SubmitValidation(event)
{	
	 var c = confirm("Are you sure ?");
	  if (c == true) {		
		 		 var office_code = "<%= session.getAttribute("BranchCode")%>";
				 var User_Id="<%=session.getAttribute("User_Id")%>";	
					clear();					
					SetValue("File",document.getElementById("File").value,"N");
					SetValue("Date",document.getElementById("Date").value,"N");
					SetValue("SL",document.getElementById("SL").value,"N");
					SetValue("Subject",document.getElementById("Subject").value,"N");				
					SetValue("DeptCode",document.getElementById("DeptCode").value, "N");
					SetValue("BranchCode",document.getElementById("BranchCode").value, "N");				
					SetValue("ArticleType","M", "N");
					SetValue("ArticleNo","NA", "N");
					SetValue("User_Id",User_Id,"N");
					SetValue("Class","ITSupportValidator", "N");
					//SetValue("Class","LmsEntryValidation", "N");
					SetValue("Method","SubmitNothiActivities", "L");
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
		  		    });		
	  }	
	}

</script>
</head>
<body onload="initValues()">

	<center>
	<h2 style="color:#006600;"> নথি চলাচল রেজিস্টারে ডাটা এন্ট্রি প্রদান  </h2>
		<div class="container">
		<fieldset>
		<div class="row">
			<div class="col-15">
					<label for="File">নথির নাম  :</label>
				</div>
				<div class="col-20">
						<select id="File" name="File" style="width:590px" onkeypress="FileValidation(event)">						
					</select>
				</div>
		</div>
		
			<div class="row">
			 <div class="col-15">
					<label for="Date">বিতরণের তারিখ :</label>
				</div>
				<div class="col-20">
					<input type="text" id="Date" name="Date" onkeypress="DateValidation(event)">
				</div>
				<div class="colr-15">
					<label for="SL">সিরিয়াল  নম্বর  :</label>
				</div>
				<div class="colr-new">
						<input type="text" id="SL" name="SL" onkeypress="SLValidation(event)">
					</div>	
					 <div class="colr-15" style="width: 200px;">
						<label> মন্তব্য আপডেটের জন্য </label>
					</div>
			 </div>
			 
						 			 					
			<div class="row">				
				<div class="col-15">
							<label for="BranchCode">অফিস  নাম (প্রাপক ): </label>
					</div>
					<div class="col-20">
						<select id="BranchCode" name="BranchCode" >	
						    <option value="0000">Not Applicable</option>
						    <option value="9999">Head Office</option>	
						    <option value="9998">Engineering and Common Service</option> 
							<option value="0100Z">Chattogram Zonal Office</option>
							<option value="0200Z">Khulna Zonal Office</option>
							<option value="0300Z">Rajshahi Zonal Office</option>
							<option value="0400Z">Barishal Zonal Office</option>							
							<option value="0500Z">Sylhet Zonal Office</option>							
							<option value="0600Z">Zonal Office Dhaka North</option>							
							<option value="0800Z">Zonal Office Dhaka South</option>
							<option value="2001Z">Faridpur Zonal Office</option>
							<option value="4000Z">Mymensingh Zonal Office</option>						
							<option value="5000Z">Rangpur Zonal Office</option>		
																									
						</select>
					</div>
												
													
			   </div>
			    <div class="row">
			    	<div class="col-15">
						<label for="DeptCode">ডিপার্টমেন্ট  নাম (প্রাপক ): </label>
					</div>
					<div class="col-20">
					<select id="DeptCode" name="DeptCode" style="width: 254px;">						
					</select>
				    </div>	
			    
			    </div>
			    <div class="row">
				<div class="col-15">
						<label for="Subject">মন্তব্য: </label>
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