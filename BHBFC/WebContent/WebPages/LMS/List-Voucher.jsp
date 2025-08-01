
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ page session="true"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<!-- bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-1BmE4kWBq78iYhFldvKuhfTAU6auU8tT94WrHftjDbrCEXSU1oBoqyl2QvZ6jIW3" crossorigin="anonymous">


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





<title>Disburse List</title>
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
/* 	background-color: #82a8bf;  */
/* 	background-color: #ccddff; 
 */
}

.containerheader {
background-color: #586973 ; //#3CB371
	border-radius: 2px;
	padding: 2px;
	color: white;
}
.container {
/*  	background-color: #82a8bf;  */
 	background-color: #FAE5D3; 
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
$(function() {
	$("#FromDate").datepicker({
		dateFormat : 'dd-M-yy'
	});
});
$(function() {
	$("#ToDate").datepicker({
		dateFormat : 'dd-M-yy'
	});
});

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

var arrHead = new Array();	
arrHead = ['SL.','Loan A/C', 'Borrower Name', 'Voucher Date','Voucher Number','View','Authorize','Delete'];

function createTransactionTable() {
    var transactionTable = document.createElement('table');
    transactionTable.setAttribute('id', 'disbursetable'); // table id.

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
	var disbursetable = document.getElementById('disbursetable');              
	var sl = disbursetable.rows.length;

	var row=0;
	for (row = 1; row < sl ; row++) {		
		disbursetable.deleteRow(1);
	}     
}
function FetchVoucherAllList(){
	clearTable();

/* 		if(document.getElementById("FromDate").value=="" && document.getElementById("ToDate").value=="")
			{
			alert("Please, Pick a date");
			}
		else  */
	if(document.getElementById("FromDate").value=="" && document.getElementById("ToDate").value!=""){
		document.getElementById("FromDate").value=document.getElementById("ToDate").value;
	}
	else if(document.getElementById("ToDate").value=="" && document.getElementById("FromDate").value==""){
		document.getElementById("ToDate").value=document.getElementById("FromDate").value;
	}
	var UserID= "<%= session.getAttribute("User_Id")%>";
	var branch_code = "<%= session.getAttribute("BranchCode")%>";	
	clear();
	SetValue("FromDate",document.getElementById("FromDate").value,"N");
	SetValue("ToDate",document.getElementById("ToDate").value,"N");
	SetValue("BranchCode", branch_code,"N");	
	
	
	SetValue("Class","LmsEntryValidation","N");
	SetValue("Method","FetchVoucherListAll","L");//need to change here/ 
	
	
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
			var list_srting=obj.LIST;
			
			 var arrayList = list_srting.split('**');
			 
			
			 var table = document.getElementById("disbursetable");
			 var sl=arrayList.length-1;
			 var sl=1;
			 for(var i = 0; i < arrayList.length-1; i++) {
			    var keyValue =arrayList[i].split('@');
			    
			    var rowcnt=table.rows.length;
			    var row = table.insertRow(rowcnt);
			    
			    var cell0 = row.insertCell(0);
			    
			    var cell1 = row.insertCell(1);
			    var cell2 = row.insertCell(2);
			    var cell3 = row.insertCell(3);
			    var cell4 = row.insertCell(4);
			   
			    var cell5 = row.insertCell(5);
			    var cell6 = row.insertCell(6);
			    var cell7 = row.insertCell(7);
			    
			    if(i%2==0){row.style.backgroundColor = "White";}
			    else {row.style.backgroundColor = "LightSteelBlue";}
			    
			    cell0.innerHTML = sl++;
			    
			    cell1.innerHTML = keyValue[0];//loan code
			    cell2.innerHTML = keyValue[1];
			    cell3.innerHTML = keyValue[2];
			    cell4.innerHTML = keyValue[3];
			    
			    
			    var button1 = document.createElement('input');
	            button1.setAttribute('type', 'button');
	            button1.setAttribute('class', 'btn btn-primary');
	            button1.setAttribute('value', 'View');
	           	button1.setAttribute('onclick', 'ViewVoucher(this)');
			    cell5.appendChild(button1); 
			    
			    
			    var button2 = document.createElement('input');
	            button2.setAttribute('type', 'button');
	            button2.setAttribute('class', 'btn btn-success');
	            button2.setAttribute('value', 'Authorize');
	           	button2.setAttribute('onclick', 'AuthorizeVoucher(this)');
			    cell6.appendChild(button2);

			    var button3 = document.createElement('input');
	            button3.setAttribute('type', 'button');
	            button3.setAttribute('class', 'btn btn-danger');
	            button3.setAttribute('value', 'Delete');
	           	button3.setAttribute('onclick', 'DeleteVoucher(this)');
			    cell7.appendChild(button3);
			   
			 }
		}		
	    });	 		
}




