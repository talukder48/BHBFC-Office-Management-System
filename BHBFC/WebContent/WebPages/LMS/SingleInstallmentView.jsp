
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
	border-radius: 5px;
	cursor: pointer;
	float: left;
}
input[type=text]:hover {
	/* background-color: #99A6CC; */
	/* border-color:red ; */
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
	width: 20%;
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
width: 200px;
/* margin-right: 05%; */
margin-top: 0.5%;
}

.btnright{
	
	margin-left: 0%;
	/* padding: 5%; */
	width: 200px;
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
var availableTags2=[];

var gl_srting="";
var gl_code_search_list=["{}"];
var glcodelist;
var tmp="";
var branch_code;

function LoadData(){
		var UserID= "<%=session.getAttribute("User_Id")%>";
		 branch_code = window.opener.Branch;	
		var acc = window.opener.acc;
		var borrower_name = window.opener.borrower_name;
		var pay_date = window.opener.pay_date;
		var memo_no = window.opener.memo_no;
		var amount = window.opener.amount;


		document.getElementById("acc").value=acc;
		document.getElementById("borrower_name").value =borrower_name;
  		document.getElementById("memo_no").value =memo_no;
  		document.getElementById("pay_date").value =pay_date;
  		document.getElementById("amount").value =amount; 

 		clear();
 					
  		SetValue("BranchCode", branch_code,"N");
 		SetValue("acc",acc,"N");
 		SetValue("memo_no",memo_no,"N");
		SetValue("Class","LmsEntryValidation","N");
		SetValue("Method","FetchInstallmentSingle","L");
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
				
				document.getElementById("idcp").value=obj.IDCP;
				document.getElementById("bank").value=obj.BANK;

				//tmp=obj.BANK_CODE;
				//alert(tmp);


				tmp=obj.BANK;

				document.getElementById("bank_head").value=obj.BANKHEAD;
			}		
		    });	 	
		
}
	

