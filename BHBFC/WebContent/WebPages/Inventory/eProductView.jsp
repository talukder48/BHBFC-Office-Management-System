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
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC" crossorigin="anonymous">
<script src="https://code.jquery.com/jquery-1.12.4.js"></script>
<script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>
<%@ page import = "java.io.*,java.util.*" %>
<%@ page import = "javax.servlet.*,java.text.*" %>
<title>Product View</title>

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
.label{
	background-color: #4e5661;
}
.container {
	border-radius: 5px;
	background-color: #82a8bf;
	
	padding: 20px;
}
table, th, td {
	border: solid 1px #005fa8;
	border-collapse: collapse;
	padding: 4px 8px;
	text-align: center;
	float: center;
}
/*  td:hover {background-color: #ffffff;}  */
.gridcontainer {
	/* background-color: #82a8bf; */
}

.containerheader {
background-color: #586973 ; //#3CB371
	border-radius: 2px;
	padding: 2px;
	color: white;
}


.containerfooter {
	background-color: #8FBC8F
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
.btn
{
	margin-right: 10px;
	width: 120px;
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
	createTable();
	AllValidation();
}


//Table
var arrHead = new Array();	
arrHead = ['Serial', 'Product Code', 'Product Description', 'Product Category','Serialability','Quantity','Total Price'];
function createTable() {
    var tranTable = document.createElement('table');
    tranTable.setAttribute('id', 'myTable'); // table id.
    tranTable.setAttribute('class', "table table-striped");
	
    var tr = tranTable.insertRow(-1);
    for (var h = 0; h < arrHead.length; h++) {
        var th = document.createElement('th'); // create table headers
        th.innerHTML = arrHead[h];
        tr.appendChild(th);
    }
    
    var div = document.getElementById('gridContainer');
    div.appendChild(tranTable);  // add the TABLE to the container.

}
    

/* function clearTable(){
	var table = document.getElementById('myTable');              
	table.innerHTML = "";
	
    var tr = table.insertRow(-1);
    for (var h = 0; h < arrHead.length; h++) {
        var th = document.createElement('th'); // create table headers
        th.innerHTML = arrHead[h];
        tr.appendChild(th);
    }
} */
function clearTable(){
	var transactiontable = document.getElementById('myTable');              
	var sl = transactiontable.rows.length;
	var row=0;
	for (row = 1; row < sl ; row++) {		
		transactiontable.deleteRow(1);
	}     
} 


function removeRow(oButton) {
    //var empTab = document.getElementById('myTable');              
 //   empTab.deleteRow(oButton.parentNode.parentNode.rowIndex); // button -> td -> tr.
 
 var myTab = document.getElementById('myTable');
	var arrValues = new Array();
	var dataGrid="";
	// loop through each row of the table.
	for (row = 1; row < myTab.rows.length - 1; row++) {  
		if  (oButton.parentNode.parentNode.rowIndex==row){
			for (c = 0; c < myTab.rows[row].cells.length; c++) { 		    		        			
    			var arrValuesv = new Array();
    			var element = myTab.rows.item(row).cells[c];								
    			if (element.childNodes[0].getAttribute('type') == 'text') {    				
    				//arrValues.push("'"+c+":" + element.childNodes[0].value + "'");
    				dataGrid=dataGrid+"id"+c+":"+element.childNodes[0].value; 				
    				
    			}
    		}	
		}
		   				
	}
	myTab.deleteRow(oButton.parentNode.parentNode.rowIndex);
 
}


function AllValidation(event)
{
				document.getElementById("all").classList.add('btn-outline-warning');
				document.getElementById("stationary").classList.remove('btn-outline-warning');
				document.getElementById("printsl").classList.remove('btn-outline-warning');
				document.getElementById("consumer").classList.remove('btn-outline-warning');
				document.getElementById("Critical").classList.remove('btn-outline-warning');
				
		 		var UserID= "<%= session.getAttribute("User_Id")%>";
		 		var branch_code = "<%= session.getAttribute("BranchCode")%>";	
		 		clear();
		 					
		 		SetValue("BranchCode", branch_code,"N");	
				SetValue("Class","InventoryValidation","N");
				SetValue("Method","FetchProductall","L");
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
						clearTable();
					} else {				 
						product_srting=obj.PRODUCT_LIST;
						
						 var product_arrayList = product_srting.split('##');
						 var table = document.getElementById("myTable");
						 clearTable();

						 
						 
						 var sl=product_arrayList.length-1;
						 
						 for(var i = 0; i < sl; i++) {
						    var product_keyValue =product_arrayList[i].split(',');
						   
						    var row = table.insertRow(i+1);
						    var cell0 = row.insertCell(0);
						    var cell1 = row.insertCell(1);
						    var cell2 = row.insertCell(2);
						    var cell3 = row.insertCell(3);
						    var cell4 = row.insertCell(4);
						    var cell5 = row.insertCell(5);
						    var cell6 = row.insertCell(6);
						    
						    if(i%2==0){row.style.backgroundColor = "White";}
						    else {row.style.backgroundColor = "LightSteelBlue";}
						    
						    cell0.innerHTML = i+1;
						    cell1.innerHTML = product_keyValue[0];
						    cell2.innerHTML = product_keyValue[1];
						    cell3.innerHTML = product_keyValue[2];
						    cell4.innerHTML = product_keyValue[3];
						    cell5.innerHTML = product_keyValue[4];	
						    cell6.innerHTML = product_keyValue[5];	

						 }

					}		
	  		    });	 			 						  
}
function StationaryValidation(event)
{	
				document.getElementById("stationary").classList.add('btn-outline-warning');
				document.getElementById("all").classList.remove('btn-outline-warning');
				document.getElementById("printsl").classList.remove('btn-outline-warning');
				document.getElementById("consumer").classList.remove('btn-outline-warning');
				document.getElementById("Critical").classList.remove('btn-outline-warning');
				
				var branch_code = "<%= session.getAttribute("BranchCode")%>";	
				clear();
					
				SetValue("BranchCode", branch_code,"N");
		 		SetValue("Category","Stationary","N");
				SetValue("Class","InventoryValidation","N");
				SetValue("Method","FetchProduct","L");
				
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
						clearTable();
					} else {				 
						product_srting=obj.PRODUCT_LIST;
						
						 var product_arrayList = product_srting.split('##');
						 var table = document.getElementById("myTable");
						 clearTable();
						 
						 var sl=product_arrayList.length-1;
						 for(var i = 0; i < sl; i++) {
						    var product_keyValue =product_arrayList[i].split(',');
						   
						    var row = table.insertRow(i+1);
						    var cell0 = row.insertCell(0);
						    var cell1 = row.insertCell(1);
						    var cell2 = row.insertCell(2);
						    var cell3 = row.insertCell(3);
						    var cell4 = row.insertCell(4);
						    var cell5 = row.insertCell(5);
						    var cell6 = row.insertCell(6);
						    
						    if(i%2==0){row.style.backgroundColor = "White";}
						    else {row.style.backgroundColor = "LightSteelBlue";}
						    
						    cell0.innerHTML = i+1;
						    cell1.innerHTML = product_keyValue[0];
						    cell2.innerHTML = product_keyValue[1];
						    cell3.innerHTML = product_keyValue[2];
						    cell4.innerHTML = product_keyValue[3];
						    cell5.innerHTML = product_keyValue[4];	
						    cell6.innerHTML = product_keyValue[5];	

						 }

					}		
	  		    });	 			 						  
}
function PrintingValidation(event)
{	
				document.getElementById("printsl").classList.add('btn-outline-warning');
				document.getElementById("all").classList.remove('btn-outline-warning');
				document.getElementById("stationary").classList.remove('btn-outline-warning');
				document.getElementById("consumer").classList.remove('btn-outline-warning');
				document.getElementById("Critical").classList.remove('btn-outline-warning');
				
				var branch_code = "<%= session.getAttribute("BranchCode")%>";	
				clear();
					
				SetValue("BranchCode", branch_code,"N");
		 		SetValue("Category","Printing","N");
				SetValue("Class","InventoryValidation","N");
				SetValue("Method","FetchProduct","L");
				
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
						clearTable();
					} else {				 
						product_srting=obj.PRODUCT_LIST;
						
						 var product_arrayList = product_srting.split('##');
						 var table = document.getElementById("myTable");
						 clearTable();
						 
						 var sl=product_arrayList.length-1;
						 for(var i = 0; i < sl; i++) {
						    var product_keyValue =product_arrayList[i].split(',');
						   
						    var row = table.insertRow(i+1);
						    var cell0 = row.insertCell(0);
						    var cell1 = row.insertCell(1);
						    var cell2 = row.insertCell(2);
						    var cell3 = row.insertCell(3);
						    var cell4 = row.insertCell(4);
						    var cell5 = row.insertCell(5);
						    var cell6 = row.insertCell(6);
						    
						    
						    if(i%2==0){row.style.backgroundColor = "White";}
						    else {row.style.backgroundColor = "LightSteelBlue";}
						    
						    cell0.innerHTML = i+1;
						    cell1.innerHTML = product_keyValue[0];
						    cell2.innerHTML = product_keyValue[1];
						    cell3.innerHTML = product_keyValue[2];
						    cell4.innerHTML = product_keyValue[3];
						    cell5.innerHTML = product_keyValue[4];
						    cell6.innerHTML = product_keyValue[5];	

						 }

					}		
	  		    });	 			 						  
}


