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

$( function() {	 
	  $( "#SearchOrder" ).autocomplete({
	    source: availableTags
	  });
	} );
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
	
/*     function refreshValues(){
    	document.getElementById("ItemProduct").value="";
    	document.getElementById("NumberOfItems").value="";
        document.getElementById("SerialFrom").value="";
    	document.getElementById("SerialTo").value = "";
    	
		SerialFrom.style.display = "none";
		SerialTo.style.display = "none";
		SerialFromLabel.style.display = "none";
		SerialToLabel.style.display = "none";
		
    	document.getElementById("ItemProduct").focus();
    } */
	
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
 
function LoadOrderList(){
/*  	var transactiontable = document.getElementById('transactiontable'); 
	transactiontable.innerHTML = ""; */
	clearTable();
	
	var UserID= "<%= session.getAttribute("User_Id")%>";
	var branch_code = "<%= session.getAttribute("BranchCode")%>";	
	clear();
	if(document.getElementById('FromDate').value=='' && document.getElementById('ToDate').value==''){
		alert("Please Pick a date!")
	}

	else{
		if(document.getElementById('FromDate').value==''){
			document.getElementById('FromDate').value=document.getElementById('ToDate').value;		
		}
		else if(document.getElementById('ToDate').value==''){
			document.getElementById('ToDate').value=document.getElementById('FromDate').value;		
		}
		SetValue("BranchCode", branch_code,"N");
		SetValue("FromDate", document.getElementById('FromDate').value,"N");
		SetValue("ToDate", document.getElementById('ToDate').value,"N");
		SetValue("Dept", document.getElementById('Dept').value,"N");
		SetValue("Class","OfficeOrderManagement","N");
		SetValue("Method","FetchOrderList","L");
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
				var transaction_srting=obj.ORDER_LIST;
				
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
				    var cell7 = row.insertCell(7);
				    /* 			    var cell8 = row.insertCell(8); */
				    if(i%2==0){row.style.backgroundColor = "White";}
				    else {row.style.backgroundColor = "LightSteelBlue";}
				    
				    cell0.innerHTML = sl++;
				    
				    cell1.innerHTML = transaction_keyValue[0];
				    cell1.width = '90px';
				    
				    cell2.innerHTML = transaction_keyValue[1];
				    cell3.innerHTML = transaction_keyValue[2];
				    cell4.innerHTML = transaction_keyValue[3];
				    cell5.innerHTML = transaction_keyValue[4];
				    cell6.innerHTML = transaction_keyValue[5];
				   				    
				    
				    var button1 = document.createElement('input');
		            button1.setAttribute('type', 'button');
		            button1.setAttribute('class', 'btn btn-primary');
		            button1.setAttribute('value', 'View');
		           	button1.setAttribute('onclick', 'ViewReport(this)');
				    cell7.appendChild(button1);
				    				    
				 }
			}
			  document.getElementById("FetchOrder").focus();
				
		    });
		
	}
		 		
}

function LoadOrder(){

		clearTable();
		
		var UserID= "<%= session.getAttribute("User_Id")%>";
		var branch_code = "<%= session.getAttribute("BranchCode")%>";	
		clear();
		if(document.getElementById('SearchOrder').value==''){
			alert("Please select a order!")
		}

		else{

			SetValue("BranchCode", branch_code,"N");
			SetValue("SearchOrder", document.getElementById('SearchOrder').value,"N");
			SetValue("Class","OfficeOrderManagement","N");
			SetValue("Method","FetchOrder","L");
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
					var transaction_srting=obj.ORDER_LIST;
					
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
					    var cell7 = row.insertCell(7);
					    /* 			    var cell8 = row.insertCell(8); */
					    if(i%2==0){row.style.backgroundColor = "White";}
					    else {row.style.backgroundColor = "LightSteelBlue";}
					    
					    cell0.innerHTML = sl++;
					    
					    cell1.innerHTML = transaction_keyValue[0];
					    cell1.width = '90px';
					    
					    cell2.innerHTML = transaction_keyValue[1];
					    cell3.innerHTML = transaction_keyValue[2];
					    cell4.innerHTML = transaction_keyValue[3];
					    cell5.innerHTML = transaction_keyValue[4];
					    cell6.innerHTML = transaction_keyValue[5];
					   				    
					    
					    var button1 = document.createElement('input');
			            button1.setAttribute('type', 'button');
			            button1.setAttribute('class', 'btn btn-primary');
			            button1.setAttribute('value', 'View');
			           	button1.setAttribute('onclick', 'ViewReport(this)');
					    cell7.appendChild(button1);
					    				    
					 }
				}
				  document.getElementById("FetchOrder").focus();
					
			    });
			
		}
			 		
	}



