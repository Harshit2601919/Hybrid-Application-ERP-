<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Service Actions</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <div class="container mt-5">
        <h1 class="text-center mb-4">Activate or Deactivate User</h1>

        <!-- Activate User Form -->
        <div class="card mb-3">
            <div class="card-body">
                <form action="Activate" method="post" class="row g-3">
                    <div class="col-md-8">
                        <label for="user_id_activate" class="form-label">User ID</label>
                        <input type="text" id="user_id_activate" name="user_id" class="form-control" placeholder="Enter User ID" required>
                    </div>
                    <div class="col-md-4 d-flex align-items-end">
                        <button type="submit" class="btn btn-success w-100">Activate</button>
                    </div>
                </form>
            </div>
        </div>

        <!-- Deactivate User Form -->
        <div class="card">
            <div class="card-body">
                <form action="Deactivate" method="post" class="row g-3">
                    <div class="col-md-8">
                        <label for="user_id_deactivate" class="form-label">User ID</label>
                        <input type="text" id="user_id_deactivate" name="user_id" class="form-control" placeholder="Enter User ID" required>
                    </div>
                    <div class="col-md-4 d-flex align-items-end">
                        <button type="submit" class="btn btn-danger w-100">Deactivate</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- Bootstrap JS (optional for interactivity) -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
