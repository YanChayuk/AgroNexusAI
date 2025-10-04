<#-- layout.ftlh -->
<#import "/spring.ftl" as spring/>
<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${title!"AgroNexus AI"}</title>
    <!-- Favicon -->
    <link rel="icon" href="images/favicon.ico" type="image/x-icon">
    <link rel="shortcut icon" href="images/favicon.ico" type="image/x-icon">
    <link rel="icon" type="image/png" sizes="32x32" href="images/favicon-32x32.png">
    <link rel="icon" type="image/png" sizes="16x16" href="images/favicon-16x16.png">
    <link rel="apple-touch-icon" sizes="180x180" href="images/apple-touch-icon.png">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@300;400;500;700&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: #28a745;
            --primary-dark: #218838;
            --primary-light: #5cb85c;
            --gradient: linear-gradient(135deg, #5cb85c, #28a745);
            --hero-bg: linear-gradient(to right, #f8fff9, #e2f3e4);
            --animation-duration: 0.5s;
        }
        body {
            font-family: 'Roboto', sans-serif;
            color: #2c3e50;
            padding-top: 56px; /* Для фиксированного хедера */
        }
        .hero {
            background: var(--hero-bg);
            padding: 6rem 0 4rem;
        }
        .feature-icon {
            font-size: 2.5rem;
            color: var(--primary);
            margin-bottom: 1rem;
            transition: transform var(--animation-duration);
        }
        .feature-card:hover .feature-icon {
            transform: translateY(-5px);
        }
        .floating {
            animation: floating 3s ease-in-out infinite;
        }
        @keyframes floating {
            0%, 100% { transform: translateY(0); }
            50% { transform: translateY(-10px); }
        }

        .btn-primary {
            background-color: var(--primary);
            border-color: var(--primary);
        }

        /* Анимации */
        .animate-on-scroll {
            opacity: 0;
            transform: translateY(20px);
            transition: opacity 0.6s, transform 0.6s;
        }
        .animated {
            opacity: 1;
            transform: translateY(0);
        }
    </style>
</head>
<body>
<#include "header.ftlh"/>

<main>
    <#if content??>
        ${content}
    <#else>
        <div class="container my-5 py-5">
            <h1>Добро пожаловать в AgroNexus AI</h1>
        </div>
    </#if>
</main>

<#include "footer.ftlh"/>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Анимация при скролле
    document.addEventListener('DOMContentLoaded', () => {
        const animateElements = document.querySelectorAll('.animate-on-scroll');
        const observer = new IntersectionObserver((entries) => {
            entries.forEach(entry => {
                if (entry.isIntersecting) {
                    entry.target.classList.add('animated');
                }
            });
        }, { threshold: 0.1 });

        animateElements.forEach(el => observer.observe(el));
    });
</script>
</body>
</html>