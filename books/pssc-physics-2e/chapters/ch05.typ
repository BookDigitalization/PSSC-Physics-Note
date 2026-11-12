= Motion Along a Straight-Line Path

#import "/common/series.typ": *
#import "/books/pssc-physics-2e/figures/ch05-figures.typ": *

#show math.equation.where(block: false): set text(top-edge: "bounds", bottom-edge: "bounds")

// p.54
A FREIGHT TRAIN is rolling down the track at 40 miles per hour. Out of the fog a mile behind, a fast express appears, going at 70 miles per hour on the same track. The express engineer slams on his brakes. With the brakes set he needs two miles to stop. Will there be a crash? What we are called upon to do here is to predict where the two trains will be at subsequent times, and to find in particular whether they are ever at the same place at the same time. In a more general sense, we are asking about the connections between speeds, positions, and times.

The general subject of such relationships is called kinematics. In studying kinematics we do not concern ourselves with questions such as "Why does the express train need two miles to stop?" To answer such a question we would need to study in detail how the brakes slow down the train. Such questions as these will be considered in Part III on Mechanics. Here we just consider the description of motion. We shall start with the discussion of motion along a straight-line path. Then in the next chapter we shall extend the discussion to describe more general motions.

In both of these chapters we shall draw on our ability to measure time and position, for all motion is the changing of position as time goes on. Usually, we shall not think consciously of the time and position measurements, but without them we would in fact be talking words without meaning.

== Position and Displacement Along a Line

The first step in the study of motion is to describe the position of a moving object. Consider a car on an east-west stretch of straight highway. To answer the question "Where is the car?" we have to specify its position relative to some particular point. Any well-known landmark can serve as our reference point, or origin for measuring position. The choice of landmark is arbitrary so long as it is clearly stated and understood by everyone. We then state how far the car is from the landmark and in which direction, east or west, and the description of position is complete. Thus, for example, we say that the car is 5 miles west of the center/* p.55 */ of town, or it is 3 miles east of the Sandy River bridge. It is not enough to say only, "five miles from the center of town." You would not know whether this means 5 miles east or 5 miles west.

Similarly, if you wish to describe the position of a point on a line that you have drawn, you must specify some origin and state a distance and direction from that origin. But this time the direction cannot be given as east or west, for the line may not run that way. You might try "right and left," but how would someone standing on the other side of the line interpret these directions? To get a description of direction along the line about which we can all agree, we shall call the line on one side of the origin positive, on the other side negative; we can then specify position on the line by a positive or negative number which gives both the distance (in some convenient units) and the direction of that point from the origin. We shall refer to such a number (with its sign and units) as the coordinate of the point. If we call the line the $x$ coordinate line, we shall label these coordinates as $x_1$, $x_2$, $x_3$, etc. (Fig. 5-1).

#fig("5-1", fig-5-1())[The $x$ coordinate line.]
// FIG 5-1: 线条图、印刷页 p.55、图题全文：The x coordinate line.
// 图来源：CeTZ 重绘 p.55

To describe the motion of an object along the coordinate line, it is often convenient to make a graph of position against time. In such graphs, we usually plot the time along the horizontal axis and the position along the vertical axis. Figure 5-2 is an example of such a graph. There are many qualitative features about the motion which you can learn immediately from the graph.

#fig("5-2", fig-5-2())[A position-time graph for motion along the $x$ coordinate line.]
// FIG 5-2: 线条图、印刷页 p.55、图题全文：A position-time graph for motion along the x coordinate line.
// 图来源：CeTZ 重绘 p.55

The object was at position $x = 1.0 "cm"$ at the time chosen as zero time. We are not given anything about its previous history. Between $t = 0$ and $t = 1.5 "sec"$, we see that the object is moving toward the point $x = 2.0 "cm"$ and arrives there at $t = 1.5 "sec"$. Then it reverses its direction of motion and heads toward smaller numbers on the line. At $t = 2.5 "sec"$ the object reaches the point $x = 0.5 "cm"$ and there it remains at rest until $t = 3.5 "sec"$. Finally it moves on, passes the origin at $t = 4.2 "sec"$, and goes to $x = -1.0 "cm"$. There the graph stops and our information ends.

We shall often want to refer to the change of position in our study of motion and we shall give it a special name, the _displacement_. If an object moves from position $x_1$ to position $x_2$ the displacement $d$ is given by $x_2 - x_1$. Displacement can be either positive or negative (positive when $x_2$ is greater than $x_1$, negative when $x_2$ is less than $x_1$). As Fig. 5-3 shows, whether the displacement $d$ is positive or negative depends only on the direction of the change of position; it does not depend on which side of the origin of the $x$ coordinate line the displacement takes place. The arrows in the figure show the direction of the displacements. The displacements $d_2$ and $d_3$ are in the positive direc/* p.56 */tion; they are positive in value and are exactly equivalent. The displacements in the negative direction, $d_1$ and $d_4$, are negative in value and exactly equivalent.

#fig("5-3", fig-5-3())[The sign of the displacement does not depend on where the displacement takes place, but only on its direction.]
// FIG 5-3: 线条图、印刷页 p.56、图题全文：The sign of the displacement does not depend on where the displacement takes place, but only on its direction.
// 图来源：CeTZ 重绘 p.56

== Velocity

Suppose you move steadily along a straight path. In order to predict where you will be at some future time, you need to know your present position, how fast you go, and your direction of motion. The quantity which tells how fast and in which direction something moves we shall call the _velocity_.

