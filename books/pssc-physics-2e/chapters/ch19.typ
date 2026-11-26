= Newton's Law of Motion
#import "/common/series.typ": *
#import "/books/pssc-physics-2e/figures/ch19-figures.typ": *

// 续录批次 p.328 起出现原书脚注（原书以 * 编号）；全章脚注标记统一用 "*"（同 ch06/ch16）。
#set footnote(numbering: "*")

// ch19 — Newton's Law of Motion（Part III — Mechanics，印刷页 p.318–334）
// 本批次录入前半 p.318–327；p.328–334 由后续批次接续。p.317 是 Part III 扉页，不录入。
// 章首页 p.318 左半装饰大字逐字为 "chapter 19" / "Newton's law of motion"
// （law / of / motion 小写）；按项目规则章标题取目录 Title Case（页眉作 NEWTON'S LAW OF MOTION）。
// 章首页正文只占右半栏（上半文字 + 下半照片 19-1），下接 p.319 左栏。
// 矢量记号按 TERMINOLOGY.md 沿用 ch06：原书粗体字母加半箭头 → $arrow(bold(x))$；
// 本批次 p.318–327 正文未见半箭头矢量记号，故未使用。
// 图注处理按写法样例 ch16.typ：todofig 的 caption 去掉原书编号前缀（组件会呈现 Fig. 19-N），
// 含编号的图题全文记录在紧邻的 // FIG 注释里；图题正文逐字照录、不删减。
// 负指数写法统一 $10^(-N)$；单位上标沿用 ch05 的 Unicode ²（正文）与 Typst 数学（公式内）。

// p.318
AUTOMOBILES move down highways or wind in and out of traffic; passenger planes fly high above us; jet planes and artificial satellites streak across the sky; the stars perform their regular progression. What makes each of them go? What makes anything move? Is there a single cause common to all motion? Is any cause necessary?

So far in our study of physics we have been concerned almost entirely with building up a systematic way of describing and analyzing physical phenomena. We have measured the sizes of atoms, the distances to stars, and the lengths of time intervals; we have learned to recognize the angles in reflection and the patterns of interference of waves. In the study of motion this systematic description of observations is called _kinematics_ (Chapter 5). It is the description of motion without regard to the causes of the motions. But description alone can never enable us to satisfy our desire to do something new, to control motions, to go beyond the mere description of what occurs. In this part of the book we shall take the next step: we shall examine the causes of motions or of changes in motion. This study is called _dynamics_.

Newton's law of motion, on which we now base our understanding of dynamics, does go beyond kinematic description. For example,/* p.319 */ we make use of it when we design rockets and launch man-made satellites. In this part of the book, once we have understood Newton's law, we shall apply it to the motions of the moon and planets. Like Newton, we shall find the connection between the time it takes a planet to move around the sun and the gravitational attraction between chunks of matter. In Part IV we shall use the same law of motion to study electrical forces and to enter the submicroscopic world. With this single law we shall investigate motion throughout all this range.

// FIG 19-1: 照片（两幅：一人推小船离岸、一人伏身拉船，示推与拉），印刷页 p.318 右栏下部；图题全文：19-1 All pushes and pulls are called forces.
// 图来源：扫描裁剪 p.318
#fig("19-1", image("/books/pssc-physics-2e/figures/fig19-1.png", width: 100%))[All pushes and pulls are called forces.]

// FIG 19-2: 线条画／版画（马车与马，示 steady motion 需要 steady force），印刷页 p.319 顶部通栏；原书图注编号作 "9-2"（首位 1 疑漏印，页眉与相邻图号为 19-N），图题全文：9-2 Steady motion seems to require a steady force.
// 图来源：扫描裁剪 p.319
#fig("19-2", image("/books/pssc-physics-2e/figures/fig19-2.png", width: 100%))[Steady motion seems to require a steady force.]

Amid the complex motions of complicated bodies—flying, tumbling, and vibrating—we shall find certain aspects of simplicity. With the aid of Newton's law we can find in all these various motions some properties which remain unchanged, new quantities which are conserved while all else changes. The conservation laws eventually carry us outside the range of mechanical behavior. We can change mechanical energy into electrical energy. But to understand energy we start with Newton's law.

== Ideas About Force and Motion

Questions about the causes of motion arose in the mind of man more than twenty-five centuries ago, but our present answers were not found until the time of Galileo (1564–1642) and Newton (1642–1727).

Let us start in terms of our own personal experience. What sort of thing do we associate with the "cause of motion"? The answer is muscular pulls or pushes (Fig. 19-1). To move a piano across a room you have to do a lot of pushing. To move a sheet of paper off your desk takes very little push. These pulls or pushes we call _forces_. The notion of force as used in physics certainly started this way. Later, as understanding grew, the idea of force was extended to include all causes of motion. The pull of a magnet on a nail is a force; it can change the nail's motion in the same way that a muscular force can.

More specifically, what is the relation between force and motion? Suppose we move a desk across the floor. We must apply a force all the time to keep it moving steadily from one side of the room to the other. Similarly, a horse must keep pulling on a wagon to keep it rolling at constant speed. Everyday experience seems to indicate that it is necessary to exert a force constantly in order to maintain a steady motion, such as motion in a straight line with constant speed (Fig. 19-2). Aristotle (384–322 B.C.) had noted this fact. He concluded that a constant force was required to produce a constant velocity. It then follows that bodies would come to rest in the absence of force.

The hypothesis that in the absence of outside forces bodies would come to rest and stay at rest helps us to understand a great many observed motions, but it does not explain _all_ the motions which occur in nature. For example, the Greeks were aware that bodies fall with increasing speed without the application of any evident outside force. They were also acquainted with the motions of the sun, moon, and stars, which seem to occur without pushes or pulls to maintain them. There seemed to be three kinds of/* p.320 */ motion. We must explain not only the motion of things we push around on the surface of the earth, but also the motion of bodies falling to earth and the unceasing motions of heavenly bodies. Aristotle explained that ordinary matter falls toward the earth because the earth is the center of the universe to which matter naturally moves. He proposed that celestial matter was fundamentally different in nature from matter on earth and that it therefore obeyed different laws. To Aristotle, celestial matter had the built-in quality of supplying from within itself the force necessary to maintain the observed motions.

We need not think that these separate explanations for three different classes of observed motions are foolish. We often do the same thing. When we see a piece of metal that attracts iron nails, we say it is a magnet—a different kind of matter from wood; and we may investigate its magnetic behavior separately from its nonmagnetic behavior. When we see a comb that attracts our hair, we say it is electrified, and we may explain its electrical behavior separately from its usual mechanical behavior. Of course we try, as the Greeks tried, to explain all we observe, but there are other desirable objectives. Explaining as much as we can with as few assumptions as possible is preferable to making a separate model for each new observation. As far as we can, we describe wood, magnets, and electrified combs in a single model, as simple as we can make it. Likewise, we try to explain all motion on one theory rather than three.

