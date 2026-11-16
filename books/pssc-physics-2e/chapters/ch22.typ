= Momentum and the Conservation of Momentum
#import "/common/series.typ": *

// p.378
== Impulse

Try to make a baseball and a 16-lb shot go at the same speed. As you know, it is a lot harder to get the shot going. If you apply a constant force $arrow(bold(F))$ for a time $Delta t$, the change in velocity is given by $m Delta arrow(bold(v)) = arrow(bold(F)) Delta t$. So, in order to get the same $Delta arrow(bold(v))$, the product $arrow(bold(F)) Delta t$ must be greater the greater the mass $m$ you are trying to accelerate.

To start a 16-lb shot from rest and give it the same final velocity as a baseball (also started from rest), we must push either harder or longer. What counts is the product $arrow(bold(F)) Delta t$. This product $arrow(bold(F)) Delta t$ is the natural measure of how hard and how long we push to change a motion. It is called the impulse of the force.

We can exert a given impulse in many different ways: a big force for a short time, a smaller force for a longer time, or even a force that changes while it acts. In Fig. 22-1 we have plotted a constant force $F$ against the time it acts. The plot is just a horizontal straight line of height $F$ above the time axis and of length $Delta t = t_2 - t_1$ equal to the time during which the force acts. The area of the rectangle under this line is $F Delta t$, the size of the impulse in the time interval. (The direction of the impulse is the same as that of the force.) For any constant force acting for any time interval, we can always get the magnitude of the impulse as the area under the force-time curve for this time interval and the direction is the direction of the force.

Now suppose the force changes from the constant value $arrow(bold(F))_1$ to the constant value $arrow(bold(F))_2$. For a time $Delta t_1$ the force is constant and the impulse is $arrow(bold(F))_1 Delta t_1$. This impulse makes the change $m (Delta arrow(bold(v)))_1$ in the motion. In the next time interval, $Delta t_2$, the force is again constant, this time $arrow(bold(F))_2$, and there is an impulse $arrow(bold(F))_2 Delta t_2$ which results in the change $m (Delta arrow(bold(v)))_2$ in the motion. That is,

$ arrow(bold(F))_1 Delta t_1 = m (Delta arrow(bold(v)))_1 $

and

$ arrow(bold(F))_2 Delta t_2 = m (Delta arrow(bold(v)))_2 $

If we add these two statements vectorially we get

$ arrow(bold(F))_1 Delta t_1 + arrow(bold(F))_2 Delta t_2 = m (Delta arrow(bold(v)))_1 + m (Delta arrow(bold(v)))_2 \
  = m[(Delta arrow(bold(v)))_1 + (Delta arrow(bold(v)))_2] $

Thus, the total impulse during $Delta t = Delta t_1 + Delta t_2$ just equals the mass times the total change in vector velocity that occurs during $Delta t$.

// p.379
// FIG 22-1: 线条图（恒力 F 对时间作图，纵轴 Force (newtons)、横轴 Time (seconds)，矩形高 F、宽 Δt = t₂ − t₁，阴影面积 FΔt），印刷页 p.379 左栏；原书图注全文：22-1 A constant force F is plotted against time for the interval t₂ − t₁ = Δt. The area FΔt under the curve gives the impulse of this force in time Δt.
#todofig("22-1")[A constant force $F$ is plotted against time for the interval $t_2 - t_1 = Delta t$. The area $F Delta t$ under the curve gives the impulse of this force in time $Delta t$.]

When we deal with a continuously varying force we can still obtain the total impulse by adding up all the impulses in short time intervals. We can take each time interval so short that $arrow(bold(F))$ is essentially constant during it. Then the total impulse, which is the sum of all the $arrow(bold(F)) Delta t$'s, gives the total change $m Delta arrow(bold(v))$ in the motion.

