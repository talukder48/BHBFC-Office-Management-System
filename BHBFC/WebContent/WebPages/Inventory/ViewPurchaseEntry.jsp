
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ page session="true"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<!-- bootstrap -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-1BmE4kWBq78iYhFldvKuhfTAU6auU8tT94WrHftjDbrCEXSU1oBoqyl2QvZ6jIW3"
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

input[type=buttonaccept] {
	background-color: #02a820;
	color: white;
	padding: 12px 20px;
	border: none;
	border-radius: 4px;
	cursor: pointer;
	float: middle;
	text-align: center;
	readonly: true;
}

input[type=buttondel] {
	background-color: #ff5e6b;
	color: white;
	padding: 12px 20px;
	border: none;
	border-radius: 4px;
	cursor: pointer;
	float: middle;
	text-align: center;
	readonly: true;
}

input[type=buttonview] {
	background-color: #006ff7;
	color: white;
	padding: 12px 20px;
	border: none;
	border-radius: 4px;
	cursor: pointer;
	float: middle;
	text-align: center;
	readonly: true;
	display: inline-block;
}

input[type=text], select, textarea {
	color: black;
	padding: 8px 8px;
	border: none;
	border-radius: 1px;
	cursor: pointer;
	float: left;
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
	background-color: #586973; //#3
	CB371 border-radius: 2px;
	padding: 2px;
	color: white;
}

.container {
	background-color: #82a8bf;
	border-radius: 5px;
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
//window.onunload = refreshParent;
function refreshParent() {
    window.opener.location.reload();
    window.close();
}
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
	

var availableTags=[];

var gl_srting="";
var gl_code_search_list=["{}"];
var glcodelist;


function LoadProductList(){
		var UserID= "<%=session.getAttribute("User_Id")%>";
		var branch_code = "<%= session.getAttribute("BranchCode")%>";	
		var date = window.opener.date;
		var serial = window.opener.serial;
		document.getElementById("purchase_date").innerHTML=date;
		document.getElementById("purchase_serial").innerHTML =serial;
 		clear();
 					
 		SetValue("BranchCode", branch_code,"N");
 		SetValue("date",date,"N");
 		SetValue("serial",serial,"N");
		SetValue("Class","InventoryValidation","N");
		SetValue("Method","FetchPurchaseProductList","L");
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
				var product_srting=obj.PRODUCT_LIST;
				
				 var product_arrayList = product_srting.split('.');
				
				 var table = document.getElementById("tranTable");
				 //table.innerHTML ="";
				 var sl=product_arrayList.length-1;
				 //alert(sl);
				 var sum=0;
				 for(var i = 0; i < product_arrayList.length-1; i++) {
				    var product_keyValue =product_arrayList[i].split(',');
				    var rowcnt=table.rows.length;
				    var row = table.insertRow(rowcnt);
				    var cell0 = row.insertCell(0);
				    var cell1 = row.insertCell(1);
				    var cell2 = row.insertCell(2);
				    var cell3 = row.insertCell(3);
				    var cell4 = row.insertCell(4);
				    var cell5 = row.insertCell(5);
				    var cell6 = row.insertCell(6);
				    if(i%2==0){row.style.backgroundColor = "White";}
				    else {row.style.backgroundColor = "LightSteelBlue";}
				    
				    
				    cell0.innerHTML = product_keyValue[0];
				    cell1.innerHTML = product_keyValue[1];
				    cell2.innerHTML = product_keyValue[3];
				    cell3.innerHTML = product_keyValue[4];
				    cell4.innerHTML = product_keyValue[2];
				    
				    cell5.innerHTML = product_keyValue[5];
				    cell6.innerHTML = product_keyValue[6];
				    sum=sum+ parseFloat(product_keyValue[6]);

				 }
				 var rowcnt=table.rows.length;
				 var row = table.insertRow(rowcnt);
  			     var cell0 = row.insertCell(0);
			     var cell1 = row.insertCell(1);
			     var cell2 = row.insertCell(2);
			     var cell3 = row.insertCell(3);
			     var cell4 = row.insertCell(4); 
				 var cell5 = row.insertCell(5);
				 var cell6 = row.insertCell(6);
				 row.style.backgroundColor = "Silver";
				 cell5.innerHTML = 'In Total';
				 cell6.innerHTML = sum;
				 

			}		
		    });	 	
		
}
	
	$(function() {
		$("#DisburseDate").datepicker({
			dateFormat : 'dd-M-yy'
		});
	});


	var arrHead = new Array();	
    arrHead = ['Serial No.','Product Description','Serial From','Serial To','No. of Item','Unit Price','Total Price'];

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
    	var empTab = document.getElementById('tranTable');              
    	
    	for (row = 1; row < empTab.rows.length - 1; row++) {  
    		empTab.deleteRow(oButton.parentNode.parentNode.row);
    	}
    		
            // button -> td -> tr.        
    }

    // delete TABLE row function.
    
    
    function removeAllrow(){
    	
    	var myTab = document.getElementById('tranTable');    	
    	for (row = 1; row < myTab.rows.length - 1; row++) {   		
   		myTab.deleteRow(row);
    	}
    }


