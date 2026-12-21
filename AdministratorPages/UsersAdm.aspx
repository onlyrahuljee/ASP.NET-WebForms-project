<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/AdministratorPages/MasterPageAdm.Master" CodeBehind="UsersAdm.aspx.cs" Inherits="FIlms.AdministratorPages.UsersAdm" %>

<%--<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
    <div>
    </div>--%>
<asp:Content ID="Head" runat="server" ContentPlaceHolderID="head">

</asp:Content>
<asp:Content ID="CPH1" runat="server" ContentPlaceHolderID="CPH1">
        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CellPadding="4" DataKeyNames="TypeUserID" DataSourceID="UserDataSource" ForeColor="#333333" GridLines="None">
            <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
            <Columns>
                <asp:CommandField ShowSelectButton="True" SelectText="Избери" />
                <asp:BoundField DataField="TypeUserID" HeaderText="Индетификатор на User" InsertVisible="False" ReadOnly="True" SortExpression="TypeUserID" />
                <asp:BoundField DataField="TypeUserName" HeaderText="Вид User" SortExpression="TypeUserName" />
            </Columns>
            <EditRowStyle BackColor="#999999" />
            <FooterStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
            <HeaderStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
            <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center" />
            <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
            <SelectedRowStyle BackColor="#E2DED6" Font-Bold="True" ForeColor="#333333" />
            <SortedAscendingCellStyle BackColor="#E9E7E2" />
            <SortedAscendingHeaderStyle BackColor="#506C8C" />
            <SortedDescendingCellStyle BackColor="#FFFDF8" />
            <SortedDescendingHeaderStyle BackColor="#6F8DAE" />
        </asp:GridView>
        <asp:SqlDataSource ID="UserDataSource" runat="server" ConnectionString="<%$ ConnectionStrings:filmsConnectionString %>" SelectCommand="SELECT * FROM [TypeUser]"></asp:SqlDataSource>
        <asp:ListView ID="ListView1" runat="server" DataSourceID="UsersDataS">
            <AlternatingItemTemplate>
                <li style="background-color: #FFF8DC;">Име:
                    <asp:Label ID="UserNameLabel" runat="server" Text='<%# Eval("UserName") %>' />
                    <br />
                    Фамилия:
                    <asp:Label ID="SurNameLabel" runat="server" Text='<%# Eval("SurName") %>' />
                    <br />
                    Вид потребител:
                    <asp:Label ID="TypeUserNameLabel" runat="server" Text='<%# Eval("TypeUserName") %>' />
                    <br />
                </li>
            </AlternatingItemTemplate>
            <EditItemTemplate>
                <li style="background-color: #008A8C;color: #FFFFFF;">Име:
                    <asp:TextBox ID="UserNameTextBox" runat="server" Text='<%# Bind("UserName") %>' />
                    <br />
                    Фамилия:
                    <asp:TextBox ID="SurNameTextBox" runat="server" Text='<%# Bind("SurName") %>' />
                    <br />
                    Вид потребител:
                    <asp:TextBox ID="TypeUserNameTextBox" runat="server" Text='<%# Bind("TypeUserName") %>' />
                    <br />
                    <asp:Button ID="UpdateButton" runat="server" CommandName="Update" Text="Update" />
                    <asp:Button ID="CancelButton" runat="server" CommandName="Cancel" Text="Cancel" />
                </li>
            </EditItemTemplate>
            <EmptyDataTemplate>
                Няма намерени данни.
            </EmptyDataTemplate>
            <InsertItemTemplate>
                <li style="">Име:
                    <asp:TextBox ID="UserNameTextBox" runat="server" Text='<%# Bind("UserName") %>' />
                    <br />
                    Фамилия:
                    <asp:TextBox ID="SurNameTextBox" runat="server" Text='<%# Bind("SurName") %>' />
                    <br />
                    Вид потребител:
                    <asp:TextBox ID="TypeUserNameTextBox" runat="server" Text='<%# Bind("TypeUserName") %>' />
                    <br />
                    <asp:Button ID="InsertButton" runat="server" CommandName="Insert" Text="Insert" />
                    <asp:Button ID="CancelButton" runat="server" CommandName="Cancel" Text="Clear" />
                </li>
            </InsertItemTemplate>
            <ItemSeparatorTemplate>
                <br />
            </ItemSeparatorTemplate>
            <ItemTemplate>
                <li style="background-color: #DCDCDC;color: #000000;">Име:
                    <asp:Label ID="UserNameLabel" runat="server" Text='<%# Eval("UserName") %>' />
                    <br />
                    Фамилия:
                    <asp:Label ID="SurNameLabel" runat="server" Text='<%# Eval("SurName") %>' />
                    <br />
                    Вид потребител:
                    <asp:Label ID="TypeUserNameLabel" runat="server" Text='<%# Eval("TypeUserName") %>' />
                    <br />
                </li>
            </ItemTemplate>
            <LayoutTemplate>
                <ul id="itemPlaceholderContainer" runat="server" style="font-family: Verdana, Arial, Helvetica, sans-serif;">
                    <li runat="server" id="itemPlaceholder" />
                </ul>
                <div style="text-align: center;background-color: #CCCCCC;font-family: Verdana, Arial, Helvetica, sans-serif;color: #000000;">
                    <asp:DataPager ID="DataPager1" runat="server">
                        <Fields>
                            <asp:NextPreviousPagerField ButtonType="Button" ShowFirstPageButton="True" ShowNextPageButton="False" ShowPreviousPageButton="False" />
                            <asp:NumericPagerField />
                            <asp:NextPreviousPagerField ButtonType="Button" ShowLastPageButton="True" ShowNextPageButton="False" ShowPreviousPageButton="False" />
                        </Fields>
                    </asp:DataPager>
                </div>
            </LayoutTemplate>
            <SelectedItemTemplate>
                <li style="background-color: #008A8C;font-weight: bold;color: #FFFFFF;">Име:
                    <asp:Label ID="UserNameLabel" runat="server" Text='<%# Eval("UserName") %>' />
                    <br />
                    Фамилия:
                    <asp:Label ID="SurNameLabel" runat="server" Text='<%# Eval("SurName") %>' />
                    <br />
                    Вид потребител:
                    <asp:Label ID="TypeUserNameLabel" runat="server" Text='<%# Eval("TypeUserName") %>' />
                    <br />
                </li>
            </SelectedItemTemplate>
        </asp:ListView>
        <asp:SqlDataSource ID="UsersDataS" runat="server" ConnectionString="<%$ ConnectionStrings:filmsConnectionString %>" DeleteCommand="DELETE FROM [Users] WHERE [UserID] = @UserID" InsertCommand="INSERT INTO [Users] ([UserName], [Password], [ConfirmPassword], [Question], [Answer], [Name], [SurName], [Sex], [BirthDay], [BirthMonth], [BorthYear], [TypeUserID]) VALUES (@UserName, @Password, @ConfirmPassword, @Question, @Answer, @Name, @SurName, @Sex, @BirthDay, @BirthMonth, @BorthYear, @TypeUserID)" SelectCommand="select Users.UserName,Users.SurName,TypeUser.TypeUserName
