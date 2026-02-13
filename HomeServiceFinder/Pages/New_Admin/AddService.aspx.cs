using System;
using System.Configuration;
using System.Data.SqlClient;
using CloudinaryDotNet;
using CloudinaryDotNet.Actions;

namespace HomeServiceFinder.Pages.New_Admin
{
    public partial class AddService : System.Web.UI.Page
    {
        string connString = ConfigurationManager.ConnectionStrings["mycon"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnAddService_Click(object sender, EventArgs e)
        {
            string imageUrl = "";

            // ✅ 1. Upload image to Cloudinary
            if (fuServicePhoto.HasFile)
            {
                string fileExt = System.IO.Path.GetExtension(fuServicePhoto.FileName).ToLower();

                if (fileExt == ".jpg" || fileExt == ".jpeg" || fileExt == ".png")
                {
                    var account = new Account(
                        ConfigurationManager.AppSettings["CloudName"],
                        ConfigurationManager.AppSettings["ApiKey"],
                        ConfigurationManager.AppSettings["ApiSecret"]
                    );

                    Cloudinary cloudinary = new Cloudinary(account);

                    var uploadParams = new ImageUploadParams()
                    {
                        File = new FileDescription(
                            fuServicePhoto.FileName,
                            fuServicePhoto.PostedFile.InputStream
                        ),
                        Folder = "services"
                    };

                    var uploadResult = cloudinary.Upload(uploadParams);

                    imageUrl = uploadResult.SecureUrl.ToString(); // 
                }
                else
                {
                    lblMsg.Text = "Only JPG, JPEG, PNG images are allowed.";
                    lblMsg.ForeColor = System.Drawing.Color.Red;
                    return;
                }
            }

            // 
            using (SqlConnection con = new SqlConnection(connString))
            {
                SqlCommand cmd = new SqlCommand("Insert_Service", con);
                cmd.CommandType = System.Data.CommandType.StoredProcedure;

                cmd.Parameters.AddWithValue("@Service_Name", txtServiceName.Text);
                cmd.Parameters.AddWithValue("@img", imageUrl); // 

                con.Open();
                cmd.ExecuteNonQuery();
            }

            // 
            lblMsg.Text = "Service added successfully!";
            lblMsg.ForeColor = System.Drawing.Color.Green;

            txtServiceName.Text = "";
        }
    }
}
