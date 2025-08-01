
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
<script src="https://cdnjs.cloudflare.com/ajax/libs/Chart.js/2.9.4/Chart.js"></script>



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
	padding: 6px 10px;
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
	padding: 6px 4px;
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
 	background-color: #ffffff; 
	border-radius: 2px;
	padding: 15px;
}

.containerfooter {
	background-color: #82a8bf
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

.col-lebel {
	float: left;
	width: 35%;
	text-align: center;
}
.col-value {
	float: left;
	width: 65%;
}

.columnK {
	float: left;
	width: 24%;
	padding: 1px;
	height: 40px;
    border: 1px solid gray;
}
.columnT {
	float: left;
	width: 48%;
	padding: 1px;
	height: 30px;
}
.columnW {
	float: left;
	width: 24%;
	padding: 1px;
	height: 40px;
}
.columnP {
	float: left;
	width: 24%;
	padding: 1px;
	height: 30px;
}


.column {
	float: left;
	width: 49%;
	padding: 5px;
	height: 300px;
}

.columnV0 {
	float: left;
	width: 98%;
	padding: 5px;
	height: 400px;
}



#loaderDiv {
  position: absolute;
  left: 50%;
  top: 60%;
  z-index: 1;
  width: 120px;
  height: 120px;
  margin: -76px 0 0 -76px;
  border: 16px solid #f3f3f3;
  border-radius: 50%;
  border-top: 16px solid #3498db;
  -webkit-animation: spin 2s linear infinite;
  animation: spin 2s linear infinite;
}
#loaderDiv2 {
  position: absolute;
  left: 50%;
  top: 30%;
  z-index: 1;
  width: 120px;
  height: 120px;
  margin: -76px 0 0 -76px;
  border: 16px solid #f3f3f3;
  border-radius: 50%;
  border-top: 16px solid #3498db;
  -webkit-animation: spin 2s linear infinite;
  animation: spin 2s linear infinite;
}
@-webkit-keyframes spin {
  0% { -webkit-transform: rotate(0deg); }
  100% { -webkit-transform: rotate(360deg); }
}

@keyframes spin {
  0% { transform: rotate(0deg); }
  100% { transform: rotate(360deg); }
}

/* Add animation to "page content" */
.animate-bottom {
  position: relative;
  -webkit-animation-name: animatebottom;
  -webkit-animation-duration: 1s;
  animation-name: animatebottom;
  animation-duration: 1s
}

@-webkit-keyframes animatebottom {
  from { bottom:-100px; opacity:0 } 
  to { bottom:0px; opacity:1 }
}

@keyframes animatebottom { 
  from{ bottom:-100px; opacity:0 } 
  to{ bottom:0; opacity:1 }
}

#inactiveDiv {
  display: none;
  text-align: center;
}


.col-10 {
	float: right;
	width: 15%;
}

.col-70 {
	float: left;
	width: 70%;
}

.col-35 {
	float: left;
	width: 35%;
}
.col-50 {
	float: left;
	width: 50%;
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
var dataTree ;
var availableTags=[];
var gl_srting="";
var gl_code_search_list=["{}"];
var glcodelist;

var arrHead = new Array();	
arrHead = ['SL.','To Do Description', 'Type','Details'];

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



function FetchToDoActionList(){
	clearTable();
	
	var UserID= "<%= session.getAttribute("User_Id")%>";
	var branch_code = "<%= session.getAttribute("BranchCode")%>";	
	clear();
	SetValue("OfficeCode", branch_code,"N");
	SetValue("Class","CFSValidation","N");
	SetValue("Method","FetchToDOList","L");//need to change here/ 
		
	xmlFinal();       	
	$.ajax({
		  method: "POST",
		  url: "TransactionServlet",
		  data: { DataString: DataMap }
		})
		  .done(function( responseMessage ) {
			document.getElementById("loaderDiv").style.display = "none";
			document.getElementById("inactiveDiv").style.display = "block";			  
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
			    var keyValue =arrayList[i].split('@@');
			    
			    var rowcnt=table.rows.length;
			    var row = table.insertRow(rowcnt);
			    
			    var cell0 = row.insertCell(0);
			    
			    var cell1 = row.insertCell(1);
			    var cell2 = row.insertCell(2);
			    var cell3 = row.insertCell(3);
			   
			    if(i%2==0){row.style.backgroundColor = "White";}
			    else {row.style.backgroundColor = "LightSteelBlue";}
			    
			    
			    cell0.innerHTML = sl++;			    
			    cell1.innerHTML = keyValue[0];
			    cell2.innerHTML = keyValue[1];
			    			 
			    if (keyValue[1]=='NTB'){
			    	cell3.innerHTML="";
			    }
			    else{
			    	 var button1 = document.createElement('input');
			            button1.setAttribute('type', 'button');
			            button1.setAttribute('class', 'btn btn-primary');
			            button1.setAttribute('value', 'Open');
			           	button1.setAttribute('onclick', 'ViewDetails(this)');
					    cell3.appendChild(button1); 
			    } 			     			   
			 }
			 			 
		}
	    });	 		
}

