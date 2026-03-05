<%@ Page Title="Manage Comments - DishDash" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="Comments.aspx.cs" Inherits="DishDash.Comments" %>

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
        letter-spacing: 1px;
        flex-grow: 1;
        margin-left: 15px;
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
        padding: 12px 20px;
        border-bottom: 1px solid #f1f2f6;
    }

    .commenter-name {
        font-weight: 600;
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

    .status-badge {
        font-size: 11px;
        padding: 3px 8px;
        border-radius: 20px;
        font-weight: 700;
        margin-left: 10px;
        text-transform: uppercase;
    }

    .status-approved {
        background-color: #e3fcef;
        color: #00b894;
    }

    .status-pending {
        background-color: #fff4e6;
        color: #fd9644;
    }
</style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
    <asp:Panel ID="PanelHeader1" runat="server" CssClass="panel-header">
        <asp:Button ID="btnShowApproved" runat="server" CssClass="btn-toggle" Text="+" OnClick="btnShowApproved_Click" />
        <asp:Button ID="btnHideApproved" runat="server" CssClass="btn-toggle" Text="-" OnClick="btnHideApproved_Click" style="margin-left:5px;" />
        <span class="panel-title">Approved Comments <span class="status-badge status-approved">Online</span></span>
    </asp:Panel>
    
    <asp:Panel ID="PanelApproved" runat="server">
        <asp:DataList ID="dlApproved" runat="server" CssClass="admin-datalist">
            <ItemTemplate>
                <table class="list-item-table">
                    <tr>
                        <td class="commenter-name">
                            <asp:Label ID="lblApprovedName" runat="server" Text='<%# Eval("CommentFullName") %>'></asp:Label>
                        </td>
                        <td style="text-align: right; width: 50px;">
                            <a href='<%# "Comments.aspx?CommentID=" + Eval("CommentID") + "&action=delete" %>'>
                                <asp:Image ID="imgDelete1" runat="server" ImageUrl="~/Icons/delete.png" CssClass="action-icon" ToolTip="Delete" />
                            </a>
                        </td>
                        <td style="text-align: right; width: 50px;">
                            <a href='<%# "CommentDetail.aspx?CommentID=" + Eval("CommentID") %>'>
                                <asp:Image ID="imgEdit1" runat="server" ImageUrl="~/Icons/edit.png" CssClass="action-icon" ToolTip="View Details" />
                            </a>
                        </td>
                    </tr>
                </table>
            </ItemTemplate>
        </asp:DataList>
    </asp:Panel>

    <asp:Panel ID="PanelHeader2" runat="server" CssClass="panel-header" style="margin-top:40px;">
        <asp:Button ID="btnShowPending" runat="server" CssClass="btn-toggle" Text="+" OnClick="btnShowPending_Click" />
        <asp:Button ID="btnHidePending" runat="server" CssClass="btn-toggle" Text="-" OnClick="btnHidePending_Click" style="margin-left:5px;" />
        <span class="panel-title">Pending Approval <span class="status-badge status-pending">Waiting</span></span>
    </asp:Panel>

    <asp:Panel ID="PanelPending" runat="server">
        <asp:DataList ID="dlPending" runat="server" CssClass="admin-datalist">
            <ItemTemplate>
                <table class="list-item-table">
                    <tr>
                        <td class="commenter-name">
                            <asp:Label ID="lblPendingName" runat="server" Text='<%# Eval("CommentFullName") %>'></asp:Label>
                        </td>
                        <td style="text-align: right; width: 50px;">
                             <a href='<%# "Comments.aspx?CommentID=" + Eval("CommentID") + "&action=delete" %>'>
                                <asp:Image ID="imgDelete2" runat="server" ImageUrl="~/Icons/delete.png" CssClass="action-icon" ToolTip="Delete" />
                             </a>
                        </td>
                        <td style="text-align: right; width: 50px;">
                            <a href='<%# "CommentDetail.aspx?CommentID=" + Eval("CommentID") %>'>
                                <asp:Image ID="imgEdit2" runat="server" ImageUrl="~/Icons/edit.png" CssClass="action-icon" ToolTip="Review & Approve" />
                            </a>
                        </td>
                    </tr>
                </table>
            </ItemTemplate>
        </asp:DataList>
    </asp:Panel>

</asp:Content>