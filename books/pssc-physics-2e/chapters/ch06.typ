// ch06 — Motion in Space (p.82–104)
// 已录入 p.82–104（含章末 FOR HOME, DESK, AND LAB 与 FURTHER READING）。
// 章首页大字装饰逐字为 "Motion in space"（Motion 大写、in / space 小写；
// 第 3/4/7 章首页同类作 "Space and its measures" / "Functions and scaling" /
// "Mass and the elements"）。原书目录页作 "Motion in Space"、页眉作全大写
// "MOTION IN SPACE"；按任务步骤 3「章名以扫描章首页为准，CHAPTERS.md 仅作定位」
// 及样板 ch01.typ 的小写式，取章首页逐字形式。
// 页界：// p.N（段落之间）或 /* p.N */（段落中间，不断行）。
// 矢量：原书为粗体字母上方加半箭头，此处用 Typst 原生 $arrow(bold(..))$。
// 章文件顶部 #set / #show 只影响本文件（footnote 星号编号、行内分式行框）。
#set footnote(numbering: "*")
#show math.equation.where(block: false): set text(top-edge: "bounds", bottom-edge: "bounds")

= Motion in Space

// #include 的文件有独立作用域，需在此导入所用组件（不改动 main.typ / common/）。
#import "/common/series.typ": fig, todofig, sidebar, short-problem
#import "/books/pssc-physics-2e/figures/ch06-figures.typ": *

// p.82
IN THE LAST CHAPTER we considered only motion along a straight line—motion in only one dimension. Displacement, velocity, and acceleration all had to point along the same line; they could take on plus or minus values as the situation demanded, but were allowed no other freedom of direction. Clearly, most situations in nature cannot be fitted into such a strict set of requirements: the motion of a swimmer going across a river, the course of an airplane on a windy day, the path of a satellite orbiting the earth. We cannot describe such motions with the methods of Chapter 5. We must extend those methods to include the possibility of displacements, velocities, and accelerations in several different directions, perhaps all occurring at the same time; we must learn to treat motion in a three-dimensional world. However, much of the extension required to go from one to three dimensions is already present in a description of two-dimensional motion. We shall start, then, with motion on a plane surface.

== Position and Displacement

For motion along a straight line, we described the position of an object in terms of its distance and direction from a fixed landmark. Thus we said, "The car is 5 miles west of the center of town," and we had only two directions to consider, east and west. If we now allow the car to turn off the straight highway and wander about on the back roads, we can describe its position in a similar way, but we need to give more information. We might say, for example, "The car is 5.5 miles west and 1.2 miles north of the center of town." We are describing its _two_ coordinates, measured along two perpendicular reference directions in the plane. In more general terms, we can represent the two reference directions by two perpendicular coordinate lines, $x$ and $y$, each with positive and negative directions and each with appropriate units. A position on the plane is then given by two coordinate numbers; the $x$ coordinate is stated first, the $y$ coordinate second. Several points are located by their coordinates in Fig. 6-1 (a).

Another method for locating a point on the plane is by using a directed line segment starting/* p.83 */ at the origin of the coordinates and ending at the point [Fig. 6-1 (b)]. The length of the segment, in appropriate units, is just the straight-line distance between the origin and the point; the direction of the segment is the direction of the point from the origin. The directed line segment, representing both the magnitude and the direction in space of some physical quantity, is called a _vector_ and will be symbolized by a boldface letter with a half-arrow above it. The directed segment which describes the position of an object relative to an origin is the _position vector_, $arrow(bold(d))$.

// FIG 6-1a: 线条图（坐标图）、印刷页 p.83、图题全文：6-1a Position on a plane can be specified by the two coordinate numbers of the point: first, the distance out from the origin along the $x$ axis; second, the distance up, parallel to the $y$ axis. 图中四点 (-1,+3)、(+4,+2)、(-2,-2)、(+3,-3)；x 轴刻度 -5..+5，y 轴刻度 +4..-4；轴标 x、y。
// 图来源：CeTZ 重绘 p.83
#fig("6-1a", fig-6-1a())[Position on a plane can be specified by the two coordinate numbers of the point: first, the distance out from the origin along the $x$ axis; second, the distance up, parallel to the $y$ axis.]

// FIG 6-1b: 线条图（坐标图/矢量图）、印刷页 p.83、图题全文：6-1b Position can also be specified by a directed line segment, or position vector, from the origin to the point. 四点坐标同 6-1a，自原点向四点各画一条带箭头有向线段。
// 图来源：CeTZ 重绘 p.83
#fig("6-1b", fig-6-1b())[Position can also be specified by a directed line segment, or position vector, from the origin to the point.]

To discuss _motion_ on a plane, we need to be able to describe the change of position of an object as time progresses. In Fig. 6-2, if we wish to describe a motion from position $arrow(bold(d))_1$ to position $arrow(bold(d))_2$, for example, we see that we can again use a directed line segment, or vector. This vector starts at the point described by $arrow(bold(d))_1$ and goes to the point described by $arrow(bold(d))_2$. But "change of position" is what we called "displacement" in Chapter 5. We have here, then, the _displacement vector_, $Delta arrow(bold(d))$, describing change of position on a plane. Now we have the means for extending all our definitions of the previous chapter to motions in a plane. But first, we must investigate the properties of vectors and find out how to work with them.

// FIG 6-2: 线条图（矢量坐标图）、印刷页 p.83、图题全文：6-2 The change of position from the point specified by $arrow(bold(d))_1$ to the point specified by $arrow(bold(d))_2$ can be represented by the displacement vector $Delta arrow(bold(d))$, directed from the initial point to the final point. 图中标注 x、y、0、$arrow(bold(d))_1$、$arrow(bold(d))_2$、$Delta arrow(bold(d))$。
// 图来源：CeTZ 重绘 p.83
#fig("6-2", fig-6-2())[The change of position from the point specified by $arrow(bold(d))_1$ to the point specified by $arrow(bold(d))_2$ can be represented by the displacement vector $Delta arrow(bold(d))$, directed from the initial point to the final point.]

== Addition and Subtraction of Displacements

Displacements along a line were given by positive and negative numbers; when such displacements were added, they simply obeyed the rules of ordinary arithmetic. In adding displacements on a plane we meet a new problem. In/* p.84 */ Fig. 6-3 (a) we start at a point $A$, described by the position vector $arrow(bold(d))_1$, make a 5.0 cm displacement in the $+y$ direction to the point $B$, and then follow that with a 5.0 cm displacement in the $+x$ direction to the point $C$. A displacement directly from $A$ to $C$ gives the same result as the two displacements separately [Fig. 6-3 (b)]. Therefore, we can write:

$ "displacement" A B + "displacement" B C = "displacement" A C, $

or, using vector notation and calling the displacements $arrow(bold(r))$, $arrow(bold(s))$, and $arrow(bold(t))$ respectively, we have:

$ arrow(bold(r)) + arrow(bold(s)) = arrow(bold(t)). $

Of course, the individual displacements need not be at right angles; they can have any directions, as in Fig. 6-4. No matter what directions they have, we can always add them by this construction. We therefore see that the rule for adding displacements depends on geometry in the two-dimensional case, rather than on arithmetic, as was the case in one dimension.

// FIG 6-3: 线条图（坐标图/矢量图，含 (a)(b) 两幅）、印刷页 p.84、图题全文：6-3 The displacement $arrow(bold(r))$ from point $A$ to point $B$ can be added to the displacement $arrow(bold(s))$ from point $B$ to point $C$ by the use of scale drawings. The resulting displacement is the same as a single displacement $arrow(bold(t))$ from $A$ to $C$: $arrow(bold(r)) + arrow(bold(s)) = arrow(bold(t))$. 可确认的图中标注：(a)、(b)、x、y、0、A、B、C、$arrow(bold(d))_1$、$arrow(bold(d))_2$、$arrow(bold(s))$（B→C 水平箭头）、$arrow(bold(t))$（(b) 中 A→C 斜箭头）；(a) 中 A→B 竖直箭头左侧的标注模糊，似为数字 1 加一小箭头／字母，未能确认是否为 $arrow(bold(r))$，留待重绘批次放大核对。
// 图来源：CeTZ 重绘 p.84
#fig("6-3", fig-6-3())[The displacement $arrow(bold(r))$ from point $A$ to point $B$ can be added to the displacement $arrow(bold(s))$ from point $B$ to point $C$ by the use of scale drawings. The resulting displacement is the same as a single displacement $arrow(bold(t))$ from $A$ to $C$: $arrow(bold(r)) + arrow(bold(s)) = arrow(bold(t))$.]

// FIG 6-4: 线条图（矢量三角形）、印刷页 p.84、图题全文：6-4 Displacements need not be at right angles to be added vectorially. Here $arrow(bold(p)) + arrow(bold(q)) = arrow(bold(t))$ also. 图中标注 x、y、0、A、B、C、$arrow(bold(d))_1$、$arrow(bold(d))_2$、$arrow(bold(p))$、$arrow(bold(q))$、$arrow(bold(t))$。
// 图来源：CeTZ 重绘 p.84
#fig("6-4", fig-6-4())[Displacements need not be at right angles to be added vectorially. Here $arrow(bold(p)) + arrow(bold(q)) = arrow(bold(t))$ also.]

The usefulness of the displacement vector is not limited to straight-line trips. Since it gives only a description of the change in position between a starting point and an ending point, the displacement vector connecting two points does not depend on the actual path traversed in going from one point to the other. We saw that this was the case in Fig. 6-3 and 6-4, and it is shown more generally in Fig. 6-5.

