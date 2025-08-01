package project.query.utils;

import java.util.HashMap;
import java.util.Map;

import project.Common.Service.FetchDataImp;

public class QueryData {
	Map<String, String> ResultMap = new HashMap<String, String>();
	FetchDataImp fetchQueryData = new FetchDataImp();
	public QueryData() {
		ResultMap.clear();
	}
	public String GetProductNature(String branch,String loanAC)  {
		String Nature=fetchQueryData.FetchQueryData("select pkg_cfs.fn_get_finance('" + branch + "','" + loanAC + "')Financing from dual").get("FINANCING");
		return Nature;
	}
	public Map<String, String> GetCurrentFinYearDate()  {
		ResultMap=fetchQueryData.FetchQueryData("select to_char(k.start_date)start_date,to_char(k.end_date)end_date from as_finyear k where k.activatation='Y'");
		return ResultMap;
	}
	
	
	
	
}
