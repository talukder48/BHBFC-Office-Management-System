<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>
<%@ page session="true"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
 <meta name="viewport" content="width=device-width, initial-scale=1">
<link rel="stylesheet" href="//code.jquery.com/ui/1.12.1/themes/base/jquery-ui.css">
<link rel="stylesheet" href="/resources/demos/style.css">
<script src="https://code.jquery.com/jquery-1.12.4.js"></script>
<script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>




  <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/css/bootstrap.min.css">
  <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.6.3/jquery.min.js"></script>
  <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/js/bootstrap.min.js"></script>


</head>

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


function initValues(){	
	LoadData();
}

function LoadData(){
	var UserID= "<%=session.getAttribute("User_Id")%>";
	var branch_code = "<%= session.getAttribute("BranchCode")%>";		
	clear();				
	SetValue("OfficeCode", branch_code,"N");
	SetValue("Class","LmsEntryValidation","N");
	SetValue("Method","FetchHODashBoard","L");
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
			document.getElementById("Header").innerHTML=" Performance Summary of: BHBFC";
			document.getElementById("TargetDescription").innerHTML="Fin Year: 2022-2023";
			document.getElementById("ZonalOffice").innerHTML=" 22, Purana Paltan, Dhaka";
			
			
			document.getElementById("SanctionTarget").innerHTML=obj.TARGET_LOAN_SANC;
			document.getElementById("SanctionAcheiv").innerHTML=obj.ACHIVE_LOAN_SANC;
			document.getElementById("SanctionAcheivPct").innerHTML=parseFloat(obj.ACHIVE_LOAN_SANC/obj.TARGET_LOAN_SANC*100).toFixed(2);
			
			document.getElementById("DisburseTarget").innerHTML=obj.TARGET_LOAN_DISB;
			document.getElementById("DisburseAcheiv").innerHTML=obj.ACHIVE_LOAN_DISB;
			document.getElementById("DisburseAcheivPct").innerHTML=parseFloat(obj.ACHIVE_LOAN_DISB/obj.TARGET_LOAN_DISB*100).toFixed(2);
			
			document.getElementById("UcRecoveryTarget").innerHTML=obj.TARGET_UC;
			document.getElementById("UcRecoveryAcheiv").innerHTML=obj.UC_RECOVERY;
			document.getElementById("UcRecoveryAcheivPct").innerHTML=parseFloat(obj.UC_RECOVERY/obj.TARGET_UC*100).toFixed(2);
						
			document.getElementById("CLRecoveryTarget").innerHTML=obj.TARGET_CL;
			document.getElementById("CLRecoveryAcheiv").innerHTML=obj.CL_RECOVERY;
			document.getElementById("CLRecoveryAcheivPct").innerHTML=parseFloat(obj.CL_RECOVERY/obj.TARGET_CL*100).toFixed(2);
			
			document.getElementById("RecoveryTarget").innerHTML=obj.TARGET_RECOVERY;
			document.getElementById("RecoveryAcheiv").innerHTML=obj.ACHIVE_RECOVERY;
			document.getElementById("RecoveryAcheivPct").innerHTML=parseFloat(obj.ACHIVE_RECOVERY/obj.TARGET_RECOVERY*100).toFixed(2);
			
		}		
 });	 			
}




</script>
<style>

table, th, td {
	border: .5px solid;
}

body {
  font-family: "Times New Roman", Times, serif;
}
</style>


</head>
<body onload="initValues()">
	
	
	<div class="container">
<center> <h2 id="Header"></h2>

 <h6 id="TargetDescription"></h6>
 <p id="ZonalOffice">
  <hr style="width:100%;text-align:left;margin-left:0">
  
  
  <table class="table">
    <thead>
      <tr class="warning">
        <th>Index</th>
        <th>Sanction</th>
        <th>Disburse</th>
        <th>Recovery(UC)</th>
        <th>Recovery(CL)</th>
        <th>Recovery(Total)</th>
      </tr>
    </thead>
    <tbody>
      <tr class="danger">
        <td>Target</td>
        <td><p id="SanctionTarget"></td>
        <td><p id="DisburseTarget"></td>
        <td><p id="UcRecoveryTarget"></td>
        <td><p id="CLRecoveryTarget"></td>
        <td><p id="RecoveryTarget"></td>
      </tr>      
      <tr class="success">
        <td>Achievement</td>
        <td><p id="SanctionAcheiv"></td>
        <td><p id="DisburseAcheiv"></td>
        <td><p id="UcRecoveryAcheiv"></td>
        <td><p id="CLRecoveryAcheiv"></td>
        <td><p id="RecoveryAcheiv"></td>
      </tr>
     
      <tr class="info">
         <td>Achievement(%)</td>
        <td><p id="SanctionAcheivPct"></td>
        <td><p id="DisburseAcheivPct"></td>
        <td><p id="UcRecoveryAcheivPct"></td>
        <td><p id="CLRecoveryAcheivPct"></td>
        <td><p id="RecoveryAcheivPct"></td>
      </tr>
     
    </tbody>
  </table>
  </center>	
</div>
	

</body>
</html>