We shall define the velocity of an object moving steadily as the displacement per unit time, or, in algebraic language:

$ v = frac(x_2 - x_1, t_2 - t_1) = frac(d, t) $

where $t = t_2 - t_1$ is the time interval during which the displacement occurred. As you can see, since time is always running forward, $t$ is positive, so the sign of the velocity is determined only by the sign of the displacement; when the displacement is positive (toward the positive direction) the motion is in the positive direction and the velocity is positive, regardless of where it takes place on the coordinate line. Conversely, when the displacement is negative, the velocity is negative and the motion is in the negative direction.

Consider a simple example. Suppose that each of the displacements in Fig. 5-3 takes place in 0.4 sec. Then, representing the velocities as $v_1$, $v_2$, $v_3$, and $v_4$ for each of the displacements $d_1$, $d_2$, $d_3$, and $d_4$, we have from $v = frac(d, t)$,

$ v_1 = frac(-2 "cm", 0.4 "sec") = -5 "cm/sec", \
  v_2 = frac(+2 "cm", 0.4 "sec") = +5 "cm/sec", "etc." $

It is often convenient to represent the velocity of a moving object as a function of time on a graph. Figure 5-4 (a) shows such a graph for an object moving at constant velocity. Figure 5-4 (b) is for a similar motion but in the opposite direction. We say that both of these motions occur at the same speed. _Speed_ designates only how fast the object is moving and takes no account of the direction. It is the reading on the speedometer of a car. It is just the magnitude of the velocity.

#fig("5-4", fig-5-4())[The velocity of an object moving steadily is graphed as a horizontal line on a velocity-time graph: (a) motion in the direction of increasing positive coordinate values; (b) motion at the same speed but in the opposite direction.]
// FIG 5-4: 线条图、印刷页 p.57、图题全文：The velocity of an object moving steadily is graphed as a horizontal line on a velocity-time graph: (a) motion in the direction of increasing positive coordinate values; (b) motion at the same speed but in the opposite direction.
// 图来源：CeTZ 重绘 p.57

Let us apply our graphical methods to a complicated motion. Suppose that the motion of a car along a straight road is represented by the data in Table 1. Within each interval of time $a$, $b$, $c$, $d$, and $e$, the car travels at constant velocity; however, these velocities are different for different intervals. To compute the displacement during the first time interval (0.10 hr long), we use the equation $d = v t$. The result is 3.0 miles. We can perform a similar calculation for/* p.57 */ each succeeding interval, and add the results to find that the total displacement is 53 miles. This motion is represented in Fig. 5-5. Actually, a real object could not move exactly according to this graph. Velocity cannot change in such sudden "jumps." However, a real car can make its changes of velocity relatively rapidly. In that case, the graph of its motion will look very much like Fig. 5-5. We shall ignore the impossibility of sudden jumps in this discussion, so that we can keep our graph simple.

// TABLE 1: 原书 p.57 左栏顶部；数字版置于首次引用处之后。
#align(center)[*TABLE 1*]

#align(center)[_Motion of a Car with a Variable Velocity_]

#table(
  columns: 4,
  [TIME #linebreak() INTERVAL #linebreak() NUMBER], [DURATION #linebreak() OF #linebreak() INTERVAL], [VELOCITY #linebreak() DURING #linebreak() INTERVAL], [DISPLACEMENT #linebreak() IN #linebreak() MILES],
  [$a$], [0.10 hr], [30 mi/hr], [3.0],
  [$b$], [0.30 hr], [50 mi/hr], [15],
  [$c$], [0.10 hr], [25 mi/hr], [2.5],
  [$d$], [0.50 hr], [60 mi/hr], [30],
  [$e$], [0.10 hr], [25 mi/hr], [2.5],
)

#fig("5-5", fig-5-5())[The motion of a car moving at different velocities during different time intervals. The displacement in any interval is measured by the area enclosed between the graph and the horizontal axis.]
// FIG 5-5: 线条图、印刷页 p.57、图题全文：The motion of a car moving at different velocities during different time intervals. The displacement in any interval is measured by the area enclosed between the graph and the horizontal axis.
// 图来源：CeTZ 重绘 p.57

One great convenience of graphical presentation is that it enables us to see quickly when the car is going fast and when it is going slowly, in addition to indicating the direction of the motion. Thus, the higher positive velocities/* p.58 */ occur "high" on the graph of velocity versus time. Can the graph also tell us the displacement in each interval? The answer is "yes." Let us see how. During any one of the five intervals the position changes by an amount given by the equation $d = v t$. In any interval, the height of the graph tells us the velocity during the interval, and the horizontal length gives us the time. Thus $v$ times $t$ is the height times the base, or the "area" of the rectangle. This area is shaded for the first interval in Fig. 5-5. The units of these "areas" are different from the more common cm² or in.² because one side of the rectangle is measured in hours and the other is measured in mi/hr. The product in this case has units of $"hours" times "mi/hr" = "miles"$.

The vertical axis of the graph represents the velocity in mi/hr. But taking a ruler and actually measuring the vertical length in Fig. 5-5 to be 3.0 cm tells us nothing until we know that, for the particular scale of this graph, 3.0 cm represents 30 mi/hr. It is helpful to remember that the graph is a sort of scale drawing. Unlike a map which simply "scales down" distances, the graph has different scales in the horizontal and vertical directions---scales which may differ not only numerically but also in the nature of the physical quantities that they represent and therefore in their units. We may represent the "height" 30 mi/hr on the velocity axis by any vertical length we find convenient; for example, there is no reason why we could not use 1.5 cm to represent 30 mi/hr. But once we choose a relation between vertical length and velocity, we must stick to it consistently on any one graph. For instance, if 1.5 cm represents 30 mi/hr then 0.5 cm must represent 10 mi/hr.

