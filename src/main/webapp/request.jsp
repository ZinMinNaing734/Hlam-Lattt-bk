<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="jakarta.servlet.http.HttpSession" %>
<%
    if (session == null || session.getAttribute("user_id") == null) {
        response.sendRedirect("userlogin.jsp");
        return;
    }

    int userId = (Integer) session.getAttribute("user_id");
    request.setAttribute("user_id", userId);
%>


<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta http-equiv="X-UA-Compatible" content="IE=edge">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Multi-Step Registration Form</title>
  <link rel="stylesheet" href="request.css">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css" integrity="sha512-iBBXm8fW90+nuLcSKlbmrPcLa0OT92xO1BIsZ+ywDWZCvqsWgccV3gFoRBv0z+8dLJgyAHIhR35VZc2oM/gI1w==" crossorigin="anonymous" referrerpolicy="no-referrer" />
    <body>
        <div class="container">
            <header>Multi-Step<br> Request Form</header>
            <div class="progress-bar">
                <div class="step">
  				<p>User-Id: ${sessionScope.user_id}</p>
  				<div class="bullet">
    				<span>1</span>
  				</div>
                		<div class="check fas fa-check"></div>
                </div>
                <div class="step">
                    <p>Address</p>
                    <div class="bullet">
                        <span>2</span>
                    </div>
                    <div class="check fas fa-check"></div>
                </div>
                <div class="step">
                    <p>Image</p>
                    <div class="bullet">
                        <span>3</span>
                    </div>
                    <div class="check fas fa-check"></div>
                </div>
                <div class="step">
                    <p>Categories</p>
                    <div class="bullet">
                        <span>4</span>
                    </div>
                    <div class="check fas fa-check"></div>
                </div>
                <div class="step">
                    <p>Description</p>
                    <div class="bullet">
                        <span>5</span>
                    </div>
                    <div class="check fas fa-check"></div>
                </div>
                <div class="step">
                    <p>Amount</p>
                    <div class="bullet">
                        <span>6</span>
                    </div>
                    <div class="check fas fa-check"></div>
                </div>
                <div class="step">
                    <p>Deadline</p>
                    <div class="bullet">
                        <span>7</span>
                    </div>
                    <div class="check fas fa-check"></div>
                </div>
            </div>
            <div class="form-outer">
                    <form action="RequestCreate" method="post" enctype="multipart/form-data">
  <!-- Step 1: User ID -->
  <div class="page slide-page">
    <div class="title">
      <label for="user_id">User-Id:</label>
      <input type="text" name="user_id" id="user_id" value="<%= userId %>" readonly required />
    </div>
    <div class="field btns">
      <button class="firstNext next">Next</button>
    </div>
  </div>

  <!-- Step 2: Address -->
  <div class="page">
    <div class="title">Address:</div>
    <div class="field">
      <div class="label">State/Region</div>
      <select name="request_address" required>
        <option value="" disabled selected>Select your region</option>
        <option value="Yangon Region">Yangon Region</option>
        <option value="Mandalay Region">Mandalay Region</option>
        <option value="Sagaing Region">Sagaing Region</option>
        <option value="Bago Region">Bago Region</option>
        <option value="Magway Region">Magway Region</option>
        <option value="Tanintharyi Region">Tanintharyi Region</option>
        <option value="Ayeyarwady Region">Ayeyarwady Region</option>
        <option value="Kachin State">Kachin State</option>
        <option value="Kayah State">Kayah State</option>
        <option value="Kayin State">Kayin State</option>
        <option value="Chin State">Chin State</option>
        <option value="Mon State">Mon State</option>
        <option value="Rakhine State">Rakhine State</option>
        <option value="Shan State">Shan State</option>
      </select>
    </div>
    <div class="field">
      <div class="label">Place</div>
      <input type="text" name="request_place" placeholder="e.g., Taunggyi Township" required />
    </div>
    <div class="field btns">
      <button class="prev-1 prev">Previous</button>
      <button class="next-1 next">Next</button>
    </div>
  </div>
	<!-- Step: Image Upload -->
<div class="page">
  <div class="title">Upload Image</div>
  <div class="field">
    <div class="label">Image File</div>
    <input type="file" name="request_image" accept="image/*" required />
  </div>
  <div class="field btns">
    <button class="prev-2 prev">Previous</button>
    <button class="next-2 next">Next</button>
  </div>
</div>
  <!-- Step 3: Categories -->
  <div class="page">
    <div class="title">Categories:</div>
    <div class="field">
      <div class="label">Cases</div>
      <select name="categories" required>
        <option value="" disabled selected>Select a category</option>
        <option value="FIRE">FIRE</option>
        <option value="EARTHQUAKE">EARTHQUAKE</option>
        <option value="FLOOD">FLOOD</option>
        <option value="EDUCATION">EDUCATION</option>
        <option value="OTHER">OTHER</option>
      </select>
    </div>
    <div class="field btns">
      <button class="prev-3 prev">Previous</button>
      <button class="next-3 next">Next</button>
    </div>
  </div>

  <!-- Step 4: Description -->
  <div class="page">
    <div class="title">Description:</div>
    <div class="field">
      <div class="label">Description</div>
      <input type="text" name="description" placeholder="Brief description" required />
    </div>
    <div class="field btns">
      <button class="prev-4 prev">Previous</button>
      <button class="next-4 next">Next</button>
    </div>
  </div>

  <!-- Step 5: Amount -->
  <div class="page">
    <div class="title">Requested Amount:</div>
    <div class="field">
      <input type="number" name="request_amount" min="1" required />
    </div>
    <div class="field btns">
      <button class="prev-5 prev">Previous</button>
      <button class="next-5 next">Next</button>
    </div>
  </div>

  <!-- Step 6: Deadline -->
  <div class="page">
    <div class="title">Deadline:</div>
    <div class="field">
      <div class="label">Date</div>
      <input type="date" name="dead_line" required />
    </div>
    <div class="field btns">
      <button class="prev-6 prev">Previous</button>
      <button type="submit">Submit</button>
    </div>
  </div>
</form>
</div>
</div>
        <script src="request.js"></script>
    </body>
</html>
