xmoleave
--------

I don't know if there's an easy way to logout of XMonad from a terminal. I
couldn't find one, so I wrote this.

In your XMonad config, add the provided `xmoleave` event hook. Then, when
you run this program, it sends an X event. This event is intercepted, and
XMonad exits cleanly. Real simple.
