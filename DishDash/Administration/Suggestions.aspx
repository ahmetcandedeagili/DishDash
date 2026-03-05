<%@ Page Title="Recipe Suggestions - DishDash" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="Suggestions.aspx.cs" Inherits="DishDash.Suggestions" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">

.panel-header {
    background-color: #2f3542;
    color: #ffa502;
    padding: 10px 20px;
    border-radius: 12px;
    margin-top: 20px;
    display: flex;
    align-items: center;
    box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
}

.panel-title {
    font-size: 18px;
    font-weight: 800;
    text-transform: uppercase;
    flex-grow: 1;
    margin-left: 15px;
    letter-spacing: 1px;
}

.btn-toggle {
    background-color: #57606f;
    color: white;
    border: none;
    border-radius: 6px;
    width: 35px;
    height: 35px;
    cursor: pointer;
    font-weight: bold;
    transition: 0.3s;
}

.btn-toggle:hover {
    background-color: #ffa502;
    color: #2f3542;
}

.admin-datalist {
    width: 100%;
    margin-top: 10px;
    background: white;
    border-radius: 12px;
    overflow: hidden;
}

.list-item-table {
    width: 100%;
    padding: 15px 20px;
    border-bottom: 1px solid #f1f2f6;
    transition: 0.2s;
}

.list-item-table:hover {
    background-color: #f8f9fa;
}

.recipe-name {
    font-weight: 700;
    color: #2f3542;
    font-size: 15px;
}

.sender-name {
    font-size: 12px;
    color: #747d8c;
    display: block;
    margin-top: 3px;
}

.action-icon {
    height: 30px;
    width: 30px;
    transition: transform 0.2s;
}

.action-icon:hover {
    transform: scale(1.1);
}

.status-badge {
    font-size: 11px;
    padding: 3px 8px;
    border-radius: 20px;
    font-weight: 700;
    margin-left: 10px;
    background-color: #fff4e6;
    color: #fd9644;
    text-transform: uppercase;
}
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
    <asp:Panel ID="PanelHeader1" runat="server" CssClass="panel-header">
        <asp:Button ID="btnShow" runat="server" CssClass="btn-toggle" Text="+" OnClick="btnShow_Click" />
        <asp:Button ID="btnHide" runat="server" CssClass="btn-toggle" Text="-" OnClick="btnHide_Click" style="margin-left:5px;" />
        <span class="panel-title">Pending Recipe Suggestions <span class="status-badge">WAITING</span></span>
    </asp:Panel>
    
    <asp:Panel ID="PanelList" runat="server">
        <asp:DataList ID="dlSuggestions" runat="server" CssClass="admin-datalist">
            <ItemTemplate>
                <table class="list-item-table">
                    <tr>
                        <td style="width: 80%;">
                            <%-- Tarif Adı ve Gönderen Kişi --%>
                            <span class="recipe-name"><%# Eval("SuggestionName") %></span>
                            <span class="sender-name">Suggested by: <%# Eval("SuggestionOwner") %></span>
                        </td>
                        <td style="text-align: right; width: 20%;">
                            <%-- İnceleme Sayfasına Yönlendirme --%>
                            <a href='<%# "SuggestionDetail.aspx?SuggestionID=" + Eval("SuggestionID") %>'>
                                <asp:Image ID="imgReview" runat="server" ImageUrl="~/Icons/read.png" CssClass="action-icon" ToolTip="Review Recipe" />
                            </a>
                        </td>
                    </tr>
                </table>
            </ItemTemplate>
        </asp:DataList>
    </asp:Panel>
    
</asp:Content>