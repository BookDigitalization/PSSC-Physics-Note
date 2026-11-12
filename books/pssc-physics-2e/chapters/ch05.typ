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