/*
function doSubmit()
{
window.transfer("register.jsp");
}*/



function ViewDetails(oButton){ 
	var branch_code = "<%= session.getAttribute("BranchCode")%>";	
  	var myTab = document.getElementById('disbursetable');
  	var row=oButton.parentNode.parentNode.rowIndex;
  	var Type=myTab.rows.item(row).cells[2].innerHTML
  	
	location.replace("../Recovery/List-RecoveryTodoAcList.jsp?Branch="+branch_code+"&Type="+Type);
  }
  
  
  
function ViewZonal(){ 
	location.replace("../Recovery/ToDoListZonal.jsp");
  }
function FetchDashboard(){ 
	LoaderContent();
  } 
  
function ViewBranch(){ 
	var branch_code = "<%= session.getAttribute("BranchCode")%>";	
	location.replace("../Recovery/ToDoListBranch.jsp?Branch="+branch_code+"&Type=Type");
  }  
  

    
function LoadData(){
	var UserID= "<%=session.getAttribute("User_Id")%>";
	var branch_code = "<%= session.getAttribute("BranchCode")%>";		
	clear();				
	SetValue("OfficeCode", branch_code,"N");
	SetValue("TargetCode", document.getElementById("TargetCode").value,"N");
	SetValue("Class","LmsEntryValidation","N");
	SetValue("Method","FetchBranchDashBoard","L");
	xmlFinal();       	
	$.ajax({
		  method: "POST",
		  url: "TransactionServlet",
		  data: { DataString: DataMap }
		})
		  .done(function( responseMessage ) {
			  document.getElementById("loaderDiv2").style.display = "none";
				document.getElementById("inactiveDiv2").style.display = "block";	
		    var obj = JSON.parse(responseMessage);
		  if (obj.ERROR_MSG != "") {
			alert(obj.ERROR_MSG);
		} else {
			document.getElementById("Header").innerHTML=" Management Information Summary";
			/*document.getElementById("TargetDescription").innerHTML="Fin Year: ";
			document.getElementById("ZonalOffice").innerHTML=" Under "+obj.ZONAL_OFFICE_NAME;
			
			*/
			document.getElementById("SmartHeader").innerHTML=" Smart Dashboard of  "+obj.BRANCH_NAME;
			
			
			document.getElementById("SanctionTarget").innerHTML=obj.TARGET_LOAN_SANC;
			document.getElementById("SanctionAcheiv").innerHTML=obj.ACHIVE_LOAN_SANC;
			document.getElementById("SanctionAcheivPct").innerHTML=parseFloat(parseFloat(obj.ACHIVE_LOAN_SANC)*100/parseFloat(obj.TARGET_LOAN_SANC)).toFixed(2)+" %";
			
			document.getElementById("DisburseTarget").innerHTML=obj.TARGET_LOAN_DISB;
			document.getElementById("DisburseAcheiv").innerHTML=obj.ACHIVE_LOAN_DISB;
			document.getElementById("DisburseAcheivPct").innerHTML=parseFloat(parseFloat(obj.ACHIVE_LOAN_DISB)*100/parseFloat(obj.TARGET_LOAN_DISB)).toFixed(2)+" %";
			
			document.getElementById("UcRecoveryTarget").innerHTML=obj.TARGET_UC;
			document.getElementById("UcRecoveryAcheiv").innerHTML=obj.UC_RECOVERY;
			document.getElementById("UcRecoveryAcheivPct").innerHTML=parseFloat(parseFloat(obj.UC_RECOVERY)*100/parseFloat(obj.TARGET_UC)).toFixed(2)+" %";
						
			document.getElementById("CLRecoveryTarget").innerHTML=obj.TARGET_CL;
			document.getElementById("CLRecoveryAcheiv").innerHTML=obj.CL_RECOVERY;
			document.getElementById("CLRecoveryAcheivPct").innerHTML=parseFloat(parseFloat(obj.CL_RECOVERY)*100/parseFloat(obj.TARGET_CL)).toFixed(2)+" %";
			
			document.getElementById("RecoveryTarget").innerHTML=obj.TARGET_RECOVERY;
			document.getElementById("RecoveryAcheiv").innerHTML=obj.ACHIVE_RECOVERY;
			document.getElementById("RecoveryAcheivPct").innerHTML=parseFloat(parseFloat(obj.ACHIVE_RECOVERY)*100/parseFloat(obj.TARGET_RECOVERY)).toFixed(2)+" %";				
		fn_chart(obj.TARGET_LOAN_SANC,obj.TARGET_LOAN_DISB,obj.TARGET_UC,obj.TARGET_CL,obj.TARGET_RECOVERY,obj.ACHIVE_LOAN_SANC,obj.ACHIVE_LOAN_DISB,obj.UC_RECOVERY,obj.CL_RECOVERY,obj.ACHIVE_RECOVERY);
			
		}		
 });	 			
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

function initValues(){
	LoadTarget();
	var branch_code = "<%= session.getAttribute("BranchCode")%>";
	if (branch_code.startsWith("77")){
		document.getElementById('ZonalOffice').hidden = true;
	}
	else if (!branch_code.startsWith("99")){
		document.getElementById('ZonalOffice').hidden = true;
		document.getElementById('BranchOffice').hidden = true;
	}
	

	createTransactionTable();
	//LoaderContent();	

}


function LoaderContent() {
	 // setTimeout(LoadData, 1000);
	//  setTimeout(FetchToDoActionList, 1000);	 	 
}

	function fn_chart(SanctionT, DisburseT, RecoveryUCT, RecoveryCLT,
			RecoveryAllT, SanctionA, DisburseA, RecoveryUCA, RecoveryCLA,
			RecoveryAllA) {
		var densityCanvas = document.getElementById("densityChart");
		var densityData = {
			label : 'Target in Crore',
			data : [ SanctionT, DisburseT, RecoveryUCT, RecoveryCLT,
					RecoveryAllT ],
			backgroundColor : 'rgba(239, 51, 41, 0.8)',
			borderColor : 'rgba(0, 99, 132, 1)',
			yAxisID : "y-axis-T"
		};

		var gravityData = {
			label : 'Achievement in Crore',
			data : [ SanctionA, DisburseA, RecoveryUCA, RecoveryCLA,
					RecoveryAllA ],
			backgroundColor : 'rgba(4, 120, 25, 0.8)',
			borderColor : 'rgba(99, 132, 0, 1)',
			yAxisID : "y-axis-T"
		};

		var planetData = {
			labels : [ "Sanction", "Disburse", "Recovery(UC)", "Recovery(CL)",
					"Recovery(ALL)" ],
			datasets : [ densityData, gravityData ]
		};

		var chartOptions = {
			scales : {
				xAxes : [ {
					barPercentage : 1,
					categoryPercentage : 0.6
				} ],
				yAxes : [ {
					id : "y-axis-T"
				}, {
					id : "y-axis-T"
				} ]
			}
		};

		var barChart = new Chart(densityCanvas, {
			type : 'bar',
			data : planetData,
			options : chartOptions
		});

	}
	
	
	function LoadTarget(){
		clear();	
		SetValue("Class", "MISDataValidationHO","N");
		SetValue("Method", "FetchTargetList","L");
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
					var item_srting=obj.TARGET_LIST;	
					var select = document.getElementById("TargetCode");                  
					 var item_arrayList = item_srting.split(',');
					 for(var i = 0; i < item_arrayList.length; i++) {
						 item_arrayList[i] = item_arrayList[i].replace("/^\s*/", "").replace("/^\s*/", "");							 
						    var item_keyValue = item_arrayList[i].split(':');
						    var option = document.createElement("option");
						    option.value=item_keyValue[0] ;
						    option.text=item_keyValue[1];	
						    select.add(option, null);				   				   
					 }
				}
		});			
	}