function Printing_Non_SerialValidation(event)
{					
				document.getElementById("printsl").classList.add('btn-outline-warning');
				document.getElementById("all").classList.remove('btn-outline-warning');
				document.getElementById("stationary").classList.remove('btn-outline-warning');
				document.getElementById("consumer").classList.remove('btn-outline-warning');
				document.getElementById("Critical").classList.remove('btn-outline-warning');
				
				var branch_code = "<%= session.getAttribute("BranchCode")%>";	
				clear();
					
				SetValue("BranchCode", branch_code,"N");
		 		SetValue("Category","Printing(NonSerial)","N");
				SetValue("Class","InventoryValidation","N");
				SetValue("Method","FetchProduct","L");
				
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
						clearTable();
					} else {				 
						product_srting=obj.PRODUCT_LIST;
						
						 var product_arrayList = product_srting.split('##');
						 var table = document.getElementById("myTable");
						 clearTable();
						 
						 var sl=product_arrayList.length-1;
						 for(var i = 0; i < sl; i++) {
						    var product_keyValue =product_arrayList[i].split(',');
						   
						    var row = table.insertRow(i+1);
						    var cell0 = row.insertCell(0);
						    var cell1 = row.insertCell(1);
						    var cell2 = row.insertCell(2);
						    var cell3 = row.insertCell(3);
						    var cell4 = row.insertCell(4);
						    var cell5 = row.insertCell(5);
						    var cell6 = row.insertCell(6);
						    
						    if(i%2==0){row.style.backgroundColor = "White";}
						    else {row.style.backgroundColor = "LightSteelBlue";}
						    
						    cell0.innerHTML = i+1;
						    cell1.innerHTML = product_keyValue[0];
						    cell2.innerHTML = product_keyValue[1];
						    cell3.innerHTML = product_keyValue[2];
						    cell4.innerHTML = product_keyValue[3];
						    cell5.innerHTML = product_keyValue[4];
						    cell6.innerHTML = product_keyValue[5];	

						 }

					}		
	  		    });	 			 						  
}


