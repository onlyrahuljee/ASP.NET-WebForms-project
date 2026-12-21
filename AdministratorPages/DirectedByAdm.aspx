<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/AdministratorPages/MasterPageAdm.Master" CodeBehind="DirectedByAdm.aspx.cs" Inherits="FIlms.AdministratorPages.DirectedByAdm" %>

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
        <asp:DetailsView ID="DetailsView1" runat="server" Height="50px" Width="125px" AllowPaging="True" AutoGenerateRows="False" CellPadding="4" DataKeyNames="DirectorID" DataSourceID="DirectorsDataS" ForeColor="#333333" GridLines="None">
            <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
            <CommandRowStyle BackColor="#E2DED6" Font-Bold="True" />
            <EditRowStyle BackColor="#999999" />
            <FieldHeaderStyle BackColor="#E9ECF1" Font-Bold="True" />
            <Fields>
                <asp:BoundField DataField="DirectorID" HeaderText=" Идентификатор на директор" InsertVisible="False" ReadOnly="True" SortExpression="DirectorID" />
                <asp:BoundField DataField="DirectorName" HeaderText="Имена" SortExpression="DirectorName" />
                <asp:BoundField DataField="BornData" HeaderText="Дата на раждане" SortExpression="BornData" />
                <asp:BoundField DataField="Sex" HeaderText="Пол" SortExpression="Sex" />
                <asp:CommandField CancelText="Отмени" DeleteText="Изтрий" EditText="Редактирай" InsertText="Вмъкни" NewText="Нов" SelectText="Избери" ShowDeleteButton="True" ShowEditButton="True" ShowInsertButton="True" UpdateText="Обнови" ButtonType="Button">
                <ControlStyle BackColor="#EAEAEA" BorderColor="#D8D8D8" BorderStyle="Solid" Font-Bold="True" />
                </asp:CommandField>
            </Fields>
            <FooterStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
            <HeaderStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
            <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center" />
            <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
        </asp:DetailsView>
        <asp:SqlDataSource ID="DirectorsDataS" runat="server" ConnectionString="<%$ ConnectionStrings:filmsConnectionString %>" DeleteCommand="DELETE FROM [DirectedBy] WHERE [DirectorID] = @DirectorID" InsertCommand="INSERT INTO [DirectedBy] ([DirectorName], [BornData], [Sex]) VALUES (@DirectorName, @BornData, @Sex)" SelectCommand="SELECT * FROM [DirectedBy]" UpdateCommand="UPDATE [DirectedBy] SET [DirectorName] = @DirectorName, [BornData] = @BornData, [Sex] = @Sex WHERE [DirectorID] = @DirectorID">
            <DeleteParameters>
                <asp:Parameter Name="DirectorID" Type="Int32" />
            </DeleteParameters>
            <InsertParameters>
                <asp:Parameter Name="DirectorName" Type="String" />
                <asp:Parameter Name="BornData" Type="String" />
                <asp:Parameter Name="Sex" Type="Int32" />
            </InsertParameters>
            <UpdateParameters>
                <asp:Parameter Name="DirectorName" Type="String" />
                <asp:Parameter Name="BornData" Type="String" />
                <asp:Parameter Name="Sex" Type="Int32" />
                <asp:Parameter Name="DirectorID" Type="Int32" />
            </UpdateParameters>
        </asp:SqlDataSource>
    </asp:Content>
<%--    </div>
    </form>
</body>
</html>--%>
