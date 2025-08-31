<%@page import="model.DemandForecasting"%>
<%@page import="model.SalesTrendAnalysis"%>
<%@page import="model.ProductProfitability"%>
<%@page import="model.InventoryTurnover"%>
<%@page import="model.AbcClassification"%>
<%@page import="java.util.List"%>
<%@page import="model.AlgorithmPojo"%>
<%@page import="implementors.Algorithms"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Algorithm Dashboard</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
<style>
:root {
	--dark-bg: #f3f4f6;
	--card-bg: #ffffff;
	--accent-color: #3b82f6;
	--text-primary: #111827;
	--text-secondary: #4b5563;
}

body {
	background-color: var(--dark-bg);
	color: var(--text-primary);
	font-family: 'Inter', sans-serif;
	transition: all 0.3s ease;
}

.sidebar {
	background-color: var(--card-bg);
	min-height: 100vh;
	width: 250px;
	position: fixed;
	left: 0;
	top: 0;
	padding: 1rem;
	transition: background-color 0.3s ease;
}

.main-content {
	margin-left: 250px;
	padding: 2rem;
}

.nav-link {
	color: var(--text-secondary);
	padding: 0.75rem 1rem;
	border-radius: 0.5rem;
	margin-bottom: 0.5rem;
	transition: all 0.3s ease;
}

.nav-link:hover, .nav-link.active {
	background-color: rgba(59, 130, 246, 0.1);
	color: var(--accent-color);
}

.card {
	background-color: var(--card-bg);
	color: rgb(76, 91, 100);
	border: none;
	border-radius: 1rem;
	margin-bottom: 1.5rem;
	transition: all 0.3s ease;
}

.card:hover {
	transform: translateY(-5px);
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
}

.theme-toggle {
	position: fixed;
	top: 20px;
	right: 20px;
	z-index: 1000;
	padding: 10px;
	border-radius: 50%;
	width: 45px;
	height: 45px;
	background-color: var(--card-bg);
	border: none;
	color: var(--text-primary);
	cursor: pointer;
	transition: all 0.3s ease;
	display: flex;
	align-items: center;
	justify-content: center;
}

.table {
	color: var(--text-primary);
}

.table thead th {
	color: var(--text-secondary);
}

.sidebar {
    display: flex;
    flex-direction: column;
    min-height: 100vh;
}

.nav-link.logout-link {
    margin-top: auto;
    color: #dc3545; /* Optional: red color to highlight logout */
}

