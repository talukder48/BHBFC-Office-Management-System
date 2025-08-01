
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ page session="true"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC" crossorigin="anonymous">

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

<title>Inventory Management</title>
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



input[type=text], select {
	color: black;
	padding: 8px 8px;
	border: inset;
	border-radius: 5px;
	cursor: pointer;
	float: left;
	width: 100%;
	height: 65%;
}

input[type=textarea]{
width: 100%;
height:100%;
border-radius:5%;
}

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
}

.containerheader {
background-color: #586973 ; 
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

        document.getElementById("SerialFrom").value="";
    	document.getElementById("SerialTo").value = "";
    	
		SerialFrom.style.display = "none";
		SerialTo.style.display = "none";
		SerialFromLabel.style.display = "none";
		SerialToLabel.style.display = "none";
		
    	document.getElementById("ItemProduct").focus();
    }
    
    function refreshValues2(){
		document.getElementById("DisburseDate").value="";
		document.getElementById("Remarks").value="";
		
		document.getElementById("RequisitionNo").value="";
		document.getElementById("LetterNo").value="";
		
		document.getElementById("DisbursedBranch").value="";
		document.getElementById("DisbursedDept").value="";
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
		$("#DisburseDate").datepicker({
			dateFormat : 'dd-M-yy'
		});
	});


	var arrHead = new Array();	
    arrHead = ['Activity', 'ItemProduct','Number Of Items','Unit Price','Total Amt','Serial From','Serial To'];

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
    
    function clearTable(){
    	var transactiontable = document.getElementById('tranTable');              
    	var sl = transactiontable.rows.length;
    	var row=0;
    	for (row = 1; row < sl ; row++) {		
    		transactiontable.deleteRow(1);
    	}     
    }

	
	
<%-- 	var brn_code = "<%= session.getAttribute("BranchCode")%>"; --%>
function initValues(){
	createTable();
	loadItemProductlist();
	LoadBranchList();
	LoadDeptList();
	document.getElementById("ItemProduct").value = "";
	document.getElementById("NumberOfItems").value="";

	document.getElementById("SerialFrom").value="";
	document.getElementById("SerialTo").value="";
	
	refreshValues2();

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
							SerialToLabel.style.display = "block";
						}
						else{
							SerialFrom.style.display = "none";
							SerialTo.style.display = "none";
							SerialFromLabel.style.display = "none";
							SerialToLabel.style.display = "none";
						}
						document.getElementById("NumberOfItems").focus();
					}   						
			}); 
	  }
		getQuantity();
		getUnitPrice();
   }   
	
}

function NumberOfItemsValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("NumberOfItems").value=="")
		{
		document.getElementById("NumberOfItems").focus();
		}else if(isNaN(document.getElementById("NumberOfItems").value)){
		alert("Number of Items should be a number!");
		document.getElementById("NumberOfItems").focus();
		}else{	
			var branch_code = "<%= session.getAttribute("BranchCode")%>";	
			clear();
							
			SetValue("BranchCode", branch_code,"N");
			SetValue("ProductCode", document.getElementById("ItemProduct").value,"N");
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
						document.getElementById("NumberOfItems").focus();
					} else if(parseInt(document.getElementById("NumberOfItems").value) > obj.QUANTITY){
						  alert("You do not have this much product for this item!\n Existing quantity of this project: "+obj.QUANTITY);
						  document.getElementById("NumberOfItems").value=="";
						  document.getElementById("NumberOfItems").focus();
					}else
					{
						if(document.getElementById("SerialFrom").style.display == "block"){
							document.getElementById("SerialFrom").focus();
						}
						else{
							document.getElementById("AddEntry").focus();
						}
					}
			});
			
		}
	}
}

function getQuantity(){
	var branch_code = "<%= session.getAttribute("BranchCode")%>";	
	clear();
					
	SetValue("BranchCode", branch_code,"N");
	SetValue("ProductCode", document.getElementById("ItemProduct").value,"N");
	SetValue("Class", "InventoryValidation","N");
	SetValue("Method", "GetQuantity","L");	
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
				
				document.getElementById("quantity").value=obj.QUANTITY;
			}
	});			
}

