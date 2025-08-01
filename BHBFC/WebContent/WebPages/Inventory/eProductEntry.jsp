<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page session="true" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC" crossorigin="anonymous">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js" integrity="sha384-MrcW6ZMFYlzcLA8Nl+NtUVF0sA7MsXsP1UyJoMp4YLEuNSfAP+JcXn/tWtIaxVXM" crossorigin="anonymous"></script>

<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">

<link rel="stylesheet" href="//code.jquery.com/ui/1.12.1/themes/base/jquery-ui.css">
<link rel="stylesheet" href="/resources/demos/style.css">
<script src="https://code.jquery.com/jquery-1.12.4.js"></script>
<script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>
<%@ page import = "java.io.*,java.util.*" %>
<%@ page import = "javax.servlet.*,java.text.*" %>
<title>Product Entry</title>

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

input[type=text], select, textarea {
	color: black;
	padding: 8px 8px;
	border: inset;
	border-radius: 5px;
	cursor: pointer;
	float: left;
	width: 100%;
	height: 65%;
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
	background-color: #82a8bf;/* #FAE5D3; */
	padding: 20px;
}
.containerheader {
background-color: #586973 ; //#3CB371
	border-radius: 2px;
	padding: 2px;
	color: white;
}
.rowleftlabel{
	margin-left: 5px;
}
.rowleftinput{
	margin-left: 180px;
	margin-top: 5px;
	width: 20%;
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
	margin-bottom: 60px;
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
.btnsize{
	width: 180px;
	margin-right: 0%;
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
/* cause google chrome cant assign fetched data in front end form */

var userId="";

function IsValidDate(myDate) {
    var filter = /^([012]?\d|3[01])-([Jj][Aa][Nn]|[Ff][Ee][bB]|[Mm][Aa][Rr]|[Aa][Pp][Rr]|[Mm][Aa][Yy]|[Jj][Uu][Nn]|[Jj][u]l|[aA][Uu][gG]|[Ss][eE][pP]|[oO][Cc]|[Nn][oO][Vv]|[Dd][Ee][Cc])-(19|20)\d\d$/
    return filter.test(myDate);
}
function initValues(){	
	operation="";
	document.getElementById("ProductCode").value = "";	
	document.getElementById("ProductDesc").value="";
	document.getElementById("Category").value="";
	document.getElementById("Serialability").value="";
	document.getElementById("ProductLimit").value="";
	
	document.getElementById("ProductCode").focus();		
}


function ProductCodeValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("ProductCode").value==""){
			document.getElementById("ProductCode").focus();
		}else if(isNaN(document.getElementById("ProductCode").value)){
			alert("Product code should be a number.");
		}else if(document.getElementById("ProductCode").value.length<4 || document.getElementById("ProductCode").value.length>4){
			alert("Product code should be of 4 digit.");
		}else{
		clear();
		var branch_code = "<%= session.getAttribute("BranchCode")%>";
		
		SetValue("ProductCode", document.getElementById("ProductCode").value,"N");
		SetValue("BranchCode", branch_code,"N");
		SetValue("Class", "InventoryValidation","N");
		SetValue("Method", "FetchProductName","L");	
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
					initvalues();
				} else if(obj.MSG != ""){
					alert(obj.MSG);
					document.getElementById("ProductDesc").value="";
					document.getElementById("Category").value="";
					document.getElementById("Serialability").value="";
					document.getElementById("ProductLimit").value="";
					document.getElementById("ProductDesc").focus();	
				}else {
					if (obj.PRODUCT_DESC!=null) { 
						var r = confirm("This product code already exist !\nDo you want to update?");
						  if (r == true) {
							  operation="update";
							  document.getElementById("ProductDesc").value=obj.PRODUCT_DESC;
							  document.getElementById("Category").value=obj.CATEGORY;
							  document.getElementById("Serialability").value=obj.PRODUCT_SERIAL;
							  document.getElementById("ProductLimit").value=obj.PRODUCT_LIMIT;
							  document.getElementById("ProductDesc").focus();
						  }else
							  {
							  operation="insert";
							  	  initValues();
							  }
					}else{
						
						document.getElementById("ProductDesc").value="";
						document.getElementById("Category").value="";
						document.getElementById("Serialability").value="";
						document.getElementById("ProductDesc").focus();	
					} 
					
				}		
		  });
	}
  }
}

function ProductDescValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("ProductDesc").value==""){
		document.getElementById("ProductDesc").focus();
		}
		else
			{
			document.getElementById("Category").focus();
			}
	}
}

function CategoryValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("Category").value==""){
		document.getElementById("Category").focus();
		}
		else
			{
			document.getElementById("Serialability").focus();
			}
	}
}


function SerialabilityValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("Serialability").value==""){
		document.getElementById("Serialability").focus();
		}
		else
			{
			document.getElementById("ProductLimit").focus();
			}
	}
}

function ProductLimitValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("ProductLimit").value==""){
		document.getElementById("ProductLimit").focus();
		}else if(isNaN(document.getElementById("ProductLimit").value)){
			alert("Product Limit should be a number.");
		}
		else
			{
			document.getElementById("submit").focus();
			}
	}
}