Since heights and horizontal distances that we plot on the velocity and the time scales of our graph are proportional to the actual velocities and times involved, any two areas on the graph are exactly proportional to actual displacements of the car. This fact often allows us to decide at a glance in which time interval the greatest displacement occurs. For example, we can see that the area of the rectangle marked $d$ in Fig. 5-5 is greater than that of any of the other rectangles. Therefore, we know without calculations that the position changes more during the interval $d$ than in any of the other intervals.

The total displacement of the car in 1.10 hr is obtained by adding up the "areas" of all the intervals in Fig. 5-5.

What if we have a velocity-time graph like that in Fig. 5-6, in which both positive and negative velocities occur? How do we find the displacement from the areas of the rectangles? During the first four seconds, the displacement is the sum of the areas of the first two rectangles: it is $(+2 "cm/sec")(2 "sec") + (+3 "cm/sec")(2 "sec") = +10 "cm"$. During the next 6 seconds the object had a negative velocity, back toward its starting point, and its displacement was negative. When we calculate the area of the third rectangle, it comes out negative: $(-3 "cm/sec")(6 "sec") = -18 "cm"$, representing a negative displacement. The total displacement between 0 sec and 10 sec that we find from the graph is, therefore,

$ d = (+10 "cm") + (-18 "cm") = -8 "cm". $

#fig("5-6", fig-5-6())[A velocity-time graph with both positive and negative velocities.]
// FIG 5-6: 线条图、印刷页 p.58、图题全文：A velocity-time graph with both positive and negative velocities.
// 图来源：CeTZ 重绘 p.58

We can summarize the motion as follows: the object moved 10 cm in the positive direction during the first 4 seconds and then reversed its direction of motion, traveling 18 cm in the negative direction during the next 6 seconds. It ended up displaced $-8 "cm"$ from its starting point.

We have seen that a velocity-time graph gives us information from which we can find the displacement during a time interval, but it does not tell us anything about the position of the object that is moving. To predict where an object will be at the end of the time interval, we also need to know its position at the beginning of the interval. The final position then is just/* p.59 */ the sum of the initial position and the change of position, that is, the sum of the initial position and the displacement.

We must be careful not to confuse the displacement during a time interval with the total distance traveled during that interval. They can often be quite different. For example, for the motion described by Fig. 5-6, we found the displacement during the 10 seconds to be $-8 "cm"$. This was the change in position from the beginning of the motion (wherever that might be) to the end. The total distance traveled, however, was $10 "cm" + 18 "cm" = 28 "cm"$. As another example: suppose you drive from San Francisco to New York and back again. The total distance traveled would be about 6000 miles, but the total displacement would be zero!

== Varying Velocity

Now we shall use our graphical ideas to help analyze a more difficult problem. Figure 5-7 gives a graph of the velocity of a car versus elapsed time. Can we find the displacement of the car in the first 0.020 hr? We can try to multiply the velocity by the time, but we get into trouble, for we must now choose from a whole range of velocities. On the other hand, using the area under the graph, which worked as an alternate method for motion at constant velocity, might also serve here, allowing us to solve graphically a problem that presents difficulties when tackled algebraically.

#fig("5-7", fig-5-7())[The velocity-time graph for a car which is changing velocity during part of its trip. Does the shaded area give the change of position during the time interval from 0.000 to 0.020 hour?]
// FIG 5-7: 线条图、印刷页 p.59、图题全文：The velocity-time graph for a car which is changing velocity during part of its trip. Does the shaded area give the change of position during the time interval from 0.000 to 0.020 hour?
// 图来源：CeTZ 重绘 p.59

Using the area to find the displacement looks reasonable, because we can approximate the sloping graph of Fig. 5-7 closely by the "stepped graph" of Fig. 5-8. This graph represents the motion of an imaginary car which starts at the same position as the real car, but which has a velocity that changes by a series of steps. At the beginning of each step, its velocity is equal to the velocity of the real car. While the imaginary car's velocity remains constant, the velocity of the real car increases, so the real car gets farther and farther ahead of the imaginary car. At the end of the step the imaginary car's velocity suddenly increases to the value of the real car's velocity at that instant. The imaginary car can never catch up with the real car, however, because the real car is going faster at almost every instant. But if we make the steps much smaller and more frequent, the two cars will never differ much in velocity, and hence the real car will never get far ahead. Thus, the shaded area, which, as we know from Section 5-2, gives the displacement of the imaginary car during the time interval, will also very nearly give the displacement of the real car during that interval. And this shaded area, when we use many steps, is practically the shaded area under the graph of Fig. 5-7 for the real car. Thus, we see that the displacement of the real car is given by the area under its velocity-time graph.

#fig("5-8", fig-5-8())[In this figure, an imaginary car changes its velocity abruptly in steps, never moving faster than the real car of Fig. 5-7. If the steps are frequent enough, the shaded area is almost equal to the shaded area of Fig. 5-7.]
// FIG 5-8: 线条图、印刷页 p.59、图题全文：In this figure, an imaginary car changes its velocity abruptly in steps, never moving faster than the real car of Fig. 5-7. If the steps are frequent enough, the shaded area is almost equal to the shaded area of Fig. 5-7.
// 图来源：CeTZ 重绘 p.59

