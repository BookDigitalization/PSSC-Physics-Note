= Potential Energy
#import "/common/series.typ": *

// 本章脚注原书用 * 编号（同 ch21/ch23 的处理）。
#set footnote(numbering: "*")

// p.422
IN THE LAST chapter we focused our attention on the transfer of kinetic energy from one moving body to another. We found that for completed collisions within an isolated system the loss of kinetic energy of one body must equal the gain of kinetic energy of the other _as long as the force of interaction depends solely on their separation_. Then with the help of the law of conservation of momentum we were able to calculate the final velocities of two bodies colliding head on in terms of their masses and their velocities prior to the interaction.

In this application, the law of the conservation of momentum, $-Delta arrow(bold(p))_1 = Delta arrow(bold(p))_2$, and the law of conservation of kinetic energy, $-Delta E_(K 1) = Delta E_(K 2)$, seem strikingly similar; but there is an important difference. The changes in momentum are equal and opposite in any time interval, and the momentum is therefore conserved instant by instant throughout the interaction. On the other hand, even in elastic collisions the total kinetic energy is not the same at all stages of the interaction. Only at the end of the interaction does it return to its initial value. During the collision, the total kinetic energy first decreases and then increases. At intermediate stages some of the kinetic energy has disappeared.

What happens to this lost kinetic energy? Because it all comes back, it must be stored somehow in the interacting system. We call this stored energy the _potential energy_ of the system.

== The Spring Bumper

Here is a simple example of energy being stored. Consider a mass $m$ sliding with constant velocity on a horizontal frictionless table (Fig. 24-1). The mass collides with a spring bumper attached to a large body so massive that it hardly moves. When the moving mass hits the spring, the spring is compressed. It exerts a force back on the moving mass, slowing it down. The kinetic energy of the moving body decreases until the speed is zero. At this point the kinetic energy of the moving body has disappeared, and the spring is compressed a maximum amount. All the energy is stored as potential energy. After that the mass picks up speed in/* p.423 */ the opposite direction. Finally it leaves the spring with its original speed and kinetic energy. All the kinetic energy lost during the compression has been regained. At intermediate compressions the energy was partly kinetic and partly potential.

// FIG 24-1: 线条画序列（灰度，7 幅小图：质量块 m 逼近、压缩、反弹弹簧 bumper，左栏配文字说明，标注 v₀、x = 0、v、v = 0、x、s），印刷页 p.423 上部跨全宽；原书图题全文：24-1 A collision between a mass m and a spring attached to a mass so large that it does not move appreciably.
#todofig("24-1")[A collision between a mass $m$ and a spring attached to a mass so large that it does not move appreciably.]

In the last chapter we saw that kinetic energy will be completely regenerated if the force depends only on separation. Here compression plays the same role as separation. When the kinetic energy is stored and can be recovered completely, we suspect that the force exerted by the spring is the same on the way in, while the spring is being compressed, as on the way out, when it is expanding.

Measurements of the force as a function of compression confirm our suspicion. As we saw in Chapter 20, a typical curve for the restoring/* p.424 */ force exerted by a good spring looks like Fig. 24-2. The force exerted does not depend on the past history. It has the same value at a given compression if we have just pushed the spring in that far or if we have pushed it in farther and then let it expand. Furthermore, the force does not depend on the speed of the mass. Since the force is always the same at the same compression, we can represent force by a single curve, as we have done in Fig. 24-2.

// FIG 24-2: 线条图（Force—Compression 曲线，纵轴 Force、横轴 Compression、原点 0），印刷页 p.424 左栏上部；原书图题全文：24-2 A graph of the restoring force F exerted by a good spring, as a function of its compression.
#todofig("24-2")[A graph of the restoring force $F$ exerted by a good spring, as a function of its compression.]

On the other hand, for a poor spring—a copper coil, for instance—the history matters. The forces on the way in and on the way out differ. When such a coil is hit by a moving mass, the mass bounces away, moving more slowly than when it came in. A copper coil is inelastic like putty and warms up when it is moved in and out. Therefore, we do not get a single curve of force versus compression.

