function startTimer(minutes) {
    let seconds = minutes * 60;
    const timerEl = document.getElementById("timer");

    const interval = setInterval(() => {
        const m = Math.floor(seconds / 60);
        const s = seconds % 60;
        timerEl.textContent = `${m}:${s.toString().padStart(2, "0")}`;

        if (seconds <= 0) {
            clearInterval(interval);
            document.getElementById("completeForm").submit();
        }

        seconds--;
    }, 1000);
}
