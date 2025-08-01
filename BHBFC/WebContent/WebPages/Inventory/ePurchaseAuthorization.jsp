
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



function LoadPurchaseList(date){
	clearTable2();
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
	SetValue("Method","FetchPurchaseList","L");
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
			var purchase_srting=obj.PURCHASE_LIST;
			
			 var purchase_arrayList = purchase_srting.split('.');
			
			 var table = document.getElementById("purchasetable");
			 var sl=purchase_arrayList.length-1;

			 for(var i = 0; i < purchase_arrayList.length-1; i++) {
			    var purchase_keyValue =purchase_arrayList[i].split(',');
			    var rowcnt=table.rows.length;
			    var row = table.insertRow(rowcnt);
			    
			    var cell0 = row.insertCell(0);
			    var cell1 = row.insertCell(1);
			    var cell2 = row.insertCell(2);
			    var cell3 = row.insertCell(3);
			    var cell4 = row.insertCell(4);
			    var cell5 = row.insertCell(5);
			    if(i%2==0){row.style.backgroundColor = "White";}
			    else {row.style.backgroundColor = "LightSteelBlue";}
			    
			    
			    cell0.innerHTML = purchase_keyValue[0];
			    cell1.innerHTML = purchase_keyValue[1];
			    cell2.innerHTML = 'Not Approved Yet';
			    
			    
			    var button1 = document.createElement('input');
	            button1.setAttribute('type', 'button');
	            button1.setAttribute('class', 'btn btn-primary');
	            button1.setAttribute('value', 'View');
	           	button1.setAttribute('onclick', 'ViewPurchase(this)');
			    cell3.appendChild(button1); 
			    
			    var button2 = document.createElement('input');
			    button2.setAttribute('type', 'button');
	            button2.setAttribute('class', 'btn btn-success');
	            button2.setAttribute('value', 'Approve');
	            button2.setAttribute('onclick', 'Acceptpurchase(this)');
			    cell4.appendChild(button2);
			    
			    var button3 = document.createElement('input');
			    button3.setAttribute('type', 'button');
	            button3.setAttribute('class', 'btn btn-danger');
	            button3.setAttribute('value', 'Reject');
	            button3.setAttribute('onclick', 'Rejectpurchase(this)');
			    cell5.appendChild(button3);
			 }
		}		
	    });	 		
}



function LoadPurchaseList2(date){
	clearTable2();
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
	SetValue("Method","FetchPurchaseList","L");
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
			var purchase_srting=obj.PURCHASE_LIST;
			
			 var purchase_arrayList = purchase_srting.split('.');
			
			 var table = document.getElementById("purchasetable");
			 var sl=purchase_arrayList.length-1;

			 for(var i = 0; i < purchase_arrayList.length-1; i++) {
			    var purchase_keyValue =purchase_arrayList[i].split(',');
			    var rowcnt=table.rows.length;
			    var row = table.insertRow(rowcnt);
			    
			    var cell0 = row.insertCell(0);
			    var cell1 = row.insertCell(1);
			    var cell2 = row.insertCell(2);
			    var cell3 = row.insertCell(3);
			    var cell4 = row.insertCell(4);
			    var cell5 = row.insertCell(5);
			    if(i%2==0){row.style.backgroundColor = "White";}
			    else {row.style.backgroundColor = "LightSteelBlue";}
			    
			    
			    cell0.innerHTML = purchase_keyValue[0];
			    cell1.innerHTML = purchase_keyValue[1];
			    cell2.innerHTML = ' Approved ';
			    
			    
			    var button1 = document.createElement('input');
	            button1.setAttribute('type', 'button');
	            button1.setAttribute('class', 'btn btn-primary');
	            button1.setAttribute('value', 'View');
	           	button1.setAttribute('onclick', 'ViewPurchase(this)');
			    cell3.appendChild(button1); 
			    

			 }
		}		
	    });	 		
}


	
	var arrHead = new Array();	
    arrHead = ['DATE', 'SERIAL NO.','STATUS','VIEW','ACCEPT','REJECT'];
    
    function createPurchaseTable() {
        var purchaseTable = document.createElement('table');
        purchaseTable.setAttribute('id', 'purchasetable'); // table id.

        var tr = purchaseTable.insertRow(-1);
        for (var h = 0; h < arrHead.length; h++) {
            var th = document.createElement('th'); // create table headers
            th.innerHTML = arrHead[h];
            tr.appendChild(th);
        }

        var div = document.getElementById('gridContainer2');
        div.appendChild(purchaseTable);  // add the TABLE to the container.
    }


    
    function clearTable2(){
    	var transactiontable = document.getElementById('purchasetable');              
    	var sl = transactiontable.rows.length;
    	var row=0;
    	for (row = 1; row < sl ; row++) {		
    		transactiontable.deleteRow(1);
    	}     
    }


