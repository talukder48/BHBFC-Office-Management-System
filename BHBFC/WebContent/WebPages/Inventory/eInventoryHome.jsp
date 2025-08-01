<!-- ***************************************************************************
|*			Project Name: 	Inventory Management System						  *|
|*			Developer	: 	1. MD. Peyal Molla 	       		      			  *|
|*					   		2. Mosharraf Hossain Talukder					  *|
|*					   		3. Tanjila Rahman					  			  *|
|*					   		4. Aktaruzzaman Paramanik					  	  *|
|*					 		------------------------------					  *|
|*					      	ICT Department, HO BHBFC.						  *|
|*		                                         							  *|
|*																			  *|
*****************************************************************************-->
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ page session="true" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<link rel="shortcut icon" href="../../Media/bhbfc_icon.ico"> 
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<meta name="viewport" content="width=device-width, initial-scale=1">

<script src="https://code.jquery.com/jquery-1.12.4.js"></script>
<script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>
<title>Bangladesh House Building Finance Corporation</title>

<script type="text/javascript">


var operation="";
var DataMap="";
function SetValue2(key,value,itemsl){
	if(itemsl=='L'){
		var Node ='"'+ key+'"'+":"+'"'+value+'"';
	}
	else{
		var Node ='"'+ key+'"'+":"+'"'+value+'"'+",";
	}
	DataMap=DataMap+Node;
   }

	function xmlFinal(){
		DataMap="{"+DataMap+"}";
  }


function SetValue(key,value){
	var Node = key+"*"+value;
	if(DataMap!=""){
		DataMap=DataMap+"$"+Node;
	}
	else{
		DataMap="data="+Node;
	}
}
function clear(){
	DataMap="";
}
function fetchnotification() {
	var User_Id="<%=session.getAttribute("User_Id")%>";
	var branch_code = "<%= session.getAttribute("BranchCode")%>";	

    			clear();
    			SetValue2("BranchCode", branch_code,"N");
        		SetValue2("User_ID",User_Id,"N");
    			SetValue2("Class", "InventoryValidation","N");
    			SetValue2("Method", "fetchnotification","L");	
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
    						//alert(obj.SUCCESS);
    						document.getElementById("notification_distribution").innerHTML =obj.DISBURSE;
    						document.getElementById("notification_purchase").innerHTML =obj.PURCHASE;
    						document.getElementById("notification").innerHTML =Number(obj.PURCHASE)+Number(obj.DISBURSE);
    					}   						
    			});  

    }
function InitValues(){
	//Redirect();
	fetchnotification();
}
function LogOut()
{
	clear();
	SetValue("Class","LoginValidation");
	SetValue("Method","LogOut");
	var xhttp = new XMLHttpRequest();
	xhttp.onreadystatechange = function() {
		if (this.readyState == 4 && this.status == 200) {
			top.location = self.location.href = "../../";
		}
	};
	xhttp.open("POST", "HTTPValidator?" + DataMap, true);
	xhttp.send();
		
}
function Redirect(){
	var userRole = "<%= session.getAttribute("USER_ROLE")%>";
	if(userRole=="null"){
		top.location = self.location.href = "../../";
	}
	else if(userRole!="K"){
		LogOut();	
	}
}

</script>
<style>
.header {
    position: relative;
    font-family: sans-serif;
    font-size: 12px;
}

.header > img {
    width: 100%;
}


.rectangle {  
    background-color: #FAE5D3;
	overflow: auto;
	align: left;
	height: 80;
	width: 100%;
}
.topnav {
	overflow: hidden;
	background-color: #004d4d;
	overflow: auto;
	align: center;
	width: 100%;
}

.topnav a {
	float: left;
	color: #ffffff;
	text-align: center;
	padding: 14px 16px;
	text-decoration: none;
	font-size: 15px;
	width: 10%;
}

.topnav a:hover {
	background-color: #004d4d;
	color: white;
}

.topnav a.active {
	background-color: #004d4d;
	color: white;
}
.navbar a:hover, .dropdown:hover .dropbtn {
  background-color: #004d4d;
	color: coral;
	height: 40px;
}

