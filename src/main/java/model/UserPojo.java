package model;

import implementors.UserAuthentication;
import implementors.UserFunctionality;

public class UserPojo {

	private int userId;
	private String mailId;
	private String name;
	private String password;
	private String role;
	public int getUserId() {
		return userId;
	}
	public void setUserId(int userId) {
		this.userId = userId;
	}
	public String getMailId() {
		return mailId;
	}
	public void setMailId(String mailId) {
		this.mailId = mailId;
	}
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	public String getPassword() {
		return password;
	}
	public void setPassword(String password) {
		this.password = password;
	}
	public String getRole() {
		return role;
	}
	public void setRole(String role) {
		this.role = role;
	}	
	public boolean registerUser(UserPojo pojo) {
		return new UserAuthentication().signUp(pojo);
	}
	public boolean loginUser(UserPojo pojo) {
		return new UserAuthentication().login(pojo);
	}
	public int getUserId(String email) {
		return new UserAuthentication().getUserId(email);
	}
	
	public boolean activateUser(int userId, int adminId) {
		return new UserFunctionality().activateUser(userId, adminId);
		
	}
	
	public boolean deactivateUser(int userId, int adminId) {
		return new UserFunctionality().deactivateUser(userId, adminId);
	}
}
