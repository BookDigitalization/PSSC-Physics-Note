= Motion at the Earth's Surface
#import "/common/series.typ": *
#import "/books/pssc-physics-2e/figures/ch20-figures.typ": *

// 章首页 p.335 右半为装饰大字 "chapter 20" / "Motion at the earth's surface"（小写）；
// 按项目规则章标题取目录 Title Case，正文只占左半栏，装饰不录。
// 矢量记号沿用 ch06/ch19：原书为粗体字母上方加半箭头，此处用 Typst 原生 $arrow(bold(x))$。
// 图注：todofig 的 caption 去掉原书编号前缀（组件自动呈现 Fig. 20-N）；
// 含编号的图题全文逐字记录在紧邻的 // FIG 注释里。
// 双栏阅读顺序：先左栏后右栏；跨栏/跨页段落按内容逻辑合并，断字连字符还原为完整词；
// 页界标在该印刷页内容流开始处（段落间用 // p.N，段落中间用 /* p.N */）。
// 数据表用 Typst #table；公式用 Typst 数学，负指数一律 $10^(-N)$ 括号形式。

// p.335
IN THIS chapter we shall start our study of the forces occurring in nature. We shall determine them from the motions of the bodies on which they act, or, when possible, by balancing the unknown forces against known forces that we can apply. Here on the surface of the earth the force of gravity which pulls objects toward the center of the earth is familiar to us all. We shall first study this gravitational attraction.

== Weight and the Gravitational Field of the Earth

We have already learned in Chapter 7 that objects on the surface of the earth are pulled toward its center. Different objects are pulled down by gravitational forces of different magnitude. The magnitude of this force on an object is called the weight of the object. It may be measured by hanging the object on a spring calibrated in newtons.

If we take a standard kilogram mass and measure its weight anywhere on the surface of the earth, we find it to be very nearly 9.8 newtons. Actually the weight of an object differs slightly from place to place on the earth's surface. However, the fractional variation in weight is the same for all objects. For example, at the North Pole a 1-kg mass weighs 9.83 newtons and at the equator it weighs 9.78 newtons. At the pole a mass of 2 kg weighs 19.66 newtons, and at the equator it weighs 19.56 newtons. Both masses change weight by $1/2$ percent, when moved from pole to equator. The weight of the 2-kg mass is always exactly twice that of the 1-kg mass at the same place. Therefore, the gravitational force $arrow(bold(F))$ acting on an object of gravitational mass $m_g$ can be written

$ arrow(bold(F)) = m_g arrow(bold(g)), $

where $arrow(bold(g))$ is the proportionality factor between the gravitational force and the gravitational mass. The mass is independent of position on the earth's surface—if two masses balance (on an equal-arm balance) at one place on the earth, they balance at all other places. Therefore, we learn that the proportionality factor $arrow(bold(g))$ varies slightly from place to place near the surface of the earth, and it is the same for all masses at any one place.

// p.336
#align(center)[
  TABLE 1 \
  _Gravitational Field of the Earth_
]

#table(
  columns: 4,
  align: (col, row) => if row == 0 { center } else if col == 0 { left } else { right },
  stroke: none,
  table.hline(y: 0),
  table.hline(y: 1),
  table.hline(y: 13),
  table.header(
    [PLACE],
    [LATITUDE],
    [ALTITUDE, \ METERS],
    [MAGNITUDE \ OF THE FIELD, \ NEWTONS/KG],
  ),
  [North Pole], [$90 degree$], [0], [9.832],
  [Greenland], [$70 degree$], [20], [9.825],
  [Stockholm], [$59 degree$], [45], [9.818],
  [Brussels], [$51 degree$], [102], [9.811],
  [Banff], [$51 degree$], [1376], [9.808],
  [New York], [$41 degree$], [38], [9.803],
  [Chicago], [$42 degree$], [182], [9.803],
  [Denver], [$40 degree$], [1638], [9.796],
  [San Francisco], [$38 degree$], [114], [9.800],
  [Canal Zone], [$9 degree$], [6], [9.782],
  [Java], [$6 degree$ South], [7], [9.782],
  [New Zealand], [$37 degree$ South], [3], [9.800],
)

The factor $arrow(bold(g))$ is the gravitational force per unit mass. It is a vector with the dimensions of newtons per kilogram. We can measure and tabulate it for a large number of locations on the surface of the earth. Such a collection of physical quantities depending on position is called a field; and in particular the gravitational force per unit gravitational mass at different locations relative to the earth is called the gravitational field of the earth. Figure 20-1 represents part of the gravitational field around the earth, and Table 1 gives its magnitude at a number of different places.

// FIG 20-1: 线条示意图（地球引力场：地表内圈向心箭头、高空两组箭头，圆内标注 "the earth"），印刷页 p.336 右栏；图题全文：20-1 The gravitational field of the earth. The inner vectors represent the magnitude and direction of the field at the earth's surface. The middle set gives values for a height of 3 × 10^6 meters. The outer vectors are for a height of 6 × 10^6 meters. (The radius of the earth is 6 × 10^6 meters.)
// 图来源：CeTZ 矢量重绘（扫描 p.336）
#fig("20-1", fig-20-1())[The gravitational field of the earth. The inner vectors represent the magnitude and direction of the field at the earth's surface. The middle set gives values for a height of $3 times 10^6$ meters. The outer vectors are for a height of $6 times 10^6$ meters. (The radius of the earth is $6 times 10^6$ meters.)]

== Free Fall

How does an object move in the gravitational field $arrow(bold(g))$ of the earth? Suppose we let it fall. Its motion depends on the net force acting on it and on its _inertial_ mass. The net force $arrow(bold(F))$ acting on the falling body is given by the vector sum of the gravitational attraction $arrow(bold(F))_g = m_g arrow(bold(g))$ (the weight of the body) and the air resistance $arrow(bold(F))_a$. It is

$ arrow(bold(F)) = arrow(bold(F))_a + m_g arrow(bold(g)). $

According to Newton's law of motion, the acceleration of the object is proportional to this net force and inversely proportional to the inertial mass $m_i$; that is,

$ arrow(bold(a)) = (arrow(bold(F)))/(m_i) = (arrow(bold(F))_a + m_g arrow(bold(g)))/(m_i). $

Now for objects which are relatively dense, air resistance is very small at low speeds and can be neglected compared to the weight. In such circumstances, the gravitational attraction alone is important, and we expect the acceleration of the object to be

$ arrow(bold(a)) = (m_g)/(m_i) arrow(bold(g)). $

Here something remarkable appears. As we found out in Chapter 19, the ratio $m_g/m_i$ is the same for all objects. Consequently the acceleration does not depend on the mass of the object. In fact, by measuring $m_i$ and $m_g$ in terms of the same standard kilogram, we have made $m_i$ equal to $m_g$; that is, $m_g/m_i = 1$. It then follows that for a freely falling body

$ arrow(bold(a)) = arrow(bold(g)). $

In other words, we predict that all objects moving under the influence of gravitation alone are accelerated in just the same way when located at the same place in the gravitational field. In addition, we should be able to measure the gravitational field strength g at any given location/* p.337 */ by observing the acceleration of any object as it moves through this position.

What do we find in fact? All bodies of sufficiently high density (large mass per unit volume) do fall with the same acceleration at the same place. The magnitude of the acceleration with which they fall is very nearly 9.8 m/sec² anywhere near the surface of the earth. It makes no difference whether we measure it in a laboratory on the first floor of a building or on the top floor, whether the body starts from rest or has been projected with any reasonable vertical velocity.

Careful measurements of the multiple-exposure photograph of a falling object (Fig. 20-2) lead to the results shown in Table 2. The exposures are at $1/30$-sec intervals. These results illustrate our statement that the gravitational field near the earth's surface results in an acceleration of falling objects of about 9.8 m/sec² directed down.

#align(center)[TABLE 2]

#table(
  columns: 5,
  align: (col, row) => if row == 0 { center } else { right },
  stroke: none,
  table.hline(y: 0),
  table.hline(y: 1),
  table.hline(y: 13),
  table.header(
    [INTERVAL \ NUMBER],
    [DISPLACE- \ MENT \ $Delta x$(CM)],
    [AVERAGE \ VELOCITY \ $Delta x / Delta t = v$(CM/SEC)],
    [CHANGE IN \ AVERAGE VELOCITY \ $Delta v$(CM/SEC)],
    [ACCELERATION \ $Delta v / Delta t$(M/SEC²)],
  ),
  [1], [7.70], [231], [32], [9.6],
  [2], [8.75], [263], [31], [9.3],
  [3], [9.80], [294], [32], [9.6],
  [4], [10.85], [326], [34], [10.2],
  [5], [11.99], [360], [33], [9.9],
  [6], [13.09], [393], [32], [9.6],
  [7], [14.18], [425], [32], [9.6],
  [8], [15.22], [457], [32], [9.6],
  [9], [16.31], [489], [35], [10.5],
  [10], [17.45], [524], [32], [9.6],
  [11], [18.52], [556], [], [],
  [], [], [], [Average acceleration], [9.8],
)

_[
  The analysis of the motion shown in Fig. 20-2. The calculated values of the acceleration are constant within the limits of accuracy of our measurements. Even though an accurate ruler was brought right up to the picture of the ball, the last significant figure in the $Delta x$ column is quite uncertain and is just a reasonable estimate of a fraction of a millimeter. It has been retained, however, to reduce successive errors that would accumulate if we rounded off early. Notice that we have kept only three significant figures in the velocity column.
]_

