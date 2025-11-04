<%@ Page Language="VB" AutoEventWireup="True" CodeFile="Login.aspx.vb" Inherits="_Default" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Login</title>
    <link href="Login.css" rel="stylesheet" type="text/css" />
</head>
<body>
    <div class="box">
        <div class="container">
            <div class="text">Login</div>
               <form runat="server">
                <div class="content">
                    <asp:TextBox ID="Txtname" placeholder="Username" runat="server" required></asp:TextBox>
                </div>
                <div class="content">
                     <asp:TextBox ID="Txtpass" placeholder="Password" runat="server" required></asp:TextBox>
                </div>
                <asp:Button ID="submit" runat="server" Text="Submit" />
                <div class="text">Create New Account. &nbsp<a href="Registration.aspx">Registration Here</a></div>
                </form>
        </div>
    </div>
</body>
</html>
