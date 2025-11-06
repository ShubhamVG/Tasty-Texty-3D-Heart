// Copyright (c) 2025 Shubham LaV. All Rights Reserved.

#set document(
  title: "Tasty Texty 3D Heart",
  author: "Shubham LaV",
  description: "3D Heart From Moving Text In p5.js",
  date: datetime(year: 2025, month: 11, day: 6),
) 
#set page(margin: (
  top: 1.5cm,
  bottom: 1.5cm,
  x: 1.5cm,
))
#set heading(numbering: "1.")

#show link: set text(fill: blue, weight: 700)
#show link: underline

#show title: set align(center)
#title[Tasty Texty 3D Heart]

#align(bottom, [
  Author: #link("https://github.com/ShubhamVG", "Shubham LaV")

  Email: #link("mailto:lav@brainiacs.in", "lav@brainiacs.in")

  GitHub Source: #link("https://github.com/ShubhamVG/Tasty-Texty-3D-Heart.git")
])
#pagebreak()

= Introduction to JavaScript

We are assuming that you already know the basics of programming. Knowing a
little bit --- just #emoji.hand.pinch much is enough. With that being said, here
is a very quick starter of JS!

BTW, if you want to try this hands on (not really recommended), then try
#link("https://www.programiz.com/javascript/online-compiler/")[Programiz] or
#link("https://editor.p5js.org/")[p5.js] online editors.

== Syntax

There is nothing special about the syntax of JS. The only things you have to
know about are:
+ JS heavily relies on curly braces --- `{` and `}`. Other programming languages like python relies on _indentation_ (basically spaces) instead of curly braces.
+ The comparison operator is `===` instead of the normal `==` in other languages.
+ Every JS "sentence" ends with a semi-colon (`;`) but this is optional.Everything else is the same as any other language e.g., `+ - * / % > < >= <=`.

An example code just to get familiar:
```js
// Any line starting with // is a comment. Basically text, NOT code.
// console.log is the print function in JS.

let x = 1;
console.log(x + 5); // prints 6

function greet(name) {
  // If empty name, then say 'hello person!'
  if (name === '') {
    console.log('hello person');
  } else {
    console.log('hello ' + person);
  }
}
```

== Variables & Types

JS has a couple of data types but we only care about these:
+ numbers --- integers or fractional numbers
+ boolean --- true or false
+ string --- text
+ array --- fancy way to say a list
+ null & undefined --- they represent missing values; quite useless so let's ignore these

To create a variable, you have to use the ```js let``` or ```js var``` keyword
and once it has been created, you can just change its value without the need
of those keywords. BTW, it is preferred to use ```js let``` over ```js var```
_however_ python users might find it easier to use ```js var``` (try to use
```js let``` tho').

=== Simple Types

Here is how you can declare and change values of different variables.
```js 
let secretNumber = 7.0;
secretNumber = 23;

let yesOrNo = true;
yesOrNo = false;

let yourFavPerson = 'LaV';
yourFavPerson = 'Still LaV ;D';
```

=== Array

*Note*: After writing the entire tutorial, I realized that arrays were _not_
used anywhere. Hence, it is totally okay, and even suggested for
non-programmers, to skip this section.

Arrays are quite special so they get their own section. Creating an array is
just like any other variable but to add or remove items from it, there are
functions attached to that array. You don't have to learn about most of them so
don't put too much effort memorizing this. Just skim through it. With that
being said, let's take a look at the definitions and then some examples.
#table(
  columns: (auto, auto),
  table.header(
    [*Syntax*], [*Description*],
  ),
  ```js let arr = []```,
  [Create an empty array.],
  ```js let arr = ['hi', 'people', 42]```,
  [Create an array with some items.],
  ```js arr[i]```,
  [
    Get the `i`-th item from the array.

    *Note*: First item is at index 0.
  ],
  ```js arr.push(item)```,
  [Add `item` to the array/list.],
  ```js arr.pop()```,
  [Remove and return the *last item* of the array.],
  ```js arr.length```,
  [
    Get the list length (number of items in the list).

    The `()` is not necessary for this one.
  ],
  ```js arr.slice(start, end)```,
  [
    Create a _new_ sub-array/sublist (smaller list) with items starting from
    the index at start to the index at end.
  ],
  ```js arr.splice(index, deleteCount)```,
  [Remove `deleteCount` many number of items starting from the given `index`.],
  ```js arr.splice(index, deleteCount, item1, item2, ...)```,
  [
    First remove items and then add items (`...` means as many as you want),
    all starting from the given `index`.
  ],
)