// FIG 20-2: 频闪照片（下落台球，竖直位置刻度 cm，球位置编号 1–11），印刷页 p.337 右栏；图题全文：20-2 A flash photograph of a falling billiard ball. The position scale is in centimeters, and the time interval between successive positions of the ball is 1/30 second. This motion is analyzed in Table 2.
// 图来源：扫描裁剪 p.337（灰度 PNG）
#fig("20-2", image("/books/pssc-physics-2e/figures/fig20-2.png", height: 18cm))[A flash photograph of a falling billiard ball. The position scale is in centimeters, and the time interval between successive positions of the ball is $1/30$ second. This motion is analyzed in Table 2.]

We have limited our attention to compact, dense objects carefully selected to minimize the frictional resistance of the air. But if you drop a Ping-Pong ball it falls only a short distance before the force of air resistance balances the force of gravity, and the ball moves at constant velocity. In general, air resistance becomes greater with higher velocity. Therefore, if an/* p.338 */ object falls far enough, it will gain so much velocity that the air resistance becomes equal to the weight. Then the body continues to fall with constant velocity. This final constant velocity is called the terminal velocity of the falling body. (Problem: What happens if you throw a light bulb down faster than its terminal velocity?)

We can check that these deviations from free fall are indeed the result of air resistance by performing experiments in a vacuum. When we remove the air, we find that all objects, regardless of shape or density, fall with the same acceleration at a particular position near the earth's surface. Furthermore, because $arrow(bold(g))$ does not change direction or magnitude appreciably unless we move through distances comparable with the size of the earth, the acceleration is closely the same for objects falling anywhere within a room, within a building, a city, or even a state. In the region within which the gravitational field $arrow(bold(g))$ is effectively constant and where gravitation alone is important, all objects fall with constant acceleration equal to $arrow(bold(g))$. Starting from rest, in time $t$ they pick up downward velocity

$ v = g t $

and move down through the distance

$ d = 1/2 g t^2 $

given by the area under the graph of velocity versus time (Fig. 20-3). By using the flash photo of Fig. 20-2 again, you can show that the distance $d$ moved from rest increases as $1/2 g t^2$.

// FIG 20-3: 坐标图（速度-时间图，斜直线下三角形阴影，纵轴 Velocity (m/sec) 0–30、横轴 Time (seconds) 0–3，标注 t、gt），印刷页 p.338 右栏上部；图题全文：20-3 A velocity-time graph of a freely falling body. The vertical displacement, or distance fallen, is given by the area under the curve—the area of the triangle with base t and height gt. This area is 1/2 gt².
// 图来源：CeTZ 矢量重绘（扫描 p.338）
#fig("20-3", fig-20-3())[A velocity-time graph of a freely falling body. The vertical displacement, or distance fallen, is given by the area under the curve—the area of the triangle with base $t$ and height $g t$. This area is $1/2 g t^2$.]

== Projectile Motion: the Vector Nature of Newton's Law of Motion

Objects that drop straight down under the influence of gravitational attraction alone all accelerate at the same rate. Do all objects also accelerate at that same rate when they move in other directions in the gravitational field? Figure 20-4 shows a series of flash photographs of two balls. The first ball started falling from rest at the moment that we projected the second one horizontally. We see that the vertical motions of the two balls are identical despite the fact that the horizontal motions differ. Also we see that the horizontal motion is at constant horizontal velocity, like motion when there is no force. The presence of the downward force does not change the horizontal motion; and the existence of horizontal motion does not change the effect of the downward force on the vertical motion. Our observation shows that the horizontal and vertical motions are independent. Each one follows from the appropriate component vector of the force: $arrow(bold(F))_v = m arrow(bold(g))$, and the vertical motion is the same as free fall; $arrow(bold(F))_h = 0$, and the horizontal motion is without acceleration.

At the end of the last chapter we found that the net force $arrow(bold(F))$ acting on a body is a vector. As we know from Chapter 6, the acceleration $arrow(bold(a))$ is also a vector. This suggested that Newton's law of motion is a vector law. In addition, when the force $arrow(bold(F))$ acts in the direction of motion, the acceleration $arrow(bold(a))$ is related to the force by $arrow(bold(F)) = m arrow(bold(a))$. In the last chapter, however, we did not investigate any motion in which the net force $arrow(bold(F))$ acted at an angle to the velocity $arrow(bold(v))$. We might, therefore, ask the questions: Is Newton's law of motion valid when $arrow(bold(F))$ and $arrow(bold(v))$ are in different directions? Is the acceleration still in the direction of the force? Is the magnitude of $arrow(bold(a))$ the same for the same size force?

// p.339
Projectile motion is the first case we have examined in which $arrow(bold(F))$ and $arrow(bold(v))$ are in different directions. The observed fact is that the vertical gravitational force $arrow(bold(F))$ produces the same vertical acceleration no matter whether there is horizontal motion or not. Although this observation is not enough to prove that $arrow(bold(F)) = m arrow(bold(a))$, it provides supporting evidence for the idea that Newton's law in this simple form holds regardless of the direction of motion. After discussing the path of a projectile, we shall examine experiments with other forces acting across the direction of motion. We shall see that the vector law $arrow(bold(F)) = m arrow(bold(a))$ also holds for those experiments.

== Projectile Motion: Determination of the Path

In studying the motion of a projectile we encounter a new problem. Previously in our study of dynamics, we considered objects moving in a straight line under the action of a net force along the line of motion. The second ball in Fig. 20-4, however, traveled in a curved path. One of the important problems in dynamics is the determination of the path in such a situation.

If we know the position and velocity of an object at one moment, the path it follows as a function of time can be found from the force on the object and Newton's law of motion. For the projectile, however, we do not need to go all the way back to Newton's law and the gravitational force. We can find the path by combining the known vertical and horizontal motions. (As we saw in the last section, they go on independently in agreement with Newton's law and the known gravitational force.) For this purpose we choose a horizontal axis of reference (the x axis) and a vertical reference axis (the y axis) so placed that the origin (x = 0, y = 0) is at the point where the body is projected (Fig. 20-5). When the ball is projected with horizontal velocity $v_0$, we know that it continues to move along the x direction at this velocity. After a time t, the x coordinate of the position of the ball is therefore x = $v_0 t$. We also know that the vertical motion is the same as free fall. The y coordinate at the same time t is therefore y = $-1/2 g t^2$. (The minus sign just tells us that the

// FIG 20-4: 频闪照片（两个高尔夫球，一球水平抛出、一球同时自由下落，横串线），印刷页 p.339 右栏；图题全文：20-4 A flash photograph of two golf balls, one projected horizontally at the same time that the other was dropped. The strings are 15 cm apart, and the interval between flashes was 1/30 second. This photograph is the same as Fig. 6-18.
// 图来源：扫描裁剪 p.339（灰度 PNG）
#fig("20-4", image("/books/pssc-physics-2e/figures/fig20-4.png", width: 100%))[A flash photograph of two golf balls, one projected horizontally at the same time that the other was dropped. The strings are 15 cm apart, and the interval between flashes was $1/30$ second. This photograph is the same as Fig. 6-18.]

ball goes down rather than up.) These equations contain all the information about bodies projected horizontally with an initial velocity equal to $v_0$. The common value of the time $t$ in the equations relates them to the motion of one single body rather than to the motion of two different bodies.

The path which the body follows is a curve, and we can express this curve by an equation relating the vertical position y to the horizontal position x at the same instant of time. To find this equation we eliminate the time $t$ from the two equations y = $-1/2 g t^2$ and x = $v_0 t$. From the second equation we see that $t = x/v_0$; and putting this expression for $t$ into the first equation, we get

$ y = -1/2 g t^2 = -1/2 g (x/v_0)^2 = - g/(2 v_0^2) x^2. $

// p.340
// FIG 20-5: 坐标图（抛物线轨迹，坐标轴 x-axis/y-axis，刻度 +1.0/+0.5/−0.5/−1.0，虚线示 t=0.38 sec 时 x、y），印刷页 p.340 左栏上部；图题全文：20-5 The path of the second ball in Fig. 20-4 is plotted on a pair of coordinate axes. The scales on the figure measure the distance along the coordinate axes in meters. The x coordinate of the ball at any time t is v₀t (where v₀ = 2 m/sec), and its y coordinate is −1/2 gt². For example, when t = 0.38 sec, then x = 0.75 m and y = −0.7 m.
// 图来源：CeTZ 矢量重绘（扫描 p.340）
#fig("20-5", fig-20-5())[The path of the second ball in Fig. 20-4 is plotted on a pair of coordinate axes. The scales on the figure measure the distance along the coordinate axes in meters. The x coordinate of the ball at any time $t$ is $v_0 t$ (where $v_0 = 2$ m/sec), and its y coordinate is $-1/2 g t^2$. For example, when $t = 0.38$ sec, then $x = 0.75$ m and $y = -0.7$ m.]

The equation $ y = - (g x^2)/(2 v_0^2) $ is the equation of the path of the object. As shown in Fig. 20-5, the path is a parabola with its vertex at the place where the object is moving horizontally.