We shall often want to compare two displacements even though they may not share any common points. Fortunately, our definition of displacement as _change_ of position allows us to do so. We saw in Chapter 5 that for straight-line motion neither the magnitude nor the direction of the displacement depended upon where along the line the displacement occurred. We/* p.85 */ can see that the displacement is independent of position for motion on a plane also. In Fig. 6-6, the end points of the displacement $arrow(bold(a))$ are designated by two sets of position vectors: $arrow(bold(d))_1$ and $arrow(bold(d))_2$ measured from the origin $O$, and $arrow(bold(d))_1'$ and $arrow(bold(d))_2'$ measured from the origin $O'$. Clearly, the displacement $arrow(bold(a))$ stands quite independent of the choice of origin, and hence of the actual position vectors; it depends only on the _change_ of position. As an example, when you displace a book one meter east and one meter north, it ends up $sqrt(2)$ meters northeast of its starting point, no matter where that starting point was, and no matter what point you chose as origin from which to make your measurements.

We can therefore define displacement without specifying where either end is, and we shall add displacements by placing them "head to tail" as in Fig. 6-4. Thus, if we want to find the sum of the two vectors shown in Fig. 6-7 (a), we can move one of them "parallel to itself" until its "tail" coincides with the "head" of the other, as shown in Fig. 6-7 (b). This means that two displacements are the same if their magnitudes (lengths) and directions are the same, no matter where we draw them. If the location of one end of a vector should turn out to be important sometime, we shall add that information when we use it. (For example, for a given choice of origin, one end of a position vector must always be at that origin. We can think of the position vector as a displacement vector with its tail stuck at the origin.)

// FIG 6-5: 线条图（坐标图 + 任意路径草图）、印刷页 p.85、图题全文：6-5 The displacement between two points does not depend on the actual path traversed in going from one point to another. 图中标注 x、y、0、$arrow(bold(d))_1$、$arrow(bold(d))_2$、$arrow(bold(t))$。
// 图来源：CeTZ 重绘 p.85
#fig("6-5", fig-6-5())[The displacement between two points does not depend on the actual path traversed in going from one point to another.]

// FIG 6-6: 线条图（双原点坐标图）、印刷页 p.85、图题全文：6-6 The displacement between two points does not depend on the choice of origin from which the position vectors are measured. 图中标注 x、y、x'、y'、0、O'、$arrow(bold(a))$、$arrow(bold(d))_1$、$arrow(bold(d))_2$、$arrow(bold(d))_1'$、$arrow(bold(d))_2'$。
// 图来源：CeTZ 重绘 p.85
#fig("6-6", fig-6-6())[The displacement between two points does not depend on the choice of origin from which the position vectors are measured.]

// FIG 6-7: 线条图（矢量首尾相接，含 (a)(b) 两幅）、印刷页 p.85、图题全文：6-7 Addition of two vectors after moving one parallel to itself. 图中标注 (a)、(b)、$arrow(bold(A))$、$arrow(bold(B))$、$arrow(bold(A)) + arrow(bold(B))$。
// 图来源：CeTZ 重绘 p.85
#fig("6-7", fig-6-7())[Addition of two vectors after moving one parallel to itself.]

Now we know how to add displacements, head to tail; is there a corresponding method for subtracting them? We can get a clue to this by going back again to the case of displacements along a straight line. There we found that the addition of two displacements pointed in opposite directions was effectively a subtraction process since two such displacements had opposite signs. We also found that if we add two displacements of equal magnitude but opposite/* p.86 */ direction, we get a resultant zero displacement; we are right back where we started. Let us try these same principles on displacements in two dimensions.

We shall find the difference between the two displacements $arrow(bold(a))$ and $arrow(bold(b))$ in Fig. 6-8. The opposite of $arrow(bold(b))$ is $-arrow(bold(b))$, represented by an arrow of equal length but opposite in direction. We shall then subtract $arrow(bold(b))$ from $arrow(bold(a))$ by adding $-arrow(bold(b))$ to $arrow(bold(a))$. The procedure is illustrated in Fig. 6-8.

Another way to subtract $arrow(bold(b))$ from $arrow(bold(a))$ is to answer the question $arrow(bold(a)) = arrow(bold(b)) + ?$. In Fig. 6-9 we show the same displacements $arrow(bold(a))$ and $arrow(bold(b))$ that were used in Fig. 6-8, and we also show the difference displacement $arrow(bold(a)) - arrow(bold(b))$. Clearly it is this difference displacement that must be added to $arrow(bold(b))$ to produce $arrow(bold(a))$. Notice that the displacement $arrow(bold(a)) - arrow(bold(b))$ in Fig. 6-9 is parallel to the corresponding displacement of the same length and direction in Fig. 6-8. Therefore, they are the same. The two methods give the same answer; use the method that seems most convenient for you.

We can use the second method to show that the displacement vector $Delta arrow(bold(d))$ is really just the difference between the final and the initial position vectors, as we expect from its name: change of position. We see in Fig. 6-2, for example, that the displacement vector $Delta arrow(bold(d))$ can be considered as being added to the position vector $arrow(bold(d))_1$ to produce the position vector $arrow(bold(d))_2$:

$ arrow(bold(d))_1 + Delta arrow(bold(d)) = arrow(bold(d))_2. $

Hence we can write: $Delta arrow(bold(d)) = arrow(bold(d))_2 - arrow(bold(d))_1$.

We have used displacements and the addition of displacements as examples of the new quantities we call vectors. Several quantities of importance in our study of physics will also prove to be vectors. Vectors are any quantities which add and subtract like displacements. We shall always represent vectors by directed line segments having lengths proportional to the magnitudes and having directions indicated by arrowheads. Notice that vectors are quantities which cannot be described by single numbers. Scalars, on the other hand, are physical quantities which can be specified by single numbers (and the appropriate physical units). The temperature of a room is a good example of a scalar physical quantity, just as a displacement of 3 kilometers northeast is a good example of a vector quantity.

// FIG 6-8: 线条图（矢量图，上中下三段构造）、印刷页 p.86、图题全文：6-8 To find the difference of two vectors we add the negative of the second to the first. 图中标注 $arrow(bold(a))$、$arrow(bold(b))$、$-arrow(bold(b))$、$arrow(bold(a)) - arrow(bold(b))$。
// 图来源：CeTZ 重绘 p.86
#fig("6-8", fig-6-8())[To find the difference of two vectors we add the negative of the second to the first.]

// FIG 6-9: 线条图（矢量图，上下两组）、印刷页 p.86、图题全文：6-9 We can also find $arrow(bold(a)) - arrow(bold(b))$ by drawing $arrow(bold(a))$ and $arrow(bold(b))$ tail to tail, then drawing a vector from the head of $arrow(bold(b))$ to the head of $arrow(bold(a))$. You can check that you have drawn this vector in the right direction by remembering that $arrow(bold(b)) + (arrow(bold(a)) - arrow(bold(b))) = arrow(bold(a))$. 图中标注 $arrow(bold(a))$、$arrow(bold(b))$、$arrow(bold(a)) - arrow(bold(b))$。
// 图来源：CeTZ 重绘 p.86
#fig("6-9", fig-6-9())[We can also find $arrow(bold(a)) - arrow(bold(b))$ by drawing $arrow(bold(a))$ and $arrow(bold(b))$ tail to tail, then drawing a vector from the head of $arrow(bold(b))$ to the head of $arrow(bold(a))$. You can check that you have drawn this vector in the right direction by remembering that $arrow(bold(b)) + (arrow(bold(a)) - arrow(bold(b))) = arrow(bold(a))$.]

// p.87
== Multiplying Vectors by Numbers and Scalars

Suppose that you are given any vector $arrow(bold(A))$. What do you think should be meant by $2 arrow(bold(A))$? Because multiplying a quantity by two means adding the quantity to itself, it is logical to define

$ 2 arrow(bold(A)) = arrow(bold(A)) + arrow(bold(A)); $

that is, $2 arrow(bold(A))$ is a vector twice as long as $arrow(bold(A))$ pointing in the same direction [Fig. 6-10 (a)]. Similarly, just as $1/4 x$ means a number which added four times over gives $x$, we define $1/4 arrow(bold(A))$ as a vector which added four times over gives $arrow(bold(A))$; in other words, $1/4 arrow(bold(A))$ is a vector in the same direction as $arrow(bold(A))$, but only $1/4$ as long [Fig. 6-10 (b)]. Notice that multiplication of $arrow(bold(A))$ by $1/4$ is the same as dividing $arrow(bold(A))$ by 4, so we can expect division by a number to follow the same rules as multiplication by a number. In general, $k arrow(bold(A))$, where $k$ is any positive number, means a vector parallel to $arrow(bold(A))$ and $k$ times as long. What would you expect if $k$ is negative?

// FIG 6-10a: 线条图（矢量长度比较）、印刷页 p.87、图题全文：6-10a Multiplication of a vector $arrow(bold(A))$ by the scalar $k = 2$. 图中两条平行箭头，短者标 $arrow(bold(A))$、长者标 $2 arrow(bold(A))$。
// 图来源：CeTZ 重绘 p.87
#fig("6-10a", fig-6-10a())[Multiplication of a vector $arrow(bold(A))$ by the scalar $k = 2$.]

// FIG 6-10b: 线条图（矢量长度比较）、印刷页 p.87、图题全文：6-10b Multiplication of a vector $arrow(bold(A))$ by the scalar $k = 1/4$. 图中长箭头标 $arrow(bold(A))$，短箭头标 $1/4 arrow(bold(A))$，另有若干点。
// 图来源：CeTZ 重绘 p.87
#fig("6-10b", fig-6-10b())[Multiplication of a vector $arrow(bold(A))$ by the scalar $k = 1/4$.]