function ConsumerValidation(event)
{
				document.getElementById("consumer").classList.add('btn-outline-warning');
				document.getElementById("all").classList.remove('btn-outline-warning');
				document.getElementById("stationary").classList.remove('btn-outline-warning');
				document.getElementById("printsl").classList.remove('btn-outline-warning');
				document.getElementById("Critical").classList.remove('btn-outline-warning');
				
				var branch_code = "<%= session.getAttribute("BranchCode")%>";	
					
				
		 		clear();
		 		SetValue("BranchCode", branch_code,"N");
		 		SetValue("Category","Consumer","N");
				SetValue("Class","InventoryValidation","N");
				SetValue("Method","FetchProduct","L");
				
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
						clearTable();
					} else {				 
						product_srting=obj.PRODUCT_LIST;
						
						 var product_arrayList = product_srting.split('##');
						 var table = document.getElementById("myTable");
						 clearTable();
						 
						 var sl=product_arrayList.length-1;
						 for(var i = 0; i < sl; i++) {
						    var product_keyValue =product_arrayList[i].split(',');
						   
						    var row = table.insertRow(i+1);
						    var cell0 = row.insertCell(0);
						    var cell1 = row.insertCell(1);
						    var cell2 = row.insertCell(2);
						    var cell3 = row.insertCell(3);
						    var cell4 = row.insertCell(4);
						    var cell5 = row.insertCell(5);
						    var cell6 = row.insertCell(6);
						    
						    
						    if(i%2==0){row.style.backgroundColor = "White";}
						    else {row.style.backgroundColor = "LightSteelBlue";}
						    
						    cell0.innerHTML = i+1;
						    cell1.innerHTML = product_keyValue[0];
						    cell2.innerHTML = product_keyValue[1];
						    cell3.innerHTML = product_keyValue[2];
						    cell4.innerHTML = product_keyValue[3];
						    cell5.innerHTML = product_keyValue[4];	
						    cell6.innerHTML = product_keyValue[5];

						 }

					}		
	  		    });	 			 						  
}

