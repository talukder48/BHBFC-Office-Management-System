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
.containerheader {
	background-color: #586973; 
	border-radius: 2px;
	padding: 2px;
	color: white;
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
	border-radius: 15px;
	/* background-color: #FAE5D3; */
	background-color: #82a8bf;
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
.colr-25 {
	float: left;
	width: 15%;
	margin-left: 800px;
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
	width: 48%;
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
	 
	  $( "#ProductCode" ).autocomplete({
	    source: availableTags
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
	var User_Id="<%=session.getAttribute("User_Id")%>";	

	var availableTags=[];

	var gl_srting="";
	var gl_code_search_list=["{}"];
	var glcodelist;


	function loadItemProductlist(){
		

		var branch_code = "<%= session.getAttribute("BranchCode")%>";	
		clear();
					
		SetValue("BranchCode", branch_code,"N");
		SetValue("Class", "InventoryValidation","N");
		SetValue("Method", "FetchItemProductData","L");	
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
						product_srting=obj.PRODUCT_LIST;
						//alert(gl_srting);
						 var product_arrayList = product_srting.split(',');
						 for(var i = 0; i < product_arrayList.length; i++) {
							 product_arrayList[i] = product_arrayList[i].replace("/^\s*/", "").replace("/^\s*/", "");				
						    var product_keyValue = product_arrayList[i].split(':');
						    availableTags.push(product_keyValue[1]+":"+product_keyValue[0]);
						 }
					}
			});		
		
	}




$(function() {
	$("#Date").datepicker({
		dateFormat : 'dd-M-yy'
	});
});


function initValues(){
	
	loadItemProductlist();
	document.getElementById("OfficeCode").value = brn_code;
	document.getElementById("ProductCode").value = "";
	document.getElementById("Date").value="";
	document.getElementById("NoOfItems").value="";
	document.getElementById("ProductCode").focus();
	   
}


function refreshValues(){
	
	document.getElementById("OfficeCode").value = brn_code;
	document.getElementById("ProductCode").value = "";
	document.getElementById("Date").value="";
	document.getElementById("NoOfItems").value="";
	document.getElementById("ProductCode").focus();
	   
}


function ItemProductValidation(event){
	
	if (event.keyCode == 13 || event.which == 13) {  
		
		if(document.getElementById("ProductCode").value=="")
		{
			document.getElementById("ProductCode").focus();
		}
		
		else{											
			var branch_code = "<%= session.getAttribute("BranchCode")%>";	
			clear();
							
			SetValue("BranchCode", branch_code,"N");
			SetValue("itemdescription", document.getElementById("ProductCode").value,"N");
			SetValue("Class", "InventoryValidation","N");
			SetValue("Method", "ItemProductValidation","L");	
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
						document.getElementById("ProductCode").focus();
					} else {
// 						if(obj.PRODUCT_SERIAL=="Y")
// 						{
// 							SerialFrom.style.display = "block";
// 							SerialTo.style.display = "block";
// 							SerialFromLabel.style.display = "block";
// 							SerialToLabel.style.display = "block"
// 						}	
						document.getElementById("Date").focus();
					}   						
			}); 
	  }
   }   
	
}


function DateValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("Date").value==""){
			alert("No. of Items can not be blank");
			document.getElementById("Date").focus();	
		}
		else{

			clear();	
			SetValue("OfficeCode", document.getElementById("OfficeCode").value,"N");
			SetValue("ProductCode", document.getElementById("ProductCode").value,"N");
			SetValue("Date", document.getElementById("Date").value,"N");
			SetValue("Class", "InventoryValidation","N");
			SetValue("Method", "FetchDamagedProductData","L");	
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
						if (obj.NO_OF_ITEMS!=null) { 
							var r = confirm("Already damaged product data exists on this date!\nDo you want to update?");
							  if (r == true) {
								     document.getElementById("NoOfItems").value = obj.NO_OF_ITEMS;
									 document.getElementById("NoOfItems").focus();												   
							  }  
							  else
								  {
								  //operation="insert";
								  	  refreshValues();
								  }
						}else{
							alert("No data found for this product on this date!");
							 document.getElementById("NoOfItems").focus();												   
						} 
						
					}		
			  });
		}														
  }
	
	
}



