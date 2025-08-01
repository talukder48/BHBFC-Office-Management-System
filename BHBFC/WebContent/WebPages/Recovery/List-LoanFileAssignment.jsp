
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





<title> Case to Case Recovery List</title>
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
	padding: 4px 4px;
	border: none;
	border-radius: 1px;
	width: 100%;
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
	float: right;
	width: 15%;
	margin-right: 50px;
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
	width: 25%;
	
}

.col-50 {
	float: left;
	width: 12.5%;
	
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
arrHead = ['SL.','Loan A/C', 'Borrower', 'Balance','Assign to','Status','Details','Stmt','Assignemnt'];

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

function FetchBranchList(){

	clear();	
	var branch_code = "<%= session.getAttribute("BranchCode")%>";
	SetValue("BranchCode", branch_code,"N");
	SetValue("Class", "AccontingParameterSetup","N");
	SetValue("Method", "GetBranchListRecovery","L");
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
				var select = document.getElementById("BranchCode");                  
				 var item_arrayList = item_srting.split(',');
				 for(var i = 0; i < item_arrayList.length; i++) {
					 item_arrayList[i] = item_arrayList[i].replace("/^\s*/", "").replace("/^\s*/", "");							 
					    var item_keyValue = item_arrayList[i].split(':');
					    var option = document.createElement("option");
					    option.value=item_keyValue[0];
					    option.text=item_keyValue[1]+"("+item_keyValue[0]+")";	
					    select.add(option, null);				   				   
				 }
			}
	});			
}

function FetchRecoveryLoanList(){
	clearTable();

	var UserID= "<%= session.getAttribute("User_Id")%>";
	var branch_code = "<%= session.getAttribute("BranchCode")%>";	
	clear();
	SetValue("FromInst",document.getElementById("FromInst").value,"N");
	SetValue("ToInst",document.getElementById("ToInst").value,"N");
	SetValue("BranchCode", document.getElementById("BranchCode").value,"N");
	SetValue("ClassificationStatus", document.getElementById("ClassificationStatus").value,"N");	
	SetValue("Class","CFSValidation","N");
	SetValue("Method","FetchLMSAccountAssignment","L");//need to change here/ 
	
	
	xmlFinal();       	
	$.ajax({
		  method: "POST",
		  url: "TransactionServlet",
		  data: { DataString: DataMap }
		})
		  .done(function( responseMessage ) {
			  clearTable();
		    var obj = JSON.parse(responseMessage);
		  if (obj.ERROR_MSG != "") {
			alert(obj.ERROR_MSG);
		} else {
			var list_srting=obj.LIST;
			
			 var arrayList = list_srting.split('**');
			 var balance=0 ;
			 var ovedue=0;
			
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
			    var cell8 = row.insertCell(8);
			    
			    if (keyValue[4]=='BD'){
			    	row.style.backgroundColor = "#c7796d";
			    }
			    else if(keyValue[4]=='UC'){
			    	row.style.backgroundColor = "#9bcfa9";
			    }
			    else if(keyValue[4]=='DF'){
			    	row.style.backgroundColor = "#4de3eb";
			    }
			    else if(keyValue[4]=='SS'){
			    	row.style.backgroundColor = "#a3a25d";
			    }
			    
			  	    
			    cell0.innerHTML = sl++;			    
			    cell1.innerHTML = keyValue[0];//loan code
			    cell2.innerHTML = keyValue[1];//name
			    cell3.innerHTML = keyValue[2];//balance
			    cell4.innerHTML = keyValue[6];//Assign to
			    cell5.innerHTML = keyValue[4];//statust		
			    balance=balance+parseFloat(keyValue[2]);
	
			    var button1 = document.createElement('input');
	            button1.setAttribute('type', 'button');
	            button1.setAttribute('class', 'btn btn-primary');
	            button1.setAttribute('value', 'Open');
	           	button1.setAttribute('onclick', 'ViewDetails(this)');
			    cell6.appendChild(button1); 
			    
			    
			    var button2 = document.createElement('input');
	            button2.setAttribute('type', 'button');
	            button2.setAttribute('class', 'btn btn-success');
	            button2.setAttribute('value', 'Stmt.');
	           	button2.setAttribute('onclick', 'ViewStatement(this)');
			    cell7.appendChild(button2);	
			    
			    var button2 = document.createElement('input');
	            button2.setAttribute('type', 'button');
	            button2.setAttribute('class', 'btn btn-warning');
	            button2.setAttribute('value', 'Assignment');
	           	button2.setAttribute('onclick', 'ViewAssignment(this)');
			    cell8.appendChild(button2);	
			    		   			   
			 }
			 
			 
			 for(var i = 0; i < 1; i++) {

				    var rowcnt=table.rows.length;
				    var row = table.insertRow(rowcnt);
				    row.style.border="solid";
				    
					var cell0 = row.insertCell(0);
				    var cell1 = row.insertCell(1);
				    var cell2 = row.insertCell(2);
				    var cell3 = row.insertCell(3);
				    var cell4 = row.insertCell(4);
				    var cell5 = row.insertCell(5); 
				    var cell6 = row.insertCell(6);
				    var cell7 = row.insertCell(7); 
				    var cell8 = row.insertCell(8); 
				    
				    if(i%2==0){row.style.backgroundColor = "White";}
				    else {row.style.backgroundColor = "LightSteelBlue";}
				    cell0.innerHTML = "";
				    cell1.innerHTML = "";
				    cell2.innerHTML = "Total";				    
				    cell3.innerHTML = parseFloat(balance).toFixed(2);
				    cell4.innerHTML = "";		
				    cell5.innerHTML = "";				    
				    cell6.innerHTML = "";
				    cell7.innerHTML = "";	
				    cell8.innerHTML = "";		
				}    						 			 			 
		  }		
	    });	 			
}




