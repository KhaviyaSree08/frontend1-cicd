const testButton = document.getElementById("test-button");
const checkMessage = document.getElementById("check-message");

testButton.addEventListener("click", () => {
  checkMessage.textContent = "Success! JavaScript is running correctly.";
  testButton.textContent = "Test passed ✓";
});