function ViewVoucher(oButton){
  	var User_Id="<%=session.getAttribute("User_Id")%>";
  	var myTab = document.getElementById('disbursetable');
  	var row=oButton.parentNode.parentNode.rowIndex;
  	var LoanAC=myTab.rows.item(row).cells[1].innerHTML;
	var borrower_name=myTab.rows.item(row).cells[2].innerHTML;
	var VoucherDate=myTab.rows.item(row).cells[3].innerHTML;
	var VoucherNo=myTab.rows.item(row).cells[4].innerHTML;
 
	window.open(window.location+ "../../SingleVoucherView.jsp", "_blank", "toolbar=yes,scrollbars=yes,resizable=yes,top=0,left=0,width=1200,height=800");
	
	window.LoanAC=LoanAC;
	window.borrower_name=borrower_name;
	window.VoucherDate=VoucherDate;
	window.VoucherNo=VoucherNo;
    }
    
    
 function OpenVoucher(){
	 window.open(window.location+ "../../VoucherEntryFormNew.jsp", "_blank", "toolbar=yes,scrollbars=yes,resizable=yes,top=0,left=0,width=1200,height=1000");
 }   
    
function AuthorizeVoucher(oButton) {
	var c=confirm("Are you sure?");
	if(c==true){
     	var myTab = document.getElementById('disbursetable');

				var row = oButton.parentNode.parentNode.rowIndex; 
		  		var LoanCode=myTab.rows.item(row).cells[1].innerHTML;
		  		var VoucherDate=myTab.rows.item(row).cells[3].innerHTML;
		  		var VouchNo=myTab.rows.item(row).cells[4].innerHTML;
  				
		  		var User_Id="<%=session.getAttribute("User_Id")%>";
		  		var branch_code = "<%= session.getAttribute("BranchCode")%>";	
    			clear();
    			SetValue("BranchCode", branch_code,"N");
        		SetValue("User_Id",User_Id,"N");       		
        		SetValue("LoanCode",LoanCode,"N");
        		SetValue("VouchNo",VouchNo,"N");
        		SetValue("VoucherDate",VoucherDate,"N");
    			SetValue("Class", "LmsEntryValidation","N");
    			SetValue("Method", "AuthorizeVoucher","L");	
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
    					}   						
    			});  

    	myTab.deleteRow(oButton.parentNode.parentNode.rowIndex);
	}
    }
    
    function DeleteVoucher(oButton) {
	var c=confirm("Are you sure?");
	if(c==true){
		var myTab = document.getElementById('disbursetable');

		var row = oButton.parentNode.parentNode.rowIndex; 
  		var LoanCode=myTab.rows.item(row).cells[1].innerHTML;
  		var VoucherDate=myTab.rows.item(row).cells[3].innerHTML;
  		var VouchNo=myTab.rows.item(row).cells[4].innerHTML;
			
  		var User_Id="<%=session.getAttribute("User_Id")%>";
  		var branch_code = "<%= session.getAttribute("BranchCode")%>";	
		clear();
		SetValue("BranchCode", branch_code,"N");
		SetValue("User_Id",User_Id,"N");       		
		SetValue("LoanCode",LoanCode,"N");
		SetValue("VouchNo",VouchNo,"N");
		SetValue("VoucherDate",VoucherDate,"N");
		SetValue("Class", "LmsEntryValidation","N");
		SetValue("Method", "DeleteVoucher","L");	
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
				}   						
		});  
		myTab.deleteRow(oButton.parentNode.parentNode.rowIndex);
   }
  }
	


function initValues(){
	createTransactionTable();
 	FetchVoucherAllList();	   
}

</script>
</head>





<!-- ##### New JSP Code ####-->
<body onload="initValues()">

		
		<div class="container" style="height:80px">

			<fieldset>
			
		   <div class="col-15">
				<label for="FetchBatch" class="btn btn-primary" style="margin-left:30%;" onclick="OpenVoucher(event)">Add Voucher</label>
			</div>
			
			<div >
				<input type="text" id="FromDate" name="From Date"  placeholder="From Date" style="margin-left:5%;border-style: groove;border-radius: 10px; ">
			</div>

			
			<div class="col-15">
				<input type="text" id="ToDate" name="ToDate" placeholder="To Date" style="margin-left:10%;border-style: groove;border-radius: 10px;">
			</div>
			
			<div class="col-15">
				<label for="FetchBatch" class="btn btn-primary" style="margin-left:30%;" onclick="FetchVoucherAllList(event)">Fetch List</label>
			</div>
			
			
		</fieldset>
		</div>
	
	
	<br>
	<fieldset>
		<div class="container">
			<div class="gridcontainer">

				<fieldset>
					<legend>Voucher List</legend>
					<div id="gridContainer2"></div>
					<br>
				</fieldset>

			</div>

		</div>
	</fieldset><br>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-ka7Sk0Gln4gmtz2MlQnikT1wXgYsOg+OMhuP+IlRH9sENBO0LRn5q+8nbTov4+1p"
		crossorigin="anonymous"></script>
</body>

</html>