package project.Common.Service;

import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.TimeUnit;
import com.google.gson.Gson;
import okhttp3.*;
import project.Common.Interface.BhbfcService;
import project.Utilities.ProjectUtils;

public class BhbfcServiceImp implements BhbfcService {
	Map<String, String> ResultMap = new HashMap<String, String>();

	@SuppressWarnings("unchecked")
	public Map<String, String> MakeApiCall(Map<String, String> apiparameter,String Url, String Authorization) {
		OkHttpClient client = new OkHttpClient().newBuilder().build();
		MediaType mediaType = MediaType.parse("application/json");
		RequestBody body = RequestBody.create(mediaType, new Gson().toJson(apiparameter));
		try {
			Request request = new Request.Builder().url(Url).method("POST", body)
					.addHeader("Content-Type", "application/json")
					.addHeader("Authorization", Authorization)
					.addHeader("cache-control", "no-cache").build();
			Response response = client.newCall(request).execute();
			String apiResponseData = response.body().string();
			ResultMap = ProjectUtils.JasonStringToHashMap(apiResponseData);
			response.body().close();
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			client.dispatcher().executorService().shutdown();
		}
		return ResultMap;
	}

	@SuppressWarnings("unchecked")
	public Map<String, String> GetRequestToken(Map<String, String> apiparameter,String Url) {

		OkHttpClient client = new OkHttpClient().newBuilder().build();
		MediaType mediaType = MediaType.parse("application/json");
		RequestBody body = RequestBody.create(mediaType, new Gson().toJson(apiparameter));
		try {
			Request request = new Request.Builder().url(Url).method("POST", body)
					.addHeader("Content-Type", "application/json")
					.addHeader("cache-control", "no-cache").build();
			Response response = client.newCall(request).execute();
			String apiResponseData = response.body().string();
			ResultMap = ProjectUtils.JasonStringToHashMap(apiResponseData);
			response.body().close();
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			client.dispatcher().executorService().shutdown();
		}
		return ResultMap;
	
	}

}