In Fig. 20-6 we have plotted several possible paths which correspond to different values of the initial horizontal velocity $v_0$. As we see, when the horizontal velocity is large, the parabola is rather flat. The projectile moves a long way sideways before falling any great distance. On the other hand, small values of $v_0$ give sharply curved parabolas. The projectile moves a shorter distance horizontally in the time it takes to fall a given amount.

Here we have analyzed the problem of a projectile which is fired horizontally. The more general case of a projectile fired with an initial velocity $arrow(bold(v))_0$ at any angle with the horizontal can be handled in the same way. We again use the fact that the vertical and horizontal motions are independent. From the initial velocity vector $arrow(bold(v))_0$ we find the initial horizontal and vertical components. The horizontal component of velocity never changes, and the vertical component undergoes a uniform change at the rate

$ (Delta v_y)/(Delta t) = -g. $

When we work through the details the result is again a parabolic path with a flat region whose extent is determined by the horizontal velocity. The only difference is that the top of the parabola is not at the starting point of the motion.

What we learned in this section on projectile motion resembles what we learned earlier in Chapter 6. (Figure 20-4 is exactly the same as Fig. 6-18.) Yet there is an important difference. In Part I we dealt only with the description of motion (kinematics) whereas here we considered the force which caused the motion (dynamics). The gravitational force $m arrow(bold(g))$ and Newton's law in vector form allow us to predict as well as describe what happens. In our study of the dynamics of other motions we shall lean heavily on kinematic descriptions given in Part I. If you review Sections 6-6 to 6-8 at this time, the next sections of this chapter should be easier to understand.

== Deflecting Forces and Circular Motion

An object moves on a curved path because the force that pushes it has a component perpendicular to the direction of motion. The component of force along the path changes the speed, but it does not change the path direction. On the other hand, a force perpendicular to the motion shoves the object sideways so that the path curves. It leads to a perpendicular acceleration which changes the direction without changing the magnitude of the velocity vector as shown in Fig. 20-7.

While a projectile is moving on its parabolic path, the force of gravity acting on it has components both along the path and perpendicular to it. The direction of the velocity changes because the perpendicular component of force produces a perpendicular acceleration, and the magnitude of the velocity changes because the/* p.341 */ component of the force along the path produces an acceleration along the path.

In this section we shall concentrate on change in direction alone. Therefore we shall look for examples of motion in which the speed is constant. Only direction changes.

The direction of a motion is the direction of its velocity vector. The simplest example of motion with changing direction occurs when the velocity vector rotates uniformly. Uniform rotation is familiar to all of us. The sweep second hand of a watch or clock, the turntable on your record player, the earth itself, all rotate uniformly. In Part I, Fig. 6-28, we have already met a sequence of vectors corresponding to uniform rotation.

How is such uniform rotation produced? Suppose we push steadily on a body, always pushing at right angles to its motion. Because there is never a component of force in the direction of motion, there is no acceleration along the path; the speed of the body stays constant while the direction of motion changes. Now if we keep the magnitude of the force constant, the direction of the path will change the same amount in every equal time interval, and the path must be a circle. Each time the body moves at constant speed around the circle, the velocity vector rotates uniformly through 360 degrees.

// FIG 20-6: 坐标图（同一初速方向不同 v₀ 的多条抛物线，x-axis/y-axis 刻度 −0.5…+3.5，标注 v₀ = 10 m/sec、5 m/sec、2 m/sec、1 m/sec），印刷页 p.341 左栏上部；图题全文：20-6 Several possible paths for a body projected horizontally. Note that the parabola's shape depends on the horizontal velocity v₀.
// 图来源：CeTZ 矢量重绘（扫描 p.341）
#fig("20-6", fig-20-6())[Several possible paths for a body projected horizontally. Note that the parabola's shape depends on the horizontal velocity $v_0$.]

// FIG 20-7: 线条图（速度矢量变化：v、v′、Δv = (F/m)Δt 箭头），印刷页 p.341 左栏中部；图题全文：20-7 The change in the velocity of a body when a force acts perpendicular to its path. Such a force changes the direction of the motion, but not the speed. The magnitude of v′, the velocity after the force F has acted for the very short time Δt, is the same as that of v.
// 图来源：CeTZ 矢量重绘（扫描 p.341）
#fig("20-7", fig-20-7())[The change in the velocity of a body when a force acts perpendicular to its path. Such a force changes the direction of the motion, but not the speed. The magnitude of $arrow(bold(v))'$, the velocity after the force $arrow(bold(F))$ has acted for the very short time $Delta t$, is the same as that of $arrow(bold(v))$.]

Thus we have reached the important conclusion that a deflecting force of constant size/* p.342 */ perpendicular to the motion makes a body move in a circle with constant speed. The force and the acceleration of the body are directed toward the center of the circle, and the velocity vector is tangent to the circle at every point. The position vector drawn from the center of the circle is of constant length and equal to the radius of the circle (Fig. 20-8).

// FIG 20-8: 线条示意图（圆周运动 (a)(b)(c)(d) 四幅：位置矢量 R、速度矢量 v、加速度矢量 a、ΔvΔt、aΔt 等标注），印刷页 p.342 左栏；图题全文：20-8 (a) The path of a body moving in a circle at constant speed. Its position vector R rotates uniformly. During a complete period T, the body moves around the circle a distance vT = 2πR. (b) The changing velocity vector of the body. v rotates at the same speed as R, but at an angle of 90° to it. In a short time interval Δt, the velocity changes an amount aΔt. In one revolution, the tip of v moves once around the circle so aT = 2πv. Part (c) shows the changing acceleration vector, which is always perpendicular to the velocity. Part (d) again shows the circular path of the body. Here we have drawn the acceleration vectors in the same direction as in (c), but with their tails on the body. The acceleration vector always points from the body toward the center of the circle in which it moves.
// 图来源：CeTZ 矢量重绘（扫描 p.342）
#fig("20-8", fig-20-8())[(a) The path of a body moving in a circle at constant speed. Its position vector $arrow(bold(R))$ rotates uniformly. During a complete period $T$, the body moves around the circle a distance $v T = 2 pi R$. (b) The changing velocity vector of the body. $arrow(bold(v))$ rotates at the same speed as $arrow(bold(R))$, but at an angle of $90 degree$ to it. In a short time interval $Delta t$, the velocity changes an amount $a Delta t$. In one revolution, the tip of $arrow(bold(v))$ moves once around the circle so $a T = 2 pi v$. Part (c) shows the changing acceleration vector, which is always perpendicular to the velocity. Part (d) again shows the circular path of the body. Here we have drawn the acceleration vectors in the same direction as in (c), but with their tails on the body. The acceleration vector always points from the body toward the center of the circle in which it moves.]

We shall now obtain two useful mathematical formulas for the acceleration in this circular motion. Since the motion occurs with constant speed v, and the body goes around the circumference $2 pi R$ of the circle in the time T,

$ v = (2 pi R)/T. $

The time T is called the period of the motion. In the same time T the direction of motion has also turned completely around and now points the way it did originally. The direction of motion rotates around steadily, always staying perpendicular to the radius, but the speed does not change. Consequently the velocity vector just turns steadily, with the same period T. (See Fig. 20-8.)

In Fig. 20-8(b) we see (as we already noted in Chapter 6) that the velocity is carried around by an acceleration perpendicular to it—just as the radius vector is carried around by a velocity perpendicular to it. The tip of the velocity vector therefore goes around a circle of radius v and circumference $2 pi v$ in the time T; and the magnitude of the acceleration which produces this change is

$ a = (2 pi v)/T. $

By combining the last two equations, we can eliminate either T or v, expressing the acceleration alternatively as

$ a = v^2/R $

or as

$ a = (4 pi^2 R)/T^2. $

These expressions will be valuable in studying satellite motion, the planetary system, and atomic physics.

The acceleration vector is perpendicular to/* p.343 */ the velocity vector; and the velocity vector is perpendicular to the position vector $arrow(bold(R))$. The two right angles add up to $180 degree$. Therefore, the direction of the acceleration vector is opposite to that of $arrow(bold(R))$. (See Fig. 20-8.) Using this information about the direction of $arrow(bold(a))$ and the last formula for its magnitude, we can write the vector relation

$ arrow(bold(a)) = - (4 pi^2 arrow(bold(R)))/(T^2). $

If we imagine $arrow(bold(a))$ with its tail on the body, we shall see that it points from the body toward the center of the curve around which the body moves. For this reason the acceleration is called _centripetal_ (_center-seeking_) _acceleration._

// FIG 20-9: 照片（测量向心力的装置：Dry Ice puck 静置于水平玻璃桌面，中心轴承与弹簧环，刻度带），印刷页 p.343 顶部跨栏；原书照片说明无编号前缀，正文 "Figure 20-9 shows an apparatus designed to do this with a Dry Ice puck." 指明为 Fig. 20-9；图题全文：An arrangement for measuring the centripetal force acting on a body moving in a circular path. The puck is at rest; no force is acting; the loop on the puck is not extended.
// 图来源：扫描裁剪 p.343（灰度 PNG）
#fig("20-9", image("/books/pssc-physics-2e/figures/fig20-9.png", width: 100%))[An arrangement for measuring the centripetal force acting on a body moving in a circular path. The puck is at rest; no force is acting; the loop on the puck is not extended.]