Briefly then, multiplying or dividing a vector by an ordinary number means multiplying or dividing the magnitude by the absolute value#footnote[The *_absolute value_* of a number is the number without its algebraic sign. Thus, the absolute value is always positive. For example, the absolute value of $-3.5$ is 3.5.] of that number, while leaving the direction unchanged if the number is positive, or reversing the direction if the number is negative.

Now we extend this rule to cases in which both the scalar $k$ and the vector $arrow(bold(A))$ have physical units, such as seconds, miles, 1/second, miles/second, etc. If $k$ were a pure number, with no physical units, then $k arrow(bold(A))$ would have the same units as $arrow(bold(A))$. But when $k$ has the units of a physical quantity, the units of $k arrow(bold(A))$ are found by multiplying the units of $k$ by the units of $arrow(bold(A))$. In other words, $k arrow(bold(A))$ is a different physical quantity from $arrow(bold(A))$; it would make no sense, for example, to add $k arrow(bold(A))$ to $arrow(bold(A))$. To avoid confusion, it is best to represent the new vector on a new diagram.

These rules will help us to prove that velocity, acceleration, and various other physical quantities can be called vectors because they satisfy the requirement for vector addition: they add like displacements.

== Velocity Vectors in Space

Suppose we are in a free balloon, a few hundred meters in the air. If the air is perfectly still, the balloon will not move at all. If the whole mass of air is moving at 10 km/hr—in other words, if there is a 10 km/hr wind—the balloon moves right along with it. Only when the air mass changes velocity does the air "blow against" the balloon, speeding it up or slowing it down until it again moves with the velocity of the air.

Now let us imagine ourselves in a blimp, a large balloon with engines. With the engines off, the blimp moves only as the wind moves. But when the engines are going, the propellers pull us through the air at a certain velocity—a velocity with respect to the whole mass of air. Our motion relative to the ground now results from the combined effect of the motion of the air relative to the ground and of the motion of the blimp through the air.

In an airplane, the same thing happens. The/* p.88 */ airplane is supported by the air. Its engines give it a velocity through the air which must be added to the wind velocity to obtain the airplane's velocity relative to the ground. In particular, let us suppose the airplane is headed north, traveling through the air at a constant velocity of 250 km/hr. Suppose a steady 50 km/hr wind is blowing toward the east. By "headed" north we mean that the nose of the airplane is due north of the tail. A few minutes later the nose is still due north of the tail, but the airplane is not due north of its former position. Besides going north, the airplane has moved east along with the whole mass of air.

Let us find the displacement of the airplane _relative to the ground_. In Fig. 6-11 (a) the airplane is shown headed north at $A$. _If there were no wind_, the airplane would move in the direction in which it is pointed and would later be located at $B$. But during a short time interval $Delta t$, while the plane would advance the distance $(250 "km/hr")(Delta t)$ from $A$ to $B$, the air has moved east by an amount $(50 "km/hr")(Delta t)$, and so the plane arrives at the position $C$.

// FIG 6-11: 线条图（(a) 位移矢量图 + (b) 速度矢量图）、印刷页 p.88、图题全文：6-11 Part (a) shows the addition of the displacement vector AB, which represents the airplane's motion through the air, and BC, which represents the displacement of the air. Their sum is the vector AC, the displacement of the airplane relative to the ground. When the displacements are divided by the elapsed time, the velocity vectors are found as shown in part (b). The velocity of the airplane relative to the ground is the vector sum of its velocity relative to the air and the velocity of the wind relative to the ground. 可确认的图中标注：(a) A、B、C、(250 km/hr)(Δt)、(50 km/hr)(Δt)；(b) v⃗_w = 50 km/hr east、v⃗_a = 250 km/hr north、v⃗_g（图中下标似作大写 G，与正文 v_g 略异，留待重绘批次核对）、比例尺 0 100 200 km/hr、(a)、(b)。
// 图来源：CeTZ 重绘 p.88
#fig("6-11", fig-6-11())[Part (a) shows the addition of the displacement vector $arrow(bold("AB"))$, which represents the airplane's motion through the air, and $arrow(bold("BC"))$, which represents the displacement of the air. Their sum is the vector $arrow(bold("AC"))$, the displacement of the airplane relative to the ground. When the displacements are divided by the elapsed time, the velocity vectors are found as shown in part (b). The velocity of the airplane relative to the ground is the vector sum of its velocity relative to the air and the velocity of the wind relative to the ground.]

The addition of the two displacement vectors $arrow(bold("AB"))$ and $arrow(bold("BC"))$ leads to the vector $arrow(bold("AC"))$, the displacement of the plane relative to the ground. These three vectors form a triangle. Each vector is _proportional_ to a speed in a particular direction; $arrow(bold("AB"))$ to the speed north, $arrow(bold("BC"))$ to the speed east, and $arrow(bold("AC"))$ to the speed of the plane in the direction of motion with respect to the ground. On dividing each of these displacements by the elapsed time, $Delta t$, we get a similar triangle representing the corresponding velocities (since vectors divided by scalars are still quantities in the same direction, even though these may have different lengths and different units). We now see that these velocities add exactly as the displacements, so we have proved that velocity is a vector.

In Fig. 6-11 (b) the velocity vector diagram is shown. The velocity $arrow(v)_("a")$ of the plane relative to the air is plotted in the same direction as $arrow(bold("AB"))$. It is a line north of length proportional to 250 km/hr. To this velocity we must add the velocity of the wind relative to the earth ($arrow(v)_("w") = 50$ km/hr pointed east). We then obtain the velocity $arrow(v)_("g")$ of the plane relative to the ground. Both its direction and its magnitude can be obtained directly from its graphical representation.

Because $arrow(v)_("a")$ and $arrow(v)_("w")$ are at right angles in this example, it is easy to calculate the magnitude of the velocity relative to the earth (called the ground speed). Using the Pythagorean relationship, we see that

$ v_("g") = sqrt(v_("a")^2 + v_("w")^2) $

$ v_("g") &= sqrt((250 "km/hr")^2 + (50 "km/hr")^2) \
  &= 255 "km/hr". $

Notice that the various _speeds_ are indicated by $v_("g")$, $v_("a")$, and $v_("w")$, the same symbols that are used for the velocities, except that they do not carry the vector sign over them. This is a very convenient and commonly used notation.

Since we have shown that velocity is a vector quantity, we should therefore write a general definition of velocity in vector notation. For a displacement $Delta arrow(bold(d))$ occurring in a time interval $Delta t$, the average velocity during the interval is

$ arrow(v)_("ave") = frac(Delta arrow(bold(d)), Delta t) $

Clearly $arrow(v)_("ave")$ has the direction of $Delta arrow(bold(d))$.

// p.89
If the time interval is taken ever smaller, in the limit the instantaneous velocity is

$ arrow(v) = lim_(Delta t -> 0) frac(Delta arrow(bold(d)), Delta t). $

The direction of $arrow(v)$ is the direction of $Delta arrow(bold(d))$ for a very small displacement; it is therefore along, or tangent to, the path.

In the example of the airplane, we assumed constant velocities for the plane and the wind. In order for an instantaneous velocity to be called "constant," two things must be constant: its magnitude _and_ its direction. A body moving with constant velocity would, therefore, move in one direction along a straight line at constant speed.

== Components of Vectors

Suppose you want to swim across a river $1/4$ mile wide. The current in the river flows at $1/2$ mi/hr. You can swim at an average speed of 1 mi/hr, but only for 15 minutes.

What is the best plan to follow?

Suppose that you swim so as to keep your body always pointed at right angles to the bank. You will then be moving through the water perpendicular to the current, which will carry you steadily downstream. What will your velocity be with respect to the bank of the river? If we represent your velocity through the water by $arrow(v)_("w")$ and that of the current by $arrow(v)_("c")$, your velocity with respect to the bank is $arrow(v)_("b")$ in Fig. 6-12.

// FIG 6-12: 线条图（(a) 河流示意图 + (b) 速度矢量三角形）、印刷页 p.89、图题全文：6-12 If you swim across a river with a velocity v_w through the water at right angles to the current v_c, your velocity relative to the bank will be v_b. Does the current help you reach the other side? 可确认的图中标注：(a) Current（箭头）、河岸点描；(b) v⃗_c ½ mi/hr（水平）、v⃗_w 1 mi/hr（竖直）、v⃗_b（斜边）、(a)、(b)。
// 图来源：CeTZ 重绘 p.89
#fig("6-12", fig-6-12())[If you swim across a river with a velocity $arrow(v)_("w")$ through the water at right angles to the current $arrow(v)_("c")$, your velocity relative to the bank will be $arrow(v)_("b")$. Does the current help you reach the other side?]

You can see that the magnitude of $arrow(v)_("b")$ is greater than that of $arrow(v)_("w")$, but does this get you across the river faster? No, your motion perpendicular to the banks of the river (which determines the time of crossing) is still the same. You will just make it. The velocity $arrow(v)_("b")$ tells us only that you will reach the other side downstream from the starting point.

The velocity $arrow(v)_("b")$ is made up of two parts, perpendicular to each other; these are called the _rectangular components_ of $arrow(v)_("b")$. In this case, only the component $arrow(v)_("w")$, perpendicular to the bank affects the time of crossing. The other component $arrow(v)_("c")$ does not affect your progress to the other shore. Such rectangular components are mutually independent; they do not affect each other.

// FIG 6-13: 线条图（速度矢量图）、印刷页 p.89、图题全文：6-13 If you swim so that the rectangular component of v_w parallel to the banks is equal in magnitude but opposite in direction to v_c, then v_b will be at right angles to the bank. 可确认的图中标注：v⃗_c ½ mi/hr（水平）、v⃗_w 1 mi/hr（斜向）、v⃗_b .86 mi/hr（竖直向下）。
// 图来源：CeTZ 重绘 p.89
#fig("6-13", fig-6-13())[If you swim so that the rectangular component of $arrow(v)_("w")$ parallel to the banks is equal in magnitude but opposite in direction to $arrow(v)_("c")$, then $arrow(v)_("b")$ will be at right angles to the bank.]

