<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>NexusShops · Midnight Luxes</title>

  <!-- Fonts & Icons -->
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=DM+Sans:opsz,wght@9..40,400;9..40,500;9..40,600;9..40,700&family=Instrument+Serif:ital@0;1&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

  <style>
    /* ========== MIDNIGHT LUXE THEME ========== */
    :root {
      --bg-deep: #0a0a14;
      --bg-surface: #12121e;
      --bg-elevated: #1a1a2b;
      --bg-card: #181825;
      --primary: #d4af7a;
      --primary-glow: rgba(212, 175, 122, 0.15);
      --primary-hover: #e5c496;
      --accent: #7f5af0;
      --accent-glow: rgba(127, 90, 240, 0.2);
      --text-main: #f0edf7;
      --text-muted: #9a97b0;
      --text-dim: #6b6880;
      --border-subtle: rgba(255, 255, 255, 0.06);
      --border-glow: rgba(212, 175, 122, 0.25);
      --radius-xl: 24px;
      --radius-lg: 18px;
      --radius-md: 12px;
      --radius-sm: 8px;
      --shadow-soft: 0 8px 32px rgba(0, 0, 0, 0.4);
      --shadow-glow: 0 0 40px rgba(212, 175, 122, 0.08);
      --transition: 0.3s cubic-bezier(0.4, 0, 0.2, 1);
      --container: 1280px;
    }

    * {
      box-sizing: border-box;
      margin: 0;
      padding: 0;
    }

    html {
      scroll-behavior: smooth;
    }

    body {
      font-family: 'DM Sans', system-ui, sans-serif;
      background: var(--bg-deep);
      color: var(--text-main);
      line-height: 1.6;
      -webkit-font-smoothing: antialiased;
      -moz-osx-font-smoothing: grayscale;
      overflow-x: hidden;
    }

    a {
      color: inherit;
      text-decoration: none;
    }

    img {
      display: block;
      max-width: 100%;
    }

    button {
      cursor: pointer;
      font-family: inherit;
      border: none;
      background: none;
      color: inherit;
    }

    input {
      font-family: inherit;
    }

    .container {
      width: 100%;
      max-width: var(--container);
      margin: 0 auto;
      padding: 0 32px;
    }

    /* ========== UTILITIES ========== */
    .sr-only {
      position: absolute;
      width: 1px;
      height: 1px;
      padding: 0;
      margin: -1px;
      overflow: hidden;
      clip: rect(0, 0, 0, 0);
      border: 0;
    }

    /* ========== TYPOGRAPHY ========== */
    .serif {
      font-family: 'Instrument Serif', serif;
      font-weight: 400;
    }

    /* ========== BUTTONS ========== */
    .btn {
      display: inline-flex;
      align-items: center;
      justify-content: center;
      gap: 10px;
      padding: 14px 32px;
      border-radius: 100px;
      font-weight: 600;
      font-size: 14px;
      letter-spacing: 0.3px;
      transition: var(--transition);
      border: 1.5px solid transparent;
      position: relative;
      overflow: hidden;
    }

    .btn-primary {
      background: var(--primary);
      color: var(--bg-deep);
      border-color: var(--primary);
    }

    .btn-primary:hover {
      background: var(--primary-hover);
      border-color: var(--primary-hover);
      transform: translateY(-2px);
      box-shadow: 0 8px 32px rgba(212, 175, 122, 0.25);
    }

    .btn-ghost {
      background: transparent;
      color: var(--text-main);
      border-color: rgba(255, 255, 255, 0.15);
    }

    .btn-ghost:hover {
      border-color: var(--primary);
      color: var(--primary);
      transform: translateY(-2px);
    }

    .btn-outline {
      background: transparent;
      color: var(--primary);
      border-color: var(--primary);
    }

    .btn-outline:hover {
      background: var(--primary);
      color: var(--bg-deep);
      transform: translateY(-2px);
    }

    .btn-sm {
      padding: 10px 22px;
      font-size: 13px;
    }

    /* ========== HEADER ========== */
    header {
      position: sticky;
      top: 0;
      z-index: 100;
      background: rgba(10, 10, 20, 0.85);
      backdrop-filter: blur(24px);
      -webkit-backdrop-filter: blur(24px);
      border-bottom: 1px solid var(--border-subtle);
    }

    .header-inner {
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 20px;
      padding: 14px 0;
      min-height: 76px;
    }

    .brand {
      display: flex;
      align-items: center;
      gap: 12px;
      font-weight: 700;
      font-size: 24px;
      letter-spacing: -0.5px;
      color: var(--text-main);
      flex-shrink: 0;
    }

    .brand i {
      font-size: 28px;
      color: var(--primary);
    }

    .brand .accent {
      color: var(--primary);
    }

    nav.main-nav ul {
      display: flex;
      gap: 2px;
      list-style: none;
      align-items: center;
    }

    nav.main-nav li a {
      display: flex;
      align-items: center;
      gap: 8px;
      padding: 10px 18px;
      border-radius: var(--radius-sm);
      font-weight: 500;
      font-size: 14px;
      color: var(--text-muted);
      transition: var(--transition);
      letter-spacing: 0.2px;
    }

    nav.main-nav li a:hover,
    nav.main-nav li a.active {
      background: rgba(212, 175, 122, 0.08);
      color: var(--primary);
    }

    nav.main-nav li a i {
      font-size: 13px;
      opacity: 0.7;
    }

    .header-actions {
      display: flex;
      align-items: center;
      gap: 4px;
      flex-shrink: 0;
    }

    .header-actions .icon-btn {
      width: 44px;
      height: 44px;
      display: grid;
      place-items: center;
      border-radius: 50%;
      font-size: 18px;
      color: var(--text-muted);
      transition: var(--transition);
      position: relative;
    }

    .header-actions .icon-btn:hover {
      background: rgba(255, 255, 255, 0.05);
      color: var(--primary);
    }

    .cart-wrap {
      position: relative;
    }

    .cart-count {
      position: absolute;
      top: 2px;
      right: 2px;
      background: var(--primary);
      color: var(--bg-deep);
      font-size: 10px;
      font-weight: 800;
      width: 20px;
      height: 20px;
      border-radius: 50%;
      display: grid;
      place-items: center;
      border: 2px solid var(--bg-deep);
      transition: var(--transition);
    }

    .search-wrap {
      display: flex;
      align-items: center;
      background: rgba(255, 255, 255, 0.04);
      border-radius: 100px;
      padding: 0 18px 0 20px;
      transition: var(--transition);
      border: 1.5px solid transparent;
      min-width: 240px;
    }

    .search-wrap:focus-within {
      border-color: var(--primary);
      background: rgba(255, 255, 255, 0.06);
      box-shadow: 0 0 0 3px var(--primary-glow);
    }

    .search-wrap input {
      border: 0;
      background: transparent;
      outline: none;
      width: 100%;
      padding: 12px 0;
      font-size: 14px;
      color: var(--text-main);
    }

    .search-wrap input::placeholder {
      color: var(--text-dim);
    }

    .search-wrap button {
      padding: 8px 0 8px 12px;
      color: var(--text-dim);
      font-size: 15px;
      transition: var(--transition);
    }

    .search-wrap button:hover {
      color: var(--primary);
    }

    .mobile-toggle {
      display: none;
      width: 44px;
      height: 44px;
      border-radius: 50%;
      font-size: 20px;
      background: rgba(255, 255, 255, 0.04);
      color: var(--text-main);
      transition: var(--transition);
    }

    .mobile-toggle:hover {
      background: rgba(212, 175, 122, 0.1);
      color: var(--primary);
    }

    #mobileMenu {
      display: none;
      background: var(--bg-surface);
      border-top: 1px solid var(--border-subtle);
      padding: 16px 0 24px;
    }

    #mobileMenu ul {
      list-style: none;
      display: flex;
      flex-direction: column;
      gap: 2px;
    }

    #mobileMenu ul li a {
      display: flex;
      align-items: center;
      gap: 14px;
      padding: 14px 18px;
      border-radius: var(--radius-sm);
      font-weight: 500;
      color: var(--text-muted);
      transition: var(--transition);
    }

    #mobileMenu ul li a:hover {
      background: rgba(255, 255, 255, 0.04);
      color: var(--primary);
    }

    #mobileMenu ul li a i {
      width: 22px;
      color: var(--text-dim);
    }

    /* ========== HERO ========== */
    .hero {
      position: relative;
      display: flex;
      align-items: center;
      min-height: 560px;
      padding: 80px 0;
      border-radius: var(--radius-xl);
      overflow: hidden;
      margin: 24px 32px 0;
      background: linear-gradient(145deg, #0f0f1a 0%, #1a1025 50%, #0f0f1a 100%);
    }

    .hero::before {
      content: '';
      position: absolute;
      inset: 0;
      background: url('https://images.unsplash.com/photo-1441986300917-64674bd600d8?auto=format&fit=crop&w=1600&q=80') center/cover no-repeat;
      opacity: 0.15;
      z-index: 0;
    }

    .hero::after {
      content: '';
      position: absolute;
      inset: 0;
      background: radial-gradient(ellipse at 70% 30%, rgba(127, 90, 240, 0.12) 0%, transparent 60%);
      z-index: 0;
    }

    .hero .container {
      position: relative;
      z-index: 1;
    }

    .hero .badge {
      display: inline-flex;
      align-items: center;
      gap: 8px;
      background: rgba(212, 175, 122, 0.1);
      color: var(--primary);
      padding: 6px 20px;
      border-radius: 100px;
      font-weight: 600;
      font-size: 12px;
      letter-spacing: 1.5px;
      text-transform: uppercase;
      margin-bottom: 24px;
      border: 1px solid rgba(212, 175, 122, 0.15);
    }

    .hero h1 {
      font-family: 'Instrument Serif', serif;
      font-size: 64px;
      font-weight: 400;
      color: var(--text-main);
      line-height: 1.05;
      max-width: 700px;
      margin-bottom: 20px;
      letter-spacing: -1px;
    }

    .hero h1 em {
      color: var(--primary);
      font-style: italic;
    }

    .hero p {
      color: var(--text-muted);
      font-size: 17px;
      max-width: 520px;
      margin-bottom: 36px;
      line-height: 1.7;
    }

    .hero .actions {
      display: flex;
      gap: 14px;
      flex-wrap: wrap;
    }

    /* ========== SECTION ========== */
    .section {
      padding: 72px 0;
    }

    .section-header {
      display: flex;
      align-items: flex-end;
      justify-content: space-between;
      gap: 20px;
      margin-bottom: 40px;
      flex-wrap: wrap;
    }

    .section-header .title-group h2 {
      font-family: 'Instrument Serif', serif;
      font-size: 36px;
      font-weight: 400;
      letter-spacing: -0.5px;
      color: var(--text-main);
    }

    .section-header .title-group p {
      color: var(--text-muted);
      margin-top: 6px;
      font-size: 15px;
    }

    .section-header .view-all {
      font-weight: 600;
      color: var(--primary);
      display: flex;
      align-items: center;
      gap: 8px;
      font-size: 14px;
      transition: var(--transition);
      white-space: nowrap;
      letter-spacing: 0.3px;
    }

    .section-header .view-all:hover {
      gap: 14px;
      color: var(--primary-hover);
    }

    /* ========== CATEGORIES ========== */
    .categories-grid {
      display: grid;
      grid-template-columns: repeat(6, 1fr);
      gap: 16px;
    }

    .cat-card {
      background: var(--bg-card);
      border-radius: var(--radius-lg);
      padding: 28px 18px;
      text-align: center;
      transition: var(--transition);
      cursor: pointer;
      border: 1px solid var(--border-subtle);
      position: relative;
      overflow: hidden;
    }

    .cat-card::before {
      content: '';
      position: absolute;
      inset: 0;
      background: linear-gradient(135deg, rgba(212, 175, 122, 0.05) 0%, transparent 60%);
      opacity: 0;
      transition: var(--transition);
    }

    .cat-card:hover {
      transform: translateY(-6px);
      border-color: var(--border-glow);
      box-shadow: var(--shadow-glow);
    }

    .cat-card:hover::before {
      opacity: 1;
    }

    .cat-card .icon-wrap {
      width: 60px;
      height: 60px;
      border-radius: 50%;
      background: rgba(212, 175, 122, 0.08);
      display: grid;
      place-items: center;
      margin: 0 auto 16px;
      font-size: 24px;
      color: var(--primary);
      transition: var(--transition);
      position: relative;
      z-index: 1;
    }

    .cat-card:hover .icon-wrap {
      background: var(--primary);
      color: var(--bg-deep);
      transform: scale(1.05);
    }

    .cat-card h4 {
      font-size: 15px;
      font-weight: 600;
      color: var(--text-main);
      position: relative;
      z-index: 1;
    }

    .cat-card .count {
      font-size: 13px;
      color: var(--text-dim);
      margin-top: 4px;
      position: relative;
      z-index: 1;
    }

    /* ========== PRODUCTS ========== */
    .products-grid {
      display: grid;
      grid-template-columns: repeat(4, 1fr);
      gap: 20px;
    }

    .product-card {
      background: var(--bg-card);
      border-radius: var(--radius-lg);
      overflow: hidden;
      transition: var(--transition);
      display: flex;
      flex-direction: column;
      border: 1px solid var(--border-subtle);
      position: relative;
    }

    .product-card:hover {
      transform: translateY(-6px);
      border-color: var(--border-glow);
      box-shadow: var(--shadow-soft);
    }

    .product-card .img-wrap {
      position: relative;
      overflow: hidden;
      background: var(--bg-surface);
      aspect-ratio: 1 / 1;
    }

    .product-card .img-wrap img {
      width: 100%;
      height: 100%;
      object-fit: cover;
      transition: var(--transition);
      opacity: 0.9;
    }

    .product-card:hover .img-wrap img {
      transform: scale(1.06);
      opacity: 1;
    }

    .product-card .badge {
      position: absolute;
      top: 14px;
      left: 14px;
      background: var(--primary);
      color: var(--bg-deep);
      padding: 4px 14px;
      border-radius: 100px;
      font-size: 11px;
      font-weight: 700;
      letter-spacing: 0.5px;
      text-transform: uppercase;
    }

    .product-card .badge.sale {
      background: var(--accent);
      color: #fff;
    }

    .product-card .wish-btn {
      position: absolute;
      top: 14px;
      right: 14px;
      width: 38px;
      height: 38px;
      border-radius: 50%;
      background: rgba(10, 10, 20, 0.7);
      display: grid;
      place-items: center;
      font-size: 16px;
      color: var(--text-muted);
      transition: var(--transition);
      backdrop-filter: blur(8px);
      border: 1px solid rgba(255, 255, 255, 0.08);
    }

    .product-card .wish-btn:hover {
      background: var(--primary);
      color: var(--bg-deep);
      transform: scale(1.1);
    }

    .product-card .body {
      padding: 20px 20px 16px;
      flex: 1;
      display: flex;
      flex-direction: column;
      gap: 8px;
    }

    .product-card .body .category-tag {
      font-size: 11px;
      color: var(--text-dim);
      text-transform: uppercase;
      letter-spacing: 1.5px;
      font-weight: 600;
    }

    .product-card .body h5 {
      font-size: 16px;
      font-weight: 600;
      line-height: 1.35;
      color: var(--text-main);
      display: -webkit-box;
      -webkit-line-clamp: 2;
      -webkit-box-orient: vertical;
      overflow: hidden;
    }

    .product-card .body .price-row {
      display: flex;
      align-items: center;
      gap: 12px;
      margin-top: 4px;
    }

    .product-card .body .price {
      font-weight: 700;
      font-size: 20px;
      color: var(--primary);
    }

    .product-card .body .old-price {
      color: var(--text-dim);
      text-decoration: line-through;
      font-size: 14px;
    }

    .product-card .body .rating {
      display: flex;
      align-items: center;
      gap: 6px;
      font-size: 13px;
      color: var(--primary);
    }

    .product-card .body .rating span {
      color: var(--text-dim);
      font-weight: 400;
      font-size: 12px;
    }

    .product-card .footer {
      padding: 0 20px 20px;
      display: flex;
      gap: 10px;
    }

    .product-card .footer .add-btn {
      flex: 1;
      padding: 12px;
      border-radius: var(--radius-sm);
      background: transparent;
      color: var(--text-main);
      font-weight: 600;
      font-size: 13px;
      transition: var(--transition);
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 8px;
      border: 1.5px solid rgba(255, 255, 255, 0.08);
    }

    .product-card .footer .add-btn:hover {
      background: var(--primary);
      color: var(--bg-deep);
      border-color: var(--primary);
    }

    .product-card .footer .add-btn.added {
      background: var(--primary);
      color: var(--bg-deep);
      border-color: var(--primary);
    }

    /* ========== DEAL ========== */
    .deal-wrap {
      display: flex;
      gap: 0;
      background: var(--bg-card);
      border-radius: var(--radius-xl);
      overflow: hidden;
      border: 1px solid var(--border-subtle);
    }

    .deal-wrap .deal-img {
      flex: 0 0 48%;
      background: var(--bg-surface);
      min-height: 400px;
      position: relative;
      overflow: hidden;
    }

    .deal-wrap .deal-img img {
      width: 100%;
      height: 100%;
      object-fit: cover;
      opacity: 0.85;
    }

    .deal-wrap .deal-img::after {
      content: '';
      position: absolute;
      inset: 0;
      background: linear-gradient(to right, transparent 60%, var(--bg-card) 100%);
    }

    .deal-wrap .deal-content {
      flex: 1;
      padding: 56px 60px;
      display: flex;
      flex-direction: column;
      justify-content: center;
    }

    .deal-wrap .deal-content .tag {
      display: inline-flex;
      align-items: center;
      gap: 8px;
      background: rgba(127, 90, 240, 0.12);
      color: var(--accent);
      padding: 6px 18px;
      border-radius: 100px;
      font-size: 11px;
      font-weight: 700;
      text-transform: uppercase;
      letter-spacing: 1.5px;
      align-self: flex-start;
      margin-bottom: 16px;
      border: 1px solid rgba(127, 90, 240, 0.2);
    }

    .deal-wrap .deal-content h3 {
      font-family: 'Instrument Serif', serif;
      font-size: 40px;
      font-weight: 400;
      color: var(--text-main);
      margin-bottom: 8px;
      letter-spacing: -0.5px;
    }

    .deal-wrap .deal-content .desc {
      color: var(--text-muted);
      margin-bottom: 24px;
      font-size: 15px;
      line-height: 1.7;
    }

    .deal-wrap .deal-content .price-big {
      font-size: 44px;
      font-weight: 700;
      color: var(--primary);
      font-family: 'DM Sans', sans-serif;
      letter-spacing: -1px;
    }

    .deal-wrap .deal-content .price-big .old {
      font-size: 22px;
      font-weight: 400;
      color: var(--text-dim);
      text-decoration: line-through;
      margin-left: 14px;
    }

    .deal-wrap .deal-content .stock {
      font-size: 14px;
      color: var(--text-muted);
      margin: 8px 0 20px;
    }

    .deal-wrap .deal-content .stock strong {
      color: var(--primary);
    }

    .timer-grid {
      display: flex;
      gap: 12px;
      margin: 20px 0 28px;
    }

    .timer-box {
      background: rgba(255, 255, 255, 0.04);
      color: var(--text-main);
      padding: 14px 18px;
      border-radius: var(--radius-md);
      min-width: 80px;
      text-align: center;
      border: 1px solid var(--border-subtle);
    }

    .timer-box .num {
      font-size: 28px;
      font-weight: 700;
      line-height: 1.2;
      color: var(--primary);
      font-variant-numeric: tabular-nums;
    }

    .timer-box .label {
      font-size: 10px;
      color: var(--text-dim);
      text-transform: uppercase;
      letter-spacing: 1.5px;
      margin-top: 2px;
    }

    /* ========== TESTIMONIALS ========== */
    .testimonials-scroll {
      display: flex;
      gap: 20px;
      overflow-x: auto;
      padding: 8px 4px 20px;
      scroll-snap-type: x mandatory;
      -webkit-overflow-scrolling: touch;
    }

    .testimonials-scroll::-webkit-scrollbar {
      height: 3px;
    }

    .testimonials-scroll::-webkit-scrollbar-thumb {
      background: var(--primary);
      border-radius: 100px;
    }

    .testimonial-card {
      flex: 0 0 380px;
      background: var(--bg-card);
      border-radius: var(--radius-lg);
      padding: 32px 34px;
      scroll-snap-align: start;
      transition: var(--transition);
      border: 1px solid var(--border-subtle);
    }

    .testimonial-card:hover {
      border-color: var(--border-glow);
      box-shadow: var(--shadow-glow);
    }

    .testimonial-card .stars {
      color: var(--primary);
      font-size: 15px;
      letter-spacing: 3px;
      margin-bottom: 14px;
    }

    .testimonial-card blockquote {
      font-size: 16px;
      line-height: 1.7;
      color: var(--text-main);
      margin-bottom: 20px;
      font-style: italic;
      font-weight: 400;
    }

    .testimonial-card .author {
      display: flex;
      align-items: center;
      gap: 14px;
    }

    .testimonial-card .author .avatar {
      width: 48px;
      height: 48px;
      border-radius: 50%;
      object-fit: cover;
      border: 2px solid var(--border-glow);
    }

    .testimonial-card .author .name {
      font-weight: 600;
      font-size: 14px;
      color: var(--text-main);
    }

    .testimonial-card .author .role {
      font-size: 13px;
      color: var(--text-dim);
    }

    /* ========== NEWSLETTER ========== */
    .newsletter-wrap {
      background: linear-gradient(145deg, var(--bg-card) 0%, #1a1528 100%);
      border-radius: var(--radius-xl);
      padding: 56px 64px;
      color: var(--text-main);
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 40px;
      flex-wrap: wrap;
      border: 1px solid var(--border-subtle);
      position: relative;
      overflow: hidden;
    }

    .newsletter-wrap::before {
      content: '';
      position: absolute;
      top: -50%;
      right: -10%;
      width: 400px;
      height: 400px;
      background: radial-gradient(circle, rgba(212, 175, 122, 0.06) 0%, transparent 70%);
      pointer-events: none;
    }

    .newsletter-wrap .text h3 {
      font-family: 'Instrument Serif', serif;
      font-size: 32px;
      font-weight: 400;
      margin-bottom: 6px;
      letter-spacing: -0.3px;
    }

    .newsletter-wrap .text p {
      opacity: 0.7;
      font-size: 15px;
    }

    .newsletter-wrap form {
      display: flex;
      gap: 12px;
      flex-wrap: wrap;
      flex: 1;
      max-width: 500px;
    }

    .newsletter-wrap form input {
      flex: 1;
      min-width: 220px;
      padding: 16px 24px;
      border-radius: 100px;
      border: 1.5px solid rgba(255, 255, 255, 0.08);
      font-size: 15px;
      background: rgba(255, 255, 255, 0.04);
      color: var(--text-main);
      transition: var(--transition);
      outline: none;
    }

    .newsletter-wrap form input::placeholder {
      color: var(--text-dim);
    }

    .newsletter-wrap form input:focus {
      border-color: var(--primary);
      background: rgba(255, 255, 255, 0.06);
      box-shadow: 0 0 0 3px var(--primary-glow);
    }

    .newsletter-wrap form .btn {
      background: var(--primary);
      color: var(--bg-deep);
      border-color: var(--primary);
      padding: 16px 36px;
    }

    .newsletter-wrap form .btn:hover {
      background: var(--primary-hover);
      border-color: var(--primary-hover);
    }

    #newsletterMsg {
      margin-top: 14px;
      font-size: 14px;
      width: 100%;
      display: none;
    }

    /* ========== FOOTER ========== */
    footer {
      margin-top: 32px;
      padding: 56px 0 32px;
      border-top: 1px solid var(--border-subtle);
    }

    .footer-grid {
      display: grid;
      grid-template-columns: 2fr 1fr 1fr 1fr;
      gap: 48px;
      margin-bottom: 40px;
    }

    .footer-grid .brand-col .brand {
      font-size: 22px;
      margin-bottom: 12px;
    }

    .footer-grid .brand-col p {
      color: var(--text-muted);
      font-size: 14px;
      max-width: 300px;
      line-height: 1.7;
    }

    .footer-grid .brand-col .socials {
      display: flex;
      gap: 10px;
      margin-top: 20px;
    }

    .footer-grid .brand-col .socials a {
      width: 42px;
      height: 42px;
      border-radius: 50%;
      background: rgba(255, 255, 255, 0.04);
      display: grid;
      place-items: center;
      color: var(--text-muted);
      transition: var(--transition);
      font-size: 16px;
      border: 1px solid var(--border-subtle);
    }

    .footer-grid .brand-col .socials a:hover {
      background: var(--primary);
      color: var(--bg-deep);
      border-color: var(--primary);
      transform: translateY(-2px);
    }

    .footer-grid .col h5 {
      font-weight: 700;
      font-size: 12px;
      margin-bottom: 16px;
      color: var(--text-main);
      text-transform: uppercase;
      letter-spacing: 1.5px;
    }

    .footer-grid .col ul {
      list-style: none;
      display: flex;
      flex-direction: column;
      gap: 10px;
    }

    .footer-grid .col ul li a {
      color: var(--text-muted);
      font-size: 14px;
      transition: var(--transition);
    }

    .footer-grid .col ul li a:hover {
      color: var(--primary);
    }

    .footer-bottom {
      text-align: center;
      padding-top: 28px;
      border-top: 1px solid var(--border-subtle);
      color: var(--text-dim);
      font-size: 13px;
      letter-spacing: 0.3px;
    }

    /* ========== RESPONSIVE ========== */
    @media (max-width: 1200px) {
      .products-grid {
        grid-template-columns: repeat(3, 1fr);
      }
      .categories-grid {
        grid-template-columns: repeat(3, 1fr);
      }
      .footer-grid {
        grid-template-columns: 1fr 1fr;
        gap: 32px;
      }
    }

    @media (max-width: 992px) {
      .hero h1 {
        font-size: 48px;
      }
      .hero {
        min-height: 440px;
        margin: 20px 20px 0;
        padding: 56px 0;
      }
      .deal-wrap {
        flex-direction: column;
      }
      .deal-wrap .deal-img {
        flex: 0 0 280px;
      }
      .deal-wrap .deal-img::after {
        background: linear-gradient(to bottom, transparent 60%, var(--bg-card) 100%);
      }
      .deal-wrap .deal-content {
        padding: 36px 40px;
      }
      .newsletter-wrap {
        padding: 40px 36px;
        flex-direction: column;
        text-align: center;
      }
      .newsletter-wrap form {
        max-width: 100%;
        justify-content: center;
      }
      .search-wrap {
        min-width: 160px;
      }
      .hero h1 {
        font-size: 40px;
      }
    }

    @media (max-width: 768px) {
      .container {
        padding: 0 20px;
      }
      nav.main-nav {
        display: none;
      }
      .mobile-toggle {
        display: grid;
        place-items: center;
      }
      .products-grid {
        grid-template-columns: repeat(2, 1fr);
        gap: 14px;
      }
      .categories-grid {
        grid-template-columns: repeat(2, 1fr);
        gap: 12px;
      }
      .hero {
        min-height: 380px;
        margin: 16px 16px 0;
        padding: 40px 0;
        border-radius: var(--radius-lg);
      }
      .hero h1 {
        font-size: 34px;
      }
      .hero p {
        font-size: 15px;
      }
      .section-header .title-group h2 {
        font-size: 28px;
      }
      .deal-wrap .deal-content h3 {
        font-size: 30px;
      }
      .deal-wrap .deal-content .price