Now let's go back to the force that produces this acceleration. Newton's law $arrow(bold(F)) = m arrow(bold(a))$ tells us how the force and acceleration are related. Therefore, with our mathematical expression for the acceleration in terms of the radius R of the motion and its period T, we can relate the force to the circular motion it produces. The result is

$ arrow(bold(F)) = m arrow(bold(a)) = - (m 4 pi^2 arrow(bold(R)))/(T^2). $

The magnitude of the force can also be related to the speed v and radius R as

$ F = (m v^2)/R. $

Remember that the direction of $arrow(bold(F))$ is inward, toward the center of the circle, and the force is called _centripetal_ force. The last equation actually holds for any path where F is the perpendicular deflecting force and R the radius of curvature (the radius of a circle which just fits the actual path near the point in question).

We can check our equations experimentally. Figure 20-9 shows an apparatus designed to do this with a Dry Ice puck. The puck rests on a horizontal glass table. One end of the string is attached to a bearing at the center of the table, and the other end is connected to a spring loop fastened to the puck.

In the experiment the puck was given just the right push to make it move around a circle. Figure 20-10 is a stroboscopic flash photograph of the motion. The light flashed 2.4 times a second and was stopped before one complete revolution was registered. The spacing between successive pictures of the puck shows that the/* p.344 */ speed was essentially constant. The loop on the puck is stretched as you see by comparing it with Fig. 20-9. The stretch stays the same throughout the motion, and from it we can find the force which makes the puck run around in a circle.

The measured extension of the loop tells us the force is 2.4 newtons. The time taken to move through 10 intervals from the first position to the last is 10 intervals $times 1/2.4$ sec/interval.

In this time the puck moved through a measured angle of $286 degree$. Therefore the time T for one complete revolution is $10 times 1/2.4 times (360 degree)/(286 degree) = 5.2$ sec. The radius was 0.44 meter, and the mass of the puck and loop was 3.9 kg. Using these values in our expression for the magnitude of the centripetal force F which should make the puck go around the circle, we get

$ F = (m 4 pi^2 R)/(T^2) = ((3.9 thin "kg") 4 pi^2 (.44 thin "m"))/(5.2 thin "sec")^2 = 2.5 thin "nt". $

// FIG 20-10: 频闪照片（puck 沿圆周匀速运动，多处位置弹簧环等量伸长，左侧刻度尺），印刷页 p.344 下部跨栏；图题全文：20-10 A puck moving in a circle at uniform speed. Note that the loop is extended the same amount at each position, indicating that a constant force is acting.
// 图来源：扫描裁剪 p.344（灰度 PNG）
#fig("20-10", image("/books/pssc-physics-2e/figures/fig20-10.png", width: 100%))[A puck moving in a circle at uniform speed. Note that the loop is extended the same amount at each position, indicating that a constant force is acting.]

We see that this experiment confirms our expression for the centripetal force to within the accuracy of our measurements.

Suppose the string breaks. The puck no longer moves in a circle, since the centripetal force has been removed. Since no external force now acts on the puck, _it moves in a straight line at constant speed._ This motion is shown in Fig. 20-11, where the string was burned through/* p.345 */ by a gas torch. Notice that after the string breaks, the puck moves along a tangent to the original circle; it does not move out along a radius.

// FIG 20-11: 频闪照片（puck 先沿圆周运动，绳被火把烧断后沿切线直线离去，左侧刻度尺），印刷页 p.345 下部跨栏；图题全文：20-11 A puck in circular motion photographed at a flash rate of 2.4 per second. When the puck reached the top of the photograph, the string attached to it was burned with a torch. The puck continued to move in a straight line with the velocity it had when the string broke.
// 图来源：扫描裁剪 p.345（灰度 PNG）
#fig("20-11", image("/books/pssc-physics-2e/figures/fig20-11.png", width: 100%))[A puck in circular motion photographed at a flash rate of 2.4 per second. When the puck reached the top of the photograph, the string attached to it was burned with a torch. The puck continued to move in a straight line with the velocity it had when the string broke.]

== Earth Satellites

Only for distances small compared with the earth's radius is the weight of a body constant in direction and magnitude. When we throw a projectile as fast as is now possible with rockets, it may travel so far that we can no longer neglect the change in direction of the force of gravity. Because the earth is almost spherical, we conclude that the force of gravity always points toward its center. If we look from outer space, we see that the direction of the force is completely different for different points around the earth (Fig. 20-1).

If a projectile is launched horizontally with the right initial velocity it will move at constant speed in a circular orbit around the earth. However, since it is very difficult to project an object in exactly the right direction, and with just the right speed, artificial satellites actually follow elliptical orbits (see next chapter). We shall analyze only the special case of circular motion of a satellite, since it is relatively simple mathematically.

The earth satellites which have been successfully launched are multistage rockets. The last/* p.346 */ stage is fired almost horizontally at high altitude where air resistance is small. There is no essential difference in the dynamical behavior of a man-made satellite and one found in nature, such as the moon. But the radii of their orbits are different, and, as a result, their periods of revolution (that is, the times for one trip around the earth) are different.

Let us compute the period of revolution of a satellite moving around the earth. For motion in a circle the magnitude of the acceleration is $a = v^2/R$, and since the centripetal force is the gravitational attraction of the earth, the magnitude of this acceleration must be equal to $g$, the gravitational field strength. Hence the speed of the satellite is given by

$ v^2/R = g quad "or" quad v^2 = g R, $

// FIG 20-12: 版画（牛顿 "System of the World" 图：地球与同心圆轨道，山顶 V，轨迹终点 D、E、F、G，字母 A、B、C），印刷页 p.346 左栏下部；图题全文：20-12 A drawing from Newton's "System of the World" (attached to later editions of the "Principia"), showing the paths that a body would follow if projected with various speeds from a high mountain. As you can see, Newton was aware that a body would go into an orbit around the earth if its speed was great enough. The orbits from V ending at D, E, F, and G are for projectiles thrown with higher and higher horizontal velocities. Newton recognized that air resistance would prevent the motion of satellites close to the earth from following his ideal paths or from continuing for a long time. He pointed out that satellites could move permanently in the outer orbits.
// 图来源：扫描裁剪 p.346（灰度 PNG）
#fig("20-12", image("/books/pssc-physics-2e/figures/fig20-12.png", width: 100%))[A drawing from Newton's "System of the World" (attached to later editions of the "Principia"), showing the paths that a body would follow if projected with various speeds from a high mountain. As you can see, Newton was aware that a body would go into an orbit around the earth if its speed was great enough. The orbits from V ending at D, E, F, and G are for projectiles thrown with higher and higher horizontal velocities. Newton recognized that air resistance would prevent the motion of satellites close to the earth from following his ideal paths or from continuing for a long time. He pointed out that satellites could move permanently in the outer orbits.]

where R is the radius of the circle and g is the value of the acceleration of gravity where the satellite is. Suppose the satellite is 400 km above the earth. Then R = radius of earth + 400 km = $6.8 times 10^6$ meters; and g is about 8.6 m/sec² out there. Therefore

$ v^2 = g R = 8.6 times 6.8 times 10^6 "m"^2/"sec"^2, $

$ "and" quad v = 7.6 times 10^3 "m/sec". $

This is a speed of about 5 mi/sec or 18,000 miles per hour.

To get the period T, we note that the circumference of the circle ($2 pi R$) is the distance covered in one revolution at constant speed v. Therefore

$ 2 pi R = v T quad "or" quad T = (2 pi R)/v. $

We can estimate the period of the satellite by substituting $R = 6.8 times 10^6$ m and the value $v = 7.6 times 10^3$ m/sec that we have just computed. The result is

$ T = 2 pi (6.8 times 10^6)/(7.6 times 10^3) = 5.6 times 10^3 "sec" = 93 "min". $

The calculations we have made for the period and velocity of an artificial satellite were needed to put the first artificial satellite in orbit. Newton suggested the possibility of launching a satellite by firing a projectile from a high mountain with a velocity of about 5 miles per second, and drew the diagram of Fig. 20-12 to explain his proposal. It is one of the triumphs of the development of the dynamics of Galileo, Newton, and others that it was possible to discuss such projects with confidence in their ultimate possibility.

Why, then, was the first artificial satellite not placed in orbit in the seventeenth century? You can guess the answer. There were no guns or rockets powerful enough. Man's understanding of broad scientific laws often runs ahead of technology. The detailed application of scientific knowledge requires much time and labor.

Sometimes it is the other way round—technology runs ahead of science. Now that our technology has enabled us to establish artificial satellites, we shall gain new observations of the universe. Some of these observations have previously been denied us by the curtain of the earth's atmosphere. The new data will give us/* p.347 */ new knowledge of cosmic rays and of the density of matter in interplanetary space, and will help shape our ideas of the universe. In the long run, basic knowledge and technological applications go hand in hand—one helps the other.

== The Moon's Motion

The moon is an earth satellite. We can compute its centripetal acceleration from the following observations. The period of the moon's motion is 27.3 days, or $2.3 times 10^6$ sec; and the distance from the earth to the moon is about $3.8 times 10^8$ meters (about 240,000 miles). The magnitude of the moon's acceleration toward the earth is

$ a = (4 pi^2 R)/(T^2) = (4 times pi^2 times 3.8 times 10^8 "m")/(2.3 times 10^6 "sec")^2 = 2.7 times 10^(-3) "m/sec"^2. $

