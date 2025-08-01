
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ page session="true"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<!-- bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-1BmE4kWBq78iYhFldvKuhfTAU6auU8tT94WrHftjDbrCEXSU1oBoqyl2QvZ6jIW3" crossorigin="anonymous">


<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">

<link rel="stylesheet" href="//code.jquery.com/ui/1.12.1/themes/base/jquery-ui.css">
<link rel="stylesheet" href="/resources/demos/style.css">
<script src="https://code.jquery.com/jquery-1.12.4.js"></script>
<script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>
<title>Entry Form</title>
<link rel="stylesheet" href="//code.jquery.com/ui/1.12.1/themes/base/jquery-ui.css">
<link rel="stylesheet" href="/resources/demos/style.css">
<script src="https://code.jquery.com/jquery-1.12.4.js"></script>
<script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>





<title>Transaction Management</title>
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

input[type=text], select, textarea,submit {
	color: black;
	padding: 4px 4px;
	border: none;
	border-radius: 1px;
	cursor: pointer;
	float: left;
	width: 150px;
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
	margin-top:0.25%;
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
	width: 16%;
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

function clearTable(){
	var transactiontable = document.getElementById('transactiontable');              
	var sl = transactiontable.rows.length;

	var row=0;
	for (row = 1; row < sl ; row++) {		
		transactiontable.deleteRow(1);
	}     
}

function  LoadTransactionList (){
	clearTable();
	
	var UserID= "<%= session.getAttribute("User_Id")%>";
	var branch_code = "<%= session.getAttribute("BranchCode")%>";	
	clear();
	
	if(document.getElementById("FromDate").value=="" && document.getElementById("ToDate").value!=""){
		document.getElementById("FromDate").value=document.getElementById("ToDate").value;
	}
	else if(document.getElementById("ToDate").value=="" && document.getElementById("FromDate").value==""){
		document.getElementById("ToDate").value=document.getElementById("FromDate").value;
	}
	
	SetValue("BranchCode", branch_code,"N");
	SetValue("FromDate", document.getElementById('FromDate').value,"N");
	SetValue("ToDate", document.getElementById('ToDate').value,"N");
	SetValue("VoucherType", document.getElementById('VoucherType').value,"N");
	
	
	SetValue("Class","AccountingManagement","N");
	SetValue("Method","FetchAllVoucherList","L");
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
			var transaction_srting=obj.TRANSACTION_LIST;
			
			 var transaction_arrayList = transaction_srting.split('##');

			 var table = document.getElementById("transactiontable");
			 
			 //var sl=transaction_arrayList.length-1;
			 var sl=1;

			 for(var i = 0; i < transaction_arrayList.length-1; i++) {
			    var transaction_keyValue =transaction_arrayList[i].split('@@');
			    var rowcnt=table.rows.length;
			    //alert('r');
			    //alert(rowcnt);
			    var row = table.insertRow(sl);
			    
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

			    cell1.innerHTML = transaction_keyValue[0];
			    cell1.width = '90px';
			    
			    cell2.innerHTML = transaction_keyValue[1];
			    cell3.innerHTML = transaction_keyValue[2];
			    cell4.innerHTML = transaction_keyValue[3];
			    
			    
			    
			    var button1 = document.createElement('input');
	            button1.setAttribute('type', 'button');
	            button1.setAttribute('class', 'btn btn-primary');
	            button1.setAttribute('value', 'View');
	           	button1.setAttribute('onclick', 'ViewBatchNumber(this)');
			    cell5.appendChild(button1);
			    
			    if(transaction_keyValue[4] == ''){
			    var button0 = document.createElement('input');
			       
			        cell6.innerHTML = 'U-Auth';
			    }else{
			    	 cell6.innerHTML = 'Auth';
			    	}
			     
			    
			    var button4 = document.createElement('input');
			    button4.setAttribute('type', 'button');
	            button4.setAttribute('class', 'btn btn-info');
	            button4.setAttribute('value', 'Print');
	            button4.setAttribute('onclick', 'PrintVoucher(this)');
			    cell7.appendChild(button4);
			    
			 }
		}
		  document.getElementById("FetchBatch").focus();
			
	    });	 		
}
	
	$(function() {
		$("#DisburseDate").datepicker({
			dateFormat : 'dd-M-yy'
		});
	});
	
	var arrHead = new Array();	
    arrHead = ['SL.','Date', 'Batch','Remarks','Amount','View','Status(U,A)','Print']; 
    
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



