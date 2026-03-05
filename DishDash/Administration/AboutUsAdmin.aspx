<%@ Page Title="Manage About Us - DishDash" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="AboutUsAdmin.aspx.cs" Inherits="DishDash.AboutUsAdmin" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
<style type="text/css">
        .about-card { 
            width: 100%; 
            background: #fff; 
            padding: 25px; 
            border-radius: 15px; 
            box-shadow: 0 5px 15px rgba(0,0,0,0.05); 
        }

        .page-header { 
            font-size: 22px; 
            font-weight: 800; 
            color: #ff4757; 
            margin-bottom: 20px; 
            border-bottom: 2px solid #f1f2f6; 
            padding-bottom: 15px; 
            display: flex; 
            align-items: center; 
        }

        .info-text { 
            color: #747d8c; 
            font-size: 13px; 
            margin-bottom: 15px; 
            display: block; 
            font-style: italic; 
        }

        .modern-textarea { 
            width: 100%; 
            padding: 15px; 
            border: 1px solid #dcdde1; 
            border-radius: 12px; 
            font-family: 'Poppins', sans-serif; 
            font-size: 14px; 
            line-height: 1.6; 
            color: #2f3542; 
            transition: 0.3s; 
            box-sizing: border-box; 
        }

        .modern-textarea:focus { 
            border-color: #ffa502; 
            outline: none; 
            box-shadow: 0 0 10px rgba(255, 165, 2, 0.1); 
        }

        .btn-update { 
            background-color: #ffa502; 
            color: #2f3542; 
            font-weight: 800; 
            border: none; 
            padding: 15px 40px; 
            border-radius: 10px; 
            cursor: pointer; 
            transition: 0.3s; 
            text-transform: uppercase; 
            margin-top: 20px; 
            letter-spacing: 1px; 
            display: block; 
            width: 100%; 
        }

        .btn-update:hover { 
            background-color: #ff7f50; 
            transform: translateY(-2px); 
            box-shadow: 0 5px 15px rgba(255, 127, 80, 0.3); 
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="about-card">
        <div class="page-header">Edit "About Us" Content</div>
        <span class="info-text">Note: This text will be displayed on the main website's About Us page.</span>
        
        <asp:TextBox ID="txtAboutUs" runat="server" TextMode="MultiLine" CssClass="modern-textarea" Height="350px" placeholder="Write your story here..."></asp:TextBox>
        
        <asp:Button ID="btnUpdate" runat="server" CssClass="btn-update" Text="UPDATE CONTENT" OnClick="btnUpdate_Click" />
    </div>
</asp:Content>