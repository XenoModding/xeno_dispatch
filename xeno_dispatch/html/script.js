document.addEventListener('DOMContentLoaded', () => {
  const job = document.getElementById('job');
  const message = document.getElementById('message');
  const send = document.getElementById('send');
  const close = document.getElementById('close');
  const status = document.getElementById('status');

  send.addEventListener('click', () => {
    fetch(`https://${GetParentResourceName()}/send`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json; charset=UTF-8' },
      body: JSON.stringify({
        job: job.value,
        message: message.value
      })
    }).then(() => {
      status.classList.remove('hidden');
      status.innerText = 'Notruf gesendet.';
      message.value = '';
    });
  });

  close.addEventListener('click', () => {
    fetch(`https://${GetParentResourceName()}/close`, { method: 'POST' });
  });

  window.addEventListener('message', (event) => {
    const data = event.data;
    if (data.action === 'open') {
      document.getElementById('app').style.display = 'block';
    } else if (data.action === 'close') {
      document.getElementById('app').style.display = 'none';
    }
  });
});