function UpdateInstallment() {
	var r=confirm("Are you sure?");
	if(r==true){
		var UserID= "<%=session.getAttribute("User_Id")%>";


  		var acc=document.getElementById("acc").value;
  		var memo_no=document.getElementById("memo_no").value;
  		

  		var amount=document.getElementById("amount").value;
  		var idcp=document.getElementById("idcp").value;
  		var bank=document.getElementById("bank").value;
  		var gldescription=document.getElementById("bank_head").value;

		
			clear();
			SetValue("BranchCode", branch_code,"N");
	   		SetValue("User_Id",UserID,"N");
			SetValue("acc",acc ,"N");
			SetValue("memo_no",memo_no ,"N");
			SetValue("PayDate",document.getElementById("pay_date").value ,"N");
			SetValue("amount", amount,"N");
	   		SetValue("idcp",idcp,"N");
			SetValue("bank",bank ,"N");			
			SetValue("gldescription",gldescription ,"N");

			SetValue("Class", "LmsEntryValidation","N");
			SetValue("Method", "UpdateInstallment","L");	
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

function AuthInstallment() {
	var c=confirm("Are you sure?");
	if(c==true){ 
  		var acc=document.getElementById("acc").value;
  		var memo_no=document.getElementById("memo_no").value;
  		
  		var User_Id="<%=session.getAttribute("User_Id")%>";

    			clear();
    			SetValue("BranchCode", branch_code,"N");
        		SetValue("User_ID",User_Id,"N");
    			SetValue("Acc",acc ,"N");
    			SetValue("memo_no",memo_no ,"N");
    			SetValue("PayDate",document.getElementById("pay_date").value ,"N");
    			SetValue("Class", "LmsEntryValidation","N");
    			SetValue("Method", "AuthInstallment","L");	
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
    
    function DeleteInstallment(oButton) {
		var c=confirm("Are you sure?");
		if(c==true){
	  		var acc=document.getElementById("acc").value;
	  		var memo_no=document.getElementById("memo_no").value;
	  		
	  		var User_Id="<%=session.getAttribute("User_Id")%>";
	
	    			clear();
	    			SetValue("BranchCode", branch_code,"N");
	        		SetValue("User_Id",User_Id,"N");
	    			SetValue("Acc",acc ,"N");
	    			SetValue("memo_no",memo_no ,"N");
	    			SetValue("PayDate",document.getElementById("pay_date").value ,"N");
	    			SetValue("Class", "LmsEntryValidation","N");
	    			SetValue("Method", "DeleteInstallment","L");	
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
    
    function fetchData(){
		var branchCode ="<%= session.getAttribute("BranchCode")%>";
	    clear();	
		SetValue("LoggedBranch", branchCode,"N");
		SetValue("Class", "LmsEntryValidation","N");
		SetValue("Method", "FetchBankInfo","L");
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
					var item_srting=obj.BANK_LIST;	
					var select = document.getElementById("bank");                  
					 var item_arrayList = item_srting.split('#');
					 for(var i = 0; i < item_arrayList.length; i++) {
						 	item_arrayList[i] = item_arrayList[i].replace("/^\s*/", "").replace("/^\s*/", "");							 
						    var item_keyValue = item_arrayList[i].split(':');
						   /*  var option = document.createElement("option");
						    option.value=item_keyValue[0] ;
						    option.text=item_keyValue[1];	

						    select.add(option, null); */
						    //availableTags2.push(item_keyValue[1]);
						    //alert(item_keyValue[0]);
						    availableTags2.push(item_keyValue[1]+":"+item_keyValue[0]);
						    //alert(item_keyValue[1]);
						    

						  
						    availableTags2.push(item_keyValue[1]);
						    //alert(item_keyValue[1]);
						    

					 }

				}
		});		  
 			
}

    function BankCodeValidation(event){
    	if (event.keyCode == 13 || event.which == 13) {
    		clear();
    		var item_keyValue = document.getElementById("bank").value.split(':');
    		SetValue("BankCode", item_keyValue[1],"N");
    		SetValue("Class", "LmsEntryValidation","N");
    		SetValue("Method", "FetchBankName","L");	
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
    					document.getElementById("bank").focus();	
    				} else {
    					if (obj.BK_DESC!=null) {
    						document.getElementById("bank").value=obj.BK_DESC+":"+obj.BK_CODE;
    						document.getElementById("bank_head").focus();	
    					}
    					else
    						{
    							alert("Invalid Bank Code!!");					
    							document.getElementById("bank").focus();	
    						}					
    				}		
    		  });														
    	}
    }


    function BankCodeValidation(event){
    	if (event.keyCode == 13 || event.which == 13) {
    		clear();
    		SetValue("BankCode", document.getElementById("bank").value,"N");
    		SetValue("Class", "LmsEntryValidation","N");
    		SetValue("Method", "FetchBankName","L");	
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
    					document.getElementById("BankCode").focus();	
    				} else {
    					if (obj.BK_DESC!=null) {
    						document.getElementById("BankName").value=obj.BK_DESC;	
    	
    					}
    					else
    						{
    							alert("Invalid Bank Code!!");					
    							document.getElementById("bank").focus();	
    						}					
    				}		
    		  });														
    	}
    }

    
    function loadgllist(){

    	var loggedBranch="<%=session.getAttribute("BranchCode")%>";
    		
    	clear();		
    	SetValue("loggedBranch", loggedBranch,"N");
    	SetValue("Class", "LmsEntryValidation","N");
    	SetValue("Method", "FetchGLDataInstallment","L");	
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
    					gl_srting=obj.GL_LIST;					
    					 var gl_arrayList = gl_srting.split(',');
    					 for(var i = 0; i < gl_arrayList.length; i++) {
    						 gl_arrayList[i] = gl_arrayList[i].replace("/^\s*/", "").replace("/^\s*/", "");				
    					    var gl_keyValue = gl_arrayList[i].split(':');
    					    availableTags.push(gl_keyValue[1]+":"+gl_keyValue[0]);
    					 }
    				}
    		});		
    		
    }
	
    function GLCodeValidation(event){   	
    	if (event.keyCode == 13 || event.which == 13) {   		
    		if(document.getElementById("bank_head").value!=""){   			   		
    			clear();
    			SetValue("gldescription", document.getElementById("bank_head").value,"N");
    			SetValue("Class", "LmsEntryValidation","N");
    			SetValue("Method", "GLCodeValidation","L");	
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
    						document.getElementById("bank_head").focus();
    					}
    				    else{
    				    	document.getElementById("button_update").focus();
    				    }
    			}); 
    	  }
       }   
    	
    }
    
    $( function() {
   	 
  	  $( "#bank_head" ).autocomplete({
  	    source: availableTags
  	  });
  	} );
    
    $( function() {
      	 
    	  $( "#bank" ).autocomplete({
    	    source: availableTags2
    	  });
    	} );