function PrintVoucher(oButton){
	
	var myTab = document.getElementById('transactiontable');
	var row = oButton.parentNode.parentNode.rowIndex;
	var date=myTab.rows.item(row).cells[1].innerHTML; 
	var batchnumber=myTab.rows.item(row).cells[2].innerHTML;
		
	var usr_brn = "<%= session.getAttribute("BranchCode")%>";	
	var DataString="loggedBranch="+usr_brn+"&ReportType=SingleBatch"+
	"&BranchCode="+usr_brn+
	"&TransactionDate="+date+
	"&BatchNumber="+batchnumber;
	
		var xhttp = new XMLHttpRequest();		
		xhttp.open("POST", "TranReportServlet?"+DataString, true);
		
		xhttp.responseType = "blob";
		xhttp.onreadystatechange = function () {
		    if (xhttp.readyState === 4 && xhttp.status === 200) {
		        var filename = "Report_SingleBatch"+  +".pdf";
		        if (typeof window.chrome !== 'undefined') {
		            // Chrome version
		            var link = document.createElement('a');
		            link.href = window.URL.createObjectURL(xhttp.response);		       
		            window.open(link.href);		            
		            //link.download = "PdfName-" + new Date().getTime() + ".pdf";
		            //link.click();
		        } else if (typeof window.navigator.msSaveBlob !== 'undefined') {
		            // IE version
		            var blob = new Blob([xhttp.response], { type: 'application/pdf' });
		            window.navigator.msSaveBlob(blob, filename);
		           // window.open(window.navigator.msSaveBlob(blob, filename));
		        } else {
		            // Firefox version
		            var file = new File([xhttp.response], filename, { type: 'application/force-download' });
		            window.open(URL.createObjectURL(file));		            
		        }
		    }
		};
		xhttp.send();	
}

    
function CheckBatchNumber(oButton) {
	var c=confirm("Are you sure?");
	if(c==true){
    var myTab = document.getElementById('transactiontable');
	var row = oButton.parentNode.parentNode.rowIndex;
	var date=myTab.rows.item(row).cells[1].innerHTML; 
	var batchnumber=myTab.rows.item(row).cells[2].innerHTML;
	var User_Id="<%=session.getAttribute("User_Id")%>";
	var branch_code = "<%= session.getAttribute("BranchCode")%>";	

    			clear();
    			SetValue("BranchCode", branch_code,"N");
        		SetValue("User_Id",User_Id,"N");
    			SetValue("TransactionDate",date ,"N");
    			SetValue("BatchNumber",batchnumber ,"N");
    			SetValue("Class", "AccountingManagement","N");
    			SetValue("Method", "checkTransaction","L");	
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


    	/* myTab.deleteRow(oButton.parentNode.parentNode.rowIndex); */
                var table = document.getElementById ("transactiontable");
                table.refresh ();
	}
    }
    
    
    
function ViewBatchNumber(oButton){
  	var myTab = document.getElementById('transactiontable');
  	var row=oButton.parentNode.parentNode.rowIndex;
  	var User_Id="<%=session.getAttribute("User_Id")%>";
  	var TransactionDate=myTab.rows.item(row).cells[1].innerHTML;
	var BatchNumber=myTab.rows.item(row).cells[2].innerHTML;
	var status=myTab.rows.item(row).cells[6].innerHTML;
   	
	window.open(window.location+ "../../etransactionaview.jsp", "_blank", "toolbar=yes,scrollbars=yes,resizable=yes,top=0,left=0,width=1200,height=600");
	window.User_ID=User_Id;
	window.TransactionDate=TransactionDate;
	window.BatchNumber=BatchNumber;
	window.status=status;
    }
    
    
