// INTENTIONALLY VULNERABLE CODE FOR SECURITY TESTING
function runUserCode(userInput) {
    return eval(userInput);
}

module.exports = runUserCode;