// p.90
// FIG 6-14: 线条图（坐标图/矢量分解）、印刷页 p.90、图题全文：6-14 How to construct the rectangular components of a vector in a plane. 可确认的图中标注：轴 x、y、原点 O、A⃗、"Component of A in the y direction"（引线）、"Component of A in the x direction"（引线）。
// 图来源：CeTZ 重绘 p.90
#fig("6-14", fig-6-14())[How to construct the rectangular components of a vector in a plane.]

// FIG 6-15: 线条图（矢量分解，含 (a)(b)(c) 三幅）、印刷页 p.90、图题全文：6-15 Examples of rectangular components of a vector along various directions. (a) B is the rectangular component of A along line EF. (b) C is the rectangular component of A along line PQ. (c) The rectangular component of A along line MN is zero. 可确认的图中标注：(a) A⃗、B⃗、E、F；(b) A⃗、C⃗、P、Q；(c) A⃗、M、N；(a)、(b)、(c)。图题中 B⃗、C⃗、A⃗ 为粗体带箭头，E F、P Q、M N 为斜体。
// 图来源：CeTZ 重绘 p.90
#fig("6-15", fig-6-15())[Examples of rectangular components of a vector along various directions. (a) $arrow(bold(B))$ is the rectangular component of $arrow(bold(A))$ along line _EF_. (b) $arrow(bold(C))$ is the rectangular component of $arrow(bold(A))$ along line _PQ_. (c) The rectangular component of $arrow(bold(A))$ along line _MN_ is zero.]

No matter what the $arrow(v)_("c")$ is, you would still make it in 15 min.

Suppose you are faced with a tougher problem: you can get ashore only at a beach which is directly opposite your starting point. Then your velocity $arrow(v)_("b")$ relative to the bank must be at right angles to it. This says that the rectangular component of $arrow(v)_("b")$ parallel to the bank must be zero. You must point your body upstream so that the rectangular component of $arrow(v)_("w")$ (Fig. 6-13) parallel to the bank is equal in magnitude and opposite in direction to $arrow(v)_("c")$.

Now your velocity across the river is only about 0.86 mi/hr and you won't make it. Perhaps you can wade the rest of the way.

We have seen that heading upstream makes it harder to get across the river. What would happen if you headed somewhat downstream? Of course, you won't get to the beach, but will you even get across the river? Do you agree that a current across your intended path cannot possibly help you?

So far we have been discussing only components of the velocity vector. Actually, any vector $arrow(bold(A))$ on a plane surface can be represented by two rectangular components. First we choose two perpendicular reference directions—for example, the $x$ and $y$ coordinate lines as in Fig. 6-14. Then to construct the vector component of $arrow(bold(A))$ along the $x$ axis, we construct a line through the head of $arrow(bold(A))$ perpendicular to the $x$ axis. Now we draw the vector which extends parallel to the $x$ axis, starting from the tail of $arrow(bold(A))$ and ending at the perpendicular. This gives the vector component along the $x$ axis (sometimes called the vector component of $arrow(bold(A))$ in the $x$ direction). To get the vector component in the $y$ direction (the $y$ vector component of $arrow(bold(A))$), we follow a similar process, constructing a perpendicular to the $y$ axis, etc. (See Fig. 6-14.) Examples of some of the possible rectangular components of a vector are shown in Fig. 6-15.

We can always build a vector from its components. To say that a ship moves 20 mi/hr northward and 10 mi/hr eastward tells us its velocity completely: there is only one possible magnitude and direction of velocity with this pair of components. Figure 6-16 illustrates the point. As we see, the vector sum of the north and east components is the velocity.

In Section 6-1 we described the position of a/* p.91 */

// FIG 6-16: 线条图（速度矢量分解图）、印刷页 p.91、图题全文：6-16 Finding a vector whose components are known. The velocity is 22 mi/hr, 27° east of north. 可确认的图中标注："north component 20 mi/hr north"（竖直分量）、"east component 10 mi/hr east"（水平分量）、"velocity"（沿斜矢量标注）。
// 图来源：CeTZ 重绘 p.91
#fig("6-16", fig-6-16())[Finding a vector whose components are known. The velocity is 22 mi/hr, $27 degree$ east of north.]

// FIG 6-17: 线条图（三维矢量分解图）、印刷页 p.91、图题全文：6-17 R_e, R_n, and R_v are the east, north, and vertical components of vector R. 可确认的图中标注：R⃗、R⃗_v（竖直）、R⃗_n（北向）、R⃗_e（东向）、原点 O、虚线（图中下标为小写，与图题一致）。
// 图来源：CeTZ 重绘 p.91
#fig("6-17", fig-6-17())[$arrow(bold(R))_("e")$, $arrow(bold(R))_("n")$, and $arrow(bold(R))_("v")$ are the east, north, and vertical components of vector $arrow(bold(R))$.]

point on a plane either by giving the two coordinate values of the point $(x_1, y_1)$ or by drawing a position vector from the origin to the point. When we give the coordinates of the point, we are telling how far over $(x_1)$ and how far up $(y_1)$ we must go from the origin to locate the point. But this is exactly what the rectangular components of the position vector do. We see, therefore, that the $x$ and $y$ components of the position vector describing a point are just the $x$ and $y$ coordinates of that point.

If we want to describe motion on the plane, then we can describe the change of position by the changes in the components of the position vector. Since the rectangular components are independent, as we saw in the case of the swimmer, we can treat each component separately as a case of straight-line motion. We shall therefore have two graphs: $x$ versus $t$ and $y$ versus $t$. To each graph, and hence to each component of the motion, we can apply all of the methods of Chapter 5. Using slopes of the coordinate position-time graphs, we can obtain velocity-time graphs for each component, and from these we can get acceleration-time graphs for each component. We will see an application of this to a specific problem in the next section.

We have needed only two components to specify a vector because we have been considering vectors on a plane—that is, in two dimensions. In three dimensions we can specify a vector by giving its components along three mutually perpendicular directions. As illustrated in Fig. 6-17, these three rectangular components added together give the vector. To represent three-dimensional motion by the methods of Chapter 5 requires three coordinate vs. time graphs, but everything else goes along just the same.

== Velocity Changes and Constant Vector Acceleration

Figure 6-18 is a multiple-flash photograph of two balls started in motion together. The ball on the left was allowed to fall straight down; the one on the right was projected horizontally with an initial velocity of 2.00 m/sec. Let us analyze the motions of both balls by finding their velocity vectors at successive intervals as they fall. We shall start with the ball on the left.

We can get the average velocity vector for a given time interval by measuring the distance between two images of the ball and dividing by the time between the flashes which made those images. This gives us the length of the average velocity vector; its direction is the direction of the displacement of the ball from one image to/* p.92 */

// FIG 6-18: 照片（频闪照片，两列高尔夫球）、印刷页 p.92、图题全文：6-18 A flash photograph of two golf balls released simultaneously from the mechanism shown. One of the balls was allowed to drop freely, and the other was projected horizontally with an initial velocity of 2.00 m/sec. The light flashes were 1/30 second apart. The white lines in the figure are a series of parallel strings placed behind the golf balls, 15 cm apart. Why do the strings appear to be in the foreground?
// 图来源：扫描裁剪 p.92
#fig("6-18", image("/books/pssc-physics-2e/figures/fig6-18.png", width: 70%))[A flash photograph of two golf balls released simultaneously from the mechanism shown. One of the balls was allowed to drop freely, and the other was projected horizontally with an initial velocity of 2.00 m/sec. The light flashes were $1/30$ second apart. The white lines in the figure are a series of parallel strings placed behind the golf balls, 15 cm apart. Why do the strings appear to be in the foreground?]

the other. In Fig. 6-19 we have measured off the successive displacements and put them side by side. The white strings in Fig. 6-18 are 15 cm apart and the interval between flashes is $1/30$ of a second. Using these facts, we have computed a scale so that we can read these vectors directly as the average velocities.

Figure 6-19 shows that the average velocity vector of the left-hand ball changes steadily. In each successive interval it increases by the same amount. The rate of change of the average velocity is therefore constant. Because the rate of change of average velocity is constant throughout the motion, we can be almost certain that the rate of change of instantaneous velocity is also constant throughout the motion and of the same size. To confirm this, of course, we might want to take additional strobe photographs of the falling balls, using shorter and shorter time intervals to approach the limit as $Delta t -> 0$. But even without this, we can be pretty certain of our conclusion. Consequently, for

// FIG 6-19: 线条图（矢量序列图 + 比例尺）、印刷页 p.92、图题全文：6-19 These arrows were drawn 2½ times as long as the displacements of the left-hand ball in Fig. 6-18 during the last eight successive intervals of 1/30 of a second. Because we know the actual separations of the white lines in Fig. 6-18 and the time intervals, we can turn these arrows into average velocities for each time interval. The scale enables you to read the lengths of the arrows directly in units of cm/sec. 可确认的图中标注：v⃗、v⃗ + Δv⃗、Δv⃗（引线）、"velocity scale cm/sec"、比例尺 0 100 300 500。
// 图来源：CeTZ 重绘 p.92
#fig("6-19", fig-6-19())[These arrows were drawn $2 1/2$ times as long as the displacements of the left-hand ball in Fig. 6-18 during the last eight successive intervals of $1/30$ of a second. Because we know the actual separations of the white lines in Fig. 6-18 and the time intervals, we can turn these arrows into average velocities for each time interval. The scale enables you to read the lengths of the arrows directly in units of cm/sec.]