function CriticalValidation(event)
{
				document.getElementById("Critical").classList.add('btn-outline-warning');
				document.getElementById("consumer").classList.remove('btn-outline-warning');
				document.getElementById("all").classList.remove('btn-outline-warning');
				document.getElementById("stationary").classList.remove('btn-outline-warning');
				document.getElementById("printsl").classList.remove('btn-outline-warning');
				
				var branch_code = "<%= session.getAttribute("BranchCode")%>";	
					
				
		 		clear();
		 		SetValue("BranchCode", branch_code,"N");
				SetValue("Class","InventoryValidation","N");
				SetValue("Method","FetchProductCritical","L");
				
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
						clearTable();
					} else {				 
						product_srting=obj.PRODUCT_LIST;
						
						 var product_arrayList = product_srting.split('##');
						 var table = document.getElementById("myTable");
						 clearTable();
						 
						 var sl=product_arrayList.length-1;
						 for(var i = 0; i < sl; i++) {
						    var product_keyValue =product_arrayList[i].split(',');
						   
						    var row = table.insertRow(i+1);
						    var cell0 = row.insertCell(0);
						    var cell1 = row.insertCell(1);
						    var cell2 = row.insertCell(2);
						    var cell3 = row.insertCell(3);
						    var cell4 = row.insertCell(4);
						    var cell5 = row.insertCell(5);
						    var cell6 = row.insertCell(6);
						    
						    
						    if(i%2==0){row.style.backgroundColor = "White";}
						    else {row.style.backgroundColor = "LightSteelBlue";}
						    
						    cell0.innerHTML = i+1;
						    cell1.innerHTML = product_keyValue[0];
						    cell2.innerHTML = product_keyValue[1];
						    cell3.innerHTML = product_keyValue[2];
						    cell4.innerHTML = product_keyValue[3];
						    cell5.innerHTML = product_keyValue[4];	
						    cell6.innerHTML = product_keyValue[5];	

						 }

					}		
	  		    });	 			 						  
}
</script>

</head>
<body onload="initValues()">

	<center>
		<div class="containerheader">
			<label><b>Product View Page</b></label>
		</div>
	</center>
	<br>
	<center>
	<div class="">
		<input type="button" class="btn btn-secondary" id="all" class="btn"
			value="All" onclick="AllValidation(event)"> 
		
		<input type="button" class="btn btn-secondary" id="stationary" class="btn"
			value="Stationary" onclick="StationaryValidation(event)"> 
		
		<input	type="button" class="btn btn-secondary" id="printsl" class="btn"
			value="Printing" onclick="PrintingValidation(event)">
		
		<!-- <input type="submit" id="printnonsl" class="btn" value="Printing(NonSerial)" onclick="Printing_Non_SerialValidation(event)" > -->
		<input type="button" class="btn btn-secondary" id="consumer"
			class="btn" value="Consumer" onclick="ConsumerValidation(event)">
			
			<input type="button" class="btn btn-secondary" id="Critical"
			class="btn" value="Critical" onclick="CriticalValidation(event)">

	</div>
	</center>
	<br>
	<div class="container">
		<div id="gridContainer" class="table table-striped"></div>



	</div>


</body>
</html>