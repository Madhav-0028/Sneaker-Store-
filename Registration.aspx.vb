Imports System.Data.SqlClient
Imports System.Data
Partial Class Registration
    Inherits System.Web.UI.Page

    Dim cn As New SqlConnection("Data Source=.\SQLEXPRESS;AttachDbFilename=D:\Asp.net\Sneaker Store\App_Data\Sneaker.mdf;Integrated Security=True;User Instance=True")
    Dim qry As String
    Dim cmd As New SqlCommand
    Dim dr As SqlDataAdapter

    Sub clear()
        Txtemail.Text = ""
        Txtuser.Text = ""
        Txtpass.Text = ""
        Txtconfirm.Text = ""
    End Sub


    Protected Sub btnsub_Click(sender As Object, e As System.EventArgs) Handles btnsub.Click
        cn.Open()
        qry = "insert into Tbl_user values('" & Txtuser.Text & "','" & Txtemail.Text & "','" & Txtpass.Text & "','" & Txtconfirm.Text & "',0)"
        cmd = New SqlCommand(qry, cn)
        cmd.ExecuteNonQuery()
        cn.Close()
        clear()
        Response.Redirect("Login.aspx")
    End Sub
End Class