function getUnitPrice(){
	var branch_code = "<%= session.getAttribute("BranchCode")%>";	
	clear();
					
	SetValue("BranchCode", branch_code,"N");
	SetValue("ProductCode", document.getElementById("ItemProduct").value,"N");
	SetValue("Class", "InventoryValidation","N");
	SetValue("Method", "GetUnitPrice","L");	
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
				
				document.getElementById("Price").value=obj.UNITPRICE;
			}
	});			
}

function UnitPriceValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("SerialFrom").value=="")
		{
			document.getElementById("SerialFrom").focus();
		}else if(isNaN(document.getElementById("SerialFrom").value)){
			alert("Serial From should be a number!");
			document.getElementById("SerialFrom").focus();
		}else{	
		document.getElementById("SerialTo").focus();
		}
	}
}



function SerialFromValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("SerialFrom").value=="")
		{
			document.getElementById("SerialFrom").focus();
		}else if(isNaN(document.getElementById("SerialFrom").value)){
			alert("Serial From should be a number!");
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
			alert("Serial to should be a number!");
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
			    	    else if(parseInt(document.getElementById("NumberOfItems").value) > obj.QUANTITY){
			    	    	 alert("You do not have this much product for this item! Existing quantity of this project: "+obj.QUANTITY);
							  document.getElementById("NumberOfItems").value=="";
							  document.getElementById("NumberOfItems").focus();
			    	    }
			    	    else
			    	    {    
			    	    	addDisburseEntry();
			    	    	if(isNaN(document.getElementById("NumberOfItems").value) || isNaN(document.getElementById("SerialFrom").value) || isNaN(document.getElementById("SerialTo").value)){
			    	    		;//do nothing
			    	    	}else{refreshValues();}
			    	    	
			    	    }
			    });
			    
			    //Creating value for first time
			    if(TableCreated == 0)
			    {
			    	createTable();
			    }
 				    TableCreated = 1;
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

function RequisitionNoValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("RequisitionNo").value=="")
		{
			document.getElementById("RequisitionNo").focus();
		}else{	
		document.getElementById("LetterNo").focus();
		}
	}
}
function LetterNoValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("LetterNo").value=="")
		{
			document.getElementById("LetterNo").focus();
		}else{	
		document.getElementById("DisbursedBranch").focus();
		}
	}
}
function DisbursedBranchValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("DisbursedBranch").value=="")
		{
			document.getElementById("DisbursedBranch").focus();
		}else{	
		document.getElementById("DisbursedDept").focus();
		}
	}
}

function DisbursedDeptValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("DisbursedDept").value=="")
		{
			document.getElementById("DisbursedDept").focus();
		}else{	
		document.getElementById("DisburseDate").focus();
		}
	}
}

function DisburseDateValidation(event){
	if (event.keyCode == 13 || event.which == 13) {
		if(document.getElementById("DisburseDate").value=="")
		{
			document.getElementById("DisburseDate").focus();
		}else{	
		document.getElementById("Remarks").focus();
		}
	}
}



function LoadBranchList(){

	clear();	
	SetValue("Class", "AccontingParameterSetup","N");
	SetValue("Method", "GetBranchList","L");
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
				var item_srting=obj.BRANCH_LIST;	
				var select = document.getElementById("DisbursedBranch");                  
				 var item_arrayList = item_srting.split(',');
				 for(var i = 0; i < item_arrayList.length; i++) {
					 item_arrayList[i] = item_arrayList[i].replace("/^\s*/", "").replace("/^\s*/", "");							 
					    var item_keyValue = item_arrayList[i].split(':');
					    var option = document.createElement("option");
					    option.value=item_keyValue[0] +"#"+ item_keyValue[1];
					    option.text=item_keyValue[1];	
					    select.add(option, null);				   				   
				 }
			}
	});			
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
				var select = document.getElementById("DisbursedDept");                  
				 var item_arrayList = item_srting.split('@');
				 for(var i = 0; i < item_arrayList.length; i++) {
					 item_arrayList[i] = item_arrayList[i].replace("/^\s*/", "").replace("/^\s*/", "");							 
					    var item_keyValue = item_arrayList[i].split(':');
					    var option = document.createElement("option");
					    option.value=item_keyValue[0] +"#"+ item_keyValue[1];
					    option.text=item_keyValue[1];	
					    select.add(option, null);				   				   
				 }
			}
	});			
}

