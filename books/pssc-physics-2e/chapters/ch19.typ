= Newton's Law of Motion
#import "/common/series.typ": *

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
AUTOMOBILES move down highways or wind in and out of traffic; passenger planes fly high above us; jet planes and artificial satellites streak across the sky; the stars perform their regular progression. What makes anything move? Is there a single cause common to all motion? Is any cause necessary?

So far in our study of physics we have been concerned almost entirely with building up a systematic way of describing and analyzing physical phenomena. We have measured the sizes of atoms, the distances to stars, and the lengths of time intervals; we have learned to recognize the angles in reflection and the patterns of interference of waves. In the study of motion this systematic description of observations is called _kinematics_ (Chapter 5). It is the description of motion without regard to the causes of the motions. But description alone can never enable us to satisfy our desire to do something new, to control motions, to go beyond the mere description of what occurs. In this part of the book we shall take the next step: we shall examine the causes of motions or of changes in motion. This study is called _dynamics_.

Newton's law of motion, on which we now base our understanding of dynamics, does go beyond kinematic description. For example,/* p.319 */ we make use of it when we design rockets and launch man-made satellites. In this part of the book, once we have understood Newton's law, we shall apply it to the motions of the moon and planets. Like Newton, we shall find the connection between the time it takes a planet to move around the sun and the gravitational attraction between chunks of matter. In Part IV we shall use the same law of motion to study electrical forces and to enter the submicroscopic world. With this single law we shall investigate motion throughout all this range.

// FIG 19-1: 照片（两幅：一人推小船离岸、一人伏身拉船，示推与拉），印刷页 p.318 右栏下部；图题全文：19-1 All pushes and pulls are called forces.
#todofig("19-1")[All pushes and pulls are called forces.]

// FIG 19-2: 线条画／版画（马车与马，示 steady motion 需要 steady force），印刷页 p.319 顶部通栏；原书图注编号作 "9-2"（首位 1 疑漏印，页眉与相邻图号为 19-N），图题全文：9-2 Steady motion seems to require a steady force.
#todofig("19-2")[Steady motion seems to require a steady force.]

Amid the complex motions of complicated bodies—flying, tumbling, and vibrating—we shall find certain aspects of simplicity. With the aid of Newton's law we can find in all these various motions some properties which remain unchanged, new quantities which are conserved while all else changes. The conservation laws eventually carry us outside the range of mechanical behavior. We can change mechanical energy into electrical energy. But to understand energy we start with Newton's law.

== Ideas About Force and Motion

Questions about the causes of motion arose in the mind of man more than twenty-five centuries ago, but our present answers were not found until the time of Galileo (1564–1642) and Newton (1642–1727).

Let us start in terms of our own personal experience. What sort of thing do we associate with the cause of motion? The answer is muscular pulls or pushes (Fig. 19-1). To move a piano across a room you have to do a lot of pushing. To move a sheet of paper off your desk takes very little push. These pulls or pushes we call _forces_. The notion of force as used in physics certainly started this way. Later, as understanding grew, the idea of force was extended to include all causes of motion. The pull of a magnet on a nail is a force; it can change the nail's motion in the same way that a muscular force can.

More specifically, what is the relation between force and motion? Suppose we move a desk across the floor. We must apply a force all the time to keep it moving steadily from one side of the room to the other. Similarly, a horse must keep pulling on a wagon to keep it rolling at constant speed. Everyday experience seems to indicate that it is necessary to exert a force constantly in order to maintain a steady motion, such as motion in a straight line with constant speed (Fig. 19-2). Aristotle (384–322 B.C.) had noted this fact. He concluded that a constant force was required to produce a constant velocity. It then follows that bodies would come to rest in the absence of force.

The hypothesis that in the absence of outside forces bodies would come to rest and stay at rest helps us to understand a great many observed motions, but it does not explain _all_ the motions which occur in nature. For example, the Greeks were aware that bodies fall with increasing speed without the application of any evident outside force. They were also acquainted with the motions of the sun, moon, and stars, which seem to occur without pushes or pulls to maintain them. There seemed to be three kinds of/* p.320 */ motion. We must explain not only the motion of things we push around on the surface of the earth, but also the motion of bodies falling to earth and the unceasing motions of heavenly bodies. Aristotle explained that ordinary matter falls toward the earth because the earth is the center of the universe to which matter naturally moves. He proposed that celestial matter was fundamentally different in nature from matter on earth and that it therefore obeyed different laws. To Aristotle, celestial matter had the built-in quality of supplying from within itself the force necessary to maintain the observed motions.

