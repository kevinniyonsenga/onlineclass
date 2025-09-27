<%@ include file="header.jsp" %>

<style>
  .mo h1 {
      font-size: 2.5em;
      color: green;
      margin-bottom: 30px;
  }

  .mo a {
      text-decoration: none;
      background-color: #007BFF;
      color: white;
      padding: 12px 25px;
      font-size: 1em;
      border-radius: 6px;
      transition: background-color 0.3s ease;
      display: inline-block;
      margin: 0 10px;
  }

  .mo a:hover {
      background-color: #0056b3;
  }
</style>

<center>
    <div class="mo">
        <h1>Your Score: ${score} / ${total}</h1>
        <a href="quiz">Back to Quizzes</a>
        <a href="correctanswers.jsp">See the Answers</a>
    </div>
</center>