.dropdown {
  float: left;
  overflow: hidden;
  
}

.dropdown .dropbtn {
  font-size: 16px;  
  border: none;
  outline: none;
  color: white;
  padding: 18px 16px;
  background-color: inherit;
  font-family: inherit;
}

.dropdown-content {
  display: none;
  position: absolute;
  background-color: #004d4d;
  min-width: 150px;
  z-index: 1;
}

.dropdown-content a {
  float: none;
  color: white;
  padding: 3px 4px;
  text-decoration: none;
  display: block;
  text-align: left;
  min-width: 220px;
}

.dropdown-content a:hover {
  background-color: #004d4d;
  height: 20px;
}

.dropdown:hover .dropdown-content {
  display: block;
}

.notification2 {
  background-color: #555;
  color: white;
  text-decoration: none;
  padding: 15px 26px;
  position: relative;
  display: inline-block;
  border-radius: 5px;

}
.notification {
  background-color: #555;
  color: white;
  text-decoration: none;
  padding: 15px 26px;
  position: relative;
  display: inline-block;
  border-radius: 5px;
  width:25px;
}

.notification:hover {
  background: red;
}

.notification .badge {
  position: absolute;
  top: -5px;
  right: -25px;
  padding: 5px 10px;
  border-radius: 50%;
  background: red;
  color: white;
}
.notification2 .badge {
  position: absolute;
  top: 0px;
  right: -5px;
  padding: 5px 10px;
  border-radius: 50%;
  background: red;
  color: white;
}
</style>
</head>
<body onload="InitValues()">
	<center>

<div class="header">
    <img src="../../Media/Header.png" alt=""/>
    
</div>
		 		 
		<div class="topnav" style="align: center">
			  <a class="active" href="eInventoryHome.jsp"><i class="fa fa-fw fa-home" ></i>Home</a> 	       		
			   
			
			
			<div class="dropdown">
				<button class="dropbtn">Parameter <i class="fa fa-caret-down"></i>
				</button>
				<div class="dropdown-content">
<!-- 					<a href="eProductEntry.jsp" target="contents_1"><i class="fa fa-user-plus" style="font-size: 15px"></i>Product Add Entry</a> -->
					<a href="eProductView.jsp" target="contents_1"><i class="fa fa-user-plus" style="font-size: 15px"></i>Product View</a>
								
				</div>
			</div>
			
			
<!-- 			<div class="dropdown">
				<button class="dropbtn">Product Entry <i class="fa fa-caret-down"></i>
				</button>
				<div class="dropdown-content">
				    <a href="ePurchaseEntry.jsp" target="contents_1"><i class="fa fa-user-plus" style="font-size: 15px"></i> Purchase Product</a>
					<a href="eDisburseEntry.jsp" target="contents_1"><i class="fa fa-user-plus" style="font-size: 15px"></i> Disburse Product</a>
					<a href="eDamagedProductEntry.jsp" target="contents_1"><i class="fa fa-user-plus" style="font-size: 15px"></i> Damaged Product</a>
				
				</div>
			</div> -->
			
			
			<div class="dropdown">
				<button class="dropbtn notification2">Authorization <i class="fa fa-caret-down"> </i> <span class="badge" id="notification"> 
				</button>
				<div class="dropdown-content ">
					<a href="eDistributionAuthorization.jsp" target="contents_1" class="notification"><i class="fa fa-user-plus" style="font-size: 15px;"></i> Authorize Product Disbursement <span class="badge" id="notification_distribution"></span></a>
					<a href="ePurchaseAuthorization.jsp" target="contents_1" class="notification"><i class="fa fa-user-plus" style="font-size: 15px"></i> Authorize Product Purchase <span class="badge" id="notification_purchase"></span></a>							
