<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/AdministratorPages/MasterPageAdm.Master" CodeBehind="SexAdm.aspx.cs" Inherits="FIlms.AdministratorPages.SexAdm" %>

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
        <asp:DetailsView ID="DetailsView1" runat="server" Height="50px" Width="125px" AllowPaging="True" AutoGenerateRows="False" CellPadding="4" DataKeyNames="SexID" DataSourceID="SexDataS" ForeColor="#333333" GridLines="None">
            <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
            <CommandRowStyle BackColor="#E2DED6" Font-Bold="True" />
            <EditRowStyle BackColor="#999999" />
            <FieldHeaderStyle BackColor="#E9ECF1" Font-Bold="True" />
            <Fields>
                <asp:BoundField DataField="SexID" HeaderText="Индетификатор на пол" InsertVisible="False" ReadOnly="True" SortExpression="SexID" />
                <asp:BoundField DataField="SexCode" HeaderText="Код на пол" SortExpression="SexCode" />
                <asp:BoundField DataField="SexName" HeaderText="Мъж/жена" SortExpression="SexName" />
                <asp:CommandField ButtonType="Button" CancelText="Отмени" DeleteText="Изтрий" EditText="Редактирай" InsertText="Добави" NewText="Нов" SelectText="Избери" ShowDeleteButton="True" ShowEditButton="True" ShowInsertButton="True" UpdateText="Обнови">
                    <ControlStyle BackColor="#EAEAEA" BorderColor="#D8D8D8" BorderStyle="Solid" Font-Bold="True" />
                <FooterStyle BorderStyle="Solid" />
                </asp:CommandField>
            </Fields>
            <FooterStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
            <HeaderStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
            <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center" />
            <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
        </asp:DetailsView>
        <asp:SqlDataSource ID="SexDataS" runat="server" ConnectionString="<%$ ConnectionStrings:filmsConnectionString %>" DeleteCommand="DELETE FROM [Sex] WHERE [SexID] = @SexID" InsertCommand="INSERT INTO [Sex] ([SexCode], [SexName]) VALUES (@SexCode, @SexName)" SelectCommand="SELECT * FROM [Sex]" UpdateCommand="UPDATE [Sex] SET [SexCode] = @SexCode, [SexName] = @SexName WHERE [SexID] = @SexID">
            <DeleteParameters>
                <asp:Parameter Name="SexID" Type="Int32" />
            </DeleteParameters>
            <InsertParameters>
                <asp:Parameter Name="SexCode" Type="Int32" />
                <asp:Parameter Name="SexName" Type="String" />
            </InsertParameters>
            <UpdateParameters>
                <asp:Parameter Name="SexCode" Type="Int32" />
                <asp:Parameter Name="SexName" Type="String" />
                <asp:Parameter Name="SexID" Type="Int32" />
            </UpdateParameters>
        </asp:SqlDataSource>
    </asp:Content>
<%--    </div>
    </form>
</body>
</html>--%>