function AuthBatchNumber(oButton) {
	var c=confirm("Are you sure?");
	if(c==true){
	    var myTab = document.getElementById('transactiontable');
		var row = oButton.parentNode.parentNode.rowIndex;
		var date=myTab.rows.item(row).cells[1].innerHTML;
		var BatchNumber=myTab.rows.item(row).cells[2].innerHTML;
		var User_Id="<%=session.getAttribute("User_Id")%>";
		var branch_code = "<%= session.getAttribute("BranchCode")%>";	
	
	    			clear();
	    			SetValue("BranchCode", branch_code,"N");
	        		SetValue("User_Id",User_Id,"N");
	    			SetValue("TransactionDate",date ,"N");
	    			SetValue("BatchNumber",BatchNumber ,"N");
	    			SetValue("Class", "AccountingManagement","N");
	    			SetValue("Method", "AuthorizeTransaction","L");	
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
	    						myTab.deleteRow(oButton.parentNode.parentNode.rowIndex);
	    					}   						
	    			});  
	
	
	    	
	}
    }
    
    function RejectBatchNumber(oButton) {
	var c=confirm("Are you sure?");
	if(c==true){
     	var myTab = document.getElementById('transactiontable');
		var row = oButton.parentNode.parentNode.rowIndex; 
  		var date=myTab.rows.item(row).cells[1].innerHTML;
  		var BatchNumber=myTab.rows.item(row).cells[2].innerHTML;
  		var User_Id="<%=session.getAttribute("User_Id")%>";
  		var branch_code = "<%= session.getAttribute("BranchCode")%>";	

    			clear();
    			SetValue("BranchCode", branch_code,"N");
        		SetValue("User_Id",User_Id,"N");
    			SetValue("TransactionDate",date ,"N");
    			SetValue("BatchNumber",BatchNumber ,"N");
    			SetValue("Class", "AccountingManagement","N");
    			SetValue("Method", "RejectTransaction","L");	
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
    						myTab.deleteRow(oButton.parentNode.parentNode.rowIndex);
    					}   						
    			});  

    	
	}
    }
	
	
<%-- 	var brn_code = "<%= session.getAttribute("BranchCode")%>"; --%>
function initValues(){
	createTransactionTable();
	LoadTransactionList();	   
}

function GetCashBookDetails(){
	
	if(document.getElementById("FromDate").value=="" || document.getElementById("ToDate").value==""){
		alert("Please give From Date & To Date to Download for Cashbook Details")
	}
	else{
		LoadTransactionList ();
		
		var usr_brn = "<%= session.getAttribute("BranchCode")%>";	
		var DataString="loggedBranch="+usr_brn+"&ReportType=cashbookDetails"+
		"&BranchCode="+usr_brn+
		"&FromDate="+document.getElementById("FromDate").value+
		"&VoucherType="+document.getElementById("VoucherType").value+
		"&ToDate="+document.getElementById("ToDate").value;
		
			var xhttp = new XMLHttpRequest();		
			xhttp.open("POST", "TranReportServlet?"+DataString, true);
			
			xhttp.responseType = "blob";
			xhttp.onreadystatechange = function () {
			    if (xhttp.readyState === 4 && xhttp.status === 200) {
			        var filename = "Report_cashbookDetails"+  +".pdf";
			        if (typeof window.chrome !== 'undefined') {
			            // Chrome version
			            var link = document.createElement('a');
			            link.href = window.URL.createObjectURL(xhttp.response);		       
			            window.open(link.href);		            
			            //link.download = "PdfName-" + new Date().getTime() + ".pdf";
			            //link.click();
			        } else if (typeof window.navigator.msSaveBlob !== 'undefined') {
			            // IE version
			            var blob = new Blob([xhttp.response], { type: 'application/pdf' });
			            window.navigator.msSaveBlob(blob, filename);
			           // window.open(window.navigator.msSaveBlob(blob, filename));
			        } else {
			            // Firefox version
			            var file = new File([xhttp.response], filename, { type: 'application/force-download' });
			            window.open(URL.createObjectURL(file));		            
			        }
			    }
			};
			xhttp.send();
	}
			
}

