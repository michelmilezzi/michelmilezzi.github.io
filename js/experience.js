// Fills every element with class "years-of-experience" with the number
// of full years since I started working in software (2008).
(function () {
  var CAREER_START_YEAR = 2008;

  function yearsOfExperience() {
    return new Date().getFullYear() - CAREER_START_YEAR;
  }

  var elements = document.querySelectorAll(".years-of-experience");
  for (var i = 0; i < elements.length; i++) {
    elements[i].textContent = yearsOfExperience();
  }
})();
