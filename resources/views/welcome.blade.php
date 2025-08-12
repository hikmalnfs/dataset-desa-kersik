<!DOCTYPE html>
<html lang="{{ str_replace('_', '-', app()->getLocale()) }}">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>Sistem Manajemen Aset</title>

    <!-- Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;500;700&display=swap" rel="stylesheet">

    <!-- Styles -->
    <style>
        * {
            box-sizing: border-box;
        }

        html, body {
            margin: 0;
            padding: 0;
            height: 100%;
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(to right, #f0f4f8, #d9e4f5);
            color: #333;
        }

        .navbar {
            position: absolute;
            top: 20px;
            right: 40px;
        }

        .navbar a {
            text-decoration: none;
            color: #444;
            margin-left: 20px;
            font-weight: 500;
            text-transform: uppercase;
            font-size: 14px;
            transition: color 0.3s ease;
        }

        .navbar a:hover {
            color: #0077cc;
        }

        .container {
            display: flex;
            align-items: center;
            justify-content: center;
            height: 100vh;
            text-align: center;
            animation: fadeIn 1.5s ease;
        }

        .title {
            font-size: 48px;
            font-weight: 700;
            margin-bottom: 10px;
            color: #003366;
        }

        .subtitle {
            font-size: 20px;
            font-weight: 300;
            color: #555;
        }

        @keyframes fadeIn {
            0% { opacity: 0; transform: translateY(20px); }
            100% { opacity: 1; transform: translateY(0); }
        }

        @media (max-width: 768px) {
            .title {
                font-size: 32px;
            }

            .subtitle {
                font-size: 16px;
            }

            .navbar {
                top: 15px;
                right: 20px;
            }

            .navbar a {
                margin-left: 12px;
                font-size: 12px;
            }
        }
    </style>
</head>
<body>
    @if (Route::has('login'))
        <div class="navbar">
            @auth
                <a href="{{ url('/home') }}">Home</a>
            @else
                <a href="{{ route('login') }}">Login</a>
                @if (Route::has('register'))
                    <a href="{{ route('register') }}">Register</a>
                @endif
            @endauth
            {{-- <a href="{{ url('download-tutor') }}">Download</a> --}}
            <a href="{{ route('about.index') }}">About</a>
        </div>
    @endif

    <div class="container">
        <div>
            <div class="title">SISTEM MANAJEMEN ASET</div>
            <div class="title">KANTOR DESA KERSIK</div>
        </div>
    </div>
</body>
</html>