A modern Aristotle would hardly explain the unceasing nature of celestial motion by invoking a distinct kind of matter. We can send our own earthly matter into the celestial realm. The world of motion on earth and the unceasing motions of the planets are now united. The artificial satellites offer us an excellent demonstration that we need assume no difference between earthly matter and celestial. Our understanding of the motion of falling bodies, of heavenly bodies, and of bodies which we ourselves push and pull along the surface of the earth is now described in a single fundamental law of motion. The satellites were designed, built, and fired according to this law. Their behavior is one of many pieces of evidence that Newton's law of motion encompasses the three types of motions described by Aristotle.

// FIG 19-3: 线条图（三幅斜面示意：左 slope downward / motion downward / speed increases；中 slope upward / motion upward / speed decreases；右 no slope / does speed change?），印刷页 p.320 下部通栏；图题全文：19-3 From observing motion on inclined planes, Galileo reasoned that motion along a horizontal plane is steady.
// 图来源：CeTZ 重绘
#fig("19-3", fig-19-3())[From observing motion on inclined planes, Galileo reasoned that motion along a horizontal plane is steady.]

== Motion Without Force

For two thousand years after the time of Aristotle, the apparent difference between celestial motion and motion on earth halted significant progress in dynamics. Then, in the seventeenth century, Galileo took the first big step toward creating a single explanation of both these types of motion. He asserted that ". . . any velocity once imparted to a body will be rigidly maintained as long as there are no causes of acceleration or retardation, a condition which is approached only on horizontal planes where the force of friction has been minimized." This statement embodies Galileo's law of inertia. Briefly it says: When no force is exerted on a body, it stays at rest or it moves in a straight line with constant speed.

How did Galileo reach the startling conclusion, so different from everyday experience, that constant motion requires no force? He was/* p.321 */ studying the motions of various objects on an inclined plane. He noted that "in the case of planes that slope downward there is already present a cause of acceleration, while on planes sloping upward there is retardation." (See Fig. 19-3.) From this experience he reasoned that when the plane slopes neither upward nor downward there should be neither acceleration nor retardation: ". . . motion along a horizontal plane should be constant." Of course Galileo knew that such horizontal motions were not in fact constant, but he saw that when there was less friction, bodies moved for a longer time with nearly constant velocity. Because of his arguments he was convinced that friction provided the forces which stop bodies in horizontal motion, and that in the absence of all forces the bodies would continue to move forever. He therefore stated his result for the idealized situation in which _no_ forces act.

// FIG 19-4: 线条图（三幅 U 形轨道：球自 initial position 滚下、沿上升斜面到 final position；第二幅上升斜面较缓；第三幅斜面为零、标 where is final position?），印刷页 p.321 顶部通栏；图题全文：19-4 Galileo observed that a ball tends to rise to its original height regardless of the slope of the incline. With zero slope, the original height can never be reached. Therefore, motion along a horizontal plane should be perpetual.
// 图来源：CeTZ 重绘
#fig("19-4", fig-19-4())[Galileo observed that a ball tends to rise to its original height regardless of the slope of the incline. With zero slope, the original height can never be reached. Therefore, motion along a horizontal plane should be perpetual.]

In a second series of experiments, Galileo showed that if he placed two of his inclined planes facing each other (as in Fig. 19-4, top), an object starting from rest would roll down one and up the other until it almost reached its original height. Friction prevented it from attaining this height, but Galileo saw that this height was the limit to the motion. He reasoned that if the slope of the upward plane is decreased, as in the middle of Fig. 19-4, the distance that the object will travel to reach its original height will increase. If, as in the bottom portion of Fig. 19-4, the slope is finally reduced to zero, so that the second plane is a horizontal surface, the object will never attain its initial height. It should travel on forever. "From this," Galileo again concluded, "it follows that motion along a horizontal plane is perpetual."

Galileo's experiments are not difficult, nor is there any evidence that he performed them with exceptional skill. Some, like the extension of the experiment at the bottom of Fig. 19-4 to the idealized case of perpetual motion, were not "real" experiments. They were experiments in thought alone. But they were based on solid fact. It is just this combination of thinking and fact that distinguishes Galileo's work. It was this combination which allowed him to pick out the useful idealization despite the great variety of observed motions. His principle of inertia was the great breakthrough which enabled Newton to build up our present understanding of dynamics.

Many of the motions Galileo analyzed, and/* p.322 */ those which Newton later studied, were so highly idealized that they seem to have very little to do with motions of real systems as we observe them. But it was only by careful consideration of these idealized situations that Galileo and Newton made their great contributions to mechanics. In the same way, we must look hard at very simple and idealized motions to obtain a real understanding of the basis of dynamics. Then, and only then, will we be ready to apply dynamics to the ordinary complex world.

// FIG 19-5a: 频闪照片（Dry Ice puck 在刻度尺上自左向右匀速运动，24 次闪光，刻度 10–90），印刷页 p.322 顶部通栏；图题全文：19-5a The motion of a Dry Ice puck. It moved from left to right while the light was flashed 24 times in 10 sec, or every 10/24 sec. The scale at the bottom is in centimeters. Here is a close approach to the ideal situation of motion without force. The puck has a nearly constant displacement in equal time intervals.
// 图来源：扫描裁剪 p.322
#fig("19-5a", image("/books/pssc-physics-2e/figures/fig19-5a.png", width: 100%))[The motion of a Dry Ice puck. It moved from left to right while the light was flashed 24 times in 10 sec, or every $10/24$ sec. The scale at the bottom is in centimeters. Here is a close approach to the ideal situation of motion without force. The puck has a nearly constant displacement in equal time intervals.]

// FIG 19-5b: 照片（Dry Ice puck 静置在光滑玻璃面上，装置特写，斜置刻度带 50/60/70/80），印刷页 p.322 左栏中部；图题全文：19-5b A Dry Ice puck, as described in the text, rests on a smooth glass surface. With such apparatus we can study almost frictionless motion.
// 图来源：扫描裁剪 p.322
#fig("19-5b", image("/books/pssc-physics-2e/figures/fig19-5b.png", width: 100%))[A Dry Ice puck, as described in the text, rests on a smooth glass surface. With such apparatus we can study almost frictionless motion.]

// FIG 19-5c: 照片（手揭开 puck 上盖，示内部 Dry Ice，底部有小孔），印刷页 p.322 左栏下部；图题全文：19-5c Dry Ice inside the puck changes into a gas which escapes through the hole in the bottom of the puck.
// 图来源：扫描裁剪 p.322
#fig("19-5c", image("/books/pssc-physics-2e/figures/fig19-5c.png", width: 100%))[Dry Ice inside the puck changes into a gas which escapes through the hole in the bottom of the puck.]

With modern equipment we can do experiments that almost realize Galileo's idealized experiment on motion without force. To get the flash photograph of Fig. 19-5(a), we used a Dry Ice puck sliding across a glass surface on a layer of gas. The gas bearing almost eliminates friction. In Fig. 19-5(b) you can see the puck we used. It is a heavy metal disc, highly polished on the bottom surface and carrying a container full of pieces of Dry Ice. This frozen carbon dioxide changes slowly into a gas which escapes through a small hole in the center of the bottom of the metal disc [Fig. 19-5(c)]. Thus a thin layer of gas is provided continuously between the metal disc and the glass surface; the puck floats on the gas layer.