When a mass hits a spring, compressing it and losing kinetic energy, the transfer of energy from the kinetic energy of the mass into potential energy stored in the compressed spring is measured by the work. This work is represented by the area under the force-compression curve from zero (when the spring is uncompressed) to $x$ (the distance through which the end of the spring has moved; Fig. 24-3). When we are dealing with a good spring, one with a single force-compression curve, this work is always the same when the same compression is reached. The _loss_ of kinetic energy by the moving mass is therefore always the same. It does not matter what the original kinetic energy of the mass is. If $m$ comes in with higher kinetic energy, it will have higher kinetic energy as it is passing $x$; but the change $Delta E_K$ between zero and $x$ is the same. This _loss_ of kinetic energy, this work done in compressing the spring, is the potential energy stored in the spring.

// FIG 24-3: 线条图（Force—Compression 曲线下阴影三角形，标注 0 与 x），印刷页 p.424 左栏下部；原书图题全文：24-3 The work done in compressing a spring is measured by the area under the F versus x curve from zero to any compression x. This represents the potential energy stored in the spring at the compression x.
#todofig("24-3")[The work done in compressing a spring is measured by the area under the $F$ versus $x$ curve from zero to any compression $x$. This represents the potential energy stored in the spring at the compression $x$.]

It does not matter whether a moving mass compresses the spring or whether we compress it. If we compress the spring a distance $x$ by hand, place the mass at its end, and let go, the spring will flip the mass off with kinetic energy equal to the work we did by hand. The potential energy of the spring is again given by the area under the force-compression curve, and it is a property of the compression of the spring without any reference to the moving mass.

// p.425
For a spring with a given force-compression curve we can evaluate the potential energy as a function of the compression $x$ by finding the areas under the curve between zero and various values of $x$. If we plot these areas against $x$, we obtain a graph of the potential energy $U$. Figure 24-4 is such a graph of $U$ versus $x$ for the spring with the force-compression curve of Fig. 24-2.

// FIG 24-4: 线条图（Potential energy—Compression 曲线，纵轴 Potential energy、横轴 Compression、原点 0），印刷页 p.425 右栏上部；原书图题全文：24-4 The graph of potential energy versus compression for the spring with the force-compression curve of Fig. 24-2.
#todofig("24-4")[The graph of potential energy versus compression for the spring with the force-compression curve of Fig. 24-2.]

If the force-compression curve is simple enough, we can find a formula for the potential energy $U$ as a function of $x$. In Fig. 24-5 we see that when the force is proportional to the compression, $F = k x$, the area under the curve is a triangle with base $x$ and altitude $k x$. The potential energy is therefore

$ U &= 1/2 ("altitude")("base") \
  &= 1/2 (k x) x = 1/2 k x^2. $

This formula gives the potential energy for a spring with a linear restoring force.

// FIG 24-5: 线条图（Force—Compression 直线三角形阴影，纵轴 Force、横轴 Compression，标注 F、x、F = kx），印刷页 p.425 右栏下部；原书图题全文：24-5 The graph of F versus x for a spring, when F = kx. The area under the curve is the triangle with base x and height kx. The area, and thus the potential energy, is given by ½kx².
#todofig("24-5")[The graph of $F$ versus $x$ for a spring, when $F = k x$. The area under the curve is the triangle with base $x$ and height $k x$. The area, and thus the potential energy, is given by $1/2 k x^2$.]

The graph of $U$ versus $x$ can be checked experimentally (whether it was obtained from a formula or from the areas under the force-compression curve). Compress the spring by different amounts $x$ and let it go, each time accelerating a known mass. Measure the kinetic energy with which the mass ends up. Its value should be the same as $U$ at compression $x$.

The kinetic energy of the mass when it leaves the spring is equal to the potential energy when the mass is at rest, because all the potential energy is turned into kinetic energy on the way out. At intermediate points the gain in kinetic energy and the loss of potential energy are equal, and the sum is constant: that is,

$ 1/2 m v^2 + U = E. $