function removeRow(oButton) {
    var empTab = document.getElementById('tranTable');              
    empTab.deleteRow(oButton.parentNode.parentNode.rowIndex); // button -> td -> tr.
}

function addDisburseEntry() {
	if(isNaN(document.getElementById("NumberOfItems").value)){
		alert("Number of Items should be a number!");
		document.getElementById("NumberOfItems").focus();
	}else if(isNaN(document.getElementById("SerialFrom").value)){
		alert("Serial should be a number!");
		document.getElementById("SerialFrom").focus();
	}else if(isNaN(document.getElementById("SerialTo").value)){
		alert("Serial should be a number!");
		document.getElementById("SerialTo").focus();
	}else{
	
		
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
}


function submitTransaction() {
	
  	 var c = confirm("Are you sure ?");
	  if (c == true) {
		  
		  if (document.getElementById("DisburseDate").value=="")  {	  
				 alert("Disburse Date should not be Blank !!");
				 document.getElementById("DisburseDate").focus();
		}
		  else if (document.getElementById("LetterNo").value=="")  {	  
				 alert("Letter Reference No. should not be Blank !!");
				 document.getElementById("LetterNo").focus();
		}
		  else if (document.getElementById("RequisitionNo").value=="")  {	  
				 alert("Requisition No. should not be Blank !!");
				 document.getElementById("RequisitionNo").focus();
		}else if (document.getElementById("DisbursedBranch").value=="")  {	  
			 alert("Disbursed Branch should not be Blank !!");
			 document.getElementById("DisbursedBranch").focus();
		}
		  else if (document.getElementById("DisbursedDept").value=="")  {	  
				 alert("Disbursed Department should not be Blank !!");
				 document.getElementById("DisbursedDept").focus();
		}
		else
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
	        	
	        	//alert(dataGrid);
    	
	        	var BranchCode= "<%=session.getAttribute("BranchCode")%>";
	        	var User_Id="<%=session.getAttribute("User_Id")%>";    	    		        		
	        		      	
	            	      	
	            	if(document.getElementById("Remarks").value==""){
	            		SetValue("Remarks", "N/A","N");
	            	}
	            	else{
	            		SetValue("Remarks", document.getElementById("Remarks").value,"N");
	            	}
	            	
	            	
	            	SetValue("DisburseDate", document.getElementById("DisburseDate").value,"N");
	            	SetValue("LetterNo", document.getElementById("LetterNo").value,"N");
	            	SetValue("RequisitionNo", document.getElementById("RequisitionNo").value,"N");
	            	SetValue("DisbursedBranch", document.getElementById("DisbursedBranch").value,"N");
	            	SetValue("DisbursedDept", document.getElementById("DisbursedDept").value,"N");
	            	SetValue("User_Id", User_Id,"N");
	            	SetValue("gridData", dataGrid,"N");  
	            	SetValue("BranchCode", BranchCode,"N");
	            	SetValue("Class", "InventoryValidation","N");
	    			SetValue("Method", "DisburseEntryMethod","L");	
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
	      				clearTable();
	      				refreshValues();
	      				refreshValues2();

	      			  }
	      		    });	
			}
		    	    		    	  
	  }    	    	  	    	
   }



</script>
</head>





