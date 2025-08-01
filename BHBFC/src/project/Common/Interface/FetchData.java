package project.Common.Interface;
import java.util.LinkedList;
import java.util.Map;
public interface FetchData {
	 Map<String, String>FetchQueryData(String Query);
	 LinkedList<Map> FetchQueryDataBulk(String Query);
}