Simples examples to get the hang of all of it:
```js
let months = ['Jan'];       // months is now ['Jan']
let firstMonth = months[0]; // firstMonth = 'Jan'
months.push('Feb');         // months is now ['Jan', 'Feb']
months.push('Mar', 'Jun');  // months is now ['Jan', 'Feb', 'Mar', 'Jun']
let popped = months.pop();  // months is now ['Jan', 'Feb', 'Mar'] and popped = 'Jun'
let l = months.length;      // l = 3

let twoToThree = months.slice(1, 3);   // twoToThree = ['Feb', 'Mar']
months = ['Jan', 'Feb', 'Jun', 'Mar'];
months.splice(2, 1);                   // months is now ['Jan', 'Feb', 'Mar']
months.splice(1, 2, 'Dec')             // months is now ['Jan', 'Dec']
```

== Functions

Let's talk about how to define and use functions. Here are some examples with &
without inputs (aka arguments) and return values:

```js
function sayHello() {
  console.log("Hello!!!!!!!!!!!!");
}

function greet(name) {
  console.log("Hello " + name + "!!!!!!!!!!!!!!!!");
}

function addFive(x) {
  return x + 5;
}
```
#pagebreak()

= "Hello World" in p5.js

== What is p5.js might you be wondering?

p5.js is the graphics library you will use to make the, _\*ahem\*_, *Tasty
Texty 3D Heart*. One hell of a name, I know.

You should try the things below hands on. Go to
#link("https://editor.p5js.org/") to open the code editor --- no downloads
needed!

== Prerequisites

p5.js or rather any graphics library needs two things for it to work --- a
canvas to draw on (which you see on the screen) and a draw function to put the
shapes and pixels you want on the screen.

To setup the canvas, p5.js has the ```js setup()``` function and similarly for
draw, it has a ```js draw()``` function. It also has a preload function to load
fonts & such but we will get back to that later. For now, only ```js setup()```
and ```js draw()``` are needed.

=== Setup

```js setup``` is a simple function. It does not return any value. It only runs
once to set up things like canvas size, colors, fonts and alike.

In the setup function, you _must_ *create a canvas*. The way to do this is via
the ```js createCanvas()``` function. It requires a width and height parameter.
For our purposes, we want to create a canvas which will take all the window
space, for which you can do this:
```js
function setup() {
  createCanvas(windowWidth, windowHeight);
}
```
```js windowWidth``` and ```js windowHeight``` are already defined constant
values which are the exact size as the available space of the browser window.

=== Draw

```js draw``` is also a simple function which does not return any value. However
unlike the setup function which runs only once (obvious but important), this
function runs every frame, or simply, it runs multiple times --- a crucial
information.

Another crucial information is that to put shapes and pixels on the screen, you
need to know/decide their coordinates. p5.js can use both 2D-XY plane or 3D-XYZ
space. The 2D-XY plane is the same as what you studied in 8th grade maths 
class. Though there are two differences:
+ The origin is *not* at the center. It actually starts at the top left corner of the screen.
+ The positive side of the Y-axis goes down instead of the conventional up you see in maths.
#figure(
  image("./assets/axes.png"),
  caption: [
    XYZ space in most graphics library.

    Top-left is the origin. X', Y', Z' is where the negative side of the
    respective axes lie.
  ],
)

The best way to learn more about this function would be by an example so let's
move to that!

== Whip out the pen... Or code!

Time to start with drawing some shapes on the screen! Let's try to recall the
prerequisites we might need. Try to guess before moving on the next paragraph.
Hint: the two crucial functions in p5.js.

=== Drawing a square in p5.js

