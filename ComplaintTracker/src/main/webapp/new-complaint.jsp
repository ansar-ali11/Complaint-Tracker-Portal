<%@ page session="true" %>
<%@ page import="model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Submit Complaint</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --primary: #4f46e5;
            --primary-light: #eef2ff;
            --primary-dark: #4338ca;
            --success: #10b981;
            --warning: #f59e0b;
            --danger: #ef4444;
            --info: #3b82f6;
            --dark: #1f2937;
            --light: #f9fafb;
            --gray: #6b7280;
            --gray-light: #e5e7eb;
            --border-radius: 8px;
            --shadow-sm: 0 1px 2px 0 rgba(0, 0, 0, 0.05);
            --shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
            --shadow-md: 0 10px 15px -3px rgba(0, 0, 0, 0.1), 0 4px 6px -2px rgba(0, 0, 0, 0.05);
            --transition: all 0.15s ease;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
            background-color: var(--light);
            color: var(--dark);
            line-height: 1.5;
        }

        .container {
            max-width: 800px;
            margin: 0 auto;
            padding: 2rem 1rem;
        }

        .form-card {
            background: white;
            border-radius: var(--border-radius);
            box-shadow: var(--shadow);
            overflow: hidden;
        }

        .form-header {
            padding: 1.5rem;
            border-bottom: 1px solid var(--gray-light);
            display: flex;
            flex-direction: column;
            gap: 1rem;
        }

        .form-title {
            font-size: 1.5rem;
            font-weight: 600;
            color: var(--primary);
            display: flex;
            align-items: center;
            gap: 0.75rem;
        }

        .form-title i {
            font-size: 1.25rem;
        }

        .back-link {
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            color: var(--primary);
            text-decoration: none;
            font-weight: 500;
            font-size: 0.95rem;
            transition: var(--transition);
        }

        .back-link:hover {
            color: var(--primary-dark);
            text-decoration: underline;
        }

        .form-body {
            padding: 1.5rem;
        }

        .form-group {
            margin-bottom: 1.5rem;
        }

        .form-label {
            display: block;
            margin-bottom: 0.5rem;
            font-weight: 500;
            color: var(--dark);
        }

        .required:after {
            content: " *";
            color: var(--danger);
        }

        .form-control {
            width: 100%;
            padding: 0.75rem 1rem;
            border: 1px solid var(--gray-light);
            border-radius: var(--border-radius);
            font-family: inherit;
            font-size: 1rem;
            transition: var(--transition);
            background-color: var(--light);
        }

        .form-control:focus {
            outline: none;
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(79, 70, 229, 0.1);
        }

        textarea.form-control {
            min-height: 150px;
            resize: vertical;
        }

        /* File Upload Styles */
        .file-upload {
            position: relative;
        }

        .file-upload-input {
            position: absolute;
            width: 1px;
            height: 1px;
            padding: 0;
            margin: -1px;
            overflow: hidden;
            clip: rect(0, 0, 0, 0);
            border: 0;
        }

        .file-upload-label {
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            padding: 2rem;
            border: 2px dashed var(--gray-light);
            border-radius: var(--border-radius);
            background-color: var(--light);
            cursor: pointer;
            transition: var(--transition);
            text-align: center;
        }

        .file-upload-label:hover {
            border-color: var(--primary);
            background-color: var(--primary-light);
        }

        .file-upload-icon {
            font-size: 2rem;
            color: var(--primary);
            margin-bottom: 1rem;
        }

        .file-upload-text {
            display: flex;
            flex-direction: column;
            gap: 0.25rem;
        }

        .file-upload-text strong {
            font-weight: 600;
            color: var(--dark);
        }

        .file-upload-text span {
            font-size: 0.875rem;
            color: var(--gray);
        }

        .file-name {
            margin-top: 0.75rem;
            font-size: 0.875rem;
            color: var(--primary);
            display: flex;
            align-items: center;
            gap: 0.5rem;
            display: none;
        }

        .file-name i {
            cursor: pointer;
        }

        /* Button Styles */
        .btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            padding: 0.75rem 1.5rem;
            border-radius: var(--border-radius);
            font-size: 1rem;
            font-weight: 500;
            cursor: pointer;
            transition: var(--transition);
            border: none;
            gap: 0.5rem;
        }

        .btn-primary {
            background-color: var(--primary);
            color: white;
        }

        .btn-primary:hover {
            background-color: var(--primary-dark);
            transform: translateY(-1px);
            box-shadow: var(--shadow-md);
        }

        .form-footer {
            display: flex;
            justify-content: flex-end;
            margin-top: 2rem;
            padding-top: 1.5rem;
            border-top: 1px solid var(--gray-light);
        }

        /* Responsive Styles */
        @media (min-width: 640px) {
            .container {
                padding: 3rem 1.5rem;
            }
            
            .form-header {
                flex-direction: row;
                align-items: center;
                justify-content: space-between;
            }
            
            .file-upload-label {
                flex-direction: row;
                text-align: left;
                padding: 1.5rem;
            }
            
            .file-upload-icon {
                margin-bottom: 0;
                margin-right: 1.5rem;
            }
        }

        @media (min-width: 768px) {
            .form-body {
                padding: 2rem;
            }
        }

        /* Animation */
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(5px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .animate-fade {
            animation: fadeIn 0.3s ease-out;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="form-card">
            <div class="form-header">
                <h1 class="form-title">
                    <i class="fas fa-exclamation-circle"></i>
                    Submit New Complaint
                </h1>
                <a href="student-dashboard.jsp" class="back-link">
                    <i class="fas fa-arrow-left"></i> Back to Dashboard
                </a>
            </div>
            
            <div class="form-body">
                <form action="submitComplaint" method="post" enctype="multipart/form-data">
                    <div class="form-group animate-fade">
                        <label for="title" class="form-label required">Title</label>
                        <input type="text" id="title" name="title" class="form-control" 
                               required placeholder="Brief summary of your complaint">
                    </div>
                    
                    <div class="form-group animate-fade" style="animation-delay: 0.1s">
                        <label for="description" class="form-label required">Description</label>
                        <textarea id="description" name="description" class="form-control" 
                                  required placeholder="Please provide detailed information about your complaint..."></textarea>
                    </div>
                    
                    <div class="form-group animate-fade" style="animation-delay: 0.2s">
                        <label class="form-label">Attachment (Optional)</label>
                        <div class="file-upload">
                            <input type="file" id="file" name="file" class="file-upload-input" 
                                   accept="image/*,.pdf,.doc,.docx,.xls,.xlsx,.ppt,.pptx,.txt">
                            <label for="file" class="file-upload-label">
                                <i class="fas fa-cloud-upload-alt file-upload-icon"></i>
                                <div class="file-upload-text">
                                    <strong>Click to upload files</strong>
                                    <span>Supports images, PDFs, and documents (Max 10MB)</span>
                                </div>
                            </label>
                            <div id="file-name" class="file-name">
                                <span id="file-name-text"></span>
                                <i class="fas fa-times" id="clear-file" title="Remove file"></i>
                            </div>
                        </div>
                    </div>
                    
                    <div class="form-footer animate-fade" style="animation-delay: 0.3s">
                        <button type="submit" class="btn btn-primary">
                            <i class="fas fa-paper-plane"></i> Submit Complaint
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script>
        document.addEventListener('DOMContentLoaded', function() {
            const fileInput = document.getElementById('file');
            const fileNameElement = document.getElementById('file-name-text');
            const fileDisplay = document.getElementById('file-name');
            const clearFileBtn = document.getElementById('clear-file');
            
            // Show selected file name
            fileInput.addEventListener('change', function(e) {
                if (e.target.files.length > 0) {
                    fileNameElement.textContent = e.target.files[0].name;
                    fileDisplay.style.display = 'flex';
                }
            });
            
            // Clear file selection
            clearFileBtn.addEventListener('click', function(e) {
                e.preventDefault();
                fileInput.value = '';
                fileDisplay.style.display = 'none';
            });
            
            // Form validation could be added here
        });
    </script>
</body>
</html>