// p.60
Since the area under the slant line of Fig. 5-7 is that of a trapezoid with a base of 0.020 hr and the two heights +20 mi/hr on the left and +40 mi/hr on the right, we can now find the displacement of the real car. The area of the trapezoid gives the displacement

$ d = frac(20 "mi/hr" + 40 "mi/hr", 2)(0.020 "hr") = 0.60 "mi". $

(You get the same answer by breaking the trapezoid up into a rectangle and a triangle and adding their areas.)

In general, even for more complicated velocity-time graphs, such as that of Fig. 5-9, the displacement is still given by the area under the graph. For example, for the time interval 0.020 hr to 0.080 hr, the displacement is given by the shaded area of Fig. 5-9. A proof of this is given in the box.

#todofig("5-9")[In general, the displacement is given by the area under the velocity-time graph, no matter how the velocity changes.]
// FIG 5-9: 线条图、印刷页 p.60、图题全文：In general, the displacement is given by the area under the velocity-time graph, no matter how the velocity changes.

Even when we are not able to compute the area from a formula, we can arrive at an approximate answer for the displacement in other ways. For instance, we can often approximate the motion fairly well by a collection of narrow rectangles, similar to the approximation we used in Fig. 5-8, and then calculate the area of the collection of rectangles. Another way is to divide the area into small squares, count the squares under the graph (making approximations when you come to only parts of squares), and then multiply the number of squares counted by the displacement that is represented by the area of one square. Either of these methods, or the method suggested in the box, will give you a very good approximation to the displacement during the interval.

// p.61
// BOX：原书 p.61 左栏带框栏目（p.60 所指 "the box"），标题为小型大写字母；数字版用 #sidebar 呈现。
#sidebar[
  #align(center)[#smallcaps[Displacement as the Area under the Velocity-Time Graph]]

  Here is an argument to show that the displacement during a time interval is always the area under the velocity-time graph, no matter what its shape. We can bracket the displacement of a real car by having two imaginary cars that change their velocity in large steps, as in Fig. 5-10. Car $B$ at the initial time 0.020 hr has the velocity of the real car. For the first 0.020-hr period after this, it travels at 30 mi/hr, while the real car speeds up from 30 mi/hr to 35 mi/hr; for the next 0.020-hr period, $B$ travels at 35 mi/hr; for the last 0.020-hr period, $B$ travels at 38 mi/hr. Meanwhile, $A$ runs at 35 mi/hr for the first 0.020-hr period after the initial time; during the second period it runs at 38 mi/hr; and during the last period, its speed is 40 mi/hr. In a total time of 0.060 hr, $B$ travels 0.60 mi + 0.70 mi + 0.76 mi, or 2.06 mi altogether. Meanwhile, $A$ travels 0.70 mi + 0.76 mi + 0.80 mi = 2.26 mi altogether. The displacement of the real car must lie somewhere between these two values, since it never moves faster than $A$ or slower than $B$. Thus, we have bracketed the real car's displacement between the limits 2.06 mi and 2.26 mi.

  Now make the steps smaller and more frequent, as in Fig. 5-11. If you calculate the displacement of $B$ and $A$ in the same 0.060-hr interval by finding the area under the graphs, you will find they are 2.12 mi and 2.22 mi, respectively. This gives a smaller difference between the upper and lower limits than we obtained before. We can continue to decrease the difference between the upper and lower limits for the displacement by making the cars change velocity in shorter and shorter time intervals. The area representing the upper limit of the displacement and the area representing the lower limit become more and more nearly the same, and both of these areas get nearer and nearer to the area under the sloping curve. Mentally continuing this process to a very great number of very small steps, we prove that the "area" under the velocity-time graph does give the displacement of the original car.
]

#todofig("5-10")[We can "bracket" the displacement of the car in Fig. 5-9 by imagining two other cars, $A$ and $B$, that travel with different velocities as shown in this figure.]
// FIG 5-10: 线条图、印刷页 p.60、图题全文：We can "bracket" the displacement of the car in Fig. 5-9 by imagining two other cars, A and B, that travel with different velocities as shown in this figure.

#todofig("5-11")[If the two cars of Fig. 5-10 change their velocities more frequently, they approximate the motion of the real car more closely.]
// FIG 5-11: 线条图、印刷页 p.60、图题全文：If the two cars of Fig. 5-10 change their velocities more frequently, they approximate the motion of the real car more closely.

== Analysis of Position-Time Graphs

We have seen that for motion at constant velocity the displacement is proportional to the time of travel: $d = v t$. In other words, since $v$ is constant, the area under the $v$ versus $t$ curve is a rectangle and is directly proportional to $t$. For a velocity of +0.60 m/sec, for example, in 10 sec the displacement is +6 m; in 20 sec, +12 m; and so on. This information is presented in Table 2. We can present this data on a position versus time graph if we know where the moving object was at the time taken as $t = 0$. For the moment, let us suppose that the object was just passing the origin of the coordinate line at $t = 0$.

// TABLE 2: 原书 p.61 右栏；数字版置于首次引用处之后。
#align(center)[*TABLE 2*]

#align(center)[_Displacement-Time Relations for a Steady Velocity_]

#table(
  columns: 2,
  [ELAPSED TIME], [DISPLACEMENT],
  [10 sec], [6 m],
  [20 sec], [12 m],
  [30 sec], [18 m],
  [40 sec], [24 m],
  [50 sec], [30 m],
)

