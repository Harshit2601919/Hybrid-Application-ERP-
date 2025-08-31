package interfaces;

import model.CustomerPojo;

public interface Customer {
	void editCustomerDetails(CustomerPojo cp);
	CustomerPojo getCustomerDetails(CustomerPojo cp);
}