This acceleration is much smaller than the acceleration of a satellite near the earth's surface. Comparing it with g = 9.8 m/sec², we see that the gravitational attraction has fallen off by a factor of about $2.7 times 10^(-4)$. This evidence of the weakening of gravitational attraction as the separation increases was one of the things that led Newton to his law of gravitation, as we shall see in the next chapter.

== Simple Harmonic Motion

When we stretch a spring, it pulls back with a force proportional to the stretch. Also, when we compress a spring, it pushes against us with a force proportional to the compression (Fig. 20-13). If we attach a mass to a stretched spring and let go, it will oscillate to and fro owing to the force of the spring. For small stretch or compression (as long as we remain in the linear part of the graph), this force can be described by

$ arrow(bold(F)) = -k arrow(bold(x)). $

// FIG 20-13: 坐标图（弹簧力-形变曲线，纵轴 force，左侧 compression、右侧 stretch，实线曲线与两端虚线切线），印刷页 p.347 右栏中部；图题全文：20-13 The force exerted by a spring as a function of its stretch, or of its compression. When the distortion of the spring is not too great, the force is directly proportional to the distortion. The curve in this region can be approximated by a straight line, the ends of which are shown dashed.
// 图来源：CeTZ 矢量重绘（扫描 p.347）
#fig("20-13", fig-20-13())[The force exerted by a spring as a function of its stretch, or of its compression. When the distortion of the spring is not too great, the force is directly proportional to the distortion. The curve in this region can be approximated by a straight line, the ends of which are shown dashed.]

// FIG 20-14: 线条示意图（弹簧振子与圆形转盘对照：水平弹簧两端固定、中间质量块；上方同心圆转盘，标注 V-8cm 等，虚线对应），印刷页 p.347 下部跨栏；图题全文：20-14 The to-and-fro motion of a mass on a spring can be matched by one component of the motion of a mass on a circular turntable. We must choose an appropriate radius for the turntable and turn it at the right speed.
// 图来源：CeTZ 矢量重绘（扫描 p.347）
#fig("20-14", fig-20-14())[The to-and-fro motion of a mass on a spring can be matched by one component of the motion of a mass on a circular turntable. We must choose an appropriate radius for the turntable and turn it at the right speed.]

// p.348
Here $k$ is a positive constant, and $arrow(bold(x))$ is the displacement of the mass from the position of no distortion of the spring (chosen positive for stretch, negative for compression). The minus sign in the equation indicates that $arrow(bold(F))$ is in the opposite direction from $arrow(bold(x))$; thus it is a restoring force which pulls the system back toward its equilibrium position.

Linear restoring forces such as these always lead to similar to-and-fro motions, called _simple harmonic motion._ Let us examine this motion in some detail. If we were to use Newton's law directly to predict the motion, we would be confronted with a mathematically complicated problem; but the motion can be derived from circular motion, as we shall now show. Circular motion in a plane looks just like the simple harmonic to-and-fro motion if we examine it from the edge of the plane. To get an idea of the motion, move your thumb steadily around a horizontal circle level with your eye. The straight-line motion you see is simple harmonic motion, as we can tell by matching such a motion with the motion of a mass on a spring (Fig. 20-14).

To study this motion, we once again return to the fundamental property of vectors which allows us to represent any motion in a plane as the combination of two independent motions in fixed directions at right angles to each other. We shall describe circular motion at constant speed in terms of these rectangular components. We shall then examine one of these components in detail and also find the force associated with the motion described by that component.

Figure 20-15 shows a circle around which a body of mass $m$ is moving with constant speed; let us examine the horizontal component of this motion. In Fig. 20-16 we have drawn a right triangle with the position vector $arrow(bold(R))$ and its vector component $arrow(bold(x))$ in the horizontal direction. We have also drawn the similar right triangle with the centripetal force $arrow(bold(F))$ and its vector component $arrow(bold(F))_x$. From these similar triangles we see that the magnitudes of $arrow(bold(F))_x$ and $arrow(bold(x))$ are in the same ratio as those of $arrow(bold(F))$ and $arrow(bold(R))$ and that $arrow(bold(F))_x$ and $arrow(bold(x))$ point in opposite directions.

// FIG 20-15: 坐标图（圆周运动：y-axis／x-axis、圆、位置矢量 R⃗、水平矢量分量 x⃗、圆周上质点 m），印刷页 p.348 右栏中部；图题全文：20-15 A mass m is moving around a circle at constant speed. This motion can be thought of as consisting of two components at right angles—a horizontal and a vertical component. We shall look closely at the horizontal x component.
// 图来源：CeTZ 矢量重绘（扫描 p.348）
#fig("20-15", fig-20-15())[A mass $m$ is moving around a circle at constant speed. This motion can be thought of as consisting of two components at right angles—a horizontal and a vertical component. We shall look closely at the horizontal x component.]

// FIG 20-16: 线条图（两个相似直角三角形：R⃗ 与其水平分量 x⃗；F⃗ = −(m4π²/T²)R⃗ 与其水平分量 F⃗_x），印刷页 p.348 右栏下部；图题全文：20-16 A right triangle is formed by the position vector R⃗ and its horizontal vector component x⃗. The centripetal force F⃗ and its horizontal component F⃗_x form another right triangle. The triangles are similar because the angle between R⃗ and x⃗ is equal to the angle between F⃗ and F⃗_x (since R⃗ is parallel to F⃗, and x⃗ is parallel to F⃗_x).
// 图来源：CeTZ 矢量重绘（扫描 p.348）
#fig("20-16", fig-20-16())[A right triangle is formed by the position vector $arrow(bold(R))$ and its horizontal vector component $arrow(bold(x))$. The centripetal force $arrow(bold(F))$ and its horizontal component $arrow(bold(F))_x$ form another right triangle. The triangles are similar because the angle between $arrow(bold(R))$ and $arrow(bold(x))$ is equal to the angle between $arrow(bold(F))$ and $arrow(bold(F))_x$ (since $arrow(bold(R))$ is parallel to $arrow(bold(F))$, and $arrow(bold(x))$ is parallel to $arrow(bold(F))_x$).]

Since $arrow(bold(F)) = - (m 4 pi^2 arrow(bold(R)))/(T^2)$ (see Section 20-5), the relation between $arrow(bold(x))$ and $arrow(bold(F))_x$ is therefore

$ arrow(bold(F))_x = - (m 4 pi^2)/(T^2) arrow(bold(x)). $

(This equation is simply the $x$ component of the equation $arrow(bold(F)) = - (m 4 pi^2 arrow(bold(R)))/(T^2)$.)

Since the mass $m$ and the period $T$ are constant for any particular motion, $(m 4 pi^2)/(T^2)$ is a constant, and the equation can be more simply written

$ arrow(bold(F))_x = -k arrow(bold(x)), $

where the factor $k = m 4 pi^2 / T^2$ is the constant of proportionality between $arrow(bold(F))_x$ and $arrow(bold(x))$. This shows that the force $arrow(bold(F))_x = -k arrow(bold(x))$ is the force that/* p.349 */ produces the to-and-fro motion of $arrow(bold(x))$. Because the motion along the $x$ axis depends only on the force along the $x$ direction, any such force produces a motion exactly like the motion of point $N$ at the end of $arrow(bold(x))$ in Fig. 20-17 when the point $P$ in the figure goes steadily around the circle.

// FIG 20-17: 坐标图（圆、x／y 轴、圆周上点 P、x 轴上点 N、位置矢量 R⃗、水平分量 x⃗），印刷页 p.349 左栏中部；图题全文：20-17 The mass at N was originally displaced from the origin by a distance R along the x axis. If it is acted on by a force such that F⃗ = −kx⃗, then it will move back and forth along the x axis; its motion will be the same as the x component of the motion of a point P moving uniformly in a circle of radius R.
// 图来源：CeTZ 矢量重绘（扫描 p.349）
#fig("20-17", fig-20-17())[The mass at $N$ was originally displaced from the origin by a distance $R$ along the $x$ axis. If it is acted on by a force such that $arrow(bold(F)) = -k arrow(bold(x))$, then it will move back and forth along the $x$ axis; its motion will be the same as the x component of the motion of a point $P$ moving uniformly in a circle of radius $R$.]

// FIG 20-18: 线条图（单摆：vertical 虚线、绳长 l、摆球 m、equilibrium position 虚线弧），印刷页 p.349 左栏下部；图题全文：20-18 A simple pendulum: a mass m on a string of length l moves along the arc of a circle.
// 图来源：CeTZ 矢量重绘（扫描 p.349）
#fig("20-18", fig-20-18())[A simple pendulum: a mass $m$ on a string of length $l$ moves along the arc of a circle.]

We have now linked up the $x$ component of circular motion with the motion of any mass $m$ when acted on by a restoring force $arrow(bold(F)) = -k arrow(bold(x))$ no matter what provides the force, and this link enables us to calculate the period. If we have a mass $m$ moving under a force $arrow(bold(F)) = -k arrow(bold(x))$, we can always imagine a suitable circular motion that will match the motion of $m$. The period of the actual motion of $m$ is the same as that of this matching circular motion.

We can use our earlier discussion to find the relation between the force constant $k$ in $arrow(bold(F)) = -k arrow(bold(x))$ and the period in which the mass moves to and fro. The period depends only on the mass $m$ and on the force constant $k$. By rearranging $k = (m 4 pi^2)/(T^2)$, we find