<!-- 					<a href="eDamageAuthorization.jsp" target="contents_1" class="notification"><i class="fa fa-user-plus" style="font-size: 15px"></i> Authorize Damage Product <span class="badge" id="notification_purchase"></span></a> -->
				</div>
			</div>
			
			<div class="dropdown">
				<button class="dropbtn">Report <i class="fa fa-caret-down"></i>
				</button>
				<div class="dropdown-content">
				
				    <a href="rPurchaseList.jsp" target="contents_1"><i class="fa fa-download" style="font-size: 15px"></i> Purchase List</a>
				    <a href="rDisburseList.jsp" target="contents_1"><i class="fa fa-download" style="font-size: 15px"></i> Disburse List</a>			
<!-- 				    <a href="eProductEntry.jsp" target="contents_1"><i class="fa fa-download" style="font-size: 15px"></i> Daily Task</a> -->					    
				    <a href="rStockRegister.jsp" target="contents_1"><i class="fa fa-download" style="font-size: 15px"></i> Stock Register</a>
				    <a href="rProductRegister.jsp" target="contents_1"><i class="fa fa-download" style="font-size: 15px"></i> Product Register</a>
		<!-- 		    <a href="eProductEntry.jsp" target="contents_1"><i class="fa fa-download" style="font-size: 15px"></i> Product Statement</a> -->
				   
				    			   
				</div>
			</div>
			
			
	<!-- 		<div class="dropdown">
				<button class="dropbtn"> eRegister <i class="fa fa-caret-down"></i>
				</button>
				<div class="dropdown-content">
					<a href="../ITSupport/NothiCreation.jsp" target="contents_1"><i class="fa fa-plus-circle" style="font-size: 15px"></i> M- Nothi Creation</a>	
					<a href="../ITSupport/NothiTracker.jsp" target="contents_1"><i class="fa fa-plus-circle" style="font-size: 15px"></i> M- Nothi Movement Register</a>
									
					<a href="../ITSupport/NothiWiseSummary.jsp" target="contents_1"><i class="fa fa-plus-circle" style="font-size: 15px"></i> M- Nothi  DashBoard</a>
					
					
					<hr style="width:100%;text-align:left;margin-left:0">	
					<a href="../ITSupport/RegisterCreation.jsp" target="contents_1"><i class="fa fa-plus-circle" style="font-size: 15px"></i> Register Creation</a>	
					<a href="../ITSupport/AddArticleToRegister.jsp" target="contents_1"><i class="fa fa-plus-circle" style="font-size: 15px"></i> Add Article in Register</a>
					<a href="../ITSupport/ViewRegisterList.jsp" target="contents_1"><i class="fa fa-plus-circle" style="font-size: 15px"></i> View Register</a>  		
					
					<hr style="width:100%;text-align:left;margin-left:0">	
				    <a href="../ITSupport/IssueTracker.jsp" target="contents_1"><i class="fa fa-plus-circle" style="font-size: 15px"></i> Issue Creation</a>
				</div>
			</div> -->
			
			
			<div class="dropdown">
				<button class="dropbtn"> Circular <i class="fa fa-caret-down"></i>
				</button>
				<div class="dropdown-content">
				    <a href="../HRM/OfficeOrder.jsp" target="contents_1"><i class="fa fa-user-plus" style="font-size: 15px"></i>Upload Office Order</a>
				    <a href="../HRM/DownloadOfficeOrder2.jsp" target="contents_1"><i class="fa fa-download" style="font-size: 15px"></i> View Office Order</a>
				</div>
				
				
			</div>
						
		  
													
		</div>
		<div>
			<iframe height="800px" width="89.4%" src="../Welcome.jsp" name="contents_1" frameBorder="0" style="border: 1px solid green;"> </iframe>
			<iframe height="800px" width="10%" src="../Aside.jsp" name="contents_2" style="border: 1px solid green;"></iframe>
		</div>
		
	</center>
	<footer>
	<div style="text-align: center;">
            <p>Copyright &#xA9; 2019.
              <strong>Design & Developed By ICT Department, <a href="http://www.bhbfc.gov.bd/" target="_blank">BHBFC.</a></strong>
              All Rights Reserved.</p>              
        </div>
    </footer>
    
</body>
</html>