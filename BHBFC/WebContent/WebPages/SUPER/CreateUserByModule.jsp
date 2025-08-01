<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ page session="true" %>	
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>

<link rel="stylesheet" href="//code.jquery.com/ui/1.12.1/themes/base/jquery-ui.css">
<link rel="stylesheet" href="/resources/demos/style.css">
<script src="https://code.jquery.com/jquery-1.12.4.js"></script>
<script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<style>

.datepicker
{ 
    width: 26em;
    height: 2.5em;
}
body {
  /* background-image: url('../../Media/bg9.jpg') ;
  background-repeat: no-repeat;
  background-size: /* 300px 100px   auto ; */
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
input[type=password],select,textarea {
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
.col-35{
float: left;
	width: 30%;
	margin-top: 6px;
}

.col-75 {
	float: left;
	width: 40%;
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
	
function upperCase(a){
    setTimeout(function(){
        a.value = a.value.toUpperCase();
    }, 1);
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
				var select = document.getElementById("DeptName");                  
				 var item_arrayList = item_srting.split('@');
				 for(var i = 0; i < item_arrayList.length; i++) {
					 item_arrayList[i] = item_arrayList[i].replace("/^\s*/", "").replace("/^\s*/", "");							 
					    var item_keyValue = item_arrayList[i].split(':');
					    var option = document.createElement("option");
					    option.value=item_keyValue[0];
					    option.text=item_keyValue[1];	
					    select.add(option, null);				   				   
				 }
			}
	});			
} 	


function InitValues(){
	LoadDeptList();
	document.getElementById("UserId").value="";
	document.getElementById("userName").value="";
	document.getElementById("branch_code").value="";
	document.getElementById("branch_name").value="";
	document.getElementById("UserPass").value="";
	document.getElementById("ConUserPass").value="";
	document.getElementById("UserId").focus();
}

function UserIdValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if (document.getElementById("UserId").value != "") {
			clear();
			SetValue("UserId",document.getElementById("UserId").value,"N");
			SetValue("Class","LoginValidation","N");
			SetValue("Method","FetchUserData","L");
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
					} else {
						alert(obj.DEPT_CODE);
						document.getElementById("userName").value=obj.USER_NAME;
						document.getElementById("UserRole").value=obj.USER_ROLE;
						document.getElementById("branch_code").value=obj.USER_BRANCH;
						document.getElementById("checkRole").value=obj.CHECK_ROLE;
						document.getElementById("DeptName").value=obj.DEPT_CODE;
						document.getElementById("AuthRole").value=obj.AUTH_ROLE;	 	
						document.getElementById("UserStatus").value=obj.USER_STATUS;						
						document.getElementById("userName").focus();							
				}			
			});								
		}
		else
			{
			alert("User Id Should not be blank");
			document.getElementById("UserId").focus();
		}		
	}
}
function UserNameValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if (document.getElementById("userName").value != "") {
			document.getElementById("UserRole").focus();
		}
		else
			{
			alert("User Name Should not be blank");
			document.getElementById("userName").focus();
		}		
	}
}

function UserRoleKeyPress(event)
{
	if (event.keyCode == 13 || event.which == 13) {
		if (document.getElementById("UserRole").value != "") {
			document.getElementById("branch_code").focus();
		}
	}
}
function BranchKeyPress(event)
{
	if (event.keyCode == 13 || event.which == 13) {
		if (document.getElementById("branch_code").value != "") {
			clear();
		    SetValue("branch_code",document.getElementById("branch_code").value,"N");
			SetValue("Class","PRMSValidator","N");
			SetValue("Method","BranchKeyPress","L");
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
						if (obj.ERROR_MSG != "") {
							alert(obj.ERROR_MSG);
						} else {
							document.getElementById("branch_name").value=obj.BRN_NAME;
							document.getElementById("UserPass").focus();
						}
						
					}	
			});				
						
		}
		else{
			alert("User Id should not be null");
		}
	}
}

function PasswordKeyPress(event)
{
	if (event.keyCode == 13 || event.which == 13) {
		if (document.getElementById("UserPass").value != "") {
			document.getElementById("ConUserPass").focus();
		}
		else{
			alert("Password  should not be null");
		}
	}
}
function RevalidatePassword(event){
	if (event.keyCode == 13 || event.which == 13) {
			if (document.getElementById("ConUserPass").value != "") {
				if (document.getElementById("UserPass").value == document
						.getElementById("ConUserPass").value) {
					document.getElementById("submitLogin").focus();
				} else {
					alert("Password Does not Match");
				}
			} else {
				alert("Password  should not be null");
			}
		}
	}

	function UserCreationFunction(event) {
		var user = "<%= session.getAttribute("User_Id")%>";
		clear();
		SetValue("UserId",document.getElementById("UserId").value,"N");
		SetValue("userName",document.getElementById("userName").value,"N");
		SetValue("UserRole",document.getElementById("UserRole").value,"N");
	    SetValue("branch_code",document.getElementById("branch_code").value,"N");
	    SetValue("branch_name",document.getElementById("branch_name").value,"N");	    
	    SetValue("UserPass",document.getElementById("UserPass").value,"N");
	    SetValue("ConUserPass",document.getElementById("ConUserPass").value,"N");
	    SetValue("DeptName",document.getElementById("DeptName").value,"N");
	    SetValue("checkRole",document.getElementById("checkRole").value,"N");
	    SetValue("AuthRole",document.getElementById("AuthRole").value,"N"); 
	    SetValue("UserStatus",document.getElementById("UserStatus").value,"N");
	    SetValue("loggeduser",user,"N");	    
		SetValue("Class","LoginValidation","N");
		SetValue("Method","UserCreationFunction","L");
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
							InitValues();
					}		
		 });	
}
	
