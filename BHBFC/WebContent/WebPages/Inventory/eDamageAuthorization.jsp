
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

<link rel="stylesheet" href="../css/style1.css" type="text/css" /> 
<script src="https://code.jquery.com/jquery-1.12.4.js"></script>
<script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>


<title>Inventory Management</title>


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



function LoadAouthorizeList(date){
	clearTable();
		if(date=="date"){
			if(document.getElementById("FromDate").value=="" && document.getElementById("ToDate").value!=""){
				document.getElementById("FromDate").value=document.getElementById("ToDate").value;
			}
			else if(document.getElementById("ToDate").value=="" && document.getElementById("FromDate").value!=""){
				document.getElementById("ToDate").value=document.getElementById("FromDate").value;
			}
		}
		var UserID= "<%= session.getAttribute("User_Id")%>";
		var branch_code = "<%= session.getAttribute("BranchCode")%>";	
		clear();
		SetValue("FromDate",document.getElementById("FromDate").value,"N");
		SetValue("ToDate",document.getElementById("ToDate").value,"N");
		
		SetValue("BranchCode", branch_code,"N");
		SetValue("Type", "Unauthorized","N");
		SetValue("Class","InventoryValidation","N");
		SetValue("Method","FetchDamageAuthorizationList","L");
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
				var disburse_srting=obj.Damage_LIST;
				
				 var disburse_arrayList = disburse_srting.split('.');
				
				 var table = document.getElementById("tranTable");

				 var sl=disburse_arrayList.length-1;

				 for(var i = 0; i < disburse_arrayList.length-1; i++) {
				    var disburse_keyValue =disburse_arrayList[i].split(',');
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
				    
				    
				    cell0.innerHTML = disburse_keyValue[0];
				    cell1.innerHTML = disburse_keyValue[1];
				    cell2.innerHTML = disburse_keyValue[2];
				    cell3.innerHTML = disburse_keyValue[3];
				    cell4.innerHTML = 'Not Approved Yet';
				    
/* 				    var button1 = document.createElement('input');
		            button1.setAttribute('type', 'button');
		            button1.setAttribute('class', 'btn btn-primary');
		            button1.setAttribute('readonly', 'true');
		            button1.setAttribute('value', 'View');
		            button1.setAttribute('onclick', 'ViewRow(this)');
				    cell3.appendChild(button1);  */
				    
				    var button2 = document.createElement('input');
				    button2.setAttribute('type', 'button');
		            button2.setAttribute('class', 'btn btn-success');
		            button2.setAttribute('readonly', 'true');
		            button2.setAttribute('value', 'Approve');
		            button2.setAttribute('onclick', 'AcceptRow(this)');
				    cell5.appendChild(button2);
				    
				    var button3 = document.createElement('input');
				    button3.setAttribute('type', 'button');
		            button3.setAttribute('class', 'btn btn-danger');
		            button3.setAttribute('readonly', 'true');
		            button3.setAttribute('value', 'Reject');
		            button3.setAttribute('onclick', 'RejectRow(this)');
				    cell6.appendChild(button3);
				 }

			}		
		    });	 	
		
}


function LoadAouthorizeList2(date){
	clearTable();
		if(date=="date"){
			if(document.getElementById("FromDate").value=="" && document.getElementById("ToDate").value!=""){
				document.getElementById("FromDate").value=document.getElementById("ToDate").value;
			}
			else if(document.getElementById("ToDate").value=="" && document.getElementById("FromDate").value!=""){
				document.getElementById("ToDate").value=document.getElementById("FromDate").value;
			}
		}
		var UserID= "<%= session.getAttribute("User_Id")%>";
		var branch_code = "<%= session.getAttribute("BranchCode")%>";	
		clear();
		SetValue("FromDate",document.getElementById("FromDate").value,"N");
		SetValue("ToDate",document.getElementById("ToDate").value,"N");
		
		SetValue("BranchCode", branch_code,"N");
		SetValue("Type", "Authorized","N");
		SetValue("Class","InventoryValidation","N");
		SetValue("Method","FetchDamageAuthorizationList","L");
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
				var disburse_srting=obj.Damage_LIST;
				
				 var disburse_arrayList = disburse_srting.split('.');
				
				 var table = document.getElementById("tranTable");

				 var sl=disburse_arrayList.length-1;
				 for(var i = 0; i < disburse_arrayList.length-1; i++) {
				    var disburse_keyValue =disburse_arrayList[i].split(',');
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
				    
				    
				    cell0.innerHTML = disburse_keyValue[0];
				    cell1.innerHTML = disburse_keyValue[1];
				    cell2.innerHTML = disburse_keyValue[2];
				    cell3.innerHTML = disburse_keyValue[3];
				    cell4.innerHTML = ' Approved ';
				    
				    
/* 				    var button1 = document.createElement('input');
		            button1.setAttribute('type', 'button');
		            button1.setAttribute('class', 'btn btn-primary');
		            button1.setAttribute('readonly', 'true');
		            button1.setAttribute('value', 'View');
		            button1.setAttribute('onclick', 'ViewRow(this)');
				    cell3.appendChild(button1);  */
				    
				 }

			}		
		    });	 	
		
}
	
	
	var arrHead = new Array();	
    arrHead = ['DATE','Product Code','Product Name','No. of Product','STATUS','ACCEPT','REJECT'];
    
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
    	var transactiontable = document.getElementById('tranTable');              
    	var sl = transactiontable.rows.length;
    	var row=0;
    	for (row = 1; row < sl ; row++) {		
    		transactiontable.deleteRow(1);
    	}     
    } 
    
    