// p.93
the instant of the $n$th flash, we can write the instantaneous velocity as $arrow(v)_("n") = arrow(v)_("i") + n Delta arrow(bold(v))$. Here $arrow(v)_("i")$ is the instantaneous velocity vector with which we started and $Delta arrow(bold(v))$ is the constant change that occurs in each interval. By adding $n$ of these changes to the original velocity, we get the velocity $n$ intervals further along.

We can rewrite the last equation so that it more closely resembles the equations we developed for the description of motion along a straight-line path. (See Chapter 5, especially Sections 5-8 and 5-9.) There we defined the acceleration along the path as $a = Delta v \/ Delta t$. Here by dividing $Delta arrow(bold(v))$ by $Delta t$ we shall introduce the vector acceleration $arrow(bold(a)) = Delta arrow(bold(v)) \/ Delta t$. Using it, our last equation becomes

$ arrow(v)_("n") &= arrow(v)_("i") + n Delta t (Delta arrow(bold(v)))/(Delta t) \
  &= arrow(v)_("i") + arrow(bold(a)) t. $

// FIG 6-20: 线条图（路径 + 速度矢量构造图，灰底）、印刷页 p.93、图题全文：6-20 How to find the instantaneous velocity vector. It is tangent to the path and of such length that its horizontal component is equal to the initial horizontal velocity of the projectile. 可确认的图中标注：path（两处）、"horizontal component 2 m/sec"、"instantaneous velocity"、v⃗_1。
// 图来源：CeTZ 重绘 p.93
#fig("6-20", fig-6-20())[How to find the instantaneous velocity vector. It is tangent to the path and of such length that its horizontal component is equal to the initial horizontal velocity of the projectile.]

// FIG 6-21: 线条图（抛体位置与速度合成图，含速度/距离两把比例尺）、印刷页 p.93、图题全文：6-21 The position and velocity of the "thrown" golf ball in Fig. 6-18 are shown here on a single graph. 可确认的图中标注："Velocity scale"、"0 2 4 6 m/sec"、"Distance scale"、"0.0 0.2 0.4 0.6 meters"。
// 图来源：CeTZ 重绘 p.93
#fig("6-21", fig-6-21())[The position and velocity of the "thrown" golf ball in Fig. 6-18 are shown here on a single graph.]

// p.94
In the last line of this equation, we have replaced $n Delta t$ by $t$, the time during which the velocity has changed from its initial value $arrow(v)_("i")$ to its value when the $n$th flash occurs.

We have just described the motion of a falling ball in vector language. But since the ball moves on a straight (downward) path, we hardly need the vectors. We could have done the analysis equally easily with the methods of Chapter 5. The vector language, however, becomes far more useful when we analyze a more complicated motion. To see this, let us get back to Fig. 6-18 and study the motion of the other ball, the one which moves out to the right in the figure.

The second ball in Fig. 6-18 moves both to the right and down. From the fact that the distance between the positions of the ball at successive flashes of the strobe light is greater for the later pictures, we see that the speed is increasing. Since the path is not a straight line, the direction of the velocity is changing too. We can analyze Fig. 6-18 to get the instantaneous velocity of the ball at various points along the path.#footnote[One way of finding the instantaneous velocity in this case is to note that the horizontal component of the velocity is constant. This follows from the fact that the horizontal displacement is the same in each time interval. We then get $arrow(v)$ from this fact and the fact that the instantaneous velocity vector always points in the direction of the path. (See Fig. 6-20.)] The results of such an analysis are shown in Fig. 6-21. There both the position of the ball and its instantaneous velocity at 0.10-sec intervals are shown in the same graph. Note the two scales, one for distance and the other for velocity.

Figure 6-22 shows only the sequence of velocity vectors of Fig. 6-21. Here, however, we have drawn the velocity vectors from the same starting point. Examination of this figure shows us that the successive vectors are obtained by adding a velocity vector of about 1 m/sec (actually it is 0.98 m/sec) directed vertically downward. We can express this rule in equation form. To do this, we first express the components of the velocity. The horizontal component of velocity

$ arrow(v)_("h") = 2.00 "m/sec", quad "to the right" $

stays constant throughout the flight. On the other hand, the vertical component is zero at $t = 0.00$ sec and increases by 0.98 m/sec during each 0.10 sec. This is a uniform increase at the rate of $9.8 "m/sec"^2$, so the vertical component of velocity at any time $t$ is

$ arrow(v)_("v") = (9.8 "m/sec"^2)t, quad "downward", $

where $t$ is the time in seconds.

// FIG 6-22: 线条图（速度矢量序列 + 比例尺）、印刷页 p.94、图题全文：6-22 A sequence that shows only the velocity vectors of Fig. 6-21. Successive vectors are found by adding a constant vector directed vertically downward. 可确认的图中标注：0.00 sec、0.10 sec、0.20 sec、0.30 sec、0.40 sec、"Velocity Scale"、比例尺 0 1 2 3 m/sec。
// 图来源：CeTZ 重绘 p.94
#fig("6-22", fig-6-22())[A sequence that shows only the velocity vectors of Fig. 6-21. Successive vectors are found by adding a constant vector directed vertically downward.]

With the two rectangular velocity components identified, we can now use the graphical methods of Chapter 5 to find the components of the acceleration and displacement vectors. These are shown in Fig. 6-23.

We can also use these velocity components to express the motion entirely in vector language. Combining the two components, the vector velocity at any time $t$ is

$ arrow(v)_("t") &= 2.00 "m/sec", quad "to the right" \
  &+ (9.8 "m/sec"^2)t, quad "downward". $

We can put our equation for the motion of the ball thrown to the right into just the same form as we did for the ball falling straight down. Here $(2.00 "m/sec", "to the right")$ is the initial velocity $arrow(v)_("i")$, and $(9.8 "m/sec"^2, "downward")$ is the constant acceleration $arrow(bold(a))$. So we get $arrow(v)_("t") = arrow(v)_("i") + arrow(bold(a))t$ again. Notice that the acceleration of both balls is down. Also the downward motion is the same for both, as you can see by looking across the picture to check that one moves down the same amount as the other in each time interval. The only thing different in describing/* p.95 */ the motions of the two balls is the value of $arrow(v)_("i")$. The acceleration vector $arrow(bold(a))$ is the same for both.

In Chapter 5 we found that $v_("t") = v_("i") + a t$ described the velocity at any time for straight-line motion in which there was constant acceleration along the path. The equation $arrow(v)_("t") = arrow(v)_("i") + arrow(bold(a)) t$ describes the velocity vector at any time for motion along any path, as long as the acceleration vector is constant in both magnitude and direction. Notice that the acceleration vector need not point along the path, as in the example of the right-hand ball in Fig. 6-18. Furthermore, $arrow(bold(a))$ can be any constant vector of the right units. The $9.8 "m/sec"^2$, downward,

// FIG 6-23: 线条图（六面板坐标图：Horizontal Components / Vertical Components 各三幅）、印刷页 p.95、图题全文：6-23 The horizontal and vertical components of the motion of the right-hand ball of Fig. 6-18 are analyzed using the graphical methods of Chapter 5. The positive x coordinate line is chosen to the right; the positive y coordinate line downward. As functions of time, we find that the horizontal component of position is x = (2.00 m/sec)t; the vertical component of position is y = ½(9.8 m/sec²)t². If we eliminated t from these two equations, we would obtain an equation for the path in space, y as a function of x. 可确认的图中标注：Horizontal Components：a_h = 0 m/sec²、v_h = +2.00 m/sec、x = (+2.00 m/sec)t；Vertical Components：a_v = +9.8 m/sec²、v_v = (+9.8 m/sec²)t、y = ½(+9.8 m/sec²)t²；纵轴 a_h (m/sec²)、a_v (m/sec²)、v_h (m/sec)、v_v (m/sec)、x (m)、y (m)；横轴 t (sec)，刻度 0 0.5 1.0 1.5。
// 图来源：CeTZ 重绘 p.95
#fig("6-23", fig-6-23())[The horizontal and vertical components of the motion of the right-hand ball of Fig. 6-18 are analyzed using the graphical methods of Chapter 5. The positive $x$ coordinate line is chosen to the right; the positive $y$ coordinate line downward. As functions of time, we find that the horizontal component of position is $x = (2.00 "m/sec")t$; the vertical component of position is $y = 1/2 (9.8 "m/sec"^2)t^2$. If we eliminated $t$ from these two equations, we would obtain an equation for the path in space, $y$ as a function of $x$.]

// p.96
which we found for the balls, is just a special value that occurs when balls move freely near the surface of the earth. In studying other motion, we shall find other constant values of $arrow(bold(a))$—and also acceleration vectors that change as time goes on. For instance, by pushing a ball we can get any $arrow(bold(a))$ we wish.

== Changing Acceleration

In the last section we described motion with constant vector acceleration. We introduced the vector acceleration to describe how the velocity vector changes. Even when the acceleration vector is not itself constant, we can introduce it in just the same way. We define it by $arrow(bold(a)) = Delta arrow(bold(v)) \/ Delta t$, where $Delta arrow(bold(v))$ is the vector change in $arrow(v)$ during the very short time interval $Delta t$. This vector acceleration has the same direction as the change $Delta arrow(bold(v))$ of the velocity; since this change need not be in the same direction as $arrow(v)$, the acceleration $arrow(bold(a))$ may point in any direction with respect to the motion. As we saw in the case of the right-hand ball in the last section, it need not be along the motion.

