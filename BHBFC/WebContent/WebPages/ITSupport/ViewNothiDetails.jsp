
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
	/* border-radius: 5px; */
	padding: 20px;
}
.area{
border-radius: 5%;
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

.btnsize{
	width: 136px;
	margin-right: 2%;
}

.btnsize2{
	margin-left: 4%;
	width: 136px;
	margin-right: 2%;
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


function LoadNothi(){
		var UserID= "<%=session.getAttribute("User_Id")%>";
		var branch_code = "<%= session.getAttribute("BranchCode")%>";
		var UserDept = "<%= session.getAttribute("UserDept")%>";
		var nothi_no = window.opener.nothi_no;
		var article_date = window.opener.article_date;
		var article_sl = window.opener.article_sl;
		document.getElementById("article_date").innerHTML=article_date;
		document.getElementById("article_sl").innerHTML =article_sl;
 		clear();
 					
 		SetValue("BranchCode", branch_code,"N");
 		SetValue("UserDept", UserDept,"N");
 		SetValue("nothi_no", nothi_no,"N");
 		SetValue("article_date",article_date,"N");
 		SetValue("article_sl",article_sl,"N");
		SetValue("Class","ITSupportValidator","N");
		SetValue("Method","FetchNothiInfo","L");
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
				var product_srting=obj.NOTHI_LIST;
				
				 var product_arrayList = product_srting.split('##');
				 var product_keyValue =product_arrayList[0].split('@@');
				
			 
				document.getElementById("nothi_no").innerHTML=product_keyValue[0];
				document.getElementById("nothi_name").innerHTML =product_keyValue[1];
				document.getElementById("article_no").innerHTML=product_keyValue[2];
				document.getElementById("article_subject").innerHTML =product_keyValue[3];
				document.getElementById("article_type").innerHTML=product_keyValue[4];
				document.getElementById("comment").innerHTML =product_keyValue[5];
			}		
		    });	 	
		
}



	var arrHead = new Array();	
    arrHead = ['Nothi No.', 'Nothi Name','Article No','Article Subject','Article TYpe'];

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
    



function NothiApproved() {
	var r=confirm("Are you sure?");
	if(r==true){
		var UserID= "<%=session.getAttribute("User_Id")%>";
		var branch_code = "<%= session.getAttribute("BranchCode")%>";
		var UserDept = "<%= session.getAttribute("UserDept")%>";
		var article_date = window.opener.article_date;
		var article_sl = window.opener.article_sl;
		
			clear();
			SetValue("BranchCode", branch_code,"N");
			SetValue("UserDept", UserDept,"N");
	   		SetValue("User_ID",UserID,"N");
	   		
			SetValue("article_date",article_date ,"N");
			SetValue("article_sl",article_sl ,"N");
 			SetValue("nothi_no",document.getElementById('nothi_no').innerHTML ,"N");
			SetValue("comment",document.getElementById('comment').value ,"N");
			
			
			SetValue("Class", "ITSupportValidator","N");
			SetValue("Method", "NothiApproved","L");	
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
    
function NothiPending() {
	var r=confirm("Are you sure?");
	if(r==true){
		var UserID= "<%=session.getAttribute("User_Id")%>";
		var branch_code = "<%= session.getAttribute("BranchCode")%>";
		var UserDept = "<%= session.getAttribute("UserDept")%>";
		var article_date = window.opener.article_date;
		var article_sl = window.opener.article_sl;
		
			clear();
			SetValue("BranchCode", branch_code,"N");
			SetValue("UserDept", UserDept,"N");
	   		SetValue("User_ID",UserID,"N");
	   		
			SetValue("article_date",article_date ,"N");
			SetValue("article_sl",article_sl ,"N");
 			SetValue("nothi_no",document.getElementById('nothi_no').innerHTML ,"N");
			SetValue("comment",document.getElementById('comment').value ,"N");
			
			
			SetValue("Class", "ITSupportValidator","N");
			SetValue("Method", "NothiPending","L");	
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
	LoadNothi();

	   
}

</script>
</head>

<!-- ##### New JSP Code ####-->
<body onload="initValues()">

	<center>
		<div class="containerheader">
			<label><b>Update Nothi Status</b></label>
		</div>
	</center>
	<br>

	<fieldset class="area">
		<div class="container">
			<button type="button" class="btn btn-secondary btnsize"
				data-bs-toggle="tooltip" data-bs-placement="top"
				title="Tooltip on top">Article Date :</button>

			<button type="button" class="btn btn-light" id="article_date" style="width: 120px;"></button>

			<button type="button" class="btn btn-secondary btnsize2"
				data-bs-toggle="tooltip" data-bs-placement="top"
				title="Tooltip on top">
				Article SL. :</button>

			<button type="button" class="btn btn-light" id="article_sl" style="width: 120px;"></button>

		</div>
		
		
		<div class="container">
			<button type="button" class="btn btn-secondary btnsize"
				data-bs-toggle="tooltip" data-bs-placement="top"
				title="Tooltip on top">Nothi No. :</button>

			<button type="button" class="btn btn-light" id="nothi_no" style="width: 120px;"></button>

			<button type="button" class="btn btn-secondary btnsize2"
				data-bs-toggle="tooltip" data-bs-placement="top"
				title="Tooltip on top" ">
				Nothi Name :</button>

			<button type="button" class="btn btn-light" id="nothi_name" ></button>
		</div>
		
		<div class="container">
			<button type="button" class="btn btn-secondary btnsize"
				data-bs-toggle="tooltip" data-bs-placement="top"
				title="Tooltip on top">Article No. :</button>

			<button type="button" class="btn btn-light" id="article_no" style="width: 120px;"></button>

			<button type="button" class="btn btn-secondary btnsize2"
				data-bs-toggle="tooltip" data-bs-placement="top"
				title="Tooltip on top" >
				Article Subject :</button>

			<button type="button" class="btn btn-light" id="article_subject"></button>

		</div>
		
		<div class="container">
			<button type="button" class="btn btn-secondary btnsize"
				data-bs-toggle="tooltip" data-bs-placement="top"
				title="Tooltip on top">Article Type :</button>

			<button type="button" class="btn btn-light" id="article_type" style="width: 120px;"></button>

			<button type="button" class="btn btn-secondary btnsize2"
				data-bs-toggle="tooltip" data-bs-placement="top"
				title="Tooltip on top">
				Comment :</button>

			<!-- <button type="button" class="btn btn-light" id="comment"></button> -->
			<textarea class="form-control" id="comment" rows="2" style="width:40%;margin-left: 45%;margin-top:-5%;"></textarea>
		</div>
	</fieldset>
	<br>
	<fieldset>
		<div class="container">
				<button type="button" class="btn btn-secondary"
			data-bs-toggle="tooltip" data-bs-placement="top"
			title="Tooltip on top" style="margin-left:60%;">Update Status:</button>
			
			<button type="button" class="btn btn-success" id="button_accept"
				 onclick="NothiApproved(event)" style="margin-left:2%;">Approved</button>
				
			<button type="button" class="btn btn-danger" id="button_reject"
				onclick="NothiPending(event)">Pending</button>
		</div>
	</fieldset>



	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-ka7Sk0Gln4gmtz2MlQnikT1wXgYsOg+OMhuP+IlRH9sENBO0LRn5q+8nbTov4+1p"
		crossorigin="anonymous"></script>
</body>

</html>