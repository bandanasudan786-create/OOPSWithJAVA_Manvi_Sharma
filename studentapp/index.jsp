<html>
<head>
<title>Student App</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
.custom-btn {
    font-size: 16px;
    font-weight: 600;
    padding: 10px 20px;
    border-radius: 8px;
}
</style>

</head>

<body class="bg-light">

<div class="container mt-5">
    <div class="card shadow p-4">

        <h2 class="text-center mb-4">Add Student</h2>

        <form action="add.jsp" method="post">

            <div class="mb-3">
                <label>ID</label>
                <input type="text" name="id" class="form-control">
            </div>

            <div class="mb-3">
                <label>Name</label>
                <input type="text" name="name" class="form-control">
            </div>

            <div class="mb-3">
                <label>Marks</label>
                <input type="text" name="marks" class="form-control">
            </div>

            <div class="text-center">
                <button class="btn btn-primary custom-btn">Add Student</button>
            </div>
        </form>

        <div class="text-center mt-3">
            <a href="view.jsp" class="btn btn-success custom-btn">View Students</a>
        </div>

    </div>
</div>

</body>
</html>