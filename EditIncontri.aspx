<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="EditIncontri.aspx.vb" Inherits="ReteGenitoriDSA.WebSite.EditIncontri" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
    <div>
        <asp:Label ID="Label1" runat="server" Text="Incontri pdf"></asp:Label>
        <asp:FileUpload ID="FileUploadIncontri" runat="server" />
        <asp:Button ID="buttonSalvaIncontri" runat="server" BackColor="CornflowerBlue" 
            BorderColor="Blue" Text="Allega" />
        <br />
    
    <hr />
    </div>
    </form>
</body>
</html>
