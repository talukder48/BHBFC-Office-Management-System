package project.validators;
/*Optimization Done*/

import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.Map;
import project.Common.Interface.ConvertMetaData;
import project.Common.Interface.DataSourceInf;
import project.Common.Interface.FetchData;
import project.Common.Service.ConvertMetaDataImp;
import project.Common.Service.DataSourceInfImp;
import project.Common.Service.FetchDataImp;

public class XmlDataFetch {
	Map<String, String> ResultMap = new HashMap<String, String>();
	ConvertMetaData ConvertMetaData=new ConvertMetaDataImp();
	FetchData  FetchDataImp=new FetchDataImp();
	DataSourceInf dataSourceInf=new DataSourceInfImp();
	public XmlDataFetch() {
		ResultMap.clear();
	}
	
	public Map<String, String> xmlLoanAccountData(Map DataMap) {
    LinkedHashMap<String, String> lhm  = new LinkedHashMap<String, String>(); 
	String sql = "select l.loc_code office_code,o.loc_desc office_name,l.loan_acc loan_acc,l.name1 borrower,\r\n" + 
			"l.loan_product,l.loan_type,l.sanc_amt,to_char(l.sanc_date,'DD/MM/RRRR') san_date from ln_account l join office_description o on\r\n" + 
			"(l.loc_code=o.loc_code)\r\n" + 
			"where l.db_type<>'DEF01'";
	
	lhm.putAll(FetchDataImp.FetchQueryData(sql));
	return lhm;
}
}