function ViewDetails(oButton){ 

	var myTab = document.getElementById('disbursetable');
  	var row=oButton.parentNode.parentNode.rowIndex; 	
	var LoanDetails = myTab.rows.item(row).cells[1].innerHTML;
	LoanDetails=LoanDetails.replace("/^\s*/", "").replace("/^\s*/", "");
	var LoanDetailsList = LoanDetails.split('-');
	var Branch=LoanDetailsList[0];
	var LoanAC=LoanDetailsList[1];
	for(var i = 0; i < LoanDetailsList.length; i++) {
		if (i==0){
			Branch=LoanDetailsList[i]
		}
		else{
			LoanAC=LoanDetailsList[i]
		}		
	}		
	var User_Id="<%=session.getAttribute("User_Id")%>";
  	var myTab = document.getElementById('disbursetable');
  	var row=oButton.parentNode.parentNode.rowIndex;
	window.open(window.location+ "../../ViewLoanAccountDetails.jsp", "_blank", "toolbar=yes,scrollbars=yes,resizable=yes,top=0,left=0,width=1350,height=1200");
	window.LoanAcc=LoanAC;
	window.BranchCode=Branch;	
  }
      
function ViewStatement(oButton) {	
	var myTab = document.getElementById('disbursetable');
  	var row=oButton.parentNode.parentNode.rowIndex; 	
	var LoanDetails = myTab.rows.item(row).cells[1].innerHTML;
	LoanDetails=LoanDetails.replace("/^\s*/", "").replace("/^\s*/", "");
	var LoanDetailsList = LoanDetails.split('-');
	var Branch=LoanDetailsList[0];
	var LoanAC=LoanDetailsList[1];
	for(var i = 0; i < LoanDetailsList.length; i++) {
		if (i==0){
			Branch=LoanDetailsList[i]
		}
		else{
			LoanAC=LoanDetailsList[i]
		}		
	}	
	var usr_brn = "<%= session.getAttribute("BranchCode")%>";	
	var DataString="loggedBranch="+usr_brn+"&ReportType=LoanAndInvestmentACStatementFromList"+
	"&BranchCode="+Branch+
	"&PrintType=P"+"&LoanCodeNo="+LoanAC;
	
		var xhttp = new XMLHttpRequest();		
		xhttp.open("POST", "CFSServlet?"+DataString, true);
		
		xhttp.responseType = "blob";
		xhttp.onreadystatechange = function () {
		    if (xhttp.readyState === 4 && xhttp.status === 200) {
		        var filename = "Report_"+ Branch +".pdf";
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
  
function ViewAssignment(oButton){ 
	var myTab = document.getElementById('disbursetable');
  	var row=oButton.parentNode.parentNode.rowIndex; 	
	var LoanDetails = myTab.rows.item(row).cells[1].innerHTML;
	LoanDetails=LoanDetails.replace("/^\s*/", "").replace("/^\s*/", "");
	var LoanDetailsList = LoanDetails.split('-');
	var Branch=LoanDetailsList[0];
	var LoanAC=LoanDetailsList[1];
	for(var i = 0; i < LoanDetailsList.length; i++) {
		if (i==0){
			Branch=LoanDetailsList[i]
		}
		else{
			LoanAC=LoanDetailsList[i]
		}		
	}	
	var User_Id="<%=session.getAttribute("User_Id")%>";

	window.open(window.location+ "../../ViewLoanAssignmentDetails.jsp", "_blank", "toolbar=yes,scrollbars=yes,resizable=yes,top=0,left=0,width=1350,height=1200");
	window.LoanAcc=LoanAC;
	window.BranchCode=Branch;	
  }
  
      

function initValues(){
	createTransactionTable();
	FetchBranchList();
 	//FetchRecoveryLoanList();	   
}

</script>
</head>





<!-- ##### New JSP Code ####-->
<body onload="initValues()">

		
		<div class="container" style="height:70px">

			<fieldset> 
			
			
			<div class="row">
					<div class="col-75">
						<select id="BranchCode" name="BranchCode" style="width:220px;" >						   
																		
						</select>
					</div>
					<div class="col-50">
						 <input type="text" id="FromInst" name="From" placeholder="From Inst">
					</div>
					<div class="col-50">
						<input type="text" id="ToInst" name="ToInst" placeholder="To Inst">
					</div>
					
					<div class="col-75">
						<select id="ClassificationStatus" name="ClassificationStatus"   style="width:150px;">						   
						    
							<option value="ALL">All </option>
						    <option value="UC">UC- Un Classified </option>	
						    <option value="CL">CL- Classified</option>								
						</select>
					</div>
					
					<div class="col-75">
						<label for="FetchBatch" class="btn btn-primary" onclick="FetchRecoveryLoanList(event)">Fetch List</label>
					</div>
					
					
					
				</div>
	
			
			
			
		</fieldset>
		</div>
	
	
	<br>
	<fieldset>
		
			<div class="gridcontainer">

				<fieldset>
					<div id="gridContainer2"></div>
					<br>
				</fieldset>

			</div>

		
	</fieldset><br>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-ka7Sk0Gln4gmtz2MlQnikT1wXgYsOg+OMhuP+IlRH9sENBO0LRn5q+8nbTov4+1p"
		crossorigin="anonymous"></script>
</body>

</html>