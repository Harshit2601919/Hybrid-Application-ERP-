<%@page import="implementors.Algorithms"%>
<%@page import="java.util.ArrayList"%>
<%@page import="java.util.Set"%>
<%@page import="java.util.TreeSet"%>
<%@page import="model.DemandForecasting"%>
<%@page import="model.SalesTrendAnalysis"%>
<%@page import="model.ProductProfitability"%>
<%@page import="model.InventoryTurnover"%>
<%@page import="java.util.HashMap"%>
<%@page import="java.util.Map"%>
<%@page import="model.AbcClassification"%>
<%@page import="java.util.List"%>
<%@page import="model.AlgorithmPojo"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%
HttpSession s = request.getSession();
if (s == null || s.getAttribute("id") == null) {
	response.sendRedirect("login.jsp");
	return;
}
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Admin Dashboard</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
<style>
:root {
	/* Default dark theme variables */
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
	z-index: 1000;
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
	color: var(--text-primary);
	border: none;
	border-radius: 1rem;
	margin-bottom: 1.5rem;
	position: relative;
	transition: all 0.3s ease;
	box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
	overflow: hidden;
}

.card.zoomed {
	position: fixed;
	top: 50%;
	left: 50%;
	transform: translate(-50%, -50%) scale(1.2); /* Reduce the scale */
	width: 60%; /* Adjust the width */
	height: 60%; /* Adjust the height */
	z-index: 1100;
	box-shadow: 0 10px 20px rgba(0, 0, 0, 0.5);
	overflow: auto;
}

.chart-container {
	height: 300px;
	position: relative;
}

.zoom-icon {
	position: absolute;
	top: 15px;
	right: 15px;
	cursor: pointer;
	z-index: 10;
	color: var(--text-secondary);
	transition: color 0.3s ease;
	opacity: 0;
}

.card:hover .zoom-icon {
	opacity: 1;
}

.zoom-icon:hover {
	color: var(--accent-color);
}

.pie-chart-container {
	height: 300px;
	position: relative;
}

.overlay {
	position: fixed;
	top: 0;
	left: 0;
	width: 100%;
	height: 100%;
	background-color: rgba(0, 0, 0, 0.5);
	z-index: 1050;
	display: none;
}

.theme-toggle {
	position: fixed;
	top: 15px;
	right: 15px;
	background: none;
	border: none;
	color: var(--text-primary);
	font-size: 1.5rem;
	z-index: 1100;
	cursor: pointer;
}

.stat-card {
	display: flex;
	flex-direction: column;
	justify-content: center;
	align-items: center;
	text-align: center;
	padding: 1rem;
}

.stat-card h5 {
	margin-bottom: 0.5rem;
	color: var(--accent-color);
}

.table-container {
	max-height: 300px; /* Adjust the height as needed */
	overflow-y: auto; /* Enable vertical scrolling */
}