<%-- 	var brn_code = "<%= session.getAttribute("BranchCode")%>"; --%>
function initValues(){
	LoadData();
	loadgllist();
	fetchData();
}

</script>
</head>

<!-- ##### New JSP Code ####-->
<body onload="initValues()">

	<center>
		<div class="containerheader">
			<label><b>Installment Informations</b></label>
		</div>
	</center>
	<br>

	<fieldset>
		<div class="container">
		
			<div class="row">
				<div class="col-15">
					<button type="button" class=" btn btn-secondary btnsize" >Loan A/C :</button>
				</div>

				<div class="col-20">
					<input type="text" id="acc" name="acc" class="btnright" readonly>
				</div>
				
				<div class="colr-15">
					<button type="button" class=" btn btn-secondary btnsize">Borrower Name :</button>
				</div>
				<div class="colr-20">
					<input type="text" id="borrower_name" name="borrower_name" class="btnright" readonly>
				</div>	
			</div><br>
			
			<div class="row">
				<div class="col-15">
					<button type="button" class=" btn btn-secondary btnsize">Memo No. :</button>
				</div>

				<div class="col-20">
					<input type="text" id="memo_no" name="memo_no" class="btnright" readonly>
				</div>
				
				<div class="colr-15">
					<button type="button" class=" btn btn-secondary btnsize">Payment Date :</button>
				</div>
				<div class="colr-20">
					<input type="text" id="pay_date" name="pay_date" class="btnright" readonly>
				</div>	
			</div><br>

			<div class="row">
				<div class="col-15">
					<button type="button" class=" btn btn-secondary btnsize">Installment Amount :</button>
				</div>
				<div class="col-20">
					<input type="text" id="amount" name="amount" class="btnright">
				</div>
				
				<div class="colr-15">
					<button type="button" class=" btn btn-secondary btnsize">IDCP :</button>
				</div>
				<div class="colr-20">
					<select id="idcp" name="idcp"  class="btnright">	
					    <option value="N" selected>No</option>										   
						<option value="Y">Yes</option>									
					</select>
				</div>	
				
			</div><br>
			
			
			<div class="row">
			
				<div class="col-15">
					<button type="button" class=" btn btn-secondary btnsize">Bank :</button>
				</div>
				<div class="col-20">
					<input type="text"  id="bank" name="bank" class="btnright" style="width:350%;" onkeypress="BankCodeValidation(event)">
				</div>	
			
			</div><br>	
			<div class="row">
			
				<div class="col-15">
					<button type="button" class=" btn btn-secondary btnsize">Bank Head :</button>
				</div>
				<div class="col-20">
					<input type="text" id="bank_head" name="bank_head" class="btnright" style="width:350%;" onkeypress="GLCodeValidation(event)">
				</div>	
			
			</div><br>
			
							
				<button type="button" class="btn btn-primary" id="button_update"
				style="margin-left: 75%" onclick="UpdateInstallment(event)">Update</button>
				
				<button type="button" class="btn btn-success" id="button_auth"
				onclick="AuthInstallment(event)">Authorize</button>
				
				<button type="button" class="btn btn-danger" id="button_reject"
				onclick="DeleteInstallment(event)">Delete</button>
		</div>
	</fieldset>
	<br>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-ka7Sk0Gln4gmtz2MlQnikT1wXgYsOg+OMhuP+IlRH9sENBO0LRn5q+8nbTov4+1p"
		crossorigin="anonymous"></script>
</body>

</html>