</script>
</head>





<!-- ##### New JSP Code ####-->
<body onload="initValues()">

	     <div class="row">		
	     <h6><marquee id="SmartHeader" >Smart DashBoard</marquee></h6> 	   
				   	<div class="col-10"> 
					   		<input type="submit" id="ZonalOffice" value="Zonal Office Status"   onclick="ViewZonal(event)">	
					</div>					
					<div class="col-70"> 
					   
					   
					   
					   <div class="container" style="height:55px">
					  
					  
					
							<div class="row">	
			     			 <div class="col-50"> 
							   <select id="TargetCode" name="TargetCode" style="width:300px;"></select>
							</div>	
			     	   
						   	<div class="col-50"> 				   	
							   		<input type="submit" id="init" value="Refresh"   onclick="FetchDashboard(event)">				   																			
							</div>					
																																			
							</div>
							
				   </div>
					   
					   
					  
					   
					   
					   
					</div>					
					<div class="col-10"> 
					   	<input type="submit" id="BranchOffice" value="Branch Office Status"   onclick="ViewBranch(event)">	
					</div>	
														
								
			
		</div>

		<div class="row">
		<div class="column" style="background-color: #aaa;">
			<div id="loaderDiv2"></div>
						
			<div style="display:none;" id="inactiveDiv2" class="animate-bottom">
 			<fieldset>		
			<div class="container">
			   <center><h5 id="Header"></h5></center>
			   	
											
			 <div class="row">			   
				   	<div class="columnK"> 
					   	<div class="col-lebel"> <label > Index </label></div>						
					</div>					
					<div class="columnK"> 
					   	<div class="col-lebel"> <label >  Target </label></div>
					</div>					
					<div class="columnK"> 
					   	<div class="col-lebel"> <label > Achievement </label></div>
					</div>										
					<div class="columnK"> 
					  <div class="col-lebel"> <label > Achievement(%) </label></div>
					</div>				
			 </div>
			 
			 <div class="row">
			 			   
				   	<div class="columnK"> 
						<div class="col-lebel"> <label > Sanction </label></div>	
					</div>					
					<div class="columnK"> 
					    <div class="col-value"> <p id="SanctionTarget"></div>
					</div>					
					<div class="columnK"> 
					<div class="col-value"> <p id="SanctionAcheiv"></div>
					</div>										
					<div class="columnK"> 
					  <div class="col-value"><p id="SanctionAcheivPct"></div>
					</div>				
			   </div>
							
			 <div class="row">
			 			   
				   	<div class="columnK"> 
						<div class="col-lebel"> <label > Disburse </label></div>	
					</div>					
					<div class="columnK"> 
					    <div class="col-value"> <p id="DisburseTarget"></div>
					</div>
					
					<div class="columnK"> 
					<div class="col-value"> <p id="DisburseAcheiv"></div>
					</div>										
					<div class="columnK"> 
					  <div class="col-value"><p id="DisburseAcheivPct"></div>
					</div>				
			   </div>
   
			<div class="row">
			 			   
				   	<div class="columnK"> 
						<div class="col-lebel"> <label > Recovery(UC) </label></div>	
					</div>					
					<div class="columnK"> 
					    <div class="col-value"> <p id="UcRecoveryTarget"></div>
					</div>
					
					<div class="columnK"> 
					<div class="col-value"> <p id="UcRecoveryAcheiv"></div>
					</div>										
					<div class="columnK"> 
					  <div class="col-value"><p id="UcRecoveryAcheivPct"></div>
					</div>
				
			   </div>
			   
			   <div class="row">
			 			   
				   	<div class="columnK"> 
						<div class="col-lebel"> <label > Recovery(CL) </label></div>	
					</div>					
					<div class="columnK"> 
					    <div class="col-value"> <p id="CLRecoveryTarget"></div>
					</div>
					
					<div class="columnK"> 
					<div class="col-value"> <p id="CLRecoveryAcheiv"></div>
					</div>										
					<div class="columnK"> 
					  <div class="col-value"><p id="CLRecoveryAcheivPct"></div>
					</div>
				
			   </div>
			   
			   <div class="row">
			 			   
				   	<div class="columnK"> 
						<div class="col-lebel"> <label > Recovery(Total) </label></div>	
					</div>					
					<div class="columnK"> 
					    <div class="col-value"> <p id="RecoveryTarget"></div>
					</div>
					
					<div class="columnK"> 
					<div class="col-value"> <p id="RecoveryAcheiv"></div>
					</div>										
					<div class="columnK"> 
					  <div class="col-value"><p id="RecoveryAcheivPct"></div>
					</div>
				
			   </div>
			   	
		</div>	
	      </fieldset>
		</div>
			
			

		</div>
		<div class="column" style="background-color: #aaa;">
		
		
		<div class="container">
				<canvas id="densityChart" width="600" height="310"></canvas>
			</div>		
		


		
		
		
		</div>
		

		
	</div>
	
	<div class="row">
	<div class="columnV0" style="background-color: #aaa;">
			<div id="loaderDiv"></div>
						
			<div style="display:none;" id="inactiveDiv" class="animate-bottom">
 			<fieldset>		
			<div class="container">
				<fieldset>
					<div id="gridContainer2"></div>
					<br>
				</fieldset>

			</div>		
	      </fieldset>
		</div>			
		</div>
	
	
	</div>
	


	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-ka7Sk0Gln4gmtz2MlQnikT1wXgYsOg+OMhuP+IlRH9sENBO0LRn5q+8nbTov4+1p"
		crossorigin="anonymous"></script>
</body>

</html>