$ T = 2 pi sqrt(m/k). $

This expression is reasonable. If the restoring force increases rapidly with distance (that is, if $k$ is large), the mass is pushed back and forth rapidly: $T$ becomes small. On the other hand, if the mass is large it responds more sluggishly to the force; and so the period is greater the larger the mass. One result of our reasoning may seem astonishing: the period does _not_ depend on the amplitude $R$ of the motion. This is a result you can easily check experimentally. Try it.

A simple pendulum is just a body of mass $m$ on the end of a string of length $l$. (Fig. 20-18.) We shall describe the displacement of the mass from its equilibrium position by the vector $arrow(bold(s))$. The vector component of $arrow(bold(s))$ in the horizontal direction is $arrow(bold(d))$ (Fig. 20-19); this measures the horizontal displacement of $m$ from equilibrium.

The motion of the mass $m$ is very nearly simple harmonic motion. To show this, we must show that there is a linear restoring force, a force which is proportional to the negative of the displacement. As we see in Fig. 20-20, the weight of the body $m arrow(bold(g))$ can be broken into rectangular components. One component, shown dotted in the figure, is taken along the string and simply keeps the string pulled tight; the other component is perpendicular to the string, points along the circular path, and shoves the mass back toward the equilibrium position. From the similar triangles of Fig. 20-20, the magnitude $F_s$ of this last component is given as

// p.350
// FIG 20-19: 线条图（单摆小位移：vertical 虚线、绳长 l、实际位移 s⃗、水平分量 d⃗、摆球 m、equilibrium position），印刷页 p.350 左栏上部；图题全文：20-19 When the mass is displaced only a little way from its equilibrium position, there is very little difference between the actual displacement s⃗ and the horizontal component of the displacement d⃗. Imagine that the displacement is much smaller than it is shown here, compared with the length of the string.
// 图来源：CeTZ 矢量重绘（扫描 p.350）
#fig("20-19", fig-20-19())[When the mass is displaced only a little way from its equilibrium position, there is very little difference between the actual displacement $arrow(bold(s))$ and the horizontal component of the displacement $arrow(bold(d))$. Imagine that the displacement is much smaller than it is shown here, compared with the length of the string.]

// FIG 20-20: 线条图（左右两个直角三角形：左为重力 m g⃗ 分解为沿绳虚线分量与垂直绳的 F⃗_s，右为绳长 l、水平位移 d、vertical 虚线），印刷页 p.350 左栏下部；图题全文：20-20 In the left-hand triangle the weight mg⃗ has been broken into components along the string (dashed line) and perpendicular to the string (F⃗_s). The other triangle shows the string of length l, the horizontal displacement d of the mass from the vertical, and the vertical center line. The two right triangles are similar, since F⃗_s is perpendicular to l and mg⃗ is perpendicular to d.
// 图来源：CeTZ 矢量重绘（扫描 p.350）
#fig("20-20", fig-20-20())[In the left-hand triangle the weight $m arrow(bold(g))$ has been broken into components along the string (dashed line) and perpendicular to the string ($arrow(bold(F))_s$). The other triangle shows the string of length $l$, the horizontal displacement $d$ of the mass from the vertical, and the vertical center line. The two right triangles are similar, since $arrow(bold(F))_s$ is perpendicular to $l$ and $m arrow(bold(g))$ is perpendicular to $d$.]

$ (F_s)/(m g) = d/l quad "or" quad F_s = (m g)/l d. $

Now, as long as $d$ and $s$ are small compared with $l$, there is very little difference between the lengths of $d$ and $s$. Thus, we can write

$ F_s = (m g)/l s. $

Also, the direction of $arrow(bold(s))$ is very nearly perpendicular to the string if $s$ is small, or is very nearly parallel to $arrow(bold(F))_s$ but in the opposite direction. Therefore $arrow(bold(F))_s = - (m g)/l arrow(bold(s))$ and we do have a linear restoring force of the form $arrow(bold(F))_s = -k arrow(bold(s))$ necessary to give simple harmonic motion. From the proportionality constant, $k = (m g)/l$, we can find the period of the pendulum. We substitute this expression for $k$ into the equation for the period,

$ T = 2 pi sqrt(m/k), quad "and find" quad T = 2 pi sqrt(l/g). $

The period depends only on the length of the pendulum and the gravitational field strength. As always when the force is basically gravitational, the mass does not matter. The amplitude or size of the swing also does not matter as long as it is so small that $d$ and $s$ are closely the same. A pendulum of accurately known length and a good independent clock like the rotating earth can thus be used to measure $g$ accurately.

== Experimental Frames of Reference

Turn around. Apparently the room rotates the other way. The corner of the room goes around a circle; so does a marble on the table. But no force $(m v^2)/r$ on the marble is required to accelerate the marble while it moves in its apparently circular path. Under the action of no net force the marble is simply at rest when we describe it with respect to the room, but it appears to be accelerating when you describe its motion with respect to yourself.

Suppose you are in a car that is accelerating in a straight line. You look out and see a ball flying through the air. It appears to curve violently in the horizontal plane, although you realize that it moves on a straight path over the ground.

// p.351
If you describe the motion of the ball with respect to the car, the ball undergoes an acceleration which does not correspond to any sensible forces.

In Part I frames of reference were discussed in connection with the description of motion—that is, in connection with kinematics. The essential point made there is that any frame of reference can be used to describe a motion truly. So the sensible thing to do is to use the frame of reference that provides the _simplest_ description. In other words, we have complete freedom of choice and use this freedom to make life as easy as possible.

But how about dynamics? Have we the same freedom? It is sad but true that here we no longer can use every reference frame and keep Newton's law of motion. Newton's law of motion is _not_ correct in all frames of reference. To give a dynamical description in some frames requires more complicated laws. How then do we select reference frames in which Newton's law of motion is correct? The answer is: from experimental observations. Remember how we were led to Galileo's principle of inertia and to the statement of Newton's law of motion; and remember that any conclusion which is drawn from experimental observation is true only within the accuracy of the measurements. Since we arrived at Newton's law of motion from laboratory experiments on the earth, we know that a frame of reference rigidly attached to the earth is a good one—at least within the accuracy of our measurements. On the other hand, an accelerating car is not a frame of reference in which Newton's laws hold.

== Fictitious Forces in Accelerated Frames

We are all aware of the strange forces which appear when motion is observed in some frames of reference. If we ride in a closed car at constant speed on a straight, smooth road, no forces act on us except those which act when we sit in a chair at rest. But when you drive around a curve, especially at high speed, you are conscious of a force: the door of the car pushes on your body. If you think of this experience in the frame of reference of the car, it appears to be a cause for concern. A force acts on you, but you do not move. You are likely to say that another force pushes you against the door and holds you there. This new centrifugal force acting away from the center of the curve just balances the force exerted by the door. In this way you may explain why you don't move with respect to the car. But here is a real dilemma: how can a change in the motion of a reference system (the car) actually create new forces? Is this centrifugal force real?

To answer these questions we start by looking at a simple experiment. We take a Dry Ice puck, for example, hold it at rest on a flat, frictionless surface, and let it go. What happens? Exactly nothing. The puck stays at rest, and we conclude from this observation that no net force acts on it. In particular, no horizontal force acts on the ice puck.

Now we perform the same experiment on a frictionless table located on a large, rotating merry-go-round. Our whole laboratory rotates uniformly with respect to the earth. Now what do we observe when we let the puck go? The puck does _not_ stay at rest but moves _relative to us_—that is, relative to the merry-go-round—in a curve of the sort seen in Fig. 20-21. It is called an involute. Now we are really in trouble! Here our observations show that, in the absence of forces, a body moves in an involute, not in a straight line with constant speed. What a contradiction of Galileo's principle of inertia! How can we properly reconcile our observations with Galileo's law? We might say: we are mistaken to think that no force acts on the puck; such a motion shows that there _is_ a complicated force.

// FIG 20-21: 线条图／灰色底照片（一条 involute 渐开线曲线），印刷页 p.351 右栏上部；图题全文：20-21 If we release a puck on a frictionless table when we are in a room on a large merry-go-round, it seems to move on a curved path. Such a path is called an involute.
// 图来源：扫描裁剪 p.351（灰度 PNG）
#fig("20-21", image("/books/pssc-physics-2e/figures/fig20-21.png", width: 100%))[If we release a puck on a frictionless table when we are in a room on a large merry-go-round, it seems to move on a curved path. Such a path is called an involute.]

// p.352
But what exerts this force? Nothing of which we are aware. So we are right back in the quandary from which we started.

Now look at the whole situation from the standpoint of an observer on the ground. He sees us moving in a circle with constant speed. We are holding an ice puck which moves in the circle with us. When we let go of the puck, it moves in a straight line, tangent to the circle, at constant speed, as Galileo's principle says it must. The man on the ground understands our dilemma and points out to us that our troubles have come, not from a breakdown of the laws of dynamics, but from the fact that we made our observations in a rotating system of reference. This rotating system is an accelerated system, and we can solve all our problems by allowing for the motion of our rotating reference system.

Now we know the cause of our trouble. The apparent violation of Galileo's principle and Newton's law of motion is due to the _acceleration_ of the rotating frame of reference relative to the ground.