To draw anything in p5.js, we first need to setup the canvas in the `setup`
function and then in the `draw` function, write the code to actually draw.
```js
function setup() {
  // All the available space
  createCanvas(windowWidth, windowHeight);
}

function draw() {
  // Let's draw at x = 10, y = 10 with length = 50
  square(10, 10, 50);
}
```
#figure(
  rect(image("./assets/square-1.png", width: 60%)),
  caption: "Generated image by above code.",
)

You might have already inferred it at this point, the square drawing function
takes three parameters --- X-coordinate, Y-coordinate and side length of the 
square.

Obviously, you can draw multiple squares, and also, _overlap_ squares.
```js
function draw() {
  square(10, 10, 50);
  square(100, 150, 90);
  square(200, 200, 50);
  square(210, 210, 50);
}
```
Try to guess which two will overlap with each other ;)
#figure(
  rect(image("./assets/square-2.png", width: 60%)),
  caption: "Multiple squares.",
)

Here is the code for some other shapes:
```js
function draw() {
  // x, y, length
  square(10, 10, 50);
  // x, y, radius
  circle(100, 100, 60);
  // three (x, y) coordinates which are the vertices (random number BTW)
  triangle(186, 20, 350, 80, 290, 5);
  // x, y and width, height
  rect(90, 200, 160, 80);
}
```
#figure(
  rect(image("./assets/mutliple-shapes.png", width: 60%)),
  caption: "Many many shapes.",
)
#pagebreak()

= Animation In 2D

Gosh, we will finally see some action! Let's get right into it!

We will do two animations --- one with a square and the other with buncha' dots.

== Moving Square Animation

Let's think of a some logical way to move a square. Let's see, we know that
squares need a $(x, y)$ coordinate and a length, and "moving" basically means
the change of coordinates so why don't we just create a position variable and
somehow update it every once it a while?

This approach sounds totally legit. Now, let's try to figure out a way to
automatically update the position variable. Let's think... Oh wait, we know
that the `draw` function _runs every frame_, why don't we just declare a global
variable and use it as well as update it inside the draw function? Let's try
that. (Note: A global variable is a variable which lives on top of the file so
that everything in the entire file can use it.)
```js
let positionX = 10;
let positionY = 10;

function setup() {
  createCanvas(windowWidth, windowHeight);
}

function draw() {
  square(positionX, positionY, 50);

  // Every time this function runs, update the X coordinate by 0.5 unit
  positionX = positionX + 0.5;
}
```
Run this file in the #link("https://editor.p5js.org/")[p5.js online editor] and
check the results.

Hopefully you didn't slack off and actually ran the code :p If you didn't, you
still have time before I send my cat army to your location ;)

Okay now that we are on the same page, you might have realized that the square
did start to move but it left a black trail behind. Wondering why that
happened? The answer is easy --- you see, the function is just drawing and
drawing and drawing _but_ it is _never_ erasing anything, is it? So the visible
black mark is nothing but the trails of previously drawn squares. We just need
to erase them.

p5.js does not have an erase function _but_ it does have a function to fill the
entire canvas with a certain color. We can use that to always _paint the
canvas_ with white before drawing --- this way, there won't be any previous
marks left since we paint a layer of color above it.

That described function is `background`. It is quite a versatile function. It
can take anything as a parameter really. For example, a color name, or RGB
values (3 numbers, one for each R, G & B), and many more. Anyways, let's take a
look at how will look in our case:
```js
let positionX = 10;
let positionY = 10;

function setup() {
  createCanvas(windowWidth, windowHeight);
}

function draw() {
  background('white');
  square(positionX, positionY, 50);

  // Every time this function runs, update the X coordinate by 0.5 unit
  positionX = positionX + 0.5;
}
```
Voila! The square moves!!! Similarly, you can update the Y-coordinate too and
the square will start moving in a diagonal. You can also update its length ---
there are endless possibilities. Sometimes the square might go out of the
canvas but you can just add a check with an if statement to start rolling it
back once it leaves the canvas.

== Rotating Square animation

