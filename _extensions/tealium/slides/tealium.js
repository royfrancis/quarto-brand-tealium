// The scroll view on phones doesn't update the dark background class between slides, which the logo and the menu icon follow
window.tealium = () => ({
  id: "tealium",
  init: (deck) => {
    deck.on("slidechanged", ({ currentSlide }) => {
      if (deck.isScrollView?.()) {
        deck.getRevealElement().classList.toggle("has-dark-background", currentSlide.classList.contains("has-dark-background"));
      }
    });
  },
});
