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
<title>Generate Reports - SDAC Mart</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
<script
	src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.5.1/jspdf.umd.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf-autotable/3.5.15/jspdf.plugin.autotable.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/xlsx/0.17.5/xlsx.full.min.js"></script>

<style>
/* Theme Variables */
:root {
	--dark-bg: #f3f4f6;
	--card-bg: #ffffff;
	--accent-color: #3b82f6;
	--text-primary: #111827;
	--text-secondary: #4b5563;
	--border-color: rgba(0, 0, 0, 0.1);
	--hover-bg: rgba(59, 130, 246, 0.1);
}

/* Base Styles */
body {
	background-color: var(--dark-bg);
	color: var(--text-primary);
	font-family: 'Inter', sans-serif;
	transition: all 0.3s ease;
}

/* Sidebar Styles */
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

.nav-link {
	color: var(--text-secondary);
	padding: 0.75rem 1rem;
	border-radius: 0.5rem;
	margin-bottom: 0.5rem;
	transition: all 0.3s ease;
}

.nav-link:hover, .nav-link.active {
	background-color: var(--hover-bg);
	color: var(--accent-color);
}

/* Main Content Styles */
.main-content {
	margin-left: 250px;
	padding: 2rem;
}

.card {
	background-color: var(--card-bg);
	color: rgb(75, 163, 159);
	border: none;
	border-radius: 1rem;
	margin-bottom: 1.5rem;
	transition: all 0.3s ease;
}

/* Report Options Styles */
.report-option {
	background-color: var(--card-bg);
	border: 1px solid var(--border-color);
	border-radius: 1rem;
	padding: 1.5rem;
	cursor: pointer;
	transition: all 0.3s ease;
}

.report-option:hover {
	transform: translateY(-5px);
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
}

.report-option.selected {
	border-color: var(--accent-color);
	background-color: var(--hover-bg);
}

.format-option {
	display: flex;
	align-items: center;
	gap: 1rem;
	padding: 1rem;
	border: 1px solid var(--border-color);
	border-radius: 0.5rem;
	cursor: pointer;
	transition: all 0.3s ease;
}

.format-option:hover {
	background-color: var(--hover-bg);
}

.format-option.selected {
	border-color: var(--accent-color);
	background-color: var(--hover-bg);
}

.format-icon {
	font-size: 1.5rem;
	color: var(--text-secondary);
}

.generate-btn {
	background-color: var(--accent-color);
	color: white;
	border: none;
	border-radius: 0.5rem;
	padding: 0.75rem 1.5rem;
	transition: all 0.3s ease;
}

.generate-btn:hover {
	opacity: 0.9;
	transform: translateY(-2px);
}

.form-select {
	background-color: var(--card-bg);
	border: 1px solid var(--border-color);
	color: var(--text-primary);
	transition: all 0.3s ease;
}

.form-select:focus {
	background-color: var(--card-bg);
	border-color: var(--accent-color);
	box-shadow: none;
}

/* Theme Toggle */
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

.theme-toggle:hover {
	transform: scale(1.1);
}

