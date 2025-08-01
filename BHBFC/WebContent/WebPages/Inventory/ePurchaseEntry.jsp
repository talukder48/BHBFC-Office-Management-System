
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ page session="true"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC"
	crossorigin="anonymous">
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">

<link rel="stylesheet"
	href="//code.jquery.com/ui/1.12.1/themes/base/jquery-ui.css">
<link rel="stylesheet" href="/resources/demos/style.css">
<script src="https://code.jquery.com/jquery-1.12.4.js"></script>
<script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>
<title>Entry Form</title>
<link rel="stylesheet"
	href="//code.jquery.com/ui/1.12.1/themes/base/jquery-ui.css">
<link rel="stylesheet" href="/resources/demos/style.css">
<script src="https://code.jquery.com/jquery-1.12.4.js"></script>
<script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>

<title>Purchase Entry</title>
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
box-sizing




:


 


border-box




;
}
table {
	width: 100%;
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

input[type=text], select  {
	color: black;
	padding: 8px 8px;
	border: inset;
	border-radius: 5px;
	cursor: pointer;
	float: left;
	width: 100%;
	min-width: 100%;
	height: 65%;
}
input[type=textarea]{
width: 100%;
height:100%;
border-radius:5%;
}
/* input[type=text]:focus {
  background-color: grey;
} */

input[type=submit]:hover {
	background-color: #45a049;
}

table, th, td {
	border: solid 1px #000000;
	border-collapse: collapse;
	padding: 4px 8px;
	text-align: center;
	float: center;
}

.gridcontainer {
	background-color: #82a8bf;
/* 	margin-right: 150px; */
}

.containerheader {
	background-color: #586973;
	border-radius: 2px;
	padding: 2px;
	color: white;
}

.container {
	background-color: #82a8bf;
	border-radius: 15px;
	padding: 20px;
}

.containerfooter {
	background-color: #82a8bf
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

.col-35 {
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
	.col-25, .col-75, input[type=submit] {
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
	width: 300px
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

<link
	href="//ajax.googleapis.com/ajax/libs/jqueryui/1.11.4/themes/start/jquery-ui.min.css"
	rel="stylesheet">
<script
	src="//ajax.googleapis.com/ajax/libs/jquery/1.12.4/jquery.min.js"></script>
<script
	src="//ajax.googleapis.com/ajax/libs/jqueryui/1.11.4/jquery-ui.min.js"></script>
<script src="https://code.jquery.com/jquery-1.12.4.js"></script>
<script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>

<script type="text/javascript">

$( function() {
	 
	  $( "#ItemProduct" ).autocomplete({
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
	
    function refreshValues(){
    	document.getElementById("ItemProduct").value="";
    	document.getElementById("NumberOfItems").value="";
        document.getElementById("Price").value="";
        document.getElementById("SerialFrom").value="";
    	document.getElementById("SerialTo").value = "";
    	
		SerialFrom.style.display = "none";
		SerialTo.style.display = "none";
		SerialFromLabel.style.display = "none";
		SerialToLabel.style.display = "none";
		
    	document.getElementById("ItemProduct").focus();
    }
	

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
		$("#PurchaseDate").datepicker({
			dateFormat : 'dd-M-yy'
		});
	});


	var arrHead = new Array();	
    arrHead = ['Activity', 'ItemProduct', 'Number Of Items', 'Price','Amount','Serial From','Serial To'];

    // first create TABLE structure with the headers. 
    function createTable() {
        var tranTable = document.createElement('table');
        tranTable.setAttribute('id', 'tranTable'); // table id.

        var tr = tranTable.insertRow(-1);
        for (var h = 0; h < arrHead.length; h++) {
            var th = document.createElement('th'); // create table headers
            th.innerHTML = arrHead[h];
            tr.appendChild(th);
        }

        var div = document.getElementById('gridContainer');
        div.appendChild(tranTable);  // add the TABLE to the container.
    }
    


    // delete TABLE row function.
    
    
    function removeAllrow(){ 	
    	var transactiontable = document.getElementById('tranTable');              
    	var sl = transactiontable.rows.length;
    	var row=0;
    	for (row = 1; row < sl ; row++) {		
    		transactiontable.deleteRow(1);
    	}  
    }
    
    
    function removeRow(oButton) {
        var empTab = document.getElementById('tranTable');              
        empTab.deleteRow(oButton.parentNode.parentNode.rowIndex); // button -> td -> tr.
    }
	
	
<%-- 	var brn_code = "<%= session.getAttribute("BranchCode")%>"; --%>
	function initValues(){
	createTable();
	loadItemProductlist();
	document.getElementById("ItemProduct").value = "";
	document.getElementById("NumberOfItems").value="";
	document.getElementById("Price").value="";
	document.getElementById("SerialFrom").value="";
	document.getElementById("SerialTo").value="";
	
	document.getElementById("PurchaseDate").value = "";
	document.getElementById("MemoNo").value = "";
	document.getElementById("Remarks").value="";

	document.getElementById("ItemProduct").focus();
	   
}




function ItemProductValidation(event){
	
	if (event.keyCode == 13 || event.which == 13) {  
		
		if(document.getElementById("ItemProduct").value=="")
		{
			document.getElementById("ItemProduct").focus();
		}
		
		else{											
			var branch_code = "<%= session.getAttribute("BranchCode")%>";	
			clear();
							
			SetValue("BranchCode", branch_code,"N");
			SetValue("itemdescription", document.getElementById("ItemProduct").value,"N");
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
						document.getElementById("ItemProduct").focus();
					} else {
						if(obj.PRODUCT_SERIAL=="Y")
						{
							SerialFrom.style.display = "block";
							SerialTo.style.display = "block";
							SerialFromLabel.style.display = "block";
							SerialToLabel.style.display = "block"
						}	
						document.getElementById("NumberOfItems").focus();
					}   						
			}); 
	  }
   }   
	
}


function NumberOfItemsValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("NumberOfItems").value=="")
			{
			document.getElementById("NumberOfItems").focus();
			}
		else if(isNaN(document.getElementById("NumberOfItems").value)){
			alert("Number of Items should be a number!");
			document.getElementById("NumberOfItems").focus();
		}
		else{	
		document.getElementById("Price").focus();
		}
	}
}
function PriceValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
			if(document.getElementById("Price").value=="")
			{
				document.getElementById("Price").focus();
			}else if(isNaN(document.getElementById("Price").value)){
				alert("Price should be a number!");
				document.getElementById("Price").focus();
			}else{	
					if(document.getElementById("SerialFrom").style.display == "block"){
						document.getElementById("SerialFrom").focus();
					}
					else{
						document.getElementById("AddEntry").focus();
					}
			}
	}
}
function SerialFromValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("SerialFrom").value=="")
		{
			document.getElementById("SerialFrom").focus();
		}else if(isNaN(document.getElementById("SerialFrom").value)){
			alert("Serial should be a number!");
			document.getElementById("SerialFrom").focus();
		}else{	
		document.getElementById("SerialTo").focus();
		}
	}
}


