<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.net.URLEncoder" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>E-Book Store - Home</title>

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;700&display=swap" rel="stylesheet">

    <!-- Bootstrap 5 -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">

    <style>
        :root{
            --accent:#0ba29d;
            --accent-2:#0072ff;
        }
        body{
            font-family: 'Roboto', sans-serif;
            margin:0;
            background: linear-gradient(135deg,#f3f7ff,#e9fbf8);
            color:#222;
        }
        /* Hero */
        #indexh1 { text-align:center; margin:32px 0 8px; }
        #indexh1 h1{
            font-size:44px;
            font-weight:700;
            background: linear-gradient(45deg,#ff4b1f,#ff9068,#00c6ff,#0072ff);
            -webkit-background-clip:text;
            -webkit-text-fill-color:transparent;
            background-size:300% 300%;
            animation: bgmove 6s linear infinite;
        }
        @keyframes bgmove{0%{background-position:0%}50%{background-position:100%}100%{background-position:0%}}

        .subtext { text-align:center; color:#4b5563; margin-bottom:20px; }

        /* Search & categories */
        .controls { display:flex; gap:12px; justify-content:center; align-items:center; flex-wrap:wrap; padding:0 16px 24px; }
        .search-box { max-width:640px; width:100%; }
        .categories { display:flex; gap:10px; justify-content:center; flex-wrap:wrap; padding: 0 12px 30px; }
        .category-card { background:#fff; border-radius:28px; padding:10px 18px; box-shadow:0 6px 18px rgba(13,20,30,0.06); cursor:pointer; transition:all .25s; font-weight:600; }
        .category-card:hover, .category-card.active{ transform:translateY(-6px); background:var(--accent-2); color:#fff; }

        /* Gallery */
        .book-gallery { display:grid; grid-template-columns:repeat(auto-fit,minmax(180px,1fr)); gap:22px; padding: 0 28px 60px; }
        .book-card { background:#fff; border-radius:12px; overflow:hidden; box-shadow:0 8px 22px rgba(2,6,23,0.06); position:relative; transition:transform .25s; cursor:pointer; }
        .book-card:hover{ transform:translateY(-8px); box-shadow:0 14px 36px rgba(2,6,23,0.12); }
        .book-card img{ width:100%; height:260px; object-fit:cover; display:block; }
        .book-card .info{ padding:12px; text-align:center; }
        .book-card .info h6{ margin:0 0 6px; font-size:15px; font-weight:700; }
        .book-card .info p{ margin:0; font-size:13px; color:#6b7280; }

        /* badges & overlay */
        .badge-new{ position:absolute; left:10px; top:10px; background:#ff4b1f; color:#fff; padding:6px 9px; border-radius:8px; font-size:12px; font-weight:700; }
        .badge-pop{ position:absolute; right:10px; top:10px; background:var(--accent-2); color:#fff; padding:6px 9px; border-radius:8px; font-size:12px; font-weight:700; }

        .desc-overlay{ position:absolute; left:0; right:0; bottom:0; background:linear-gradient(180deg, rgba(0,0,0,0) 0%, rgba(0,0,0,0.65) 100%); color:#fff; padding:12px; transform:translateY(60%); transition:transform .28s, opacity .28s; opacity:0; }
        .book-card:hover .desc-overlay{ transform:translateY(0); opacity:1; }

        /* SVG background container */
        .svg-bg { position:fixed; right:0; bottom:0; width:420px; height:420px; pointer-events:none; opacity:0.08; }

        /* Responsive tweaks */
        @media(max-width:768px){
            #indexh1 h1{ font-size:30px; }
            .book-card img{ height:210px; }
            .controls{ padding:0 12px 18px; }
        }
    </style>
</head>
<body>

<!-- Header include -->
<jsp:include page="HeaderIndex.jsp"></jsp:include>

<!-- Hero -->
<section id="indexh1">
    <h1>📚 Welcome to E-Book Store</h1>
    <p class="subtext">Discover books across categories — click a category or use search. Click any book for details.</p>
</section>

<!-- Controls: Search + Categories -->
<div class="controls container">
    <div class="search-box w-100">
        <div class="input-group">
            <input id="searchInput" type="text" class="form-control" placeholder="Search books by title, author or category..." aria-label="Search books">
            <button id="searchBtn" class="btn btn-primary">Search</button>
            <button id="resetBtn" class="btn btn-outline-secondary">Reset</button>
        </div>
    </div>
</div>

<div class="categories container" id="categoryContainer">
    <div class="category-card active" data-cat="All">All</div>
    <div class="category-card" data-cat="Fiction">Fiction</div>
    <div class="category-card" data-cat="Science">Science</div>
    <div class="category-card" data-cat="Technology">Technology</div>
    <div class="category-card" data-cat="Romance">Romance</div>
    <div class="category-card" data-cat="Kids">Kids</div>
    <div class="category-card" data-cat="Biography">Biography</div>
    <div class="category-card" data-cat="Non-Fiction">Non-Fiction</div>
</div>

<!-- Book gallery -->
<div class="book-gallery container" id="bookGallery">

    <!-- Manually added core books (OpenLibrary covers used) -->
    <div class="book-card" data-title="The Great Gatsby" data-author="F. Scott Fitzgerald" data-cat="Fiction" data-price="10">
        <span class="badge-new">New</span>
        <img src="https://covers.openlibrary.org/b/id/8231856-L.jpg" alt="The Great Gatsby">
        <div class="info"><h6>The Great Gatsby</h6><p>Classic Fiction</p></div>
        <div class="desc-overlay"><strong>The Great Gatsby</strong><br>F. Scott Fitzgerald • $10</div>
    </div>

    <div class="book-card" data-title="1984" data-author="George Orwell" data-cat="Fiction" data-price="11">
        <span class="badge-pop">Popular</span>
        <img src="https://covers.openlibrary.org/b/id/7222246-L.jpg" alt="1984">
        <div class="info"><h6>1984</h6><p>Dystopian Fiction</p></div>
        <div class="desc-overlay"><strong>1984</strong><br>George Orwell • $11</div>
    </div>

    <div class="book-card" data-title="A Brief History of Time" data-author="Stephen Hawking" data-cat="Science" data-price="12">
        <img src="https://covers.openlibrary.org/b/id/10521206-L.jpg" alt="A Brief History of Time">
        <div class="info"><h6>A Brief History of Time</h6><p>Science / Astronomy</p></div>
        <div class="desc-overlay"><strong>A Brief History of Time</strong><br>Stephen Hawking • $12</div>
    </div>

    <div class="book-card" data-title="Clean Code" data-author="Robert C. Martin" data-cat="Technology" data-price="15">
        <img src="https://covers.openlibrary.org/b/id/240727-L.jpg" alt="Clean Code">
        <div class="info"><h6>Clean Code</h6><p>Programming / Technology</p></div>
        <div class="desc-overlay"><strong>Clean Code</strong><br>Robert C. Martin • $15</div>
    </div>

    <div class="book-card" data-title="Harry Potter and the Sorcerer's Stone" data-author="J.K. Rowling" data-cat="Kids" data-price="11">
        <span class="badge-pop">Popular</span>
        <img src="https://covers.openlibrary.org/b/id/8225631-L.jpg" alt="Harry Potter">
        <div class="info"><h6>Harry Potter</h6><p>Fantasy / Kids</p></div>
        <div class="desc-overlay"><strong>Harry Potter</strong><br>J.K. Rowling • $11</div>
    </div>

    <div class="book-card" data-title="Steve Jobs" data-author="Walter Isaacson" data-cat="Biography" data-price="14">
        <img src="https://covers.openlibrary.org/b/id/240726-L.jpg" alt="Steve Jobs">
        <div class="info"><h6>Steve Jobs</h6><p>Biography / Tech</p></div>
        <div class="desc-overlay"><strong>Steve Jobs</strong><br>Walter Isaacson • $14</div>
    </div>

    <!-- Additional books from array (looped via JSP) -->
    <%
        String[][] books = {
            {"https://covers.openlibrary.org/b/id/7984916-L.jpg","To Kill a Mockingbird","Harper Lee","Fiction","12"},
            {"https://covers.openlibrary.org/b/id/8379831-L.jpg","The Alchemist","Paulo Coelho","Fiction","10"},
            {"https://covers.openlibrary.org/b/id/8596041-L.jpg","The Selfish Gene","Richard Dawkins","Science","13"},
            {"https://covers.openlibrary.org/b/id/12640825-L.jpg","Artificial Intelligence","Stuart Russell","Technology","18"},
            {"https://covers.openlibrary.org/b/id/240728-L.jpg","Design Patterns","Erich Gamma","Technology","20"},
            {"https://covers.openlibrary.org/b/id/10958396-L.jpg","Cosmos","Carl Sagan","Science","13"},
            {"https://covers.openlibrary.org/b/id/12056906-L.jpg","Sherlock Holmes","Arthur Conan Doyle","Fiction","9"},
            {"https://covers.openlibrary.org/b/id/13371250-L.jpg","Pride and Prejudice","Jane Austen","Romance","9"},
            {"https://covers.openlibrary.org/b/id/13090093-L.jpg","Rich Dad Poor Dad","Robert T. Kiyosaki","Non-Fiction","11"},
            {"https://covers.openlibrary.org/b/id/12811915-L.jpg","Sapiens","Yuval Noah Harari","Non-Fiction","16"},
            {"https://covers.openlibrary.org/b/id/12428634-L.jpg","Wings of Fire","A.P.J. Abdul Kalam","Biography","12"},
            {"https://covers.openlibrary.org/b/id/13869618-L.jpg","Charlotte's Web","E.B. White","Kids","8"},
            {"https://covers.openlibrary.org/b/id/13784472-L.jpg","The Hobbit","J.R.R. Tolkien","Fiction","13"},
            {"https://covers.openlibrary.org/b/id/13841628-L.jpg","Inferno","Dan Brown","Fiction","12"}
        };

        for(String[] b : books){
    %>
    <div class="book-card" data-title="<%= b[1] %>" data-author="<%= b[2] %>" data-cat="<%= b[3] %>" data-price="<%= b[4] %>">
        <img src="<%= b[0] %>" alt="<%= b[1] %>">
        <div class="info"><h6><%= b[1] %></h6><p><%= b[2] %> • <%= b[3] %></p></div>
        <div class="desc-overlay"><strong><%= b[1] %></strong><br><%= b[2] %> • $<%= b[4] %></div>
    </div>
    <% } %>

</div>

<!-- SVG decorative background -->
<div class="svg-bg">
    <svg viewBox="0 0 400 400" xmlns="http://www.w3.org/2000/svg">
        <defs>
            <linearGradient id="g1" x1="0" x2="1"><stop offset="0" stop-color="#00c6ff"/><stop offset="1" stop-color="#0072ff"/></linearGradient>
        </defs>
        <circle cx="320" cy="320" r="120" fill="url(#g1)"></circle>
    </svg>
</div>

<!-- Footer include -->
<jsp:include page="Footer.jsp"></jsp:include>

<!-- Scripts -->
<script>
    // Helper: show/hide by style.display
    function show(elem){ elem.style.display = "block"; }
    function hide(elem){ elem.style.display = "none"; }

    // Category filter
    const categoryCards = document.querySelectorAll('.category-card');
    const bookCards = Array.from(document.querySelectorAll('.book-card'));

    function filterByCategory(cat){
        bookCards.forEach(card=>{
            const cardCat = card.getAttribute('data-cat') || '';
            if(cat === 'All' || cardCat.toLowerCase() === cat.toLowerCase()){
                show(card);
            } else hide(card);
        });
        // update active class
        categoryCards.forEach(c=> c.classList.toggle('active', c.getAttribute('data-cat')===cat || (cat==='All' && c.getAttribute('data-cat')==='All')));
    }

    // Attach category click
    categoryCards.forEach(c=>{
        c.addEventListener('click', () => {
            const cat = c.getAttribute('data-cat') || c.innerText.trim();
            // if data-cat not set in markup: use innerText (fallback)
            filterByCategory(cat);
            // visually set active
            categoryCards.forEach(x=> x.classList.remove('active'));
            c.classList.add('active');
        });
    });

    // Search functionality
    const searchInput = document.getElementById('searchInput');
    const searchBtn = document.getElementById('searchBtn');
    const resetBtn = document.getElementById('resetBtn');

    function searchBooks(query){
        query = query.trim().toLowerCase();
        if(!query){ bookCards.forEach(c=> show(c)); return; }
        bookCards.forEach(c=>{
            const title = (c.getAttribute('data-title')||'').toLowerCase();
            const author = (c.getAttribute('data-author')||'').toLowerCase();
            const cat = (c.getAttribute('data-cat')||'').toLowerCase();
            if(title.includes(query) || author.includes(query) || cat.includes(query)) show(c); else hide(c);
        });
    }

    searchBtn.addEventListener('click', ()=> searchBooks(searchInput.value));
    searchInput.addEventListener('keydown', e=> { if(e.key==='Enter') searchBooks(searchInput.value); });
    resetBtn.addEventListener('click', ()=> { searchInput.value=''; bookCards.forEach(c=> show(c)); categoryCards.forEach(x=> x.classList.remove('active')); categoryCards[0].classList.add('active'); });

    // Book click -> go to detail page with encoded query params
    document.querySelectorAll('.book-card').forEach(card=>{
        card.addEventListener('click', ()=>{
            const title = encodeURIComponent(card.getAttribute('data-title') || '');
            const author = encodeURIComponent(card.getAttribute('data-author') || '');
            const cat = encodeURIComponent(card.getAttribute('data-cat') || '');
            const price = encodeURIComponent(card.getAttribute('data-price') || '');
            // navigate to bookDetail.jsp with params (you should create bookDetail.jsp to read these)
            window.location.href = 'bookDetail.jsp?title=' + title + '&author=' + author + '&cat=' + cat + '&price=' + price;
        });
    });

    // initial state: show all
    filterByCategory('All');
</script>

</body>
</html>
