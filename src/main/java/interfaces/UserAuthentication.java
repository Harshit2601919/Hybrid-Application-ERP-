package interfaces;

import model.UserPojo;

public interface UserAuthentication {
	boolean signUp(UserPojo pojo);
	boolean login(UserPojo pojo);
	int getUserId(String email);
}