The photograph of Fig. 19-5(a) was taken by flashing a light 24 times in 10 seconds, or every $10/24$ sec, as the puck coasted over the smooth glass surface. As you can see, the displacement of the puck between flashes is almost constant. The velocity changes hardly at all. From such experiments we can calculate that if the puck were set going at about 10 miles per hour on a long enough horizontal surface, it would coast for about $1/2$ mile!

// p.323
== Changes in Velocity When a Constant Force Acts

Galileo's law of inertia tells us that an object on which no force acts moves with unchanging velocity. If the velocity changes, we conclude that some force is acting on the object. What is the relation between force and change in velocity?

We shall begin our study of this question with the simplest experiment we can imagine. We shall apply a single force to a single object. To minimize other effects we use one of the same Dry Ice pucks on the same glass surface with which we examined motion with no force. The force we now apply is therefore the only force we need consider.

We need some way to recognize when the applied force is constant. For this purpose we employ a spring in the form of a loop attached to the puck [Fig. 19-6(a)]. It is common experience that the force exerted by a spring increases in some manner with the stretch of the spring. Also, whenever a particular spring is stretched a definite amount it seems to exert the same force. We shall assume that the force exerted by our loop is the same whenever it is stretched the same amount [Fig. 19-6(b)].

// FIG 19-6: 照片两幅（(a) 未拉伸的弹簧环，(b) 拉伸的弹簧环），印刷页 p.323 右栏上部；图题全文：19-6 (a) Unextended spring loop before being mounted on puck. (b) The loop extended. Whenever this loop is stretched the same definite amount, we seem to get the same force.
// 图来源：扫描裁剪 p.323
#fig("19-6", image("/books/pssc-physics-2e/figures/fig19-6.png", width: 100%))[(a) Unextended spring loop before being mounted on puck. (b) The loop extended. Whenever this loop is stretched the same definite amount, we seem to get the same force.]

Now we pull our puck in such a way that the loop is always stretched the same amount, and record the motion of the puck by flash photography. The result of such an experiment is shown in Fig. 19-7. In this experiment the light flashed at intervals of $10/24$ second. We can see the successive positions of the puck, and we can see that the extension of the loop remained constant. The puck started from rest and moved/* p.324 */ on a straight-line path in the direction of the force we applied. Therefore, we can analyze this motion with the methods that we learned in Chapter 5.

// FIG 19-7: 频闪照片（puck 被弹簧环向右拉，刻度尺 10–90，各位置已量），印刷页 p.323 下部通栏；图题全文：19-7 The flash photograph shows the puck being pulled to the right. The light flashes were separated by 10/24 sec. A constant force was applied by keeping the loop extension constant. The displacement of the puck in each interval marked on the photograph has been measured and appears in Table 1.
// 图来源：扫描裁剪 p.323
#fig("19-7", image("/books/pssc-physics-2e/figures/fig19-7.png", width: 100%))[The flash photograph shows the puck being pulled to the right. The light flashes were separated by $10/24$ sec. A constant force was applied by keeping the loop extension constant. The displacement of the puck in each interval marked on the photograph has been measured and appears in Table 1.]

Let us call the direction of motion of the puck the positive direction and label it as an $x$ axis. Clearly, in each time interval the displacement, $Delta x$, of the puck increased. Therefore, the average velocity $v = (Delta x)/(Delta t)$ increased (to the right) in each time interval. By measuring the successive displacements, we can establish quantitatively how the average velocity changed. As the caption under Table 1 shows, in each $10/24$ second after the motion started, the average velocity increased by about 5.8 cm/sec, a constant amount within the limits of accuracy of our experiment. Dividing the change of 5.8 cm/sec by the time interval of $10/24$ sec, we see that the average velocity changed at the constant rate of 14 cm/sec². Since the average velocity changed at a constant rate throughout the motion, we can safely assume that the instantaneous velocity also changed at the same constant rate. Therefore, the change of $v$ in any interval of time $Delta t$ is

$ Delta v = ((14 "cm")/("sec"^2)) Delta t, "to the right," $

where the velocities are measured in cm/sec and the times are measured in seconds.

#align(center)[
  TABLE 1 \
  _Data from Experiment Shown in Fig. 19-7_
]

#table(
  columns: 4,
  align: (col, row) => if row == 0 { center } else { right },
  stroke: none,
  table.hline(y: 0),
  table.hline(y: 1),
  table.hline(y: 8),
  table.header(
    [INTERVAL \ NO.],
    [POSITION \ $x$(cm)],
    [AVERAGE VELOCITY \ IN INTERVAL \ $Delta x / Delta t = $ \ $v$(cm/flash)],
    [CHANGE IN \ AVERAGE VELOCITY \ $Delta v$(cm/flash)],
  ),
  [1], [4.1], [4.1], [2.2],
  [2], [10.4], [6.3], [2.5],
  [3], [19.2], [8.8], [2.4],
  [4], [30.4], [11.2], [2.4],
  [5], [44.0], [13.6], [2.5],
  [6], [60.1], [16.1], [2.4],
  [7], [78.6], [18.5], [],
)

#emph[
  The zero of position was taken as the location of the puck at the instant of the first flash. The value of $x$ is the position of the puck at the end of the given interval. The average velocity, measured in cm/flash, is numerically equal to the displacement during the given interval. The last column simply gives the amount by which the average velocity changed between successive intervals. We find that $Delta v$ was constant within the limits of accuracy of our experiment and was 2.4 cm/flash. Since we had 24 flashes in 10 seconds, or 2.4 flashes/sec, the change in average velocity was (2.4 cm/flash) (2.4 flashes/sec) = 5.8 cm/sec between successive time intervals of duration $10/24$ sec.
]

// FIG 19-8: 照片（puck 上挂两个相同弹簧环，斜置刻度带 30/40/50，示两倍力），印刷页 p.324 左栏下部；图题全文：19-8 To apply twice the original force, we attach two identical loops to the puck.
// 图来源：扫描裁剪 p.324
#fig("19-8", image("/books/pssc-physics-2e/figures/fig19-8.png", width: 100%))[To apply twice the original force, we attach two identical loops to the puck.]

The particular value 14 cm/sec² occurs in this experiment because we pulled with a particular force on a particular object. When we pull with other forces or pull on other objects, we usually obtain other values of the proportionality factor. But all experiments like the one just described show that under influence of a constant force the velocity changes in direct proportion to the time the force acts.

== Dependence of Change of Velocity on Magnitude of Force

What happens when we apply a different constant force to the same body? Let us apply twice the force and see what happens. This simple suggestion raises a new problem. We have seen that we could use a spring loop to remove the human element from the operation of applying a force of a particular size, giving us confidence that we applied the same force throughout our last experiment. But how can we use the loop to apply twice the force?

One simple way of getting twice the force is suggested by the familiar fact that two men can/* p.325 */ push harder than one. For example, two men may be needed to push a stalled car which one alone could not move. We can arrange two loops to give twice the force that one gives. Let us construct a second loop as nearly identical with the first as we can make it. When we stretch the second loop the same amount as the first, it should exert an equal force. We can assure ourselves that the forces are equal by doing our last experiment over again with the new loop. When the force is the same as before, the puck speeds up in just the same way as before. We thus show that the new loop gives the same force as the old one.

