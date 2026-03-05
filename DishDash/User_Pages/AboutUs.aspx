<%@ Page Title="About Us - DishDash" Language="C#" MasterPageFile="~/User.Master" AutoEventWireup="true" CodeBehind="AboutUs.aspx.cs" Inherits="DishDash.AboutUs" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">

        .about-container {
            width: 100%;
            background-color: #ffffff;
            border-radius: 20px;
            padding: 35px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.05);
            margin-top: 15px;
            border-collapse: collapse;
        }


        .about-title {
            font-size: 32px;
            font-weight: 800;
            color: #ff4757; 
            text-align: center;
            margin-bottom: 25px;
            text-transform: uppercase;
            letter-spacing: 2px;
            padding-bottom: 15px;
            position: relative;
        }

        .about-title::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 50%;
            transform: translateX(-50%);
            width: 80px;
            height: 4px;
            background: linear-gradient(90deg, #ff6b6b, #ff4757);
            border-radius: 2px;
        }

        .about-content {
            font-size: 16px;
            line-height: 1.9;
            color: #57606f;
            text-align: justify;
            padding: 20px 10px;
        }

        .db-text-wrapper {
            font-size: 17px;
            color: #2f3542;
            line-height: 2;
            white-space: pre-wrap;
        }

        .about-image {
            display: block;
            margin: 30px auto;
            border-radius: 15px;
            box-shadow: 0 12px 35px rgba(0,0,0,0.1);
            object-fit: cover;
            transition: all 0.4s ease;
        }

        .about-image:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 40px rgba(255, 71, 87, 0.2);
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="about-container">
        <tr>
            <td class="about-title">Our Story</td>
        </tr>
        <tr>
            <td class="about-content">
                <asp:DataList ID="dlAboutContent" runat="server" Width="100%">
                    <ItemTemplate>
                        <div class="db-text-wrapper">
                            <asp:Label ID="LblAboutText" runat="server" Text='<%# Eval("AboutUsText") %>'></asp:Label>
                        </div>
                    </ItemTemplate>
                </asp:DataList>
            </td>
        </tr>
        <tr>
            <td style="text-align: center;">
                <asp:Image ID="ImgAbout" runat="server" Height="350px" Width="100%" 
                    ImageUrl="~/images/AboutUs.png" CssClass="about-image" />
            </td>
        </tr>
    </table>
</asp:Content>