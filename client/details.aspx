<%@ Page Language="C#" MasterPageFile="~/client/client.master" AutoEventWireup="true" CodeFile="details.aspx.cs" Inherits="client_details" Title="Course Details" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <head>
        <style type="text/css">
            /* General styles */
            body {
                font-family: Arial, sans-serif;
                margin: 0;
                padding: 0;
                background-color: #ffffff; /* White background for the page */
            }

            /* Fullscreen Image */
            .course-image {
                width: 1400px; /* Set container width to 500px */
                margin: 0 auto; /* Center the container */
            }

            .course-image img {
                width: 100%; /* Ensures the image fills the container */
                height: auto;
                display: block; /* Ensures the image is block-level for centering */
            }

            /* Welcome section styles */
            .welcome-section {
                padding: 40px;
                text-align: center;
                color: #4b0082; /* Purple color */
            }

            .welcome-section h2 {
                font-size: 36px;
                margin-bottom: 20px;
                color: #4b0082; /* Purple color */
            }

            .welcome-section p {
                font-size: 18px;
                color: #333;
                margin-bottom: 30px;
                line-height: 1.6;
            }

            /* Course Details Section */
            .course-details {
                padding: 40px;
                margin-top: -20px; /* Small gap between image and content */
                width: 80%;
                overflow: hidden;
                border-radius: 8px;
                box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1); /* Light shadow for the content box */
                background-color: #ffffff; /* Removed the baby pink color */
            }

            /* Heading style for course details */
            .course-details h2 {
                color: #4b0082; /* Purple color */
                text-align: center;
                margin-bottom: 30px;
            }

            /* Course info styling */
            .course-info {
                padding: 15px;
                margin-bottom: 20px;
                background-color: transparent;
                color: #333;
                font-size: 16px;
                display: flex;
                align-items: center; /* Center-align content */
            }

            .course-info i {
                font-size: 30px;
                margin-right: 20px;
                color: #4b0082; /* Purple icon color */
            }

            .course-info h3 {
                color: #4b0082; /* Purple color for course headings */
                font-size: 24px;
                margin: 0;
            }

            .course-info ul {
                list-style-type: none;
                padding: 0;
                margin-top: 10px;
            }

            .course-info ul li {
                padding: 5px 0;
                color: #555;
            }

            /* Image below paragraph */
            .welcome-image {
                width: 100%;
                height: auto;
                margin-top: 20px;
                border-radius: 8px;
            }

            /* Events Section */
            .events-section {
                padding: 40px;
                background-color: #f9f9f9;
                margin-top: 40px;
            }

            .events-section h2 {
                color: #4b0082; /* Purple color for the event heading */
                text-align: center;
                margin-bottom: 30px;
            }

            .event {
                display: flex;
                align-items: center;
                margin-bottom: 20px;
                background-color: #ffffff;
                padding: 15px;
                border-radius: 8px;
                box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            }

            .event i {
                font-size: 30px;
                margin-right: 20px;
                color: #3498db;
            }

            .event h3 {
                font-size: 24px;
                margin: 0;
                color: #4b0082; /* Purple color for the event headings */
            }

            .event p {
                margin-top: 5px;
                color: #555;
                font-size: 16px;
            }
        </style>
    </head>

    <!-- Fullscreen Image -->
    <div class="course-image">
        <img src="/college/images/mvm.jpg" alt="Course Details Image">
    </div>

    <!-- Welcome Section -->
    <div class="welcome-section">
        <h2>Welcome to M.V.M College</h2>
        <p>
            With the blessings of Pujya Shree Jalarambapa and Sadguru Shree Ranchhodasjibapu, Matushri Virbaima Mahila College has been established in the year 1963 by Shree Jalaram Uchcha Kelavani Mandal, Rajkot, the oldest premier institute for women education in Saurashtra. 
            To extend the horizon of knowledge, new steps were gradually taken considering the present demand of time. The college started D.C.S. course in 1998, B.C.A. in 1999, P.G.D.C.A in 2002, and in the year 2006 B.Com. and B.B.A. courses too were added. 
            With this step, the college is renamed as "MVM College of Comm., MGT., & I.T." With this first responsible step, we have climbed the peak in the field of education. More and more students are joining these different courses. 
            At present, there are about 1500 students gaining knowledge from experienced and dedicated faculty members. Believing in continuous quality improvement, the college applied for NAAC (National Assessment and Accreditation Council) in 2006 and was assessed by their team in February 2007. 
            The college was awarded a 'B' grade, equivalent to five stars by NAAC.
        </p>

        <!-- Image below paragraph -->
        <img src="/college/images/mvm_welcome.jpg" alt="M.V.M College" class="welcome-image">
    </div>

    <!-- Course Details Section -->
    <div class="course-details">
        <h2>Course Details</h2>

        <div class="course-info">
            <i class="fas fa-laptop-code"></i>
            <div>
                <h3>Bachelor of Computer Applications (BCA)</h3>
                <p>The Bachelor of Computer Applications (BCA) is a 3-year undergraduate program focused on computer science, software development, and applications.</p>
                <ul>
                    <li>Duration: 3 years</li>
                    <li>Eligibility: 10+2 with Mathematics</li>
                    <li>Subjects: Programming, Data Structures, Web Development, Database Management</li>
                </ul>
            </div>
        </div>

        <div class="course-info">
            <i class="fas fa-briefcase"></i>
            <div>
                <h3>Bachelor of Business Administration (BBA)</h3>
                <p>The Bachelor of Business Administration (BBA) is a 3-year undergraduate program designed to provide students with a strong foundation in business management principles.</p>
                <ul>
                    <li>Duration: 3 years</li>
                    <li>Eligibility: 10+2 with at least 50% marks</li>
                    <li>Subjects: Business Management, Marketing, Finance, Economics</li>
                </ul>
            </div>
        </div>

        <div class="course-info">
            <i class="fas fa-calculator"></i>
            <div>
                <h3>Bachelor of Commerce (BCom)</h3>
                <p>The Bachelor of Commerce (BCom) is a 3-year undergraduate program focusing on commerce, accounting, and finance.</p>
                <ul>
                    <li>Duration: 3 years</li>
                    <li>Eligibility: 10+2 with Commerce or any stream</li>
                    <li>Subjects: Accounting, Business Law, Taxation, Economics</li>
                </ul>
            </div>
        </div>

        
        </div>
    </div>

    <!-- Events Section -->
    <div class="events-section">
        <h2>Upcoming M.V.M College Events</h2>

        <div class="event">
            <i class="fas fa-utensils"></i>
            <div>
                <h3>Cooking Competition</h3>
                <p>A fun and interactive event where students can showcase their culinary skills.</p>
            </div>
        </div>

        <div class="event">
            <i class="fas fa-theater-masks"></i>
            <div>
                <h3>Annual Function</h3>
                <p>An annual event with cultural performances, awards, and celebrations.</p>
            </div>
        </div>

        <div class="event">
            <i class="fas fa-briefcase"></i>
            <div>
                <h3>Job Fair</h3>
                <p>A platform for students to meet potential employers and find job opportunities.</p>
            </div>
        </div>

        <div class="event">
            <i class="fas fa-fist-raised"></i>
            <div>
                <h3>Self Defence</h3>
                <p>Training to help students develop self-defence techniques for personal safety.</p>
            </div>
        </div>

        <div class="event">
            <i class="fas fa-graduation-cap"></i>
            <div>
                <h3>Farewell Function</h3>
                <p>A memorable event to bid farewell to the graduating students.</p>
            </div>
        </div>

        <div class="event">
            <i class="fas fa-cogs"></i>
            <div>
                <h3>Navratri Function</h3>
                <p>A celebration of the festival of Navratri with traditional dances and performances.</p>
            </div>
        </div>

        <div class="event">
            <i class="fas fa-sun"></i>
            <div>
                <h3>Yoga Day Celebration</h3>
                <p>A day dedicated to promoting the benefits of yoga for physical and mental well-being.</p>
            </div>
        </div>

        <div class="event">
            <i class="fas fa-birthday-cake"></i>
            <div>
                <h3>Janmashtami Function</h3>
                <p>Celebrate the birth of Lord Krishna with devotion, music, and festive activities.</p>
            </div>
        </div>

        <div class="event">
            <i class="fas fa-futbol"></i>
            <div>
                <h3>Sports Day</h3>
                <p>A day filled with various sports and athletic events to encourage physical fitness.</p>
            </div>
        </div>
    </div>
</asp:Content>