The constant $E$ is the potential energy at maximum compression when $v = 0$. It is also equal to $1/2 m v_0^2$, the kinetic energy when $U = 0$ and the mass is just leaving the spring. We call $E$ the total energy of the spring and the mass.

When we fasten a mass $m$ to the end of any spring and set the system in motion, it oscillates back and forth. The expression

$ 1/2 m v^2 + U = E $

enables us to calculate the speed $v$ from the potential energy $U$ at any stage of the motion/* p.426 */ (Fig. 24-6). For example, if the spring exerts a _linear_ restoring force, we know that the mass oscillates in simple harmonic motion (Section 20-8). Also we know that $U = 1/2 k x^2$ for such a force. For simple harmonic motion, then, we see that

$ 1/2 m v^2 + 1/2 k x^2 = E. $

// FIG 24-6: 线条图（抛物线 U 与虚线 ½mv² 及水平虚线 E，纵轴 Energy、横轴 Expansion—Compression，标注 E = ½mv² + U、mv₀²/2、½mv²、U、x₂、0、x₁），印刷页 p.426 左栏上部；原书图题全文：24-6 A graph of the potential energy curve U of a spring and the kinetic energy curve ½mv² of a mass attached to the end of the spring. The sum E is represented by a horizontal line, indicating that the sum of the energies is constant. The mass has just enough energy to compress the spring to x = x₁ or expand it to x = x₂.
#todofig("24-6")[A graph of the potential energy curve $U$ of a spring and the kinetic energy curve $1/2 m v^2$ of a mass attached to the end of the spring. The sum $E$ is represented by a horizontal line, indicating that the sum of the energies is constant. The mass has just enough energy to compress the spring to $x = x_1$ or expand it to $x = x_2$.]

For example, suppose we have a spring of force constant $k = 2$ newtons/meter. We attach a mass $m = 8$ kg to it and pull it out 1 meter from its rest position. Then we let the mass go. What will be its speed as it passes through the rest position? With what period will the mass oscillate back and forth? To answer the first question, we first notice that the mass is not in motion when we let it go. The kinetic energy $1/2 m v^2$ is therefore zero, and the constant total energy $E$ is equal to the potential energy $1/2 k x^2$. Therefore, when we let the mass go

$ E &= 1/2 k x^2 = 1/2 (2 "newtons/meter") (1 "meter")^2 \
  &= 1 "joule". $

On the other hand, when the mass passes the rest position $x = 0$ the total energy is all kinetic; that is,

$ E = 1/2 m v^2 = 1/2 (8 "kg") v^2 = 1 "joule". $

Consequently, $v^2 = 1/4 ("meter"/"sec")^2$ and the speed is $1/2 "m/sec"$.

We can answer the second question—what is the period?—in two simple ways. First we know from Section 20-8 that simple harmonic motion is the motion of a component of steady circular motion. If the maximum displacement in the simple harmonic motion is 1 meter, the matching circular motion goes around a circle of 1 meter radius and, hence, $2 pi$ meters circumference. Also, if the maximum speed in simple harmonic motion is $1/2 "m/sec"$, the steady speed of the matching circular motion is also $1/2 "m/sec"$. Consequently the period is

$ frac(2 pi "meters", 1/2 "m/sec") = 4 pi "sec". $

We can check this result by the second method. In Section 20-8 we learned that the period is

$ T = 2 pi sqrt(frac(m, k)). $

Here this is $T = 2 pi sqrt(frac(8 "kg", 2 "nt/m")) = 4 pi "sec"$, which agrees with the period as computed by the first method.

== Potential Energy of Two Interacting Bodies

