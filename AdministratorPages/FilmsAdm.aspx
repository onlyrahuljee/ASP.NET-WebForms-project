<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/AdministratorPages/MasterPageAdm.Master" CodeBehind="FilmsAdm.aspx.cs" Inherits="FIlms.AdministratorPages.FilmsAdm" %>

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
        <asp:GridView ID="GridView1"  runat="server" AllowPaging="True" AutoGenerateColumns="False" CellPadding="4" DataSourceID="FilmsDataSource" ForeColor="#333333" GridLines="None" DataKeyNames="ActorID">
            <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
            <Columns>
                <asp:CommandField ShowSelectButton="True" />
                <asp:BoundField DataField="ActorID" HeaderText="ActorID" SortExpression="ActorID" InsertVisible="False" ReadOnly="True" />
                <asp:BoundField DataField="ActorNames" HeaderText="ActorNames" SortExpression="ActorNames" />
                <asp:BoundField DataField="BornData" HeaderText="BornData" SortExpression="BornData" />
                <asp:BoundField DataField="Sex" HeaderText="Sex" SortExpression="Sex" />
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
        <asp:SqlDataSource ID="FilmsDataSource" runat="server" ConnectionString="<%$ ConnectionStrings:filmsConnectionString %>" SelectCommand="SELECT * FROM [Actors]">

        </asp:SqlDataSource>
        <asp:ListView ID="ListView1" runat="server" DataSourceID="FilmsDataS" DataKeyNames="ActorID">
            <AlternatingItemTemplate>
                <tr style="background-color:#FFF8DC;">
                    <td>
                        <asp:Label ID="ActorNamesLabel" runat="server" Text='<%# Eval("ActorNames") %>' />
                    </td>
                    <td>
                        <asp:Label ID="FilmNameLabel" runat="server" Text='<%# Eval("FilmName") %>' />
                    </td>
                    <td>
                        <asp:Label ID="ActorIDLabel" runat="server" Text='<%# Eval("ActorID") %>' />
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
                        <asp:TextBox ID="ActorNamesTextBox" runat="server" Text='<%# Bind("ActorNames") %>' />
                    </td>
                    <td>
                        <asp:TextBox ID="FilmNameTextBox" runat="server" Text='<%# Bind("FilmName") %>' />
                    </td>
                    <td>
                        <asp:TextBox ID="ActorIDTextBox" runat="server" Text='<%# Bind("ActorID") %>' />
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
                    <td>
                        <asp:TextBox ID="ActorNamesTextBox" runat="server" Text='<%# Bind("ActorNames") %>' />
                    </td>
                    <td>
                        <asp:TextBox ID="FilmNameTextBox" runat="server" Text='<%# Bind("FilmName") %>' />
                    </td>
                    <td>
                        <asp:TextBox ID="ActorIDTextBox" runat="server" Text='<%# Bind("ActorID") %>' />
                    </td>
                </tr>
            </InsertItemTemplate>
            <ItemTemplate>
                <tr style="background-color:#DCDCDC;color: #000000;">
                    <td>
                        <asp:Label ID="ActorNamesLabel" runat="server" Text='<%# Eval("ActorNames") %>' />
                    </td>
                    <td>
                        <asp:Label ID="FilmNameLabel" runat="server" Text='<%# Eval("FilmName") %>' />
                    </td>
                    <td>
                        <asp:Label ID="ActorIDLabel" runat="server" Text='<%# Eval("ActorID") %>' />
                    </td>
                </tr>
            </ItemTemplate>
            <LayoutTemplate>
                <table runat="server">
                    <tr runat="server">
                        <td runat="server">
                            <table id="itemPlaceholderContainer" runat="server" border="1" style="background-color: #FFFFFF;border-collapse: collapse;border-color: #999999;border-style:none;border-width:1px;font-family: Verdana, Arial, Helvetica, sans-serif;">
                                <tr runat="server" style="background-color:#DCDCDC;color: #000000;">
                                    <th runat="server">ActorNames</th>
                                    <th runat="server">FilmName</th>
                                    <th runat="server">ActorID</th>
                                </tr>
                                <tr id="itemPlaceholder" runat="server">
                                </tr>
                            </table>
                        </td>
                    </tr>
                    <tr runat="server">
                        <td runat="server" style="text-align: center;background-color: #CCCCCC;font-family: Verdana, Arial, Helvetica, sans-serif;color: #000000;">
                        </td>
                    </tr>
                </table>
            </LayoutTemplate>
            <SelectedItemTemplate>
                <tr style="background-color:#008A8C;font-weight: bold;color: #FFFFFF;">
                    <td>
                        <asp:Label ID="ActorNamesLabel" runat="server" Text='<%# Eval("ActorNames") %>' />
                    </td>
                    <td>
                        <asp:Label ID="FilmNameLabel" runat="server" Text='<%# Eval("FilmName") %>' />
                    </td>
                    <td>
                        <asp:Label ID="ActorIDLabel" runat="server" Text='<%# Eval("ActorID") %>' />
                    </td>
                </tr>
            </SelectedItemTemplate>
        </asp:ListView>
        
        
        <asp:SqlDataSource ID="FilmsDataS" runat="server" ConnectionString="<%$ ConnectionStrings:filmsConnectionString %>" DeleteCommand="DELETE FROM [Films] WHERE [FilmID] = @FilmID" InsertCommand="INSERT INTO [Films] ([FilmName], [RateImdb], [Duration], [Year], [Description]) VALUES (@FilmName, @RateImdb, @Duration, @Year, @Description)" SelectCommand="select Actors.ActorNames,Films.FilmName,RefAF.ActorID
 from Actors
 inner join RefAF on Actors.ActorID =RefAF.ActorID
inner join Films on RefAF.FilmID = Films.FilmID
where RefAF.ActorID = @ActorID and RefAF.FilmID = Films.FilmID" UpdateCommand="UPDATE [Films] SET [FilmName] = @FilmName, [RateImdb] = @RateImdb, [Duration] = @Duration, [Year] = @Year, [Description] = @Description WHERE [FilmID] = @FilmID">
            <DeleteParameters>
                <asp:Parameter Name="FilmID" Type="Int32" />
            </DeleteParameters>
            <InsertParameters>
                <asp:Parameter Name="FilmName" Type="String" />
                <asp:Parameter Name="RateImdb" Type="Decimal" />
                <asp:Parameter Name="Duration" Type="String" />
                <asp:Parameter Name="Year" Type="Int32" />
                <asp:Parameter Name="Description" Type="String" />
            </InsertParameters>
            <SelectParameters>
                <asp:ControlParameter ControlID="GridView1" Name="ActorID" PropertyName="SelectedValue" />
            </SelectParameters>
            <UpdateParameters>
                <asp:Parameter Name="FilmName" Type="String" />
                <asp:Parameter Name="RateImdb" Type="Decimal" />
                <asp:Parameter Name="Duration" Type="String" />
                <asp:Parameter Name="Year" Type="Int32" />
                <asp:Parameter Name="Description" Type="String" />
                <asp:Parameter Name="FilmID" Type="Int32" />
            </UpdateParameters>
        </asp:SqlDataSource>
    </asp:Content>
<%--    </div>
        
    </form>
</body>
</html>--%>
