Public Class EditPhone
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load

    End Sub

    Private Sub buttonSalva2_Click(ByVal sender As Object, ByVal e As System.EventArgs) Handles buttonSalva2.Click
        If (FileUpload2.FileName <> "") Then

            FileUpload2.SaveAs(MapPath("Documenti/HomePage/NPI_Cuneo.pdf"))
        End If
    End Sub
End Class