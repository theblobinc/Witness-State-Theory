# Source transcript — "What are you doing, step function?" (step functions, Heaviside, operational calculus, Laplace transforms, Fourier series of the square wave, Gibbs phenomenon, top-hat/rectangle function)

- Supplied by: Hugh Armstrong, main chat, Sat Jan 2, 2027, 7:27 AM America/Whitehorse
- Provenance: video transcript pasted by Hugh as context for WCAS and WST, on the grounds that the programme already works with operational calculus, Heaviside transforms and Laplace transforms. Source video title/URL not supplied; transcript text below is verbatim as received (auto-transcription artifacts preserved, e.g. "lelass/applause transform" = Laplace transform, "sign" rendered for sine in the Fourier passage, "Philip Tophat" corrected in-video to Philip O. Woodward).
- Status: reading/context material. Every mathematical claim in it is a LEAD until verified exactly, per the standing evidence rule. The elementary claims (Heaviside shift theorem for the Laplace transform, square-wave Fourier coefficients 4/(nπ) for odd n, Gibbs overshoot at jump discontinuities, top hat = difference of two shifted Heavisides) are standard textbook material.
- Companion note: wcas-crosslab-20270102-heaviside-context.md (typed-signature extraction and the WST/DUO relevance).

---

Chapter 1: Intro
0:00
0 seconds
What are you doing? Step function. I I thought I had come up with this stupid joke, but when I found it in my notes
0:07
7 seconds
from many months ago, there was a link to this post. So perhaps it was never my joke to begin with. Frankly, I'm not sure I would want to take credit.
0:17
17 seconds
Anyways, there are two parts to the what are you doing step function joke. The first part is the mathematical connection. What is a step function?
0:26
26 seconds
What does a step function do? And the other part, well, I think we're just going to explain the math part. I suppose we ought to start with the
0:35
35 seconds
definition. Wikipedia says that a function from the real numbers to the real numbers is called a step function
0:42
42 seconds
if it can be written as a finite sum of real number multiples of indicator
0:49
49 seconds
functions. We'll clarify all of that later. But what do you think a step function is? It has got to be a function that looks something like this, right?
0:57
57 seconds
on account of the steps and all. Yeah, that's pretty much right. More or less, in real life, steps have these vertical
1:05
1 minute, 5 seconds
parts to support the stairs. But in math, such things would be utterly unacceptable for a function. Although
1:12
1 minute, 12 seconds
sometimes step functions are drawn with these vertical jumps. It it kind of just depends, but they're not actually part of the function. Are you ready to meet
Chapter 2: Floor and Ceiling
1:20
1 minute, 20 seconds
some celebrities? All right, two famous step functions are the floor and ceiling functions. Put simply, these functions round down and round up, respectively.
1:32
1 minute, 32 seconds
Be wary, though. If we're to the right of zero, then rounding up takes us further from zero, from one number to a
1:40
1 minute, 40 seconds
bigger integer. But if we're to the left of zero, then rounding up takes us to a less negative number. It actually takes
1:48
1 minute, 48 seconds
us closer to zero. Even though -2 is in some sense a bigger number, -1 is
1:55
1 minute, 55 seconds
greater than -1.6. So rounding up takes us to -1. We can see that of course in the graph of the ceiling function over
2:03
2 minutes, 3 seconds
here where x is almost -3. The ceiling function rounds it up to y = -2. Similar
2:11
2 minutes, 11 seconds
things apply to the floor function. Just be careful. The floor function is sometimes denoted int for introverted,
2:18
2 minutes, 18 seconds
intuitive, and sorry for for integer, and it's called the greatest integer function because it outputs the greatest integer less than or equal to the input.
2:29
2 minutes, 29 seconds
I really love this notation for floor and ceiling, which was introduced by Kenneth Iverson in his 1962 book, A
2:37
2 minutes, 37 seconds
Programming Language. But in general, there are quite a few notations that have been and still are used. Here's a horrifying one. Double brackets for
2:46
2 minutes, 46 seconds
floor and reverse double brackets for ceiling. This abominable alternative really makes me yearn for a wall and
2:55
2 minutes, 55 seconds
door function pair, but alas, no. It's just floor and ceiling. The big twist is these are well-known functions, but
3:03
3 minutes, 3 seconds
they're maybe not step functions. What are you doing step function? Maybe this,
3:10
3 minutes, 10 seconds
maybe not. As with most things, it depends on your definition. For example, when I say most things, I mean all
3:17
3 minutes, 17 seconds
things. Of course, everybody knows that the Wikipedia definition for a step function is, say it with me, a finite sum of real number multiples of
3:25
3 minutes, 25 seconds
indicator functions. The key word is finite. For the floor and ceiling functions, we would need an infinite number of indicator intervals. These
3:34
3 minutes, 34 seconds
functions just go on and on. So by that definition, the floor and ceiling technically not step functions. Note the
3:42
3 minutes, 42 seconds
madeup example I showed at the beginning of the video where we had a finite number of intervals. These two intervals on the ends go on forever. So the total
3:52
3 minutes, 52 seconds
number of intervals is just five. Of course, this leaves us all yearning for a well-known example of an actual step function. And a classic example of that
Chapter 3: sgn(x)
4:01
4 minutes, 1 second
would be the sign or signation function denoted sgn of x. This is a very simple step function that indicates the sign of
4:10
4 minutes, 10 seconds
the input. If x is negative, sin of x is -1. If x is zero, sin of x is zero. And
4:16
4 minutes, 16 seconds
if x is positive, sin of x is positive 1. Hence, any real number x can be expressed as the product of its image
4:25
4 minutes, 25 seconds
under the sign function and its absolute value. This is even by Wikipedia's strict definition a step function. Now's
4:32
4 minutes, 32 seconds
a good time to take a closer look at this definition to confirm that. Like we said, it's got to be a finite sum of real numbers times indicator functions.
4:42
4 minutes, 42 seconds
Each indicator function denoted z ai indicates on and hence has a value of
4:49
4 minutes, 49 seconds
one over its interval. The one that's written in its subscript. You can see that here. Z AI is one if X is in that
4:58
4 minutes, 58 seconds
interval and it's zero otherwise. Since the only nonzero value that the indicator functions take is one, they're
5:06
5 minutes, 6 seconds
sometimes denoted not with the Greek letter Z, but instead with a bold face one. And if you don't have a fat Sharpie
5:13
5 minutes, 13 seconds
around, another option is the black board bold one like that. Of course with our sign function indicating one or zero
5:22
5 minutes, 22 seconds
isn't enough because this function also has a value of negative 1. And that's why in the definition of a step function each indicator z ai is permitted a
5:31
5 minutes, 31 seconds
corresponding real number coefficient alpha i. The indicator function turns it on for that particular interval and then
5:39
5 minutes, 39 seconds
the real number coefficient scales it to whatever the correct value is. Hence, to be compliant with the definition, we could write our sign function like this.
5:48
5 minutes, 48 seconds
You may notice this second term is just zero. The reason it's here is to be in accordance with the definition. There are two other restrictions in the
5:56
5 minutes, 56 seconds
definition [music] that aren't included in this printout. One is that none of the intervals share any elements. We call them disjoint. For example, you can
6:05
6 minutes, 5 seconds
see this interval goes right up to zero, but doesn't include it. This one goes right up to zero, but doesn't include it. This is the only one that includes
6:13
6 minutes, 13 seconds
zero. The other restriction not listed on this printout is that the intervals when combined must make up the entire real number line. We might not want to
6:21
6 minutes, 21 seconds
include the second term because why bother? It's just a zero. But without it, the intervals would only be these two. And when combined, they don't make
6:29
6 minutes, 29 seconds
up the whole real number line because they don't include zero. It would perhaps be more natural to just not have an indicator function at xals 0. That
6:39
6 minutes, 39 seconds
way, nothing would turn on at xals 0. So the output of the function would be zero as needed. A less natural solution would be to have both of these indicator
6:47
6 minutes, 47 seconds
functions on at zero. Then since this one is negative 1 and this one is positive 1, they would add together to zero again as needed. But if we want to
6:57
6 minutes, 57 seconds
stick to the letter of the law, we'd write it like this. But then there could also be dispute of whether or not a trivial interval like this is even
7:06
7 minutes, 6 seconds
allowed. This contains just a single number. But YouTube doesn't really like controversial topics in its videos, so
7:13
7 minutes, 13 seconds
I'm not going to touch that with a 3.048 meter pole. Anyhow, being able to write it like this shows that indeed the sign
7:20
7 minutes, 20 seconds
function is a step function, though we'd probably all just prefer to use peace-wise function notation. Very similar to the sign function is another
Chapter 4: Heaviside Function
7:28
7 minutes, 28 seconds
step function which is perhaps among the most famous, the venerated heavyside function. And it looks like this. An
7:37
7 minutes, 37 seconds
image of zero on the left, an image of 1/2 at zero, though this part of the definition varies, and an image of one
7:46
7 minutes, 46 seconds
on the right of zero, or the heavy side, hence the name. It was introduced by a fellow named Oliver Heavyside, who was
7:54
7 minutes, 54 seconds
ranked fifth out of 500 in the Camden House Grammar School in the year 1865.
8:00
8 minutes
Heavyside used this function to help describe systems that had no disturbing force until time t equals zero and then
8:09
8 minutes, 9 seconds
behave normally afterwards. Heavyside used old reliable, the bold one to denote this function, but we might
8:16
8 minutes, 16 seconds
choose to denote it h of t for our own convenience. We could also put a little c in the subscript of the h if we wanted
8:24
8 minutes, 24 seconds
to to indicate that the function turns on at xals c. By default, we assume that C would be zero and it turns on at zero.
8:33
8 minutes, 33 seconds
Heavyside used the function in his newly developed operational calculus, which was a method to turn differential equations into algebra problems by
8:42
8 minutes, 42 seconds
treating ddt as an operator and manipulating it somewhat carelessly like any other variable. A similar technique
8:49
8 minutes, 49 seconds
was made rigorous by the method of lelass transforms which eventually replaced Heavyside's operational
8:56
8 minutes, 56 seconds
calculus. Here's the definition of the applause transform of a function f of t.
9:02
9 minutes, 2 seconds
Notice that it itself is a function of s. So sometimes it would be denoted big f of s where s is a complex variable. It
9:11
9 minutes, 11 seconds
exists on the complex plane, not the number line. I'm bringing these up just to show you an example of how the heavy side function can simplify things.
9:19
9 minutes, 19 seconds
Suppose we're dealing with a function g of t. And g of t is just like this other function f of t except g of t doesn't
9:28
9 minutes, 28 seconds
start acting so to speak until t equals c. It's off until t equals c and then it begins and it looks just like f of t.
9:38
9 minutes, 38 seconds
Using the heavy side function just shifted over c units. We can easily write g of t using f of t. We've shifted
9:46
9 minutes, 46 seconds
f over c units by writing minus c in the input. and the heavy side function has been shifted over C units by writing
9:53
9 minutes, 53 seconds
that in the subscript. Now finding the applause transform of this function which might appear a bit messy because of its weird behavior being off until t=
10:03
10 minutes, 3 seconds
c is in fact no more difficult than finding the applause transform of f of t itself. By definition the lelass
10:11
10 minutes, 11 seconds
transform of g of t is this using our rewritten version of it. Of course, this heavy side function is going to turn
10:18
10 minutes, 18 seconds
everything off until t equals c. So, we can rewrite the integral like so. We can then make a change of variable to clean things up some. Now, we're integrating
10:27
10 minutes, 27 seconds
with respect to z. So, e to the s c is a constant we can pull out.
10:36
10 minutes, 36 seconds
And now that we've cleaned up the junk, what is this here? By definition, it's the lelass transform of f of t. Z is
10:44
10 minutes, 44 seconds
just a dummy variable here. This integral is the applause transform. And so we can finish off by writing this as
10:50
10 minutes, 50 seconds
e to the s c * big f of s. And so using the heavy side function, we were easily able to write g of t in terms of f of t
10:59
10 minutes, 59 seconds
and then find its applause transform in terms of the simpler function f of t's applause transform. What are you doing
11:08
11 minutes, 8 seconds
step function? I'm helping with applause transforms. One type of step function we haven't seen yet is a periodic step
Chapter 5: Square Wave
11:16
11 minutes, 16 seconds
function. The perfect example of that is the square wave. It kind of looks like a sine wave except it's flat rather than
11:24
11 minutes, 24 seconds
curvy, but it certainly doesn't sound like a sine wave. Here's the soft kiss of a sine wave
11:31
11 minutes, 31 seconds
[music]
11:32
11 minutes, 32 seconds
and the abrasive hum of a square wave. All right, let me just Ow. God.
11:40
11 minutes, 40 seconds
[clears throat] Let [snorts] me just let me just get my lights back on here.
11:45
11 minutes, 45 seconds
Abracadabra. Oiler kazam. And now I'll just put away my magic wand and we can proceed with this intellectual
11:53
11 minutes, 53 seconds
discussion. Since we spend so much time in high school learning how to handle s and cosine functions, you might be a little disappointed to know that there
12:01
12 minutes, 1 second
are other periodic functions too, like our square wave. Why can't everything be simple, just signs and cosiness? Um well
12:10
12 minutes, 10 seconds
everything can be ss and cosiness. A periodic function can be expressed as what's called a forier series which
12:19
12 minutes, 19 seconds
allows an unusual periodic function f of t to be treated as a combination of familiar s and cosine functions using
12:28
12 minutes, 28 seconds
this equation. Isn't that so much simpler? So long as the periodic function f of t is reasonably well
12:35
12 minutes, 35 seconds
behaved like our square function is a good boy. Then this equality will hold allowing us to approximate the function
12:43
12 minutes, 43 seconds
as closely as needed using signs and cosiness. This value a 0 is the average
12:50
12 minutes, 50 seconds
value of the function over one period length. Big t of course is the period length. In the case of our square wave,
12:59
12 minutes, 59 seconds
that period length is 1. The other coefficients a n and bn are calculated via these integrals which are also taken
13:08
13 minutes, 8 seconds
over one period length. Little t is the independent variable which we're often thinking of as time in these
13:15
13 minutes, 15 seconds
applications. And lastly, of course, n is the indexing variable which counts 1 2 3 etc. as we go through these sums.
13:24
13 minutes, 24 seconds
All right, with these simple formulas in hand, what does our beautiful square wave look like as a forier series? We
13:31
13 minutes, 31 seconds
could just describe it in this peiewise manner and then say it's periodic with the period equal to 1 to extend it to the rest of the real numbers. But we want it in terms of signs and cosiness.
13:43
13 minutes, 43 seconds
So how do we do that? Well, a0 remember is the average value of the function over one period length. Of course, one
13:51
13 minutes, 51 seconds
whole period length, whether we're looking from here to here or here to here, just includes some negative 1 and
13:58
13 minutes, 58 seconds
an equal amount of positive one. The average value is clearly in between zero. Also, notice what happens to our
14:05
14 minutes, 5 seconds
square wave if we rotate it 180° about the origin. It looks exactly the same, right? So, this is an odd function.
14:14
14 minutes, 14 seconds
Which trig function is odd? It's not cosine. cosine is even because it's symmetric across the y-axis. It's sign
14:21
14 minutes, 21 seconds
that's odd. As a result, the square waves forier series is not going to have any cosine functions. It's only going to
14:29
14 minutes, 29 seconds
have signs. All right, we've made our job simpler. A 0 is zero. All of this is zero. We don't have any cosiness.
14:35
14 minutes, 35 seconds
Cosine's even. Whereas this is odd. So, we just need to look at this. We just need to calculate these bn coefficients,
14:43
14 minutes, 43 seconds
which looks like that. And that's pretty straightforward. We just split our integral up across the two parts of the square wave and we arrive at a nice
14:51
14 minutes, 51 seconds
answer. As a very quick explanation, big t is 1. From 0 to 1/2, the square wave is positive 1. But from 1/2 to 1, the
14:59
14 minutes, 59 seconds
square wave is negative 1. Hence this negative. So f of t is gone because it's been replaced by its values over these intervals positive 1 and negative 1.
15:08
15 minutes, 8 seconds
Then the integration and evaluation is pretty straightforward. If you know any calculus, the derivative of cosine is negative sign. You got the chain rule to
15:16
15 minutes, 16 seconds
worry about. That's why we have this division. Cosine of 2 pi n is always one no matter what n is. So 1 + 1 gives us
15:24
15 minutes, 24 seconds
the two that we factor out. And of course we also have minus2 copies of cosine of pi n and we get here. Now
15:30
15 minutes, 30 seconds
remember this is the coefficient bn. If we look back at what the forier series is, we can see that we're going to need
15:37
15 minutes, 37 seconds
bn from n= 1 to infinity. But each bn is getting multiplied by this. Now we're in
15:44
15 minutes, 44 seconds
luck because for even values of n, we're going to have cosine of 2 pi, cosine of 4 pi, and so on. And all of those have
15:53
15 minutes, 53 seconds
values of 1. So this will be 1 - 1 or zero. These terms are just going to go away. On the other hand, if n is odd,
16:00
16 minutes
we're going to have cosine of pi, cosine of 3 pi, and so on. Those are negative 1. So 1 - 1. So 2 * 2 that's going to be
16:10
16 minutes, 10 seconds
4 over n. And so the fora series for our square wave looks like this.
16:17
16 minutes, 17 seconds
When n= 1 we have 4 over * 1 multiplied by s of 2i * 1 * t. When
16:24
16 minutes, 24 seconds
n= 2 we get 0. So then when n= 3 we get here 4 over 3 p * s of 2 * that value of n which is 3. So we get 6 pi t n= 4 gives us 0. So then we get n= 5.
16:32
16 minutes, 32 seconds
And so on. And remember, we can get as close an approximation to the square wave as we want by taking more and more terms of the Forier series. If we take
16:41
16 minutes, 41 seconds
just the first three terms and plot them on a graph, this is what we get. H, I would say that's not too shabby. But
16:48
16 minutes, 48 seconds
what if we take 11 terms of the Forier series? Well, then that is pretty sweet.
16:54
16 minutes, 54 seconds
A step function that's flat and janky, so well approximated simply from sign functions. An interesting feature of
17:03
17 minutes, 3 seconds
this graph is how the Forier series seems to overshoot those jumps in the square wave. This is caused of course in
17:11
17 minutes, 11 seconds
those jump discontinuities and hence can be found in the Forier approximations of any step function. It's called the Gibbs
17:19
17 minutes, 19 seconds
phenomenon. It's named after a sort of anamatapia of its distinct shape.
17:24
17 minutes, 24 seconds
Imagine you were trying to describe this graph with mouth sounds. You would go
17:31
17 minutes, 31 seconds
Gibb Gibbs, hence the name. And this phenomenon was described by a man who
17:37
17 minutes, 37 seconds
invented vector calculus, Josiah Willard Gibbs. So what are you doing step
17:44
17 minutes, 44 seconds
function? Well, since the instantaneous jumps seen in a step function aren't actually possible in reality. Any real step function is going to be doing this.
17:57
17 minutes, 57 seconds
All right. Can can can you please stop doing that step function? Step function.
Chapter 6: Two More Step Functions
18:02
18 minutes, 2 seconds
Stop. A [clears throat] trivial example of a step function is the constant function. It's kind of like the bottom
18:08
18 minutes, 8 seconds
of a staircase except forever. For a constant function, the one interval per definition of a step function is the
18:16
18 minutes, 16 seconds
entire real number line. One more step function for the road. It's the top hat function. Its appearance of course
18:24
18 minutes, 24 seconds
explains the name, though it has a few other names as well. This cutie is denoted with an uppercase pi, which seems a little on the nose. It's defined
18:32
18 minutes, 32 seconds
like so, where big t is used to describe the length of the nonzero interval. In this case, that's one. As usual with
18:39
18 minutes, 39 seconds
these step functions, the value at the jumps varies, but it hardly ever matters. The top hat function was first
18:46
18 minutes, 46 seconds
introduced in 1953 by Philip Tophat in probability and information theory with applications to radar in which he left
18:55
18 minutes, 55 seconds
the value of the function at the jumps undefined and as you can tell he gave it a different name wrecked for rectangle
19:03
19 minutes, 3 seconds
function. These definitions of the function are nice but we can also write the top hat function in terms of the aforementioned heavy side function and
19:12
19 minutes, 12 seconds
we can do it just like this. The first heavyside function is shifted a half unit to the left and gives us the signal we want and a lot more. Then we subtract
19:20
19 minutes, 20 seconds
the second heavyside function which is shifted half a unit to the right to turn the unwanted signal off leaving behind
19:27
19 minutes, 27 seconds
the top hat function. Let's finish with a quick example of using a version of this top hat function. Let's say that x
19:35
19 minutes, 35 seconds
is length in seconds of uh uh an 8-week old baby's smile. Stay with me here.
19:42
19 minutes, 42 seconds
What's then the probability that X is at least 10? Well, what if I told you these were the smiling times of 50 the
19:51
19 minutes, 51 seconds
quantity 8 week the length of time old babies. If we plot these times on a histogram, we get something awfully reminiscent of the top hat function.
20:01
20 minutes, 1 second
It's pretty much just flat. It's uniform across the top and then it's just zero everywhere else. That's data that's not
20:09
20 minutes, 9 seconds
shown because there isn't any. Then perhaps from past experimental data, we assume the smiling time of a random 8-week old baby is uniformly distributed
20:18
20 minutes, 18 seconds
between 0 and 25 seconds. Then the so-called probability density function looks like this. It's just a flat line
20:27
20 minutes, 27 seconds
like the top hat function representing the uniform probability of all these smiling times. We can see here the
20:35
20 minutes, 35 seconds
smiling times that are less than 10 seconds and then here the smiling times that are at least 10 seconds. The
20:41
20 minutes, 41 seconds
smiling times of at least 10 seconds make up 15 25ths of the total area. So
20:48
20 minutes, 48 seconds
the probability is 6 or 60%. So what are you doing step function? I'm modeling
20:56
20 minutes, 56 seconds
the length in seconds of 8-week old baby smiles. Or well probably not. This is just an example from Libre text
Chapter 7: Conclusion
21:04
21 minutes, 4 seconds
statistics. In actuality, 8 weeks is right around the time that babies start social smiling where they smile not just
21:12
21 minutes, 12 seconds
as a reflex, [music] but in recognition of things like their parents or their beloved pet spider. These sorts of smiles last longer than reflex smiles.
21:23
21 minutes, 23 seconds
So, while I couldn't find any definitive data, I think the distribution in this situation is unlikely to be uniform.
21:30
21 minutes, 30 seconds
Anyways, I was just kidding. His name was actually Philip O Woodward
21:36
21 minutes, 36 seconds
[music]
21:39
21 minutes, 39 seconds
when I could only say I love you through subs and they say I'll miss you.
21:47
21 minutes, 47 seconds
Last time I wasn't talking shells out [music] of the shotguns with a much bigger
Sync to video time
