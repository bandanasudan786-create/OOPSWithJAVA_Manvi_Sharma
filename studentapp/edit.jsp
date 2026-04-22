<html>
<head>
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

<h2 class="text-center mb-4">Edit Student</h2>

<form action="update.jsp" method="post">

<input type="hidden" name="id" value="<%= request.getParameter("id") %>">

<div class="mb-3">
<label>Name</label>
<input type="text" name="name" class="form-control" value="<%= request.getParameter("name") %>">
</div>

<div class="mb-3">
<label>Marks</label>
<input type="text" name="marks" class="form-control" value="<%= request.getParameter("marks") %>">
</div>

<div class="text-center">
<button class="btn btn-primary custom-btn">Update</button>
</div>

</form>

</div>
</div>

</body>
</html>