Then the graph of position versus time is shown in Fig. 5-12. Like all direct proportions, it is a straight line. What makes this line correspond to +0.60 m/sec is its steepness. How steeply the line rises depends on the velocity but not on the initial position. For example, if the velocity were greater, say +0.80 m/sec, the/* p.62 */ straight line would be steeper; it would rise the same amount in a shorter time interval. In Fig. 5-13, on the other hand, is shown the position-time graph of an object which also has a velocity of +0.60 m/sec, but which has an initial position of +10 meters at the time $t = 0$. This second object moves along the $x$ coordinate line at the same velocity as the object of Fig. 5-12. The two graphs have equal steepness. If they start their motions at the same time, the second object will always be just 10 m ahead of the first, never catching up and never falling behind.

#todofig("5-12")[The position-time graph for a steady velocity is a straight line.]
// FIG 5-12: 线条图、印刷页 p.61、图题全文：The position-time graph for a steady velocity is a straight line.

#todofig("5-13")[The velocity is the same as in Fig. 5-12, but the initial position is different.]
// FIG 5-13: 线条图、印刷页 p.62、图题全文：The velocity is the same as in Fig. 5-12, but the initial position is different.

In Fig. 5-14 we have a different situation. The graph starts at +10 meters at $t = 0$ sec and _falls_ instead of rises at the rate of 6.0 meters every 10 seconds. Thus, at $t = 10$ sec, the position is +4 meters; at $t = 20$ sec, the position is $-2$ meters; and so on. This represents motion in the negative direction along the $x$ coordinate line; the velocity is $-0.60 "m/sec"$.

#todofig("5-14")[Motion in the negative direction along the coordinate line.]
// FIG 5-14: 线条图、印刷页 p.62、图题全文：Motion in the negative direction along the coordinate line.

Now let us study the situation of Fig. 5-15. How can we tell from the graph which object has the larger velocity? The answer is simple. One curve climbs more steeply than the other. For a given time interval, the steeper curve gives a greater change of position. Since it is the object with the larger velocity that has a greater displacement in any given time interval, the larger velocity corresponds to the more steeply rising graph. Object $A$, therefore, has a larger/* p.63 */ velocity than object $B$. In fact, we can see from the graph that at $t = 40$ sec, object $A$ overtakes object $B$ and passes it.

#todofig("5-15")[At what time will object $A$ overtake object $B$?]
// FIG 5-15: 线条图、印刷页 p.62、图题全文：At what time will object A overtake object B?

From the graph we can calculate the velocities of the two objects. In 10 sec, for example, $A$ goes from the position $x_1 = 0.0 "m"$ to $x_2 = 5.0 "m"$. Its displacement is $+5.0 "m"$ and its velocity is therefore 0.50 m/sec. In the next 10 sec, it again changes position by 5.0 m, from $x_2 = 5.0 "m"$ to $x_3 = 10.0 "m"$; its velocity is still 0.50 m/sec. Because the graph is a straight line, the displacement of $A$ is the same for every 10 sec; therefore, the velocity of $A$ is 0.50 m/sec all the time. Object $B$ also has constant velocity. In each 10 sec its position changes by 2.5 m, from $x_1 = 10.0 "m"$ to $x_2 = 12.5 "m"$ in the first 10 sec; from 12.5 m to 15.0 m in the next 10 sec, and so on. Its velocity is therefore always 0.25 m/sec.

In addition to the velocities, the graph tells us more. It says that $B$ starts 10.0 m ahead of $A$, but the separation between the two objects decreases as they travel until finally they pass; then the separation increases again. After 10 sec, $A$ is at 5.0 m and $B$ is at 12.5 m. Object $A$ is therefore only 7.5 m behind $B$. At 40 sec both objects are at the same position, which is at $x = 20.0 "m"$. Later still, at 50 sec, object $A$ is now ahead of $B$; it is at 25.0 m, while $B$ is only at 22.5 m.

In Section 5-2, we saw that on a graph of velocity versus time we could tell at a glance at what times the velocity was the greatest: the higher the line occurred on the graph, the greater the velocity it represented. Now, however, we are dealing with a quite different graph---that of _position_ versus time. The velocity is involved only indirectly in such graphs and is _not_ shown by the height of the line above the time axis. For example, in Fig. 5-15, the line for object $B$ is above that for object $A$ in the entire interval from 0 to 40 sec, although $B$ is being overtaken during this interval and is certainly the slower of the two. On a position versus time graph, it is the steepness alone that tells the velocity.

Figure 5-16 emphasizes the relationship between steepness and velocity. The solid line is drawn for an object traveling at 2.5 m/sec. We see that it has traveled a distance of 10 m during the first 4.0 sec. An object going 5.0 m/sec travels 20 m during the 4.0-sec interval and is described by the steeper dashed line of the graph.

#todofig("5-16")[Larger velocities give steeper graphs of position versus time.]
// FIG 5-16: 线条图、印刷页 p.63、图题全文：Larger velocities give steeper graphs of position versus time.

== Slope

In general, if we pass at constant velocity from position $x_1$ at time $t_1$ to position $x_2$ at time $t_2$, the velocity $v$ is, by definition,

$ v = frac(x_2 - x_1, t_2 - t_1). $