.hidden-table {
	display: none;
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
            <a href="algorithm.jsp" class="nav-link"> <i class="fas fa-chart-line me-2"></i>Algorithms</a>
            <a href="usermanagement.jsp" class="nav-link"> <i class="fas fa-shopping-cart me-2"></i>User Management</a>
            <a href="prodManagement.jsp" class="nav-link"> <i class="fas fa-th me-2"></i>Product Management</a>
            <a href="report.jsp" class="nav-link active"> <i class="fas fa-laptop me-2"></i>Generate Reports</a>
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
		<div class="container-fluid">
			<h4 class="mb-4">Generate Reports</h4>

			<div class="row">
				<div class="col-md-10">
					<div class="card">
						<div class="card-body">
							<h5 class="card-title mb-4">Select Algorithm Report</h5>

							<div class="mb-4">
								<select class="form-select" id="algorithmSelect">
									<option selected disabled>Choose an algorithm...</option>
									<option value="st">Sales Trend</option>
									<option value="abc">ABC Classification</option>
									<option value="pp">Product Profitibaility</option>
									<option value="it">Inventory Turnover</option>
									<option value="df">Demand Forecast</option>
								</select>
							</div>

							<h5 class="mb-3">Select Format</h5>
							<div class="row g-3 mb-4">
								<div class="col-md-6">
									<div class="format-option"
										onclick="selectFormat(this, 'excel')">
										<i class="fas fa-file-excel format-icon text-success"></i>
										<div>
											<h6 class="mb-1">Excel Report</h6>
											<small class="text-secondary">Download as .xlsx file</small>
										</div>
									</div>
								</div>
								<div class="col-md-6">
									<div class="format-option" onclick="selectFormat(this, 'pdf')">
										<i class="fas fa-file-pdf format-icon text-danger"></i>
										<div>
											<h6 class="mb-1">PDF Report</h6>
											<small class="text-secondary">Download as .pdf file</small>
										</div>
									</div>
								</div>
							</div>

							<button class="generate-btn" onclick="generateReport()">
								<i class="fas fa-download me-2"></i>Generate Report
							</button>

									<div class="table-responsive" id="resultTable">
										<div id="hiddenTables" class="hidden-table">
											<div id="abcTable">
												<table>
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
														ap.setAdminId(Integer.parseInt(String.valueOf(s.getAttribute("id"))));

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
											</div>

											<div id="inventoryTable">
												<table>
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
											</div>

											<div id="profitabilityTable">
												<table>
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
											</div>

											<div id="salesTrendTable">
												<table>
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
											</div>

											<div id="demandForecastTable">
												<table>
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
								</div>
							</div>
						</div>
					</div>


				</div>
	</main>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

	<script>
        let selectedFormat = null;

        function selectFormat(element, format) {
            document.querySelectorAll('.format-option').forEach(opt => {
                opt.classList.remove('selected');
            });
            
            element.classList.add('selected');
            selectedFormat = format;
        }

        function generateReport() {
            const algorithm = document.getElementById('algorithmSelect').value;
            if (!algorithm || !selectedFormat) {
                alert('Please select both an algorithm and a format');
                return;
            }

            const tableId = getTableIdForAlgorithm(algorithm);
            console.log(tableId)
            const table = document.querySelector("#"+ tableId+ " table");
            console.log(table);

            if (selectedFormat === 'excel') {
                generateExcelReport(table, getAlgorithmName(algorithm));
            } else if (selectedFormat === 'pdf') {
                generatePdfReport(table, getAlgorithmName(algorithm));
            }
        }

        function getTableIdForAlgorithm(algorithmValue) {
        	console.log(algorithmValue)
            const tableMapping = {
                'st': 'salesTrendTable',
                'abc': 'abcTable',
                'pp': 'profitabilityTable',
                'it': 'inventoryTable',
                'df': 'demandForecastTable'
            };
        	console.log(tableMapping[algorithmValue])
            return tableMapping[algorithmValue];
        }

        function getAlgorithmName(algorithmValue) {
        	console.log(algorithmValue)
            const nameMapping = {
                'st': 'Sales Trend',
                'abc': 'ABC Classification',
                'pp': 'Product Profitability',
                'it': 'Inventory Turnover',
                'df': 'Demand Forecast'
            };
            return nameMapping[algorithmValue];
        }

        function generateExcelReport(table, algorithmName) {
            const wb = XLSX.utils.table_to_book(table);
            XLSX.writeFile(wb, `${algorithmName}_Report.xlsx`);
        }

        function generatePdfReport(table, algorithmName) {
        	console.log(table, algorithmName);
            const { jsPDF } = window.jspdf;
            const doc = new jsPDF();
            
            doc.text(algorithmName + ' Report', 10, 10);
            doc.autoTable({ html: table, startY: 20 });
            doc.save(`${algorithmName}_Report.pdf`);
        }
    </script>

</body>
</html>