Now we can apply twice the old force to the puck. We hook both loops to the puck side by side and pull each of them in the same direction (Fig. 19-8). We make sure that each loop is extended the same amount as in the original experiment with one loop, and we observe the motion in the same way as before. In this way we can double the force on the puck, leaving everything else the same.

We have used this procedure to put a doubled force on the same puck as before. The result is shown in Fig. 19-9. What do we find? The data in Table 2, taken with exactly the same arrangement as before but with the force doubled, shows that the velocity increases twice as fast as before. Instead of $Delta v = (14 "cm/sec²") Delta t$ we obtain $Delta v = (28 "cm/sec²") Delta t$, where again we measure the velocities in cm/sec and the times in seconds.

#align(center)[
  TABLE 2 \
  _Data from Experiment Shown in Fig. 19-9_
]

#table(
  columns: 4,
  align: (col, row) => if row == 0 { center } else { right },
  stroke: none,
  table.hline(y: 0),
  table.hline(y: 1),
  table.hline(y: 6),
  table.header(
    [INTERVAL \ NO.],
    [POSITION \ $x$(cm)],
    [AVERAGE VELOCITY \ IN INTERVAL \ $Delta x / Delta t = $ \ $v$(cm/flash)],
    [CHANGE IN \ AVERAGE VELOCITY \ $Delta v$(cm/flash)],
  ),
  [1], [8.4], [8.4], [4.7],
  [2], [21.5], [13.1], [4.7],
  [3], [39.3], [17.8], [4.8],
  [4], [61.9], [22.6], [4.8],
  [5], [89.3], [27.4], [],
)

#emph[
  These are the results of an experiment in which the applied force was twice that used in the first experiment (Table 1). The flash rate was again 2.4 flashes per second. Note that the change of average velocity and hence of instantaneous velocity is just twice as great as it was before.
]

// FIG 19-9: 频闪照片（同一 puck 受两倍力加速，刻度尺 10–90），印刷页 p.325 下部通栏；图题全文：19-9 The puck used in the first experiment is accelerated by twice the force used before. The interval between flashes is again 10/24 second.
// 图来源：扫描裁剪 p.325
#fig("19-9", image("/books/pssc-physics-2e/figures/fig19-9.png", width: 100%))[The puck used in the first experiment is accelerated by twice the force used before. The interval between flashes is again $10/24$ second.]

Further experiments show that this result is general. Whenever we double the force on a given object, we double the rate at which its velocity changes. Moreover, if we make the force three times as large by putting three identical loops side by side, we triple the rate at which the velocity changes. From many measurements of this kind we conclude that the change in velocity of a body in a given time interval is proportional to the force $F$ that acts on the body.

We have now found two things. The change in velocity $Delta v$ increases with the length of time interval $Delta t$, and it is greater the greater the force. We can combine this information in one statement: $Delta v$ is proportional to $F Delta t$.

== Inertial Mass

The change $Delta v$ produced by a given force $F$ acting for a given time $Delta t$ depends on the object on which the force acts. Applying equal forces for the same time to a baseball and to an elephant/* p.326 */ produces less change in the velocity of the elephant.

Because larger bodies are less easily accelerated by forces, it is convenient to write the proportionality between $F Delta t$ and $Delta v$ in the form:

$ F Delta t = m Delta v. $

The proportionality constant $m$ depends on the object. Its value increases with the size of the body, at least for objects made of one uniform substance.

The constant $m$ is called the _inertial mass_ of the body. By rearranging the above equation, we define $m$ as $F Delta t / Delta v$ for a given object. This ratio is experimentally constant and it tells how difficult it is to change the velocity of the body. As you already know, $Delta v / Delta t$ is the rate of change of velocity, or the acceleration $a$, in the direction of the force. The inertial mass can therefore be written $m = F/a$. The greater the force needed to produce a given acceleration, the greater the inertial mass of the object.

Naturally we wish to know whether inertial mass, this measure of the difficulty of accelerating a body, is a new property of a body. Is it unrelated to anything we know already, is it some familiar property in a different guise, or is it some combination of familiar properties? To answer these questions, we investigate the relation of the inertial mass to the shape, size, composition—in fact to any other known property of an object.

Of course, we do not look about at random. As the example of the elephant and baseball shows, our experience already indicates that size is a reasonable place to start. But volume alone will not do. A hollow elephant, on a float in the Mardi Gras parade, is not so hard to accelerate as a real elephant; so let us start with objects of uniform composition. Let us try the effect of doubling the size of an object while keeping its composition uniform. One easy method is to use two identical pucks. We can decide whether two pucks are identical by subjecting them to the same force for equal times. If each gains the same speed, they have identical inertial masses.

Let us pull the two identical pucks side by side, applying the same force to each with identical loops. The two pucks travel along together, each gaining the same $Delta v$ as they progress. Next we join the pucks rigidly together and pull them with both loops yoked side by side. Again, we would expect them to gain speed in the same way. Experiments show that this is so. Now let us try pulling the connected pucks with the force of only one loop. This is half the previous force; and from what we know already, we expect that the double puck will gain speed at only half the previous rate. Again experiment confirms our expectation. In other words, when we apply one standard force to two standard pucks, the doubled puck speeds up just half as fast as a single puck does.

In all experiments with a double puck the ratio $F/a$ is doubled. But this ratio is defined as the inertial mass of the body; so we have doubled the inertial mass by using two identical pucks. These experiments indicate that mass is directly proportional to the size of bodies made from the same material. Further experiments, using various numbers of pieces of the same substance, all agree with this conclusion.

There is nothing magic about pucks and gas bearings. We can investigate the dependence of inertial mass on the number of pieces by joining together numbers of identical well-loaded model railroad cars, with carefully made bearings so that there is little friction in the wheels. Such experiments are not quite so close to the ideal of eliminating all forces except those we apply on purpose, but the proportionality of the inertial mass to the number of cars is still clearly evident.

Our results for identical bodies are not astonishing. The real questions about inertial mass arise when we consider objects made of different materials. We cannot have a piece of silver identical with a piece of gold. But we can find pieces that have the same inertial mass, pieces for which $F/a$ is the same. Such pieces are certainly not identical in size or composition. Inertial mass is, then, not entirely a matter of size.

What happens when we join together a piece of silver and a piece of gold of the same inertial mass? To find the inertial mass of the new body we pull it with various forces $F$ for certain times $Delta t$. We find that $F/a$, the inertial mass of the new body, is just twice the inertial mass of each original piece. Thus when we add the pieces together, we also add their inertial masses. In fact, we can take any piece of gold and any piece of silver and measure their individual inertial/* p.327 */ masses, $m_1$ and $m_2$. When we join these bodies together we find that the inertial mass, $m$, of the combination, again measured as $F/a$, is now equal to the sum of the two original inertial masses: $m = m_1 + m_2$. The same is true for bodies made of any other substances. Inertial masses are additive.

In concluding that inertial masses add, we have concluded that the inertial mass does not depend on the shape or the chemical nature of an object. We did not specify how we combined silver and gold pieces, nor do we need to. If we melt down any object and cast it again in any shape we choose, the ratio $F/a$ will not be affected.

