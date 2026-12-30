using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace UserForm.UserForm
{
    public partial class validator : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void TermsValidator_ServerValidate(object source, ServerValidateEventArgs args)
        {
            args.IsValid = CheckBoxTerms.Checked;
        }

        protected void SubmitBtn_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }

            Response.Write("Validation passed!");
        }
    }
}