function SearchOrder(){
	

	var branch_code = "<%= session.getAttribute("BranchCode")%>";	
	clear();
				
	SetValue("BranchCode", branch_code,"N");
	SetValue("Class", "OfficeOrderManagement","N");
	SetValue("Method", "SearchOrderList","L");	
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
					product_srting=obj.LIST;
					//alert(gl_srting);
					 var product_arrayList = product_srting.split(',');
					 for(var i = 0; i < product_arrayList.length; i++) {
						 product_arrayList[i] = product_arrayList[i].replace("/^\s*/", "").replace("/^\s*/", "");				
					    var product_keyValue = product_arrayList[i].split(':');
					    availableTags.push(product_keyValue[0]+":"+product_keyValue[1]+":"+product_keyValue[2]);
					 }
				}
		});		
		
}
	

	
	var arrHead = new Array();	
    arrHead = ['SL.','Order Date', 'Order SL.','Subject','Order Number','Dept.','Type','Action'];
    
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

    
    
  
   
    
    
    
   function ViewReport(oButton)
   {	    
    var myTab = document.getElementById('transactiontable');
	var row = oButton.parentNode.parentNode.rowIndex; 
   	var usr_brn = "<%= session.getAttribute("BranchCode")%>";
	var date=myTab.rows.item(row).cells[1].innerHTML;
	var serial=myTab.rows.item(row).cells[2].innerHTML;
   	var DataString="loggedBranch="+usr_brn+"&OrderDate="+date+"&OrderSerial="+serial;
   	
   	
   		var xhttp = new XMLHttpRequest();		
   		xhttp.open("POST", "FileDownloadHandler?"+DataString, true);
   		
   		xhttp.responseType = "blob";
   		xhttp.onreadystatechange = function () {
   		    if (xhttp.readyState === 4 && xhttp.status === 200) {
   		    	var subject=myTab.rows.item(row).cells[3].innerHTML;
   		        var filename = "Report_"+ subject +".pdf";
   		        if (typeof window.chrome !== 'undefined') {
   		            // Chrome version
   		            var link = document.createElement('a');
   		            link.href = window.URL.createObjectURL(xhttp.response);		       
   		            window.open(link.href);		            
   		            //link.download = "PdfName-" + new Date().getTime() + ".pdf";
   		            //link.click();
   		        } else if (typeof window.navigator.msSaveBlob !== 'undefined') {
   		            // IE version
   		            var blob = new Blob([xhttp.response], { type: 'image/jpeg' });
   		            //var blob = new Blob([xhttp.response], { type: 'octet/stream' });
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
				var select = document.getElementById("Dept");                  
				 var item_arrayList = item_srting.split('@');
				 
				 for(var i = 0; i < item_arrayList.length; i++) {
					 item_arrayList[i] = item_arrayList[i].replace("/^\s*/", "").replace("/^\s*/", "");							 
					    var item_keyValue = item_arrayList[i].split(':');
					    var option = document.createElement("option");
					    option.value=item_keyValue[0];
					    option.text=item_keyValue[1];	
					    select.add(option, null);				   				   
				 }
			}
	});			
}

<%-- function loadOfficeOrder(){
	

	var branch_code = "<%= session.getAttribute("BranchCode")%>";	
	clear();
				
	SetValue("BranchCode", branch_code,"N");
	SetValue("Class", "OfficeOrderManagement","N");
	SetValue("Method", "SearchOrderList","L");	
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
					product_srting=obj.ORDER_LIST;
					//alert(gl_srting);
					 var product_arrayList = product_srting.split(',');
					 for(var i = 0; i < product_arrayList.length; i++) {
						 product_arrayList[i] = product_arrayList[i].replace("/^\s*/", "").replace("/^\s*/", "");				
					    var product_keyValue = product_arrayList[i].split(':');
					    availableTags.push(product_keyValue[1]+":"+product_keyValue[0]);
					 }
				}
		});		
		
} --%>

function SubjectValidation(event){
	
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
			SetValue("Method", "SubjectValidation","L");	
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
	
<%-- 	var brn_code = "<%= session.getAttribute("BranchCode")%>"; --%>
function initValues(){
	createTransactionTable();
	LoadDeptList();
	//loadOfficeOrder();
	SearchOrder();
}
</script>
</head>





<!-- ##### New JSP Code ####-->
<body onload="initValues()">

		<fieldset>
		<div class="container" style="height:120px">

			<div class="col-15">
				<label for="FromDate" class="btn btn-secondary" >From Date: </label>
			</div>
			<div class="col-20">
				<input type="text" id="FromDate" name="FromDate" style="margin-left:-45%;border-style: groove;border-radius: 10px;margin-top:-4px ">
			</div>

			<div class="col-15" >
				<label for="ToDate" class="btn btn-secondary" style="margin-left:-45%;">To Date: </label>
			</div>
			<div class="col-20">
				<input type="text" id="ToDate" name="ToDate" style="margin-left:-100%;border-style: groove;border-radius: 10px;margin-top:-4px">
			</div>
			
			
			<div class="col-15" >
				<label for="Dept" class="btn btn-secondary" style="margin-left:-100%;">Dept: </label>
			</div>
				<div class="col-20">
				<select id="Dept" name="Dept" style="width:150px;margin-left:-63%;border-style: groove;border-radius: 10px;margin-top:-40px" onkeypress="DeptValidation(event)"></select>
				</div>
			
			<div class="col-15">
				<label for="FetchOrder" class="btn btn-primary"  style="width:120px;margin-left:425%;margin-top:-40px;" onclick="LoadOrderList()">Fetch List</label>
			</div>
			<br><br>
			<fieldset>
			<div class="col-15" >
				<label for="Subject" class="btn btn-secondary" style="margin-top:4px;width:260px;"  >Subject/Order No./file Name: </label>
			</div>
			<div class="col-20" >
				<input type="text" id="SearchOrder" style="margin-left:25%;border-style: groove;border-radius: 10px;" onkeypress="">
			</div>
			<div class="col-15">
				<label for="SearchOrders" class="btn btn-primary"  style="width:150%;margin-left:25%;margin-top:2%;" onclick="LoadOrder()">Search By Subject/Order No./File Name</label>
			</div>
			</fieldset>

		</div>
		

	</fieldset>
	
	
	<br>
	<fieldset>
		<div class="container">
			<div class="gridcontainer">

				<fieldset>
					<legend>Office Order/Circular List</legend>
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