Let us go even further. Suppose we measure the inertial mass of a flashbulb, then flash it so that the magnesium and oxygen inside combine to form magnesium oxide. We find that the chemical combination has not affected the inertial mass. Or, we can place separate solutions of sodium carbonate (washing soda) and calcium chloride in a closed vessel (Fig. 19-10). We measure the inertial mass of this system. Then we upset the container so that the substances react to form calcium carbonate (an insoluble white solid) and a solution of table salt. When we measure the inertial mass again, we find no change.

What, then, do we know about inertial mass? It increases in proportion to the amount of a single substance in an object. When various pieces of matter are put together, the inertial masses add irrespective of the nature of the materials involved. Finally, inertial mass is conserved in chemical reactions.

== Inertial and Gravitational Mass

The properties of inertial mass remind us of the properties of mass as measured on a balance (Chapter 7). When a balance is in equilibrium we say that we have equal masses on each side. The masses thus measured are called _gravitational_ masses because at equilibrium the gravitational pull of the earth on each mass is the same. Actually the earth is not important; the property we measure is a property of the body alone. The balance works just as well at the top of a mountain, where the pull of the earth on each object is weaker. It would work as well on the moon, where the masses we compare would be pulled still more weakly. The only important thing in measuring gravitational mass is that we compare gravitational pulls on the objects when they are in the same place in relation to the other pieces of matter in the universe.

// FIG 19-10: 线条图／照片（烧瓶内装化学物质，置于 Dry Ice bearing 上的 disc；图中标注 disc on Dry Ice bearing），印刷页 p.327 右栏上部；图题全文：19-10 Apparatus used in an experiment to show that inertial mass does not change in chemical reactions.
// 图来源：CeTZ 重绘
#fig("19-10", fig-19-10())[Apparatus used in an experiment to show that inertial mass does not change in chemical reactions.]

In terms of the measurements by which we determine them the gravitational mass and the inertial mass have no connection. To measure inertial mass we apply a force to an object and find its acceleration. Gravity is irrelevant. On the other hand, when we measure gravitational mass by using a balance in equilibrium under gravitational forces, we do not have any motion and we must have gravitational forces. Two measurements could hardly differ more completely. Nevertheless the properties of the gravitational mass are strikingly similar to those we have just found for inertial mass. The gravitational mass of one substance is proportional to the amount of the substance present. Gravitational masses of any substances add. Gravitational mass is conserved in chemical reactions.

The additivity of masses of each kind and the conservation of each kind of mass in chemical reactions suggest that the gravitational and inertial mass may be proportional for any object. This proportionality can be tested by measuring the inertial and gravitational masses of many different objects of many different compositions. In fact, such experiments have been done/* p.328 */ many times over. To within our best experimental accuracy, the inertial masses of all objects are proportional to their gravitational masses.

The equivalence of inertial and gravitational mass—their experimentally revealed proportionality—makes it convenient to use the same standard of mass for both. The kilogram—that carefully protected cylinder of platinum alloy at Sèvres—is the standard unit of both gravitational and inertial mass. To find the inertial mass $m$ of an object in kilograms, we accelerate the object and accelerate a standard kilogram mass $m_s$ with the same force. Then we know that $m = F/a$ while $m_s = F/a_s$; therefore

$ m / m_s = a_s / a. $

Because $m_s = 1$ kg, the mass $m$ in kg is given by the ratio $a_s/a$. For example, if a certain force accelerates a kilogram mass at $1/2$ m/sec² and another object at 2 m/sec², the mass of the other object is $1/4$ kg.

It is often difficult to establish the idealized conditions in which we can attach a particular force to an object and can be sure that no unknown forces influence the resultant motion. But we need not measure the inertial mass of every object in which we are interested in this direct way. Because of the apparent equivalence of inertial and gravitational mass, a measurement of gravitational mass tells us the inertial mass. We need not normally worry about the distinction between them, and we usually use the word "mass" alone to refer to either one.

== Newton's Law: Dynamical Measurement of Force; Units

The relation $F Delta t = m Delta v$ tells us how the change in velocity $Delta v$ is related to the inertial mass $m$, to the cause of motion $F$, and to the time $Delta t$ that the force acts. This relation embodies Newton's law of motion.#footnote[What we call Newton's law is often called his second law, and Galileo's principle of inertia, which is a special case of the general law, is sometimes called Newton's first law. The names of Newton's first and second laws don't change the content, but it may be important to know them so that you can understand what someone means when he says, "According to Newton's first law . . . ."]

When we know the mass of an object, we can use Newton's law in either of two ways. We can predict the change in velocity of the object if we know the force $F$ and the time $Delta t$ that it acts; or we can determine the force by observing the change in velocity it imparts to the object. When we observe the acceleration of a body and thus determine the force acting on it, it is convenient to write Newton's law as

$ F = m (Delta v)/(Delta t) $

$ "or" quad F = m a, $

showing explicitly that the force is proportional to the acceleration. In this form the cause of the motion is on one side of the equation and the inertial mass of the body and its motion are on the other.

Suppose that we observe the same object in two different experiments. Perhaps we see that it speeds up three times as fast in the second experiment as in the first. We can then conclude that the force acting in the second experiment is three times as great as the force in the first experiment. In other words, we can use the acceleration $a = Delta v / Delta t$ of a given object as a measure of the force, just as we used it earlier to establish the equality of the forces exerted by two identical spring loops when they produced equal acceleration on the same object.

We now have a dynamical method to determine both inertial masses and forces. We start with a kilogram mass. We use the force which accelerates it at the rate of 1 m/sec² as our unit of force. It is called a _newton_. To measure another mass we determine its acceleration when acted on by our 1-newton force. By definition its inertial mass is $F/a$; and in this case where the force is 1 newton, the mass in kilograms is $m = (1 "newton")/a$, where $a$ is expressed in meters/sec². In this way we have used one standard mass to give us a standard force. Then we have used the standard force and the relation $m = F/a$ to measure the masses of other objects that interest us.

We can also use the same relation to find other forces. From $F = m a$ we can determine any force which acts on one of our known masses by measuring the acceleration it produces. The acceleration in meters/sec² times the mass in kg gives the force in newtons.

// p.329
== Forces That Change, and Newton's Law

We have discussed Newton's law of motion under what appear to be rather special conditions. For simplicity, we have accelerated masses from rest using a constant force. Does the connection that we have found between force and acceleration hold equally well if we change the magnitude of the force while a body is in motion?

Suppose we push some object, initially at rest, with a steady force for a definite time. It will gain speed as long as we push it. If we stop pushing, acceleration ceases; the body moves on at constant velocity. If we begin pushing again, we again get acceleration. Suppose we apply a force in the direction opposite to the motion. Then we expect the acceleration to be in the direction of the force. Because it is opposite to the motion, the object should slow down instead of speeding up. Experiments show that the rate of slowing down is indeed $F/m$, where $F$ is the force and $m$ the inertial mass.