function GetCashBookSummary(){
	
	if(document.getElementById("FromDate").value=="" || document.getElementById("ToDate").value==""){
		alert("Please give From Date & To Date to Download for Summary Details")
	}
	else{
	
	LoadTransactionList ();
	var usr_brn = "<%= session.getAttribute("BranchCode")%>";	
	var DataString="loggedBranch="+usr_brn+"&ReportType=cashbookSummary"+
	"&BranchCode="+usr_brn+
	"&FromDate="+document.getElementById("FromDate").value+
	"&VoucherType="+document.getElementById("VoucherType").value+
	"&ToDate="+document.getElementById("ToDate").value;
	
		var xhttp = new XMLHttpRequest();		
		xhttp.open("POST", "TranReportServlet?"+DataString, true);
		
		xhttp.responseType = "blob";
		xhttp.onreadystatechange = function () {
		    if (xhttp.readyState === 4 && xhttp.status === 200) {
		        var filename = "Report_cashbookSummary" +".pdf";
		        if (typeof window.chrome !== 'undefined') {
		            // Chrome version
		            var link = document.createElement('a');
		            link.href = window.URL.createObjectURL(xhttp.response);		       
		            window.open(link.href);		            
		            //link.download = "PdfName-" + new Date().getTime() + ".pdf";
		            //link.click();
		        } else if (typeof window.navigator.msSaveBlob !== 'undefined') {
		            // IE version
		            var blob = new Blob([xhttp.response], { type: 'application/pdf' });
		            window.navigator.msSaveBlob(blob, filename);
		           // window.open(window.navigator.msSaveBlob(blob, filename));
		        } else {
		            // Firefox version
		            var file = new File([xhttp.response], filename, { type: 'application/force-download' });
		            window.open(URL.createObjectURL(file));		            
		        }
		    }
		};
		xhttp.send();
	}
}



</script>
</head>





<!-- ##### New JSP Code ####-->
<body onload="initValues()">


	
			<fieldset>
		<div class="container" style="height:65px">
		
		
		
		  <div class="row">
					<div class="col-75">
						<input type="text" id="FromDate" name="FromDate" placeholder="From Date" style="margin-right:5%;border-style: groove;border-radius: 5px; ">
					</div>
					<div class="col-75">
						<input type="text" id="ToDate" name="ToDate" placeholder="To Date" style="margin-right:5%;border-style: groove;border-radius: 5px; ">
					</div>
					
					<div class="col-75">
						<select id="VoucherType" name="VoucherType" style="margin-right:5%;border-style: groove;border-radius: 5px; ">
							<option value="NAPI">Non API </option>
							<option value="API">Only API </option>	
							<option value="ALL">All Vouchers</option>									
						</select>
					</div>
					
					<div class="col-75">
						<label for="FetchBatch" id="FetchBatch" class="btn btn-primary" style="margin-left:7%;margin-top:0.25%;" onclick="LoadTransactionList(event)">Fetch Batch</label>
					</div>
					<div class="col-75">
						<label class="btn btn-info" onclick="GetCashBookDetails(event)">Cash Book(D)</label>
					</div>
					<div class="col-75">
					    <label  class="btn btn-info" onclick="GetCashBookSummary(event)">Cash Book(S)</label>
					</div>
					
		</div>

		</div>
	</fieldset>
	
	<br>
	<fieldset>
		<div class="container">
			<div class="gridcontainer">

				<fieldset>
					<div id="gridContainer2"></div>
					<br>
				</fieldset>

			</div>

		</div>
	</fieldset><br>

	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-ka7Sk0Gln4gmtz2MlQnikT1wXgYsOg+OMhuP+IlRH9sENBO0LRn5q+8nbTov4+1p"
		crossorigin="anonymous"></script>
</body>

</html>