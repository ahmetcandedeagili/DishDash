<%@ Page Title="" Language="C#" MasterPageFile="~/User.Master" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" Inherits="DishDash.Contact" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">

        .contact-table {
            width: 100%;
            border-collapse: collapse;
        }

        .contact-title {
            text-align: center;
            font-weight: 800;
            font-size: 24px;
            color: #ff4757; 
            text-transform: uppercase;
            letter-spacing: 1px;
            padding-bottom: 20px;
        }

        .contact-label {
            text-align: right;
            font-weight: 600;
            color: #2f3542;
            padding-right: 15px;
            width: 30%;
            font-size: 14px;
        }

        .contact-input {
            width: 90%;
            padding: 12px 15px;
            margin-bottom: 15px;
            background-color: #f8f9fa;
            border: 2px solid transparent;
            border-radius: 10px;
            font-family: 'Poppins', sans-serif;
            transition: all 0.3s ease;
        }

        .contact-input:focus {
            background-color: #ffffff;
            border-color: #ff4757;
            outline: none;
            box-shadow: 0 5px 15px rgba(255, 71, 87, 0.1);
        }

        .btn-send {
            background: linear-gradient(135deg, #ff6b6b, #ff4757);
            color: white;
            border: none;
            padding: 12px 30px;
            border-radius: 25px;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 5px 15px rgba(255, 71, 87, 0.3);
            font-family: 'Poppins', sans-serif;
            text-transform: uppercase;
        }

        .btn-send:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(255, 71, 87, 0.4);
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="contact-table">
        <tr>
            <td colspan="2" class="contact-title">SEND US A MESSAGE</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="contact-label">Full Name :</td>
            <td>
                <asp:TextBox ID="MessageFullname" runat="server" CssClass="contact-input" placeholder="Your name..."></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="contact-label">Email Address :</td>
            <td>
                <asp:TextBox ID="MessageMail" runat="server" CssClass="contact-input" placeholder="Your email..."></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="contact-label">Subject :</td>
            <td>
                <asp:TextBox ID="MessageTitle" runat="server" CssClass="contact-input" placeholder="Message subject..."></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="contact-label">Message :</td>
            <td>
                <asp:TextBox ID="MessageText" runat="server" CssClass="contact-input" Height="150px" TextMode="MultiLine" placeholder="Your message here..."></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td style="padding-top: 10px;">
                <asp:Button ID="BtnMesajGönder" runat="server" CssClass="btn-send" Text="SEND MESSAGE" OnClick="BtnMesajGönder_Click" />
            </td>
        </tr>
    </table>
</asp:Content>