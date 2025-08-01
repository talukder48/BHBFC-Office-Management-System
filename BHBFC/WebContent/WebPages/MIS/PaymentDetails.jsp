<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>
<%@ page session="true"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Recent Payment List</title>

<link rel="stylesheet"
	href="//code.jquery.com/ui/1.12.1/themes/base/jquery-ui.css">
<link rel="stylesheet" href="/resources/demos/style.css">
<script src="https://code.jquery.com/jquery-1.12.4.js"></script>
<script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>

</head>
<style>
<
style> /* .datepicker
{ 
    width: 10.5em;
    height: 2.5em;
} */ body {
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
input[type=text], select, textarea {
	width: 100%;
	padding: 5px;
	border: 1px solid #ccc;
	border-radius: 4px;
	resize: vertical;
}

label {
	padding: 5px 5px 5px 0;
	display: inline-block;
}

.Authorize {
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

.button {
	display: inline-block;
	padding: 10px 16px;
	font-size: 16px;
	cursor: pointer;
	text-align: center;
	text-decoration: none;
	outline: none;
	color: #fff;
	background-color: #4CAF50;
	border: none;
	border-radius: 15px;
	box-shadow: 0 6px #999;
}

.button1 {
	background-color: white;
	color: black;
	border: 2px solid #4CAF50;
}

.button1:hover {
	background-color: #4CAF50;
	color: white;
}

.button2 {
	background-color: white;
	color: black;
	border: 2px solid #008CBA;
}

.button2:hover {
	background-color: #008CBA;
	color: white;
}

.button3 {
	background-color: white;
	color: black;
	border: 2px solid #f44336;
}

.button3:hover {
	background-color: #f44336;
	color: white;
}

.button4 {
	background-color: white;
	color: black;
	border: 2px solid #e7e7e7;
}

.button4:hover {
	background-color: #e7e7e7;
}

.button5 {
	background-color: white;
	color: black;
	border: 2px solid #555555;
}

.button5:hover {
	background-color: #555555;
	color: white;
}

table, th, td {
	border: .5px solid;
}

th, td {
	height: 50px;
}

table {
	width: 100%;
}

#value {
	width: 25%;
}

#lebel {
	width: 6%;
}

.column {
	float: left;
	width: 100%;
	height: 300px;
	overflow: scroll;
}

/* Clear floats after the columns */
.row:after {
	content: "";
	display: table;
	clear: both;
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



function initValues(){	
	createTransactionTable();	
	CreateActionTable();	   
}


</script>
<script type="text/javascript">

function clearTable(){
	var transactiontable = document.getElementById('transactiontable');              
	var sl = transactiontable.rows.length;
	var row=0;
	for (row = 1; row < sl ; row++) {		
		transactiontable.deleteRow(1);
	}     
} 
	
	var arrHead = new Array();	
    arrHead = ['SL.','Payment Date','Bank','Reference','Deposit Amount'];
    
    function createTransactionTable() {
        var transactionTable = document.createElement('table');
        transactionTable.setAttribute('id', 'transactiontable'); // table id.
        var tr = transactionTable.insertRow(-1);
        for (var h = 0; h < arrHead.length; h++) {
            var th = document.createElement('th'); // create table headers
            th.innerHTML = arrHead[h];
            tr.appendChild(th);
        }
        var div = document.getElementById('gridContainer2');
        div.appendChild(transactionTable);  // add the TABLE to the container.
    }
function clearTable(){
	var transactiontable = document.getElementById('transactiontable');              
	var sl = transactiontable.rows.length;
	var row=0;
	for (row = 1; row < sl ; row++) {		
		transactiontable.deleteRow(1);
	}     
} 

function CreateActionTable(){
	clearTable();	
	var branch_code = "<%= session.getAttribute("BranchCode")%>";
	var UserDept = "<%= session.getAttribute("UserDept")%>";
	clear();	
	SetValue("OfficeCode",window.opener.BranchCode,"N");		
    SetValue("LoanCode",window.opener.LoanAcc,"N");		
	SetValue("Class", "LmsEntryValidation","N");
	SetValue("Method", "ViewRecentPaymentData","L");	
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
					var transaction_srting=obj.LIST;
					
					 var transaction_arrayList = transaction_srting.split('**');
					 var table = document.getElementById("transactiontable");

					 //var sl=transaction_arrayList.length-1;
					 var sl=1;
					 for(var i = 0; i < transaction_arrayList.length-1; i++) {
					    var transaction_keyValue =transaction_arrayList[i].split('@@');
					    var rowcnt=table.rows.length;

					    var row = table.insertRow(sl);
					    
					    var cell0 = row.insertCell(0);
					    var cell1 = row.insertCell(1);
					    var cell2 = row.insertCell(2);
					    var cell3 = row.insertCell(3);
					    var cell4 = row.insertCell(4);
					  
					    if(i%2==0){row.style.backgroundColor = "White";}
					    else {row.style.backgroundColor = "LightSteelBlue";}					    
					    cell0.innerHTML = sl++;					    
					    cell1.innerHTML = transaction_keyValue[0];//date
					    cell2.innerHTML = transaction_keyValue[1];//Nothi no
					    cell3.innerHTML = transaction_keyValue[2];//Nothi Description
					    cell4.innerHTML = transaction_keyValue[3];//Article No
					  
					    				    
					 }
				}
		});		
		
}


</script>

</head>
<body onload="initValues()">
	<div class="row">
		<div class="column" style="background-color: #aaa;">


					<div class="gridcontainer">

						<fieldset>
							<legend>Recent Payment List</legend>
							<div id="gridContainer2"></div>
							<br>
						</fieldset>

					</div>
		</div>

	</div>


</body>
</html>