<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/AdministratorPages/MasterPageAdm.Master" CodeBehind="TypeUserAdm.aspx.cs" Inherits="FIlms.AdministratorPages.TypeUserAdm" %>

<%--<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
    <div>--%>
<asp:Content ID="Head" runat="server" ContentPlaceHolderID="head">

</asp:Content>
<asp:Content ID="CPH1" runat="server" ContentPlaceHolderID="CPH1">
        <asp:DetailsView ID="DetailsView1" runat="server" Height="50px" Width="125px" AllowPaging="True" AutoGenerateRows="False" CellPadding="4" DataKeyNames="TypeUserID" DataSourceID="TypeUserDataS" ForeColor="#333333" GridLines="None">
            <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
            <CommandRowStyle BackColor="#E2DED6" Font-Bold="True" />
            <EditRowStyle BackColor="#999999" />
            <FieldHeaderStyle BackColor="#E9ECF1" Font-Bold="True" />
            <Fields>
                <asp:BoundField DataField="TypeUserID" HeaderText="индетификатор на &quot;User&quot;" InsertVisible="False" ReadOnly="True" SortExpression="TypeUserID" />
                <asp:BoundField DataField="TypeUserName" HeaderText="Вид &quot;User&quot;" SortExpression="TypeUserName" />
                
                <asp:CommandField ButtonType="Button" CancelText="Отмени" DeleteText="Изтрий" EditText="Редактирай" InsertText="Вмъкни" NewText="Нов" SelectText="Избери" ShowDeleteButton="True" ShowEditButton="True" ShowInsertButton="True" UpdateText="Обнови">
                <ControlStyle BackColor="#EAEAEA" BorderColor="#D8D8D8" BorderStyle="Solid" Font-Bold="True" />
                     <FooterStyle BorderStyle="Solid" />
                </asp:CommandField>
            </Fields>

            <FooterStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
            <HeaderStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
            <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center" />
            <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
        </asp:DetailsView>
        <asp:SqlDataSource ID="TypeUserDataS" runat="server" ConnectionString="<%$ ConnectionStrings:filmsConnectionString %>" DeleteCommand="DELETE FROM [TypeUser] WHERE [TypeUserID] = @TypeUserID" InsertCommand="INSERT INTO [TypeUser] ([TypeUserName]) VALUES (@TypeUserName)" SelectCommand="SELECT * FROM [TypeUser]" UpdateCommand="UPDATE [TypeUser] SET [TypeUserName] = @TypeUserName WHERE [TypeUserID] = @TypeUserID">
            <DeleteParameters>
                <asp:Parameter Name="TypeUserID" Type="Int32" />
            </DeleteParameters>
            <InsertParameters>
                <asp:Parameter Name="TypeUserName" Type="String" />
            </InsertParameters>
            <UpdateParameters>
                <asp:Parameter Name="TypeUserName" Type="String" />
                <asp:Parameter Name="TypeUserID" Type="Int32" />
            </UpdateParameters>
        </asp:SqlDataSource>
    </asp:Content>
<%--    </div>
    </form>
</body>
</html>--%>
