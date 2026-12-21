<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/AdministratorPages/MasterPageAdm.Master"  CodeBehind="ActorsAdm.aspx.cs" Inherits="FIlms.AdministratorPages.ActorsAdm" %>

<%--<!DOCTYPE html>--%>

<%--<html xmlns="http://www.w3.org/1999/xhtml">--%>
<%--<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">--%>
    <%--<div>--%>
<asp:Content ID="Head" runat="server" ContentPlaceHolderID="head">

</asp:Content>
<asp:Content ID="CPH1" runat="server" ContentPlaceHolderID="CPH1">
        <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AutoGenerateColumns="False" CellPadding="4" DataKeyNames="SexID" DataSourceID="SexDataSource" ForeColor="#333333" GridLines="None">
            <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
            <Columns>
                <asp:CommandField ButtonType="Button" SelectText="Избери" ShowSelectButton="True" />
                <asp:BoundField DataField="SexID" HeaderText="Идентификатор на пол" InsertVisible="False" ReadOnly="True" SortExpression="SexID" />
                <asp:BoundField DataField="SexCode" HeaderText="Код на пол" SortExpression="SexCode" />
                <asp:BoundField DataField="SexName" HeaderText="Наименование" SortExpression="SexName" />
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
        <asp:SqlDataSource ID="SexDataSource" runat="server" ConnectionString="<%$ ConnectionStrings:filmsConnectionString %>" DeleteCommand="DELETE FROM [Sex] WHERE [SexID] = @SexID" InsertCommand="INSERT INTO [Sex] ([SexCode], [SexName]) VALUES (@SexCode, @SexName)" SelectCommand="SELECT * FROM [Sex]" UpdateCommand="UPDATE [Sex] SET [SexCode] = @SexCode, [SexName] = @SexName WHERE [SexID] = @SexID">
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
        <asp:ListView ID="ListView1" runat="server" DataKeyNames="ActorID" DataSourceID="ActorsDataS" InsertItemPosition="LastItem">
            <AlternatingItemTemplate>
                <tr style="background-color:#FFF8DC;">
                    <td>
                        <asp:Button ID="DeleteButton" runat="server" CommandName="Delete" Text="Delete" />
                        <asp:Button ID="EditButton" runat="server" CommandName="Edit" Text="Edit" />
                    </td>
                    <td>
                        <asp:Label ID="ActorIDLabel" runat="server" Text='<%# Eval("ActorID") %>' />
                    </td>
                    <td>
                        <asp:Label ID="ActorNamesLabel" runat="server" Text='<%# Eval("ActorNames") %>' />
                    </td>
                    <td>
                        <asp:Label ID="BornDataLabel" runat="server" Text='<%# Eval("BornData") %>' />
                    </td>
                    <td>
                        <asp:Label ID="SexLabel" runat="server" Text='<%# Eval("Sex") %>' />
                    </td>
                </tr>
            </AlternatingItemTemplate>
            <EditItemTemplate>
                <tr style="background-color:#008A8C;color: #FFFFFF;">
                    <td>
                        <asp:Button ID="UpdateButton" runat="server" CommandName="Update" Text="Update" />
                        <asp:Button ID="CancelButton" runat="server" CommandName="Cancel" Text="Cancel" />
                    </td>
                    <td>
                        <asp:Label ID="ActorIDLabel1" runat="server" Text='<%# Eval("ActorID") %>' />
                    </td>
                    <td>
                        <asp:TextBox ID="ActorNamesTextBox" runat="server" Text='<%# Bind("ActorNames") %>' />
                    </td>
                    <td>
                        <asp:TextBox ID="BornDataTextBox" runat="server" Text='<%# Bind("BornData") %>' />
                    </td>
                    <td>
                        <asp:TextBox ID="SexTextBox" runat="server" Text='<%# Bind("Sex") %>' />
                    </td>
                </tr>
            </EditItemTemplate>
            <EmptyDataTemplate>
                <table runat="server" style="background-color: #FFFFFF;border-collapse: collapse;border-color: #999999;border-style:none;border-width:1px;">
                    <tr>
                        <td>No data was returned.</td>
                    </tr>
                </table>
            </EmptyDataTemplate>
            <InsertItemTemplate>
                <tr style="">
                    <td>
                        <asp:Button ID="InsertButton" runat="server" CommandName="Insert" Text="Insert" />
                        <asp:Button ID="CancelButton" runat="server" CommandName="Cancel" Text="Clear" />
                    </td>
                    <td>&nbsp;</td>
                    <td>
                        <asp:TextBox ID="ActorNamesTextBox" runat="server" Text='<%# Bind("ActorNames") %>' />
                    </td>
                    <td>
                        <asp:TextBox ID="BornDataTextBox" runat="server" Text='<%# Bind("BornData") %>' />
                    </td>
                    <td>
                        <asp:TextBox ID="SexTextBox" runat="server" Text='<%# Bind("Sex") %>' />
                    </td>
                </tr>
            </InsertItemTemplate>
            <ItemTemplate>
                <tr style="background-color:#DCDCDC;color: #000000;">
                    <td>
                        <asp:Button ID="DeleteButton" runat="server" CommandName="Delete" Text="Delete" />
                        <asp:Button ID="EditButton" runat="server" CommandName="Edit" Text="Edit" />
                    </td>
                    <td>
                        <asp:Label ID="ActorIDLabel" runat="server" Text='<%# Eval("ActorID") %>' />
                    </td>
                    <td>
                        <asp:Label ID="ActorNamesLabel" runat="server" Text='<%# Eval("ActorNames") %>' />
                    </td>
                    <td>
                        <asp:Label ID="BornDataLabel" runat="server" Text='<%# Eval("BornData") %>' />
                    </td>
                    <td>
                        <asp:Label ID="SexLabel" runat="server" Text='<%# Eval("Sex") %>' />
                    </td>
                </tr>
            </ItemTemplate>
            <LayoutTemplate>
                <table runat="server">
                    <tr runat="server">
                        <td runat="server">
                            <table id="itemPlaceholderContainer" runat="server" border="1" style="background-color: #FFFFFF;border-collapse: collapse;border-color: #999999;border-style:none;border-width:1px;font-family: Verdana, Arial, Helvetica, sans-serif;">
                                <tr runat="server" style="background-color:#DCDCDC;color: #000000;">
                                    <th runat="server"></th>
                                    <th runat="server">ActorID</th>
                                    <th runat="server">ActorNames</th>
                                    <th runat="server">BornData</th>
                                    <th runat="server">Sex</th>
                                </tr>
                                <tr id="itemPlaceholder" runat="server">
                                </tr>
                            </table>
                        </td>
                    </tr>
                    <tr runat="server">
                        <td runat="server" style="text-align: center;background-color: #CCCCCC;font-family: Verdana, Arial, Helvetica, sans-serif;color: #000000;">
                            <asp:DataPager ID="DataPager1" runat="server">
                                <Fields>
                                    <asp:NextPreviousPagerField ButtonType="Button" ShowFirstPageButton="True" ShowLastPageButton="True" />
                                </Fields>
                            </asp:DataPager>
                        </td>
                    </tr>
                </table>
            </LayoutTemplate>
            <SelectedItemTemplate>
                <tr style="background-color:#008A8C;font-weight: bold;color: #FFFFFF;">
                    <td>
                        <asp:Button ID="DeleteButton" runat="server" CommandName="Delete" Text="Delete" />
                        <asp:Button ID="EditButton" runat="server" CommandName="Edit" Text="Edit" />
                    </td>
                    <td>
                        <asp:Label ID="ActorIDLabel" runat="server" Text='<%# Eval("ActorID") %>' />
                    </td>
                    <td>
                        <asp:Label ID="ActorNamesLabel" runat="server" Text='<%# Eval("ActorNames") %>' />
                    </td>
                    <td>
                        <asp:Label ID="BornDataLabel" runat="server" Text='<%# Eval("BornData") %>' />
                    </td>
                    <td>
                        <asp:Label ID="SexLabel" runat="server" Text='<%# Eval("Sex") %>' />
                    </td>
                </tr>
            </SelectedItemTemplate>
        </asp:ListView>
        <asp:SqlDataSource ID="ActorsDataS" runat="server" ConnectionString="<%$ ConnectionStrings:filmsConnectionString %>" DeleteCommand="DELETE FROM [Actors] WHERE [ActorID] = @ActorID" InsertCommand="INSERT INTO [Actors] ([ActorNames], [BornData], [Sex]) VALUES (@ActorNames, @BornData, @Sex)" SelectCommand="SELECT * FROM [Actors] Where sex=@sex" UpdateCommand="UPDATE [Actors] SET [ActorNames] = @ActorNames, [BornData] = @BornData, [Sex] = @Sex WHERE [ActorID] = @ActorID">
            <DeleteParameters>
                <asp:Parameter Name="ActorID" Type="Int32" />
            </DeleteParameters>
            <InsertParameters>
                <asp:Parameter Name="ActorNames" Type="String" />
                <asp:Parameter Name="BornData" Type="String" />
                <asp:Parameter Name="Sex" Type="Int32" />
            </InsertParameters>
            <SelectParameters>
                <asp:ControlParameter ControlID="GridView1" Name="sex" PropertyName="SelectedValue" />
            </SelectParameters>
            <UpdateParameters>
                <asp:Parameter Name="ActorNames" Type="String" />
                <asp:Parameter Name="BornData" Type="String" />
                <asp:Parameter Name="Sex" Type="Int32" />
                <asp:Parameter Name="ActorID" Type="Int32" />
            </UpdateParameters>
        </asp:SqlDataSource>
    </asp:Content>
   <%-- </div>--%>
       
<%--    </form>
</body>
</html>--%>
