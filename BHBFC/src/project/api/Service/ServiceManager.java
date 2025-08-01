package project.api.Service;

import java.util.HashMap;
import java.util.Map;
import project.Common.Interface.BhbfcService;
import project.Common.Interface.ServiceProperties;
import project.Common.Model.ServiceUrl;
import project.Common.Service.BhbfcServiceImp;
import project.Common.Service.ServicePropertiesImp;

public class ServiceManager {
	ServiceProperties servicePropertiesImp=new ServicePropertiesImp();
	BhbfcService bhbfcService=new BhbfcServiceImp();	
	public  Map<String, String> sendsms(String csmsid,String msisdn, String sms_string) {		
		ServiceUrl ServiceUrl =servicePropertiesImp.GetAPIproperties();
		Map<String, String> TokenRequest = new HashMap<String, String>();
		Map<String, String> DataRequest = new HashMap<String, String>();
		Map<String, String> ResponseMap = new HashMap<String, String>();		
		TokenRequest.put("email", ServiceUrl.getUserId());
		TokenRequest.put("password", ServiceUrl.getPassword());
		ResponseMap=bhbfcService.GetRequestToken(TokenRequest, ServiceUrl.getTokenUrl());			
		DataRequest.put("csmsid", csmsid);
		DataRequest.put("msisdn", msisdn);
		DataRequest.put("smsContents",sms_string);				
		ResponseMap=bhbfcService.MakeApiCall(DataRequest, ServiceUrl.getTextSMSUrl(),"Bearer "+ResponseMap.get("accessToken").toString());									
		return ResponseMap;			
	}
	
	public  Map<String, String> sendemail(String emailID,String emailSubject, String emailBody,String referrence) {		
		ServiceUrl ServiceUrl =servicePropertiesImp.GetAPIproperties();
		Map<String, String> TokenRequest = new HashMap<String, String>();
		Map<String, String> DataRequest = new HashMap<String, String>();
		Map<String, String> ResponseMap = new HashMap<String, String>();		
		TokenRequest.put("email", ServiceUrl.getUserId());
		TokenRequest.put("password", ServiceUrl.getPassword());
		ResponseMap=bhbfcService.GetRequestToken(TokenRequest, ServiceUrl.getTokenUrl());			
		DataRequest.put("emailId", emailID);
		DataRequest.put("mailSubject", emailSubject);
		DataRequest.put("mailBody",emailBody);	
		DataRequest.put("referrence",referrence);	
		ResponseMap=bhbfcService.MakeApiCall(DataRequest, ServiceUrl.getTextMailUrl(),"Bearer "+ResponseMap.get("accessToken").toString());									
		return ResponseMap;			
	}
		
}