Now consider one mass colliding head on with another, as in Chapter 23. Suppose mass $A$ is projected toward mass $B$, which is at rest (Fig. 24-7). As we learned in Section 23-5, when $A$ reaches the range of interaction $d$, it begins to slow down and lose kinetic energy while $B$ starts moving faster and faster; but $B$ does not gain as much kinetic energy as $A$ loses. Kinetic energy is disappearing. When $A$ and $B$ are closest together they are both moving with the same velocity, and the total kinetic energy is at a minimum. Suppose that at just that instant a light cage (of negligible mass) is dropped over $A$ and $B$ to prevent them from separating. Then the whole system—$A$ and $B$ and their cage—continues with unchanging velocity and con/* p.427 */stant kinetic energy. It will continue to move with this minimum kinetic energy until we remove the cage. If we look at kinetic energy alone, the system seems to have less energy than it had originally. However, if we remove the cage so that $A$ and $B$ can push apart, we get back to the original kinetic energy, provided that the interaction forces depend on the separation alone. Here we are considering only those interactions which provide the same forces at the same separation, whether $A$ and $B$ are approaching or moving apart. Such forces make the collision elastic.

While the cage is on, we have less kinetic energy than we had originally, and we say that the missing kinetic energy is stored as potential energy. We can keep it stored as long as we like. And whenever we allow the two interacting masses to move apart again, the kinetic energy will increase by just the amount that we stored when we trapped them in the cage.

Whenever the two masses are held at a given separation, there is a definite potential energy. This does not depend on how fast the system is moving or on how the masses were pushed together. And all this energy will come out as kinetic energy when we let them go. The whole arrangement is very much like the spring bumper—where we could have stored the potential energy by applying a latch to hold the spring compressed. However, this time we have no visible spring. All we have is the forces, and we say that this potential energy is stored in the force field of the interaction. The force field behaves like an imaginary spring.

Actually we should say things the other way around. In a spring the potential energy is really stored in the force fields of interactions between its atoms. The visible shape of the spring merely tells us where its atoms are.

// FIG 24-7: 线条画（灰度，两质量 m_A 与 m_B 相互作用及轻笼的序列图，标注 m_A、m_B、d、interaction starts、minimum separation — equal velocities、cage put on、cage removed），印刷页 p.427 下部跨全宽；原书图题全文：24-7 An interaction between two masses, which begins when their separation is d. At their closest approach, when their velocities are the same, we enclose them in a very light cage. They will continue to move along together at the same velocity, with minimum kinetic energy. We can remove the cage at any time; the masses will move apart again and regain the original kinetic energy.
#todofig("24-7")[An interaction between two masses, which begins when their separation is $d$. At their closest approach, when their velocities are the same, we enclose them in a very light cage. They will continue to move along together at the same velocity, with minimum kinetic energy. We can remove the cage at any time; the masses will move apart again and regain the original kinetic energy.]

To understand more fully what happens to the atoms, consider what happens when two large masses hit with a bang. As they come into "contact" atoms of one body approach the nearest atoms of the other so closely that large interaction forces arise and energy is stored in the interatomic force fields of both masses. We might picture the collision of two freight cars/* p.428 */ as compressing interatomic springs [Fig. 24-8 (a) and (b)]. A better picture would show the atoms with no real springs, but only their force fields to store energy [Fig. 24-8 (c)].

// FIG 24-8: 线条画（灰度，(a) 两节货车相撞、(b) 原子间小弹簧阵列、(c) 无弹簧只有力场的原子阵列，各幅标箭头），印刷页 p.428 上部跨全宽；原书图题全文：24-8 In (a) two freight cars are colliding. How is the energy stored to make them rebound? We might imagine that the crash compresses a very large number of small springs between the atoms (b). A better picture (c) would show no interatomic springs, but energy is stored in the force fields between the atoms.
#todofig("24-8")[In (a) two freight cars are colliding. How is the energy stored to make them rebound? We might imagine that the crash compresses a very large number of small springs between the atoms (b). A better picture (c) would show no interatomic springs, but energy is stored in the force fields between the atoms.]

Obviously only some "contact" collisions (for example, those of rubber or steel balls) can store the energy in returnable form. Others leave the atomic systems in a jangle of motion; the large masses are left hotter and move apart with less visible kinetic energy. The collision is inelastic. When we look at one large mass colliding inelastically with another, we see that the forces are not the same on the outward trip after collision as on the inward trip. Some of the visible kinetic energy of the motion of the large masses disappears permanently. (We calculate it by using $1/2 m v^2$ for each large mass and do not go into atomic details.) Because this lost kinetic energy is not directly returnable, we do not regard it as potential energy.

