= Momentum and the Conservation of Momentum
#import "/common/series.typ": *
#import "/books/pssc-physics-2e/figures/ch22-figures.typ": *

// p.378
== Impulse

Try to make a baseball and a 16-lb shot go at the same speed. As you know, it is a lot harder to get the shot going. If you apply a constant force $arrow(bold(F))$ for a time $Delta t$, the change in velocity is given by $m Delta arrow(bold(v)) = arrow(bold(F)) Delta t$. So, in order to get the same $Delta arrow(bold(v))$, the product $arrow(bold(F)) Delta t$ must be greater the greater the mass $m$ you are trying to accelerate.

To start a 16-lb shot from rest and give it the same final velocity as a baseball (also started from rest), we must push either harder or longer. What counts is the product $arrow(bold(F)) Delta t$. This product $arrow(bold(F)) Delta t$ is the natural measure of how hard and how long we push to change a motion. It is called the _impulse_ of the force.

We can exert a given impulse in many different ways: a big force for a short time, a smaller force for a longer time, or even a force that changes while it acts. In Fig. 22-1 we have plotted a constant force $F$ against the time it acts. The plot is just a horizontal straight line of height $F$ above the time axis and of length $Delta t = t_2 - t_1$ equal to the time during which the force acts. The area of the rectangle under this line is $F Delta t$, the size of the impulse in the time interval. (The direction of the impulse is the same as that of the force.) For any constant force acting for any time interval, we can always get the magnitude of the impulse as the area under the force-time curve for this time interval and the direction is the direction of the force.

Now suppose the force changes from the constant value $arrow(bold(F))_1$ to the constant value $arrow(bold(F))_2$. For a time $Delta t_1$ the force is constant and the impulse is $arrow(bold(F))_1 Delta t_1$. This impulse makes the change $m (Delta arrow(bold(v)))_1$ in the motion. In the next time interval, $Delta t_2$, the force is again constant, this time $arrow(bold(F))_2$, and there is an impulse $arrow(bold(F))_2 Delta t_2$ which results in the change $m (Delta arrow(bold(v)))_2$ in the motion. That is,

$ arrow(bold(F))_1 Delta t_1 = m (Delta arrow(bold(v)))_1 $

and

$ arrow(bold(F))_2 Delta t_2 = m (Delta arrow(bold(v)))_2. $

If we add these two statements vectorially we get

$ arrow(bold(F))_1 Delta t_1 + arrow(bold(F))_2 Delta t_2 = m (Delta arrow(bold(v)))_1 + m (Delta arrow(bold(v)))_2 \
  = m[(Delta arrow(bold(v)))_1 + (Delta arrow(bold(v)))_2]. $

Thus, the total impulse during $Delta t = Delta t_1 + Delta t_2$ just equals the mass times the total change in vector velocity that occurs during $Delta t$.

// p.379
// FIG 22-1: 线条图（恒力 F 对时间作图，纵轴 Force (newtons)、横轴 Time (seconds)，矩形高 F、宽 Δt = t₂ − t₁，阴影面积 FΔt），印刷页 p.379 左栏；原书图注全文：22-1 A constant force F is plotted against time for the interval t₂ − t₁ = Δt. The area FΔt under the curve gives the impulse of this force in time Δt.
// 图来源：CeTZ 重绘 p.379
#fig("22-1", fig-22-1())[A constant force $F$ is plotted against time for the interval $t_2 - t_1 = Delta t$. The area $F Delta t$ under the curve gives the impulse of this force in time $Delta t$.]

When we deal with a continuously varying force we can still obtain the total impulse by adding up all the impulses in short time intervals. We can take each time interval so short that $arrow(bold(F))$ is essentially constant during it. Then the total impulse, which is the sum of all the $arrow(bold(F)) Delta t$'s, gives the total change $m Delta arrow(bold(v))$ in the motion.

When the force changes magnitude but always points in the same direction, we can add the impulses up by finding the area under the F-t curve. A simple case is shown in Fig. 22-2, and an example in which the force changes continuously in Fig. 22-3. If the force changes direction, however, this graphical method is not enough. We must add the little impulses $arrow(bold(F)) Delta t$ in their correct directions, using vector addition to find the total impulse. If the first little impulse occurs at time $t$, when the moving object has velocity $arrow(bold(v))$, and the final impulse occurs at time $t'$ when the object has velocity $arrow(bold(v))'$, then

