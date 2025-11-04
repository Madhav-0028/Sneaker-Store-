Imports System.Data.SqlClient
Imports System.Data

Partial Class _Default
    Inherits System.Web.UI.Page

    Dim cn As New SqlConnection("Data Source=.\SQLEXPRESS;AttachDbFilename=D:\Asp.net\Sneaker Store\App_Data\Sneaker.mdf;Integrated Security=True;User Instance=True")
    Dim cmd As New SqlCommand
    Dim qry As String
    Dim dr As SqlDataReader
    Dim status As Integer


    Sub clear()
        Txtname.Text = ""
        Txtpass.Text = ""
    End Sub
   
    Protected Sub submit_Click(sender As Object, e As System.EventArgs) Handles submit.Click
        cn.Open()
        qry = "select * from Tbl_user where user_name='" & Txtname.Text & "' and user_pass='" & Txtpass.Text & "'"
        cmd = New SqlCommand(qry, cn)
        dr = cmd.ExecuteReader()
        If dr.HasRows Then
            dr.Read()
            status = dr("user_status")
            If status = 0 Then
                Session("username") = dr("user_name")
                Response.Redirect("User/User.aspx")
            Else
                Session("adminusername") = dr("user_name")
                Response.Redirect("Admin/Admin.aspx")
            End If
        Else
            MsgBox("Username or Password Invalid !!")
        End If
        cn.Close()
        clear()

    End Sub
End Class
