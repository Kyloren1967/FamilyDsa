Public Class EditIncontri
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load

    End Sub

    Private Sub buttonSalvaIncontri_Click(ByVal sender As Object, ByVal e As System.EventArgs) Handles buttonSalvaIncontri.Click
        If (FileUploadIncontri.FileName <> "") Then

            FileUploadIncontri.SaveAs(MapPath("Documenti/HomePage/elencoIncontri.pdf"))
        End If
    End Sub
End Class