$ "total impulse" = m(arrow(bold(v))' - arrow(bold(v))) = m arrow(bold(v))' - m arrow(bold(v)). $

(We shall often use the symbol $'$, which is read "prime," to distinguish a quantity at a later time from that same quantity at an earlier time.)

// p.379 左栏末 "…the size of the forces" 与右栏首 "which act during the collision…" 为同一句跨栏续接，按阅读顺序合并。
Often a large force acts only for a very short time interval. Think what happens when you hit a tennis ball with a racket, or when two steel balls collide. Without the most elaborate equipment it is very hard to tell the size of the forces which act during the collision. But the total impulse of the force is easily found by observing the net change in $m arrow(bold(v))$. Forces which act for a short time and for which only the product $arrow(bold(F)) Delta t$ is known are called impulsive forces.

// FIG 22-2: 线条图（阶梯状力-时间图，纵轴 Force、横轴 Time，前段高 F₁ 历时 Δt₁、后段高 F₂ 历时 Δt₂，阴影面积为总冲量），印刷页 p.379 右栏；原书图注全文：22-2 The force is F₁ in the time interval Δt₁, and changes to F₂ in time interval Δt₂. If the direction does not change, the total impulse in time Δt₁ + Δt₂ is F₁Δt₁ + F₂Δt₂, the shaded area under the curve.
// 图来源：CeTZ 重绘 p.379
#fig("22-2", fig-22-2())[The force is $F_1$ in the time interval $Delta t_1$, and changes to $F_2$ in time interval $Delta t_2$. If the direction does not change, the total impulse in time $Delta t_1 + Delta t_2$ is $F_1 Delta t_1 + F_2 Delta t_2$, the shaded area under the curve.]

// FIG 22-3: 线条图（连续变化的力-时间曲线，纵轴 Force、横轴 Time，标出小矩形阴影面积 FΔt 与短间隔 Δt），印刷页 p.379 右栏下部；原书图注全文：22-3 When the force is continually changing, we can break up the area under the F-t curve into a large number of small areas that are nearly rectangles. (See shaded area.) Each such area FΔt is a little impulse. The total impulse is the sum of all these small impulses. Therefore, as long as the force points in the same direction, the area under the curve is the total impulse.
// 图来源：CeTZ 重绘 p.379
#fig("22-3", fig-22-3())[When the force is continually changing, we can break up the area under the F-t curve into a large number of small areas that are nearly rectangles. (See shaded area.) Each such area $F Delta t$ is a little impulse. The total impulse is the sum of all these small impulses. Therefore, as long as the force points in the same direction, the area under the curve is the total impulse.]

// p.380
// FIG 22-4: 照片（高速摄影：网球拍击球瞬间，球与拍面大幅变形），印刷页 p.380 左栏；原书图注全文：22-4 This high-speed photograph shows a familiar example of an impulsive force. Notice the large distortion of the racket and the ball. (Courtesy: Harold E. Edgerton.)
// 图来源：扫描裁剪 p.380
#fig("22-4", image("/books/pssc-physics-2e/figures/fig22-4.png", width: 100%))[This high-speed photograph shows a familiar example of an impulsive force. Notice the large distortion of the racket and the ball. (Courtesy: Harold E. Edgerton.)]

== Momentum

Suppose we apply the same impulse to two quite different objects, say a baseball and a 16-lb shot, both initially at rest. Since the initial value of the quantity $m arrow(bold(v))$ is zero in each case, and since equal impulses are applied, the final values $m arrow(bold(v))'$ will be equal for the baseball and the shot. Yet, because the mass of the shot is so much greater than the mass of the baseball, the velocity of the shot will be very much less than the velocity of the baseball. The product $m arrow(bold(v))$, then, is quite a different measure of the motion than simply $arrow(bold(v))$ alone, but it will prove to be of utmost importance in physics. We call it the _momentum_ of the body, and measure it in kilogram-meters per second. Because we shall use momentum often, we introduce the symbol $arrow(bold(p))$ to represent the momentum of a body:

$ arrow(bold(p)) = m arrow(bold(v)). $

Velocity and momentum, although related, tell us different things. The knowledge of the velocity only tells how fast (and in which direction) an object moves. It tells us nothing about the effort required to get it moving, or, for that matter, to stop it. The momentum, on the other hand, does not tell the speed of the object (although it tells us the direction in which it moves), but it determines the impulse necessary to get it going and the impulse necessary to stop it. Briefly, the velocity is a kinematical quantity—one which enters the geometrical description of where and when—whereas the momentum is a dynamical one, connected with the impulses and therefore with the causes of changes in the motion of masses.

Notice that the momentum does not depend on the way in which the body acquired its present motion. The equation $arrow(bold(p)) = m arrow(bold(v))$ contains nothing but the mass and its motion now. The impulse which set it going may have been delivered in any of an infinite number of ways (as we know from the last section), or the mass may always have been moving with momentum $arrow(bold(p))$, for all we care. Similarly, the impulse required to bring the mass to rest may be applied in infinitely many ways or not at all; we still know from the present momentum how big it would be. It would cost a reverse impulse equal to $-m arrow(bold(v))$ to stop the body whether we use a big/* p.381 */ force and short time or a little force and long time.

// p.380 末句 "whether we use a big" 与 p.381 左栏首 "force and short time…" 为同一句跨页续接，按阅读顺序合并，行内标 /* p.381 */。
Because of its connection with the impulse which occurs naturally in Newton's law $arrow(bold(F)) Delta t = m Delta arrow(bold(v))$, we expect momentum to fit naturally into Newtonian dynamics. In fact, Newton expressed his law of motion in terms of the momentum $m arrow(bold(v))$, which he called the quantity of motion. We can easily express Newton's law in terms of the change in momentum instead of change in velocity:

$ arrow(bold(F)) Delta t = m Delta arrow(bold(v)) = m(arrow(bold(v))' - arrow(bold(v))) $

where $arrow(bold(v))$ and $arrow(bold(v))'$ are the velocities before and after the impulse $arrow(bold(F)) Delta t$. But the right-hand side of the last equation can be written as:

$ m(arrow(bold(v))' - arrow(bold(v))) = m arrow(bold(v))' - m arrow(bold(v)) = arrow(bold(p))' - arrow(bold(p)) = Delta arrow(bold(p)), $

the change in the momentum. Therefore

$ arrow(bold(F)) Delta t = Delta arrow(bold(p)); $

or, in words, the impulse equals the change in the momentum. Then the average force which would produce the required impulse during $Delta t$ is just

$ overline(F)_"av" = (Delta arrow(bold(p)))/(Delta t). $

If the actual force is changing, we can find its instantaneous value at any time provided we know how the momentum varies with time. We simply take $Delta t$ smaller and smaller until we can find a value for $(Delta arrow(bold(p)))/(Delta t)$ which does not change much with further decreases in $Delta t$. In other words, the instantaneous force is

$ arrow(bold(F)) = lim_(Delta t -> 0) (Delta arrow(bold(p)))/(Delta t). $

The force at any time equals the rate of change of the momentum. It was in this form rather than in terms of $arrow(bold(F)) = m arrow(bold(a))$ that Newton originally formulated his law.

For the discussion of the motion of a single object, both forms of Newton's law are equally convenient. The great importance of momentum will become apparent in the next sections where we deal with the motions of two objects which exert forces on each other.

// FIG 22-5: 示意图（两幅：(a) 男孩与男人立于冰上面对面；(b) 互推后分开，男孩 .40 m/sec 向左、男人 .25 m/sec 向右），印刷页 p.381 右栏上部；原书图注全文：22-5 On a frozen pond a 50-kg boy pushes on 80-kg man hard enough to give him a speed of 0.25 m/sec. The boy moves off at 0.40 m/sec.
// 图来源：CeTZ 重绘 p.381
#fig("22-5", fig-22-5())[On a frozen pond a 50-kg boy pushes on 80-kg man hard enough to give him a speed of 0.25 m/sec. The boy moves off at 0.40 m/sec.]

== Changes in Momentum when Two Bodies Interact

A boy and a man are standing next to each other on a smooth sheet of ice. The boy shoves the man and they both start to move, sliding away in opposite directions with the boy moving away somewhat faster than the man. If we perform such experiments, we find that whenever two people are at rest and one pushes the other, they go off in opposite directions. We also find that their speeds are inversely proportional to their masses. For example, if a 50-kg boy shoves an 80-kg man hard enough so that the man goes off at .25 m/sec, we find that the boy goes off in the opposite direction at .40 m/sec (Fig. 22-5).

These experimental facts are most easily expressed in terms of the momentum of the man and the momentum of the boy. The momentum of the man is $m v = 80 "kg" times 0.25 "m/sec" = 20 "kg-m/sec"$, and the momentum of the boy in the opposite direction is $m v = 50 "kg" times 0.40 "m/sec"/* p.382 */ = 20 "kg-m/sec"$. After the shove their momenta are equal in magnitude and opposite in direction.

// 图 22-6 原书印于 p.382 左栏页首（在跨页续句之前），按内容顺序置于引用段之后；图 22-7 原书跨双栏印于 p.382 页底。
// FIG 22-6: 照片（两个 Dry Ice pucks，中间夹一根用线扎住的压缩弹簧），印刷页 p.382 左栏上部；原书图注全文：22-6 The apparatus used to show a simple kind of explosion. A compressed spring is held between two Dry Ice pucks. The spring is screwed to the larger puck and secured by a thread.
// 图来源：扫描裁剪 p.382
#fig("22-6", image("/books/pssc-physics-2e/figures/fig22-6.png", width: 100%))[The apparatus used to show a simple kind of explosion. A compressed spring is held between two Dry Ice pucks. The spring is screwed to the larger puck and secured by a thread.]

With Dry Ice pucks we can perform an accurate experiment of the kind that we have been describing. We screw one end of a spring to the edge of one puck; we bend the spring and tie the ends together with a thread (Fig. 22-6). Then we put a second puck close to the first, as shown in the figure. When the thread is broken, the spring will snap out and shove the second puck away. When the two pucks are at rest on a level glass plate, we burn the thread and see what happens when the spring "explodes." The subsequent motion of the pucks is shown in Fig. 22-7.

In this experiment the mass of the large puck, including the spring mounted on it, was 3.9 kg, and the mass of the small puck was 2.0 kg. A glance at the picture shows that the two pucks went off in different directions. In each interval between flashes of the light the small puck moves farther than the large one. The small puck must have been given a higher velocity than the large one. By making measurements on the photograph you can tell that the small puck was moving at 0.48 m/sec after the shove, and the large puck was moving at 0.24 m/sec. The momentum of the small puck was $m v = 2.0 "kg" times 0.48 "m/sec" = 0.96 "kg-m/sec"$ to the right, while the momentum of the large puck was $m v = 3.9 "kg" times 0.24 "m/sec" = 0.94 "kg-m/sec"$ to the left. Within experimental accuracy these momenta are equal and opposite.

By observing the motions of two bodies starting from rest and interacting with each other, we find time after time that the resulting changes in momentum are equal and opposite. It does not matter what produces the forces of interaction. They may arise from our muscles, from a distorted spring, or from a chemical explosion.

Take a chemical explosion as another example. When a man fires a rifle, the gases from the explosives exert violent forces inside the barrel. The bullet is pushed out in one direction and the rifle is pushed back in the other. We can show that the rifle's momentum and the bullet's momentum are equal and opposite: we suspend the rifle on long strings, take suitable flash photographs of the bullet, and time the very much slower motion of the recoiling rifle. In ordinary use the recoil velocity of the gun is rapidly/* p.383 */ decreased by an impulse from the man's shoulder, and a later measurement of its momentum does not show the equality and opposition so directly.

// p.382 末 "rapidly de-" 与 p.383 右栏首 "creased by an impulse…" 为跨页断字，按断字还原规则合并为 "decreased"，行内标 /* p.383 */。
// FIG 22-7: 频闪照片（multiple-flash，弹簧弹开后两冰球向相反方向运动的多重曝光，下方有厘米刻度尺），印刷页 p.382 页底跨双栏；原书图注全文：22-7 A multiple-flash picture of the motion of the two pucks after being pushed apart by the spring. The flash rate was 4 per second, and the scale is in centimeters.
// 图来源：扫描裁剪 p.382
#fig("22-7", image("/books/pssc-physics-2e/figures/fig22-7.png", width: 100%))[A multiple-flash picture of the motion of the two pucks after being pushed apart by the spring. The flash rate was 4 per second, and the scale is in centimeters.]

// 以下为 p.383 内容（页界 /* p.383 */ 已标在上段跨页续句处）。
// FIG 22-8: 频闪电影帧（七幅放大画面，等质量台球对心碰撞，入射球停下、被撞球以同样速度前进；带刻度尺），印刷页 p.383 左栏；原书图注全文：22-8 Enlarged movie frames showing a head-on collision between two billiard balls of equal mass. The time interval between pictures is 1/48 second; the scale is in centimeters. Notice that all of the momentum of the incident ball is transferred to the ball initially at rest.
// 图来源：扫描裁剪 p.383
#fig("22-8", image("/books/pssc-physics-2e/figures/fig22-8.png", width: 60%))[Enlarged movie frames showing a head-on collision between two billiard balls of equal mass. The time interval between pictures is $1/48$ second; the scale is in centimeters. Notice that all of the momentum of the incident ball is transferred to the ball initially at rest.]

So far we have examined only cases in which both of the interacting bodies were originally at rest. What can we say about the changes in the momenta of two interacting bodies when one or both are originally in motion?

In Fig. 22-8 a moving billiard ball collides with a billiard ball at rest. The incident ball stops and the ball it hits goes off with the same velocity with which the incident ball came in. The two billiard balls have the same mass. Therefore, the momentum of the second ball after the collision is the same as that of the incident ball before collision. The incident ball has lost all its momentum, and the ball it struck has gained exactly the momentum which the incident ball lost. The changes in momentum are again equal and opposite.

The collision illustrated in Fig. 22-8 is a very special one: the incident billiard ball hit the ball at rest head on. Usually one billiard ball hits another somewhere on the side, and the two balls go off in different directions. Such a collision is illustrated in Fig. 22-9. In the picture the ball originally in motion came in at the bottom. After the collision, as we should expect, one ball goes off to the right; the other goes off to the left.

The flash photograph shows the speeds and directions of the balls both before and after collision. The speeds are measured by the distances the balls travel between flashes. Using these measured speeds and the observed directions of motion, we find the velocity vectors, $arrow(bold(v))_1$, $arrow(bold(v))_1'$, and $arrow(bold(v))_2'$, representing the velocity of the first ball before and after the collision and that of the second ball after the collision. Then we obtain the momenta of the balls by multiplying the vector velocities by the masses: $arrow(bold(p)) = m arrow(bold(v))$ for each ball. Because the masses of the balls here are equal, using $arrow(bold(p))$ instead of $arrow(bold(v))$ just changes the scale in this case. In Fig. 22-10 (a) we have plotted the momentum vectors $arrow(bold(p))_1$, $arrow(bold(p))_1'$ and $arrow(bold(p))_2'$, representing the momentum of the incident ball before the collision, and the momentum of each ball after the collision. (When the second ball was at rest before the collision, it had no momentum.)

// p.384
// FIG 22-9: 频闪照片（偏心碰撞，点纹球自下方进入撞击静止条纹球，两球分开；闪频 30/秒，每球质量 173 grams），印刷页 p.384 左栏上部照片、图注在右栏上部；原书图注全文：22-9 A multiple-flash photograph (flash rate 30 per second) of an off-center collision between two balls, each of mass 173 grams. The dotted ball entered at the bottom of the picture and struck the striped ball at rest. (The camera was pointed straight down and the balls were moving horizontally.) To get the velocities and momenta diagramed in Fig. 22-10, we used the fact that the photograph is about 1/2 actual size. Could this approximation affect the conclusion that Δp₁ = −Δp₂?
// 图来源：扫描裁剪 p.384
#fig("22-9", image("/books/pssc-physics-2e/figures/fig22-9.png", width: 100%))[A multiple-flash photograph (flash rate 30 per second) of an off-center collision between two balls, each of mass 173 grams. The dotted ball entered at the bottom of the picture and struck the striped ball at rest. (The camera was pointed straight down and the balls were moving horizontally.) To get the velocities and momenta diagramed in Fig. 22-10, we used the fact that the photograph is about $1/2$ actual size. Could this approximation affect the conclusion that $Delta arrow(bold(p))_1 = - Delta arrow(bold(p))_2$?]

// FIG 22-10: 矢量图（(a) 碰撞前后各球动量矢量 p₁、p₁′、p₂′；(b) 矢量相减求 Δp₁，虚线为合矢量；动量标尺 0–0.30 kg-m/sec，数值 .559、.247、.481 kg-m/sec），印刷页 p.384 页底跨双栏大图、图注在右栏中部；原书图注全文：22-10 Below: (a) The vectors representing the momenta of the balls in Fig. 22-9. The value p₁ is the original momentum of the dotted ball; p₁′, its momentum after the collision; and p₂′, the momentum acquired by the ball originally at rest. In (b) we obtain Δp₁ = p₁′ − p₁ graphically. We subtract p₁ from p₁′ by drawing −p₁ from the head of p₁′; then drawing the resultant (shown dashed in the figure). Note that Δp₁ is closely equal and opposite to Δp₂ = p₂′.
// 图来源：CeTZ 重绘 p.384
#fig("22-10", fig-22-10())[Below: (a) The vectors representing the momenta of the balls in Fig. 22-9. The value $arrow(bold(p))_1$ is the original momentum of the dotted ball; $arrow(bold(p))_1'$, its momentum after the collision; and $arrow(bold(p))_2'$, the momentum acquired by the ball originally at rest. In (b) we obtain $Delta arrow(bold(p))_1 = arrow(bold(p))_1' - arrow(bold(p))_1$ graphically. We subtract $arrow(bold(p))_1$ from $arrow(bold(p))_1'$ by drawing $-arrow(bold(p))_1$ from the head of $arrow(bold(p))_1'$; then drawing the resultant (shown dashed in the figure). Note that $Delta arrow(bold(p))_1$ is closely equal and opposite to $Delta arrow(bold(p))_2 = arrow(bold(p))_2'$.]

// p.385
Now we shall find out whether the momenta of the two balls change by equal amounts in opposite directions in this experiment.

In Fig. 22-10 (b), $Delta arrow(bold(p))_1$ is obtained graphically. We draw $- arrow(bold(p))_1$ from the head of $arrow(bold(p))_1'$. The vector $Delta arrow(bold(p))_1$ is the resultant of $arrow(bold(p))_1'$ and $- arrow(bold(p))_1$. It extends from the tail of $arrow(bold(p))_1'$ to the head of $- arrow(bold(p))_1$, and we see that it is equal and opposite to $Delta arrow(bold(p))_2 = arrow(bold(p))_2'$, the change in the momentum of the struck ball. The change in momentum of the incident ball is compensated by an equal and opposite change in the momentum of the other ball, or

$ Delta arrow(bold(p))_1 = - Delta arrow(bold(p))_2. $

== The Law of Conservation of Momentum

In the last section we have seen examples in which two bodies interact. The motion of each body changes, and the change in momentum of one body is equal and opposite to the change in momentum of the other. As we go further we shall come across more and more examples. No single example can yield a general proof that the momenta of two interacting bodies always change equally and oppositely. But our experience with the interactions of two bodies, in all circumstances, strongly suggests that equal and opposite changes of the momenta are the invariable rule in nature.

This rule of nature can be stated in a different form. We introduce the total momentum $arrow(bold(P)) = arrow(bold(p))_1 + arrow(bold(p))_2$ of the two bodies. Because any changes in the momenta $arrow(bold(p))_1$ and $arrow(bold(p))_2$ are just opposite, the total momentum $arrow(bold(P))$ never changes. That is, $Delta arrow(bold(P)) = 0$, or $arrow(bold(P))$ is constant. We call the statement that the total momentum is constant the law of conservation of momentum.

Let us look at the conservation of momentum when two balls of different masses, both initially in motion, collide. Such a collision is illustrated in Fig. 22-11. By measuring the distances that the balls have moved between flashes, we determine their velocities. The velocity vectors are indicated in Fig. 22-12 (a). Multiplying by the masses, which were measured as 85.4 grams for the first ball and 201.1 grams for the second, we obtain the momentum vectors for the individual balls before and after the collision [Fig. 22-12 (b)]. Then, on the left in Fig. 22-12 (c), we have added together the momentum vectors of both balls before the collision to obtain the total momentum; and on the right we have added together the momentum vectors of the two balls after the collision. We see that the two measured values of the total momentum are almost precisely the same. This experiment is consistent with the law of conservation of momentum.

// 图 22-11、22-12 原书印于 p.386（整页插图页，正文在此中断），按引用位置置于该段之后。
// FIG 22-11: 照片（multiple-flash 频闪照片，两球自画面顶部进入并碰撞），印刷页 p.386 右栏整栏；原书图注以 "22-11" 开头，编号前缀由组件补出。图注全文：22-11 A multiple-flash photograph of a collision between two balls—one of mass 201.1 gm and the other 85.4 gm. Again the flash rate was 30 per second and the setup was the same as that described in Fig. 22-9. Both balls were initially in motion and entered from the top of the picture.
// 图来源：扫描裁剪 p.386
#fig("22-11", image("/books/pssc-physics-2e/figures/fig22-11.png", width: 100%))[A multiple-flash photograph of a collision between two balls—one of mass 201.1 gm and the other 85.4 gm. Again the flash rate was 30 per second and the setup was the same as that described in Fig. 22-9. Both balls were initially in motion and entered from the top of the picture.]

// FIG 22-12: 线条图（三面板矢量图：(a) 速度矢量 v⃗₂、v⃗₁ 自上方进入相交，碰后为 v⃗₂′、v⃗₁′，标尺 $vec(v)$ ("m/sec") 0–4；(b) 动量矢量 p⃗₂、p⃗₁ 与碰后 p⃗₂′、p⃗₁′，标尺 $vec(p)$ ("kg-m/sec") 0–0.50；(c) 矢量加法，左：p⃗₁ 与 p⃗₂ 首尾相接，竖排标注 $1/2 arrow(bold(p))_2 + 1/2 arrow(bold(p))_1 = 1/2 arrow(bold(P))$，右：p⃗₁′ 与 p⃗₂′ 首尾相接，竖排标注 $1/2 arrow(bold(p))_1' + 1/2 arrow(bold(p))_2' = 1/2 arrow(bold(P))$，标尺 ("kg-m/sec") 0–0.50），印刷页 p.386 页底跨双栏；原书图注以 "22-12" 开头，编号前缀由组件补出。图注全文：22-12 Below: (a) The velocity vectors of the balls shown in Fig. 22-11. The subscript "1" refers to the smaller ball, and "2" to the larger. The primes indicate velocities and momenta after the collision. (b) The momentum vectors before and after the collision. (c) On the left we have added the momenta before the collision. On the right we have done the same for the momenta after. As you can see, p⃗₁ + p⃗₂ = p⃗₁′ + p⃗₂′. In fact, when we made the original drawing, they were equal within about 1 part in 200.
// 图来源：CeTZ 重绘 p.386
#fig("22-12", fig-22-12())[Below: (a) The velocity vectors of the balls shown in Fig. 22-11. The subscript "1" refers to the smaller ball, and "2" to the larger. The primes indicate velocities and momenta after the collision. (b) The momentum vectors before and after the collision. (c) On the left we have added the momenta before the collision. On the right we have done the same for the momenta after. As you can see, $arrow(bold(p))_1 + arrow(bold(p))_2 = arrow(bold(p))_1' + arrow(bold(p))_2'$. In fact, when we made the original drawing, they were equal within about 1 part in 200.]

// p.385 末断词 "colli-" 与 p.387 首 "sions" 属同一词 "collisions"；p.386 整页为图 22-11、22-12 与图注，无正文，故行内连续两个页界标记（断词还原为完整词，标记置于断点处）。
Let us try one more kind of collision: one where the two colliding masses stick together and continue as a unit after the collision. Figure 22-13 shows a collision between a golf ball and a putty ball. The golf ball had a mass of 45.7 gm, and the putty ball, originally at rest, had a mass of 69.7 gm. The combined mass of the two balls stuck together after the collision was therefore 115.4 gm. This total mass was 2.53 times the mass of the incident ball. By measuring the ratio of the incident and final velocities in the flash photograph, you will find that the incident velocity was about 2.53 times the final velocity. Therefore, the final momentum was just equal to the initial momentum.

From now on we shall assume the conservation of momentum for two interacting bodies. We consider it to be a general law based on experience. Indeed, the kind of experience which we have summarized in our discussion here is the kind that originally led to the conservation law. Because the laws of collisions were of such obvious importance for the development of mechanics, in 1668 the Royal Society of London (then only eight years old) initiated an investigation into the problem. Three able men produced almost similar solutions: John Wallis, an English mathematician; Sir Christopher Wren, the English scientist and architect who designed St. Paul's; and Christian Huygens, a Dutch physicist. Wallis was first, and so he gets the credit for the general principle of conservation of momentum.

In a paper published in 1669, and later in his book "Mechanica" (1670), Wallis developed fairly clear ideas of impulse and momentum and the connection between them. He believed that an impulse which started one body toward another would give the same momentum to the single body or to the two bodies combined after collision. He thus arrived at the conservation of momentum for one kind of collision. He also argued that conservation applied to other/* p.386 *//* p.387 */ collisions. All his arguments really involve assumptions about the forces or impulses between the colliding bodies. The French physicist Mariotte demonstrated these conclusions by a series of experiments on pendulums that could strike one another. Huygens made similar experiments, and other experiments in which hard spheres in close contact were struck by a similar sphere moving in a straight-line groove. In the "Principia" Newton described these and his own careful experiments. The law of conservation of momentum was established as one of the foundations of modern physics.

// FIG 22-13: 照片（闪光照片：高尔夫球自左进入撞上 putty ball，两球结合在一起向右运动，多重影像），印刷页 p.387 顶部跨双栏大照片、图注全宽三行；原书图注以 "22-13" 开头，编号前缀由组件补出。图注全文：22-13 A flash photograph of a collision between a golf ball and a putty ball. The golf ball moved in from the left and struck the putty ball. The two balls moved off to the right, stuck together. Measure the ratio of the incident and final speeds yourself, and check them against the calculation in the text.
// 图来源：扫描裁剪 p.387
#fig("22-13", image("/books/pssc-physics-2e/figures/fig22-13.png", width: 100%))[A flash photograph of a collision between a golf ball and a putty ball. The golf ball moved in from the left and struck the putty ball. The two balls moved off to the right, stuck together. Measure the ratio of the incident and final speeds yourself, and check them against the calculation in the text.]

== The Center of Mass

Think of a Fourth of July rocket which explodes while it is moving along through the air. After the explosion, if you saw all the fragments on one side of the path you would be sure that something was wrong. Your intuition leads you to expect that the fragments into which the rocket explodes should have an average motion along the original trajectory. In our investigation of such explosions we shall find that there is a special point that moves along in a constant way whether there is an explosion or not.

The fragments of an exploding skyrocket are a little too complicated for a first look at this effect. Let us go back to the simple explosion we have already discussed, the two Dry Ice pucks pushed apart by a compressed spring.

By measuring the photograph (Fig. 22-7), we found that the two pucks, even though of quite different mass, had equal and opposite momenta after the explosion. If we call the puck on the left $m_1$ and the puck on the right $m_2$, we can write

$ m_1 arrow(bold(v))_1 = - m_2 arrow(bold(v))_2. $

Hence the ratio of the speeds is inversely proportional to the ratio of the masses:

$ v_1 / v_2 = m_2 / m_1. $

Let us assume that the explosion is over in a very short time, so that we can think of the bodies as moving with constant speeds from the start. Then, after a time $Delta t$, they will have moved distances of $x_1 = v_1 Delta t$ and $x_2 = v_2 Delta t$ from the point of the explosion. These two distances are directly proportional to the speeds, and hence are inversely proportional to the masses of the two bodies:

$ x_1 / x_2 = v_1 / v_2 = m_2 / m_1. $

At all times during the motion, therefore, the starting point divides the distance between the two bodies in inverse proportion to their masses. We shall call the point which divides the distance between two bodies in the inverse ratio of their masses the _center of mass_ of the two bodies. The starting point, in this case, is the center of mass.

// p.387 末断词 "be-" 与 p.388 首 "tween" 属同一词 "between"（断词还原为完整词，页界标记置于断点处）。
Let us investigate the behavior of the center of mass in some more complex interactions/* p.388 */ between bodies—the collisions we have discussed in this chapter. In Fig. 22-14 we again see the collision between a golf ball and a putty ball shown in Fig. 22-13 and analyzed in the last section. The masses were given as $m_1 = 45.7$ gm for the golf ball and $m_2 = 69.7$ gm for the putty ball. From the definition of the position of the center of mass we find

$ (x_1)/(x_2) = (69.7)/(45.7) tilde.eq 3/2. $

That is, the center of mass divides the distance between the balls at any instant in the ratio of 3 to 2; it is to the right of the golf ball, just $3/5$ of the separation distance at each flash. The positions of the center of mass at each flash are marked by arrows on the photograph and are numbered to correspond with the numbered positions of the balls. You can measure the velocity of the center of mass and see that it continues along in uniform motion, just as if no collision had occurred. In this case, where the two balls stick together, the velocity of the center of mass $arrow(bold(v))_c$ is just the final velocity of the balls, $arrow(bold(v))'$. By the law of conservation of momentum, the total mass $(m_1 + m_2)$ now has the same total momentum $arrow(bold(p))'$ as the incoming ball had before:

$ arrow(bold(p))' = (m_1 + m_2) arrow(bold(v))' = m_1 arrow(bold(v))_1. $

But since $arrow(bold(v))' = arrow(bold(v))_c$, we can also write

$ (m_1 + m_2) arrow(bold(v))_c = m_1 arrow(bold(v))_1. $

Thus the total mass times the velocity of the center of mass gives the total momentum. We will see soon that the center of mass of two interacting bodies behaves that way even when the bodies do not stick together. The center of mass always moves as if all the mass were concentrated there.

// 图 22-14 原书印于 p.388 页首（照片占左栏上部、图注全宽三行），按内容顺序置于 22-15 段之前。
// FIG 22-14: 照片（Fig. 22-13 同一碰撞的频闪照片，标注质心位置：每幅闪光像上方有圆圈数字 ①–⑦ 与箭头，球旁标 1、2、3、4、5、6、7 及 x 记号；结合后各幅为成对球加 x），印刷页 p.388 顶部跨双栏大照片；原书图注以 "22-14" 开头，编号前缀由组件补出。图注全文：22-14 The collision of Fig. 22-13 with the positions of the center of mass marked and numbered to correspond to the positions of the two balls at the time of each flash. The center of mass is located from m₁x₁ = m₂x₂, using the data of the text. You can see that the center of mass moves along at constant velocity through the collision.
// 图来源：扫描裁剪 p.388
#fig("22-14", image("/books/pssc-physics-2e/figures/fig22-14.png", width: 100%))[The collision of Fig. 22-13 with the positions of the center of mass marked and numbered to correspond to the positions of the two balls at the time of each flash. The center of mass is located from $m_1 x_1 = m_2 x_2$, using the data of the text. You can see that the center of mass moves along at constant velocity through the collision.]

A more interesting collision is shown in Fig. 22-15. This is just the collision shown in Fig. 22-11 between two balls of masses 201.1 gm and 85.4 gm. Again we have marked and numbered the position of the center of mass for each flash. Even in this more complicated case, the center of mass continues right through the collision with constant velocity, along a perfectly straight line.

Clearly, the center of mass is a very special point. Let us move with that point, wherever it goes, and observe the motions of the two interacting balls, $m_1$ and $m_2$, in the frame of reference in which the center of mass is at rest. To get the velocities of the balls relative to the center of mass, we must subtract the velocity of the center of mass from the velocities of each of the balls. These velocities can be measured on Fig. 22-15 and are shown in Fig. 22-16 (a). As seen from the center of mass, the velocities $arrow(bold(V))_1$ and $arrow(bold(V))_2$ of the balls before collision are exactly opposite in direction and their magnitudes are inversely proportional to the masses. The same is true of the velocities $arrow(bold(V))_1'$ and $arrow(bold(V))_2'$ after the collision. Multiplying each of the velocities by the corresponding mass, we get the momentum diagram shown in Fig. 22-16 (b). It is clear that the momenta of $m_1$ and $m_2$ are equal/* p.389 */ and opposite: the total momentum of the balls, in the center-of-mass frame of reference, is always zero.

// 图 22-15 原书印于 p.389 左栏上部（照片），图注在照片下方左栏；图 22-16 原书印于 p.389 右栏上部（矢量图），图注在图下方右栏。按内容顺序一并置于引用段之后。
// FIG 22-15: 照片（Fig. 22-11 同一碰撞的频闪照片，标出每幅闪光时的质心位置 x 记号），印刷页 p.389 左栏上部；原书图注以 "22-15" 开头，编号前缀由组件补出。图注全文：22-15 The collision of Fig. 22-11, showing the position of the center of mass at the time of each flash. The two balls had a mass ratio of about 7 to 3, so the distances between each ball and the center of mass are in the ratio of 3 to 7. Again the center of mass moves at constant velocity, quite undisturbed by the collision.
// 图来源：扫描裁剪 p.389
#fig("22-15", image("/books/pssc-physics-2e/figures/fig22-15.png", width: 100%))[The collision of Fig. 22-11, showing the position of the center of mass at the time of each flash. The two balls had a mass ratio of about 7 to 3, so the distances between each ball and the center of mass are in the ratio of 3 to 7. Again the center of mass moves at constant velocity, quite undisturbed by the collision.]

// FIG 22-16: 线条图（上下两部分：(a) 速度矢量图，标尺 $arrow(bold(v))$ ("m/sec") 0–4，"initial velocities"：$arrow(bold(V))_1 = arrow(bold(v))_1 + (- arrow(bold(v))_c)$ 与 $arrow(bold(V))_2 = arrow(bold(v))_2 + (- arrow(bold(v))_c)$（图中画成 v₁ 与 −v_c 首尾相接、v₂ 与 −v_c 首尾相接），"final velocities"：$arrow(bold(V))_2'$、$arrow(bold(V))_1'$ 同样由 v₂′/−v_c、v₁′/−v_c 合成；(b) 动量矢量图，标尺 $arrow(bold(P))$ ("kg-m/sec") 0–0.50（图中轴标作大写 P），"initial momenta"：P⃗₁ 与 P⃗₂ 反向共线交于 cm 点，"final momenta"：P⃗₂′ 与 P⃗₁′ 反向共线过 cm 点），印刷页 p.389 右栏上部；原书图注以 "22-16" 开头，编号前缀由组件补出。图注全文：22-16 (a) The velocity vectors of the balls and of the center of mass, measured from Fig. 22-15 and plotted. The subscript "1" refers to the smaller ball, and "2" refers to the larger. The primes indicate velocities after the collision. The vectors marked with capital letters are the velocities of the balls from the frame of reference of the center of mass. They are found by subtracting the velocity of the center of mass from the velocities of the balls. They are opposite in direction and the ratio of their magnitudes is just the inverse of the ratio of the masses of the corresponding balls. (b) The products mV, the momenta relative to the center of mass, are shown. They are equal in magnitude and opposite in direction, both before the collision and after the collision. The total momentum relative to the center of mass is always zero.
// 图来源：CeTZ 重绘 p.389
#fig("22-16", fig-22-16())[(a) The velocity vectors of the balls and of the center of mass, measured from Fig. 22-15 and plotted. The subscript "1" refers to the smaller ball, and "2" refers to the larger. The primes indicate velocities after the collision. The vectors marked with capital letters are the velocities of the balls from the frame of reference of the center of mass. They are found by subtracting the velocity of the center of mass from the velocities of the balls. They are opposite in direction and the ratio of their magnitudes is just the inverse of the ratio of the masses of the corresponding balls. (b) The products $m V$, the momenta relative to the center of mass, are shown. They are equal in magnitude and opposite in direction, both before the collision and after the collision. The total momentum relative to the center of mass is always zero.]

Now let us get down off the center of mass and return to earth. The velocity $arrow(bold(v))_1$ of $m_1$, seen by an observer on earth (for example, the camera used to take the photograph), is made of the velocity $arrow(bold(v))_c$ of the center of mass plus the velocity $arrow(bold(V))_1$ of $m_1$ with respect to the center of mass:

$ arrow(bold(v))_1 = arrow(bold(v))_c + arrow(bold(V))_1. $

Similarly, $arrow(bold(v))_2 = arrow(bold(v))_c + arrow(bold(V))_2.$

Therefore the total momentum of $m_1$ and $m_2$ with respect to the earth is

$ arrow(bold(p)) = m_1 arrow(bold(v))_1 + m_2 arrow(bold(v))_2 = m_1 (arrow(bold(v))_c + arrow(bold(V))_1) + m_2 (arrow(bold(v))_c + arrow(bold(V))_2) $

or  $ arrow(bold(p)) = (m_1 + m_2) arrow(bold(v))_c + m_1 arrow(bold(V))_1 + m_2 arrow(bold(V))_2. $

// p.390
But by riding with the center of mass, we found that $m_1 arrow(bold(V))_1 + m_2 arrow(bold(V))_2$ is always zero. So finally we have

$ arrow(bold(p)) = (m_1 + m_2) arrow(bold(v))_c. $

Once again, we find that the total momentum is the same as if the total mass moved with the center of mass.

The parts of a body may move with respect to each other. They may move around the center of mass or they may move in and out, toward and away from the center of mass. No matter what these internal motions, the center of mass of the body moves as though all the mass were there (Fig. 22-17).

// 图 22-17 原书印于 p.390 顶部（照片跨双栏，图注全宽一行），按引用位置置于该段之后。
// FIG 22-17: 照片（multiple-flash 频闪照片：一把活动扳手在空中翻滚前行的多重影像，每幅扳手上都有黑色十字标记质心），印刷页 p.390 顶部跨双栏；原书图注以 "22-17" 开头，编号前缀由组件补出；图注中 1/30 为叠式分数。图注全文：22-17 A multiple-flash photograph (1/30 second between flashes) of a moving wrench. The black cross marks its center of mass.
// 图来源：扫描裁剪 p.390
#fig("22-17", image("/books/pssc-physics-2e/figures/fig22-17.png", width: 100%))[A multiple-flash photograph ($1/30$ second between flashes) of a moving wrench. The black cross marks its center of mass.]

When the two masses interact only with each other, we know that the total momentum is constant. So we also conclude that the velocity of the center of mass never changes. The center of mass acts like a single body with no net force on it. It moves in accord with Galileo's principle of inertia. Since there is no force acting from the outside—only the interaction of $m_1$ with $m_2$—it is pleasing to find that the two interacting masses do act like a single body in this respect.

== The Conservation of Momentum in General

In this chapter we have seen many examples of the conservation of momentum of two bodies. The conservation of momentum applies equally well to any number of interacting bodies. In this section we shall follow one line of reasoning that shows the relation between conservation of momentum in general and the conservation of momentum for two bodies. In the next section we shall sketch another line of reasoning showing the same connection for the simple case of "Newtonian" forces. Our belief in the conservation of momentum of many bodies does not depend on reasoning alone. It is also backed by a huge accumulation of experimental evidence.

In Fig. 22-18 we see a diagram of two bodies. One is a single ball and the other is made of two balls which are tied together by a very light spring. Suppose that the second body is at rest, and the first one hits it, moving with momentum $arrow(bold(p))_1$. After the collision, ball No. 1 travels away with a momentum $arrow(bold(p))_1'$ while the compound body moves off with momentum $arrow(bold(p))_2'$.

We know from the experiments we have been discussing that the momentum of two interacting bodies is conserved. Here, before the collision, the total momentum $arrow(bold(P))$ is just the momentum $arrow(bold(p))_1$ of the first body. After the collision the total momentum $arrow(bold(P))$ is $arrow(bold(p))_1' + arrow(bold(p))_2'$. Consequently

$ arrow(bold(p))_1 = arrow(bold(p))_1' + arrow(bold(p))_2'. $

All we have said so far comes from considering the two bodies 1 and 2. Now let us take a closer look at body 2. It is made of the balls $2a$ and $2b$. We know from the last section that its center of mass momentum $arrow(bold(p))_2'$ is the sum of the momenta of the two balls of which it is made:

$ arrow(bold(p))_2' = arrow(bold(p))'_(2a) + arrow(bold(p))'_(2b). $

If we put this expression for $arrow(bold(p))_2'$ into the preceding equation we get

$ arrow(bold(p))_1 = arrow(bold(p))_1' + arrow(bold(p))'_(2a) + arrow(bold(p))'_(2b). $

// p.391
// FIG 22-18: 线条图（跨双栏整幅，左右两半以竖线分隔：左半为单个球 1 带动量矢量 p⃗₁ 向右运动（球后画速度线）；右半为碰后情景：球 1′ 向右上方运动，复合体（球 2a 与 2b 以一段轻弹簧竖直相连）向左下方运动并带动量矢量 p⃗₂′），印刷页 p.391 顶部；原书图注全文：22-18 The single ball, body No. 1, collides with body No. 2, which is made of two parts, 2a and 2b, connected by a light spring.
// 图来源：CeTZ 重绘 p.391
#fig("22-18", fig-22-18())[The single ball, body No. 1, collides with body No. 2, which is made of two parts, $2a$ and $2b$, connected by a light spring.]

This reasoning shows that the total momentum is conserved for three bodies ($1$, $2a$, and $2b$) just as well as two—at least when two of the three bodies are tied together. But the fact that balls $2a$ and $2b$ were connected by a spring really does not matter; the spring never entered the reasoning at all. The center-of-mass momentum $arrow(bold(p))_2'$ of body 2 is constant and equal to $arrow(bold(p))'_(2a) + arrow(bold(p))'_(2b)$ no matter if there is a spring holding the balls together or not.

The experiment we just analyzed is no different from some of the other experiments we have considered. Figure 22-9 is a picture of a moving body colliding with one at rest. If you take a close look at that picture you can see that after the collision the ball that was hit rotates in addition to moving along as a whole. The momentum that we measured for the struck ball in Fig. 22-9 was really the momentum of the center of mass of that ball. Just as we can think of the collision that we discussed in the last paragraph as a collision between three bodies rather than two, we could have called the collision in Section 22-3 a collision of three bodies by mentally dividing the struck ball into two halves; for instance, the half with the black mark on it and the one without. Because of the forces holding the two halves together, these two halves are two bodies interacting with each other. After all, what we call a body is our choice. We decide whether to call that collection of arms and legs a chair or to split it into eight bodies called arms, back, seat, and legs.

By looking at the balls $1$, $2a$, and $2b$ above as a system of three bodies, we showed that when three bodies interact the total momentum stays the same. The conservation of momentum applies just as well to three bodies as it did to two. We can now see that the conservation of momentum does not depend on the number of bodies at all. If we have any system of pieces that interact only among themselves, any isolated system, we can divide it into any number of bodies we choose. The same kind of reasoning that we just went through will show us that the total momentum does not change and does not depend on what we decide to call a body. The conservation of momentum therefore applies to any isolated system. It appears to be a perfectly general law. All experience, with interactions of any sort and any number of bodies, bears out this powerful conclusion.

== Forces of Interaction

We can connect the conservation of momentum for two interacting bodies with the general law of conservation of momentum in another way. This line of reasoning involves the forces. We show that the forces in an interaction of two bodies are equal and opposite. Then we consider a number of bodies interacting and assume that the forces between every pair of bodies are still equal and opposite. With this assumption we find the total momentum of all the bodies is conserved.

In every interaction between two objects that/* p.392 */ we have studied, momentum is conserved; what one mass loses the other gains: $Delta arrow(bold(p))_1 = - Delta arrow(bold(p))_2$. Furthermore if we indicate the force that $m_1$ exerts on $m_2$ by $arrow(bold(F))_(1-2)$ and the force that $m_2$ exerts on $m_1$ by $arrow(bold(F))_(2-1)$, then $Delta arrow(bold(p))_1 = arrow(bold(F))_(2-1) Delta t$ and $Delta arrow(bold(p))_2 = arrow(bold(F))_(1-2) Delta t$.

The $Delta t$ must be the same for both masses suffering the collision. If I push you, you automatically push me back and I cannot push you for a longer time than you push me. Thus,

$ Delta arrow(bold(p))_1 = - Delta arrow(bold(p))_2 $

becomes

$ arrow(bold(F))_(2-1) Delta t = - arrow(bold(F))_(1-2) Delta t, $

and that now leads to

$ arrow(bold(F))_(2-1) = - arrow(bold(F))_(1-2). $

The idea that forces of interaction must be equal and opposite was stated by Newton (after his experiments on momentum conservation): "To every action there is always opposed an equal reaction, or the mutual reactions of two bodies upon each other are always equal and directed to contrary directions." This statement is often called his third law of motion, although you can see that it is a law about the forces in interactions and that the motions are inferred from it by applying Newton's law of motion to each body.

Even before we studied momentum, we studied one force of interaction with some care. In the last chapter we saw that the gravitational attraction between two bodies applies equal forces to each of the bodies, and the forces are directed oppositely along the line between the centers. The pull of the sun on the earth is equal and opposite to the pull of the earth on the sun. The pull of the earth on the moon is opposite to the force of the moon on the earth, and so on. Later in this volume we shall often study what goes on when the forces are of this particularly simple kind. We shall call them Newtonian forces.

Now let us trust Newton's third law to relate the forces between two bodies even when many bodies interact. Then we can use it to give an alternative demonstration of "universal" momentum conservation. We have a number of masses moving about in any way in an isolated system, exerting various forces one on another. Since all the forces occur in pairs with $arrow(bold(F))_(1-2) = - arrow(bold(F))_(2-1)$, their effects on the momenta of the bodies also occur in equal and opposite pairs. Therefore, while one body gains some momentum, another loses an equal and opposite amount. And in the whole isolated system there can be no net change of momentum.

If Newton's third law is true, momentum conservation follows. But it is possible that momentum may be conserved for many bodies even if some of the forces are not Newtonian. In fact, as we shall see in Part IV, some forces are not Newtonian.

Here is one example in which the forces are not obviously Newtonian. Every once in a while a tremendous bright light flares up somewhere out in space—a supernova. The light gets dimmer exponentially, falling off by the factor $1/2$ every 55 nights (with the same half-life as the new radioactive element Californium). Compared to the millions of years light takes to reach us from a supernova, the light takes only a short period to die down. The supernova has burned out long before the light gets here.

When the light arrives here from a supernova, it gives us a slight shove. But nobody would think that we give the dead supernova a counter-shove at the same moment. If we think of forces of interaction between us and the supernova at the same moment, there is no reason to expect them to be equal and opposite.

The conservation of momentum is all right, however. What we must do is to include the light as one of the bodies in our description of the universe. When the light was emitted, the star gave it a shove and was given a shove backward. Some of the light took off toward us carrying momentum; and when it arrived here millions of years later, the light shoved on us and we shoved on it, so that as the light was absorbed here its momentum was transferred to us.

This description may not seem so farfetched if we return to the people sliding around the ice. This time we imagine them playing ball. The man throws the ball to the boy. When he throws it, he gives it momentum in one direction and he receives momentum in the opposite direction. Later on, when the boy catches the ball, the momentum is transferred from the ball to him. (Of course the mass of the ball is/* p.393 */ included with him after he catches it.) The changes in the momenta of the man and of the boy with the ball are equal and opposite. And the interaction between the man and the boy occurs with a time delay. The time delay is considerably shorter than that which occurs between the emission of light by a supernova and its absorption at the surface of the earth; nevertheless, it is an appreciable and measurable time delay. If we forget about the ball, the interaction between the man and the boy does not appear Newtonian; and momentum seems to be lost for a while, when the ball is in the air. But everything makes sense when we include the ball in the system; and in just the same way everything makes sense in the case of the earth and the supernova when we include the light.

Looking at light as a ball thrown across from man to boy helps to make the time delay in the interaction less mysterious; and it gives a sense of assurance that momentum is still conserved in the overall interaction. The ball-throwing scheme is a "model" for the transfer of light—a model in which we can use Newtonian interactions. In fact, light is not a ball—balls do not appear when thrown and disappear when stopped, but light does. So we should not take the model too literally. When we study interactions with light, magnetic fields, etc. in Part IV, we could continue to devise models to keep our description Newtonian in appearance; but the models are apt to be too complicated and to look artificial. We usually drop them and just hold on to the overall conservation of momentum.

By examining the emission and absorption of light (as we shall do to some extent in Part IV), we shall find that the idea that momentum is carried by light makes a consistent picture. We can, and indeed we must, extend the law of conservation of momentum beyond those interactions in which the momentum is solely carried by material objects. We must include the momentum traveling around in radiation. The inequality in the forces between earth and supernova occurs while momentum is moving in radiation. There are many other similar examples. The same sort of thing happens when radiation is emitted by one atom and absorbed by another. When the momentum in radiation is included, the conservation of momentum spans our universe.

// p.393 下部起为整宽特别栏目 ROCKETS（框线、居中标题），正文延续至 p.396；其中 p.394 为整页插图页（Fig. 22-19 与 22-20a），p.395 为整页插图页（Fig. 22-20b）。
#sidebar[
  #align(center)[#text(size: 1.15em, weight: "bold")[ROCKETS]]

  We can use the law of conservation of momentum to understand the motion of a rocket, and from this we can predict some of the requirements that have to be satisfied to put an earth satellite into orbit.

  First, let us imagine a man in a space suit moving in interplanetary space. There is no net force on him, so his velocity is constant. His mass is $m$, and in his hand he holds a small object of mass $Delta m$, which is moving through space at the same velocity that he is (Fig. 22-19). Now the man throws away the small mass $Delta m$ with a velocity $arrow(v)_"e"$ with respect to his original motion. Its momentum changes by an amount $(Delta m) arrow(v)_"e"$. According to the principle of conservation of momentum, the velocity $arrow(v)$ of the man undergoes a change in magnitude $Delta v$ in the opposite direction, and his momentum will change by an amount $m Delta v$, just equal in magnitude to the momentum change $(Delta m) v_"e"$ of the small object. Therefore

  $ m Delta v = (Delta m) v_"e" $

  and the man's speed changes by

  $ Delta v = (Delta m)/m v_"e". $

  This man is much like a rocket ship: he changes his momentum by throwing out mass. If he wants to increase his speed toward the east, he throws out mass to the west.

  In a rocket ship the mass thrown out is in the form of a stream of gas. The gas is shot out from the ship at a high exhaust velocity; and the momentum of the ship changes in the opposite direction. We must be careful to remember that $m$ is the mass of the ship _after_ the small mass $Delta m$ has been thrown out. It includes the fuel, the passengers, the casing—everything left on board.

  // p.394：整页插图页，无正文；两图占位按引用位置置于栏目内。
  // FIG 22-19: 线条插画（四幅场景，左侧四个钟面标 t、2t、3t、4t 刻度：第一、二幅宇航员匀速滑行，第三幅宇航员抛出小质量（标注 mass Δm thrown at this time）并画出"幽灵 ghost"以原速继续，第四幅人比 ghost 前进 (Δv)t、小质量落后 v_e t，底部标注 v_e t 与 (Δv)t 距离线），印刷页 p.394 上半页；原书图注全文：22-19 The successive positions of a man moving through outer space. He is shown at equal time intervals t. In the first two pictures he is moving with uniform velocity. In the third he throws away a small mass Δm, with a velocity v_e with respect to his original motion. In the next interval his ghost moves at the original speed, while he goes Δv = Δm/m v_e faster. He therefore ends up (Δv)t farther than the ghost. The small mass ends up v_e t behind the ghost.
  // 图来源：CeTZ 重绘 p.394
  #fig("22-19", fig-22-19())[The successive positions of a man moving through outer space. He is shown at equal time intervals $t$. In the first two pictures he is moving with uniform velocity. In the third he throws away a small mass $Delta m$, with a velocity $v_"e"$ with respect to his original motion. In the next interval his ghost moves at the original speed, while he goes $Delta v = (Delta m)/m v_"e"$ faster. He therefore ends up $(Delta v) t$ farther than the ghost. The small mass ends up $v_"e" t$ behind the ghost.]

  // FIG 22-20a: 坐标图（纵轴 m/m₀ 刻度 0–1.0，横轴 Speed v 刻度 0、v_e、2v_e、3v_e、4v_e、5v_e；不相连圆点为分次抛出质量的数据，下方平滑指数曲线，图中标注 "1/10 bursts" 与 "continuous ejection"），印刷页 p.394 下半页右侧；原书图注全文：22-20a A rocket throws out mass to gain speed. The fraction of the original mass remaining is plotted as a function of the speed v attained. This speed v is given as a multiple of the exhaust velocity v_e. The unconnected dots show the relation of the mass and speed when we throw out bursts of 1/10 the mass then present. The smooth curve slightly below shows this relation when mass is thrown out continuously—this is the exponential.
  // 图来源：CeTZ 重绘 p.394
  #fig("22-20a", fig-22-20a())[A rocket throws out mass to gain speed. The fraction of the original mass remaining is plotted as a function of the speed $v$ attained. This speed $v$ is given as a multiple of the exhaust velocity $v_"e"$. The unconnected dots show the relation of the mass and speed when we throw out bursts of $1/10$ the mass then present. The smooth curve slightly below shows this relation when mass is thrown out continuously—this is the exponential.]

  // p.395：整页插图页，仅 Fig. 22-20b。扫描左缘裁切使图号印作 "20b"，据 p.394 的 "22-20a" 与正文引用 "Fig. 22-20 (b)" 还原。
  // FIG 22-20b: 坐标图（Fig. 22-20(a) 起始段放大：纵轴 Fraction of mass remaining, m/m₀ 刻度 0.780–1.000，横轴 Speed v 刻度 0、1/9 v_e、2/9 v_e；Key 图例：⊙ 1/10 mass bursts、● 1/100 mass bursts、— 1/1000 mass bursts），印刷页 p.395 上部整幅；原书图注全文：20b The initial part of the graph of Fig. 22-20(a) shown on an expanded scale to indicate the differences between fuel ejection in bursts of 1/10 of the remaining mass, 1/100 of the remaining mass, and 1/1000 of the remaining mass. For the latter case, the points are so close together that they form a curve which is indistinguishable from the continuous ejection curve when plotted to this scale.
  // 图来源：CeTZ 重绘 p.395
  #fig("22-20b", fig-22-20b())[The initial part of the graph of Fig. 22-20(a) shown on an expanded scale to indicate the differences between fuel ejection in bursts of $1/10$ of the remaining mass, $1/100$ of the remaining mass, and $1/1000$ of the remaining mass. For the latter case, the points are so close together that they form a curve which is indistinguishable from the continuous ejection curve when plotted to this scale.]

  // p.396：栏目正文续。
  Let us find out what happens to a rocket that ejects mass at a constant exhaust velocity $v_"e"$ with respect to the rocket. How will the mass of the rocket decrease as it picks up speed? To get an idea of the relation between decreasing rocket mass and increasing rocket speed, we shall pretend that the gas is ejected in bursts. For instance, we might make each burst just equal to $1/10$ of the total mass $m_"t"$ of the rocket at the time the burst is ejected. Then at each burst $1/10 m_"t"$ is shot out and $9/10 m_"t"$ continues forward faster. We see then that $Delta m = 1/10 m_"t"$ and $m = 9/10 m_"t"$. When we divide the first equation by the second we find

  $ (Delta m)/m = 1/9 $

  in every burst. Also, as we found in the case of the man who threw away a small mass,

  $ Delta v = (Delta m)/m v_"e". $

  On combining these two equations we have

  $ Delta v = 1/9 v_"e". $

  This equation shows that we have chosen the bursts so that the change $Delta v$ in the speed is the same for each. In starting from zero, then, the speed $v$ of the rocket increases to $1/9 v_"e"$, then $2/9 v_"e"$, $3/9 v_"e"$, and so on with successive bursts.

  Now let's look at what happens to the mass of the rocket as the speed goes up. In each burst its mass changes from $m_"t"$ to $9/10 m_"t"$. Therefore, after the first burst it is $9/10 m_"o"$, where $m_"o"$ is the original total mass before the rocket was fired. After the second burst the mass is $9/10 times 9/10 m_"o"$ or $(9/10)^2 m_"o"$; after the third it is $(9/10)^3 m_"o"$, and so on. In Fig. 22-20 (a) we have plotted the fraction of the original mass left against the speed attained, measuring this speed as a multiple of $v_"e"$.

  The molecules of gas ejected by a rocket are such tiny masses compared with the mass $m$ that we may think of a continuous ejection of mass. Bursts of $1/10$ of the mass give a crude approximation to continuous ejection. But we can make better and better approximations by using bursts of $1/100$ of the mass, $1/1000$ of the mass, and so on. The graphs we then obtain [Fig. 22-20 (b)] are slightly different, but as the bursts get smaller the graphs get more nearly the same. For sufficiently small bursts—still far larger than individual molecules—we approach the single mathematical curve for continuous ejection. This curve, called the exponential curve, will tell us the relation between the speed we can hope to attain and mass left over.#footnote[The graphs show $m/m_"o"$ vs $v$, the relation between the fractional mass remaining and the speed. They do not show anything about the time taken. The final speed depends only on $v_"e"$ and the fraction of the original mass remaining. You can see that the time taken to burn the fuel does not affect the final speed, by imagining that the engine is turned off for a while. During that time the rocket coasts without changing speed.] The shape of the curve may look familiar to you: it is the same shape as the decay curve which tells the fraction of radioactive atoms left in a sample as time goes on (Fig. 8-5).

  We now can estimate how much of the mass of a rocket we must throw away to get an earth satellite into orbit. We already know that we need a satellite speed of about 8 km/sec for circular motion around the earth. To get this with the smallest loss of rocket mass, we should make the exhaust velocity $v_"e"$ just as high as possible. How large can we possibly make $v_"e"$? This depends on the fuel, and for chemical fuels we can at best get something like 3 km/sec. These chemical fuels are just not powerful enough to get us higher exhaust velocities. Furthermore, the maximum possible $v_"e"$ is probably not yet obtained in practice. Therefore, we shall use $v_"e" = 2$ km/sec. This corresponds to gas temperatures of better than 3000°C, and only skillful nozzle design prevents much of the gas from bombarding the rocket casing and vaporizing it.

  When $v_"e" = 2$ km/sec, $v \/ v_"e"$ for a rocket that would circle the earth is $8/2$, or 4. Referring again to Fig. 22-20(a), we see that at this velocity ratio the mass ratio, $m/m_"o"$, is 0.02, or $1/50$. Ninety-eight percent of the original mass has to be ejected so that the remaining 2 percent attains a velocity of 8 km/sec. In addition we have to get the rocket up to its orbit, forcing it up against air resistance and the gravitational pull of the earth. This means that we must eject still more mass; and only about $1/200$ of the original mass goes into orbit. You can see why it takes tons of rocket to get kilograms of satellite into orbit.
]

// p.397
// 章末习题栏目 FOR HOME, DESK, AND LAB（p.397–401，题 1–32；带 * 的题有书末答案，用 short-problem）。
#sidebar[
  #block(sticky: true)[#align(center)[#text(size: 1.15em, weight: "bold")[FOR HOME, DESK, AND LAB]]]

  + #short-problem("22-1")[You push a body with a force of 3 newtons for $1/2$ sec. What impulse do you give the body? (Section 1.)]

  + #short-problem("22-1")[How great is the impulse that gives an 8.00-kg mass a change in velocity of 4.00 m/sec? (Section 1.)]

  + #short-problem("22-1")[Suppose you throw a ball against a wall and catch it on the rebound. \
    #h(1em)\(a) How many impulses were applied to the ball? \
    #h(1em)\(b) Which impulse was the greatest? (Section 1.)]

  + A 3-kg body has been accelerated by a constant force of 12 newtons from 10 m/sec to 18 m/sec. \
    #h(1em)\(a) What impulse was given to the body? \
    #h(1em)\(b) How long was the force acting?

  + A constant force applied to a 2.0-kg object at rest moves it 4.0 m in 2.0 sec. What impulse was applied to the object?

  + A railroad freight car with a mass of $5.0 times 10^4$ kg is rolling along a level track at 0.30 m/sec (0.7 mi/hr). A rope trails behind it. \
    #h(1em)\(a) A reasonable estimate of the largest force you could apply to stop the car by pulling on the rope is 250 newtons. How long would it take you to bring the car to rest? \
    #h(1em)\(b) Ten meters from the point where you start pulling, another car is standing. Will there be a crash?

  + A 10-gm rifle bullet traveling at 850 m/sec is stopped in a sandbag and is found to have penetrated 20 cm of sand. \
    #h(1em)\(a) How great a force acted on the bullet? (Assume the force was constant.) \
    #h(1em)\(b) How long did it take for the bullet to come to rest?

  + #short-problem("22-2")[What average force is necessary to stop a hammer with 25 newton-sec momentum in 0.05 sec? (Section 2.)]

  + A man is at rest in the middle of a pond on perfectly frictionless ice. How can he get himself to shore?

  + An object with a mass of 10 kg moves along a straight line at a constant velocity of 10 m/sec. A constant force then acts on the object for 4.0 sec, giving it a velocity of $-2$ m/sec. \
    #h(1em)\(a) Calculate the impulse acting on the object. \
    #h(1em)\(b) What is the magnitude and direction of the force? \
    #h(1em)\(c) What is the momentum of the object before and after the force acts?

  + A body is made of two masses $m_1$ and $m_2$, 2.00 kg and 0.500 kg respectively, tied together by a light thread [Fig. 22-21 (a)]. It moves on a frictionless table starting from rest. We set it in motion by applying an impulse of 10 newton-sec to the body, but unfortunately the thread connecting $m_1$ and $m_2$ breaks during the course of the impulse [Fig. 22-21(b)]. As a result, $m_2$ goes off with great speed while $m_1$ at the end is only moving at a speed of 0.20 meters per second. \
    #h(1em)\(a) How big an impulse did $m_1$ receive? \
    #h(1em)\(b) How big an impulse did $m_2$ receive? \
    #h(1em)\(c) How fast is $m_2$ moving at the end of the impulse?

    // FIG 22-21: 线条图（两个带框面板 (a)(b)：(a) 桌面上两小车以 thread 相连，左车标 m₁ = 2 kg，右车标 m₂ = ½ kg，右车旁箭头与标注 impulse = 10 newton-seconds；(b) 线断开后左车 m₁ = 2 kg 以 v₁ = 20 cm/sec 向右运动，右车 m₂ = ½ kg 以 v₂ = ? 向右运动，车后画断线残段），印刷页 p.397 页底通栏；原书图注无编号前缀，图题全文：For Problem 11.（正文以 [Fig. 22-21 (a)]、[Fig. 22-21(b)] 引用，故编号取 22-21）
    // 图来源：CeTZ 重绘 p.397
    #fig("22-21", fig-22-21())[For Problem 11.]

  + #short-problem("22-2")[An impulse is applied to a moving object at an angle of 120° with respect to its velocity vector./* p.398 */ What is the angle between the impulse vector $arrow(bold(F)) Delta t$ and the change in momentum vector $Delta arrow(bold(p))$? (Section 2.)]

  + #short-problem("22-4")[In Fig. 22-12, how is diagram (b) constructed from diagram (a)? (Section 4.)]

  + #short-problem("22-4")[Two ice pucks initially at rest were driven apart by an explosion with velocities 5 cm/sec and $-2$ cm/sec. What is the ratio of their masses? (Section 4.)]

  + A 20-kg cart is moving with a velocity of 2.0 m/sec. A boy whose mass is 60 kg jumps off the cart. When he hits the ground, he is \
    #h(1em)\(a) moving at the same velocity as the cart \
    #h(1em)\(b) not moving relative to the ground \
    #h(1em)\(c) moving with twice the initial velocity of the cart. \
    In each case, what is the change in velocity of the cart?

  + Two heavy frictionless carts are at rest. They are held together by a loop of string. A light spring is compressed between them (Fig. 22-22). When the string is burned, the spring expands from 2.0 cm to 3.0 cm, and the carts move apart. Both hit the bumpers fixed to the table at the same instant, but cart _A_ moved 0.45 meter while cart _B_ moved 0.87 meter. What is the ratio of: \
    #h(1em)\(a) the speed of _A_ to that of _B_ after the interaction? \
    #h(1em)\(b) their masses? \
    #h(1em)\(c) the impulses applied to the carts? \
    #h(1em)\(d) the accelerations of the carts while the spring pushes them apart?

    // FIG 22-22: 线条图（上下两层轨道各一辆小车，上层为 cart A（斜线阴影载荷）与 cart B 以销连接，下层为分开后的两车；标注尺寸 0.87 m 与 0.45 m），印刷页 p.398 页底通栏；原书图注全文：22-22 For Problem 16.
    // 图来源：CeTZ 重绘 p.398
    #fig("22-22", fig-22-22())[For Problem 16.]

  + A proton (mass $1.67 times 10^(-27)$ kg) with a speed of $1 times 10^7$ m/sec collides with a motionless helium nucleus, and the proton bounces back with a speed of $6 times 10^6$ m/sec. The helium nucleus moves forward with a speed of $4 times 10^6$ m/sec after the bombardment. \
    #h(1em)\(a) Can you compute the mass of the helium nucleus? If so, what is it? \
    #h(1em)\(b) Can you compute the force that acted during the collision? If so, what is it? \
    #h(1em)\(c) If you answered "no" to either (a) or (b), be prepared to discuss in class why you gave this answer.

  + A stationary refrigerator car with mass $2.0 times 10^4$ kg is rammed by a loaded gondola car with mass $3.0 times 10^4$ kg. Before impact, the gondola car was going 1.0 m/sec. If they lock together, what is the new velocity?

  + An experimental rocket sled is slowed down by a scoop which dips into a trough of water. As shown in Fig. 22-23, the scoop is designed so that it ejects the water at right angles to the moving sled, and so that the water leaves the tubes with a speed equal to the speed of the sled at any instant. \
    #h(1em)\(a) What will be the change in momentum of a small mass of water $m$ ejected toward either side at the instant the sled is traveling with a speed $v$? \
    #h(1em)\(b) What is the change in momentum of the sled for each mass of water $m$ scooped up? \
    #h(1em)\(c) Is any advantage gained by ejecting half of the water from each side? Why not eject all of it from one side?

    // FIG 22-23: 线条图（轨道上火箭橇 sled 与水槽：水从上方管流入 scoop、以直角向上下喷出（标注 water ×3、scoop ×2、v⃗、1、2），注 "(tracks and rockets not shown)"），印刷页 p.399 左栏上部；扫描左缘裁切使图号印作 "-23"，据同页 "22-24" 与正文引用还原；原书图注全文：22-23 For Problem 19.
    // 图来源：CeTZ 重绘 p.399
    #fig("22-23", fig-22-23())[For Problem 19.]

  + An astronaut with a total mass $M$ (including his equipment) has been accidentally separated from his spacecraft and is at rest with respect to the ship at a distance $d$. His tank contains a mass $m_"o"$ of oxygen ($m_"o" << M$) and is equipped with a nozzle through which the gas can be very rapidly ejected at an average speed of $v$. He must/* p.399 */ release oxygen for propulsion to get back to the spacecraft but also needs oxygen for breathing. He breathes oxygen at a rate $R$. \
    #h(1em)\(a) If he releases an amount $m$ of oxygen for propulsion, what speed $V$ will he acquire? How long will it take him to reach the spacecraft? \
    #h(1em)\(b) How long can he breathe on the remaining oxygen? \
    #h(1em)\(c) If he is to return successfully to his craft, his breathing time, $t_"B"$, must be equal to (or greater than) his travel time $t_"T"$. What condition does this place on $m$? \
    #h(1em)\(d) Calculate how much oxygen the astronaut may safely release for propulsion if $M = 100$ kg, $m_"o" = 0.5$ kg, $d = 45$ m, $v = 50$ m/sec, and $R = 2.5 times 10^(-4)$ kg/sec.

  + #short-problem("22-5")[What is the direction of motion of the center of mass of the balls in Fig. 22-9 after the collision? (Section 5.)]

  + While two 1-kg carts are moving along together with a velocity of 0.5 m/sec, a spring pushes them apart. One of them continues with a velocity of 0.7 m/sec, with its direction of motion unchanged. \
    #h(1em)\(a) What is the velocity of the center of mass after the spring acts? \
    #h(1em)\(b) What is the velocity of the other cart after it is pushed by the spring?

  + A rocket is out in free space shooting out a stream of exhaust gases and picking up speed in the opposite direction. What happens to the center of mass of all the matter—that which is ejected and that which is left in the rocket?

  + In Fig. 22-24, the large ball came in at the top of the picture and the little ball at the bottom. As you see, a collision took place in the middle. \
    #h(1em)\(a) Draw the vectors which represent the change in the velocity of the large ball and the change in velocity of the small ball. Plot these vectors to the same scale and make sure that each one is in the right direction. \
    #h(1em)\(b) Are these changes of velocity opposite in direction? \
    #h(1em)\(c) Are they equal in magnitude? \
    #h(1em)\(d) If their magnitudes differ, what should be their ratio? \
    #h(1em)\(e) The mass of the large ball is 201 gm. What is the mass of the small ball?

    // FIG 22-24: 照片（multiple-flash 频闪照片，深色背景：大球自画面顶部进入、小球自底部进入，中部碰撞后分开），印刷页 p.399 右栏整栏；原书图注全文：22-24 For Problem 24.
    // 图来源：扫描裁剪 p.399
    #fig("22-24", image("/books/pssc-physics-2e/figures/fig22-24.png", width: 100%))[For Problem 24.]

  + A 2.0-kg brick with no horizontal motion is dropped on a 2.0-kg cart moving across a frictionless table at 0.40 meter/sec. \
    #h(1em)\(a) What is the change in velocity of the cart? \
    #h(1em)\(b) What is the velocity of the center of mass of the system composed of cart and brick before the brick is dropped?

  + An explosion blows a rock into three parts. Two pieces go off at right angles to each other, a 1.0-kg/* p.400 */ piece at 12 m/sec and a 2.0-kg piece at 8.0 m/sec. The third piece flies off at 40 m/sec. \
    #h(1em)\(a) Draw a diagram to show the direction in which the third piece goes. \
    #h(1em)\(b) What is its mass?

  + The system shown in Fig. 22-25 consists of a 5.0-kg frame with a 1.0-kg and a 4.0-kg mass in the middle. At either end of the frame are stops made of putty. The two masses and the frame are mounted on Dry Ice pucks. (The mass of the Dry Ice is included in the values given above.) The center of mass of the whole system is at the center of the frame. An explosion pushes the two masses apart. The 1.0-kg mass goes off with a speed of 12 m/sec. Eventually each mass is trapped by the putty. \
    #h(1em)\(a) What is the speed of the 4.0-kg mass immediately after the explosion? \
    #h(1em)\(b) Where is the center of mass of the whole system after 1 sec? After 2 sec? \
    #h(1em)\(c) What is the velocity of the frame and the attached masses after 100 sec? \
    #h(1em)\(d) Describe the motion qualitatively from the time of explosion to 100 sec. \
    #h(1em)\(e) How far does the frame move?

    // FIG 22-25: 线条图（桌面上的框架：中央 1 kg 与 4 kg 两个质量、两端 putty 挡块，中央双向箭头与标注 v = 12 m/sec，四角支承点），印刷页 p.400 右栏上部；原书图注全文：22-25 For Problem 27.
    // 图来源：CeTZ 重绘 p.400
    #fig("22-25", fig-22-25())[For Problem 27.]

  + A 20-kg car stands at rest on an 80-kg platform as shown in Fig. 22-26. The car can be driven along the platform by a motor and the platform, mounted on rollers, is free to move along the laboratory floor substantially without friction. A stroboscopic camera records any motions that occur. \
    When the motor is turned on, a study of the photograph shows that over a period of 3.0 sec the platform acquired a velocity of 0.30 m/sec. \
    #h(1em)\(a) What does the same photograph show for the velocity of the car at the end of the 3.0-sec period? \
    #h(1em)\(b) With what force did the wheels of the car push against the platform? \
    #h(1em)\(c) What was the relative velocity of the car along the platform at the end of the 3.0 sec? \
    #h(1em)\(d) If you know only the relative motion of the car along the platform, what force would you calculate was needed to give the car this velocity in 3.0 sec? Can you explain why the force you calculate here is different from the one you found in Part (b)?

    // FIG 22-26: 线条图（台车 car 置于装滚轮的长平台 platform 上，平台下一台照相机以三脚架向上拍摄），印刷页 p.400 右栏中部；原书图注全文：22-26 For Problem 28.
    // 图来源：CeTZ 重绘 p.400
    #fig("22-26", fig-22-26())[For Problem 28.]

  + #short-problem("22-6")[What happens to the momentum of a car when it comes to a stop? (Section 6.)]

  + A double star consists of two large masses that attract each other gravitationally. By observing the motion of both masses, we can see that they rotate around each other. \
    #h(1em)\(a) What do you think happens to the momentum of each of the masses in a double star as time goes on? Explain your answer. \
    #h(1em)\(b) When observed carefully, the bright star Sirius seems to wobble about, instead of having a uniform motion of the center of mass. From this and other evidence astronomers believe that Sirius has a dark companion. It is really a double star. How does this explain the peculiar observed motion?

  + #short-problem("22-7")[Consider a collision between two particles in which light is emitted in a given direction. Since light exerts a pressure, it must have momentum. If the overall momentum (including the momentum of the light) is conserved, are the forces of interaction between the two particles equal and opposite? (Section 7.)]

  + Figure 22-27 shows the hypothetical force-time graphs between two bodies; $F_(1-2)$ and $F_(2-1)$ are the forces with which the two bodies act on each other. \
    #h(1em)\(a) Is the total final momentum different from the total initial momentum? \
    #h(1em)\(b) Is momentum conserved throughout the collision?

    // p.401：本页自 Fig. 22-27 图起，右栏为 FURTHER READING。
    // FIG 22-27: 坐标图（纵轴 F 上端标 +、下端标 −，0 在轴中部；横轴 t；轴上一个矩形脉冲 F₁₋₂ 在轴上方、另一个 F₂₋₁ 在轴下方（下标 1-2、2-1），两矩形等宽），印刷页 p.401 左栏上部；扫描左缘裁切使图号印作 "-27"，据正文引用 Figure 22-27 还原；原书图注全文：22-27 For Problem 32.
    // 图来源：CeTZ 重绘 p.401
    #fig("22-27", fig-22-27())[For Problem 32.]
]

// p.401：FURTHER READING
=== FURTHER READING

These suggestions are not exhaustive but are limited to works that have been found especially useful and at the same time generally available.

BONDI, HERMANN, _Relativity and Common Sense._ Doubleday Anchor, 1964: Science Study Series. (Chapters 1, 2, 3, and 4)

HOLTON, G., and ROLLER, D. H. D., _Foundations of Modern Physical Science._ Addison-Wesley, 1958. Conservation of momentum. (Chapter 17)