function AcceptPurchase() {
	var r=confirm("Are you sure?");
	if(r==true){
		var UserID= "<%=session.getAttribute("User_Id")%>";
		var branch_code = "<%= session.getAttribute("BranchCode")%>";
		var date = window.opener.date;
		var serial = window.opener.serial;
		
			clear();
			SetValue("BranchCode", branch_code,"N");
	   		SetValue("User_ID",UserID,"N");
			SetValue("Date",date ,"N");
			SetValue("Serial",serial ,"N");
			SetValue("Class", "InventoryValidation","N");
			SetValue("Method", "PurchaseAccept","L");	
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
						refreshParent();
						alert(obj.SUCCESS);
					}   						
			});  
	}	
}
    
function RejectPurchase() {
	var r=confirm("Are you sure?");
	if(r==true){
		var UserID= "<%=session.getAttribute("User_Id")%>";
	  	var date = window.opener.date;
	  	var serial = window.opener.serial;
	  	var branch_code = "<%= session.getAttribute("BranchCode")%>";
	  	
  			clear();
  			SetValue("BranchCode", branch_code,"N");
      		SetValue("User_ID",UserID,"N");
  			SetValue("Date",date ,"N");
  			SetValue("Serial",serial ,"N");
  			SetValue("Class", "InventoryValidation","N");
  			SetValue("Method", "PurchaseReject","L");	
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
  						refreshParent();
  						alert(obj.SUCCESS);  						
  					}   						
  			});  
	}
}
    
	
	
<%-- 	var brn_code = "<%= session.getAttribute("BranchCode")%>"; --%>
function initValues(){
	createTable();
	LoadProductList();
	
	var status = window.opener.status;
	if(status==" Approved "){
		button_accept.style.display = "none";
		button_reject.style.display = "none";
	}	   
}

</script>
</head>

<!-- ##### New JSP Code ####-->
<body onload="initValues()">

	<center>
		<div class="containerheader">
			<label><b>Purchase Product List Page</b></label>
		</div>
	</center>
	<br>

	<fieldset>
		<div class="container">
			<button type="button" class="btn btn-secondary"
				data-bs-toggle="tooltip" data-bs-placement="top"
				title="Tooltip on top">Purchase Date :</button>

			<button type="button" class="btn btn-light" id="purchase_date"></button>

			<button type="button" class="btn btn-secondary"
				data-bs-toggle="tooltip" data-bs-placement="top"
				title="Tooltip on top" style="margin-left: 130px;">
				Purchase List No. :</button>

			<button type="button" class="btn btn-light" id="purchase_serial"></button>

		</div>
	</fieldset>
	<br>
	<fieldset>
		<div class="container">
			<div class="gridcontainer">

				<fieldset>
					<legend>Purchase List</legend>
					<div id="gridContainer"></div>
					<br>
				</fieldset>

			</div>
			<button type="button" class="btn btn-success" id="button_accept"
				style="margin-left: 85%" onclick="AcceptPurchase(event)">Approve</button>
				
			<button type="button" class="btn btn-danger" id="button_reject"
				onclick="RejectPurchase(event)">Reject</button>
		</div>
	</fieldset>



	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-ka7Sk0Gln4gmtz2MlQnikT1wXgYsOg+OMhuP+IlRH9sENBO0LRn5q+8nbTov4+1p"
		crossorigin="anonymous"></script>
</body>

</html>