We can give this equation a precise geometrical meaning. In Fig. 5-17, if $A$ and $B$ are any two points on the graph, then the vertical interval between these points is obviously $x_2 - x_1$, and the horizontal interval is $t_2 - t_1$. These two intervals, $(x_2 - x_1)$ and $(t_2 - t_1)$, completely define the steepness of the graph, for they tell how far "up" and how far "over" one point on the line is from another. As we have already discovered, the velocity depends upon the steepness of the position-time graph; and the steepness of the graph depends upon how far up the graph goes for a certain interval over. The ratio of "up" to "over" is such a useful measure of the steepness that we give it a special name. We call it the _slope_ of the line. For the position-time/* p.64 */ graph, as Fig. 5-17 shows, the slope is $(x_2 - x_1)$ "up" divided by $(t_2 - t_1)$ "over." The slope of the position-time graph is the velocity of the car, as we see from the last equation.

#todofig("5-17")[The slope of a straight line is found by dividing $(x_2 - x_1)$ "up" by $(t_2 - t_1)$ "over."]
// FIG 5-17: 线条图、印刷页 p.64、图题全文：The slope of a straight line is found by dividing (x2 − x1) "up" by (t2 − t1) "over."

We determined the slope of the line in Fig. 5-17 from the ratio of "up" to "over" in going between the two points $A$ and $B$. If we take any other two points such as $A'$ and $B'$ (Fig. 5-18), we can see from the similar triangles dotted in the figure that the ratio of "up" to "over" in the one case is exactly equal to the ratio of "up" to "over" in the other. Therefore, we can use any pair of points on a straight line to compute its slope.

#todofig("5-18")[A straight line has the same slope all along its length.]
// FIG 5-18: 线条图、印刷页 p.64、图题全文：A straight line has the same slope all along its length.

It is important to recognize that although the slope is related to the "steepness" of a graph, the angle between the graphed line and the horizontal has no particular significance, since we could change the angle by replotting the data on a different scale, as shown in Fig. 5-19. It is only when we are comparing lines on the same graph, as in Fig. 5-15, or on graphs plotted to the same scale, that the angle between the line and the horizontal axis helps us compare slopes. In general, we must measure the vertical and horizontal intervals between two points on the graph and compute their ratio in the appropriate units---m/sec, for instance---as in Fig. 5-19.

#todofig("5-19")[The slopes of the two graphs are the same, although their appearances differ. They will appear the same only when plotted to the same scale or on the same graph.]
// FIG 5-19: 线条图（两幅并排）、印刷页 p.65、图题全文：The slopes of the two graphs are the same, although their appearances differ. They will appear the same only when plotted to the same scale or on the same graph.

Our discussion of slope applies to other graphs: nothing restricts us to the graph of distance versus time. We shall shortly see the significance of the slope of a graph of velocity versus time. In fact, we shall be dealing with slopes so often that it will be worthwhile to introduce a shorthand notation to indicate the process used in finding them. For instance, the slope of the position-time graph is always equal to the ratio of an interval of position $(x_2 - x_1)$ to an interval of time $(t_2 - t_1)$. The Greek letter delta, written as $Delta$, is often used as an abbreviation for the phrase "an interval of." The symbol $Delta$ is a Greek capital D chosen to stand for "difference," or "change" or "increase of," or "an interval of." Thus, $Delta x$ means "an interval of position" and $Delta t$ means "an interval of time." We read them "delta ex" and "delta tee."

We might compare the symbol "$Delta$" with some other algebraic symbol, for instance with "√," which means "take the square root of." In the expression $sqrt a$, the symbol $a$ stands for a number (or physical quantity) and √ tells us what to do with $a$. In a similar manner, in the expression $Delta t$, the $t$ stands for a physical quantity, and $Delta$ tells us what to do with $t$. It says "take an interval" of $t$ or "take the difference between two values" of $t$.

When the ratio of two intervals is involved, as it is in determining a velocity, it is customary to write the ratio as a fraction, with the understanding that the interval in the numerator "takes place during" the interval of the denominator.

Thus
$ v = frac(Delta x, Delta t), $/* p.65 */ which is read "vee equals delta ex over delta tee," means "to find the velocity, take the interval of position $Delta x$ in the time interval $Delta t$ during which the change of position took place and divide that position interval by that time interval."

In general, when we write $Delta a \/ Delta b$, we always mean that we shall use the interval of $a$ that corresponds to a given interval of $b$. After all, we are interested only in the ratios of related intervals. Note that it makes no sense to separate the $Delta$ from the $a$ or $b$. The whole symbol $Delta a$ has a special meaning: an interval of $a$. It does not mean $Delta$ multiplied by $a$.

You may be curious to know how we find the slope when the velocity is negative. This was the case for the position-time graph of Fig. 5-14. The slope, by definition, is just $frac(x_2 - x_1, t_2 - t_1)$, but now $x_2 - x_1$ is a negative quantity, a negative displacement. In our new symbols $Delta x$ is negative, so the slope is negative. But this is just what we want to represent the negative velocity. Our connection between velocity and the slope of a position-time graph is, therefore, still valid. The only new thing we have here is that the slope, instead of being the ratio of "up" to "over," is here the ratio of "down" to "over."

To illustrate the usefulness of the slope in connecting together the position-time and the velocity-time graphs, let us analyze the automobile trip described by the position-time graph of Fig. 5-20. The origin for measuring position was chosen as the starting point of the trip. During the first 0.20 hr, the car was traveling at a constant velocity in the positive direction. In fact, the positive direction on the $x$ coordinate line was chosen as the direction of the starting motion. During this first 0.20 hr, the velocity/* p.66 */ can be found from the slope of the curve:

$ v_1 = frac(Delta x, Delta t) = frac(6.0 "mi" - 0.0 "mi", 0.20 "hr" - 0.00 "hr") = 30 "mi/hr". $

