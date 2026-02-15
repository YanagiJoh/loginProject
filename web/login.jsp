<%--
  Created by IntelliJ IDEA.
  User: 楊　盛
  Date: 2026/02/07
  Time: 18:10
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>ユーザーログイン</title>
</head>
<body>
<div style="text-align: center">
    <form action="login" method="post" id="loginForm">
        名前：<input type="text" name="uname" id="uname" value="${messageModel.object.userName}"><br>
        パスワード：<input type="password" name="upwd" id="upwd" value="${messageModel.object.userPwd}"><br>
        <span id="msg" style="font-size: 12px;color: red">${messageModel.msg}</span><br>
        <button type="button" id="loginBtn">ログイン</button>
        <button type="button">登録</button>
    </form>
</div>
</body>
<script type="text/javascript" src="js/jquery-4.0.0.js"></script>
<script type="text/javascript">

    $("#loginBtn").click(function () {
        var uname = $("#uname").val();
        var upwd = $("#upwd").val();

        if(isEmpty(uname)){
            $("#msg").html("ユーザー名を入力してください!");
            return;
        }
        if(isEmpty(upwd)){
            $("#msg").html("パスワードを入力してください!");
            return;
        }

        $("#loginForm").submit();

    });

    function isEmpty(str) {
        if (str == null || str.trim() == "") {
            return true;
        }
        return false;
    }

</script>
</html>