Let's try to rotate a square now. For that, we have a `rotate(angle)` function.
Well, this `rotate` function works very differently than what you might imagine
so lemme describe what it does. The `rotate` function rotates the entire canvas
*around the origin* (very important). So, if you run this code:
```js
let rot = 0.0;

function setup() {
  createCanvas(windowWidth, windowHeight);
}

function draw() {
  background('white');
  rotate(rot);
  square(10, 10, 50);
  rot += 0.03;
}
```
you will see that the square is rotating like a fan blade instead of rotating
around its center. Not all graphics libraries do this --- they generally have a
dedicated `rotateObject` (or alike) function. However for p5.js, we don't have
that :p

There is a hack to rotate objects tho' it is quite a stretch. Let me explain.
So, we see that `rotate` rotates around the origin so what if we just put the
square's center on the origin? Let's try that. Actually, let's first try to put
the square's center on the origin. The code for that will be this:
```js
function setup() {
  createCanvas(windowWidth, windowHeight);
}

function draw() {
  background('white');
  let len = 50;

  // To horizontally center, put half the width to the left of the origin:
  //   centerX = origin.x - width/2
  // Same for verticle axis: centerY = origin.y - height/2
  //
  // For us, origin is (0, 0) so we can skip writing the "0 - ..." stuff
  square(-len/2, -len/2, len);
}
```
Let's try to rotate this now just to check:
```js
let rot = 0.0;

function setup() {
  createCanvas(windowWidth, windowHeight);
}

function draw() {
  // Clear the screen
  background('white');

  // Rotate the canvas
  rotate(rot);

  // Draw the square after shifting it
  let len = 50;
  square(-len/2, -len/2, len);

  // Increase rotation angle
  rot += 0.03;
}
```
You can see that the square is mounted on the center and rotates properly but
it is cut off --- not every part of it is on the screen. How do we solve this?
Easy, let's just `translate` the origin to our desired position!
```js
let rot = 0.0;

function setup() {
  createCanvas(windowWidth, windowHeight);
}

function draw() {
  background('white');

  // center of the square
  let x = 50;
  let y = 50;

  translate(x, y); // Translate/shift the origin
  rotate(rot);     // Rotate

  // This can still stay the same because the origin is still (0, 0) internally
  let len = 50;
  square(-len/2, -len/2, len);

  // Increase rotation angle
  rot += 0.03;
}
```
Great! Everything works now. We did it!!! We can move to the other animations
now.

== Spinning Dots With Trigonometry

This will be an interesting one because we _won't be using translate or
rotate_. Crazy, I knowwww --- Or rather, the power of trigonometry ;)

But first, let's draw a circle with dots using trigonometry. BTW, don't care
about the maths right now. You may have studied this in 10th/11th grade but it
doesn't really matter. Just knowing that it works is enough.

To get the points of a circle of radius $r$ around the origin, we can use this
equation:

$ x = r dot cos(theta) $
$ y = r dot sin(theta) $
$ "where" theta "goes from" 0 degree "to" 360 degree ("or" 2pi) $

And if you want the center of the circle to be at some (m, n) instead of the
origin, then use this equation:

$ x = r dot cos(theta) + m $
$ y = r dot sin(theta) + n $

Now, let's quickly code this up! To create buncha' dots, we will use the circle
draw function. We will also color them using the `fill` function. BTW, p5.js
and actually most _sane_ graphics libraries use radians instead of degrees. If
you are comfy with using radians, great! If not, don't worry, just add
`angleMode(DEGREES)` in the setup function. Just like this:
```js
function setup() {
  createCanvas(windowWidth, windowHeight);

  // Fill every shape with this color, could have gone to draw function as well
  fill('black');
  angleMode(DEGREES);
}

function draw() {
  background('white');

  let r = 50;
  let centerX = 100;
  let centerY = 100;

  // Draw a dot every 10 degrees, otherwise, there would be too many
  for (let theta = 0; theta < 360; theta += 10) {
    let x = r * cos(theta) + centerX;
    let y = r * sin(theta) + centerY;
    circle(x, y, 5); // 5 here is the dot's radius, not the circle's
  }
}
```
#figure(
  rect(image("./assets/circle-dots.png"), width: 60%),
  caption: [ Generated image from the above code. ],
)

Great, we have our circle. Now we have to spin it but let's have some maths
talk before that. If you aren't a maths person, you don't have to put your head
into this. Just read the equation and that should be enough.