function SubmitValidation(event)
{	
	 var c = confirm("Are you sure ?");
	  if (c == true) {		  		  
		  if (document.getElementById("ProductCode").value==""
				  ||document.getElementById("ProductDesc").value==""
				  ||document.getElementById("Serialability").value==""
				  ||document.getElementById("Category").value=="")  {
			  
				if(document.getElementById("ProductCode").value==""){
					 alert("Product Code Should not be Blank !!");
					 document.getElementById("ProductCode").focus();
				}else if(isNaN(document.getElementById("ProductCode").value)){
					alert("Product code should be a number.");
					document.getElementById("ProductCode").focus();
				}else if(document.getElementById("ProductCode").value.length<4 || document.getElementById("ProductCode").value.length>4){
					alert("Product code should be of 4 digit.");
					document.getElementById("ProductCode").focus();
				}
				else if(document.getElementById("ProductDesc").value==""){
					 alert("Product Description  Should not be Blank !!");
					 document.getElementById("ProductDesc").focus();
				} 
				else if(document.getElementById("Category").value==""){
					 alert("Category  Should not be Blank !!");
					 document.getElementById("Category").focus();
				}
				else if(document.getElementById("Serialability").value==""){
					 alert("Serialability should not be Blank !!");
					 document.getElementById("Serialability").focus();
				}
				else if(document.getElementById("ProductLimit").value==""){
					 alert("Product Limit should not be Blank !!");
					 document.getElementById("ProductLimit").focus();
				}
			}
			else
				{

		 		var UserID= "<%= session.getAttribute("User_Id")%>";
				var branch_code = "<%= session.getAttribute("BranchCode")%>";			
		 		clear();
		 		
		 		SetValue("User_Id", UserID,"N");
				SetValue("BranchCode", branch_code,"N");		 		
		 		SetValue("Operation", operation,"N");
				SetValue("ProductCode", document.getElementById("ProductCode").value,"N");
				SetValue("ProductDesc", document.getElementById("ProductDesc").value,"N");
				SetValue("Category", document.getElementById("Category").value,"N");
				SetValue("Serialability", document.getElementById("Serialability").value,"N");
				SetValue("ProductLimit", document.getElementById("ProductLimit").value,"N");
				
				SetValue("Class","InventoryValidation","N");
				SetValue("Method","InsertUpdateProduct","L");
				
				
				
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
  							
	   }					
}


</script>

</head>
<body onload="initValues()">

	<center>
		<div class="containerheader">
			<label><b>New Product Entry Page</b></label>
		</div>
	</center>
	<br>
	<div class="container">
		<fieldset>
			<div class="row">
				<div class="col-15">
					<label for="ProductCode" class="btn btn-secondary btnsize">Product Code :</label>
				</div>
							
				<div class="col-20">
					<input type="text" id="ProductCode" name="ProductCode"
						onkeypress="ProductCodeValidation(event)">
				</div>

				<div class="col-15">
					<label for="ProductDesc" class="btn btn-secondary btnsize">Product Description :</label>
				</div>
				<div class="col-20">
					<input type="text" id="ProductDesc" name="ProductDesc" 
						onkeypress="ProductDescValidation(event)">
				</div>
			</div>

			<div class="row">
				<div class="col-15">
					<label for="Category" class="btn btn-secondary btnsize">Category :</label>
				</div>
				<div class="col-20">
					<select id="Category" name="Category" 
						onkeypress="CategoryValidation(event)" class="form-select">
						<option value="Stationary">Stationary</option>
						<option value="Printing">Printing</option>
						<option value="Consumer">Consumer</option>
					</select>
				</div>
				<div class="col-15">
					<label for="Serialability" class="btn btn-secondary btnsize">Serialable? :</label>
				</div>
				<div class="col-20">
					<select id="Serialability" name="Serialability"
						 onkeypress="SerialabilityValidation(event)" class="form-select">
						<option value="Y">Yes</option>
						<option value="N" selected>No</option>
					</select>
				</div>

			</div>
			
			<div class="row">
				<div class="col-15">
					<label for="ProductLimit" class="btn btn-secondary btnsize">Product Lower Limit :</label>
				</div>
							
				<div class="col-20">
					<input type="text" id="ProductLimit" name="ProductLimit"
						onkeypress="ProductLimitValidation(event)">
				</div>

<!-- 				<div class="col-15">
					<label for="ProductDesc" class="btn btn-secondary btnsize">Product Description :</label>
				</div>
				<div class="col-20">
					<input type="text" id="ProductDesc" name="ProductDesc" 
						onkeypress="ProductDescValidation(event)">
				</div> -->
			</div>
			

		</fieldset>


		<div>
			<br>
			<div class="">
				<input type="button" class="btn btn-success" id="submit" style="margin-left: 90%;"
					value="Submit" onclick="SubmitValidation(event)">
			</div>
		</div>
	</div>

</body>
</html>