The vector acceleration we have just defined is the average acceleration over the time interval $Delta t$. If the acceleration is itself changing as time goes on, $arrow(bold(a))$ will depend on the time interval we choose. Let us take an example. Suppose a speedboat moves along the path shown in Fig. 6-24 (a). At time $t_1$, it is moving with the vector velocity $arrow(v)_1$, and at the later time, $t_2$, it is moving with vector velocity $arrow(v)_2$. What is the average acceleration in the time interval $Delta t = t_2 - t_1$? To find out we must determine the vector change $Delta arrow(bold(v)) = arrow(v)_2 - arrow(v)_1$ in the velocity. Then the average acceleration is $arrow(bold(a)) = Delta arrow(bold(v)) \/ Delta t$. The procedure is indicated in Fig. 6-24 (b). We take the vector difference between $arrow(v)_2$ and $arrow(v)_1$, divide $Delta arrow(bold(v))$ by $Delta t$, and plot the average acceleration vector $arrow(bold(a))$ for the time $Delta t$ on a new diagram with an appropriate scale.

As the speedboat moves on, its acceleration may change. In fact, we do not expect that it has remained constant even over the time interval from $t_1$ to $t_2$. In such situations we need to know the instantaneous vector acceleration at various times $t$ rather than only the average acceleration vector over various intervals.

// FIG 6-24: 线条图（(a) 路径 + 速度矢量、(b) 矢量三角形 + 加速度构造）、印刷页 p.96、图题全文：6-24 To find the average acceleration in the interval Δt = t₂ − t₁, first find the vector difference Δv = v₂ − v₁ and divide this by Δt. The result is the average acceleration vector a, which can now be plotted with an appropriate scale as shown above. 可确认的图中标注：(a) t₁、t₂、v⃗₁、v⃗₂、"velocity" 比例尺 0 5 10 15 20 m/sec；(b) v⃗₁、v⃗₂、Δv⃗ = a⃗Δt、方框 a⃗ = Δv⃗/Δt、"acceleration"、比例尺 0 2.5 5.0 m/sec²、(a)、(b)。
// 图来源：CeTZ 重绘 p.96
#fig("6-24", fig-6-24())[To find the average acceleration in the interval $Delta t = t_2 - t_1$, first find the vector difference $Delta arrow(bold(v)) = arrow(v)_2 - arrow(v)_1$ and divide this by $Delta t$. The result is the average acceleration vector $arrow(bold(a))$, which can now be plotted with an appropriate scale as shown above.]

To find the instantaneous acceleration vector at any particular time $t$, we determine the average acceleration vector for shorter and shorter time intervals which include the time $t$. We define the instantaneous acceleration at a given time as the limit of the average acceleration $Delta arrow(bold(v)) \/ Delta t$ as the interval $Delta t$ becomes smaller and smaller. Usually this limiting vector has a definite size and direction.

Suppose, for example, that Fig. 6-25 shows the successive velocity vectors of our speedboat at time intervals of 10 seconds. If we make a composite picture in which the tails of these vectors coincide, we get Fig. 6-26. The changes in velocity during each successive time interval are also shown in this figure. We see that the velocity changes $Delta arrow(bold(v))$ in each of the four intervals differ both in magnitude and in direction. Therefore, since the time intervals are the same, the average accelerations are different.

If, instead of using 10-second intervals, we/* p.97 */

// FIG 6-25: 线条图（相隔 10 秒的相继速度矢量链）、印刷页 p.97、图题全文：6-25 Successive velocity vectors of the speedboat at 10-second time intervals. 可确认的图中标注：v⃗₀、v⃗₁、v⃗₂、v⃗₃、v⃗₄。
// 图来源：CeTZ 重绘 p.97
#fig("6-25", fig-6-25())[Successive velocity vectors of the speedboat at 10-second time intervals.]

// FIG 6-26: 线条图（(a) 共起点速度矢量扇形 + (b) Δv 矢量折线）、印刷页 p.97、图题全文：6-26 The vectors of Fig. 6-25 are shown here drawn from the same origin. The acceleration is not constant in direction or magnitude, as shown in (b). 可确认的图中标注：(a) v⃗₀…v⃗₄；(b) Δv⃗ = v⃗₁ − v⃗₀、Δv⃗ = v⃗₂ − v⃗₁；(a)、(b)。
// 图来源：CeTZ 重绘 p.97
#fig("6-26", fig-6-26())[The vectors of Fig. 6-25 are shown here drawn from the same origin. The acceleration is not constant in direction or magnitude, as shown in (b).]

// FIG 6-27: 线条图（2 秒间隔的共起点速度矢量，(a)(b) 两幅，(b) 为淡色）、印刷页 p.97、图题全文：6-27 If we take 2-sec time intervals, the motion described in Fig. 6-25 looks like this when the vectors are drawn from the same origin. By taking a shorter time interval, the changes of velocity become more nearly equal. 可确认的图中标注：v⃗₂、v⃗₄、(a)、(b)。
// 图来源：CeTZ 重绘 p.97
#fig("6-27", fig-6-27())[If we take 2-sec time intervals, the motion described in Fig. 6-25 looks like this when the vectors are drawn from the same origin. By taking a shorter time interval, the changes of velocity become more nearly equal.]

had used 2-second intervals, we would have gotten the pictures shown in Fig. 6-27. Since it is difficult to see the details of Fig. 6-27, a magnified portion of the first 10 seconds is shown in Fig. 6-28, using fivefold magnification. Notice that all five of the velocity changes have more nearly the same magnitude and direction than those of Fig. 6-26 (b).

If we had chosen a time interval shorter than 2 seconds, the successive velocity changes would have been even more alike. Usually we can choose time intervals so short that the acceleration does not change appreciably either in magnitude or direction in going from one interval to the next. With this understanding of "very short," we see that the instantaneous vector acceleration at time $t$ is the average acceleration for a very short time interval that includes the time $t$. We can therefore say that the instantaneous acceleration is the limit of the ratio $Delta arrow(bold(v)) \/ Delta t$ as $Delta t$ becomes very small:

$ arrow(bold(a)) = lim_(Delta t -> 0) frac(Delta arrow(bold(v)), Delta t). $

The really new thing that we learn by considering vector acceleration as compared with acceleration along a straight line is that _changes in the direction_ of the velocity indicate that there is an acceleration. Even if a body moves along/* p.98 */

// FIG 6-28: 线条图（共起点速度矢量扇形）、印刷页 p.98、图题全文：6-28 When the time intervals become very short, the successive velocity changes are nearly equal in magnitude and direction. Here are the first 10 sec from Fig. 6-27. The vectors are magnified 5 times.
// 图来源：CeTZ 重绘 p.98
#fig("6-28", fig-6-28())[When the time intervals become very short, the successive velocity changes are nearly equal in magnitude and direction. Here are the first 10 sec from Fig. 6-27. The vectors are magnified 5 times.]

a curved path at constant speed, it is accelerated. The simplest and most important example of this is a body moving in a circular path at constant speed. This is accelerated motion and the acceleration is a changing one. In Fig. 6-29, the circular path is shown and on it a sequence of velocity vectors at equal time intervals. These vectors are all of the same length, but each points in a direction different from any other. If we construct a velocity diagram, as in Fig. 6-29 (b), in which the velocity vectors are plotted from a common origin, we see that the successive changes $Delta arrow(bold(v))$ in velocity are also all of the same length but different in direction one from the other. Because the successive changes in velocity are not parallel to each other, the vector acceleration which measures the change of velocity with time cannot be constant. By taking smaller and smaller time intervals, as in Fig. 6-29 (c), we can see that the instantaneous acceleration vector is directed perpendicular to the velocity vector at each instant of time. The fact that the magnitude of the acceleration vector is constant _and_ the angle between the

// FIG 6-29: 线条图（(a) 圆周路径 + 相切速度矢量、(b) 共起点速度扇形 + Δv、(c) 短间隔速度扇形）、印刷页 p.98、图题全文：6-29 Part (a) shows the velocity of a body moving at constant speed in a circular path. In (b) the velocity vectors are drawn from a common origin, showing that the changes in velocity are in different directions. When shorter time intervals are taken, as in (c), the instantaneous acceleration vector is seen to be perpendicular to the velocity vector. 可确认的图中标注：(a) v⃗₁…v⃗₅；(b) v⃗₁…v⃗₅、Δv⃗ = v⃗₃ − v⃗₂、Δv⃗ = v⃗₂ − v⃗₁；(c) v⃗₁、v⃗₃、Δv⃗ = a⃗Δt（两处引线）；(a)、(b)、(c)。
// 图来源：CeTZ 重绘 p.98
#fig("6-29", fig-6-29())[Part (a) shows the velocity of a body moving at constant speed in a circular path. In (b) the velocity vectors are drawn from a common origin, showing that the changes in velocity are in different directions. When shorter time intervals are taken, as in (c), the instantaneous acceleration vector is seen to be perpendicular to the velocity vector.]

// p.99
acceleration and velocity vectors is always $90 degree$ means that they rotate at the same uniform rate.

In the general case, when a body moves on a curved path and the speed is not constant, the acceleration vector will stand at some angle to the velocity vector at any instant. This is shown in Fig. 6-30. If the acceleration vector is broken into two components, one along the path and

// FIG 6-30: 线条图（弯曲路径 + 速度与加速度矢量，灰底）、印刷页 p.99、图题全文：6-30 The acceleration vector stands at some angle to the velocity vector in the case of motion along a curved path at nonconstant speed. 可确认的图中标注：path（两处）、v⃗₁、a⃗Δt。
// 图来源：CeTZ 重绘 p.99
#fig("6-30", fig-6-30())[The acceleration vector stands at some angle to the velocity vector in the case of motion along a curved path at nonconstant speed.]

