package project.Common.Service;

import java.io.File;
import java.io.FileReader;
import java.util.Properties;

import org.springframework.util.ResourceUtils;

import project.Common.Interface.ServiceProperties;
import project.Common.Model.ServiceUrl;

public class ServicePropertiesImp implements ServiceProperties{

	@Override
	public ServiceUrl GetAPIproperties() {
		ServiceUrl serverproperties = null;
		 try {
			File file = new File( ResourceUtils.getFile("classpath:"+"apiProperties.properties").getAbsolutePath());
			FileReader fileReader = new FileReader(file);
			Properties properties=new Properties();  
			properties.load(fileReader);			
			serverproperties =new ServiceUrl(properties.getProperty("userId"),properties.getProperty("password"),properties.getProperty("tokenUrl"));			
			serverproperties.setBulkPayslipUrl(properties.getProperty("bulkPayslipUrl"));
			serverproperties.setSinglePayslipUrl(properties.getProperty("singlePayslipUrl"));
			serverproperties.setIncentiveSMSUrl(properties.getProperty("incentiveSMSUrl"));
			serverproperties.setSingleLoanStmtMailUrl(properties.getProperty("singleLoanStmtMailUrl"));
			serverproperties.setPensionSMSUrl(properties.getProperty("pensionSMSUrl"));
			serverproperties.setSalarySMSUrl(properties.getProperty("salarySMSUrl"));
			serverproperties.setTextMailUrl(properties.getProperty("textMailUrl"));
			serverproperties.setTextSMSUrl(properties.getProperty("textSMSUrl"));									
		} catch (Exception e1) {
			e1.printStackTrace();
		}
		 return serverproperties; 
	}

}
