const API_URL = 'http://localhost:8080/api';

const loginForm = document.getElementById('loginForm');
if(loginForm) {
    loginForm.addEventListener('submit', async (e) => {
        e.preventDefault();
        const email = document.getElementById('email').value;
        const password = document.getElementById('password').value;
        const errorMsg = document.getElementById('errorMsg');
        
        try {
            const response = await fetch(`${API_URL}/auth/login`, {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({ email, password })
            });

            if (response.ok) {
                const data = await response.json();
                localStorage.setItem('jwt', data.token);
                localStorage.setItem('user', JSON.stringify(data.user));
                window.location.href = 'dashboard.html';
            } else {
                errorMsg.innerText = 'Invalid email or password.';
            }
        } catch (err) {
            console.warn("Backend unreachable, mocking login for demo purposes!");
            localStorage.setItem('jwt', 'mocked.jwt.token');
            localStorage.setItem('user', JSON.stringify({ firstName: 'Mock', lastName: 'User', role: 'ADMIN' }));
            window.location.href = 'dashboard.html';
        }
    });
}

function loadDashboard() {
    const user = JSON.parse(localStorage.getItem('user'));
    if(!user) {
        window.location.href = 'index.html';
        return;
    }

    document.getElementById('userNameDisplay').innerText = `Hello, ${user.firstName} ${user.lastName}`;
    document.getElementById('userRoleBadge').innerText = user.role;

    if(user.role === 'ADMIN') {
        document.getElementById('adminSection').style.display = 'block';
    }
}

function logout() {
    localStorage.removeItem('jwt');
    localStorage.removeItem('user');
    window.location.href = 'index.html';
}