.nav-link.logout-link:hover {
    background-color: rgba(220, 53, 69, 0.1);
}
</style>
</head>
<body>
	<!-- Sidebar -->
    <nav class="sidebar">
        <div class="mb-4">
            <h3>SDAC Mart</h3>
        </div>
        <div class="nav flex-column">
            <a href="dashboard.jsp" class="nav-link"> <i class="fas fa-home me-2"></i>Dashboard</a>
            <a href="algorithm.jsp" class="nav-link active"> <i class="fas fa-chart-line me-2"></i>Algorithms</a>
            <a href="usermanagement.jsp" class="nav-link"> <i class="fas fa-shopping-cart me-2"></i>User Management</a>
            <a href="prodManagement.jsp" class="nav-link"> <i class="fas fa-th me-2"></i>Product Management</a>
            <a href="report.jsp" class="nav-link"> <i class="fas fa-laptop me-2"></i>Generate Reports</a>
            <a href="displayfeedback.jsp" class="nav-link"> <i class="fas fa-credit-card me-2"></i>Feedbacks</a>
        </div>
        		<div class="nav flex-column mt-auto">
			<a href="login.jsp" class="nav-link logout-link"> <i
				class="fas fa-sign-out-alt me-2"></i>Logout
			</a>
		</div>
    </nav>

	<!-- Main Content -->
	<main class="main-content">
		<!-- Header Section -->
		<div class="header-section mb-4">
			<h4>Algorithm Analytics Dashboard</h4>
		</div>

		<!-- Algorithm Selection Card -->
		<div class="card">
			<div class="card-body">
				<h5 class="card-title mb-4">Algorithm Selection</h5>
				<div class="row">
					<div class="col-md-6">
						<select class="form-select mb-3" id="algorithmSelect">
							<option value="st">Sales Trend Analysis</option>
							<option value="pp">Product Profitability</option>
							<option value="abc">ABC Classification</option>
							<option value="it">Inventory Turnover</option>
							<option value="df">Demand Forecasting</option>
						</select>
					</div>
					<div class="col-md-6">
						<button class="btn btn-primary btn-run" onclick="generateTable()">Run
							Analysis</button>
					</div>
				</div>
			</div>
		</div>

		<!-- Results Card -->
		<div class="card">
			<div class="card-body">
				<h5 class="card-title mb-4">Analysis Results</h5>
				<div class="mb-3">
					<input type="text" id="searchInput" class="form-control"
						placeholder="Search products by name...">
				</div>
				<div class="table-responsive" id="resultTable">
					<table class="table">
						<!-- Table will be generated here -->
						<thead>
							<tr>
								<th>Product ID</th>
								<th>Total Sales</th>
								<th>Category</th>
								<th>Cumulative Percentage</th>
							</tr>
						</thead>
						<tbody>
							<%
							Algorithms algorithms = new Algorithms();
							AlgorithmPojo ap = new AlgorithmPojo();
							HttpSession s = request.getSession();
							ap.setAdminId(Integer.parseInt(String.valueOf(s.getAttribute("id")))); // Replace with actual admin ID

							List<AbcClassification> classifications = algorithms.abcClassification(ap);

							for (AbcClassification classification : classifications) {
							%>
							<tr>
								<td><%=classification.getProductId()%></td>
								<td><%=classification.getTotalSales()%></td>
								<td><%=classification.getCategory()%></td>
								<td><%=classification.getcPercentage()%></td>
							</tr>
							<%
							}
							%>
						</tbody>


					</table>


					<table class="table">
						<thead>
							<tr>
								<th>Product ID</th>
								<th>Product Name</th>
								<th>COGS</th>
								<th>Average Inventory</th>
								<th>Turnover Ratio</th>
							</tr>
						</thead>
						<tbody>
							<%
							List<InventoryTurnover> inventoryTurnovers = algorithms.inventoryTurnover(ap);

							for (InventoryTurnover turnover : inventoryTurnovers) {
							%>
							<tr>
								<td><%=turnover.getProductId()%></td>
								<td><%=turnover.getProductName()%></td>
								<td><%=turnover.getCogs()%></td>
								<td><%=turnover.getAverageInventory()%></td>
								<td><%=turnover.getTurnoverRatio()%></td>
							</tr>
							<%
							}
							%>
						</tbody>
					</table>

					<table class="table">
						<thead>
							<tr>
								<th>Product ID</th>
								<th>Product Name</th>
								<th>Total Quantity Sold</th>
								<th>Cost Price</th>
								<th>Selling Price</th>
								<th>Total Costs</th>
								<th>Total Revenue</th>
								<th>Total Profit</th>
								<th>Profitability %</th>
							</tr>
						</thead>
						<tbody>
							<%
							List<ProductProfitability> productProfitabilities = algorithms.productProfitability(ap);

							for (ProductProfitability profitability : productProfitabilities) {
							%>
							<tr>
								<td><%=profitability.getProductId()%></td>
								<td><%=profitability.getProductName()%></td>
								<td><%=profitability.getTotalQuantitySold()%></td>
								<td><%=profitability.getCostPrice()%></td>
								<td><%=profitability.getSellingPrice()%></td>
								<td><%=profitability.getTotalCosts()%></td>
								<td><%=profitability.getTotalRevenue()%></td>
								<td><%=profitability.getTotalProfit()%></td>
								<td><%=profitability.getProfitabilityPercentage()%></td>
							</tr>
							<%
							}
							%>
						</tbody>
					</table>

					<table class="table">
						<thead>
							<tr>
								<th>Sales Month</th>
								<th>Product Name</th>
								<th>Total Quantity Sold</th>
								<th>Total Revenue</th>
							</tr>
						</thead>
						<tbody>
							<%
							List<SalesTrendAnalysis> salesTrends = algorithms.salesTrendAnalysis(ap);

							for (SalesTrendAnalysis trend : salesTrends) {
							%>
							<tr>
								<td><%=trend.getSalesMonth()%></td>
								<td><%=trend.getProductName()%></td>
								<td><%=trend.getTotalQuantitySold()%></td>
								<td><%=trend.getTotalRevenue()%></td>
							</tr>
							<%
							}
							%>
						</tbody>
					</table>

					<table class="table">
						<thead>
							<tr>
								<th>Product Id</th>
								<th>Product Name</th>
								<th>Forecast Month</th>
								<th>Forecast Quantity</th>
							</tr>
						</thead>
						<tbody>
							<%
							List<DemandForecasting> df = algorithms.demandForecasting(ap);

							for (DemandForecasting trend : df) {
							%>
							<tr>
								<td><%=trend.getProductId()%></td>
								<td><%=trend.getProductName()%></td>
								<td><%=trend.getForecastMonth()%></td>
								<td><%=trend.getForecastQuantity()%></td>
							</tr>
							<%
							}
							%>
						</tbody>
					</table>
				</div>
			</div>
		</div>
	</main>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
	<script>
	
  	    // Function to generate and show table based on selected algorithm
  	    function generateTable() {
      let child = 'nth-child(4)';
  	        // Hide all tables first
  	        const tables = document.querySelectorAll('#resultTable table');
  	        tables.forEach(table => table.style.display = 'none');

  	        // Get selected algorithm
  	        const algorithmSelect = document.getElementById('algorithmSelect');
  	        const selectedAlgo = algorithmSelect.value;


  	        // Show corresponding table
  	        switch(selectedAlgo) {
  	            case 'st':
  	            	child = 'nth-child(4)';
  	                document.querySelector('#resultTable table:nth-child(4)').style.display = 'table';
  	                break;
  	            case 'pp':
  	            	child = 'nth-child(3)';
  	                document.querySelector('#resultTable table:nth-child(3)').style.display = 'table';
  	                break;
  	            case 'abc':
  	            	child = 'first-child';
  	                document.querySelector('#resultTable table:first-child').style.display = 'table';
  	                break;
  	            case 'it':
  	            	child = 'nth-child(2)';
  	                document.querySelector('#resultTable table:nth-child(2)').style.display = 'table';
  	                break;
  	            case 'df':
  	            	child = 'nth-child(5)';
  	                document.querySelector('#resultTable table:nth-child(5)').style.display = 'table';
  	                break;
  	            default:
  	                console.error('Invalid algorithm selection');
  	        }
  	        
  	        const searchInput = document.getElementById('searchInput');
  	        const productsTable = document.querySelector('#resultTable table:' + child);
  	        const tableRows = productsTable.querySelectorAll('#resultTable table:' + child + ' tbody tr');
  	        console.log(child, productsTable, tableRows)

  	        searchInput.addEventListener('keyup', function() {
  	            const searchTerm = this.value.toLowerCase();

  	            tableRows.forEach(row => {
  	console.log(row.querySelector('td:nth-child(2)').textContent.toLowerCase())
  	                const productName = row.querySelector('td:nth-child(2)').textContent.toLowerCase();
  	                
  	                if (productName.includes(searchTerm)) {
  	                    row.style.display = '';
  	                } else {
  	                    row.style.display = 'none';
  	                }
  	            });
  	        });
  	    }

  	    // Attach event listener to Run Analysis button
  	    const runButton = document.querySelector('.btn-run');
  	    runButton.addEventListener('click', generateTable);

  	    // Initial setup: hide all tables except first one
  	    const tables = document.querySelectorAll('#resultTable table');
  	    tables.forEach((table, index) => {
  	        table.style.display =  'none';
  	    });
  	    

  	
  </script>
</body>
</html>