We need not think that these separate explanations for three different classes of observed motions are foolish. We often do the same thing. When we see a piece of metal that attracts iron nails, we say it is a magnet—a different kind of matter from wood; and we may investigate its magnetic behavior separately from its nonmagnetic behavior. When we see a comb that attracts our hair, we say it is electrified, and we may explain its electrical behavior separately from its usual mechanical behavior. Of course we try, as the Greeks tried, to explain all we observe, but there are other desirable objectives. Explaining as much as we can with as few assumptions as possible is preferable to making a separate model for each new observation. As far as we can, we describe wood, magnets, and electrified combs in a single model, as simple as we can make it. Likewise, we try to explain all motion on one theory rather than three.

A modern Aristotle would hardly explain the unceasing nature of celestial motion by invoking a distinct kind of matter. We can send our own earthly matter into the celestial realm. The world of motion on earth and the unceasing motions of the planets are now united. The artificial satellites offer us an excellent demonstration that we need assume no difference between earthly matter and celestial. Our understanding of the motion of falling bodies, of heavenly bodies, and of bodies which we ourselves push and pull along the surface of the earth is now described in a single fundamental law of motion. The satellites were designed, built, and fired according to this law. Their behavior is one of many pieces of evidence that Newton's law of motion encompasses the three types of motions described by Aristotle.

// FIG 19-3: 线条图（三幅斜面示意：左 slope downward / motion downward / speed increases；中 slope upward / motion upward / speed decreases；右 no slope / does speed change?），印刷页 p.320 下部通栏；图题全文：19-3 From observing motion on inclined planes, Galileo reasoned that motion along a horizontal plane is steady.
#todofig("19-3")[From observing motion on inclined planes, Galileo reasoned that motion along a horizontal plane is steady.]

== Motion Without Force

For two thousand years after the time of Aristotle, the apparent difference between celestial motion and motion on earth halted significant progress in dynamics. Then, in the seventeenth century, Galileo took the first big step toward creating a single explanation of both these types of motion. He asserted that ". . . any velocity once imparted to a body will be rigidly maintained as long as there are no causes of acceleration or retardation, a condition which is approached only on horizontal planes where the force of friction has been minimized." This statement embodies Galileo's law of inertia. Briefly it says: When no force is exerted on a body, it stays at rest or it moves in a straight line with constant speed.

How did Galileo reach the startling conclusion, so different from everyday experience, that constant motion requires no force? He was/* p.321 */ studying the motions of various objects on an inclined plane. He noted that "in the case of planes that slope downward there is already present a cause of acceleration, while on planes sloping upward there is retardation." (See Fig. 19-3.) From this experience he reasoned that when the plane slopes neither upward nor downward there should be neither acceleration nor retardation: ". . . motion along a horizontal plane should be constant." Of course Galileo knew that such horizontal motions were not in fact constant, but he saw that when there was less friction, bodies moved for a longer time with nearly constant velocity. Because of his arguments he was convinced that friction provided the forces which stop bodies in horizontal motion, and that in the absence of all forces the bodies would continue to move forever. He therefore stated his result for the idealized situation in which no forces act.

// FIG 19-4: 线条图（三幅 U 形轨道：球自 initial position 滚下、沿上升斜面到 final position；第二幅上升斜面较缓；第三幅斜面为零、标 where is final position?），印刷页 p.321 顶部通栏；图题全文：19-4 Galileo observed that a ball tends to rise to its original height regardless of the slope of the incline. With zero slope, the original height can never be reached. Therefore, motion along a horizontal plane should be perpetual.
#todofig("19-4")[Galileo observed that a ball tends to rise to its original height regardless of the slope of the incline. With zero slope, the original height can never be reached. Therefore, motion along a horizontal plane should be perpetual.]