So, trigonometric functions have this great feature where they start to repeat
after a certain interval. It doesn't matter what interval, just knowing there
is one is really helpful. Sooooooo, we can use this information and add a
_phase_ to our angle theta and we can keep increasing the phase and that will
automatically rotate the dots. The text explanation might be hard to grasp so
just run this code to understand:
```js
let phase = 0;

function setup() {
  createCanvas(windowWidth, windowHeight);

  // Fill every shape with this color, could have gone to draw function as well
  fill('black');
  angleMode(DEGREES);
}

function draw() {
  background('white');

  let r = 50;
  let centerX = 100;
  let centerY = 100;

  // Draw a dot every 10 degrees, otherwise, there would be too many
  for (let theta = 0; theta < 360; theta += 10) {
    let x = r * cos(theta + phase) + centerX;
    let y = r * sin(theta + phase) + centerY;
    circle(x, y, 5); // 5 here is the dot's radius, not the circle's
  }

  // After every time the circle is drawn, increase the phase by 1 degree
  phase += 1;
}
```

Basically, the phase pushes the angle a little bit, and we know that angles or
trig functions start to repeat after a certain interval, hence we get this
spinning effect.
#pagebreak()

= Introduction To 3D

The heading should be a good enough description. Let's get right into it!

== Prerequisite

Using 3D in p5.js is really simple. Just remember these things to switch from
2D to 3D:
+ Adding a 3D parameter to the canvas to inform it to switch to 3D mode.
+ Preload a font --- Apparently, 3D mode loses all fonts. Hence, You must load a font manually before using it.
+ The origin is now the center of the screen instead of the top-left corner.
+ You can now use (x, y, z) coordinates --- three points instead of two numbers i.e., (x, y).
+ There are many new functions unlocked now like `rotateY`, `rotateZ`,
`sheerX`, etc. which is essentially "apply this operation" but to only 1 axis
instead of the "around the origin" which is the norm as we saw in 2D mode.

The last 3 points shouldn't be issues, I suppose. And don't sweat about the
first two either. For the first one, you just have to add an extra parameter to
the createCanvas function like this:
```js
// This WEBGL argument tells the canvas to switch to 3D mode
createCanvas(width, height, WEBGL);
```

As for preloading a font, and rendering text, just follow this code/template:
```js
let myFont;

function preload() {
  // Loading the font
  myFont = loadFont('link-to-a-font');
}

function setup() {
  createCanvas(windowWidth, windowHeight, WEBGL);

  // Using the font
  textFont(myFont);

  // You can also customize fonts, no need obviously
  textSize(20);
}

function draw() {
  background('white');

  // Fill also sets font color
  fill('black');

  // Only takes (x, y) coordinates. The origin is now the center of the screen.
  //
  // To add a z-coordinate, use the translate(x, y, z) function to set a
  // z-coordinate, draw the text, and then un-translate.
  //
  // Rarely ever needed to use the z-coordinate with text though.
  text('Hello world!', 50, 50);
}
```
#figure(
  rect(image("./assets/text-3d.png", width: 60%)),
  caption: [
    Generated image from the above code.

    Might look differently on your screen as canvas size, etc. might differ.
  ],
)

As for the font link, you can either upload a font file (.ttf or .otf) to your
p5.js project but this is only possible if you have a p5.js account or if you
are coding locally (not in the web editor).

However, I'm assuming you are like me --- without a p5.js account. In this
case, just find an online hosted font and use its link. I won't suggest wasting
any time on finding the perfect font for now. Just use this one I found online:
`https://cdnjs.cloudflare.com/ajax/libs/bwip-js/2.0.6/Inconsolata.otf`

This is how the preload function will look like:
```js
let myFont;

function preload() {
  myFont = loadFont('https://cdnjs.cloudflare.com/ajax/libs/bwip-js/2.0.6/Inconsolata.otf');
}
```
#pagebreak()

= THE FINAL COUNTDOWN

FINALLY WE ARE AT THE PART WHERE WE START ACTUALLY DRAW THE DAMN HEART! WITHOUT
ANY FURTHER ADO, LET'S DIVE RIGHT IT!!!

