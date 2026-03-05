<%@ Page Title="Inbox - DishDash" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="Messages.aspx.cs" Inherits="DishDash.Messages" %>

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

.sender-name {
    font-weight: 700;
    color: #2f3542;
    font-size: 15px;
}

.action-icon {
    height: 30px;
    width: 30px;
    transition: transform 0.2s;
}

.action-icon:hover {
    transform: scale(1.1);
}
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
    <asp:Panel ID="PanelHeader1" runat="server" CssClass="panel-header">
        <asp:Button ID="btnShow" runat="server" CssClass="btn-toggle" Text="+" OnClick="btnShow_Click" />
        <asp:Button ID="btnHide" runat="server" CssClass="btn-toggle" Text="-" OnClick="btnHide_Click" style="margin-left:5px;" />
        <span class="panel-title">Message Inbox</span>
    </asp:Panel>
    
    <asp:Panel ID="PanelList" runat="server">
        <asp:DataList ID="dlMessages" runat="server" CssClass="admin-datalist">
            <ItemTemplate>
                <table class="list-item-table">
                    <tr>
                        <td class="sender-name">
                            <i class="fas fa-envelope" style="color:#ffa502; margin-right:10px;"></i>
                            <asp:Label ID="lblSender" runat="server" Text='<%# Eval("MessageFullName") %>'></asp:Label>
                        </td>
                        <td style="text-align: right; width: 50px;">
                            <a href='<%# "MessageDetail.aspx?MessageID=" + Eval("MessageID") %>'>
                                <asp:Image ID="imgRead" runat="server" ImageUrl="~/Icons/read.png" CssClass="action-icon" ToolTip="Read Message" />
                            </a>
                        </td>
                    </tr>
                </table>
            </ItemTemplate>
        </asp:DataList>
    </asp:Panel>
</asp:Content>