/* function NoOfItemsValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		document.getElementById("submit").focus();
	}
} */

function NoOfItemsValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("NoOfItems").value=="")
		{
		document.getElementById("NoOfItems").focus();
		}else if(isNaN(document.getElementById("NoOfItems").value)){
		alert("Number of Items should be a number!");
		document.getElementById("NoOfItems").focus();
		}else{	
			var branch_code = "<%= session.getAttribute("BranchCode")%>";	
			clear();
							
			SetValue("BranchCode", branch_code,"N");
			SetValue("ProductCode", document.getElementById("ProductCode").value,"N");
			SetValue("Class", "InventoryValidation","N");
			SetValue("Method", "CheckQuantity","L");	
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
						document.getElementById("NoOfItems").focus();
					} else if(parseInt(document.getElementById("NoOfItems").value) > obj.QUANTITY){
						  alert("You do not have this much product for this item!\n Existing quantity of this project: "+obj.QUANTITY);
						  document.getElementById("NoOfItems").value=="";
						  document.getElementById("NoOfItems").focus();
					}else
					{
						document.getElementById("submit").focus();
					}
			});
			
		}
	}
}


function InsertUpdateDamagedProduct(event)
{
	var c = confirm("Are you sure ?");
	  if (c == true) {
		  if (document.getElementById("ProductCode").value==""
				  ||document.getElementById("Date").value==""
					  ||document.getElementById("NoOfItems").value==""
		  
		  )  {
			  
				if(document.getElementById("ProductCode").value==""){
					 alert("Product Code should not be blank !!");
					 document.getElementById("ProductCode").focus();
				}
				else if(document.getElementById("Date").value==""){
					 alert("Entry Date should not be blank !!");
					 document.getElementById("Date").focus();
				}
				else if(document.getElementById("NoOfItems").value==""){
					 alert("No. of Items should not be blank !!");
					 document.getElementById("NoOfItems").focus();
				} 
				
			}
			else
				{
		 		clear();			    
				SetValue("OfficeCode", document.getElementById("OfficeCode").value,"N");
				SetValue("ProductCode", document.getElementById("ProductCode").value,"N");
				SetValue("Date", document.getElementById("Date").value,"N");
				SetValue("NoOfItems", document.getElementById("NoOfItems").value,"N");
 				SetValue("User_Id", User_Id,"N");
				SetValue("Class","InventoryValidation","N");
				SetValue("Method","InsertUpdateDamagedProductData","L");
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
						refreshValues();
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
			<label><b>Damaged Product Entry</b></label>
		</div>
	</center></br>
	<center>
<!-- 		<h2 style="color:#006600;">Damaged Product Entry</h2> -->
		<div class="container">

		<fieldset>
		<legend>Damaged Product Entry</legend> 
			<div class="row">
				<div class="col-15">
					<label for="OfficeCode">Office Code</label>
				</div>
				<div class="col-20">
					<input type="text" id="OfficeCode" name="OfficeCode" readonly>
				</div>
					
				<div class="col-15">
					<label for="ProductCode">Product Code:</label>
				</div>
				<div class="col-20">
					<input type="text" id="ProductCode" name="ProductCode" onkeypress="ItemProductValidation(event)">
				</div>
			</div>
				
			<div class="row">
					 <div class="col-15">
							<label for="Date">Date</label>
						</div>
					<div class="col-20">
						<input  type="text" id="Date" name="Date" onkeypress="DateValidation(event)" >
					</div>
				
				<div class="col-15">
							<label >Press Enter!!!</label>
				</div>		
					
			</div>
			
			

			
			<input type="hidden" name="User" id="User"></input>	
			 
		</fieldset>
		
		
		<fieldset>

				
			<div class="row">
				<div class="col-15">
					<label for="NoOfItems">No of items:</label>
				</div>
				<div class="col-20">
					<input type="text" id="NoOfItems" name="NoOfItems" onkeypress="NoOfItemsValidation(event)">
				</div>
					
					
			</div>
		 

	
		</fieldset>			  			  			  															
 
			<div>				
				<br>				
				<div class="col-75"></div>
				<div class="row">
					<input type="submit" id="submit" value="Submit" onclick="InsertUpdateDamagedProduct(event)">
				</div>
			 </div>
		</div>
	</center>
</body>
</html>