<%-- function ViewRow(oButton){
  	var myTab = document.getElementById('tranTable');
  	var row=oButton.parentNode.parentNode.rowIndex;
  	var User_Id="<%=session.getAttribute("User_Id")%>";
  	var date=myTab.rows.item(row).cells[0].innerHTML;
	var serial=myTab.rows.item(row).cells[1].innerHTML;
	var status=myTab.rows.item(row).cells[2].innerHTML;
   	
	window.open(window.location+ "../../ViewDisburseEntry.jsp", "_blank", "toolbar=yes,scrollbars=yes,resizable=yes,top=0,left=0,width=1200,height=600");
	window.User_ID=User_Id;
	window.date=date;
	window.serial=serial;
	window.status=status;
    } --%>
    
    
function AcceptRow(oButton) {
	var c=confirm("Are you sure?");
	if(c==true){
    var myTab = document.getElementById('tranTable');
	var row = oButton.parentNode.parentNode.rowIndex;
	var date=myTab.rows.item(row).cells[0].innerHTML;
	var product_code=myTab.rows.item(row).cells[1].innerHTML;
	var amount=myTab.rows.item(row).cells[3].innerHTML;
	var User_Id="<%=session.getAttribute("User_Id")%>";
	var branch_code = "<%= session.getAttribute("BranchCode")%>";	

    			clear();
    			SetValue("BranchCode", branch_code,"N");
        		SetValue("User_ID",User_Id,"N");
    			SetValue("Date",date ,"N");
    			SetValue("product_code",product_code ,"N");
    			SetValue("amount",amount ,"N");
    			SetValue("Class", "InventoryValidation","N");
    			SetValue("Method", "DamageAccept","L");	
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
    
    function RejectRow(oButton) {
	var c=confirm("Are you sure?");
	if(c==true){
		 	var myTab = document.getElementById('tranTable');
			var row = oButton.parentNode.parentNode.rowIndex;
			var date=myTab.rows.item(row).cells[0].innerHTML;
			var product_code=myTab.rows.item(row).cells[1].innerHTML;
			var amount=myTab.rows.item(row).cells[3].innerHTML;
			var User_Id="<%=session.getAttribute("User_Id")%>";
			var branch_code = "<%= session.getAttribute("BranchCode")%>";	

    			clear();
        		SetValue("User_ID",User_Id,"N");
        		SetValue("BranchCode", branch_code,"N");
    			SetValue("Date",date ,"N");
    			SetValue("product_code",product_code ,"N");
    			SetValue("amount",amount ,"N");
    			SetValue("Class", "InventoryValidation","N");
    			SetValue("Method", "DamageReject","L");	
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
	createTable();
	LoadAouthorizeList(null);
	document.getElementById("FetchBatch").classList.add('btn-outline-warning');
	document.getElementById("fetchauth").classList.remove('btn-outline-warning');
	   
}
function fetch(event){
	LoadAouthorizeList("date");
	document.getElementById("FetchBatch").classList.add('btn-outline-warning');
	document.getElementById("fetchauth").classList.remove('btn-outline-warning');
}
function fetchauth(event){
	LoadAouthorizeList2("date");
	document.getElementById("fetchauth").classList.add('btn-outline-warning');
	document.getElementById("FetchBatch").classList.remove('btn-outline-warning');
}

</script>
</head>





<!-- ##### New JSP Code ####-->
<body onload="initValues()">

	<center>
		<div class="containerheader">
			<label><b>Disburse Authorization Page</b></label>
		</div>
	</center>
	<br>
	<fieldset>
		<div class="container" style="height:80px">
			<div >
				<input type="text" id="FromDate" name="FromDate" style="border-style: groove;border-radius: 10px;" placeholder="FromDate";>
			</div>
			<div>
				<input type="text" id="ToDate" name="ToDate" style="margin-left:2%; border-style: groove;border-radius: 10px;" placeholder="ToDate";>
			</div>
			
			<div >
				<label for="FetchBatch" id="FetchBatch" class="btn btn-primary" style="margin-left:3%;margin-top:0.25%;" onclick="fetch(event)">Fetch Pending List</label>
				<label for="fetchauth" id="fetchauth" class="btn btn-success" style="margin-left:3%;margin-top:0.25%;" onclick="fetchauth(event)">Fetch Authorized List</label>
			</div>
		</div>
	</fieldset>
	<br>

	
	<fieldset>
		<div class="container">
			<div class="gridcontainer">

				<fieldset>
					<legend>Disburse List</legend>
					<div id="gridContainer"></div>
					<br>
				</fieldset>

			</div>

		</div>
	</fieldset>
	
	

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-ka7Sk0Gln4gmtz2MlQnikT1wXgYsOg+OMhuP+IlRH9sENBO0LRn5q+8nbTov4+1p"
		crossorigin="anonymous"></script>
</body>

</html>