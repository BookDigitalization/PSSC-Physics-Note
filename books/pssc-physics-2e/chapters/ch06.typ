// ch06 — Motion in Space (p.82–104)
// 本批次仅录入 p.82–87（章 6 开头），p.88–104 留待后续批次。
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
#import "/common/series.typ": fig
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

// FIG 6-4: 线条图（矢量三角形）、印刷页 p.84、图题全文：6-4 Displacements need not be at right angles to be added vectorially. Here $arrow(bold(p)) + arrow(bold(q)) = arrow(bold(r))$ also. 图中标注 x、y、0、A、B、C、$arrow(bold(d))_1$、$arrow(bold(d))_2$、$arrow(bold(p))$、$arrow(bold(q))$、$arrow(bold(r))$。
// 图来源：CeTZ 重绘 p.84
#fig("6-4", fig-6-4())[Displacements need not be at right angles to be added vectorially. Here $arrow(bold(p)) + arrow(bold(q)) = arrow(bold(r))$ also.]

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

In an airplane, the same thing happens. The