For elastic collisions, the potential energy depends only on the separation $s$ between the masses $A$ and $B$. It is given by the work necessary to bring them to this separation from a/* p.429 */ separation larger than the range of interaction. It is the shaded area under the force-separation curve shown in Fig. 24-9. Because the potential energy is only a function of separation, it does not depend on the method of bringing the masses to separation $s$. We have already seen that we can let the masses collide head on with any kinetic energy or push them together by hand. The resulting potential energy is the same.

The potential energy is useful because it is a function of the state of the system at the moment and not of its history. Because it is independent of history, we do not need to restrict ourselves to collisions that occur along a fixed straight line. So long as the forces of interaction between the two masses depend only on their separation there is a definite potential energy at a given separation. The masses may be moving in any direction.

Let's look at such a collision in somewhat more detail. The motion of each mass during a short time interval $Delta t$ can be split into two components, one along the line joining them and one perpendicularly across it (Fig. 24-10). One of these components is in the direction of the force acting on the mass and the other is perpendicular to it. From Chapter 23 we know that when force and motion are perpendicular to each other, no work is done. So the components of the motions perpendicular to the forces are not involved in any transfer of energy. On the other hand, when force and motion are in the same direction work is done, energy is transferred. Consequently (since the forces are equal in magnitude and along the displacements $Delta arrow(bold(s))_A$ and $Delta arrow(bold(s))_B$), the magnitude of the forces of interaction times the net change in separation measures the transfer from potential to kinetic energy just as it does for a head-on collision.

// FIG 24-10: 线条图（弹性相互作用矢量图，两体 A 与 B，标注 F_B→A、Δs_A、Δs_A、s、s + Δs_A + Δs_B、F_A→B、v_B、Δt_B），印刷页 p.429 右栏上部；原书图题全文：24-10 An elastic interaction between bodies A and B. When the time interval Δt is taken small enough, the force on each body can be considered essentially constant, so the work done on it is F times the component of the displacement in the direction of the force. This equals the potential energy given up by the force field and transferred to the body as kinetic energy.
#todofig("24-10")[An elastic interaction between bodies $A$ and $B$. When the time interval $Delta t$ is taken small enough, the force on each body can be considered essentially constant, so the work done on it is $F$ times the component of the displacement in the direction of the force. This equals the potential energy given up by the force field and transferred to the body as kinetic energy.]

// FIG 24-9: 线条图（Force—Separation 曲线下阴影面积，纵轴 Force、横轴 Separation，标注 s），印刷页 p.429 左栏下部；原书图题全文：24-9 A graph of force versus separation for two interacting masses. The shaded area represents the work required to bring the masses to separation s. It gives their potential energy when they are s apart.
#todofig("24-9")[A graph of force versus separation for two interacting masses. The shaded area represents the work required to bring the masses to separation $s$. It gives their potential energy when they are $s$ apart.]

We can apply the same treatment to any isolated system of masses, however complex, so long as all the forces are Newtonian forces—that is, so long as the forces of interaction between each pair of masses are equal and opposite and depend only on the separation. Under these conditions, the potential energy can be defined and the total mechanical energy (kinetic plus potential) of an isolated system remains constant.

We can now see that potential energy may be related to the energy stored in fuels: in gasoline or in the nuclei of atoms, for example. In using fuels we do not release the energy by removing a cage; but under appropriate conditions, we can turn at least a substantial fraction of the energy stored in fuel into the kinetic energy of the motions of large masses—or into the kinetic energy of the random motions of molecules. By using the concepts of kinetic and potential energy, we can understand many of the complex transformations of energy that go on in nature.

A rough analogy may help us to understand kinetic and potential energy. When one man pays another a certain number of dollar bills, the first man is poorer by that number of dollar bills and the second man is richer by the same number. The transfer of dollar bills from one man to the other is analogous to the transfer of kinetic energy from one body to another.