// FIG 6-31: 线条图（(a) a⃗Δt 的两个分量 + (b) v⃗₁、v⃗₂ 矢量图）、印刷页 p.99、图题全文：6-31 (a) Breaking the vector aΔt into components allows us to separate the two independent effects of acceleration on the velocity vector shown in Fig. 6-30, during the very brief time interval Δt. The component of aΔt along v₁ is the change in magnitude of v; the component perpendicular to v₁ changes the direction of v. (b) The new velocity v₂ at the end of the time interval equals v₁ + aΔt. 可确认的图中标注：(a) v⃗₁、"component of a⃗Δt along v⃗₁"、"component of a⃗Δt perpendicular to v⃗₁"、a⃗Δt；(b) v⃗₁、v⃗₂；(a)、(b)。
// 图来源：CeTZ 重绘 p.99
#fig("6-31", fig-6-31())[(a) Breaking the vector $arrow(bold(a)) Delta t$ into components allows us to separate the two independent effects of acceleration on the velocity vector shown in Fig. 6-30, during the very brief time interval $Delta t$. The component of $arrow(bold(a)) Delta t$ along $arrow(v)_1$ is the change in magnitude of $arrow(v)$; the component perpendicular to $arrow(v)_1$ changes the direction of $arrow(v)$. (b) The new velocity $arrow(v)_2$ at the end of the time interval equals $arrow(v)_1 + arrow(bold(a)) Delta t$.]

the other perpendicular to the path as in Fig. 6-31 (a), we can then separate their effects on the velocity during a very short time interval $Delta t$. The component of $arrow(bold(a)) Delta t$ along the path is the change in the speed, while the component perpendicular gives the change in direction of the velocity vector. We can therefore predict both the magnitude and the direction of the velocity vector at the end of the very short time interval $Delta t$ [Fig. 6-31 (b)]. Of course, since the acceleration vector is also changing with time in the general case, we must use only small time intervals, or the prediction of the new velocity vector will be very inaccurate.

It is quite possible to think of real motions in which the speed is constant and the path is curved but not necessarily circular; the speedboat discussed at the beginning of this section, for example, could satisfy these conditions. What can we say about the acceleration-velocity relations and how do they compare with the case for circular motion at constant speed? Because the speed does not change, the instantaneous acceleration then can have no component along the path. The acceleration vector is perpendicular to the velocity vector; that is, perpendicular to the path at all points. However, the magnitude of the acceleration vector will change from point to point on the path, becoming greater where the path curves more sharply, smaller when it is more nearly straight. Motion at constant speed along a circular path, therefore, is only one of many motions in which the velocity vector and the acceleration vector are perpendicular to each other. It is the special case in which the magnitude of the acceleration is constant.

== The Description of Motion; Frames of Reference

We have studied vectors largely in order to describe motion, to describe the successive positions of an object in space and how fast it moves through them. The graceful motions of a waltz can be described fully, if somewhat dully, as a sequence of positions of the hands, the feet, and the rest of the bodies of the dancers, an appropriate position for each instant of time. In fact,/* p.100 */ dancing to music implies a manner of time measurement. For each note, there is a correct figure of the dance; and to each note, a proper instant of time.

The simplest and most fundamental motion is the motion of a single object, whose parts we do not find it necessary to distinguish, either because we cannot observe them or because they remain fixed relative to one another. A planet, such as Jupiter, moves in the sky. We can represent its position at each instant of time by a vector which we imagine drawn from the earth to the planet Jupiter. An airplane drones on its course toward some destination; its positions can also be represented by vectors (Fig. 6-32). Neither the planet nor the airplane is a tiny point; and, if we wish to know what happens within them, we would need much more information than is given by these position vectors. But for many of the needs of astronomy or of navigation, it is sufficient to think of each as a point at the tip of a vector. As the planet or airplane moves, the vector moves, changing in magnitude and direction.

// FIG 6-32: 线条图（飞机与三条位置矢量）、印刷页 p.100 右栏上；图中标注：present position、future position、past position、P、$\arrow(bold(R))_1$（past 方向）、$\arrow(bold(R))_2$（present 方向）、$\arrow(bold(R))_3$（future 方向）；原书图注全文：6-32 The positions of an airplane with respect to a point may be shown by position vectors giving distance and direction.
// 图来源：CeTZ 重绘 p.100
#fig("6-32", fig-6-32())[The positions of an airplane with respect to a point may be shown by position vectors giving distance and direction.]

In each of our examples the position vector extends from some identifiable point called the origin to the moving object, from the earth to Jupiter, from the control tower to the airplane. Furthermore, motion is always measured with respect to some frame of reference, and so are positions. The airplane's motion is described with respect to the earth's surface, for example, and so is the motion of the falling balls in Fig. 6-18.

The motion of the airplane with respect to another airplane may be very different from its motion with respect to the ground. The motion of the thrown ball in Fig. 6-18 is just motion with a constant velocity with respect to the other ball falling on the left of the figure. The motion of Jupiter with respect to the sun is simpler than its motion with respect to the earth. To the driver of a moving car a raindrop falling vertically with respect to the earth rushes almost horizontally toward him. Motion is described differently depending on the frame of reference with respect to which we give the description.

In general, we wish to view motion in such a way as to make it appear simple. We therefore place ourselves mentally in a frame of reference in which the motions are easy to describe, and draw the position vectors locating the object from the most convenient point. Another example will show what we mean. Suppose we stand on the earth again and look at the motion of a point on the edge of a slowly moving wheel of a car. The point moves through the curve illustrated in Fig. 6-33, a complicated curve known as a cycloid. A position vector from us/* p.101 */ as origin to a point on the wheel performs an extremely complicated motion. But a point on the earth is not always the most convenient origin for position vectors. We are far better off if we get in the car and hang out of the window to look at the wheel. The point on the wheel then moves steadily around a circle, and the motion of the position vector looks far simpler.

// FIG 6-33: 照片（长曝光：滚动车轮轮缘一点的光迹形成摆线，轮心另一点的光迹为直线）、印刷页 p.100 底部通栏；原书图注全文：6-33 Path of a point on the rim of a rolling wheel. This curve, a cycloid, shows the path as it appears to an observer standing alongside. One small light was mounted on the rim of a wheel, and another light at the center. The camera shutter was held open while the wheel rolled.
// 图来源：扫描裁剪 p.100
#fig("6-33", image("/books/pssc-physics-2e/figures/fig6-33.png", width: 100%))[Path of a point on the rim of a rolling wheel. This curve, a cycloid, shows the path as it appears to an observer standing alongside. One small light was mounted on the rim of a wheel, and another light at the center. The camera shutter was held open while the wheel rolled.]

In describing motion we try to put the origin in the most convenient place even though we are sometimes physically unable to go there. The motions of the planets, for example, look very complicated when we describe them with position vectors whose origin is in the earth. Copernicus pointed out that the planetary motions are much simpler to describe when we assume that the sun is the center of the solar system, and move the origin of the position vectors to the sun. Ever since Copernicus pointed out the importance of placing the origin in a convenient place, the proper choice of origin has been an important technique used by physicists to describe motion in simple terms.

== Kinematics and Dynamics

What we have been discussing is the branch of physics called _kinematics_ (after the Greek word _kinema_, meaning "motion"). It is that part of our subject which treats of the description of motion, without taking into account what it is that moves or what causes the motion. The science of mechanics, indeed much of physics, is dominated by the study of motion; but that study is complete only when we extend it to what is called _dynamics_ (after the Greek word _dynamis_, meaning "power"). In dynamics one discusses the causes of motion, what is moving, and how its nature affects the motion. In our study of kinematics, we needed to measure only positions and times; in dynamics, the pushes and pulls which cause and resist and determine motions must be taken into account as well.

Motion can be simple or complex. The method of physics is to analyze first the simpler cases, to extract what we can from them, and to go forward to more and more complicated cases. It would be a mistake to think that a quick elementary study of physics can explain/* p.102 */ the breaking of the surf on a shore, the path of a jet plane in the sky, or the intricate rhythms of a diesel engine. But these motions and many more can be handled by pursuing the same methods of analysis that we have outlined here in simple cases. When, instead of a single separate object like a pebble or a car, a whole fluid like air or water is in motion, even the kinematics may become difficult. The eddies behind a spinning propeller and a flying baseball (Fig. 6-34) are complex indeed. Their study is a specialized kind of unraveling, requiring enormous "bookkeeping" operations to keep track of every small bit of the moving air. Powerful mathematical methods are needed, but the basic ideas used in solving such problems flow out of the discussion we have given; the underlying laws are not different. One may well be wary, though, of too simple an explanation of what is obviously kinematically complex. You cannot design airplanes or understand the weather without checking theories with experiments or without interpreting experimental results in terms of theories. We must go back and forth between theory and the experimental study of the real complex motions. Nevertheless, great progress has been and will be made with such a process. Nowhere in the whole domain of the motions of the natural world, here on earth or in the skies, in our large-scale machines or in our means of transport, have we yet found any case to which the analysis of mechanics does not apply. Where the kinematics is hard, progress is slow; where the kinematics is less demanding, progress is fast. In this course, where we are trying to learn fundamentals, we do not want to produce the false impression that there are no complex cases of interest; there are, especially in technology. In engineering and technology, the aim is to get something done for people to use; in a science such as physics, the aim is to understand and hence to predict and to control. In physics we seek out the simple and examine it, even if it is costly and difficult to attain. In engineering the orderly methods developed in this research are painstakingly and often brilliantly applied to more and more complex cases, which have clear usefulness for men. The complicated, trial-and-error extension always rests on the foundation of the simple and the well understood.

