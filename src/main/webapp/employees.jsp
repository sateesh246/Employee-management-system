<%@ page import="java.util.* , com.flm.model.*" language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Employee Management - Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #f8f9fa;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .navbar {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        .navbar-brand {
            font-weight: 700;
            font-size: 1.5rem;
        }
        .welcome-section {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 2rem 0;
            margin-bottom: 2rem;
        }
        .dashboard-card {
            background: white;
            border-radius: 15px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.08);
            padding: 2rem;
            margin-bottom: 2rem;
        }
        .employee-table {
            background: white;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0,0,0,0.08);
        }
        .table thead th {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            font-weight: 600;
            padding: 1rem;
        }
        .table tbody td {
            padding: 1rem;
            vertical-align: middle;
            border-bottom: 1px solid #e9ecef;
        }
        .btn-action {
            padding: 0.375rem 0.75rem;
            border-radius: 8px;
            font-size: 0.875rem;
            margin: 0 0.25rem;
            transition: all 0.2s ease;
        }
        .btn-update {
            background-color: #28a745;
            border-color: #28a745;
            color: white;
        }
        .btn-update:hover {
            background-color: #218838;
            transform: translateY(-1px);
        }
        .btn-delete {
            background-color: #dc3545;
            border-color: #dc3545;
            color: white;
        }
        .btn-delete:hover {
            background-color: #c82333;
            transform: translateY(-1px);
        }
        .btn-add-employee {
            background: linear-gradient(135deg, #28a745 0%, #20c997 100%);
            border: none;
            border-radius: 10px;
            padding: 0.75rem 1.5rem;
            font-weight: 600;
            transition: transform 0.2s ease;
        }
        .btn-add-employee:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(40, 167, 69, 0.4);
        }
        .stats-card {
            background: white;
            border-radius: 15px;
            padding: 1.5rem;
            text-align: center;
            box-shadow: 0 5px 15px rgba(0,0,0,0.08);
            transition: transform 0.2s ease;
        }
        .stats-card:hover {
            transform: translateY(-5px);
        }
        .stats-icon {
            font-size: 2.5rem;
            margin-bottom: 1rem;
        }
        .stats-number {
            font-size: 2rem;
            font-weight: 700;
            color: #495057;
        }
        .stats-label {
            color: #6c757d;
            font-size: 0.9rem;
        }
        .empty-state {
            text-align: center;
            padding: 3rem;
            color: #6c757d;
        }
        .empty-state i {
            font-size: 4rem;
            margin-bottom: 1rem;
            opacity: 0.5;
        }
    </style>
</head>
<body>
    <!-- Navigation -->
    <nav class="navbar navbar-expand-lg navbar-dark">
        <div class="container">
            <a class="navbar-brand" href="#">
                <i class="fas fa-building me-2"></i>TeaSea Company
            </a>
            <div class="navbar-nav ms-auto">
                <span class="navbar-text me-3">
                    <i class="fas fa-user-circle me-2"></i>Welcome, <%= session.getAttribute("email") %>
                </span>
                <a class="btn btn-outline-light btn-sm" href="logout">
                    <i class="fas fa-sign-out-alt me-1"></i>Logout
                </a>
            </div>
        </div>
    </nav>

    <!-- Welcome Section -->
    <div class="welcome-section">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-md-8">
                    <h1 class="mb-2">Employee Management Dashboard</h1>
                    <p class="mb-0">Manage your workforce efficiently and effectively</p>
                </div>
                <div class="col-md-4 text-end">
                    <a href="addEmployee.jsp" class="btn btn-light btn-add-employee">
                        <i class="fas fa-plus me-2"></i>Add New Employee
                    </a>
                </div>
            </div>
        </div>
    </div>

    <div class="container">
        <!-- Statistics Cards -->
        <div class="row mb-4">
            <% 
                List<Employee> empList = (List<Employee>) request.getAttribute("empList");
                int totalEmployees = empList != null ? empList.size() : 0;
                double avgSalary = 0;
                if (empList != null && !empList.isEmpty()) {
                    avgSalary = empList.stream().mapToDouble(Employee::getSalary).average().orElse(0);
                }
            %>
            <div class="col-md-4 mb-3">
                <div class="stats-card">
                    <i class="fas fa-users stats-icon text-primary"></i>
                    <div class="stats-number"><%= totalEmployees %></div>
                    <div class="stats-label">Total Employees</div>
                </div>
            </div>
            <div class="col-md-4 mb-3">
                <div class="stats-card">
                    <i class="fas fa-dollar-sign stats-icon text-success"></i>
                    <div class="stats-number">$<%= String.format("%.0f", avgSalary) %></div>
                    <div class="stats-label">Average Salary</div>
                </div>
            </div>
            <div class="col-md-4 mb-3">
                <div class="stats-card">
                    <i class="fas fa-chart-line stats-icon text-info"></i>
                    <div class="stats-number"><%= totalEmployees > 0 ? "Active" : "Inactive" %></div>
                    <div class="stats-label">System Status</div>
                </div>
            </div>
        </div>

        <!-- Employee Table -->
        <div class="employee-table">
            <% if (empList != null && !empList.isEmpty()) { %>
                <table class="table table-hover mb-0">
                    <thead>
                        <tr>
                            <th><i class="fas fa-id-badge me-2"></i>Employee ID</th>
                            <th><i class="fas fa-user me-2"></i>Name</th>
                            <th><i class="fas fa-birthday-cake me-2"></i>Age</th>
                            <th><i class="fas fa-envelope me-2"></i>Email</th>
                            <th><i class="fas fa-phone me-2"></i>Phone</th>
                            <th><i class="fas fa-dollar-sign me-2"></i>Salary</th>
                            <th><i class="fas fa-cogs me-2"></i>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for(Employee emp : empList) { %>
                            <tr>
                                <td><span class="badge bg-primary">#<%= emp.getEmpId() %></span></td>
                                <td><strong><%= emp.getName() %></strong></td>
                                <td><%= emp.getAge() %> years</td>
                                <td><%= emp.getEmail() %></td>
                                <td><%= emp.getPhone_number() %></td>
                                <td><strong>$<%= emp.getSalary() %></strong></td>
                                <td>
                                    <a href="updateEmp.jsp?id=<%= emp.getEmpId() %>" 
                                       class="btn btn-update btn-action" title="Update Employee">
                                        <i class="fas fa-edit"></i>
                                    </a>
                                    <a href="delete?id=<%= emp.getEmpId() %>" 
                                       class="btn btn-delete btn-action" 
                                       onclick="return confirm('Are you sure you want to delete this employee?')"
                                       title="Delete Employee">
                                        <i class="fas fa-trash"></i>
                                    </a>
                                </td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>
            <% } else { %>
                <div class="empty-state">
                    <i class="fas fa-users"></i>
                    <h4>No Employees Found</h4>
                    <p>Start by adding your first employee to the system.</p>
                    <a href="addEmployee.jsp" class="btn btn-primary">
                        <i class="fas fa-plus me-2"></i>Add First Employee
                    </a>
                </div>
            <% } %>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Add smooth scrolling and animations
        document.addEventListener('DOMContentLoaded', function() {
            // Animate stats cards on load
            const statsCards = document.querySelectorAll('.stats-card');
            statsCards.forEach((card, index) => {
                setTimeout(() => {
                    card.style.opacity = '0';
                    card.style.transform = 'translateY(20px)';
                    card.style.transition = 'all 0.5s ease';
                    setTimeout(() => {
                        card.style.opacity = '1';
                        card.style.transform = 'translateY(0)';
                    }, 100);
                }, index * 100);
            });
        });
    </script>
</body>
</html>