<!-- ##### New JSP Code ####-->
<body onload="initValues()">
	
	<fieldset>
		<div class="container">

			<div class="row">
				<div class="col-15">
					<label for="ItemProduct" class="btn btn-secondary btnsize">Item Product: </label>
				</div>

				<div class="col-20">
					<input type="text" id="ItemProduct" onkeypress="ItemProductValidation(event)">
				</div>
				
				<div class="col-15">
					<label for="NumberOfItems" class="btn btn-secondary btnsize">Number of Items: </label>
				</div>
				
				<div class="col-20">
					<input type="text" id="NumberOfItems" name="NumberOfItems" onkeypress="NumberOfItemsValidation(event)">
				</div>
				
				
			</div>
			
			<div class="row">
				
				<div class="col-15">
					<label for="quantity" class="btn btn-secondary btnsize"> Quantity </label>
				</div>
				<div class="col-20">
					<input type="text" id="quantity" name="quantity" readonly>
				</div>
				
				
				<div class="col-15">
					<label for="Price" class="btn btn-secondary btnsize">Unit Price(weighted) </label>
				</div>
				<div class="col-20">
					<input type="text" id="Price" name="Price" readonly>
				</div>
				
				
			</div>

			<div class="row">
				<div class="col-15">
					<label for="SerialFrom" id="SerialFromLabel" class="btn btn-secondary btnsize" style="display:none">Serial From: </label>
				</div>
				<div class="col-20">
					<input type="text" id="SerialFrom" name="SerialFrom" style="display:none" onkeypress="SerialFromValidation(event)">
				</div>
				<div class="col-15">
					<label for="SerialTo" class="btn btn-secondary btnsize" style="display:none" id="SerialToLabel">Serial To: </label>
				</div>
				<div class="col-20">
					<input type="text" id="SerialTo" name="SerialTo" style="display:none" onkeypress="SerialToValidation(event)">
				</div>
			</div>

			<div class="col-75"></div>
			<div >
				<input type="button" class="btn btn-success" id="AddEntry" value="Add Entry" onclick="AddEntryValidation(event)" style="margin-left:90%;">
			</div>

		</div>
	</fieldset>
		<br>
		<fieldset>
		<div class="container">
				<div class="gridcontainer">

			<fieldset>
				<legend>Disburse List</legend>

				<div id="gridContainer"></div>


			</fieldset>

		</div>

		<div class="containerfooter">
			<br>
				
			<div class="row">
				<div class="col-15">
					<label for="RequisitionNo" class="btn btn-secondary btnsize">Requisition No.: </label>
				</div>

				<div class="col-20">
					<input type="text" id="RequisitionNo" onkeypress="RequisitionNoValidation(event)">
				</div>
				
				<div class="col-15">
					<label for="LetterNo" class="btn btn-secondary btnsize">Letter Ref. No.: </label>
				</div>
				<div class="col-20">
					<input type="text" id="LetterNo" name="LetterNo" onkeypress="LetterNoValidation(event)">
				</div>		
			</div>
			<div class="row">
				<div class="col-15">
					<label for="DisbursedBranch" class="btn btn-secondary btnsize">Disbursed Branch: </label>
				</div>

				<div class="col-20">
					<select id="DisbursedBranch" style="height:75%;" onkeypress="DisbursedBranchValidation(event)"></select>
				</div>
				
				<div class="col-15">
					<label for="DisbursedDept" class="btn btn-secondary btnsize">Disbursed Dept.: </label>
				</div>
				<div class="col-20">
					<select id="DisbursedDept" name="DisbursedDept" style="height:75%;" onkeypress="DisbursedDeptValidation(event)"></select>
				</div>		
			</div>
			
				<div class="row">
				<div class="col-15">
					<label for="DisburseDate"  class="btn btn-secondary btnsize">Disburse Date: </label>
				</div>
				<div class="col-20">
					<input type="text" id="DisburseDate" style="height:50%;" name="DisburseDate" onkeypress="DisburseDateValidation(event)" readonly>
				</div>
				<div class="col-15">
					<label for="Remarks" class="btn btn-secondary btnsize">Remarks: </label>
				</div>
				<div class="col-20">
					<textarea id="Remarks" name="Remarks" rows="3" cols="45"></textarea>
				</div>
				</div>

<!-- 			<div class="row">
				<div class="col-15">
					<label for="Remarks" class="btn btn-secondary btnsize">Remarks: </label>
				</div>
				<div class="col-20">
					<textarea id="Remarks" name="Remarks" rows="3" cols="80"></textarea>
				</div>
			</div> -->
			<br>
				<div class="col-75"></div>
	<div>
		<input type="button" class="btn btn-success" id="submit" value="Submit" onclick="submitTransaction(event)" style="margin-left:90%;">
	</div>

		</div>
		</div>
		</fieldset>
		


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js" integrity="sha384-MrcW6ZMFYlzcLA8Nl+NtUVF0sA7MsXsP1UyJoMp4YLEuNSfAP+JcXn/tWtIaxVXM" crossorigin="anonymous"></script>

</body>

</html>