Now suppose that the two men have a shoe box labelled "money" into which they can put dollar bills and out of which they can take them. The first man puts some of the bills into the/* p.430 */ money box, and the bills stay there for some time before the second man takes them out. During the time the bills are in the box, the total number of bills in the pockets of the two men is less. But the other bills are in the box, and the men can take them out later. The store of bills in the box may be compared to potential energy, which acts as a store of energy that can later be taken out as kinetic energy.

The first man might put bills into the box faster than the second man takes them out. The number of bills in the money box then increases. Similarly, one mass interacting with another may lose kinetic energy faster than the second mass takes it up. The potential energy then increases. In neither case is anything lost: the bills are in the box and can be taken out; the potential energy is still available. The total remains the same.

== Gravitational Potential Energy Near the Surface of the Earth

Let us examine the potential energy associated with the gravitational attraction between the earth and other objects. Consider the system formed by the earth and by a body whose mass $m$ is very small compared with the mass $M$ of the earth. If we release the body above the earth's surface, it will fall. Simultaneously the earth will rise (slightly) toward the body. Each mass gains kinetic energy while the potential energy of the system decreases.

At any one instant of time the momenta of the body and of the earth are equal and opposite. Therefore the speed $v$ of the body and the speed $V$ of the earth satisfy the equation

$ m v = M V quad "or" quad V = m/M v. $

From this relation we can compute the ratio between the kinetic energies of the earth and the body. For the kinetic energy of the earth $E_(K_e)$ we get

$ E_(K_e) = 1/2 M V^2 = 1/2 M ((m/M) v)^2 = m/M (1/2 m v^2). $

Because $(1/2 m v^2)$ is the kinetic energy $E_(K_m)$ of the mass $m$, we see that the ratio between the kinetic/* p.431 */ energy of the earth and the kinetic energy of the small falling mass is always

$ frac(E_(K_e), E_(K_m)) = m/M. $

Therefore, if $m$ is very small compared with $M$, the kinetic energy of the earth can be neglected compared with that of the body. As $m$ falls toward the earth, practically all the potential energy of the system composed of the earth and the mass $m$ is transferred into the kinetic energy of the motion of $m$.

Now assume that $m$ moves through a distance which is small compared with the radius of the earth. This is certainly true in any laboratory experiment. Then the force of attraction between the earth and the body has a constant magnitude $m g$. It also has a constant direction (vertically down).

Under the influence of this force a falling body gains speed with a constant downward acceleration $g$. As we know from our previous work (Section 5-8), if the speed increases from $v$ to $v'$ as the body moves downward a distance $d$, then

$ v'^2 - v^2 = 2 g d $

and the change in kinetic energy is

$ E'_(K_m) - E_(K_m) = m/2 (v'^2 - v^2) = m g d. $

The left side of this equation is the change in kinetic energy, while the right side is the work (force times distance) which measures the transfer of potential energy _into_ kinetic energy when the separation between the small mass and the center of the earth _decreases_ by the distance $d$. In falling from height $h$ above the surface of the earth to height $h'$ a body moves down the distance $d = h - h'$, and the potential energy changes by

$ U' - U = -m g d = -m g (h - h') \
  = m g (h' - h). $

(The minus sign in $-m g d$ shows that potential energy is lost and kinetic energy gained.) From this result we may conjecture that the potential energy at height $h$ is

$ U = m g h. $

// p.431
Indeed, this gives us the right result for the change in potential energy. If

$ U = m g h, \
  "then" U' = m g h' \
  "and" U' - U = m g (h' - h), $

which we know is the right change in the potential energy. However, we also get the right change in potential energy if we add any constant $U_0$ to the expression for $U$. That is, if

$ U = U_0 + m g h \
  "and" U' = U_0 + m g h', \
  "then" U' - U = m g (h' - h). $

The value of $U_0$ makes no difference to our calculation of the change in potential energy.