function SerialToValidation(event){
	if (event.keyCode == 13 || event.which == 13) {  
		if(document.getElementById("SerialTo").value=="")
		{
			document.getElementById("SerialTo").focus();
		}else if(isNaN(document.getElementById("SerialTo").value)){
			alert("Serial should be a number!");
			document.getElementById("SerialTo").focus();
		}else{	
		document.getElementById("AddEntry").focus();
		}
	}
}

function AddEntryValidation(event)
{

	if(document.getElementById("ItemProduct").value!="")
	{   			   		
    	if(document.getElementById("NumberOfItems").value!="")
    	{
    		if(document.getElementById("Price").value!="")
    		{

		    			var branch_code = "<%= session.getAttribute("BranchCode")%>";	
		    			clear();
		    							
		    			SetValue("BranchCode", branch_code,"N");
    				    SetValue("itemdescription", document.getElementById("ItemProduct").value,"N");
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
    				    	    
    				    	    if (obj.ERROR_MSG != "") 
    				    	    {
    				    			alert(obj.ERROR_MSG);
    				    			document.getElementById("ItemProduct").focus();
    				    		}
    				    	    else
    				    	    {
    				    	    	if(isNaN(document.getElementById("NumberOfItems").value)){
    				    	    		alert("Number of Items should be a number!");
    				    	    		document.getElementById("NumberOfItems").focus();
    				    	    	}else if(isNaN(document.getElementById("Price").value)){
    				    	    		alert("Price should be a number!");
    				    	    		document.getElementById("Price").focus();
    				    	    	}else if(isNaN(document.getElementById("SerialFrom").value)){
    				    	    		alert("Serial should be a number!");
    				    	    		document.getElementById("SerialFrom").focus();
    				    	    	}else if(isNaN(document.getElementById("SerialTo").value)){
    				    	    		alert("Serial should be a number!");
    				    	    		document.getElementById("SerialTo").focus();
    				    	    	}else{
    				    	    	addPurchaseEntry();
    				    	    	refreshValues();
    				    	    	}

    				    	    }
    				    });
    				    
    				    //Creating value for first time
    				    if(TableCreated == 0)
    				    {
    				    	createTable();
    				    }
    				    TableCreated = 1;
    				}

   			else {
    			alert("Price Field is empty");
    			document.getElementById("Price").focus();
    		}
   		}
   		else
   		{
   			alert("Number Of Items Field is empty");    			
   			document.getElementById("NumberOfItems").focus();
    	}
    }
	else
	{
		alert("ItemProduct Field is empty");
		document.getElementById("ItemProduct").focus();
	}
}

function PurchaseDateValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("PurchaseDate").value=="")
		{
			document.getElementById("PurchaseDate").focus();
		}else{	
		document.getElementById("MemoNo").focus();
		}
	}
}

function MemoNoValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("MemoNo").value=="")
		{
			document.getElementById("MemoNo").focus();
		}else{	
		document.getElementById("Remarks").focus();
		}
	}
}

function addPurchaseEntry() {
    var empTab = document.getElementById('tranTable');

    var rowCnt = empTab.rows.length;   // table row count.
    var tr = empTab.insertRow(rowCnt); // the table row.
    tr = empTab.insertRow(rowCnt);
    
    for (var c = 0; c < arrHead.length; c++) {
        var td = document.createElement('td'); // table definition.
        td = tr.insertCell(c);

        if (c == 0) {      // the first column.
            // add a button in every new row in the first column.
            var button = document.createElement('input');

            // set input attributes.
            button.setAttribute('type', 'button');
            button.setAttribute('class', 'btn btn-danger');
            button.setAttribute('value', 'Remove');

            // add button's 'onclick' event.
            button.setAttribute('onclick', 'removeRow(this)');

            td.appendChild(button);
        }
        else {
            // 2nd, 3rd and 4th column, will have textbox.
           
            if (c==1){
            	  var ele = document.createElement('input');
                  ele.setAttribute('type', 'text');
           	      ele.setAttribute('value', document.getElementById("ItemProduct").value);
           	      ele.setAttribute("readonly", true);
           	      td.appendChild(ele);
           }  
            if(c==2){
          	  var ele = document.createElement('input');
              ele.setAttribute('type', 'text');
       	      ele.setAttribute('value', document.getElementById("NumberOfItems").value);
       	      ele.setAttribute("readonly", true);
       	      td.appendChild(ele);
            }
            if (c==3){
            	  var ele = document.createElement('input');
                  ele.setAttribute('type', 'text');
           	      ele.setAttribute('value', document.getElementById("Price").value);
           	      ele.setAttribute("readonly", true);
           	      td.appendChild(ele);
            }
            if (c==4){
          	  var ele = document.createElement('input');
                ele.setAttribute('type', 'text');
         	      ele.setAttribute('value', parseFloat(parseFloat(document.getElementById("NumberOfItems").value)*parseFloat(document.getElementById("Price").value)).toFixed(2));
         	      ele.setAttribute("readonly", true);
         	      td.appendChild(ele);
            }  

            if (c==5){
            	var ele = document.createElement('input');
                ele.setAttribute('type', 'text');
         	      ele.setAttribute('value', document.getElementById("SerialFrom").value);
         	      ele.setAttribute("readonly", true);
         	      td.appendChild(ele);
              } 
            if (c==6){
            	var ele = document.createElement('input');
                ele.setAttribute('type', 'text');
         	      ele.setAttribute('value', document.getElementById("SerialTo").value);
         	      ele.setAttribute("readonly", true);
         	      td.appendChild(ele);
             }  
        }
    }
    
    
}


function submitTransaction() {
	
  	 var c = confirm("Are you sure ?");
	  if (c == true) {		  
		 if (document.getElementById("PurchaseDate").value==""){	  
				 alert("Purchase Date Should not be Blank !!");
				 document.getElementById("PurchaseDate").focus();
		}else if (document.getElementById("MemoNo").value==""){	  
			 alert("Memo Number should not be Blank !!");
			 document.getElementById("MemoNo").focus();
		}else
			{
			clear();  
				var myTab = document.getElementById('tranTable');
	        	var dataGrid="";
	        	var dataclause="";
        		        	
	        	for (row = 1; row < myTab.rows.length - 1; row++) {
	        			
	        		for (c = 0; c < myTab.rows[row].cells.length; c++) {

	        			var element = myTab.rows.item(row).cells[c];
	        			
	        			if (element.childNodes[0].getAttribute('type') == 'text') {    				
	        				dataclause=dataclause+"id"+c+"<cell>"+element.childNodes[0].value;
	        				if(c==6 && row != myTab.rows.length - 1) {						
	        					dataclause+="<sentance>";											
	        				}
	        				if(c>=1 && c<=5){
	        					dataclause+="<clause>";
	        				}
	        				
	        			}
	        		}
	        		dataGrid=dataGrid+dataclause;
	        		dataclause="";
	        	}
	        	var branch_code = "<%= session.getAttribute("BranchCode")%>";	
	        	var User_Id="<%=session.getAttribute("User_Id")%>";    	    		        			      	
	            	if(document.getElementById("Remarks").value==""){
	            		SetValue("Remarks", "N/A","N");
	            	}
	            	else{
	            		SetValue("Remarks", document.getElementById("Remarks").value,"N");
	            	}
	            	
	            	SetValue("BranchCode", branch_code,"N");
	            	SetValue("PurchaseDate", document.getElementById("PurchaseDate").value,"N");
	            	SetValue("MemoNo", document.getElementById("MemoNo").value,"N");
	            	SetValue("purchaseHint", document.getElementById("purchaseHint").value,"N");
	            	            	
	            	SetValue("User_Id", User_Id,"N");
	            	SetValue("gridData", dataGrid,"N");  
	            	SetValue("Class", "InventoryValidation","N");
	    			SetValue("Method", "PurchaseEntryMethod","L");	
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
	      			  else{
	      				alert(obj.SUCCESS_MSG);
	      				refreshValues();
	      				removeAllrow();
	      				document.getElementById("PurchaseDate").value="";
	      				document.getElementById("MemoNo").value="";
	      				document.getElementById("Remarks").value="";
	      			  }
	      		    });	
			}
		    	    		    	  
	  }    	    	  	    	
   }