Thus if the observer on the merry-go-round holds the puck at rest relative to him, he finds that he must pull on it with a force which is constant in magnitude and directed inward toward a fixed point. He reasons that, since the puck is at rest (relative to him) there must be an equal and opposite force acting outward _on the puck._ This somewhat mysterious force he calls _centrifugal_ force. On the other hand, the observer on the ground sees that the puck is accelerated toward the center of the merry-go-round and that the rotating observer is applying the needed _centripetal_ force. The observer on the ground has no need for the centrifugal force.

Now what about the force that we actually feel when we sit in a car going around a corner? This is the force from the door on us. This force is real enough; but it may be mysterious when we forget that we are moving around a curve. In the reference system of the earth everything is clear. The door of the car must exert a real _centripetal_ force on us to cause us to go around the corner instead of straight ahead. In this example the motion in the frame of reference where Newton's law holds is accelerated, and the forces producing the acceleration are real. The car, including the door and us, will not turn the corner unless it is pushed sideways by the road. The _centrifugal_ force, on the other hand, _is not_ real. If it were, the net force would be zero, and we would not go around the curve. The centrifugal force is a fiction, something we invent to make it appear that Newton's law of motion applies in the frame of reference of the car.

We see that centrifugal force is really not a force in the sense of a push or a pull exerted by one object on another; rather it is a fictitious or "phony" force that we introduce to correct for the acceleration of our rotating frame of reference.

Centrifugal force is a term which is widely used and poorly understood. If we use it at all, we must remember that it is a device used to make corrections for the dynamical description of motions in a rotating frame of reference. In a frame in which Newton's description is valid, it simply _does not_ exist.

== Newton's Law and the Rotation of the Earth

Now we have raised another problem. We know that the earth spins about its axis once a day relative to the sun or to the fixed stars. Are we in a rotating frame of reference, or are the sun and the fixed stars themselves rotating about the earth? In other words, is Newton's law "really" valid when we use the earth as the reference frame, or is it more accurate in some other frame of reference with respect to which the earth turns? If Newton's law really applies to some frame of reference other than the earth, we should be able to find out by noticing that to explain the observed motions of bodies with respect to the earth we must introduce fictitious forces like centrifugal force. These fictitious forces must be small or they would long since have been apparent in our experiments. Also, we expect them to be small if they correspond to the daily rotation of the earth. To force a mass $m$ to go around daily at the equator requires a centripetal force (Section 20-5)

$ (4 pi^2 m R)/(T^2) = (3 times 10^(-2) "newton/kg") m $

or about $1/300$ of the force of gravity. An experiment to make sure that $1/3$ percent of $m g$ is used to produce this motion must be more precise/* p.353 */ than the experiments we performed in establishing Newton's law of motion.

The French physicist Foucault performed a famous experiment to demonstrate the fact that the earth rotates on its axis in a frame of reference where Newton's law holds. To perform this experiment we construct a pendulum by hanging a bob on a string, the top end of which is fastened to the ceiling. When set in motion, this pendulum will swing back and forth; and, if the amplitude of the motion is not too large, the bob will perform the simple harmonic motion which we have met in Section 20-8.

To start such a bob in motion we might, for example, pull the bob aside from its equilibrium position and release it from rest. It will then oscillate in very nearly straight-line motion. If we are in a proper frame of reference for Newton's law, the motion of the pendulum should continue indefinitely in the plane containing the line of oscillation and the point of suspension of the pendulum (see Fig. 20-18). There is no component of force perpendicular to this plane, nor has the pendulum bob an initial velocity component perpendicular to the plane. Therefore Newton's law of motion predicts that, if such a pendulum starts swinging in this plane, it will continue to swing in the same plane indefinitely. This is what will happen in an inertial frame of reference, one in which Newton's law is valid.

When we perform this experiment in the laboratory we find that a pendulum does pretty well; it seems to stay in the plane in which it started and obeys Newton's law of motion in fine shape. But if we wait long enough—hours instead of minutes—we find that slowly but inexorably the plane of the motion rotates relative to its initial orientation. In fact, if we performed this Foucault pendulum experiment at the North Pole we would find that in just 24 hours the plane in which the pendulum swings has rotated completely around through 360 degrees, as seen by us (Fig. 20-22). This provides the experimental evidence, obtained from an experiment done on the earth, that the earth is indeed in rotation and that frames of reference rigidly attached to it are rotating frames of reference. It also shows again how little we are likely to notice the effects of the earth's rotation in laboratory experiments. A pendulum with a period of one second oscillates about $10^5$ times in a day. If the frictional forces on such a pendulum were so small that it could really swing completely free in the inertial frame, the plane of oscillation would appear to us to rotate through an angle of about $10^(-3)$ degree in each swing at the North Pole.

These experiments show that the earth is indeed a rotating frame of reference in which Newton's law is not exactly valid. But for all except the most precise experiments we may ignore effects of the earth's rotation. If we want to be as accurate as possible, however, we must use Newton's law in the frame of reference of the fixed stars rather than in that provided by the earth.

// FIG 20-22: 线条图（北极上空的傅科摆，地球与摆动平面示意，箭头示地球自转），印刷页 p.353 右栏下部；图题全文：20-22 A Foucault pendulum at the North Pole. The pendulum swings in nearly straight-line motion while the earth rotates beneath it. To a man standing on the earth, the plane of the pendulum's motion would seem to rotate.
// 图来源：CeTZ 矢量重绘（扫描 p.353）
#fig("20-22", fig-20-22())[A Foucault pendulum at the North Pole. The pendulum swings in nearly straight-line motion while the earth rotates beneath it. To a man standing on the earth, the plane of the pendulum's motion would seem to rotate.]

