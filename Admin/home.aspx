<%@ Page Language="C#" MasterPageFile="~/Admin/admin.master" AutoEventWireup="true" CodeFile="home.aspx.cs" Inherits="Admin_home" Title="Admin Dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <!-- Include Chart.js for graphing -->
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <style>
        /* Main content section */
        .main-content {
            padding: 20px;
            font-family: Arial, sans-serif;
        }

        /* Title for charts */
        h1, h2 {
            text-align: center;
            color: #333;
        }

        /* Flex container for chart layout */
        .chart-container {
            display: flex;
            justify-content: space-between;
            gap: 20px;
            flex-wrap: nowrap; /* Ensure charts stay in one row */
            direction: rtl; /* Right to left layout */
        }

        /* Each chart box (card-like container) */
        .chart-box {
            flex: 1 1 45%; /* Ensure that charts take up equal space */
            padding: 20px;
            background-color: #fff;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            border: 1px solid #e0e0e0; /* Add border for card look */
        }

        /* Make the chart containers responsive */
        @media (max-width: 768px) {
            .chart-container {
                flex-direction: column; /* Stack charts vertically on smaller screens */
            }

            .chart-box {
                flex: 1 1 100%;
            }
        }

        /* Ensure square-like chart containers */
        .chart-box canvas {
            width: 100% !important;  /* Make canvas width responsive */
            height: 100% !important; /* Make canvas height responsive */
            max-width: 400px;  /* Maximum width */
            max-height: 400px; /* Maximum height */
            margin: 0 auto;
        }

        /* Adding some animations and transitions for smoothness */
        .chart-box canvas {
            transition: transform 0.3s ease;
        }

        .chart-box:hover canvas {
            transform: scale(1.05); /* Slight zoom-in effect */
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <!-- Main Content Section -->
    <div class="main-content">
        <h1>Welcome to the Admin Dashboard</h1>
        <p>Below are the charts for Course Performance and Attendance.</p>

        <!-- Chart Container -->
        <div class="chart-container">
            <!-- Bar Chart for Course Performance -->
            <div class="chart-box">
                <h2>Course Performance</h2>
                <canvas id="courseChart"></canvas>
            </div>

            <!-- Pie Chart for Attendance -->
            <div class="chart-box">
                <h2>Attendance Overview</h2>
                <canvas id="attendanceChart"></canvas>
            </div>
        </div>
    </div>

    <script>
        // Bar Chart for Course Performance (BBA, BCA, BBA, BA)
        var ctxCourse = document.getElementById('courseChart').getContext('2d');
        var courseChart = new Chart(ctxCourse, {
            type: 'bar', // Bar chart for course comparison
            data: {
                labels: ['BBA', 'BCA', 'BBA', 'BA'], // Course names
                datasets: [{
                    label: 'Average Marks (%)',
                    data: [75, 80, 85, 90], // Example data for average marks in each course
                    backgroundColor: [
                        'rgba(255, 0, 0, 0.6)', // Dark Red for BBA
                        'rgba(0, 128, 0, 0.6)', // Dark Green for BCA
                        'rgba(255, 255, 0, 0.6)', // Dark Yellow for BBA
                        'rgba(0, 0, 255, 0.6)' // Dark Blue for BA
                    ],
                    borderColor: [
                        'rgba(255, 0, 0, 1)', // Dark Red for BBA
                        'rgba(0, 128, 0, 1)', // Dark Green for BCA
                        'rgba(255, 255, 0, 1)', // Dark Yellow for BBA
                        'rgba(0, 0, 255, 1)' // Dark Blue for BA
                    ],
                    borderWidth: 1
                }]
            },
            options: {
                responsive: true,
                animation: {
                    duration: 1500, // Animation duration
                    easing: 'easeOutBounce', // Easing effect
                    loop: true, // Make the animation continuous
                },
                scales: {
                    y: {
                        beginAtZero: true,
                        max: 100
                    }
                }
            }
        });

        // Pie Chart for Attendance Overview
        var ctxAttendance = document.getElementById('attendanceChart').getContext('2d');
        var attendanceChart = new Chart(ctxAttendance, {
            type: 'pie', // Pie chart for attendance status
            data: {
                labels: ['Present', 'Absent', 'Late'], // Attendance categories
                datasets: [{
                    data: [60, 20, 20], // Example attendance data
                    backgroundColor: [
                        'rgba(0, 128, 0, 0.6)', // Dark Green for present
                        'rgba(255, 0, 0, 0.6)', // Dark Red for absent
                        'rgba(255, 255, 0, 0.6)' // Dark Yellow for late
                    ],
                    borderColor: [
                        'rgba(0, 128, 0, 1)', // Dark Green for present
                        'rgba(255, 0, 0, 1)', // Dark Red for absent
                        'rgba(255, 255, 0, 1)' // Dark Yellow for late
                    ],
                    borderWidth: 1
                }]
            },
            options: {
                responsive: true,
                animation: {
                    duration: 1500, // Animation duration for pie chart
                    easing: 'easeOutQuad', // Easing effect
                    loop: true, // Make the animation continuous
                }
            }
        });

        // Function to simulate continuous chart animation by updating the data periodically
        setInterval(function () {
            // Update Course Performance Chart data
            courseChart.data.datasets[0].data = [Math.random() * 100, Math.random() * 100, Math.random() * 100, Math.random() * 100];
            courseChart.update();

            // Update Attendance Pie Chart data
            attendanceChart.data.datasets[0].data = [Math.random() * 100, Math.random() * 100, Math.random() * 100];
            attendanceChart.update();
        }, 3000); // Update every 3 seconds
    </script>
</asp:Content>