Whether a body is standing still or sailing through outer space at $10^5$ m/sec, a force will accelerate it: we always find $a = F/m$. We need not consider what velocity the body now has, nor what process produced this velocity. No matter what the past history or the present motion of a body, a given force applied along the line of motion will produce the same acceleration. The equation $F Delta t = m Delta v$ emphasizes that we can chop out any period of time, large or small, and during this $Delta t$ we will find a definite $Delta v$ depending only on the inertial mass and the applied constant force—no matter what comes before or after in the progress of the body.

What we have said in this section is observed experimentally to extremely high accuracy. But when we observe masses moving at increasingly greater speeds, slight discrepancies between the observed behavior and Newton's law become apparent. By the time the speed has increased to $10^8$ m/sec, deviations of a few percent occur. The equation $F Delta t = m Delta v$ is no longer an adequate description. By extending the range of observations, we thus learn that Newton's law must be modified. It must be extended so that in its new form it makes slightly different statements about objects moving at high enough speeds. On the other hand, at lower speeds it must continue to say the same thing that we have stated here. Einstein and others have formulated the needed extension for ultrahigh speeds. This modification does not overthrow Newton's law: it includes and extends it.

== How Forces Add; the Net Force

So far we have studied the motion of an object acted on by a single force. What happens when two or more forces act on the same object? Recall, for example, the Dry Ice puck pulled by two identical loops yoked one next to the other. As we learned, with this arrangement the force on the puck is twice that of the single loop; and the acceleration that results is twice the acceleration imparted by one loop. The acceleration is proportional to the sum of the two individual forces.

We can also make two identical loops, each stretched the same amount, pull in opposite directions (Fig. 19-11). Then no acceleration takes place. For example, if you and a friend pull equally hard on a book, but in opposite directions, the book does not accelerate. Because they are oppositely directed, the forces on the book add to zero. Apparently the net force, the force which changes the motion, is obtained by adding the forces in the same way that we added displacements or vectors in Part I. As far as their effect on the motion is concerned, two forces of equal magnitude and opposite direction just cancel, and one of them can be considered to be the negative of the other.

// FIG 19-11: 频闪照片（Dry Ice puck 两侧弹簧环等大反向拉）、印刷页 p.329 右栏下部；图中标注 $arrow(bold(F))_1$（向左）、$arrow(bold(F))_2$（向右）；图题全文：19-11 Two forces, equal in magnitude but opposite in direction, are acting on a Dry Ice puck. The net force is zero, and the observed acceleration is zero.
// 图来源：扫描裁剪 p.329
#fig("19-11", image("/books/pssc-physics-2e/figures/fig19-11.png", width: 100%))[Two forces, equal in magnitude but opposite in direction, are acting on a Dry Ice puck. The net force is zero, and the observed acceleration is zero.]

// p.330
// FIG 19-12: 线条图（三条水平带箭头线段，示矢量位移式相加）、印刷页 p.330 左栏上部；图中标注 $arrow(bold(F))_1$（向左 1 newton）、$arrow(bold(F))_2$（向右 3 newtons）、$arrow(bold(F))$（合力向右 2 newtons）；图题全文：19-12 A force $arrow(bold(F))_2$ of 3 newtons is acting to the right, and a force $arrow(bold(F))_1$ of 1 newton is acting to the left. Adding them like displacements, we obtain the sum $arrow(bold(F))$ of 2 newtons acting to the right. This is the net force that appears in Newton's law.
// 图来源：CeTZ 重绘
#fig("19-12", fig-19-12())[A force $arrow(bold(F))_2$ of 3 newtons is acting to the right, and a force $arrow(bold(F))_1$ of 1 newton is acting to the left. Adding them like displacements, we obtain the sum $arrow(bold(F))$ of 2 newtons acting to the right. This is the net force that appears in Newton's law.]

// FIG 19-13: 照片（Dry Ice puck 受两个成角的等大拉力，沿虚线角平分线加速）、印刷页 p.330 左栏中部；图中标注 $arrow(bold(F))_1$、$arrow(bold(F))_2$ 与虚线；图题全文：19-13 Two forces of equal magnitude act at an angle to each other. The object accelerates along the dotted line bisecting the angle between the directions of the two forces. We conclude that the net force acted along this line.
// 图来源：扫描裁剪 p.330
#fig("19-13", image("/books/pssc-physics-2e/figures/fig19-13.png", width: 100%))[Two forces of equal magnitude act at an angle to each other. The object accelerates along the dotted line bisecting the angle between the directions of the two forces. We conclude that the net force acted along this line.]

// FIG 19-14: 线条图（两力矢量加法，含虚线平行四边形）、印刷页 p.330 左栏下部；图中标注 $arrow(bold(F))_1$、$arrow(bold(F))_2$、$arrow(bold(F))$、$(arrow(bold(F))_2)$；图题全文：19-14 The vector addition of the two forces that are shown in Fig. 19-13. The sum is the net force which determines both direction and magnitude of the acceleration of a given mass.
// 图来源：CeTZ 重绘
#fig("19-14", fig-19-14())[The vector addition of the two forces that are shown in Fig. 19-13. The sum is the net force which determines both direction and magnitude of the acceleration of a given mass.]

In general, when we apply forces on an object in opposite directions, the acceleration of the object is found to be proportional to the sum of the forces taken with the direction included. When a force of 1 newton acts to the left, and a force of 3 newtons pulls to the right on a Dry Ice puck, the puck accelerates to the right in just the way it does when a single force of 2 newtons acts on it. The net force of 2 newtons is the sum of the individual forces taken as indicated in Fig. 19-12. Furthermore, when any number of individual forces act on an object, we find that Newton's law of motion holds and the observed acceleration arises from the net force.

Two forces need not pull in the same or in opposite directions; they may be pulling at an angle to each other. What is then the direction and magnitude of the net force? Suppose we pull equally hard on an object with each of two identical loops, as in Fig. 19-13. We find that the object accelerates along the line bisecting the angle between the directions of the two forces, the line dotted in the figure. Apparently we have applied a net force along the dotted line. It is easy to jump to the conclusion that the net force is the vector sum of the two separate forces. Experiments show that this is indeed the case. The acceleration imparted by the two loops in Fig. 19-13 is given by $F = m a$, where $F$ is the magnitude of the vector that we obtain by treating the individual forces as vectors and adding them together to get the net force vector (Fig. 19-14). Also when the two forces are not equal or when there are more than two forces, the magnitude and direction of the net force is given by the vector sum of the individual forces. This net force determines the acceleration in accord with $a = F/m$.

Let us sum up what we have learned so far. We started out by studying the acceleration of bodies from rest under the influence of a single force. This led us to Newton's law of motion. We then investigated what happens to a body which is already moving when a force acts on it in the direction of motion or opposite to it. We found that Newton's law still holds. We then asked what happens if several forces act on a body. Again, Newton's law holds as if a single force, the net force, acts on the body. The net force is the vector sum of all the forces.

// p.331
== The Vector Nature of Newton's Law

Newton's law is even more general than we have yet indicated. So far we have applied a net force only along the direction of motion of an object or opposite to it. As a result of these net forces we change the speed of the object but not the direction of its motion. Forces, however, can be applied in other directions. We can shove a moving ball out of its course by pushing across its direction of motion. In general, then, we see that forces change the velocity vector describing the motion of an object either in magnitude or direction, or both. The force is itself a vector and Newton's law connects it with the rate of change of the vector velocity. We should write the law as