from Users
inner join UserRights on Users.UserID = UserRights.UserID
inner join TypeUser on UserRights.RightID = TypeUser.TypeUserID
where TypeUser.TypeUserID = @UserRightID" UpdateCommand="UPDATE [Users] SET [UserName] = @UserName, [Password] = @Password, [ConfirmPassword] = @ConfirmPassword, [Question] = @Question, [Answer] = @Answer, [Name] = @Name, [SurName] = @SurName, [Sex] = @Sex, [BirthDay] = @BirthDay, [BirthMonth] = @BirthMonth, [BorthYear] = @BorthYear, [TypeUserID] = @TypeUserID WHERE [UserID] = @UserID">
            <DeleteParameters>
                <asp:Parameter Name="UserID" Type="Int32" />
            </DeleteParameters>
            <InsertParameters>
                <asp:Parameter Name="UserName" Type="String" />
                <asp:Parameter Name="Password" Type="String" />
                <asp:Parameter Name="ConfirmPassword" Type="String" />
                <asp:Parameter Name="Question" Type="String" />
                <asp:Parameter Name="Answer" Type="String" />
                <asp:Parameter Name="Name" Type="String" />
                <asp:Parameter Name="SurName" Type="String" />
                <asp:Parameter Name="Sex" Type="Int32" />
                <asp:Parameter Name="BirthDay" Type="String" />
                <asp:Parameter Name="BirthMonth" Type="String" />
                <asp:Parameter Name="BorthYear" Type="String" />
                <asp:Parameter Name="TypeUserID" Type="Int32" />
            </InsertParameters>
            <SelectParameters>
                <asp:ControlParameter ControlID="GridView1" Name="UserRightID" PropertyName="SelectedValue" />
            </SelectParameters>
            <UpdateParameters>
                <asp:Parameter Name="UserName" Type="String" />
                <asp:Parameter Name="Password" Type="String" />
                <asp:Parameter Name="ConfirmPassword" Type="String" />
                <asp:Parameter Name="Question" Type="String" />
                <asp:Parameter Name="Answer" Type="String" />
                <asp:Parameter Name="Name" Type="String" />
                <asp:Parameter Name="SurName" Type="String" />
                <asp:Parameter Name="Sex" Type="Int32" />
                <asp:Parameter Name="BirthDay" Type="String" />
                <asp:Parameter Name="BirthMonth" Type="String" />
                <asp:Parameter Name="BorthYear" Type="String" />
                <asp:Parameter Name="TypeUserID" Type="Int32" />
                <asp:Parameter Name="UserID" Type="Int32" />
            </UpdateParameters>
        </asp:SqlDataSource>
    </asp:Content>
<%--    </form>
</body>
</html>--%>