// p.354
#sidebar[
  #block(sticky: true)[#align(center)[#text(size: 1.15em, weight: "bold")[FOR HOME, DESK, AND LAB]]]

  + #short-problem("20-1")[If the gravitational force on an object is 49.0 newtons where the gravitational field is 9.80 nt/kg, what is the object's mass? (Section 1.)]

  + #short-problem("20-1")[The gravitational field at the surface of the moon is one sixth of that at the surface of the earth. \
    #h(1em)\(a) How much would a 70-kg man weigh on the moon? On the earth? \
    #h(1em)\(b) What would be his mass on the earth? On the moon? (Section 1.)]

  + Which two locations would you pick from Table 1 to investigate the change in $g$ with altitude?

  + #short-problem("20-2")[What is the magnitude of the gravitational field of the earth at a point where the acceleration of gravity is 9.81 m/sec²? (Section 2.)]

  + If different objects had different ratios of their inertial and gravitational masses, would they all accelerate at the same rate in the gravitational field of the earth? Explain.

  + #short-problem("20-2")[In Fig. 20-2, how long would you make your scale in order to photograph the ball over 30 time intervals, if the ball started from rest at the beginning of the first interval? (Section 2.)]

  + What is the acceleration of a falling 0.2-kg ball if the gravitational field is 9.80 nt/kg and the air resistance acting on the ball is 0.5 nt?

  + A ball is thrown straight up with a velocity of 15 m/sec. \
    #h(1em)\(a) How fast will it be going after 1.2 sec? \
    #h(1em)\(b) How far above the ground will it be at that time? \
    #h(1em)\(c) How fast will it be going after 2.3 sec? \
    #h(1em)\(d) How far above the ground will it be at that time? \
    #h(1em)\(e) What is the ball's acceleration at the top of its rise?

  + A stone is dropped off a cliff of height $h$. At the same instant a ball is thrown straight up from the base of the cliff with initial velocity $v_i$. \
    #h(1em)\(a) Assuming the ball is thrown hard enough, at what time $t$ will stone and ball meet? \
    #h(1em)\(b) When they meet, is the ball still rising?

  + Two 0.5-kg Dry Ice pucks on a flat table are tied together by a string. \
    #h(1em)\(a) What is the total gravitational force on these pucks? \
    #h(1em)\(b) At what rate will they speed up if pulled across the table by a horizontal force equal to the gravitational force found in (a)? \
    #h(1em)\(c) If one puck remains on the table and the other hangs over the edge, what will be the acceleration of the pucks?

  + An object of mass $m$ is moving on a frictionless inclined plane that makes an angle of 30 degrees with the horizontal. \
    #h(1em)\(a) What is the net force on the object? \
    #h(1em)\(b) What is its acceleration down the plane?

  + A stone drops from the edge of a roof and is observed to pass by a window which is 2.0 meters high in 0.10 second. How far is the roof above the top of the window?

  + #short-problem("20-3")[How can you tell that the horizontal component of velocity of the ball projected horizontally in Fig. 20-4 is constant and its vertical component is not? (Section 3.)]

  + A baseball is thrown from center field to home plate. If the ball is in the air 3.00 seconds and we neglect air resistance, to what vertical height must it have risen?

  + Plot the trajectory of an object that is thrown into the air with an initial velocity of 10 m/sec at an angle of 45 degrees with the horizontal.

  + Show that the expression $v^2/R$ for centripetal acceleration has the units of acceleration.

  + #short-problem("20-5")[What is the centripetal force needed to keep a 3.0-kg object moving in a circle of 2.0 m radius at a speed of 4.0 m/sec? (Section 5.)]

  + #short-problem("20-5")[What is the effect on the speed and direction of motion of an object when a force acts on it in a direction perpendicular to its path? (Section 5.)]

  + #short-problem("20-5")[What is the velocity of the puck in Fig. 20-10 when it is at the bottom of the photograph? (Section 5.)]

  + #short-problem("20-5")[What is the acceleration of the puck in Fig. 20-10 when it is at the bottom of the photograph? (Section 5.)]

  + How fast must a plane fly in a loop-the-loop of radius 1.00 km if the pilot experiences no force from either the seat or the safety belt when he is at the top of the loop? In such circumstances the pilot is often said to be "weightless."

  + Some people speak of a pilot coming out of a power dive in a jet airplane as weighing several times his own weight. We sometimes say that the same pilot, falling free before opening his parachute, is weightless. \
    #h(1em)\(a) Do these statements make sense in the light of our definition of weight as the force of gravity on an object? \
    #h(1em)\(b) What is meant by "several times his own/* p.355 */ weight" and "weightless" above? Be prepared to discuss these questions in class.

  + A string 5.0 m long of diameter 2.0 mm just supports a hanging ball without breaking. \
    #h(1em)\(a) If the ball is set to swinging, the string will break. Why? \
    #h(1em)\(b) What diameter string of the same material should be used if the ball travels 7.0 m/sec at the bottom of its swing?

  + An electron (mass = $0.91 times 10^(-30)$ kg) under the action of a magnetic force moves in a circle of 2.0 cm radius at a speed of $3.0 times 10^6$ m/sec. At what speed will a proton (mass = $1.6 times 10^(-27)$ kg) move in a circle of the same radius if it is acted upon by the same force?

  + A body moving with a speed $v$ is acted upon by a force that always acts perpendicular to the motion of the body but increases steadily in magnitude. \
    #h(1em)\(a) Draw a sketch of the trajectory. \
    #h(1em)\(b) Does the speed of the object increase, decrease, or remain unchanged?

  + #short-problem("20-8")[How must the force on an object vary with the displacement if simple harmonic motion is to take place? (Section 8.)]

  + #short-problem("20-8")[At what points on the circle in Fig. 20-17 will $P$ have the same velocity as $N$? (Section 8.)]

  + #short-problem("20-8")[If the force constant of a spring is 8 newtons/meter, what suspended mass will give a period of 1 sec? (Section 8.)]

  + #short-problem("20-8")[What must be the length of a simple pendulum if it is to have a period of one second? (Section 8.)]

  + A block of mass $m$ rests on a horizontal platform. The platform is driven vertically in simple harmonic motion with an amplitude of 0.098 meter. When at the top of its path, the block just leaves the surface of the platform. (This means that at this point its acceleration is 9.8 m/sec² downward.) \
    #h(1em)\(a) What is the period of the simple harmonic motion? \
    #h(1em)\(b) When the block is at the bottom point of its path, what is its acceleration? \
    #h(1em)\(c) What is the force exerted by the platform on the block at this bottom point?

  + (a) What is the period of a pendulum consisting of a mass of 2.0 kg suspended on a light cord 2.4 meters long if $g$ = 9.8 newtons/kg? \
    #h(1em)\(b) Notice that we can use a pendulum to measure $g$. If the period of this pendulum is 3.0 sec, what is $g$?

  + A 2-kg ball is suspended from a spring. When disturbed in a vertical direction, the ball moves up and down in simple harmonic motion at a frequency of 4 cycles per second. \
    #h(1em)\(a) What is the period of the motion? \
    #h(1em)\(b) What is the upward force exerted on the ball by the spring when the ball is at the midpoint of its up-and-down path? \
    #h(1em)\(c) How much did the spring stretch when the ball was first attached to its end (before the oscillatory motion was started)?

  + A Dry Ice puck on a horizontal surface is attached to four identical springs as shown in Fig. 20-23. Points $A$ and $B$ are pinned when the puck is at rest in the midposition. The puck is displaced toward $A$ by an amount $d$ and then released. While it is oscillating between two springs with the amplitude $d$ and a period $T$, the pins $A$ and $B$ are removed as the puck passes through the midposition. This allows the puck to vibrate under the action of all four springs. \
    #h(1em)\(a) What is the relation of the force constant $k'$ of two identical springs in series compared with the force constant $k$ of one of the springs? \
    #h(1em)\(b) What is the new period of vibration? \
    #h(1em)\(c) Has the speed at the midposition been changed? \
    #h(1em)\(d) What is the new amplitude of the puck?

    // FIG 20-23: 线条图（水平面上冰块 puck 与四根相同弹簧，左右固定墙，销 A、B 与位移 d），印刷页 p.355 下部跨栏；图题全文：20-23 For Problem 33.
    // 图来源：CeTZ 矢量重绘（扫描 p.355）
    #fig("20-23", fig-20-23())[For Problem 33.]

// p.356
  + A ball is thrown vertically upward with a velocity of 24 meters/sec from a railroad flatcar moving horizontally with a velocity of 4 meters/sec. Describe the path of the ball as seen by an observer (a) on the flatcar, and (b) by the observer on the ground nearby.

  + While a bus is in motion along a level, straight road, we roll a marble from one side to the other across the floor of the bus. Its path is a straight line relative to the bus. Later we roll it again, and this time the path is a parabola which bends toward the front of the bus (concave toward the front of the bus). Describe the motion of the bus in each case. Be prepared to discuss in class.

  + For some experiments in relative motion, a smooth, level table, shown in Fig. 20-24, is centered on a platform which rotates uniformly at a rate of one revolution in 12 seconds. Two perpendicular lines are drawn through the center of the table, intersecting a circle of 1.20-meter radius at the points $A'$, $C'$, $B'$, and $D'$. Two men, $H'$ and $I'$, sit on the platform at opposite ends of the line $A'C'$. A third man, $J$, is above the table so that he can observe the motion of a Dry Ice puck in a stationary frame of reference. He has four marks on the floor, forming two perpendicular reference lines $A C$ and $B D$ through the center of the table. (In the diagram, $B$ is behind the table.)/* p.357 */ \
    #h(1em)\(a) $H'$ holds the puck in his hand at $A'$. What is its velocity in $J$'s frame of reference at the instant $A'$ crosses the line $A C$? \
    #h(1em)\(b) As $H'$ passes $A$ he gives the puck a sudden push so that it travels along line $A C$ with a speed of 0.40 m/sec. Construct a vector diagram to show the velocity that $H'$ gave the puck in $J$'s frame of reference. \
    #h(1em)\(c) Construct a diagram which shows the positions of the puck and of $A'$ at 1, 2, 3, 4, 5, and 6 seconds in $J$'s frame of reference. \
    #h(1em)\(d) Make use of the diagram constructed for (c) to construct a diagram which will show the motion of the puck on the table, as seen by $H'$ and $I'$. (Hint: Construct this moving-frame diagram on tracing paper which can be laid over the diagram of the fixed-frame motion. Plot the position of the puck for each $15 degree$ rotation of the moving frame. These points can be connected to give a picture of the motion in the moving frame.)

    // FIG 20-24: 线条图（旋转平台 ROTATING PLATFORM，上方观察者 J，平台桌旁两人 H′、I′，桌面圆轨迹标注 A′/B′/C′/D′，地面参考 A/C/B/D），印刷页 p.356 顶部跨栏；图题全文：20-24 For Problem 36.
    // 图来源：CeTZ 矢量重绘（扫描 p.356）
    #fig("20-24", fig-20-24())[For Problem 36.]

  + With the same situation as in Problem 36: \
    #h(1em)\(a) Suppose that $H'$ launches the puck as he passes $A$ so that $I'$ will catch the puck as he passes $D$. Construct a diagram which shows the motion of the puck in $J$'s frame of reference. What is the speed of the puck in this frame of reference? \
    #h(1em)\(b) Make use of the diagram constructed for (a) to construct a diagram which will show the motion of the puck on the table as seen by $H'$ and $I'$. \
    #h(1em)\(c) Construct a vector diagram to show the velocity that $H'$ gave the puck so that it could travel as in (a).

  + With the same situation as in Problem 36: \
    #h(1em)\(a) With what speed and in what direction can $H'$ launch the puck as he passes $A$ so that, as $J$ sees it, the puck remains at $A$? \
    #h(1em)\(b) What is the motion of the puck as seen by $H'$ and $I'$? \
    #h(1em)\(c) The puck has a mass of 0.50 kg. After $H'$ has let go of it, what force acts on it according to $J$? What force acts on it according to $H'$ and $I'$ to make it move as it does in their frame of reference?

  + #short-problem("20-11")[A long-range gun is located in the Northern Hemisphere. You wish to hit a point due north of it. In what direction should you aim the gun? (Section 11.)]
]

=== FURTHER READING

These suggestions are not exhaustive but are limited to works that have been found especially useful and at the same time generally available.

BONNER, FRANCIS T., and PHILLIPS, MELBA, _Principles of Physical Science._ Addison-Wesley, 1957. Combination of history and physics from Galileo to Newton. (Chapters 2 and 3)

COHEN, I. BERNARD, _The Birth of a New Physics._ Doubleday Anchor, 1960: Science Study Series. (Chapters 1, 2, 4, 5, and 7)

GAMOW, GEORGE, _Gravity._ Doubleday Anchor, 1962: Science Study Series. A very complete treatment of the subject. (Chapters 1, 2, 3, and 4)

HOLTON, G., and ROLLER, D. H. D., _Foundations of Modern Physical Science._ Addison-Wesley, 1958. Projectile motion, circular and simple harmonic motion are described at length. (Chapters 3 and 5)
