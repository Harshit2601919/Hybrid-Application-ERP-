package model;

import implementors.Customer;

public class CustomerPojo {
	private int customerId;
	private String name;
	private String email;
	private long phoneNumber;
	private String address;
	private int purchaseHistory;
	private int loyaltyPoints;

	public int getCustomerId() {
		return customerId;
	}
	public void setCustomerId(int customerId) {
		this.customerId = customerId;
	}
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	public String getEmail() {
		return email;
	}
	public void setEmail(String email) {
		this.email = email;
	}
	public long getPhoneNumber() {
		return phoneNumber;
	}
	public void setPhoneNumber(long phoneNumber) {
		this.phoneNumber = phoneNumber;
	}
	public String getAddress() {
		return address;
	}
	public void setAddress(String address) {
		this.address = address;
	}
	public int getPurchaseHistory() {
		return purchaseHistory;
	}
	public void setPurchaseHistory(int purchaseHistory) {
		this.purchaseHistory = purchaseHistory;
	}
	public int getLoyaltyPoints() {
		return loyaltyPoints;
	}
	public void setLoyaltyPoints(int loyaltyPoints) {
		this.loyaltyPoints = loyaltyPoints;
	}
	
	public void editCustomerDetails(CustomerPojo cp) {
		new Customer().editCustomerDetails(cp);
	}
	
	public CustomerPojo getCustomerDetails(CustomerPojo cp) {
		return new Customer().getCustomerDetails(cp);
	}
}