$ arrow(bold(F)) Delta t = m Delta arrow(bold(v)) $

$ "or" quad arrow(bold(F)) = m (Delta arrow(bold(v)))/(Delta t) = m arrow(bold(a)), $

where $arrow(bold(a))$ is the vector acceleration. In the next chapter we shall see some of the evidence for the vector nature of Newton's law and discuss some of its implications.

== Forces in Nature

When we pull an object, we cannot usually be sure that the force we exert is the only force acting on the object (Fig. 19-15).

// FIG 19-15: 线条画（两人隔一门框对拉）、印刷页 p.331 右栏上部；图中标注 $arrow(bold(F))_2$（向左）、$arrow(bold(F))_1$（向右）；图题全文：19-15 The force we exert may not be the only force that is acting.
// 图来源：CeTZ 重绘
#fig("19-15", fig-19-15())[The force we exert may not be the only force that is acting.]

Sometimes the origin of forces on an object is not immediately apparent, or forces may arise as a result of the motion of the object. For example, the wind pushing on the surface of a balloon can exert a force, and we must pull on the balloon in the opposite direction to prevent it from blowing away. Even if the air is still, when we move the balloon through it, the air gives rise to a force opposing the motion. When the balloon is in motion its acceleration is not given by the force we apply. It is given by the net force. If the net force is zero the acceleration is zero and the balloon moves at constant velocity.

We can measure the force exerted by a steady wind going past the balloon by measuring the extension of a loop in a string holding the balloon still. This force increases with the speed of the wind. As we all know, when the wind blows faster, it blows harder. When we then pull the balloon through still air, we must subtract this force from the force we exert to get the net force that is responsible for the acceleration.

Frictional forces become evident when we try to move an object along a surface. Unlike the retarding force which arises when we pull a balloon through the air, frictional forces are often nearly independent of the speed of the object. It was undoubtedly the common occurrence of friction that led the Greeks to conclude that force was needed to maintain a constant motion. The force needed is equal and opposite to the forces of friction and air resistance. The net force is zero.

The idea of force as a cause of motion is valuable because it enables us to predict what motion will occur in a given situation. The same forces occur over and over again whenever the same situation arises. Some forces are independent of motion; for example, the force of gravitational attraction, the weight of a body. As we shall see in the next chapter, this force is the same, whether the body moves or stands still. If we know our geographical position, we know what gravitational force to expect, and we can make predictions about the motions of a falling object. Other forces depend on the relative motion of one body with respect to another. One of the essential jobs we face is to learn about the forces in nature. Then we can use the observed forces to make predictions about motion and to design mechanical apparatus.