// FIG 6-34: 照片（上下两幅半色调：上＝快速旋转的球把气流带走（棒球曲线球）；下＝4080 rpm 螺旋桨后的涡流）、印刷页 p.101 右栏（两幅叠置，占满整栏高）；原书图注全文：6-34 (Above) The motion imparted to air particles by a rapidly spinning ball, such as a pitcher throws for a curve, is an example of a very complex form of motion. (Below) Eddies formed behind a propeller spinning at 4080 rpm. This is another example of a highly complex motion. (Courtesy: F. N. M. Brown.)
// 图来源：扫描裁剪 p.101（上下两幅）
#fig("6-34", [
  #image("/books/pssc-physics-2e/figures/fig6-34a.png", width: 55%)
  #image("/books/pssc-physics-2e/figures/fig6-34b.png", width: 55%)
])[(Above) The motion imparted to air particles by a rapidly spinning ball, such as a pitcher throws for a curve, is an example of a very complex form of motion. (Below) Eddies formed behind a propeller spinning at 4080 rpm. This is another example of a highly complex motion. (Courtesy: F. N. M. Brown.)]

== The Speed of Light

We have pointed out earlier that from everyday experiences we can develop a wide extension or extrapolation. This is the kind of thing we have just been doing, basing our study of motion on the ideas of space and time we have built up from experience. But if such schemes are pushed too far, they may go wrong. They need to be tested. For fifty years now, we have been finding that our usual notions of space and time, extremely reliable for most of the motions that we notice daily, do not work for extremely fast motions. For speeds which begin to be of the order of magnitude of that of light, the kinematics we have just discussed begins to go wrong. It turns out that the speed scale cannot be extended indefinitely; if you add velocities that are too big, you reach a region where the rules of addition go wrong. There arises a natural limit to speed, which cannot be surpassed. This universal speed limit is the speed of light in free space, which is known to be very close to $3 times 10^8 "m/sec"$. The speed of the fastest rockets does not exceed about $2 times 10^4 "m/sec"$. Speeds up to $10^5 "m/sec"$ span the whole range of speeds of every large object in the solar system, from planets and meteors to the engineering devices of man. Only small particles, electrons and their kin, move appreciably faster. These closely approach the speed of light. For their study, the ideas of relativity kinematics are needed. But for everything else—solar-system astronomy, engineering, or any large-scale laboratory physics, the kinematics we have studied, that of Newton, is accurate enough. This whole topic is an example of how you can begin with familiar ideas, which hold well over a wide range, and reform them entirely when you reach another order of magnitude. The fact that familiar ideas may be modified to fit extreme conditions does not end their meaning and usefulness in the domain for which they were originally built up and in which they have been amply tested. Newtonian kinematics is a good approximation to relativity kinematics whenever the speeds are small compared with the speed of light.

// p.103
#sidebar[
  #block(sticky: true)[#align(center)[#text(size: 1.15em, weight: "bold")[FOR HOME, DESK, AND LAB]]]

  + #short-problem("6-2")[You may walk the following distances, one after another, in any order you choose: (a) go 3 meters due east; (b) go 2 meters due north; (c) go 3 meters due west. What is the farthest you can be from your starting point at the end of your walk? (Section 2.)]

  + Show that the sum and difference of two perpendicular vectors of equal lengths are also perpendicular and of the same length.

  + A man follows this route: From his house he travels four blocks east, three blocks north, three blocks east, six blocks south, three blocks west, three blocks south, two blocks east, two blocks south, eight blocks west, six blocks north, and two blocks east. How far and in what direction will he be from home?

  + Suppose you have three sticks 4.00, 5.00, and 6.00 ft long which can be joined by connecting the ends at a $90 degree$ angle. \
    #h(1em)\(a) What is the largest displacement possible between the unconnected ends of the sticks? \
    #h(1em)\(b) Displacement vectors can be added in any order and the result is the same. Why do you get different lengths between the ends of the sticks in this problem when you change the order of the sticks?

  + #short-problem("6-3")[What is the difference between (5)(6 km/hr, west) and (5 hr)(6 km/hr, west)? (Section 3.)]

  + (a) Find the result of adding a vector 2 cm east to one 3 cm northwest. \
    #h(1em)\(b) Find the result of adding a vector 8 cm east to one 12 cm northwest. \
    #h(1em)\(c) Compare the results of parts (a) and (b), and state a theorem about adding a pair of vectors which are multiples of another pair. Can you prove the theorem in general?

  + #short-problem("6-4")[If you are in a free balloon being carried along by the wind at a constant velocity, and you hold a lightweight cloth flag in your hand, which way will the flag wave? (Section 4.)]

  + Suppose an airplane flies in a circle of circumference 10 miles at a constant speed of 100 mph. \
    #h(1em)\(a) What is the change in velocity in one fourth of a revolution? \
    #h(1em)\(b) What is the change in velocity in one half of a revolution?

  + An airplane maintains a heading of due south at an airspeed of 540 mi/hr. It is flying through a jet stream which is moving east at 250 mi/hr. \
    #h(1em)\(a) In what direction is the plane moving with respect to the ground? \
    #h(1em)\(b) What is the plane's speed with respect to the ground? \
    #h(1em)\(c) What distance over the ground does the plane travel in 15 min?

  + An airplane is flying toward a destination 200 miles due east of its starting point, and the wind is from the northwest at 30 mi/hr. The pilot wishes to make the trip in 40 min. \
    #h(1em)\(a) What should be the heading? \
    #h(1em)\(b) At what airspeed should he fly?

  + A steamer is traveling directly south at 25 km/hr in an area where the wind is from the southwest at 18 km/hr. What is the angle from true north of the smoke trail from the stack?

  + A man rows a boat "across" a river at 4.0 mi/hr (i.e., the boat is always kept headed at right angles to the stream). The river is flowing at 6.0 mi/hr and is 0.20 mi across. \
    #h(1em)\(a) In what direction does his boat actually go relative to the shore? \
    #h(1em)\(b) How long does it take him to cross the river? \
    #h(1em)\(c) How far is his landing point downstream from his starting point? \
    #h(1em)\(d) How long would it take him to cross the river if there were no current?

  + #short-problem("6-5")[If north and east are selected as perpendicular reference directions, what are the components of a velocity vector of magnitude 100 mi/hr and direction $30 degree$ west of south? (Section 5.)]

  + #short-problem("6-5")[If the $x$ and $y$ axes are perpendicular reference directions, what is the component in the $y$ direction of a vector of length 2 in the $x$ direction? (Section 5.)]

  + What is the magnitude of a displacement whose components along the perpendicular $x$, $y$, and $z$ axes are respectively 4.00 m, 2.50 m, and 8.50 m? // 原书作 `4.00 m.`（句点，印刷错误），订正为逗号，见 REVISIONS 第十六节

  + #short-problem("6-6")[Suppose you were told that Fig. 6-18 represented two balls thrown _upward_. In what way would Fig. 6-21 have to be changed in order to correspond to the motion of the right-hand ball? (Section 6.)]

  + #short-problem("6-7")[Is motion at constant speed restricted to either a straight line or a circular path? (Section 7.)]

  + #short-problem("6-7")[How can a motion with constant speed be an accelerated motion? (Section 7.)]

  + An object moving in a circular path with a constant speed of 2.0 m/sec changes direction by $30 degree$ in 3.0 seconds. \
    // p.104
    #h(1em)\(a) What is its change in velocity? \
    #h(1em)\(b) What is its average acceleration during the 3.0 seconds?

  + A watch has a second hand 2.0 cm long. \
    #h(1em)\(a) Compute the speed of the tip of the second hand. \
    #h(1em)\(b) What is the velocity of the tip of the second hand at 0.0 seconds? at 15 seconds? \
    #h(1em)\(c) Compute its change in velocity between 0.0 and 15 seconds. \
    #h(1em)\(d) Compute its average vector acceleration between 0.0 and 15 seconds.

  + #short-problem("6-8")[Describe the motion of a swing as it is seen from another swing exactly like it, when both swings started together in the same direction with the same push. (Section 8.)]

  + #short-problem("6-8")[In Fig. 6-18, how does the left-hand ball appear to move, to a fly sitting on the other ball? (Section 8.)]

  + A bug placed at the center of a phonograph turntable crawls at a constant speed directly toward a point on the edge of the turntable. Describe the motion of the bug as seen by you from above when the turntable has a speed of 16 revolutions per minute and it takes the bug 15 seconds to crawl from the center to the edge of the turntable.

  + A plane flying north at 320 km/hr passes directly under another plane flying east at 260 km/hr. \
    #h(1em)\(a) What is the horizontal component of the displacement of the second plane relative to the first 20 minutes after they pass each other? 50 minutes after they pass? \
    #h(1em)\(b) What is the horizontal component of the velocity of the plane flying east relative to the plane flying north? \
    #h(1em)\(c) Does the direction of this velocity vector (relative to the earth) change?

  + An ocean liner is traveling at 18 km/hr. A passenger on deck walks toward the rear of the ship at a rate of 4.0 m/sec. After walking 30 meters he turns right and walks at the same rate to the rail, which is 12 meters from his turning point. \
    #h(1em)\(a) What is his velocity relative to the water surface while walking to the rear? While walking toward the rail? \
    #h(1em)\(b) Draw the displacement vectors relative to the water surface for his stroll. What was the total displacement from his starting point?
]

=== FURTHER READING

These suggestions are not exhaustive but are limited to works that have been found especially useful and at the same time generally available.

GALILEO GALILEI, _Dialogues Concerning Two New Sciences_, translated by H. Crew and A. de Salvio. Macmillan, 1914. (Reprinted by Dover.) The section entitled "The Fourth Day."

HOLTON, G., and ROLLER, D. H. D., _Foundations of Modern Physical Science._ Addison-Wesley, 1958. (Chapter 3)

ROGERS, ERIC M., _Physics for the Inquiring Mind._ Princeton University Press, 1960. Many sample problems in vector math. (Chapter 2)

_Vectors—A Programmed Text for Introductory Physics._ Appleton-Century-Crofts, 1962: Basic Systems. An excellent book for the student who wants additional explanation and practice in vector additions and subtractions.