#todofig("5-20")[Position-time graph of a complete trip made by a car. Between which times was the car going the fastest?]
// FIG 5-20: 线条图、印刷页 p.65、图题全文：Position-time graph of a complete trip made by a car. Between which times was the car going the fastest?

Between the times 0.20 hr and 0.50 hr the position was not changing, so $Delta x$ is zero; hence the slope is zero, and the velocity is zero. The car was stopped. From 0.50 hr to 0.80 hr the slope is

$ v_2 = frac(Delta x, Delta t) = frac(0.0 "mi" - 6.0 "mi", 0.80 "hr" - 0.50 "hr") = -20 "mi/hr". $

The velocity of the car was negative, so it was headed back again toward the starting point. In fact, at $t = 0.80 "hr"$ it reached the starting point again, so its displacement at that time was zero, even though it had traveled a total distance of 12.0 miles. We now have the data needed to plot a velocity-time graph for this motion. It is shown in Fig. 5-21. You will see that in this figure the positive area between 0.00 hr and 0.20 hr (which represents the positive displacement occurring during that time interval) is just equal to the negative area between 0.50 and 0.80 hr (which represents the negative displacement occurring during that time interval). Thus again we see that the total displacement of the trip was zero.

#todofig("5-21")[Velocity-time graph of the motion shown in Fig. 5-20. The portion of the graph below the horizontal axis indicates that the car is traveling in the direction opposite to its original direction.]
// FIG 5-21: 线条图、印刷页 p.66、图题全文：Velocity-time graph of the motion shown in Fig. 5-20. The portion of the graph below the horizontal axis indicates that the car is traveling in the direction opposite to its original direction.

== Instantaneous Velocity---the Slope of the Tangent Line

We have been considering motions in which the velocity was constant, either for the entire time or for different portions of the time. The position-time graphs we drew were therefore made of straight lines. Obviously, many motions do not occur at constant velocity. Figure 5-22 is a position-time graph of a more realistic situation in which the velocity is continually changing. How can we find the velocity of the object at any particular time?

#todofig("5-22")[Position-time graph for an object with continually changing velocity.]
// FIG 5-22: 线条图、印刷页 p.67（整页通栏）、图题全文：Position-time graph for an object with continually changing velocity.

Here there are no straight lines, and it is not obvious how to apply the methods we have used before. All that we can determine easily from the graph is the direction of the velocity. Since the position values are increasing with time, the object is traveling in the positive direction along the line; the slope is positive. (Of course, if the position values were decreasing as time increased, we would have a negative slope and the motion would be in the negative direction.) Our problem is to decide how to get the magnitude of the velocity from the graph. Let us consider the time 50 sec after the start of the motion.

Let us look with a magnifying glass at the part of the graph within the dashed rectangle. If we magnify it tenfold, we obtain the graph of Fig. 5-23. Note how much straighter the curve on this new figure looks, compared with that of Fig. 5-22. A still greater magnification of the dashed rectangle in Fig. 5-22 shows us the interval which covers only 0.5 sec before and after the 50-sec mark (Fig. 5-24). With this graph, we can tell the velocity by measuring the slope of the "straight" line. We choose two points near 50 sec, for example, 1 and 2 in Fig. 5-24; then reading from this graph, we find

$ t_1 = 49.86 "sec", quad x_1 = 38.42 "m" \
  t_2 = 50.16 "sec", quad x_2 = 38.58 "m". $

Consequently, the slope is given by

$ frac(Delta x, Delta t) = frac(x_2 - x_1, t_2 - t_1) = frac(+0.16 "m", 0.30 "sec") ~= +0.53 "m/sec", $

and the velocity at the point 50 sec from the start is very close to +0.53 m/sec. Thus, we can say that the velocity of the car at $t = 50$ sec is 0.53 m/sec in the positive direction.

#todofig("5-23")[In this figure, the part of the graph enclosed in the dashed rectangle of Fig. 5-22 is enlarged ten times.]
// FIG 5-23: 线条图、印刷页 p.67（整页通栏）、图题全文：In this figure, the part of the graph enclosed in the dashed rectangle of Fig. 5-22 is enlarged ten times.

#todofig("5-24")[At a magnification of 100, a small portion of the graph within the dashed rectangle of Fig. 5-22 appears to be almost straight.]
// FIG 5-24: 线条图、印刷页 p.68（整页通栏）、图题全文：At a magnification of 100, a small portion of the graph within the dashed rectangle of Fig. 5-22 appears to be almost straight.

// p.67：整页仅含 Fig. 5-22、Fig. 5-23 两幅通栏图及图题，无正文；两图占位已置于上文首次引用段之后。
The magnified part of a graph looks straighter than the whole graph because in the magnified/* p.68 */ picture we look at only a small portion of the unmagnified graph. When we magnify sufficiently, we look at only a small interval of $x$ and $t$. In effect, therefore, we find the slope of a small portion of the curve by taking the ratio

$ frac(Delta x, Delta t) = frac(x_2 - x_1, t_2 - t_1) $

for a pair of points 1 and 2 which are very close together. The points we use must be close enough together so that the graph is essentially a straight line in between.