When the force changes magnitude but always points in the same direction, we can add the impulses up by finding the area under the F-t curve. A simple case is shown in Fig. 22-2, and an example in which the force changes continuously in Fig. 22-3. If the force changes direction, however, this graphical method is not enough. We must add the little impulses $arrow(bold(F)) Delta t$ in their correct directions, using vector addition to find the total impulse. If the first little impulse occurs at time $t$, when the moving object has velocity $arrow(bold(v))$, and the final impulse occurs at time $t'$, when the object has velocity $arrow(bold(v))'$, then

$ "total impulse" = m(arrow(bold(v))' - arrow(bold(v))) = m arrow(bold(v))' - m arrow(bold(v)). $

(We shall often use the symbol $'$, which is read "prime," to distinguish a quantity at a later time from that same quantity at an earlier time.)

// p.379 左栏末 "…the size of the forces" 与右栏首 "which act during the collision…" 为同一句跨栏续接，按阅读顺序合并。
Often a large force acts only for a very short time interval. Think what happens when you hit a tennis ball with a racket, or when two steel balls collide. Without the most elaborate equipment it is very hard to tell the size of the forces which act during the collision. But the total impulse of the force is easily found by observing the net change in $m arrow(bold(v))$. Forces which act for a short time and for which only the product $arrow(bold(F)) Delta t$ is known are called impulsive forces.

// FIG 22-2: 线条图（阶梯状力-时间图，纵轴 Force、横轴 Time，前段高 F₁ 历时 Δt₁、后段高 F₂ 历时 Δt₂，阴影面积为总冲量），印刷页 p.379 右栏；原书图注全文：22-2 The force is F₁ in the time interval Δt₁, and changes to F₂ in time interval Δt₂. If the direction does not change, the total impulse in time Δt₁ + Δt₂ is F₁Δt₁ + F₂Δt₂, the shaded area under the curve.
#todofig("22-2")[The force is $F_1$ in the time interval $Delta t_1$, and changes to $F_2$ in time interval $Delta t_2$. If the direction does not change, the total impulse in time $Delta t_1 + Delta t_2$ is $F_1 Delta t_1 + F_2 Delta t_2$, the shaded area under the curve.]

// FIG 22-3: 线条图（连续变化的力-时间曲线，纵轴 Force、横轴 Time，标出小矩形阴影面积 FΔt 与短间隔 Δt），印刷页 p.379 右栏下部；原书图注全文：22-3 When the force is continuously changing, we can break up the area under the F-t curve into a large number of small areas that are nearly rectangles. (See shaded area.) Each such area FΔt is a little impulse. The total impulse is the sum of all these small impulses. Therefore, as long as the force points in the same direction, the area under the curve is the total impulse.
#todofig("22-3")[When the force is continuously changing, we can break up the area under the F-t curve into a large number of small areas that are nearly rectangles. (See shaded area.) Each such area $F Delta t$ is a little impulse. The total impulse is the sum of all these small impulses. Therefore, as long as the force points in the same direction, the area under the curve is the total impulse.]

// p.380
// FIG 22-4: 照片（高速摄影：网球拍击球瞬间，球与拍面大幅变形），印刷页 p.380 左栏；原书图注全文：22-4 This high-speed photograph shows a familiar example of an impulsive force. Notice the large distortion of the racket and the ball. (Courtesy: Harold E. Edgerton.)
#todofig("22-4")[This high-speed photograph shows a familiar example of an impulsive force. Notice the large distortion of the racket and the ball. (Courtesy: Harold E. Edgerton.)]

== Momentum

Suppose we apply the same impulse to two quite different objects, say a baseball and a 16-lb shot, both initially at rest. Since the initial value of the quantity $m arrow(bold(v))$ is zero in each case, and since equal impulses are applied, the final values $m arrow(bold(v))'$ will be equal for the baseball and the shot. Yet, because the mass of the shot is so much greater than the mass of the baseball, the velocity of the shot will be very much less than the velocity of the baseball. The product $m arrow(bold(v))$, then, is quite a different measure of the motion than simply $arrow(bold(v))$ alone, but it will prove to be of utmost importance in physics. We call it the momentum of the body, and measure it in kilogram-meters per second. Because we shall use momentum often, we introduce the symbol $arrow(bold(p))$ to represent the momentum of a body:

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
#todofig("22-5")[On a frozen pond a 50-kg boy pushes on 80-kg man hard enough to give him a speed of 0.25 m/sec. The boy moves off at 0.40 m/sec.]

== Changes in Momentum when Two Bodies Interact

A boy and a man are standing next to each other on a smooth sheet of ice. The boy shoves the man and they both start to move, sliding away in opposite directions with the boy moving away somewhat faster than the man. If we perform such experiments, we find that whenever two people are at rest and one pushes the other, they go off in opposite directions. We also find that their speeds are inversely proportional to their masses. For example, if a 50-kg boy shoves an 80-kg man hard enough so that the man goes off at .25 m/sec, we find that the boy goes off in the opposite direction at .40 m/sec (Fig. 22-5).

These experimental facts are most easily expressed in terms of the momentum of the man and the momentum of the boy. The momentum of the man is $m v = 80 "kg" times 0.25 "m/sec" = 20 "kg-m/sec"$, and the momentum of the boy in the opposite direction is $m v = 50 "kg" times 0.40 "m/sec"/* p.382 */ = 20 "kg-m/sec"$. After the shove their momenta are equal in magnitude and opposite in direction.

// 图 22-6 原书印于 p.382 左栏页首（在跨页续句之前），按内容顺序置于引用段之后；图 22-7 原书跨双栏印于 p.382 页底。
// FIG 22-6: 照片（两个 Dry Ice pucks，中间夹一根用线扎住的压缩弹簧），印刷页 p.382 左栏上部；原书图注全文：22-6 The apparatus used to show a simple kind of explosion. A compressed spring is held between two Dry Ice pucks. The spring is screwed to the larger puck and secured by a thread.
#todofig("22-6")[The apparatus used to show a simple kind of explosion. A compressed spring is held between two Dry Ice pucks. The spring is screwed to the larger puck and secured by a thread.]

With Dry Ice pucks we can perform an accurate experiment of the kind that we have been describing. We screw one end of a spring to the edge of one puck; we bend the spring and tie the ends together with a thread (Fig. 22-6). Then we put a second puck close to the first, as shown in the figure. When the thread is broken, the spring will snap out and shove the second puck away. When the two pucks are at rest on a level glass plate, we burn the thread and see what happens when the spring "explodes." The subsequent motion of the pucks is shown in Fig. 22-7.

In this experiment the mass of the large puck, including the spring mounted on it, was 3.9 kg, and the mass of the small puck was 2.0 kg. A glance at the picture shows that the two pucks went off in different directions. In each interval between flashes of the light the small puck moves farther than the large one. The small puck must have been given a higher velocity than the large one. By making measurements on the photograph you can tell that the small puck was moving at 0.48 m/sec after the shove, and the large puck was moving at 0.24 m/sec. The momentum of the small puck was $m v = 2.0 "kg" times 0.48 "m/sec" = 0.96 "kg-m/sec"$ to the right, while the momentum of the large puck was $m v = 3.9 "kg" times 0.24 "m/sec" = 0.94 "kg-m/sec"$ to the left. Within experimental accuracy these momenta are equal and opposite.

By observing the motions of two bodies starting from rest and interacting with each other, we find time after time that the resulting changes in momentum are equal and opposite. It does not matter what produces the forces of interaction. They may arise from our muscles, from a distorted spring, or from a chemical explosion.

Take a chemical explosion as another example. When a man fires a rifle, the gases from the explosives exert violent forces inside the barrel. The bullet is pushed out in one direction and the rifle is pushed back in the other. We can show that the rifle's momentum and the bullet's momentum are equal and opposite: we suspend the rifle on long strings, take suitable flash photographs of the bullet, and time the very much slower motion of the recoiling rifle. In ordinary use the recoil velocity of the gun is rapidly/* p.383 */ decreased by an impulse from the man's shoulder, and a later measurement of its momentum does not show the equality and opposition so directly.

// p.382 末 "rapidly de-" 与 p.383 右栏首 "creased by an impulse…" 为跨页断字，按断字还原规则合并为 "decreased"，行内标 /* p.383 */。
// FIG 22-7: 频闪照片（multiple-flash，弹簧弹开后两冰球向相反方向运动的多重曝光，下方有厘米刻度尺），印刷页 p.382 页底跨双栏；原书图注全文：22-7 A multiple-flash picture of the motion of the two pucks after being pushed apart by the spring. The flash rate was 4 per second, and the scale is in centimeters.
#todofig("22-7")[A multiple-flash picture of the motion of the two pucks after being pushed apart by the spring. The flash rate was 4 per second, and the scale is in centimeters.]

// 以下为 p.383 内容（页界 /* p.383 */ 已标在上段跨页续句处）。
// FIG 22-8: 频闪电影帧（七幅放大画面，等质量台球对心碰撞，入射球停下、被撞球以同样速度前进；带刻度尺），印刷页 p.383 左栏；原书图注全文：22-8 Enlarged movie frames showing a head-on collision between two billiard balls of equal mass. The time interval between pictures is 1/24 second; the scale is in centimeters. Notice that all of the momentum of the incident ball is transferred to the ball initially at rest.
#todofig("22-8")[Enlarged movie frames showing a head-on collision between two billiard balls of equal mass. The time interval between pictures is $1/24$ second; the scale is in centimeters. Notice that all of the momentum of the incident ball is transferred to the ball initially at rest.]

So far we have examined only cases in which both of the interacting bodies were originally at rest. What can we say about the changes in the momenta of two interacting bodies when one or both are originally in motion?

In Fig. 22-8 a moving billiard ball collides with a billiard ball at rest. The incident ball stops and the ball it hits goes off with the same velocity with which the incident ball came in. The two billiard balls have the same mass. Therefore, the momentum of the second ball after the collision is the same as that of the incident ball before collision. The incident ball has lost all its momentum, and the ball it struck has gained exactly the momentum which the incident ball lost. The changes in momentum are again equal and opposite.

The collision illustrated in Fig. 22-8 is a very special one: the incident billiard ball hit the ball at rest head on. Usually one billiard ball hits another somewhere on the side, and the two balls go off in different directions. Such a collision is illustrated in Fig. 22-9. In the picture the ball originally in motion came in at the bottom. After the collision, as we should expect, one ball goes off to the right; the other goes off to the left.

The flash photograph shows the speeds and directions of the balls both before and after collision. The speeds are measured by the distances the balls travel between flashes. Using these measured speeds and the observed directions of motion, we find the velocity vectors, $arrow(bold(v))_1$, $arrow(bold(v))_1'$, and $arrow(bold(v))_2'$, representing the velocity of the first ball before and after the collision and that of the second ball after the collision. Then we obtain the momenta of the balls by multiplying the vector velocities by the masses: $arrow(bold(p)) = m arrow(bold(v))$ for each ball. Because the masses of the balls here are equal, using $arrow(bold(p))$ instead of $arrow(bold(v))$ just changes the scale in this case. In Fig. 22-10 (a) we have plotted the momentum vectors $arrow(bold(p))_1$, $arrow(bold(p))_1'$ and $arrow(bold(p))_2'$, representing the momentum of the incident ball before the collision, and the momentum of each ball after the collision. (When the second ball was at rest before the collision, it had no momentum.)

// p.384
// FIG 22-9: 频闪照片（偏心碰撞，点纹球自下方进入撞击静止条纹球，两球分开；闪频 30/秒，每球质量 173 grams），印刷页 p.384 左栏上部照片、图注在右栏上部；原书图注全文：22-9 A multiple-flash photograph (flash rate 30 per second) of an off-center collision between two balls, each of mass 173 grams. The dotted ball entered at the bottom of the picture and struck the striped ball at rest. (The camera was pointed straight down and the balls were moving horizontally.) To get the velocities and momenta diagramed in Fig. 22-10, we used the fact that the photograph is about 1/2 actual size. Could this approximation affect the conclusion that Δp₁ = −Δp₂?
#todofig("22-9")[A multiple-flash photograph (flash rate 30 per second) of an off-center collision between two balls, each of mass 173 grams. The dotted ball entered at the bottom of the picture and struck the striped ball at rest. (The camera was pointed straight down and the balls were moving horizontally.) To get the velocities and momenta diagramed in Fig. 22-10, we used the fact that the photograph is about $1/2$ actual size. Could this approximation affect the conclusion that $Delta arrow(bold(p))_1 = - Delta arrow(bold(p))_2$?]

// FIG 22-10: 矢量图（(a) 碰撞前后各球动量矢量 p₁、p₁′、p₂′；(b) 矢量相减求 Δp₁，虚线为合矢量；动量标尺 0–0.30 kg-m/sec，数值 .559、.247、.481 kg-m/sec），印刷页 p.384 页底跨双栏大图、图注在右栏中部；原书图注全文：22-10 Below: (a) The vectors representing the momenta of the balls in Fig. 22-9. The value p₁ is the original momentum of the dotted ball; p₁′, its momentum after the collision; and p₂′, the momentum acquired by the ball originally at rest. In (b) we obtain Δp₁ = p₁′ − p₁ graphically. We subtract p₁ from p₁′ by drawing −p₁ from the head of p₁′; then drawing the resultant (shown dashed in the figure). Note that Δp₁ is closely equal and opposite to Δp₂ = p₂′.
#todofig("22-10")[Below: (a) The vectors representing the momenta of the balls in Fig. 22-9. The value $arrow(bold(p))_1$ is the original momentum of the dotted ball; $arrow(bold(p))_1'$, its momentum after the collision; and $arrow(bold(p))_2'$, the momentum acquired by the ball originally at rest. In (b) we obtain $Delta arrow(bold(p))_1 = arrow(bold(p))_1' - arrow(bold(p))_1$ graphically. We subtract $arrow(bold(p))_1$ from $arrow(bold(p))_1'$ by drawing $-arrow(bold(p))_1$ from the head of $arrow(bold(p))_1'$; then drawing the resultant (shown dashed in the figure). Note that $Delta arrow(bold(p))_1$ is closely equal and opposite to $Delta arrow(bold(p))_2 = arrow(bold(p))_2'$.]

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
#todofig("22-11")[A multiple-flash photograph of a collision between two balls—one of mass 201.1 gm and the other 85.4 gm. Again the flash rate was 30 per second and the setup was the same as that described in Fig. 22-9. Both balls were initially in motion and entered from the top of the picture.]

// FIG 22-12: 线条图（三面板矢量图：(a) 速度矢量 v⃗₂、v⃗₁ 自上方进入相交，碰后为 v⃗₂′、v⃗₁′，标尺 $vec(v)$ ("m/sec") 0–4；(b) 动量矢量 p⃗₂、p⃗₁ 与碰后 p⃗₂′、p⃗₁′，标尺 $vec(p)$ ("kg-m/sec") 0–0.50；(c) 矢量加法，左：p⃗₁ 与 p⃗₂ 首尾相接，竖排标注 $1/2 arrow(bold(p))_2 + 1/2 arrow(bold(p))_1 = 1/2 arrow(bold(P))$，右：p⃗₁′ 与 p⃗₂′ 首尾相接，竖排标注 $1/2 arrow(bold(p))_1' + 1/2 arrow(bold(p))_2' = 1/2 arrow(bold(P))$，标尺 ("kg-m/sec") 0–0.50），印刷页 p.386 页底跨双栏；原书图注以 "22-12" 开头，编号前缀由组件补出。图注全文：22-12 Below: (a) The velocity vectors of the balls shown in Fig. 22-11. The subscript "1" refers to the smaller ball, and "2" to the larger. The primes indicate velocities and momenta after the collision. (b) The momentum vectors before and after the collision. (c) On the left we have added the momenta before the collision. On the right we have done the same for the momenta after. As you can see, p⃗₁ + p⃗₂ = p⃗₁′ + p⃗₂′. In fact, when we made the original drawing, they were equal within about 1 part in 200.
#todofig("22-12")[Below: (a) The velocity vectors of the balls shown in Fig. 22-11. The subscript "1" refers to the smaller ball, and "2" to the larger. The primes indicate velocities and momenta after the collision. (b) The momentum vectors before and after the collision. (c) On the left we have added the momenta before the collision. On the right we have done the same for the momenta after. As you can see, $arrow(bold(p))_1 + arrow(bold(p))_2 = arrow(bold(p))_1' + arrow(bold(p))_2'$. In fact, when we made the original drawing, they were equal within about 1 part in 200.]

// p.385 末断词 "colli-" 与 p.387 首 "sions" 属同一词 "collisions"；p.386 整页为图 22-11、22-12 与图注，无正文，故行内连续两个页界标记（断词还原为完整词，标记置于断点处）。
Let us try one more kind of collision: one where the two colliding masses stick together and continue as a unit after the collision. Figure 22-13 shows a collision between a golf ball and a putty ball. The golf ball had a mass of 45.7 gm, and the putty ball, originally at rest, had a mass of 69.7 gm. The combined mass of the two balls stuck together after the collision was therefore 115.4 gm. This total mass was 2.53 times the mass of the incident ball. By measuring the ratio of the incident and final velocities in the flash photograph, you will find that the incident velocity was about 2.53 times the final velocity. Therefore, the final momentum was just equal to the initial momentum.

From now on we shall assume the conservation of momentum for two interacting bodies. We consider it to be a general law based on experience. Indeed, the kind of experience which we have summarized in our discussion here is the kind that originally led to the conservation law. Because the laws of collisions were of such obvious importance for the development of mechanics, in 1668 the Royal Society of London (then only eight years old) initiated an investigation into the problem. Three able men produced almost similar solutions: John Wallis, an English mathematician; Sir Christopher Wren, the English scientist and architect who designed St. Paul's; and Christian Huygens, a Dutch physicist. Wallis was first, and so he gets the credit for the general principle of conservation of momentum.

In a paper published in 1669, and later in his book "Mechanica" (1670), Wallis developed fairly clear ideas of impulse and momentum and the connection between them. He believed that an impulse which started one body toward another would give the same momentum to the single body or to the two bodies combined after collision. He thus arrived at the conservation of momentum for one kind of collision. He also argued that conservation applied to other/* p.386 *//* p.387 */ collisions. All his arguments really involve assumptions about the forces or impulses between the colliding bodies. The French physicist Mariotte demonstrated these conclusions by a series of experiments on pendulums that could strike one another. Huygens made similar experiments, and other experiments in which hard spheres in close contact were struck by a similar sphere moving in a straight-line groove. In the "Principia" Newton described these and his own careful experiments. The law of conservation of momentum was established as one of the foundations of modern physics.

// FIG 22-13: 照片（闪光照片：高尔夫球自左进入撞上 putty ball，两球结合在一起向右运动，多重影像），印刷页 p.387 顶部跨双栏大照片、图注全宽三行；原书图注以 "22-13" 开头，编号前缀由组件补出。图注全文：22-13 A flash photograph of a collision between a golf ball and a putty ball. The golf ball moved in from the left and struck the putty ball. The two balls moved off to the right, stuck together. Measure the ratio of the incident and final speeds yourself, and check them against the calculation in the text.
#todofig("22-13")[A flash photograph of a collision between a golf ball and a putty ball. The golf ball moved in from the left and struck the putty ball. The two balls moved off to the right, stuck together. Measure the ratio of the incident and final speeds yourself, and check them against the calculation in the text.]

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
#todofig("22-14")[The collision of Fig. 22-13 with the positions of the center of mass marked and numbered to correspond to the positions of the two balls at the time of each flash. The center of mass is located from $m_1 x_1 = m_2 x_2$, using the data of the text. You can see that the center of mass moves along at constant velocity through the collision.]

A more interesting collision is shown in Fig. 22-15. This is just the collision shown in Fig. 22-11 between two balls of masses 201.1 gm and 85.4 gm. Again we have marked and numbered the position of the center of mass for each flash. Even in this more complicated case, the center of mass continues right through the collision with constant velocity, along a perfectly straight line.

Clearly, the center of mass is a very special point. Let us move with that point, wherever it goes, and observe the motions of the two interacting balls, $m_1$ and $m_2$, in the frame of reference in which the center of mass is at rest. To get the velocities of the balls relative to the center of mass, we must subtract the velocity of the center of mass from the velocities of each of the balls. These velocities can be measured on Fig. 22-15 and are shown in Fig. 22-16 (a). As seen from the center of mass, the velocities $arrow(bold(V))_1$ and $arrow(bold(V))_2$ of the balls before collision are exactly opposite in direction and their magnitudes are inversely proportional to the masses. The same is true of the velocities $arrow(bold(V))_1'$ and $arrow(bold(V))_2'$ after the collision. Multiplying each of the velocities by the corresponding mass, we get the momentum diagram shown in Fig. 22-16 (b). It is clear that the momenta of $m_1$ and $m_2$ are equal/* p.389 */ and opposite: the total momentum of the balls, in the center-of-mass frame of reference, is always zero.

// 图 22-15 原书印于 p.389 左栏上部（照片），图注在照片下方左栏；图 22-16 原书印于 p.389 右栏上部（矢量图），图注在图下方右栏。按内容顺序一并置于引用段之后。
// FIG 22-15: 照片（Fig. 22-11 同一碰撞的频闪照片，标出每幅闪光时的质心位置 x 记号），印刷页 p.389 左栏上部；原书图注以 "22-15" 开头，编号前缀由组件补出。图注全文：22-15 The collision of Fig. 22-11, showing the position of the center of mass at the time of each flash. The two balls had a mass ratio of about 7 to 3, so the distances between each ball and the center of mass are in the ratio of 3 to 7. Again the center of mass moves at constant velocity, quite undisturbed by the collision.
#todofig("22-15")[The collision of Fig. 22-11, showing the position of the center of mass at the time of each flash. The two balls had a mass ratio of about 7 to 3, so the distances between each ball and the center of mass are in the ratio of 3 to 7. Again the center of mass moves at constant velocity, quite undisturbed by the collision.]

// FIG 22-16: 线条图（上下两部分：(a) 速度矢量图，标尺 $arrow(bold(v))$ ("m/sec") 0–4，"initial velocities"：$arrow(bold(V))_1 = arrow(bold(v))_1 + (- arrow(bold(v))_c)$ 与 $arrow(bold(V))_2 = arrow(bold(v))_2 + (- arrow(bold(v))_c)$（图中画成 v₁ 与 −v_c 首尾相接、v₂ 与 −v_c 首尾相接），"final velocities"：$arrow(bold(V))_2'$、$arrow(bold(V))_1'$ 同样由 v₂′/−v_c、v₁′/−v_c 合成；(b) 动量矢量图，标尺 $arrow(bold(P))$ ("kg-m/sec") 0–0.50（图中轴标作大写 P），"initial momenta"：P⃗₁ 与 P⃗₂ 反向共线交于 cm 点，"final momenta"：P⃗₂′ 与 P⃗₁′ 反向共线过 cm 点），印刷页 p.389 右栏上部；原书图注以 "22-16" 开头，编号前缀由组件补出。图注全文：22-16 (a) The velocity vectors of the balls and of the center of mass, measured from Fig. 22-15 and plotted. The subscript "1" refers to the smaller ball, and "2" refers to the larger. The primes indicate velocities after the collision. The vectors marked with capital letters are the velocities of the balls from the frame of reference of the center of mass. They are found by subtracting the velocity of the center of mass from the velocities of the balls. They are opposite in direction and the ratio of their magnitudes is just the inverse of the ratio of the masses of the corresponding balls. (b) The products mV, the momenta relative to the center of mass, are shown. They are equal in magnitude and opposite in direction, both before the collision and after the collision. The total momentum relative to the center of mass is always zero.
#todofig("22-16")[(a) The velocity vectors of the balls and of the center of mass, measured from Fig. 22-15 and plotted. The subscript "1" refers to the smaller ball, and "2" refers to the larger. The primes indicate velocities after the collision. The vectors marked with capital letters are the velocities of the balls from the frame of reference of the center of mass. They are found by subtracting the velocity of the center of mass from the velocities of the balls. They are opposite in direction and the ratio of their magnitudes is just the inverse of the ratio of the masses of the corresponding balls. (b) The products $m V$, the momenta relative to the center of mass, are shown. They are equal in magnitude and opposite in direction, both before the collision and after the collision. The total momentum relative to the center of mass is always zero.]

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
#todofig("22-17")[A multiple-flash photograph ($1/30$ second between flashes) of a moving wrench. The black cross marks its center of mass.]

When the two masses interact only with each other, we know that the total momentum is constant. So we also conclude that the velocity of the center of mass never changes. The center of mass acts like a single body with no net force on it. It moves in accord with Galileo's principle of inertia. Since there is no force acting from the outside—only the interaction of $m_1$ with $m_2$—it is pleasing to find that the two interacting masses do act like a single body in this respect.

== The Conservation of Momentum in General

In this chapter we have seen many examples of the conservation of momentum of two bodies. The conservation of momentum applies equally well to any number of interacting bodies. In this section we shall follow one line of reasoning that shows the relation between conservation of momentum in general and the conservation of momentum for two bodies. In the next section we shall sketch another line of reasoning showing the same connection for the simple case of "Newtonian" forces. Our belief in the conservation of momentum of many bodies does not depend on reasoning alone. It is also backed by a huge accumulation of experimental evidence.

In Fig. 22-18 we see a diagram of two bodies. One is a single ball and the other is made of two balls which are tied together by a very light spring. Suppose that the second body is at rest, and the first one hits it, moving with momentum $arrow(bold(p))_1$. After the collision, ball No. 1 travels away with a momentum $arrow(bold(p))_1'$ while the compound body moves off with momentum $arrow(bold(p))_2'$.

We know from the experiments we have been discussing that the momentum of two interacting bodies is conserved. Here, before the collision, the total momentum $arrow(bold(P))$ is just the momentum $arrow(bold(p))_1$ of the first body. After the collision the total momentum $arrow(bold(P))$ is $arrow(bold(p))_1' + arrow(bold(p))_2'$. Consequently

$ arrow(bold(p))_1 = arrow(bold(p))_1' + arrow(bold(p))_2'. $

All we have said so far comes from considering the two bodies 1 and 2. Now let us take a closer look at body 2. It is made of the balls $2a$ and $2b$. We know from the last section that its center of mass momentum $arrow(bold(p))_2'$ is the sum of the momenta of the two balls of which it is made:

$ arrow(bold(p))_2' = arrow(bold(p))_(2a)' + arrow(bold(p))_(2b)'. $

If we put this expression for $arrow(bold(p))_2'$ into the preceding equation we get

$ arrow(bold(p))_1 = arrow(bold(p))_1' + arrow(bold(p))_(2a)' + arrow(bold(p))_(2b)'. $

// 本批止于 p.390 末：上行间公式句点处，完整句边界。p.391 起由后续批次续录。
