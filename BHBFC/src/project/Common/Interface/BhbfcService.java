package project.Common.Interface;

import java.util.Map;

public interface BhbfcService {
	Map<String, String>GetRequestToken(Map<String, String> apiparameter,String Url);
	Map<String, String>MakeApiCall(Map<String, String> apiparameter,String Url, String Authorization);
}
