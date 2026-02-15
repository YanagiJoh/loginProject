package com.login.service;

import com.login.entity.User;
import com.login.entity.vo.MessageModel;
import com.login.mapper.UserMapper;
import com.login.util.GetSqlSession;
import com.login.util.StringUtil;
import org.apache.ibatis.session.SqlSession;

public class UserService {

    public MessageModel userLogin(String uname, String upwd) {

        MessageModel messageModel = new MessageModel();

        User u = new User();
        u.setUserName(uname);
        u.setUserPwd(upwd);
        messageModel.setObject(u);

        if(StringUtil.isEmpty(uname) || StringUtil.isEmpty(upwd)){

            messageModel.setCode(0);
            messageModel.setMsg("ユーザー名とパスワードを入力してください!");
            return messageModel;
            
        }

        SqlSession sqlSession = GetSqlSession.createSqlSession();
        UserMapper userMapper = sqlSession.getMapper(UserMapper.class);
        User user = userMapper.queryUserByName(uname);

        if(user == null){
            messageModel.setCode(0);
            messageModel.setMsg("ユーザー存在しない!");
            return messageModel;
        }

        if(!upwd.equals(user.getUserPwd())){
            messageModel.setCode(0);
            messageModel.setMsg("パスワードは正しくない!");
            return messageModel;
        }

        messageModel.setObject(user);

        return messageModel;
    }
}
