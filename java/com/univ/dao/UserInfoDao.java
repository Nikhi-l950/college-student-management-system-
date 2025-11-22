package com.univ.dao;

import com.univ.pojo.UserInfo;

public interface UserInfoDao {

	boolean addNewUSer(UserInfo u);
	boolean checkUserCredential(UserInfo u);
}