In physical problems we deal only with changes in potential energy, and the value of $U_0$ can be chosen at our convenience. When we are working near the surface of the earth we often choose $U_0 = 0$. This gives the potential energy the value zero at the earth's surface. Even so, we often have to make a choice of what we shall call the earth's surface. Is it the top of a building, the surface of a street, the bottom of a hole, sea level (Fig. 24-11)? We can make any choice which is convenient. Furthermore, when we work with satellites that can go far from the earth we usually choose the potential energy zero infinitely far from the earth. Basically the choice does not matter.

// FIG 24-11: 线条画（楼房斜视图，标注多处 h 与 U₀ = 0?，楼顶圆球、树、街道、洞），印刷页 p.431 右栏；原书图题全文：24-11 We may choose any height we want for the location of zero potential energy. The choice is arbitrary and makes no difference, since we deal only with changes in potential energy.
#todofig("24-11")[We may choose any height we want for the location of zero potential energy. The choice is arbitrary and makes no difference, since we deal only with changes in potential energy.]

In the equation

$ U' - U = m g (h' - h) = -m g d, $

$m g d$ is the downward force $m g$ on the mass $m$ times the distance $d$ it falls. This expression, therefore, gives the change in the kinetic energy as the mass falls from $h$ to $h'$; that is,

$ m g d = E'_K - E_K. $

Consequently

$ U' - U = -m g d = -(E'_K - E_K). $

This equation states that the changes in potential energy and in kinetic energy are exactly opposite. As the mass falls, the potential energy decreases and the kinetic energy increases by the same amount. The work $m g d$ measures the transfer. On the way up, the kinetic energy decreases and the potential energy increases by/* p.432 */ the same amount. Again the transfer is measured by $m g d$.

Since any change in potential energy is matched by an equal and opposite change in kinetic energy, the sum of potential and kinetic energies remains constant. We can see that this is so by rewriting our last equation as

$ U + E_K = U' + E'_K. $

The left side of this equation gives the total energy $E$ at one time, and the right side gives the total energy at any other time. The equation shows that this total energy

$ E = U + E_K $

is the same at any two different times. It is constant, although the values of $U$ and $E_K$ may change. This conservation law applies to the system when it is isolated from external influences which might do work on it and thus change the total energy. It should be clearly understood that no other forces are acting. The relationship between total energy, potential energy, and kinetic energy is shown in Fig. 24-12.

// FIG 24-12: 线条图（Energy—Height 图，实线 potential energy U = U₀ + mgh 上升、虚线 kinetic energy E_K 下降、虚线 total energy E = U + E_K 水平，标注 E_Kmax、U₀、0、h_max），印刷页 p.432 右栏下部；原书图题全文：24-12 A graph of the potential, kinetic, and total energies for a mass m moving near the earth's surface. Gravity is the only force acting. The potential energy of the earth-mass system is chosen as U₀ at h = 0. When the total energy has the value shown, the mass can rise to a maximum height h_max, at which point it has no kinetic energy left.
#todofig("24-12")[A graph of the potential, kinetic, and total energies for a mass $m$ moving near the earth's surface. Gravity is the only force acting. The potential energy of the earth-mass system is chosen as $U_0$ at $h = 0$. When the total energy has the value shown, the mass can rise to a maximum height $h_max$, at which point it has no kinetic energy left.]

If we choose $U_0 = 0$, we can write the total energy as

$ E &= U + E_K \
  &= m g h + 1/2 m v^2. $

This equation is often valuable because it gives us information about the speed of $m$ at different places without reference to the details of the motion from one place to the other. For example, when a projectile moving upward passes the height $h$, it has the same speed $v$ that it will later have at the same height on its way down. This must be true because $m g h$ is the same on the way up as on the way down, and $E$ is always the same. Therefore, $1/2 m v^2$ must have the same value even though the direction of the motion has changed.

As a specific application of

$ E = m g h + 1/2 m v^2, $

let us suppose that a mass of 1.00 kg is moving in any direction with a speed of 1.00 m/sec at a height of 3.00 meters above the earth. What will be its speed when it is 2.00 meters above the earth?