== Heart In 2D

Let's create a heart in 2D first using dots, just like we made the circle. For
that, you can use this parametric equation:
$ cases(
  x = 16 dot sin^3(t),
  /* blank line for space */,
  y = -13 dot cos(t) + 5 dot cos(2 t) + 2 dot cos(3 dot t) + cos(4 dot t),
) $

This will create a heart shape around the origin. It may be small so if you
want to scale it up, then multiply the $x$ and $y$ value with a scale factor.
A scale of 5 sounds good. The range of $t$ could be anything. For our case,
let's take it in the range of -5 to 5.

I won't give you the solution for this one. You are on your own ;)

I'll only tell you these things:
- Just like the dots-circle where you created a loop to take $theta$ from $0 degree$ to $360 degree$ and added $10 degree$ every iteration, here create a loop to take $t$ from $-5$ to $5$. You can choose any amount for the increment. Play around and find whatever looks the best!
- Feel free to look at the previous code blocks. You can copy paste any of them right away and change it to your liking.
- Optionally, use a black background and fill the dots with pink.

== Move Or Spin The Heart

Why not? You already know how adding phase works. It will work for this too.
Add it ;)

== Move To 3D

Time to move to 3D! Since it is the beginning, just rewrite your current code
so that it now uses the 3D mode instead of the 2D mode but everything will look
the same.

You gotta do this yourself as well. All the best! Come back when you are done.
But before you go, have some hints:
- Change the `createCanvas` function to use 3D mode.
- Preloading font ain't required yet since we are still using dots.
- Origin is now the center of the screen.
#pagebreak()

Great job! You have almost made it to the end. Actually, this might be the last
section. I don't know. I'm not planning this xD. It is time to replace the dots
with the text. Lemme help you with the preloading and setting up the text. You
do the rest like replacing the "draw dots" with "draw text". You might also
need to increase the scale factor. You'll need a big heart for this (pun
intended), otherwise the render will look very scrunchy (whatever this means).

```js
let myFont;

function preload() {
  myFont = loadFont('https://cdnjs.cloudflare.com/ajax/libs/bwip-js/2.0.6/Inconsolata.otf');
}

function setup() {
  createCanvas(windowWidth, windowHeight, WEBGL);
  textFont(myFont);
  noStroke(); // Remove the outline (color) from text or shapes
  fill('pink'); // This will change shapes and text color to pink
}
```

After you are done, rotate the text by umm, $90 degree$ (or $pi/2$) on the
Y-axis. Your hint will be this template:
```js
// Somewhere in the loop
// ...

// TODO: write code to translate the origin to (x, y)
// TODO: use rotateY to rotate the Y axis with the desired angle
text("i love you", 0, 0); // Note: using (0, 0) instead of (x, y)

// The rotation and translations will stack i.e., they will increment each time
// the loop runs. Hence, you have to unrotate and untranslate everything.
// TODO: unrotate i.e., use rotateY with the negative of the angle you just used
// TODO: untranslate i.e., use translate with negative inputs of what you used before
```
Running the code should give you an image which looks somewhat like this:
#figure(image("./assets/heart-flat.png", width: 60%))

You just saw that using no rotation looked quite good but quite 2D whereas
using $90 degree$ made everything too flat. What if you use something
inbetween? Do that! I suggest subtracting a few degrees or radians. Maybe use
$33 degree$ or $pi/2 - 1$.

If you did everything correctly, then your output will look like this:
#figure(image("./assets/final-heart.png", width: 60%))
If not, you may have messed up somewhere, maybe its the unrotate or untranslate
or maybe used the + sign in place of - or vice versa. Look around.

Andddddddddd, if your heart looks like that, and is spinning, THEN CONGRATS!
YOU MADE IT, HOOORAYYYYY!!!!!!!!!!!!!


Now the only thing left is to do your own final touches and improve. Maybe use
a better font, or rotate the X or Y axis entirely, not just the text ;)
Why not even spin the axis while the letters are spinning as well? The
possibilities are endless, and what is even better is that you make them :)

Send me a screenshot or recording on Discord. Congrats again!
