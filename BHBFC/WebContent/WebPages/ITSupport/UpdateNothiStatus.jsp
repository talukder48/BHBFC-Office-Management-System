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





<title>Nothi Management</title>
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
	
	var arrHead = new Array();	
    arrHead = ['SL.','Date','Nothi No.','Nothi Description','Article No.','Article Subject','Action'];
    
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
const articles=[];
function loadNothiList(val){
	clearTable();
	//let nameOfFunction = this[event.target.value];
	//alert(this[event.target.value]);
	//alert(val);
	if(val.match("pending")){
		document.getElementById("pending").classList.add('btn-outline-warning');
		document.getElementById("all").classList.remove('btn-outline-warning');
		document.getElementById("approved").classList.remove('btn-outline-warning');
	}
	else if(val.match("all")){
		document.getElementById("pending").classList.remove('btn-outline-warning');
		document.getElementById("all").classList.add('btn-outline-warning');
		document.getElementById("approved").classList.remove('btn-outline-warning');
	}
	else{
		document.getElementById("pending").classList.remove('btn-outline-warning');
		document.getElementById("all").classList.remove('btn-outline-warning');
		document.getElementById("approved").classList.add('btn-outline-warning');
	}
		
	var branch_code = "<%= session.getAttribute("BranchCode")%>";
	var UserDept = "<%= session.getAttribute("UserDept")%>";
	clear();
				
	SetValue("BranchCode", branch_code,"N");
	SetValue("UserDept", UserDept,"N");
	SetValue("Type", val,"N");
	SetValue("Class", "ITSupportValidator","N");
	SetValue("Method", "FetchPendingNothies","L");	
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
					var transaction_srting=obj.NOTHI_LIST;
					
					 var transaction_arrayList = transaction_srting.split('##');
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
					    var cell5 = row.insertCell(5);
					    var cell6 = row.insertCell(6);

					    if(i%2==0){row.style.backgroundColor = "White";}
					    else {row.style.backgroundColor = "LightSteelBlue";}
					    
					    cell0.innerHTML = sl++;
					    
					    cell1.innerHTML = transaction_keyValue[0];//date
					    //cell1.width = '90px';
					    
					    cell2.innerHTML = transaction_keyValue[1];//Nothi no
					    cell3.innerHTML = transaction_keyValue[2];//Nothi Description
					    cell4.innerHTML = transaction_keyValue[3];//Article No
					    cell5.innerHTML = transaction_keyValue[4];//Article Subject
						
					    articles[i+1]	= transaction_keyValue[5];//Article Serial
					   				    
					    
					    var button1 = document.createElement('input');
			            button1.setAttribute('type', 'button');
			            button1.setAttribute('class', 'btn btn-primary');
			            button1.setAttribute('value', 'View Details');
			           	button1.setAttribute('onclick', 'ViewNothi(this)');
			           	//var but.setAttribute('onclick', 'my_function( " '+my_string+' " )');
					    cell6.appendChild(button1);
					    				    
					 }
				}
		});		
		
}

function ViewNothi(oButton){
  	var myTab = document.getElementById('transactiontable');
  	var row=oButton.parentNode.parentNode.rowIndex;
  	var nothi_no=myTab.rows.item(row).cells[2].innerHTML;
  	var article_date=myTab.rows.item(row).cells[1].innerHTML;
  	var article_sl=articles[myTab.rows.item(row).cells[0].innerHTML];
   	
	window.open(window.location+ "../../ViewNothiDetails.jsp", "_blank", "toolbar=yes,scrollbars=yes,resizable=yes,top=0,left=0,width=1200,height=600");
	window.nothi_no=nothi_no;
	window.article_date=article_date;
	window.article_sl=article_sl;
    }

function initValues(){
	createTransactionTable();
	loadNothiList('pending');	   
}
</script>
</head>





<!-- ##### New JSP Code ####-->
<body onload="initValues()">

	<fieldset>
		<div class="container" style="height:70px;">
			<div style="margin-left:25%">
				<div class="col-15" >
					<button type="button"  class="btn btn-secondary" id="all"  style="width:120px;" onclick="loadNothiList('all')">All List</button>
				</div>
				<div class="col-15">
					<button type="button" class="btn btn-secondary" id="pending" style="width:120px;" onclick="loadNothiList('pending')">Pending List</button>
				</div>
				<div class="col-15">
					<button type="button" class="btn btn-secondary" id="approved" style="width:130px;" onclick="loadNothiList('approved')">Approved List</button>
				</div>
			</div>
		</div>		
	</fieldset>
	
	
	<br>
	<fieldset>
		<div class="container">
			<div class="gridcontainer">

				<fieldset>
					<legend>Nothi List</legend>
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