///purchase functions

    
    
function ViewPurchase(oButton){
  	var myTab = document.getElementById('purchasetable');
  	var row=oButton.parentNode.parentNode.rowIndex;
  	var User_Id="<%=session.getAttribute("User_Id")%>";
  	var date=myTab.rows.item(row).cells[0].innerHTML;
	var serial=myTab.rows.item(row).cells[1].innerHTML;
	var status=myTab.rows.item(row).cells[2].innerHTML;
   	
	window.open(window.location+ "../../ViewPurchaseEntry.jsp", "_blank", "toolbar=yes,scrollbars=yes,resizable=yes,top=0,left=0,width=1200,height=600");
	window.User_ID=User_Id;
	window.date=date;
	window.serial=serial;
	window.status=status;
    }
    
    
function Acceptpurchase(oButton) {
	var c=confirm("Are you sure?");
	if(c==true){
	    var myTab = document.getElementById('purchasetable');
		var row = oButton.parentNode.parentNode.rowIndex;
		var date=myTab.rows.item(row).cells[0].innerHTML;
		var serial=myTab.rows.item(row).cells[1].innerHTML;
		var User_Id="<%=session.getAttribute("User_Id")%>";
		var branch_code = "<%= session.getAttribute("BranchCode")%>";	
	
	    			clear();
	    			SetValue("BranchCode", branch_code,"N");
	        		SetValue("User_ID",User_Id,"N");
	    			SetValue("Date",date ,"N");
	    			SetValue("Serial",serial ,"N");
	    			SetValue("Class", "InventoryValidation","N");
	    			SetValue("Method", "PurchaseAccept","L");	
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
    
    function Rejectpurchase(oButton) {
	var c=confirm("Are you sure?");
	if(c==true){
     	var myTab = document.getElementById('purchasetable');
		var row = oButton.parentNode.parentNode.rowIndex; 
  		var date=myTab.rows.item(row).cells[0].innerHTML;
  		var serial=myTab.rows.item(row).cells[1].innerHTML;
  		var User_Id="<%=session.getAttribute("User_Id")%>";
  		var branch_code = "<%= session.getAttribute("BranchCode")%>";	

    			clear();
    			SetValue("BranchCode", branch_code,"N");
        		SetValue("User_ID",User_Id,"N");
    			SetValue("Date",date ,"N");
    			SetValue("Serial",serial ,"N");
    			SetValue("Class", "InventoryValidation","N");
    			SetValue("Method", "PurchaseReject","L");	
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
	createPurchaseTable();
	LoadPurchaseList(null);
	document.getElementById("FetchBatch").classList.add('btn-outline-warning');
	document.getElementById("fetchauth").classList.remove('btn-outline-warning');
	   
}
function fetch(event){
	LoadPurchaseList("date");
	document.getElementById("FetchBatch").classList.add('btn-outline-warning');
	document.getElementById("fetchauth").classList.remove('btn-outline-warning');
}
function fetchauth(event){
	LoadPurchaseList2("date");
	document.getElementById("fetchauth").classList.add('btn-outline-warning');
	document.getElementById("FetchBatch").classList.remove('btn-outline-warning');
}

</script>
</head>





<!-- ##### New JSP Code ####-->
<body onload="initValues()">

	<center>
		<div class="containerheader">
			<label><b>Authorization Page</b></label>
		</div>
	</center>
	<br>
			<fieldset>
		<div class="container" style="height:80px">

<!-- 			<div class="col-15">
				<label for="FromDate" class="btn btn-secondary" >From Date: </label>
			</div> -->
			<div >
				<input type="text" id="FromDate" name="FromDate" style="border-style: groove;border-radius: 10px;" placeholder="FromDate";>
			</div>

<!-- 			<div class="col-15">
				<label for="ToDate" class="btn btn-secondary" style="margin-left:20%;" >To Date: </label>
			</div> -->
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
					<legend>Purchase List</legend>
					<div id="gridContainer2"></div>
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