In a second series of experiments, Galileo showed that if he placed two of his inclined planes facing each other (as in Fig. 19-4, top), an object starting from rest would roll down one and up the other until it almost reached its original height. Friction prevented it from attaining this height, but Galileo saw that this height was the limit to the motion. He reasoned that if the slope of the upward plane is decreased, as in the middle of Fig. 19-4, the distance that the object will travel to reach its original height will increase. If, as in the bottom portion of Fig. 19-4, the slope is finally reduced to zero, so that the second plane is a horizontal surface, the object will never attain its initial height. It should travel on forever. "From this," Galileo again concluded, "it follows that motion along a horizontal plane is perpetual."

Galileo's experiments are not difficult, nor is there any evidence that he performed them with exceptional skill. Some, like the extension of the experiment at the bottom of Fig. 19-4 to the idealized case of perpetual motion, were not "real" experiments. They were experiments in thought alone. But they were based on solid fact. It is just this combination of thinking and fact that distinguishes Galileo's work. It was this combination which allowed him to pick out the useful idealization despite the great variety of observed motions. His principle of inertia was the great breakthrough which enabled Newton to build up our present understanding of dynamics.

Many of the motions Galileo analyzed, and/* p.322 */ those which Newton later studied, were so highly idealized that they seem to have very little to do with motions of real systems as we observe them. But it was only by careful consideration of these idealized situations that Galileo and Newton made their great contributions to mechanics. In the same way, we must look hard at very simple and idealized motions to obtain a real understanding of the basis of dynamics. Then, and only then, will we be ready to apply dynamics to the ordinary complex world.

// FIG 19-5a: 频闪照片（Dry Ice puck 在刻度尺上自左向右匀速运动，24 次闪光，刻度 10–90），印刷页 p.322 顶部通栏；图题全文：19-5a The motion of a Dry Ice puck. It moved from left to right while the light was flashed 24 times in 10 sec, or every 10/24 sec. The scale at the bottom is in centimeters. Here is a close approach to the ideal situation of motion without force. The puck has a nearly constant displacement in equal time intervals.
#todofig("19-5a")[The motion of a Dry Ice puck. It moved from left to right while the light was flashed 24 times in 10 sec, or every $10/24$ sec. The scale at the bottom is in centimeters. Here is a close approach to the ideal situation of motion without force. The puck has a nearly constant displacement in equal time intervals.]

// FIG 19-5b: 照片（Dry Ice puck 静置在光滑玻璃面上，装置特写，斜置刻度带 50/60/70/80），印刷页 p.322 左栏中部；图题全文：19-5b A Dry Ice puck, as described in the text, rests on a smooth glass surface. With such apparatus we can study almost frictionless motion.
#todofig("19-5b")[A Dry Ice puck, as described in the text, rests on a smooth glass surface. With such apparatus we can study almost frictionless motion.]

// FIG 19-5c: 照片（手揭开 puck 上盖，示内部 Dry Ice，底部有小孔），印刷页 p.322 左栏下部；图题全文：19-5c Dry Ice inside the puck changes into a gas which escapes through the hole in the bottom of the puck.
#todofig("19-5c")[Dry Ice inside the puck changes into a gas which escapes through the hole in the bottom of the puck.]

With modern equipment we can do experiments that almost realize Galileo's idealized experiment on motion without force. To get the flash photograph of Fig. 19-5(a), we used a Dry Ice puck sliding across a glass surface on a layer of gas. The gas bearing almost eliminates friction. In Fig. 19-5(b) you can see the puck we used. It is a heavy metal disc, highly polished on the bottom surface and carrying a container full of pieces of Dry Ice. This frozen carbon dioxide changes slowly into a gas which escapes through a small hole in the center of the bottom of the metal disc [Fig. 19-5(c)]. Thus a thin layer of gas is provided continuously between the metal disc and the glass surface; the puck floats on the gas layer.

The photograph of Fig. 19-5(a) was taken by flashing a light 24 times in 10 seconds, or every $10/24$ sec, as the puck coasted over the smooth glass surface. As you can see, the displacement of the puck between flashes is almost constant. The velocity changes hardly at all. From such experiments we can calculate that if the puck were set going at about 10 miles per hour on a long enough horizontal surface, it would coast for about $1/2$ mile!

// p.323
== Changes in Velocity When a Constant Force Acts

