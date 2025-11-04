<%@ Page Language="VB" AutoEventWireup="false" CodeFile="Registration.aspx.vb" Inherits="Registration" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>The Sneaker Store</title>
    <link href="Registration.css" rel="stylesheet" type="text/css" />
</head>
<body>
     <div class ="box">
        <div class ="content">
            <div class="Text"> Registration </div>
                 <form  runat="server">
                        <div class ="field">
                            <asp:TextBox ID="Txtemail" placeholder="Email ID" runat="server"  required></asp:TextBox>
                        </div>
                        <div class="field">
                              <asp:TextBox ID="Txtuser" placeholder="Username" runat="server"   required></asp:TextBox>
                        </div>
                        <div class="field">
                              <asp:TextBox ID="Txtpass" placeholder="Password" runat="server"  required></asp:TextBox>
                        </div>
                        <div class="field">
                               <asp:TextBox ID="Txtconfirm" placeholder="Confirm Password" runat="server"  required></asp:TextBox>
                        </div>
                 <asp:Button ID="btnsub" runat="server" Text="Register" 
                            PostBackUrl="~/Registration.aspx"/>
             
                </form>
         </div>
     </div>
</body>

</html>
