using System;

public partial class Admin_material : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        // Any initialization code can go here
    }

    // Event handler for the BBA button click
    protected void btnBBA_Click(object sender, EventArgs e)
    {
        // Dynamically load the content for the BBA course
        litCourseContent.Text = "<h3>BBA Course Materials</h3><p>Here are the materials for the BBA course. Download the syllabus, notes, and assignments below:</p>";

        // Add link for BBA Course materials
        litCourseContent.Text += "<p><a href='https://cvru.ac.in/bba_study_material' target='_blank'>Click here for BBA Course Materials</a></p>";
    }

    // Event handler for the BA button click
    protected void btnBA_Click(object sender, EventArgs e)
    {
        // Dynamically load the content for the BA course
        litCourseContent.Text = "<h3>BA Course Materials not Avalible</h3>";
    }

    // Event handler for the BCOM button click
    protected void btnBCOM_Click(object sender, EventArgs e)
    {
        // Dynamically load the content for the BCOM course with a link to external materials
        litCourseContent.Text = "<h3>BCOM Course Materials</h3><p>Here are the materials for the BCOM course. Download the syllabus, notes, and assignments below:</p>";

        // Add link for BCOM Course materials
        litCourseContent.Text += "<p><a href='https://cvru.ac.in/bcom_study_material' target='_blank'>Click here for BCOM Course Materials</a></p>";
    }

    // Event handler for the BCA button click
    protected void btnBCA_Click(object sender, EventArgs e)
    {
        // Dynamically load the content for the BCA course with a link to external materials
        litCourseContent.Text = "<h3>BCA Course Materials</h3><p>Here are the materials for the BCA course. Download the syllabus, notes, and assignments below:</p>";

        // Add link for BCA Course materials
        litCourseContent.Text += "<p><a href='https://hnsgroupofcolleges.org/semester/6' target='_blank'>Click here for BCA Course Materials</a></p>";
    }
}