</script>
</head>





<!-- ##### New JSP Code ####-->
<body onload="initValues()">

		<div class="container">
			<fieldset>
			<div class="row">
				<div class="col-15">
					<label for="ItemProduct" class="btn btn-secondary btnsize">Item Product: </label>
				</div>

				<div class="col-20">
					<input type="text" id="ItemProduct" onkeypress="ItemProductValidation(event)">
				</div>
			</div>


			<div class="row">
				<div class="col-15">
					<label for="NumberOfItems" class="btn btn-secondary btnsize">Number of Items: </label>
				</div>
				<div class="col-20">
					<input type="text" id="NumberOfItems" name="NumberOfItems" onkeypress="NumberOfItemsValidation(event)">
				</div>
				<div class="col-15">
					<label for="Price" class="btn btn-secondary btnsize">Price(Unit) </label>
				</div>
				<div class="col-20">
					<input type="text" id="Price" name="Price" onkeypress="PriceValidation(event)">
				</div>
			</div>

			<div class="row">
				<div class="col-15">
					<label for="SerialFrom" id="SerialFromLabel" class="btn btn-secondary btnsize" style="display: none" >Serial
						From: </label>
				</div>
				<div class="col-20">
					<input type="text" id="SerialFrom" name="SerialFrom"
						style="display: none" onkeypress="SerialFromValidation(event)">
				</div>
				<div class="col-15">
					<label for="SerialTo" class="btn btn-secondary btnsize" btnsize style="display: none" id="SerialToLabel">Serial
						To: </label>
				</div>
				<div class="col-20">
					<input type="text" id="SerialTo" name="SerialTo"
						style="display: none" onkeypress="SerialToValidation(event)">
				</div>
			</div>
			</fieldset>
			<div class="col-75"></div>
			<div>
				<input type="button" class="btn btn-success" id="AddEntry"
					value="Add Entry" onclick="AddEntryValidation(event)" style="margin-left:90%">
			</div>
			
		</div>

	<br>

	<fieldset>
		<div class="container">

			<div class="gridcontainer">

				<fieldset>
					<legend>Purchase List</legend>

					<div id="gridContainer"></div>

				</fieldset>

			</div>
			<br>
			<div class="containerfooter">
			
				<div class="row">
					<div class="col-15">
						<label for="PurchaseDate" class="btn btn-secondary btnsize"  >Purchase Date: </label>
					</div>
					<div class="col-20">
						<input type="text" id="PurchaseDate" name="PurchaseDate" onkeypress="PurchaseDateValidation(event)" readonly>
					</div>
					
				<div class="col-15">
					<label for="MemoNo" class="btn btn-secondary btnsize">Memo No.: </label>
				</div>
				<div class="col-20">
					<input type="text" id="MemoNo" name="MemoNo" onkeypress="MemoNoValidation(event)">
				</div>
				</div>

				<div class="row">
				<div class="col-15">
					<label for="purchaseHint" class="btn btn-secondary btnsize">Purchase Hint </label>
				</div>
				<div class="col-20">
					<input type="text" id="purchaseHint" name="purchaseHint" onkeypress="purchaseHintValidation(event)">
				</div>
				  
				
					<div class="col-15">
						<label for="Remarks" class="btn btn-secondary btnsize">Remarks: </label>
					</div>
					<div class="col-20">
						<textarea id="Remarks" name="Remarks" rows="4" cols="45"></textarea>
					</div>
				</div>

				
				

			</div>
			</br>
			<div>
					<input type="button" class="btn btn-success" id="submit"
						value="Submit" onclick="submitTransaction(event)" style="margin-left:90%">
				</div>

		</div>

	</fieldset>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-MrcW6ZMFYlzcLA8Nl+NtUVF0sA7MsXsP1UyJoMp4YLEuNSfAP+JcXn/tWtIaxVXM"
		crossorigin="anonymous"></script>

</body>

</html>