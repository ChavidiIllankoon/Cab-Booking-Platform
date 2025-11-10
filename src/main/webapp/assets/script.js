document.addEventListener('DOMContentLoaded', () => {
    // Booking simulation for index.jsp
    const bookButtons = document.querySelectorAll('.btn-book');
    bookButtons.forEach(button => {
        button.addEventListener('click', () => {
            const carModel = button.getAttribute('data-car');
            bookRide(carModel);
        });
    });

    // Smooth scrolling for nav links in index.jsp
    document.querySelectorAll('.nav-link').forEach(link => {
        link.addEventListener('click', function(e) {
            if (this.hash) {
                e.preventDefault();
                const hash = this.hash;
                document.querySelector(hash).scrollIntoView({
                    behavior: 'smooth'
                });
            }
        });
    });

    // Subtle card animation for index.jsp
    document.querySelectorAll('.car-card').forEach(card => {
        card.addEventListener('mouseenter', () => {
            card.style.transform = 'translateY(-5px)';
        });
        card.addEventListener('mouseleave', () => {
            card.style.transform = 'translateY(0)';
        });
    });

    // Form validation for login.jsp and register.jsp
    const form = document.querySelector('form');
    if (form) {
        form.addEventListener('submit', (e) => {
            const inputs = form.querySelectorAll('input[required]');
            let valid = true;
            inputs.forEach(input => {
                if (!input.value.trim()) {
                    valid = false;
                }
            });
            if (!valid) {
                e.preventDefault();
                alert('Please fill in all required fields.');
            }
        });
    }
});

function bookRide(carModel) {
    alert(`Booking confirmed for ${carModel}. Redirecting to booking details...`);
    // Replace with actual redirect, e.g., window.location.href = `booking.jsp?car=${carModel}`;
}