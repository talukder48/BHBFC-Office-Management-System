package project.api.Service;

import java.io.IOException;
import java.util.Map;
import java.util.concurrent.TimeUnit;

import com.google.gson.Gson;
import okhttp3.MediaType;
import okhttp3.OkHttpClient;
import okhttp3.Request;
import okhttp3.RequestBody;
import okhttp3.Response;
import project.Utilities.ApplicationLog;

public class RestAPIClient {
	private String apilink = null;
	public  RestAPIClient(String apilink) {this.apilink = apilink;}
	public  String getApilink() { return apilink;}
	public void setApilink(String apilink) {this.apilink = apilink;}

	public String PushDataToSBL(Map<String, String> apiparameter) {
		String apiResponseData = null;
		OkHttpClient client = new OkHttpClient().newBuilder().connectTimeout(60, TimeUnit.SECONDS).readTimeout(60, TimeUnit.SECONDS).writeTimeout(60, TimeUnit.SECONDS).build();
		System.out.println(apiparameter.toString());
		MediaType mediaType = MediaType.parse("application/json");
		RequestBody body = RequestBody.create(mediaType, new Gson().toJson(apiparameter));
		Request request = new Request.Builder().url(getApilink()).method("POST", body).addHeader("Content-Type", "application/json").addHeader("cache-control", "no-cache").build();
		try {
			Response response = client.newCall(request).execute();
			apiResponseData = response.body().string();
			
			response.body().close();

		} catch (Exception e) {
			e.printStackTrace();
			return "{StatusCode=201, StatusMsg=Syatem Error!}";
		} finally {
			client.dispatcher().executorService().shutdown();
		}
		return apiResponseData;
	}
	public String APICalltoBank(Map<String, String> apiparameter) {
		String apiResponseData = null;
		OkHttpClient client = new OkHttpClient().newBuilder().connectTimeout(60, TimeUnit.SECONDS).readTimeout(60, TimeUnit.SECONDS).writeTimeout(60, TimeUnit.SECONDS).build();
		System.out.println(apiparameter.toString());
		MediaType mediaType = MediaType.parse("application/json");
		RequestBody body = RequestBody.create(mediaType, new Gson().toJson(apiparameter));
		Request request = new Request.Builder().url(getApilink()).method("POST", body).addHeader("Content-Type", "application/json").addHeader("cache-control", "no-cache").build();
		try {
			Response response = client.newCall(request).execute();
			apiResponseData = response.body().string();
			
			response.body().close();

		} catch (Exception e) {
			e.printStackTrace();
			return "{StatusCode=201, StatusMsg=Syatem Error!}";
		} finally {
			client.dispatcher().executorService().shutdown();
		}
		return apiResponseData;
	}
	
	public String APICalltoJanata(String ApiKey, String CompanyID,String JBLToken,String Call, Map<String, String> apiparameter) {
		String apiResponseData = null;
		Request request=null;
		OkHttpClient client = new OkHttpClient().newBuilder().connectTimeout(60, TimeUnit.SECONDS).readTimeout(60, TimeUnit.SECONDS).writeTimeout(60, TimeUnit.SECONDS).build();
		System.out.println(apiparameter.toString());
		MediaType mediaType = MediaType.parse("application/json");
		RequestBody body = RequestBody.create(mediaType, new Gson().toJson(apiparameter));								
		try {
			if(Call.equals("TOKEN")) {
				 request = new Request.Builder().url(getApilink()).method("GET", null)
						.addHeader("Content-Type", "application/json; charset=utf-8")
						.addHeader("ApiKey", ApiKey)
						.addHeader("CompanyID", CompanyID)
						.addHeader("cache-control", "no-cache").build();
			}
			else {
				 request = new Request.Builder().url(getApilink()).method("POST", body)
							.addHeader("Content-Type", "application/json; charset=utf-8")
							.addHeader("ApiKey", ApiKey)
							.addHeader("CompanyID", CompanyID)
							.addHeader("JBLToken", JBLToken)
							.addHeader("cache-control", "no-cache").build();
			}
			Response response = client.newCall(request).execute();
			apiResponseData = response.body().string();			
			response.body().close();

		} catch (Exception e) {
			e.printStackTrace();
			return "{StatusCode=201, StatusMsg=Syatem Error!}";
		} finally {
			client.dispatcher().executorService().shutdown();
		}
		return apiResponseData;
	}
	
	public String APICalltoIBBL(String Authorization, Map<String, String> apiparameter) {
		String apiResponseData = null;
		Request request=null;
		OkHttpClient client =null;				
		try {
			 client = new OkHttpClient().newBuilder().connectTimeout(60, TimeUnit.SECONDS).readTimeout(60, TimeUnit.SECONDS).writeTimeout(60, TimeUnit.SECONDS).build();
			MediaType mediaType = MediaType.parse("application/json");
			RequestBody body = RequestBody.create(mediaType, new Gson().toJson(apiparameter));		
			request = new Request.Builder().url(getApilink()).method("POST", body)
				.addHeader("Content-Type", "application/json")
				.addHeader("clientCode", "HBFC")
				.addHeader("Authorization", Authorization)
				.addHeader("cache-control", "no-cache").build();
			
			Response response = client.newCall(request).execute();
			apiResponseData = response.body().string();			
			response.body().close();

		} catch (Exception e) {
			e.printStackTrace();
			return "{StatusCode=201, StatusMsg=Syatem Error!}";
		}
		
		
		
		
		finally {
			client.dispatcher().executorService().shutdown();
		}
		return apiResponseData;
	}
	

}
