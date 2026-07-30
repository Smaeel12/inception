function inspectNode(name, description, port) {
    const logScreen = document.getElementById('log-screen');
    const timestamp = new Date().toLocaleTimeString();

    const newLog = document.createElement('p');
    newLog.className = 'log-entry success';
    newLog.innerHTML = `[${timestamp}] <strong>INSPECT // ${name}</strong> &rarr; ${description} (Listening on Port: ${port})`;

    logScreen.appendChild(newLog);
    logScreen.scrollTop = logScreen.scrollHeight;
}

function clearLogs() {
    const logScreen = document.getElementById('log-screen');
    logScreen.innerHTML = '<p class="log-entry">[SYSTEM] Log history cleared.</p>';
}