We can readily calculate its speed if we know its kinetic energy. And since the total energy $E$ does not change, the kinetic energy of the mass 2.00 meters above the earth will be the difference between the total energy and the potential energy at 2.00 meters. The total energy is the sum of the initial potential energy (at 3.00 meters height)

$ U = m g h = (1.00 "kg")(9.80 "m/sec"^2)(3.00 "m") \
  = 29.4 "joules", $

and the initial kinetic energy

$ E_K = 1/2 m v^2 = 1/2 (1.00 "kg")(1.00 "m/sec")^2 \
  = 0.500 "joule". $

That gives

$ E = U + E_K = 29.4 + 0.5 = 29.9 "joules". $

At 2.00 meters height the potential energy is

$ U' = m g h' = (1.00 "kg")(9.80 "m/sec"^2)(2.00 "m") \
  = 19.6 "joules", $

and therefore at 2.00 meters height the kinetic energy is

$ E'_K = 1/2 m v'^2 = E - U' = 29.9 - 19.6 \
  = 10.3 "joules". $

// p.433
When we substitute $m = 1.00$ kg and solve for $v'$ we find

$ v' = 4.54 "m/sec". $

In each of the above motions, the total energy $E$ remains constant so long as the force of gravity is the only force. But we can change the total energy $E$ by pushing the mass, thus doing some work on it. If we then release it, the mass will move with a new constant value of $E$.

In this section, just as in the example of the mass colliding with a spring bumper, we have been able to find a potential energy which depends only on the position of the mass. This potential energy decreases by exactly the amount that the kinetic energy increases. Just as in the case of the spring bumper, the sum of the potential and kinetic energies remains constant.

Two examples may serve to illustrate the great importance of gravitational potential energy for us. In a pile driver, for example, we increase the gravitational potential energy by raising a large mass. Then by releasing the mass and allowing it to fall freely, we let the gravitational potential energy turn into kinetic energy. This energy drives piles into the earth.

By building dams we can hold water at a greater distance from the center of the earth than that at which it would otherwise stay. By allowing the water to drop from the top of a dam to a lower level, we convert potential energy into other forms—for running mills or producing electrical energy to drive motors or light lamps. Each kilogram of water we allow to fall through 10 meters can do work equal to $(9.8)(10) = 98$ joules. By dropping a kilogram through 10 meters every second, we can keep an ordinary light bulb going.

A standard workhorse#footnote[The output of workhorses was determined by James Watt in order to make a comparison with the output of his steam engines. More accurately. his standard is 746 joules/sec and is called a horsepower in honor of the horse. A joule/sec is called a watt in honor of Watt.] can do 750 joules of work per second. If three of them take shifts, they can light a few light bulbs all year for only a few hundred dollars. The power company will do it for about one tenth that cost by using the potential energy from stored water or coal.

// FIG 24-13: 照片（半色调，跳水者从跳板到水面的多重闪光/连续动作，黑背景），印刷页 p.433 右栏上部；原书图题全文：24-13 As the diver moves from the diving board to the water, there are continual changes from kinetic to potential energy and back again. (Courtesy: Harold E. Edgerton.)
#todofig("24-13")[As the diver moves from the diving board to the water, there are continual changes from kinetic to potential energy and back again. (Courtesy: Harold E. Edgerton.)]

== Gravitational Potential Energy in General

In the last section we determined the gravitational potential energy when a mass $m$ is near the surface of the earth. We assumed that the strength of the gravitational field was constant. On the other hand, we know that when two masses move over larger distances, the gravitational force between them changes. What is the correct expression for the gravitational potential energy in this more general case? What, for example, is the gravitational potential energy of the system consisting of the earth and a satellite?

As we know from Chapter 21, the force of attraction between the earth $M$ and a satellite $m$

// 本批次止于 p.433 右栏末句 "As we know from Chapter 21, the force of attraction between the earth M and a satellite m"（未完，接 p.434，下一批从 "…" 接续）。
// p.431 从 "Indeed, this gives us the right result..." 起；p.424 图 24-2、24-3 印于左栏；p.429 图序：上部为 24-10、下部为 24-9（原书如此）。