</script>

</head>
<body onload="InitValues()">

<center>
<h2>Module Wise User Creation</h2>

		<div class="container">
				
				<div class="row">				
					<div class="col-15">
						<label for="UserId">UserId/PF</label>
					</div>
					<div class="col-15">
						<input id="UserId" type="text" name="UserId" maxlength="45" onkeypress="UserIdValidation(event)">
					</div>
					
					<div class="col-15">
						<label for="userName">User Name</label>
					</div>
					<div class="col-15">
						<input id="userName" type="text" name="userName" maxlength="45" onkeypress="UserNameValidation(event)">
					</div>
				</div>	
				
		
				<div class="row">
					<div class="col-15">
						<label for="UserRole">User Module</label>
					</div>
					<div class="col-15">
						<select id ="UserRole"  onkeypress="UserRoleKeyPress(event)" style="width: 240px;">			        		
			        		<option  value="S">Super Admin User</option>	
			        		<option  value="K">Branch Office User</option>	
			        		<option  value="G">Head Office User</option>
			        		<option  value="V">ICT Support</option>
			        		<option  value="Z">Zonal office User</option>
			        		<option  value="R">Regional Office User</option>
			        		<option  value="H">HRM User</option>
			        		<option  value="P">PNPS User</option>
			        		<option  value="Q">MIS[Admin] User</option>	
			        		<option  value="1">MIS[Law] User</option>	
			        		<option  value="2">MIS[Loan] User</option>	
			        		<option  value="3">MIS[Audit] User</option>	
			        		<option  value="4">Head Office Common User </option>	
			        		<option  value="5">MIS[Recovery] User</option>	
			        		<option  value="6">MIS[Kharidabari] User</option>	
			        		<option  value="0">Farm Audit User</option>	
			        					        					        			  
			           </select>				
			        </div>
				</div>
				
			   <div class="row">
					<div class="col-15">
						<label for="branch_code">Branch Code</label>
					</div>
					<div class="col-15">
						<input id="branch_code" type="text" name="branch_code"  maxlength="45" onkeypress="BranchKeyPress(event)" onkeydown="upperCase(this)">
					</div>
					
					<div class="col-15">
						<label for="branch_name">Branch Name</label>
					</div>
					<div class="col-15">
						<input id="branch_name" type="text" name="branch_name"  maxlength="45" readonly>
					</div>
					
				</div>	
				
				
				<div class="row">
				<div class="col-15">
						<label for="DeptName">Department Name</label>
					</div>
					<div class="col-15">
					<select id="DeptName" name="DeptName" style="width: 240px;">						
					</select>
				</div>
				</div>	
				
				
				<div class="row">
				
					<div class="col-15">
						<label for="UserPass">User Password</label>
					</div>
					<div class="col-15">
						<input id="UserPass" type="password" name="UserPass" maxlength="45" onkeypress="PasswordKeyPress(event)">
					</div>	
					
					<div class="col-15">
						<label for="ConUserPass">Conirm Password ?</label>
					</div>
					<div class="col-15">
						<input id="ConUserPass" type="password" name="ConUserPass" maxlength="45" onkeypress="RevalidatePassword(event)">
					</div>									
				</div>	
								
				
								
				<div class="row">
					<div class="col-15">
						<label for="checkRole">Checking Access</label>
					</div>
					<div class="col-15">
						<select id ="checkRole"  style="width: 240px;">			        		
			        		<option  value="Y">Y -Yes</option>	
			        		<option  value="N">N-No</option>			        					        			  
			           </select>				
			        </div>
			        
			         <div class="col-15">
						<label for="AuthRole">Authorization Access</label>
					</div>
					<div class="col-15">
						<select id ="AuthRole"  style="width: 240px;">			        		
			        		<option  value="Y">Y -Yes</option>	
			        		<option  value="N">N-No</option>			        					        			  
			           </select>				
			        </div>
			        			      
				</div>	
				<div class="row">
						 <div class="col-15">
						<label for="UserStatus">User Status</label>
					</div>
					<div class="col-15">
						<select id ="UserStatus"  
						 style="width: 240px;">			        		
			        		<option  value="A">A-Active</option>	
			        		<option  value="I">I-InActive</option>	
			        		<option  value="L">L-Locked</option>			        					        			  
			           </select>				
			        </div>
			         
				</div>
				
				<br>
				<div class="col-75"></div>
				<div class="row">
					<input type="submit" id="submitLogin" value="Submit" onclick="UserCreationFunction(event)" >
				</div>				
		</div>	
</center>
</body>
</html>