// p.332
#sidebar[
  #block(sticky: true)[#align(center)[#text(size: 1.15em, weight: "bold")[FOR HOME, DESK, AND LAB]]]

  + #short-problem("19-1")[What is the difference between _kinematics_ and _dynamics_? (Section 1.)]

  + #short-problem("19-2")[Was it necessary for Galileo to measure time in order to get the extrapolation which led him to the law of inertia? (Section 2.)]

  + A ball is released from rest on the left-hand incline of Fig. 19-4 at a height of 10 cm above the lowest point. \
    #h(1em) (a) If there is no friction, how high vertically will it rise on the right-hand incline? \
    #h(1em) (b) If the right-hand incline rises 1 cm for every 10 cm of horizontal distance, how far will the ball travel horizontally on it? \
    #h(1em) (c) If the incline rises only $1/2$ cm for every 10 cm of horizontal distance, how far will the ball go?

  + #short-problem("19-2")[If you roll a putty ball around the inside of a bowl, it soon comes to rest in the center. A steel ball will orbit quite a few times before coming to rest in the center. What would be the "ideal" motion of a ball in a bowl? (Section 2.)]

  + Why is it particularly dangerous to drive on an icy highway?

  + #short-problem("19-2")[If a ball is rolling with a speed of 20 cm/sec and no force acts on it, what will be its speed after 5 sec? (Section 2.)]

  + #short-problem("19-3")[In Table 1, what would you predict for the average velocity during the eighth time interval if the puck continued to be pulled by the stretched loop? (Section 3.)]

  + #short-problem("19-3")[Suppose a Dry Ice puck increases its velocity so that it travels first at 10 cm/sec, at 12 cm/sec at the end of the next second, 14 cm/sec at the end of the second after that, and so on. What can you tell about the force acting on the puck? (Section 3.)]

  + A body is pulled across a smooth horizontal surface by a spring loop that is kept stretched by a constant amount. It is found that the body is accelerated at 15 cm/sec². What will be the acceleration of the body if it is pulled by two loops, each just like the first loop, side by side and stretched by that same amount? (See Fig. 19-8.)

  + An object sliding on a low-friction bearing is pulled with a constant force. In a time interval of 0.3 sec the speed changes from 0.2 m/sec to 0.4 m/sec. In a second trial, the object is pulled with another force. In the same length of time the speed now changes from 0.5 m/sec to 0.8 m/sec. \
    #h(1em) (a) What is the ratio of the second force to the first? \
    #h(1em) (b) If the body is pulled with the second force for 0.9 sec, what change in speed results? (Note that the forces are in the direction of motion.)

  + A block is pulled along a horizontal surface by 2, 4, 6, and 8 parallel bands of rubber. All bands are alike and each is stretched the same length in each experiment. The graph (Fig. 19-16) shows the resulting accelerations plotted versus the number of bands. \
    #h(1em) (a) What can you conclude from the fact that the plot yields a straight line? \
    #h(1em) (b) What does the intercept of the graph with the horizontal axis measure? \
    #h(1em) (c) Can you use the graph to predict the acceleration of the block produced by stretching one rubber band by the standard amount? \
    #h(1em) (d) Suppose you repeat the experiment, changing only the surface on which the block is pulled. How will the new graph relate to the old one?

    // FIG 19-16: 坐标图（纵轴 Acceleration (cm/sec²)，刻度 25/50/75；横轴 Number of Bands，刻度 0/2/4/6/8；直线）、印刷页 p.332 右栏中部；图题全文：19-16 For Problem 11.
    // 图来源：CeTZ 重绘
    #fig("19-16", fig-19-16())[For Problem 11.]

  + #short-problem("19-4")[In Fig. 19-7, suppose the photograph represented a body moving from right to left. In which direction would the force be acting in this case? (Section 4.)]

  + #short-problem("19-5")[A car can accelerate by 3 m/sec². What is its acceleration if it is towing another car like itself? (Section 5.)]

  + /* p.333 */ Why is the flask in Fig. 19-10 closed? Be prepared to explain in class.

  + Why do we make such careful distinctions between gravitational and inertial mass, rather than talking about one mass only, since they are equivalent?

  + #short-problem("19-6")[Two objects are accelerated separately by the same force. Object _A_ accelerates at 20 cm/sec² and _B_ at 60 cm/sec². What is the ratio of (a) their inertial masses, (b) their gravitational masses? (Section 6.)]

  + #short-problem("19-6")[A carton is balanced by two identical cans on a balance. A certain force accelerates the carton by 2 m/sec². How much will the same force accelerate one of the cans? (Section 6.)]

  + #short-problem("19-7")[A body with a mass of 0.5 kg is accelerated at 4 m/sec². How large a force is acting? (Section 7.)]

  + #short-problem("19-7")[A boy gives a 0.5-kg ball a speed of 6 m/sec from rest in 0.2 sec. What average force did he apply to the ball? (Section 7.)]

  + A force of 5 newtons gives a mass $m_1$ an acceleration of 8 m/sec², and a mass $m_2$ an acceleration of 24 m/sec². What acceleration would it give the two when they are fastened together?

  + The graph in Fig. 19-17 shows the velocity, along a straight line, of an object of mass 2 kg, as a function of time. Plot a graph of the force as a function of time.

    // FIG 19-17: 坐标图（纵轴 Velocity (m/sec)，刻度 10/20/30/40/50；横轴 Time (seconds)，刻度 0/4/8/12/16/20）、印刷页 p.333 左栏下部；原书图注无编号前缀，图题全文：For Problem 21.
    // 图来源：CeTZ 重绘
    #fig("19-17", fig-19-17())[For Problem 21.]

  + A block of mass 3.0 kg is moving along a smooth horizontal surface with a velocity $v_0$ at an instant of time $t = 0$. A force of 18 newtons is applied to this body opposite to the direction of its motion. The force slows the block down to half its original velocity while it moves 9.0 m. \
    #h(1em) (a) How long does it take for this to occur? \
    #h(1em) (b) What is $v_0$?

  + Consider the two masses $m_1$ and $m_2$ in Fig. 19-18. At time $t = 0$, $m_1$ is at rest and $m_2$ is moving with velocity $v_0$. Is it possible to apply the same constant force (in magnitude and direction) for the same time to both masses to bring them to equal velocity at a given moment? Try to solve this problem by a qualitative argument and then check your conclusion by writing down the necessary equations. Consider all cases: $m_1 < m_2$, $m_1 = m_2$, $m_1 > m_2$.

    // FIG 19-18: 示意图（上下两方块 $m_1$、$m_2$，箭头 $arrow(bold(v))_0$ 指向 $m_2$）、印刷页 p.333 右栏上部；图题全文：19-18 For Problem 23.
    // 图来源：CeTZ 重绘
    #fig("19-18", fig-19-18())[For Problem 23.]

  + You observe an object covering distance in direct proportion to $t^3$, where $t$ is the time elapsed. \
    #h(1em) (a) What conclusion might you draw about the acceleration? Is it constant? Increasing? Decreasing? Zero? \
    #h(1em) (b) What might you conclude about the forces? Be prepared to discuss in class.

  + #short-problem("19-9")[If several forces of different magnitudes and directions act on an object, in what direction will the object accelerate? (Section 9.)]

  + #short-problem("19-9")[In Fig. 19-11, what would be the acceleration of the puck if its mass were 0.50 kg, $F_2 = 10$ nt, and $F_1 = 6$ nt? (Section 9.)]

  + #short-problem("19-9")[In Fig. 19-13, suppose $F_1 = F_2 = 2.0$ nt. What would be the net force on the puck? (Section 9.)]

  + A block of mass 8.0 kg, starting from rest, is pulled along a horizontal tabletop by a constant force of 2.0 newtons. It is found that this body moves a distance of 3.0 m in 6.0 sec. \
    #h(1em) (a) What is the acceleration of the body? \
    #h(1em) (b) What is the ratio of the applied force to the mass? \
    #h(1em) (c) Since your answer to part (b) is not equal to that to part (a) (at least, it shouldn't be), what conclusions can you draw about this motion? Give numerical results, if possible.

  + Two men wish to pull down a tree by means of a rope fastened near the top. If they use only one/* p.334 */ rope, the tree will come down on top of them. To prevent this, they tie two ropes 10.0 meters long to the same point and stand on the ground 10.0 meters apart when they pull. If each pulls with a force of 300 newtons, what is the force exerted by the ropes on the tree?

  + Two men and a boy are pulling a boat along a canal. The two men pull with forces $arrow(bold(F))_1$ and $arrow(bold(F))_2$ whose magnitudes and directions are indicated in Fig. 19-19. Find the magnitude and direction of the smallest force which the boy could exert to keep the boat in the middle of the canal.

    // FIG 19-19: 线条图（运河 canal 与船，两条绳拉力 F_1 = 400 Newtons、F_2 = 320 Newtons，夹角 60° 与 30°）、印刷页 p.334 右栏上部；图题全文：19-19 For Problem 30.
    // 图来源：CeTZ 重绘
    #fig("19-19", fig-19-19())[For Problem 30.]

  + #short-problem("19-9")[You have to push with a force of 200 nt to slide a refrigerator across a floor at constant speed. What is the force of friction acting on the refrigerator? (Section 9.)]

  + The retarding force of air resistance on a balloon is proportional to the square of the velocity. For a certain balloon, inflated a certain amount, this force is given in newtons by $F_R = .2 v^2$ where $v$ is the velocity in m/sec. The balloon and the air inside have a combined mass of 10 gm. \
    #h(1em) (a) Draw graphs of the balloon's acceleration as a function of velocity when you pull it with a 1.8-newton force and with a 7.2-newton force. \
    #h(1em) (b) What is the maximum velocity that the balloon will reach in each case? \
    #h(1em) (c) If the mass were 5.0 gm, how would this affect the maximum velocity? \
    #h(1em) (d) What do you think would be the effect on the maximum velocity if you inflated the balloon to a larger volume?

  + Aristotle taught that a constant force was required to produce a constant velocity and from this he concluded that, in the absence of force, bodies would come to rest. \
    #h(1em) (a) Name several situations where a constant force seems to produce a constant velocity. \
    #h(1em) (b) How do you explain each of the situations in (a) in the light of Newton's law of motion?

  + How would you define a unit of mass if people had placed a standard spring at Sèvres instead of a standard mass?
]

=== FURTHER READING

These suggestions are not exhaustive but are limited to works that have been found especially useful and at the same time generally available.

COHEN, I. BERNARD, _The Birth of a New Physics_. Doubleday Anchor, 1960: Science Study Series. Develops logically and clearly the transition from the natural philosophy of Aristotle to the basic laws of physics discovered by Galileo and Newton.

GALILEO GALILEI, _Dialogues Concerning Two New Sciences_, translated by H. Crew and A. de Salvio. Macmillan, 1914. (Reprinted by Dover.) (See section entitled "The Third Day.")

GAMOW, GEORGE, _Gravity_. Doubleday Anchor, 1962: Science Study Series. (Chapters 1 and 2)

KOESTLER, ARTHUR, _The Watershed_. Doubleday Anchor, 1960: Science Study Series. An intriguing biography of Johannes Kepler, including his ideas on gravity.

MURCHIE, GUY, _Music of the Spheres_. Houghton Mifflin, 1960. A broad picture of the birth of physics from Galileo to Newton. Interesting and inspirational reading. (Chapter 10)
