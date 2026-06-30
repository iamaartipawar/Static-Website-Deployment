 // ===== TRENDING SONGS =====
const songs = [
  {
    title: "Majboor",
    artist: "Sheheryar Rehan, Zoha Waseem",
    img: "images/song1.jpg"
  },
  {
    title: "Chand Mera Dil - Title Track",
    artist: "Sachin-Jigar, Faheem Abdullah, Amitabh",
    img: "images/song2.jpg"
  },
  {
    title: "Kya Kamaal Hai (From Main Vaapas Aaunga)",
    artist: "A.R. Rahman, Diljit Dosanjh, Irshad Kamil",
    img: "images/song3.jpg"
  },
  {
    title: "Jab Talak - From Cocktail 2",
    artist: "Pritam, Arijit Singh, Amitabh Bhattacharya",
    img: "images/song4.jpg"
  },
  {
    title: "Dheema (From Love Insurance Kompany)",
    artist: "Anirudh Ravichander, Vignesh Shivan",
    img: "images/song5.jpg"
  },
  {
    title: "Amsham",
 artist: "Aksomaniac, M.H.R, Circle Tone",
    img: "images/song6.jpg"
  }
];

// ===== POPULAR ARTISTS =====
const artists = [
  { name: "Pritam",         img: "images/artist1.jpg" },
  { name: "A.R. Rahman",    img: "images/artist2.jpg" },
  { name: "Arijit Singh",   img: "images/artist3.jpg" },
  { name: "Sachin-Jigar",   img: "images/artist4.jpg" },
  { name: "Vishal-Shekhar", img: "images/artist5.jpg" },
  { name: "Atif Aslam",     img: "images/artist6.jpg" }
];

// ===== POPULAR ALBUMS =====
const albums = [
  { title: "Tum Hi Ho",          artist: "Arijit Singh",       img: "images/album1.jpg" },
  { title: "Jai Ho",             artist: "A.R. Rahman",        img: "images/album2.jpg" },
  { title: "Kesariya",           artist: "Pritam",             img: "images/album3.jpg" },
  { title: "Channa Mereya",      artist: "Pritam, Arijit",     img: "images/album4.jpg" },
  { title: "Tera Hone Laga Hoon",artist: "Atif Aslam",         img: "images/album5.jpg" },
  { title: "Senorita",           artist: "Vishal-Shekhar",     img: "images/album6.jpg" }
];

// ===== CARD BUILDER =====
function makeCard(item, type) {
  const isArtist = type === "artist";
  return `
 <div class="card ${isArtist ? 'artist' : ''}">
      <img src="${item.img}"
           alt="${item.title || item.name}"
           onerror="this.src='images/placeholder.jpg'"/>
      <h4>${item.title || item.name}</h4>
      <p>${item.artist || (isArtist ? 'Artist' : '')}</p>
    </div>`;
}

// ===== RENDER ALL SECTIONS =====
document.getElementById("songs-row").innerHTML =
  songs.map(s => makeCard(s, "song")).join("");

document.getElementById("artists-row").innerHTML =
  artists.map(a => makeCard(a, "artist")).join("");

document.getElementById("albums-row").innerHTML =
  albums.map(a => makeCard(a, "album")).join("");

// ===== CLICK FEEDBACK =====
document.querySelectorAll(".card").forEach(card => {
  card.addEventListener("click", () => {
    alert("▶ Playing: " + card.querySelector("h4").innerText);
  });
});