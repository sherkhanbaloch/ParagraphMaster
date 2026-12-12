using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ParagraphMaster
{
    public partial class Default : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            Session["SuccessMessage"] = "";
            Session["ErrorMessage"] = "";

            this.successDiv.Visible = false;
            this.errorDiv.Visible = false;
        }

        string text;

        protected void btnConvertUpperCase_Click(object sender, EventArgs e)
        {
            if (textTxt.Text != string.Empty)
            {
                text = textTxt.Text.ToUpper();
                lblPreview.Text = text;
                TextSummary();

                Session["SuccessMessage"] = "Converted To Uppercase.";
                this.successDiv.Visible = true;
            }
            else
            {
                Session["ErrorMessage"] = "No Text Found.";
                this.errorDiv.Visible = true;
                lblPreview.Text = "Preview of Text Will Be Displayed Here.";
            }
        }

        protected void btnConverLowerCase_Click(object sender, EventArgs e)
        {
            if (textTxt.Text != string.Empty)
            {
                text = textTxt.Text.ToLower();
                lblPreview.Text = text;
                TextSummary();

                Session["SuccessMessage"] = "Converted To Lowercase.";
                this.successDiv.Visible = true;
                lblPreview.Text = "Preview of Text Will Be Displayed Here.";
            }
            else
            {
                Session["ErrorMessage"] = "No Text Found.";
                this.errorDiv.Visible = true;
                lblPreview.Text = "Preview of Text Will Be Displayed Here.";
            }
        }

        protected void btnFindReplace_Click(object sender, EventArgs e)
        {
            if (textTxt.Text != string.Empty)
            {
                string text = textTxt.Text;
                string newText = text.Replace(findTxt.Text, replaceTxt.Text);
                lblPreview.Text = newText;
                TextSummary();

                Session["SuccessMessage"] = "Word Replaced.";
                this.successDiv.Visible = true;
            }
            else
            {
                Session["ErrorMessage"] = "No Text Found.";
                this.errorDiv.Visible = true;
                lblPreview.Text = "Preview of Text Will Be Displayed Here.";
            }
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            if (textTxt.Text != string.Empty)
            {
                text = "";
                textTxt.Text = "";
                lblPreview.Text = "Preview of Text Will Be Displayed Here.";

                Session["SuccessMessage"] = "Text Cleared.";
                this.successDiv.Visible = true;
            }
            else
            {
                Session["ErrorMessage"] = "No Text Found.";
                this.errorDiv.Visible = true;
                lblPreview.Text = "Preview of Text Will Be Displayed Here.";
            }
        }

        protected void btnCopy_Click(object sender, EventArgs e)
        {
            if (textTxt.Text != string.Empty)
            {

            }
            else
            {
                Session["ErrorMessage"] = "No Text Found.";
                this.errorDiv.Visible = true;
                lblPreview.Text = "Preview of Text Will Be Displayed Here.";
            }
        }

        protected void btnRemoveSpace_Click(object sender, EventArgs e)
        {
            if (textTxt.Text != string.Empty)
            {
                text = textTxt.Text.Trim();
                lblPreview.Text = text;
                TextSummary();

                Session["SuccessMessage"] = "Extra Spaces Removed.";
                this.successDiv.Visible = true;
            }
            else
            {
                Session["ErrorMessage"] = "No Text Found.";
                this.errorDiv.Visible = true;
                lblPreview.Text = "Preview of Text Will Be Displayed Here.";
            }
        }

        public void TextSummary()
        {
            int characters = 0, vowels = 0, consonants = 0, spaces = 0, digits = 0, symbols = 0, words = 0;

            text = textTxt.Text.ToLower();

            for (int i = 0; i < text.Length; i++)
            {
                if (text.ElementAt(i) == 'a' || text.ElementAt(i) == 'e' || text.ElementAt(i) == 'i' || text.ElementAt(i) == 'o' || text.ElementAt(i) == 'u')
                {
                    vowels++;
                    characters++;
                }
                else if (text.ElementAt(i) == ' ')
                {
                    spaces++;
                }
                else if (!Char.IsLetterOrDigit(text.ElementAt(i)) && text.ElementAt(i) != ' ')
                {
                    symbols++;
                }
                else if (Char.IsDigit(text.ElementAt(i)))
                {
                    digits++;
                }
                else
                {
                    consonants++;
                    characters++;
                }

                if (text.ElementAt(i).ToString().EndsWith(" "))
                {
                    words++;
                }
            }

            lblTotalCharacters.Text = "Total Characters: " + "<b>" + characters.ToString() + "</b>";
            lblTotalVowels.Text = "Total Vowels: " + "<b>" + vowels.ToString() + "</b>";
            lblTotalConsonants.Text = "Total Consonants: " + "<b>" + consonants.ToString() + "</b>";
            lblTotalSpaces.Text = "Total Spaces: " + "<b>" + spaces.ToString() + "</b>";
            lblTotalDigits.Text = "Total Digits: " + "<b>" + digits.ToString() + "</b>";
            lblTotalSymbols.Text = "Total Symbols: " + "<b>" + symbols.ToString() + "</b>";
            lblTotalWords.Text = "Total Words: " + "<b>" + words.ToString() + "</b>";

            characters = vowels = consonants = spaces = digits = symbols = words = 0;
        }
    }
}