When the part of the graph we use is nearly straight, we find the same slope, and thus the same velocity, no matter which points we take to evaluate it. In Fig. 5-24, for example, if we let points 1 and 2 move along the curve until they are closer to the 50-sec mark, we get almost the same result as before. Try it yourself. Furthermore, the points we use to find $Delta x \/ Delta t$ will be close together when $Delta t$ is small; and if $Delta t$ is small enough, $Delta x \/ Delta t$ will have a definite value for a smooth position-time curve around a given point. We therefore say that the velocity at a particular instant is given by the limit of $Delta x \/ Delta t$ as $Delta t$ "approaches zero," that is, as $Delta t$ gets smaller and smaller. Symbolically this statement is written

$ v = lim_(Delta t -> 0) frac(Delta x, Delta t). $

(We read "lim" as "the limit as $Delta t$ approaches 0 of. . . .") The word "limit" here stands for the result obtained when we take $t_1$ and $t_2$ close enough together so that there is no noticeable change produced in the value of the ratio by using a still smaller interval between $t_1$ and $t_2$. We make the interval $Delta t$ shorter and shorter until "in the limit," as we say, we get a definite result. This procedure lies at the heart of the branch of mathematics called the calculus.

There may be special cases when this procedure is hard to apply or when it has no meaning. A plot of positions which changed suddenly from one straight-line slope to another would have no slope at the point of abrupt change; no velocity could be defined there. In fact, however, in all motions with which we have any direct experience, the velocity changes smoothly, even if sometimes rapidly. Therefore, the slope of the position plot does not/* p.69 */ change instantaneously; and we can take short enough time intervals to get the velocity at any given instant.

To use the procedure we have outlined, we need to have a magnified picture of the position-time graph---obtained, for example, by using a magnifying glass. Is there any simple way of getting the velocity without going through the steps of magnifying? The answer is "yes": draw a tangent and measure its slope. Suppose we drew a straight line tangent to the curve of Fig. 5-22 at the point for which $t = 50 "sec"$, as in Fig. 5-25. In this figure we can easily distinguish the tangent from the graph of $x$ vs. $t$; but at hundredfold magnification as in Fig. 5-26, we see that the tangent line and the curve are hardly distinguishable over a small enough interval around the point of tangency. In this region they have the same slope. We can therefore use the slope of the tangent line to determine the slope of the graph at any particular point. Figure 5-25 shows us how we can use this method to get the speed of the car at $t = 50$ sec. First, we draw the tangent line to the curve at the point chosen. Then we choose two convenient points (labelled 1 and 2) on the tangent line. We read the values of $x_1$, $x_2$ and of $t_1$, $t_2$ to find $x_2 - x_1 = +32 "m"$ and $t_2 - t_1 = 60 "sec"$, so that the slope is

$ frac(x_2 - x_1, t_2 - t_1) = frac(+32 "m", 60 "sec") ~= +0.53 "m/sec". $

Therefore, when 50 sec has elapsed, the object has a velocity of 0.53 m/sec in the direction of increasing $x$.

#todofig("5-25")[To find the velocity at any instant, draw a line tangent to the curve at the point being considered. Then, by taking any two points on the tangent line, find the slope. The value of the slope is the velocity.]
// FIG 5-25: 线条图、印刷页 p.69（整页通栏）、图题全文：To find the velocity at any instant, draw a line tangent to the curve at the point being considered. Then, by taking any two points on the tangent line, find the slope. The value of the slope is the velocity.

#todofig("5-26")[With 100-times magnification of Fig. 5-25, the curve and its tangent are indistinguishable near the point of tangency.]
// FIG 5-26: 线条图、印刷页 p.70（整页通栏）、图题全文：With 100-times magnification of Fig. 5-25, the curve and its tangent are indistinguishable near the point of tangency.

The velocity at a given instant is called the _instantaneous velocity_. It is the magnitude of this instantaneous velocity that we read on a speedometer. Also it is the instantaneous velocity that we have calculated by using the slope method on our graphs:

$ v = lim_(Delta t -> 0) frac(Delta x, Delta t). $

We use the word instantaneous to distinguish the velocity at one moment from the _average velocity_ over an interval of time. The average velocity in the time interval $Delta t$ is defined as

$ v_"ave" = frac(Delta x, Delta t). $

Graphically, it is the slope of the straight line/* p.70 */ connecting the two points on the position-time graph at the ends of the time interval $Delta t$ (see Fig. 5-27). The average velocity is that constant velocity which would change the position by the actual amount $Delta x$ in the actual time interval $Delta t$.

#todofig("5-27")[The slope of the straight line = $v_"ave" = Delta x \/ Delta t$.]
// FIG 5-27: 线条图、印刷页 p.70、图题全文：The slope of the straight line = v_ave = Δx / Δt.

In general, the value of the average velocity depends on which time interval $Delta t$ we are examining. In Fig. 5-25, the average velocity during the time interval 0 sec to 60 sec is not the same as the average velocity during the time interval 40 sec to 60 sec.

If, during $Delta t$, the instantaneous velocity is changing noticeably, it may differ at almost every moment from the average velocity for that interval. At some moments it may be greater, at other moments smaller, than the average velocity. Only when the tangent to the position-time curve is parallel to the average-velocity straight line are they the same. For example, on the last graph they are the same only at $t = 18$ sec. The instantaneous velocity can be thought of as the average velocity over a time interval so short that the changes in velocity occurring during that interval may be neglected.

We have already studied the case in which the instantaneous velocity equals the average velocity at every moment: motion at constant velocity. In this case, no matter whether we choose a long or a short time interval, the average velocity will be the same; hence, the instantaneous velocity cannot be different. You can see this graphically from Fig. 5-18 by imagining the points $A'$ and $B'$ very close together.