.table-container table {
	width: 100%; /* Ensure the table takes full width of the container */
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
			<a href="dashboard.jsp" class="nav-link active"> <i
				class="fas fa-home me-2"></i>Dashboard
			</a> <a href="algorithm.jsp" class="nav-link"> <i
				class="fas fa-chart-line me-2"></i>Algorithms
			</a> <a href="usermanagement.jsp" class="nav-link"> <i
				class="fas fa-shopping-cart me-2"></i>User Management
			</a> <a href="prodManagement.jsp" class="nav-link"> <i
				class="fas fa-th me-2"></i>Product Management
			</a> <a href="report.jsp" class="nav-link"> <i
				class="fas fa-laptop me-2"></i>Generate Reports
			</a> <a href="displayfeedback.jsp" class="nav-link"> <i
				class="fas fa-credit-card me-2"></i>Feedbacks
			</a>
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
		<div class="header-section mb-4 flex my-3">
			<img src="https://avatar.iran.liara.run/public" alt="Profile"
				class="profile-img rounded-circle"
				style="width: 50px; height: 50px;">
			<h4 class="mb-0">Welcome!</h4>
		</div>

		<!-- Charts Section -->
		<div class="row">
			<!-- Monthly Revenue Pie Chart -->
			<div class="col-md-6">
				<div class="card zoomable-card" id="monthlyRevenueCard">
					<div class="zoom-icon">
						<i class="fas fa-expand"></i>
					</div>
					<div class="card-body">
						<h5 class="card-title">ABC Classification</h5>
						<div class="chart-container pie-chart-container">
							<canvas id="pieChart"></canvas>
						</div>
					</div>
				</div>
			</div>

			<!-- Device Distribution Table -->
			<div class="col-md-6">
				<div class="card zoomable-card">
					<div class="zoom-icon">
						<i class="fas fa-expand"></i>
					</div>
					<div class="card-body">
						<h5 class="card-title">ABC Classification Results</h5>
						<div class="table-container">
							<table class="table table-striped table-hover">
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
									AlgorithmPojo apx = new AlgorithmPojo();
									apx.setAdminId(Integer.parseInt(String.valueOf(s.getAttribute("id")))); // Replace with actual admin ID

									List<AbcClassification> classifications = algorithms.abcClassification(apx);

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
					</div>
				</div>
			</div>
			<div class="col-md-6">
				<div class="card zoomable-card" id="monthlyRevenueCard">
					<div class="zoom-icon">
						<i class="fas fa-expand"></i>
					</div>
					<div class="card-body">
						<h5 class="card-title">Inventory Turnover</h5>
						<div class="chart-container pie-chart-container">
							<canvas id="lineChart"></canvas>
						</div>
					</div>
				</div>
			</div>
			<div class="col-md-6">
				<div class="card zoomable-card" id="monthlyRevenueCard">
					<div class="zoom-icon">
						<i class="fas fa-expand"></i>
					</div>
					<div class="card-body">
						<h5 class="card-title">Product Profitability</h5>
						<div class="chart-container pie-chart-container">
							<canvas id="pprofit"></canvas>
						</div>
					</div>
				</div>
			</div>
			<div class="col-md-6">
				<div class="card zoomable-card" id="monthlyRevenueCard">
					<div class="zoom-icon">
						<i class="fas fa-expand"></i>
					</div>
					<div class="card-body">
						<h5 class="card-title">Sales Trend</h5>
						<div class="chart-container pie-chart-container">
							<canvas id="quantityChart"></canvas>
						</div>
					</div>
				</div>
			</div>
			<div class="col-md-6">
				<div class="card zoomable-card" id="monthlyRevenueCard">
					<div class="zoom-icon">
						<i class="fas fa-expand"></i>
					</div>
					<div class="card-body">
						<h5 class="card-title">Revenue Trend</h5>
						<div class="chart-container pie-chart-container">
							<canvas id="revenueChart"></canvas>
						</div>
					</div>
				</div>
			</div>
			<div class="col-md-6">
				<div class="card zoomable-card" id="monthlyRevenueCard">
					<div class="zoom-icon">
						<i class="fas fa-expand"></i>
					</div>
					<div class="card-body">
						<h5 class="card-title">Demand Forecasting</h5>
						<div class="chart-container pie-chart-container">
							<canvas id="demandForecastChart"></canvas>
						</div>
					</div>
				</div>
			</div>
		</div>
	</main>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
	<script
		src="https://cdnjs.cloudflare.com/ajax/libs/Chart.js/2.9.4/Chart.min.js"></script>
	<script>
	
	<%!// Method to generate random colors
	private String getRandomColor() {
		String[] colors = {"rgba(54, 162, 235, 1)", "rgba(255, 99, 132, 1)", "rgba(75, 192, 192, 1)",
				"rgba(255, 206, 86, 1)", "rgba(153, 102, 255, 1)"};
		return colors[(int) (Math.random() * colors.length)];
	}%>
		
	<%AlgorithmPojo ap = new AlgorithmPojo();
int adminIdStr = (Integer) s.getAttribute("id");
ap.setAdminId(adminIdStr);
List<AbcClassification> lac = ap.abcClassification(ap);

Map<String, Integer> categoryCount = new HashMap<>();

for (AbcClassification abc : lac) {
	String category = abc.getCategory();
	categoryCount.put(category, categoryCount.getOrDefault(category, 0) + 1);
}

StringBuilder labels = new StringBuilder("[");
StringBuilder data = new StringBuilder("[");
StringBuilder colors = new StringBuilder("[");

Map<String, String> categoryColors = new HashMap<>();
categoryColors.put("A", "#36A2EB"); // Blue
categoryColors.put("B", "#FF6384"); // Pink
categoryColors.put("C", "#FFCE56"); // Yellow

boolean first = true;
for (Map.Entry<String, Integer> entry : categoryCount.entrySet()) {
	if (!first) {
		labels.append(",");
		data.append(",");
		colors.append(",");
	}
	labels.append("'").append(entry.getKey()).append("'");
	data.append(entry.getValue());
	colors.append("'").append(categoryColors.getOrDefault(entry.getKey(), "#4BC0C0")).append("'");
	first = false;
}
labels.append("]");
data.append("]");
colors.append("]");

//Process the list of InventoryTurnover objects
List<InventoryTurnover> inventoryList = ap.inventoryTurnover(ap);// your list of InventoryTurnover objects

//Create JSON arrays for labels and data
StringBuilder labels1 = new StringBuilder("[");
StringBuilder turnoverData = new StringBuilder("[");

boolean first1 = true;
for (InventoryTurnover item : inventoryList) {
	if (!first1) {
		labels1.append(",");
		turnoverData.append(",");
	}
	labels1.append("'").append(item.getProductName()).append("'");
	turnoverData.append(String.format("%.2f", item.getTurnoverRatio()));

	first1 = false;
}
labels1.append("]");
turnoverData.append("]");

List<ProductProfitability> profitList = ap.productProfitability(ap);// your list of ProductProfitability objects

//Create JSON arrays for labels and data
StringBuilder labels2 = new StringBuilder("[");
StringBuilder profitData = new StringBuilder("[");

boolean first2 = true;
for (ProductProfitability product : profitList) {
	if (!first2) {
		labels2.append(",");
		profitData.append(",");
	}
	labels2.append("'").append(product.getProductName()).append("'");
	profitData.append(String.format("%.2f", product.getTotalProfit()));
	first2 = false;
}
labels2.append("]");
profitData.append("]");

// Process the list of SalesTrendAnalysis objects
List<SalesTrendAnalysis> trendList = ap.salesTrendAnalysis(ap); // your list of SalesTrendAnalysis objects

// Create JSON arrays for labels3 and data
StringBuilder labels3 = new StringBuilder("[");
StringBuilder quantityData = new StringBuilder("[");
StringBuilder revenueData = new StringBuilder("[");

boolean first3 = true;
for (SalesTrendAnalysis trend : trendList) {
	if (!first3) {
		labels3.append(",");
		quantityData.append(",");
		revenueData.append(",");
	}
	labels3.append("'").append(trend.getSalesMonth()).append("'");
	quantityData.append(trend.getTotalQuantitySold());
	revenueData.append(String.format("%.2f", trend.getTotalRevenue()));
	first3 = false;
}
labels3.append("]");
quantityData.append("]");
revenueData.append("]");

//Process the list of DemandForecasting objects
List<DemandForecasting> forecastList = ap.demandForecasting(ap);// your list of DemandForecasting objects

//Organize data by product
Map<String, List<Integer>> productForecastData = new HashMap<>();
Set<String> forecastMonths = new TreeSet<>();

for (DemandForecasting forecast : forecastList) {
	productForecastData.computeIfAbsent(forecast.getProductName(), k -> new ArrayList<>())
			.add(forecast.getForecastQuantity());
	forecastMonths.add(forecast.getForecastMonth());
}

//Prepare JSON data
StringBuilder labels7 = new StringBuilder("[");
StringBuilder datasets = new StringBuilder("[");

boolean firstMonth = true;
for (String month : forecastMonths) {
	if (!firstMonth) {
		labels7.append(",");
	}
	labels7.append("'").append(month).append("'");
	firstMonth = false;
}
labels7.append("]");

boolean firstProduct = true;
for (Map.Entry<String, List<Integer>> entry : productForecastData.entrySet()) {
	if (!firstProduct) {
		datasets.append(",");
	}
	datasets.append("{").append("label: '").append(entry.getKey()).append("',").append("data: [");

	boolean firstData = true;
	for (String month : forecastMonths) {
		if (!firstData) {
			datasets.append(",");
		}
		// Find forecast quantity for this product and month
		int quantity = 0;
		for (DemandForecasting forecast : forecastList) {
			if (forecast.getProductName().equals(entry.getKey()) && forecast.getForecastMonth().equals(month)) {
				quantity = forecast.getForecastQuantity();
				break;
			}
		}
		datasets.append(quantity);
		firstData = false;
	}

	datasets.append("],").append("borderColor: '").append(getRandomColor()).append("',").append("fill: false")
			.append("}");

	firstProduct = false;
}
datasets.append("]");%>
		// Pie Chart
		const pieCtx = document.getElementById('pieChart').getContext('2d');
		new Chart(pieCtx, {
			type : 'pie',
			data : {
				labels :
	<%=labels.toString()%>
		,
				datasets : [ {
					data :
	<%=data.toString()%>
		,
					backgroundColor :
	<%=colors.toString()%>
		} ]
			},
			options : {
				responsive : true,
				maintainAspectRatio : false,
				plugins : {
					title : {
						display : true,
						text : 'ABC Classification Distribution'
					},
					legend : {
						position : 'bottom'
					}
				}
			}
		});

		const lineCtx = document.getElementById('lineChart').getContext('2d');

		new Chart(lineCtx, {
			type : 'bar',
			data : {
				labels :
	<%=labels1.toString()%>
		,
				datasets : [ {
					label : 'Inventory Turnover Ratio',
					data :
	<%=turnoverData.toString()%>
		,
					backgroundColor : 'rgba(54, 162, 235, 0.5)',
					borderColor : 'rgba(54, 162, 235, 1)',
					borderWidth : 1
				} ]
			},
			options : {
				responsive : true,
				scales : {
					y : {
						beginAtZero : true,
						title : {
							display : true,
							text : 'Turnover Ratio'
						}
					},
					x : {
						title : {
							display : true,
							text : 'Products'
						}
					}
				},
				plugins : {
					title : {
						display : true,
						text : 'Inventory Turnover Ratio by Product',
						font : {
							size : 16
						}
					},
					legend : {
						position : 'top'
					}
				}
			}
		});

		const ctx = document.getElementById('pprofit').getContext('2d');
		new Chart(ctx, {
			type : 'bar',
			data : {
				labels :
	<%=labels2.toString()%>
		,
				datasets : [ {
					label : 'Total Profit',
					data :
	<%=profitData.toString()%>
		,
					backgroundColor : 'rgba(75, 192, 192, 0.5)',
					borderColor : 'rgba(75, 192, 192, 1)',
					borderWidth : 1
				} ]
			},
			options : {
				responsive : true,
				scales : {
					y : {
						beginAtZero : true,
						title : {
							display : true,
							text : 'Profit (₹)'
						},
						ticks : {
							callback : function(value) {
								return '₹' + value.toLocaleString();
							}
						}
					},
					x : {
						title : {
							display : true,
							text : 'Products'
						}
					}
				},
				plugins : {
					title : {
						display : true,
						text : 'Product Profitability Analysis',
						font : {
							size : 16
						}
					},
					legend : {
						position : 'top'
					},
					tooltip : {
						callbacks : {
							label : function(context) {
								return 'Profit: ₹'
										+ context.raw.toLocaleString();
							}
						}
					}
				}
			}
		});
		
		// Quantity Sold Chart
		const quantityCtx = document.getElementById('quantityChart').getContext('2d');
		new Chart(quantityCtx, {
		    type: 'line',
		    data: {
		        labels: <%=labels3.toString()%>,
		        datasets: [{
		            label: 'Units Sold',
		            data: <%=quantityData.toString()%>,
		            borderColor: 'rgba(54, 162, 235, 1)',
		            backgroundColor: 'rgba(54, 162, 235, 0.2)',
		            tension: 0.1,
		            fill: true
		        }]
		    },
		    options: {
		        responsive: true,
		        scales: {
		            y: {
		                beginAtZero: true,
		                title: {
		                    display: true,
		                    text: 'Quantity Sold'
		                }
		            },
		            x: {
		                title: {
		                    display: true,
		                    text: 'Month'
		                }
		            }
		        },
		        plugins: {
		            title: {
		                display: true,
		                text: 'Monthly Sales Quantity Trend',
		                font: {
		                    size: 16
		                }
		            }
		        }
		    }
		});

		// Revenue Chart
		const revenueCtx = document.getElementById('revenueChart').getContext('2d');
		new Chart(revenueCtx, {
		    type: 'line',
		    data: {
		        labels: <%=labels3.toString()%>,
		        datasets: [{
		            label: 'Revenue',
		            data: <%=revenueData.toString()%>,
		            borderColor: 'rgba(75, 192, 192, 1)',
		            backgroundColor: 'rgba(75, 192, 192, 0.2)',
		            tension: 0.1,
		            fill: true
		        }]
		    },
		    options: {
		        responsive: true,
		        scales: {
		            y: {
		                beginAtZero: true,
		                title: {
		                    display: true,
		                    text: 'Revenue (₹)'
		                },
		                ticks: {
		                    callback: function(value) {
		                        return '₹' + value.toLocaleString();
		                    }
		                }
		            },
		            x: {
		                title: {
		                    display: true,
		                    text: 'Month'
		                }
		            }
		        },
		        plugins: {
		            title: {
		                display: true,
		                text: 'Monthly Revenue Trend',
		                font: {
		                    size: 16
		                }
		            },
		            tooltip: {
		                callbacks: {
		                    label: function(context) {
		                        return 'Revenue: ₹' + context.raw.toLocaleString();
		                    }
		                }
		            }
		        }
		    }
		});
		
		const ctxr = document.getElementById('demandForecastChart').getContext('2d');
		new Chart(ctxr, {
		   type: 'line',
		   data: {
		       labels: <%=labels7.toString()%>,
		       datasets: <%=datasets.toString()%>
		   },
		   options: {
		       responsive: true,
		       scales: {
		           y: {
		               beginAtZero: true,
		               title: {
		                   display: true,
		                   text: 'Forecasted Quantity'
		               }
		           },
		           x: {
		               title: {
		                   display: true,
		                   text: 'Month'
		               }
		           }
		       },
		       plugins: {
		           title: {
		               display: true,
		               text: 'Demand Forecasting by Product',
		               font: {
		                   size: 16
		               }
		           },
		           legend: {
		               position: 'top'
		           }
		       }
		   }
		});
	</script>
	<script>
	const zoomableCards = document.querySelectorAll('.zoomable-card');
    const zoomIcons = document.querySelectorAll('.zoom-icon');

    zoomIcons.forEach((icon) => {
        icon.addEventListener('click', (event) => {
            const card = event.target.closest('.zoomable-card');

            // Remove zoomed class from any other card
            document.querySelectorAll('.zoomable-card.zoomed').forEach((zoomedCard) => {
                if (zoomedCard !== card) {
                    zoomedCard.classList.remove('zoomed');
                }
            });

            // Toggle zoomed class on the clicked card
            card.classList.toggle('zoomed');
            zoomOverlay.style.display = card.classList.contains('zoomed') ? 'block' : 'none';

            // If the card is zoomed, prevent scroll
            if (card.classList.contains('zoomed')) {
                document.body.style.overflow = 'hidden';
            } else {
                document.body.style.overflow = '';
            }
        });
    });

    // Close zoom on clicking outside the card or overlay
    zoomOverlay.addEventListener('click', (event) => {
        const zoomedCard = document.querySelector('.zoomable-card.zoomed');
        if (zoomedCard) {
            zoomedCard.classList.remove('zoomed');
            zoomOverlay.style.display = 'none';
            document.body.style.overflow = '';
        }
    });

    </script>
</body>
</html>