Galileo's law of inertia tells us that an object on which no force acts moves with unchanging velocity. If the velocity changes, we conclude that some force is acting on the object. What is the relation between force and change in velocity?

We shall begin our study of this question with the simplest experiment we can imagine. We shall apply a single force to a single object. To minimize other effects we use one of the same Dry Ice pucks on the same glass surface with which we examined motion with no force. The force we now apply is therefore the only force we need consider.

We need some way to recognize when the applied force is constant. For this purpose we employ a spring in the form of a loop attached to the puck (Fig. 19-6 a). It is common experience that the force exerted by a spring increases in some manner with the stretch in the spring. Also, whenever a particular spring is stretched a definite amount it seems to exert the same force. We shall assume that the force exerted by our loop is the same whenever it is stretched the same amount [Fig. 19-6(b)].

// FIG 19-6: 照片两幅（(a) 未拉伸的弹簧环，(b) 拉伸的弹簧环），印刷页 p.323 右栏上部；图题全文：19-6 (a) Unstretched spring loop before being mounted on puck. (b) The loop extended. Whenever this loop is stretched the same definite amount, we seem to get the same force.
#todofig("19-6")[(a) Unstretched spring loop before being mounted on puck. (b) The loop extended. Whenever this loop is stretched the same definite amount, we seem to get the same force.]

Now we pull our puck in such a way that the loop is always stretched the same amount, and record the motion of the puck by flash photography. The result of such an experiment is shown in Fig. 19-7. In this experiment the light flashed at intervals of $10/24$ second. We can see the successive positions of the puck, and we can see that the extension of the loop remained constant. The puck started from rest and moved/* p.324 */ on a straight-line path in the direction of the force we applied. Therefore, we can analyze this motion with the methods that we learned in Chapter 5.

// FIG 19-7: 频闪照片（puck 被弹簧环向右拉，刻度尺 10–90，各位置已量），印刷页 p.323 下部通栏；图题全文：19-7 The flash photograph shows the puck being pulled to the right. The light flashes were separated by 10/24 sec. A constant force was applied by keeping the loop extension constant. The displacement of the puck in each interval marked on the photograph has been measured and appears in Table 1.
#todofig("19-7")[The flash photograph shows the puck being pulled to the right. The light flashes were separated by $10/24$ sec. A constant force was applied by keeping the loop extension constant. The displacement of the puck in each interval marked on the photograph has been measured and appears in Table 1.]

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
#todofig("19-8")[To apply twice the original force, we attach two identical loops to the puck.]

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
#todofig("19-9")[The puck used in the first experiment is accelerated by twice the force used before. The interval between flashes is again $10/24$ second.]

Further experiments show that this result is general. Whenever we double the force on a given object, we double the rate at which its velocity changes. Moreover, if we make the force three times as large by putting three identical loops side by side, we triple the rate at which the velocity changes. From many measurements of this kind we conclude that the change in velocity of a body in a given time interval is proportional to the force $F$ that acts on the body.

We have now found two things. The change in velocity $Delta v$ increases with the length of time interval $Delta t$ and it is greater the greater the force. We can combine this information in one statement: $Delta v$ is proportional to $F Delta t$.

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
#todofig("19-10")[Apparatus used in an experiment to show that inertial mass does not change in chemical reactions.]

In terms of the measurements by which we determine them the gravitational mass and the inertial mass have no connection. To measure inertial mass we apply a force to an object and find its acceleration. Gravity is irrelevant. On the other hand, when we measure gravitational mass by using a balance in equilibrium under gravitational forces, we do not have any motion and we must have gravitational forces. Two measurements could hardly differ more completely. Nevertheless the properties of the gravitational mass are strikingly similar to those we have just found for inertial mass. The gravitational mass of one substance is proportional to the amount of the substance present. Gravitational masses of any substances add. Gravitational mass is conserved in chemical reactions.

The additivity of masses of each kind and the conservation of each kind of mass in chemical reactions suggest that the gravitational and inertial mass may be proportional for any object. This proportionality can be tested by measuring the inertial and gravitational masses of many different objects of many different compositions. In fact, such experiments have been done/* p.328 */
// 本批次停止点：p.327 右栏末 "In fact, such experiments have been done"（无句号），
// 段落跨页；p.328–334 由后续批次接续，不要在本文件补写。
