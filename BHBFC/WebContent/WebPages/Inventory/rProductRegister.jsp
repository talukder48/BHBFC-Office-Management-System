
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





<title>Inventory Management</title>
<style>


body {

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
.btnsize{
	padding: 2%;
	margin-left:4%;
}

.btnsize2{
	padding: 2%;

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

function FetchReport(event)
{	    
	var code=document.getElementById("ItemProduct").value.toString();
	var Product_code = code.split(":");	
	var usr_brn = "<%= session.getAttribute("BranchCode")%>";		
	var DataString="loggedBranch="+usr_brn+"&ReportType=ProductRegister"+
	"&ProductCode="+Product_code[1]+"&FiYear="+document.getElementById("FinYear").value.toString();
	
		var xhttp = new XMLHttpRequest();		
		xhttp.open("POST", "InventoryReportServlet?"+DataString, true);
		
		xhttp.responseType = "blob";
		xhttp.onreadystatechange = function () {
		    if (xhttp.readyState === 4 && xhttp.status === 200) {
		        var filename = "Report_Product_history" +".pdf";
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
	
<%-- 	var brn_code = "<%= session.getAttribute("BranchCode")%>"; --%>
function initValues(){
	loadItemProductlist();
}
$( function() {
	 
	  $( "#ItemProduct" ).autocomplete({
	    source: availableTags
	  });
	} );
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
					}   						
			}); 
	  }
   }   
	
}

</script>
</head>





<!-- ##### New JSP Code ####-->
<body onload="initValues()">

<!-- 	
	<br> -->
	
	<center>
		<div class="containerheader">
			<label><b>Product Stock Register </b></label>
		</div>
	</center>
		
		
		
		<div class="container" style="height:200px">

			<fieldset>
			
			<div >
				<input type="text" id="FinYear"  placeholder="2022-2023" style="margin-left:5%;border-style: groove;border-radius: 10px; ">
			</div>

			
			
			</fieldset>
			<fieldset>
			<div class="row">
				<div class="col-15 btnsize">
					<label for="ItemProduct" class="btn btn-secondary" style="width:110%;">Item Product: </label>
				</div>

				<div class="col-20 btnsize2">
					<input type="text" class="boxsize" style="border-style: groove;border-radius: 10px;" id="ItemProduct" onkeypress="ItemProductValidation(event)">
				</div>
			</div>
			
			<div class="col-15" style="margin-left:35%">
				<label for="FetchReport" class="btn btn-primary"
					onclick="FetchReport(event)">Fetch Report</label>
			</div>
			
			
		</fieldset>
		</div>
	
	
	<br>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-ka7Sk0Gln4gmtz2MlQnikT1wXgYsOg+OMhuP+IlRH9sENBO0LRn5q+8nbTov4+1p"
		crossorigin="anonymous"></script>
</body>

</html>