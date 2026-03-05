<%@ Page Title="Message Details - DishDash" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="MessageDetail.aspx.cs" Inherits="DishDash.MessageDetail" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .message-card { 
            width: 100%; 
            background: #fff; 
            padding: 25px; 
            border-radius: 15px;
        }
        .form-table { 
            width: 100%;
            border-collapse: separate; 
            border-spacing: 0 15px; 
        }
        .form-label { 
            text-align: right;
            font-weight: 700; 
            color: #2f3542;
            padding-right: 20px;
            width: 25%; 
            font-size: 13px; 
            text-transform: uppercase;
        }
        .modern-input { 
            width: 95%;
            padding: 10px;
            border: 1px solid #dcdde1;
            border-radius: 8px; 
            font-family: 'Poppins', sans-serif;
            background-color: #f8f9fa;
            color: #57606f;
            cursor: not-allowed; 
        }
        .content-box { 
            height: 200px; 
            line-height: 1.6; 

        }
        .page-header { 
            font-size: 24px; 
            font-weight: 800; 
            color: #ffa502; 
            margin-bottom: 25px; 
            border-bottom: 2px solid #f1f2f6;
            padding-bottom: 15px; 
            display: flex;
            align-items: center; 

        }
        .btn-back { 
            background-color: #2f3542;
            color: #fff; 
            text-decoration: none; 
            padding: 8px 15px;
            border-radius: 8px; 
            font-size: 12px; 
            margin-left: auto;
            transition: 0.3s;
        }
        .btn-back:hover { 
            background-color: #ffa502;
            color: #2f3542;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="message-card">
        <div class="page-header">
            View Message Contents
            <a href="Messages.aspx" class="btn-back">← BACK TO INBOX</a>
        </div>
        <table class="form-table">
            <tr>
                <td class="form-label">Sender Name:</td>
                <td><asp:TextBox ID="txtSender" runat="server" CssClass="modern-input"></asp:TextBox></td>
            </tr>
            <tr>
                <td class="form-label">Subject:</td>
                <td><asp:TextBox ID="txtSubject" runat="server" CssClass="modern-input"></asp:TextBox></td>
            </tr>
            <tr>
                <td class="form-label">Email Address:</td>
                <td><asp:TextBox ID="txtMail" runat="server" CssClass="modern-input"></asp:TextBox></td>
            </tr>
            <tr>
                <td class="form-label">Message:</td>
                <td><asp:TextBox ID="txtContent" runat="server" TextMode="MultiLine" CssClass="modern-input content-box"   ></asp:TextBox></td>
            </tr>
        </table>
    </div>
</asp:Content>