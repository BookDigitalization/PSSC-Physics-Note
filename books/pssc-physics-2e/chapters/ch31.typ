= Electromagnetic Induction and Electromagnetic Waves
#import "/common/series.typ": *
#import "/books/pssc-physics-2e/figures/ch31-figures.typ": *

// 本章脚注原书用 * 编号（同 ch29 的处理）。
#set footnote(numbering: "*")

// p.572
== Induced Current

After Oersted's discovery that an electric current is accompanied by a magnetic field, several people began to look for an "inverse" effect: Can a magnet produce a current?

Suppose you wanted to do some experiments to determine whether a magnet can produce a current. How would you proceed? You might wrap some wire around a magnet, connect it to a current meter to complete the circuit, and see what happens. When you found that the meter continues to read zero, you might try a bigger magnet. Disappointed, you try a more sensitive meter. Or, instead of a permanent magnet, you may want to get your magnetic field by passing current through a coil of wire. You would put a piece of soft iron inside the coil, making an electromagnet and thus getting a stronger magnetic field. And if you tried all of these things, you would be treading in the footsteps of that great experimenter, Michael Faraday. But, like Faraday, you wouldn't see the needle of your current meter budge.

Next you might see if what you know about the motion of charged particles in a magnetic field gives you any clues. From Chapter 30, you remember that the force on an electric charge in a magnetic field is proportional to the speed of the charge. So a stationary charge has no force on it, regardless of how strong the magnetic field. Immediately you might conclude: If I want to get a current in a wire in a magnetic field, I have to _move_ the wire!

In Fig. 31-1, a short, straight wire is being moved to the left across the magnetic field. The right-hand rule tells us the direction of the force on negative charges in the wire. The force is directed toward $Q$. Positive charges would be pushed toward the near end and negative charges toward the far end of the wire. Of course, you don't expect anything like complete separation of charges, because the electrostatic forces fight back. The positive charges near $P$ attract the negative charges near $Q$ and repel further positives from their end. This is just what happens in any open circuit when it is connected to a battery: charges build up on the ends of the wire. Figure 29-2 shows these charges registering on an electrometer.

In Fig. 31-2, the circuit has been completed/* p.573 */ outside the magnetic field, and a meter is inserted to indicate a possible current. Now charge can flow around the circuit. Will the meter register any current?

If you were to try this experiment in the laboratory, you would be pretty confident of seeing the meter needle deflect. This time your hopes are based on previous knowledge, not just on a hunch. If you saw nothing, you might again try a bigger magnet, or faster motion of the wire in the field, or a more sensitive meter. And eventually you would detect a current! We say that the motion of the wire loop through the magnetic field has _induced_ a current in the loop.

// FIG 31-1: 照片（装置模型：短直导线在磁极 N/S 间向左移动，箭头标 v，导线两端标 P、Q 与 + 电荷），印刷页 p.573 左栏中部；原书图题全文：31-1 As the wire moves to the left across the field of the magnet, charges in the wire are pushed toward the two ends.
// 图来源：扫描裁剪 p.573
#fig("31-1", image("/books/pssc-physics-2e/figures/fig31-1.png", width: 100%))[As the wire moves to the left across the field of the magnet, charges in the wire are pushed toward the two ends.]

// FIG 31-2: 照片（装置模型：手拉导线框横过磁极 N/S，框内接电流表 A，箭头标 v 与 I），印刷页 p.573 左栏下部；原书图题全文：31-2 As the wire loop is pulled across the magnetic field by an external force, current is induced in the loop. Note that part of the loop is in a region of very weak field, well away from the magnet.
// 图来源：扫描裁剪 p.573
#fig("31-2", image("/books/pssc-physics-2e/figures/fig31-2.png", width: 100%))[As the wire loop is pulled across the magnetic field by an external force, current is induced in the loop. Note that part of the loop is in a region of very weak field, well away from the magnet.]

It probably will not surprise you that doubling the velocity of the loop doubles the current; that if you move the loop at the same speed to the right instead of to the left, the current is reversed, but not changed in magnitude; or that turning the magnet upside down does the same thing, just reverses the induced current.

== Relative Motion

But suppose you moved the wire loop and the magnet together, at the same velocity (Fig. 31-3). Would you expect to induce a current in the loop?

When you think about this question, you realize that nowhere in Chapter 30 was anything said about moving magnets. You might make a shrewd guess at the answer, but it would be only a guess at this stage and you would have to check it by experiment. The result is—no induced current.

What do you conclude from this? You might, of course, conclude that you have to hold/* p.574 */ the magnet stationary to get induced current. Or you might be tempted to try the experiment shown in Fig. 31-4: keep the loop stationary and move the magnet. And if you did it, you would find that moving the magnet to the right and holding the loop at rest induces the same current in the loop as moving the loop to the left and keeping the magnet at rest, as in Fig. 31-2. Apparently, it is only relative motion that counts.

// FIG 31-3: 照片（装置模型：磁铁与导线框以同速 v 一起移动，框内电流表 A 读数为零，标 I = 0），印刷页 p.573 右栏下部；原书图题全文：31-3 When magnet and loop move along together, no current is induced.
// 图来源：扫描裁剪 p.573
#fig("31-3", image("/books/pssc-physics-2e/figures/fig31-3.png", width: 100%))[When magnet and loop move along together, no current is induced.]

// FIG 31-4: 照片（装置模型：导线框静止，磁极 N/S 以速度 v 向右移动，框内电流表 A 与 I），印刷页 p.574 左栏上部；原书图题全文：31-4 With the magnet moving to the right at speed v and the loop stationary, the induced current is the same as with the loop moving to the left at speed v and the magnet stationary. Apparently it is the relative motion that counts.
// 图来源：扫描裁剪 p.574
#fig("31-4", image("/books/pssc-physics-2e/figures/fig31-4.png", width: 100%))[With the magnet moving to the right at speed $v$ and the loop stationary, the induced current is the same as with the loop moving to the left at speed $v$ and the magnet stationary. Apparently it is the relative motion that counts.]

This idea may be familiar to you from your study of mechanics. You probably have had the experience of sitting in a car stopped at a traffic light and suddenly thinking you were rolling slowly backward, realizing a moment later that you were being fooled by the truck in the next lane moving slowly forward. If your car had no windows, is there any experiment you could perform inside to tell whether the car was moving forward, backward, or standing still? The laws of mechanics tell you that no dynamics experiment can detect absolute rest or uniform motion. Now it appears that the laws of electricity and magnetism show the same indifference to absolutes. They won't tell you "who is moving." They are the same in one frame of reference as in any other whose motion is uniform with respect to the first. This refusal of physical laws to give preference to one frame of reference over another became, in the hands of Albert Einstein, the cornerstone of the special theory of relativity.

// FIG 31-5: 照片（装置模型：小导线框整个处于磁极 N/S 间的均匀场内，框上标 R、Q、S、P 与电流表 A），印刷页 p.574 右栏下部；原书图题全文：31-5 When the whole loop is in a uniform magnetic field, the motion induces no current.
// 图来源：扫描裁剪 p.574
#fig("31-5", image("/books/pssc-physics-2e/figures/fig31-5.png", width: 100%))[When the whole loop is in a uniform magnetic field, the motion induces no current.]

== Magnetic Flux Change

In reading the last section, you have frequently come across the phrase "moving the magnet." How can we say the same thing in the language of magnetic field, without referring to the magnet which is the source of the field? Let us try some more experiments with induced currents and look for hints. Suppose we repeated the experiment of moving a loop in a magnetic field using a very small loop, small enough so that it stays in a region of uniform field throughout the motion (Fig. 31-5). It is only when part of the loop gets near the edge of the magnet, where the field gets weaker, that we see the meter needle budge. Is this a hint? Is it that the magnetic field has to be _changing_ at some part of the circuit?

We can test that hypothesis without moving either the circuit or the magnet. Using an electromagnet (Fig. 31-6), we can change the magnetic field by changing the current in the coils. When we throw the switch to start the current in the coils, a current is briefly induced/* p.575 */ in the loop. And when we open the switch to stop the current in the coils, a current is induced again, but in the opposite direction.#footnote[Historically, it was through this type of experiment that induced currents were discovered in 1831, by Michael Faraday in England and, independently, by Joseph Henry, who was teaching in a boys' school in Albany, New York.] It looks as if the hint that induced current is related to changing magnetic field has put us on the right track.

// FIG 31-6: 照片（装置：C 形电磁铁带线圈，导线 I 接开关；极间放带电流表 A 的导线框），印刷页 p.575 左栏中部；原书图题全文：31-6 Current can be induced in a stationary loop by changing the magnetic field of the electromagnet.
// 图来源：扫描裁剪 p.575
#fig("31-6", image("/books/pssc-physics-2e/figures/fig31-6.png", width: 100%))[Current can be induced in a stationary loop by changing the magnetic field of the electromagnet.]

// FIG 31-7: 照片（装置：同一电磁铁，大导线框套在极外、导线本身处于极弱场区，串接电流表），印刷页 p.575 左栏下部；原书图题全文：31-7 Current can be induced in a stationary loop when the magnetic field changes, even though the wire itself is in a region of very weak field.
// 图来源：扫描裁剪 p.575
#fig("31-7", image("/books/pssc-physics-2e/figures/fig31-7.png", width: 100%))[Current can be induced in a stationary loop when the magnetic field changes, even though the wire itself is in a region of very weak field.]

A slight modification of this last setup is shown in Fig. 31-7. Here we use a loop large enough so that no part of the wire is between the poles of the electromagnet. All the wire is in a region in which the magnetic field is practically zero. But when we throw the switch, the needle of the current meter jumps. So the induced current does indeed seem to depend on a changing magnetic field, but it does not require that the wire itself be in the strong part of the field. What does seem to be important is that we have a change in the "amount" of magnetic field passing through the closed loop of the circuit.

How can we describe the "amount" of magnetic field passing through the circuit loop in a way that applies to all the situations we have discussed (Fig. 31-2 through 31-7)? Certainly, the magnetic field strength, $B$, is one important measure of the "amount" of magnetic field, but this only describes the strength at each point. The field is spread out over an area, and we need to take account of the total magnetic field passing through the area enclosed by the loop of the circuit. We shall define a new quantity, the _magnetic flux_ $phi_B$, to measure the amount of magnetic field passing through a given area. For uniform fields, the magnetic flux is just the field strength times the area as long as the area is perpendicular to the magnetic field [Fig. 31-8(a)]. If the area is tilted at an angle so that the magnetic field does not run straight across it, less of the magnetic field passes through it [Fig. 31-8(b)]. For example, when we look at an area which is parallel to the lines of magnetic field, no magnetic field crosses it. It is only the component of the field perpendicular to a given area that carries magnetic field through that area. Thus, we shall define the magnetic flux through the area by

$ phi_B = bold(B)_(perp) A. $

The general case, in which $bold(B)$ is not uniform over the area $A$, is treated in the box.

// BOX：原书 p.576 右栏带框栏目（p.575 "treated in the box" 所指），标题为小型大写字母；数字版用 #sidebar 呈现（ch05/ch24 先例）。
#sidebar[
  #align(center)[#smallcaps[Magnetic Flux]]

  The definition $phi_B = bold(B)_(perp) A$ of the magnetic flux through a circuit loop is incomplete when the $bold(B)$ field is not uniform over the area of the loop. For the nonuniform case, it would make sense to use a suitable average of $bold(B)_(perp)$ over the area enclosed by the circuit loop. To find such an average, we shall cover this enclosed area by a network of tiny loops of area $Delta A$, chosen so small that $bold(B)_(perp)$ can be considered uniform over each of them (Fig. 31-9). The total flux, then, is just the sum of the flux contributions from all of the tiny loops, or

  $ phi_B = sum(bold(B)_(perp) Delta A) $

  over all the $Delta A$'s enclosed by the circuit loop. It can be shown that this sum of fluxes is independent of the way the network is drawn, as long as the $Delta A$'s are chosen small enough.
]

Armed with this new concept, we now attempt a general statement: To get induced current in a circuit, the magnetic flux through the circuit must be changing.

Let us test this statement to see how it applies in each situation:

In Fig. 31-2, part of the loop is outside the/* p.576 */ field. As the loop moves to the left, the effective area of loop in the magnetic field decreases, so the loop threads less and less magnetic flux, and current is induced.

The analysis for Fig. 31-4 is the same as for Fig. 31-2. It does not matter who moves; it is the change of flux through the loop that induces the current.

// FIG 31-8a: 立体线条图（磁极 N/S 间平放导线框，标 area A 与 circuit PQRS），印刷页 p.576 左栏中部；原书图题全文：31-8a The magnetic flux φ_B through the circuit PQRS is the product of the field B times the area A of the circuit: φ_B = BA.
// 图来源：CeTZ 重绘
#fig("31-8a", fig-31-8a())[The magnetic flux $phi_B$ through the circuit $P Q R S$ is the product of the field $B$ times the area $A$ of the circuit: $phi_B = B A$.]

// FIG 31-8b: 立体线条图（导线框对磁场倾斜，有效面积为阴影 PQRS'），印刷页 p.576 左栏下部；原书图题全文：31-8b When the circuit PQRS is oblique to the magnetic field, it intercepts less magnetic flux. The effective area A is now the shaded area PQRS'.
// 图来源：CeTZ 重绘
#fig("31-8b", fig-31-8b())[When the circuit $P Q R S$ is oblique to the magnetic field, it intercepts less magnetic flux. The effective area $A$ is now the shaded area $P Q R S'$.]

// FIG 31-9: 立体线条图（大扁平导线框罩在磁极区上方，两极间强场区画阴影），印刷页 p.576 右栏上部；原书图题全文：31-9 When the magnetic field is not uniform over the circuit, we consider the circuit as divided into a network of little loops. Each loop of the net is small enough so that it may be considered as being in a uniform field, and we can use our definition of flux. The flux through the whole circuit is defined as the sum of the fluxes through the separate loops of the net. The magnetic field is strong in the region between the poles and falls off rapidly outside this region. Hence, the major contribution to the flux comes from the region between the poles (shown shaded).
// 图来源：CeTZ 重绘
#fig("31-9", fig-31-9())[When the magnetic field is not uniform over the circuit, we consider the circuit as divided into a network of little loops. Each loop of the net is small enough so that it may be considered as being in a uniform field, and we can use our definition of flux. The flux through the whole circuit is defined as the sum of the fluxes through the separate loops of the net. The magnetic field is strong in the region between the poles and falls off rapidly outside this region. Hence, the major contribution to the flux comes from the region between the poles (shown shaded).]

// p.577
In Fig. 31-3, there is no relative motion, the flux through the circuit does not change; no current is induced.

In Fig. 31-6, the effective area of loop in the field stays the same (no motion). The flux threading the loop changes when the field changes; current is induced.

The same holds for Fig. 31-7, although there the flux is dense (the field is strong) only near the middle of the loop, well away from the wire. If this loop is placed with some of the wire in the strong part of the field, less flux is enclosed by the loop, so a given change of current in the coils gives less flux change through the loop and less induced current. To see that less flux passes through the loop in the displaced position, it may be helpful to think of the electromagnet as providing a given amount of flux for a given coil current. Then, in the displaced position, some of the flux which was passing through the loop now lies outside it. In fact, if the loop is moved over by half its own width, so that one wire goes right down the middle of the face of the electromagnet, it then encloses only half the flux it did before. (Incidentally, if the electromagnet is left on during the displacement, you will see the needle of the current meter twitch.)

Now let us look at some new situations:

In Fig. 31-10, the field is uniform over a circuit made of a spring. As the circuit is allowed to shrink, the flux through it decreases and current is induced.

In Fig. 31-11 (a), the loop is entirely in a uniform magnetic field, just as in Fig. 31-5, but the flux is changed by rotating the loop about a horizontal axis. The effective area $A$ [see Fig. 31-8 (b)] is now the projection of the loop on a horizontal plane. As the loop is turned out of the horizontal plane, the flux through it de/* p.578 */creases, and current is induced in the direction shown. When the loop is turned through 90°, the flux through it drops to zero [Fig. 31-11 (b)]. On further rotation, the flux starts increasing. From the point of view of the magnet (and of the reader), this is flux _down_ through the loop, as before; but from the point of view of someone riding on the loop, this is flux in the opposite direction. So the flux change has the same sign as before, and the current induced is still in the same direction in the loop. But when the loop has turned through 180°, its plane is horizontal again, the flux through it is maximum, so the rate of change of flux is instantaneously zero. Further rotation [Fig. 31-11 (c)] decreases the flux, giving rise to induced current in the opposite direction. What we have just described is, of course, a simple alternating-current generator. The huge generators that supply electric power for entire cities operate on the same principle.

The credit for unifying the description of such apparently different situations by the use of the flux concept must go to Michael Faraday. He was not only a most resourceful gadgeteer and experimenter, but in addition had the creative imagination to see that the results of many very different experiments could all be explained in terms of one general principle.

// FIG 31-10: 照片（两幅并置：双手把张长的弹簧圈压扁；压扁后的弹簧圈放在磁极 N/S 间的台面上，导线接电流表 A），印刷页 p.577 下部通栏；原书图题全文：31-10 Current is induced by changing the area of the circuit. Here an extended spring is allowed to contract to a smaller area.
// 图来源：扫描裁剪 p.577
#fig("31-10", image("/books/pssc-physics-2e/figures/fig31-10.png", width: 100%))[Current is induced by changing the area of the circuit. Here an extended spring is allowed to contract to a smaller area.]

// FIG 31-11a: 照片（装置模型：导线框在磁极 N/S 间绕水平轴旋转，标 R、Q、S、P 与电流表 A、I），印刷页 p.578 左栏上部；原书图题全文：31-11a Current is induced by changing the orientation of the circuit with respect to the magnetic field. As the loop rotates, the area of its projection on the horizontal plane changes.
// 图来源：扫描裁剪 p.578
#fig("31-11a", image("/books/pssc-physics-2e/figures/fig31-11a.png", width: 100%))[Current is induced by changing the orientation of the circuit with respect to the magnetic field. As the loop rotates, the area of its projection on the horizontal plane changes.]

// FIG 31-11b: 照片（装置模型：同框转过 90° 竖立，电流表 A 与 I），印刷页 p.578 左栏中部；原书图题全文：31-11b The flux through the loop is now zero. The area of the loop's horizontal projection will start to increase as the loop rotates. However, from the point of view of someone riding on the loop, the direction of the field will now be in the opposite direction through the loop. Hence, the flux is still decreasing and the induced current is still in the same direction as before.
// 图来源：扫描裁剪 p.578
#fig("31-11b", image("/books/pssc-physics-2e/figures/fig31-11b.png", width: 100%))[The flux through the loop is now zero. The area of the loop's horizontal projection will start to increase as the loop rotates. However, from the point of view of someone riding on the loop, the direction of the field will now be in the opposite direction through the loop. Hence, the flux is still decreasing and the induced current is still in the same direction as before.]

// FIG 31-11c: 照片（装置模型：框转过 180° 倒置，电流表 A 与 I），印刷页 p.578 右栏上部；原书图题全文：31-11c The situation is now the same as in (a) except that the loop now is upside down. As viewed from the outside, the current will flow in the same direction as in (a), but the ammeter will register a current in the opposite direction.
// 图来源：扫描裁剪 p.578
#fig("31-11c", image("/books/pssc-physics-2e/figures/fig31-11c.png", width: 100%))[The situation is now the same as in (a) except that the loop now is upside down. As viewed from the outside, the current will flow in the same direction as in (a), but the ammeter will register a current in the opposite direction.]

// p.579
== Induced EMF

If we try to make quantitative the relation between induced current and magnetic flux change, we find that there are other variables. If we choose wire of different dimensions or made of a different metal, the current also is different. Break the wire, and the current stops. The behavior of the current is just the same as if there were a battery in the circuit instead of a changing magnetic flux through the circuit. With a break in a circuit supplied by a battery, a current meter reads zero, but an electrometer indicates a potential difference across the break equal to the EMF of the battery. This leads us to try to analyze the situation of Fig. 31-2 to see if a given motion corresponds, not to a definite current, but to a definite EMF. We shall try to relate this EMF to the rate of change of magnetic flux. The relation we obtain, put to the test of experiment in "new" situations, will be found to hold generally, regardless of how the flux change is caused.

In Fig. 31-2, suppose that uniform motion of the loop with velocity $arrow(v)$ to the left across the magnetic field $arrow(bold(B))$ induces a current $I$ in the loop as shown. Then, as you know from Section 30-4, the force on the length $l$ of wire due to the magnetic field is

$ F_("magnetic") = I l B. $

If you apply the right-hand rule, you will see that this force is directed to the right, tending to stop the motion. To maintain the loop in constant velocity, this magnetic force must be balanced by an equal force $F$ to the left; that is just what the hand in the sketch is supplying. As it pulls the loop to the left, it does work. In the time interval $Delta t$, it pulls the loop along a distance $v Delta t$, doing an amount of work $W = F v Delta t$. But, since

$ F = -F_("magnetic") = - I l B, $

then the work done, in terms of electric and magnetic quantities, is just

$ W = - I l B v Delta t. $

This work provides the energy necessary to drive the current around the loop. The energy per charge needed to drive a charge around the loop is just what we call $cal(E)$, the EMF. The amount of charge passing any point of the circuit in time $Delta t$ is $I Delta t$, so the total energy needed to push this charge is $cal(E) I Delta t$. If we equate this to the work done in pulling, we get

$ cal(E) I Delta t = - I l B v Delta t $

$ "or" quad cal(E) Delta t = - l B v Delta t. $

The disappearance of $I$ from the equation is important, since it tells us that the length of the wire, the field strength, and the velocity are related directly to the induced EMF, rather than to the current. Why have we not eliminated the $Delta t$ as well? Because the length $l$ moving a distance $v Delta t$ sweeps out an area $l v Delta t$, the magnetic flux change is:

$ Delta phi_B = B l v Delta t. $

We substitute this into the right-hand side of the previous equation and solve for the induced EMF:

$ cal(E) = - (Delta phi_B)/(Delta t). $

We see that the induced EMF is proportional to the rate of change of the magnetic flux. That the proportionality constant turns out to be unity is due to the choice of the unit of magnetic field strength made in Section 30-4.

== Direction of the Induced EMF

What does the minus sign in the last equation mean? Somewhere in the argument we must have assigned a meaning to positive or negative flux without saying so explicitly. In the identification of $+ B l v Delta t$ as the flux change, we must have introduced a sign convention for flux. But rather than analyze what we mean by positive or negative $B$, $v$, and $Delta t$ separately, let us use the conservation-of-energy principle to arrive at an understanding of the negative sign.

Induced current in the loop gives rise to a magnetic field, and thus to magnetic flux threading the loop. This flux must oppose the flux change that induced the EMF in the first place. For if it did not, if the induced current set up magnetic flux _aiding_ the overall flux change, then the EMF would build up, causing the current to build up, causing the flux to build up, causing the EMF to build up, etc.—and all with no expenditure of energy. This property of the/* p.580 */ induced EMF was discovered by the German physicist H. F. Lenz, working in Russia. Lenz's law, in effect, allows energy conservation to limit the induced current. All the work done by the induced current has to be done by the force causing the flux change: by the hand in Fig. 31-2, by the turbine in the power-generating station that supplies your town's electricity.

== Electric Fields Around Changing Magnetic Fluxes

We can get a fuller understanding of the electromagnetic induction equation of Section 31-4 if we rewrite it, this time using "field" language rather than EMF. We owe this field description to James Clerk Maxwell, who also introduced another field relation (to be discussed in Section 31-7) and was then able to predict electromagnetic waves for the first time.

We begin this train of thought with an observation: magnetic field lines around currents always close. They do not start or stop anywhere. In fact, the field lines due to current in a very long, straight wire are perfect circles around the wire. On the other hand, the electric field lines described in Chapter 28 start on positive and end on negative charges. Is it possible for electric field lines to form closed loops, too?

To answer this, let us consider a circular wire loop of radius $r$ with a changing magnetic flux along its axis (Fig. 31-12). The law of induction tells us that an EMF is induced in the loop whenever there is a change of flux through the loop. An induced current will flow in the wire, which means that charges are being driven around the loop. There must be a net force on these charges to drive them around the circuit—to supply the energy used in heating the wire, for example. This force, measured per elementary charge, is just the electric field we are looking for. In this nice symmetrical example, there is nothing to distinguish one part of the circular loop from any other, so the electric field must have the same magnitude everywhere in the loop and must point along the wire.

We can find the magnitude of $E$ from the law of induction. The EMF was defined in Chapter 28 as the work per elementary charge, in this case in going all the way around the circuit, a distance $2 pi r$. The work per elementary charge is then related to the force per elementary charge by the relation $cal(E) = 2 pi r E$. In terms of the rate of change of flux, we get

$ 2 pi r E = - (Delta phi_B)/(Delta t). $

// FIG 31-12: 立体喷修示意图（圆形导线环绕着带阴影的圆柱，柱顶标 Δφ_B 下箭头，环上沿导线标 E 箭头与半径 r），印刷页 p.580 右栏上部；原书图题全文：31-12 When the flux changes through the shaded area, the magnitude of the electric field that circles around it must be the same everywhere along the wire. Therefore the energy per elementary charge received by a charge pushed all the way around the wire is 2πrE.
// 图来源：CeTZ 重绘
#fig("31-12", fig-31-12())[When the flux changes through the shaded area, the magnitude of the electric field that circles around it must be the same everywhere along the wire. Therefore the energy per elementary charge received by a charge pushed all the way around the wire is $2 pi r E$.]

// FIG 31-13: 立体喷修示意图（同一圆柱与 Δφ_B，但无导线，只有三层圆形电场线，标 E 与 r，图中注 E = Δφ_B/2πr），印刷页 p.580 右栏中部；原书图题全文：31-13 The induced electric field around a changing magnetic flux runs around in circles. Its magnitude varies inversely with the distance.
// 图来源：CeTZ 重绘
#fig("31-13", fig-31-13())[The induced electric field around a changing magnetic flux runs around in circles. Its magnitude varies inversely with the distance.]

// p.581
We see that the electric field does have a constant magnitude around a circle of radius $r$, just as we expected. But we also see that if we have a wire loop of greater radius, the $E$ field at that greater radius must be proportionally smaller, since the product of the field times the circumference must always equal the negative of the rate of change of flux.

But in Chapter 28 the electric field was defined to describe the force per charge regardless of whether a charge is really there or not. Maxwell pointed out that the law of induction should hold whether or not there are any actual circuits, that the lines of $E$ around a cylinder of changing magnetic flux would also exist in empty space, as indicated in Fig. 31-13. That this field is really there can be tested experimentally with charged particles not confined to a conducting circuit. There is a modern high-energy accelerating machine, the betatron, which speeds up the individual charged particles to high energies by using just such circular electric fields. In this machine, electrons in an evacuated ring are caused to move faster and faster around a changing magnetic flux (Fig. 31-14). They speed up in exactly the way we/* p.582 */ predict from the action of the electric field that arises from electromagnetic induction.

// FIG 31-14: 线条图（betatron 示意：中央立柱与外圈环形磁铁段，中部环形真空室），印刷页 p.581 下部通栏；原书图题全文：31-14 A schematic diagram of a betatron. The changing flux in the center produces an electric field which accelerates electrons. The electrons are made to move in circular paths by the outer ring of magnets. We correctly predict the paths from the local magnetic field for deflection and from the induced electric field giving the acceleration along the path.
// 图来源：CeTZ 重绘
#fig("31-14", fig-31-14())[A schematic diagram of a betatron. The changing flux in the center produces an electric field which accelerates electrons. The electrons are made to move in circular paths by the outer ring of magnets. We correctly predict the paths from the local magnetic field for deflection and from the induced electric field giving the acceleration along the path.]

// FIG 31-15: 线条图（四幅 (a)(b)(c)(d)：感应电场矢量 E⃗ 沿环形路径的分布；(a) 圆路径环绕减小中的磁通，(b) 不对心，(c) 非圆路径，(d) 不共面；(a)(d) 含带 Δφ_B 的阴影圆柱），印刷页 p.582 上部通栏；原书图题全文：31-15 The circulation law for the induced electric field around a changing magnetic flux. Divide the path into small segments. For each one take the component of E along the segment times the length of that segment. The sum of the contributions along the entire path is the circulation of E, or the induced EMF, and equals minus the rate of change of magnetic flux through the region bounded by the path, no matter what the shape of the path. In (a) the path is circular and is centered around a region of decreasing magnetic flux, as in Fig. 31-12. When viewed from directly above, the electric field vectors have the same length at every point on the path. In (b) the path is not centered around the changing flux, in (c) the path is not circular, and in (d) the path is not even in one plane. In these three cases the magnitude of E is not the same at every point on the path. Yet the circulation of E still equals minus the rate of change of the magnetic flux enclosed by the path.
// 图来源：CeTZ 重绘
#fig("31-15", fig-31-15())[The circulation law for the induced electric field around a changing magnetic flux. Divide the path into small segments. For each one take the component of $arrow(E)$ along the segment times the length of that segment. The sum of the contributions along the entire path is the circulation of $arrow(E)$, or the induced EMF, and equals minus the rate of change of magnetic flux through the region bounded by the path, no matter what the shape of the path. In (a) the path is circular and is centered around a region of decreasing magnetic flux, as in Fig. 31-12. When viewed from directly above, the electric field vectors have the same length at every point on the path. In (b) the path is not centered around the changing flux, in (c) the path is not circular, and in (d) the path is not even in one plane. In these three cases the magnitude of $arrow(E)$ is not the same at every point on the path. Yet the circulation of $arrow(E)$ still equals minus the rate of change of the magnetic flux enclosed by the path.]

We have considered only a special and very simple example of the description of the law of induction in "field" language. In the general case, when we do not have the nice symmetry of Fig. 31-12, we must take the component of $arrow(E)$ along the path times the length of path for which $arrow(E)$ has that component, and add up these contributions once around the given loop. We find that the resulting EMF still equals the negative of the rate of change of flux through the region bounded by the loop. Indeed, the loop need not be circular; it need not even lie in a plane; the law of induction still holds (Fig. 31-15). It is one of the fundamental laws of physics. It is often called a "circulation law" for electric fields.

== Magnetic Fields Around Changing Electric Fluxes

The electric field surrounding a cylinder of changing magnetic field (Fig. 31-13) is very similar to the magnetic field surrounding an electric current [Fig. 30-7 (a)]. It is perhaps not too surprising that the circulation laws for the two cases also came out to be very similar. We saw in Section 30-10 that

$ 2 pi r B = 2 pi K I $

is Ampère's circulation law for $arrow(bold(B))$. This is compared with

$ 2 pi r E = - (Delta phi_B)/(Delta t), $ /* p.583 */
the circulation law for $arrow(E)$, in Fig. 31-16 (a) and 31-16 (b).

// FIG 31-16a: 立体喷修示意图（竖直导线/针状电极通电流 I，周围画圆形磁场线，标 1/r），印刷页 p.583 左栏下部；原书图题全文：31-16a The magnetic field of an electric current circles the current, falling off in magnitude as 1/r.
// 图来源：CeTZ 重绘
#fig("31-16a", fig-31-16a())[The magnetic field of an electric current circles the current, falling off in magnitude as $1\/r$.]

// FIG 31-16b: 立体喷修示意图（带阴影圆柱标 Δφ_B/Δt 下箭头，周围圆形电场线，标 1/r），印刷页 p.583 右栏上部；原书图题全文：31-16b Similarly the electric field around a changing magnetic flux circles the flux and falls off as 1/r far from the region of strong magnetic field.
// 图来源：CeTZ 重绘
#fig("31-16b", fig-31-16b())[Similarly the electric field around a changing magnetic flux circles the flux and falls off as $1\/r$ far from the region of strong magnetic field.]

// FIG 31-17: 立体喷修示意图（两幅 (a)(b)：长直导线中断接入两块平行圆板，电流 I 沿导线与板轴流动，导线周围画圆形磁场线标 B），印刷页 p.583 右栏中部；原书图题全文：31-17 (a) A long straight wire has been broken and two parallel circular plates have been connected into the current path. (b) While the current flows, charging the plates, there will be circular magnetic field lines around the wire.
// 图来源：CeTZ 重绘
#fig("31-17", fig-31-17())[(a) A long straight wire has been broken and two parallel circular plates have been connected into the current path. (b) While the current flows, charging the plates, there will be circular magnetic field lines around the wire.]

In the first case, the magnetic field $arrow(bold(B))$ circles the current, and its magnitude falls off as $1\/r$ if the current remains constant; in the second case, the electric field $arrow(E)$ circles the changing magnetic flux, and its magnitude also falls off as $1\/r$ if the rate of change of magnetic flux remains constant. Only the direction of the arrows along the axes of the loops are different, as expected from the minus sign of the second equation. Also, both of these equations are only simple cases of the more general laws. For example, the general form of Ampère's circulation law tells us that the component of $arrow(bold(B))$ along a closed path times the length of path having that component, summed over the complete loop, is equal to $2 pi K$ times the total current crossing the surface bounded by the loop.

But what happens if the current is not steady? Let us consider the magnetic field near a long, straight wire which has been broken open so that two parallel plates, spaced a short distance apart, can be connected into the current path as shown in Fig. 31-17 (a). We can put the rest of the circuit so far away that we can assume axial symmetry, even make the plates circular so that we can be sure that any lines of $B$ will be circles. Charges will be supplied to the plates by the current in the wire, and during the pro/* p.584 */cess of charging there should be circular lines of $B$ around the wire as shown in Fig. 31-17 (b). At any instant during the charging, this $B$ should satisfy the circulation law:

$ 2 pi r B = 2 pi K I $

with $I$ the instantaneous current through the surface bounded by the circular line of $B$. But here we run into a paradox! There was nothing in Ampère's circulation law that said that the surface bounded by the loop had to be plane. In fact, when we had a very long wire alone, we could readily consider a cuplike surface (or any other shape bounded by the loop) and it made no difference to the statement of the circulation law [Fig. 31-18 (a) and (b)]. When the plates are in the circuit, however, suppose that we choose the cuplike surface so that it passes through the space between the plates across which there is no flow of charge, hence no current through the surface [Fig. 31-18 (c) and (d)]. Yet, there is a $arrow(bold(B))$ field, so the circulation $(2 pi r B)$ is not zero. The circulation law seems to have failed. We have a genuine paradox.

// FIG 31-18: 线条图（四幅 (a)(b)(c)(d)：(a)(b) 长直导线穿过平面/杯形曲面，均围绕圆形磁场线标 B；(c)(d) 导线中断接入两块平行圆板，杯形曲面穿过板间，仍围绕磁场线 B），印刷页 p.584 底部通栏；原书图题全文：31-18 (a) and (b). Nothing in Ampère's circulation law (applied here to the field of a long, straight wire carrying a current) said that the surface bounded by the loop had to be plane. (c) and (d). Applying the same reasoning when parallel plates are in the circuit, however, leads to a genuine paradox.
// 图来源：CeTZ 重绘
#fig("31-18", fig-31-18())[(a) and (b). Nothing in Ampère's circulation law (applied here to the field of a long, straight wire carrying a current) said that the surface bounded by the loop had to be plane. (c) and (d). Applying the same reasoning when parallel plates are in the circuit, however, leads to a genuine paradox.]

To resolve this problem we must do one of two things: either we must say that the circulation law for $arrow(bold(B))$ holds only for steady currents, or we must amend the law so that it holds also for this case where charges build up at some place in the circuit. We shall follow Maxwell's lead and do the latter.

First, we notice that, even though there is no current flow between the plates, there is an electric field between them at any instant after the charging begins, with lines from the positive charges on one plate to the negative charges on the other. Second, we notice that whenever there is current flow there will be a change occurring in the number of charges on the plates, and hence a change in the strength of the electric field. If we define electric flux $phi_E$ as the field $E$ times the area to which $arrow(E)$ is perpendicular, exactly parallel to the way we defined magnetic flux, we can describe this change in the strength of the electric field as a change in electric flux. Now, if we say this changing electric flux is in some sense equivalent to a current, we can "save" the circulation law for $arrow(bold(B))$. What crosses the cuplike surface bounded by our loop [Fig. 31-18 (d)] is not a real current but a changing electric flux.

In the box it is shown how the change in elec/* p.585 */tric flux is related to the change in the charge on the plates. We see there that the total current needed to make Ampère's circulation law correct when the currents are not steady is the sum of the true current, $I$, and the "equivalent current," $1/(4 pi k) (Delta phi_E)/(Delta t)$, where $k$ is the constant in Coulomb's law. For the cuplike surface passing between the plates, the true current is zero and the "equivalent current," due to the changing electric flux, is all-important. There,

$ 2 pi r B = (2 pi K)/(4 pi k) (Delta phi_E)/(Delta t) $

$ = 1/(9 times 10^16 "m"^2\/"sec"^2) (Delta phi_E)/(Delta t). $

The importance of this term, added by Maxwell, is not so much that it resolved the paradox but that it led him to predict electromagnetic waves, and to say, many years in advance of experimental proof, that light is simply electromagnetic radiation.

The fact that a changing electric flux produces a magnetic field has always been very difficult to show experimentally. Even today, the existence of electromagnetic waves, behaving just as Maxwell predicted, is the most convincing proof of the equivalence between current and the changing electric flux.

// BOX：原书 p.585 通栏带框栏目（无标题），由正文 "In the box it is shown…" 引出，给出"等效电流"推导；数字版用 #sidebar 呈现（ch05/ch24 先例）。
#sidebar[
  There are many ways of seeing exactly how the electric flux is related to the charge. One of the easiest is to consider a small body with a charge $Q$ on it, which we can surround, in imagination, with a sphere of radius $r$. The electric field which is directed straight outward along the radii is of strength

  $ E = k Q\/r^2. $

  The area of the sphere is $4 pi r^2$. Consequently, the total outward flux (field times area, which is in this case everywhere perpendicular to the field) is

  $ phi_E = 4 pi r^2 E = 4 pi k Q. $

  The flux is thus independent of the radius; it is the same for all spheres surrounding the charge $Q$. Hence the rate of change of electric flux is:

  $ (Delta phi_E)/(Delta t) = 4 pi k (Delta Q)/(Delta t). $

  But $Delta Q\/Delta t$ is just the current flowing onto the body to charge it. Since

  $ (Delta Q)/(Delta t) = 1/(4 pi k) (Delta phi_E)/(Delta t), $

  the quantity $1/(4 pi k) (Delta phi_E)/(Delta t)$ must have the magnitude of the charging current at any instant. It is a sort of "equivalent current" in a region where there is not a true current but a changing electric field instead.

  We can use this "equivalent current" to amend the circulation law for $arrow(bold(B))$ in our problem with the parallel plates connected to the very long wire. To the true current we add the "equivalent current" term and obtain

  $ 2 pi r B = 2 pi K (I + (Delta Q)/(Delta t)) $

  $ = 2 pi K (I + 1/(4 pi k) (Delta phi_E)/(Delta t)). $

  In Section 27-7 we found that $k = 2.3 times 10^(-28) "newton-meter"^2\/("elem. ch.")^2$. Since we now know that one elementary charge is the same as $1.6 times 10^(-19)$ coulombs, we can readily determine that in practical units

  $ k = (2.3 times 10^(-28))/(1.6 times 10^(-19))^2 = 9 times 10^9 "newton-meters"^2\/"coul"^2. $

  From Section 30-11 we know that

  $ K = 2 times 10^(-7) "newton"\/"amp"^2. $

  Therefore the contribution to the circulation from the "equivalent current" is

  $ (2 pi K)/(4 pi k) (Delta phi_E)/(Delta t) = (4 pi times 10^(-7) "nt"\/"amp"^2)/(4 pi (9 times 10^9 "nt-m"^2\/"coul"^2)) (Delta phi_E)/(Delta t) $

  $ = 1/(9 times 10^16 "m"^2\/"sec"^2) (Delta phi_E)/(Delta t). $
]

// p.586
// FIG 31-19: 线条图（两幅 (a)(b)：(a) 磁场 B⃗ 在 sharp boundary 左侧均匀、右侧为零，边界平行 y–z 平面以 v⃗ 向 +x 移动，x–y 平面矩形线圈标 l、L；(b) 感应电场在 x–z 平面产生变化电通量，感应磁场 B⃗′ 与原 B⃗ 同向），印刷页 p.586 左栏上部与中部；原书图题全文：31-19 (a) A region of space containing magnetic field B = constant to the left, and B = 0 to the right of a sharp boundary. The boundary, a plane parallel to the y-z plane, is assumed to move to the right with a velocity v. Magnetic flux through a rectangular loop in the x-y plane increases at a rate Blv, inducing an electric field in the left leg of the loop. (b) The induced electric field causes a changing electric flux in a rectangular loop in the x-z plane at the rate Elv, inducing a magnetic field B′ in the same direction as the original B.
// 图来源：CeTZ 重绘
#fig("31-19", fig-31-19())[(a) A region of space containing magnetic field $B =$ constant to the left, and $B = 0$ to the right of a sharp boundary. The boundary, a plane parallel to the $y-z$ plane, is assumed to move to the right with a velocity $arrow(v)$. Magnetic flux through a rectangular loop in the $x-y$ plane increases at a rate $B l v$, inducing an electric field in the left leg of the loop. (b) The induced electric field causes a changing electric flux in a rectangular loop in the $x-z$ plane at the rate $E l v$, inducing a magnetic field $arrow(bold(B))'$ in the same direction as the original $arrow(bold(B))$.]

== The Mechanism of Electromagnetic Radiation

The two circulation laws enable us to derive the important properties of electromagnetic waves in empty space. We must first rewrite the laws to include loops which are made of straight-line segments instead of symmetrical circular paths. We need the component of each field in the direction of the path at that point; we multiply by the length of path for which the field component has this particular value and then sum up the result over all segments of the loop. Thus,

$ cal(E) = sum E_l l = - (Delta phi_B)/(Delta t), $

$ sum B_l l = 1/(9 times 10^16 "m"^2\/"sec"^2) (Delta phi_E)/(Delta t), $

where the capital sigma ($Sigma$) means "sum of" around the whole loop. (We have left out the ordinary current term $I$ because there are no moving charges in the part of space we shall be considering—in fact, no stationary charges either, since there is no material substance at all.) These are the two laws which Maxwell combined to predict electromagnetic waves. We can follow his argument physically if we _assume_ that a changing field exists in space, and examine the circulation laws to see what would happen.

Let us consider a magnetic field $arrow(bold(B))$, uniform where it exists but with a sharp front face or edge—so that $B = 0$ to the right of this face and $B =$ constant to the left of it. Assume that this boundary between "field" and "no field" moves through space with a velocity which we call $arrow(v)$. Figure 31-19 (a) indicates such a field, pointing toward us in what is shown as the z direction, with its boundary moving to the right, in the x direction. Now think of a rectangular loop lying in the x-y plane, with right angles to $arrow(bold(B))$; its y dimension is $l$, and its length $L$ is greater than the distance the boundary will move in the time $Delta t$ for which we consider the motion. The figure indicates the beginning of the interval $Delta t$, with one leg of the loop lying just inside of the field region. Then in time $Delta t$ the flux through the loop will increase by

$ Delta phi_B = B v l Delta t. $

// p.587
This expression looks very familiar: it is, in fact, much like an equation near the end of Section 31-4. It is true that there we were dealing with a real circuit and here our loop is imaginary, but we have found that the circulation law holds just as well for imaginary loops as for real wire circuits. There is a flux change through the surface bounded by the loop, and therefore an EMF. If we look to see what contributes to the sum of all the $E_l l$'s, we notice that the right end of the loop is far away, and the contributions from the two sides parallel to x would cancel each other as one traverses the whole loop. There must be an $arrow(E)$ somewhere to satisfy the circulation law, and an $arrow(E)$ upward in the y direction along the back segment of the loop will just do it. We can get the magnitude of $arrow(E)$ from

$ (Delta phi_B)/(Delta t) = B v l = E l. $

Therefore, $E = v B$ at the left of the loop. Can you check that $arrow(E)$ is up along y, not down, by Lenz's law?

This electric field, at right angles to $arrow(bold(B))$, must exist everywhere to the left of the moving edge of $arrow(bold(B))$, since to apply the circulation law for $arrow(E)$ we could use any loop which is partly inside and partly outside the region. Thus the field $arrow(bold(B))$ whose boundary moves with velocity $arrow(v)$ is accompanied by an electric field with right angles to both $arrow(v)$ and $arrow(bold(B))$, of magnitude $E = v B$. But the circulation law relating $B$ to the change of _electric_ flux must also be satisfied. If we consider a rectangular loop in the x-z plane, at right angles to the loop we considered before, there is a change of electric flux through its surface in time $Delta t$, and therefore an induced magnetic field somewhere along the perimeter of the loop [Fig. 31-19 (b)]. Using the arguments which are exactly similar to those we have just used, we get:

$ Delta phi_E = E v l Delta t $

and

$ (Delta phi_E)/(Delta t) = E v l. $

If we call $arrow(bold(B))'$ the magnetic field induced according to the second circulation law, it follows that there must be a field $arrow(bold(B))'$ everywhere behind the advancing front of $arrow(E)$, and at right angles to $arrow(E)$, such that

$ B' = (E v)/(9 times 10^16 "m"^2\/"sec"^2). $

This $arrow(bold(B))'$, which accompanies $arrow(E)$, is in the same direction as the $arrow(bold(B))$ with which we began. If we eliminate $E$ from the two equations, we find

$ B' = (v^2 B)/(9 times 10^16 "m"^2\/"sec"^2). $

Thus far, we have said nothing about the magnitude of $v$. Now we see that if

$ v = 3 times 10^8 "m"\/"sec", $

then $B' = B$; in short, the field $arrow(bold(B))$ maintains itself and a nonoscillating field $arrow(E)$, the whole configuration moving along with a speed of $3 times 10^8$ m/sec, a unique speed called $c$.

For simplicity we have considered fields with an abrupt front edge. The same argument can be justified for a series of steps, either up or down in terms of field strength. The time $Delta t$ can be made as short as we like, so that the dimension of the loop in the direction of field propagation may be taken correspondingly small; for every increment (positive or negative) of one field there is a corresponding increment of the other, satisfying the same relation we have shown in detail for a sudden step from zero to a uniform field. Thus, the field changes may be continuous from one point to the next, and can have any arbitrary profile in space; for example, the field may vary in space like a sine function. At any point in such a moving configuration, $E = c B$ at any instant, and the field pattern moves through space with speed $c$, which is just the speed of light. This conclusion from the circulation laws for electric and magnetic fields led Maxwell to conclude "that light itself (including radiant heat, and other radiations if any) is an electromagnetic disturbance in the form of waves. . . ." In Maxwell's time there was no direct evidence of the electrical character of light, or of any other radiation. More than twenty years after this prediction Heinrich Hertz was able to generate radiation which we now call radio waves, using machinery that was obviously electrical, and to show that the waves do travel with the speed of light. Then Maxwell's theory was brilliantly confirmed. In the next section we shall look briefly at the evidence for the existence of electromagnetic radiation and its electrical nature.

// p.588
== Evidence for Electromagnetic Radiation; The Electromagnetic Spectrum

// FIG 31-20: 线条漫画图（两幅 (a)(b)：(a) 观察者与匀速运动的点电荷 v⃗ 并排走，只看到径向 Coulomb 电场 E⃗；(b) 电荷从观察者身边掠过，除电场外还看到环绕的磁场 B⃗），印刷页 p.588 右栏上部；原书图题全文：31-20 (a) If we walk along beside a moving charge, we see only its Coulomb field. (b) If the charge moves past us, we also see a magnetic field in the same region.
// 图来源：CeTZ 重绘
#fig("31-20", fig-31-20())[(a) If we walk along beside a moving charge, we see only its Coulomb field. (b) If the charge moves past us, we also see a magnetic field in the same region.]

All electric and magnetic fields arise from charges and their motions. When should we expect these fields to radiate away from the electric particles from which they originate? An electric charge at rest has only a radial Coulomb field which falls off as the inverse square of the distance and does not propagate away from it. A charge in constant-velocity motion is really no different from a charge at rest (Fig. 31-20). If we walk alongside it, we see the charge at rest and the field around it is a Coulomb field. If we move past it, or it moves past us, its electric field stays with the charge. Because of the changes of the electric flux through any region, we shall also see a magnetic field. But this magnetic field is as much attached to the moving charge as the Coulomb field. So the electric and magnetic fields stay with a charge in constant-velocity motion. They do not radiate away.

On the other hand, if we accelerate a charge, it cannot stay at rest in any dynamical frame of reference in which Newton's laws and the laws of electromagnetism apply. At that moment, we have our only chance to start a pulse of crossed electric and magnetic fields moving away. To find electromagnetic radiation, then, we should look for radiation from accelerated charges.

Let us check up experimentally on what happens when we accelerate charges. A radio transmitting station pumps charges along an antenna, first in one direction and then in the other direction. They do not move at constant velocity but go back and forth, accelerated first one way and then the other. The radio waves which break away from the antenna travel at $3 times 10^8$ meters per second. Evidently they arise from the accelerated motions of the charges pushed back and forth along the antenna. When we stop high-speed electrons on the target of an X-ray tube, we give them a rapid backward acceleration to bring them to rest. X rays radiate away from the region where the charges are accelerated. On measuring the speed of propagation of X rays, we find that it also is $3 times 10^8$ meters per second.

In a synchrotron—a machine designed to accelerate electrons to high speeds—electrons of tremendous energies are forced around large orbits by deflecting magnetic fields. If we look around the orbit, we see light coming out. Indeed, the energy to which we can bring the electrons is limited in practice by the energy they radiate in light as they are accelerated by the deflecting magnetic fields. We feed in energy from a huge electrical oscillator as rapidly as we can, but at some speed of motion of the electrons it is radiated away as fast as we can supply it. Ordinary visible light is therefore electromagnetic radiation with its origin in the acceleration of electric particles. The coincidence between the speed of light and the speed of electromagnetic radiation as calculated by Maxwell was no accident. All of the radiations we have mentioned travel at $3 times 10^8$ meters per second; all of them are electrical in origin; they are all electromagnetic radiation (Fig. 31-21).

// FIG 31-21: 坐标/频谱条带图（log 横轴 f in cycles/sec 10^4…10^20 与 λ in meters 10^4…10^-20，标注 radio waves、microwaves、infrared、visible、ultraviolet、x-rays、γ-rays 各波段；原书图题无图号前缀，正文 Fig. 31-21 的引用在本页右栏），印刷页 p.589 顶部通栏；原书图题全文：The electromagnetic spectrum: this is a continuous range of radiation spreading from gamma rays to radio waves. The descriptive names for sections of the spectrum are historical; they merely give a convenient classification according to the source of the radiation. The physical nature of radiation is the same throughout the whole range. In all sections it has the same speed, the same electromagnetic nature, and the only difference from one part of the spectrum to another is in frequency and wavelength. The regions with historical names overlap, but the names still give a hint of the common sources: radio waves and microwaves from electrons moving in conductors; infrared from hot objects; visible light from very hot objects; ultraviolet from arcs and gas discharges; X rays from electrons striking a target; gamma rays from nuclei of radioactive atoms.
// 图来源：CeTZ 重绘
#fig("31-21", fig-31-21())[The electromagnetic spectrum: this is a continuous range of radiation spreading from gamma rays to radio waves. The descriptive names for sections of the spectrum are historical; they merely give a convenient classification according to the source of the radiation. The physical nature of radiation is the same throughout the whole range. In all sections it has the same speed, the same electromagnetic nature, and the only difference from one part of the spectrum to another is in frequency and wavelength. The regions with historical names overlap, but the names still give a hint of the common sources: radio waves and microwaves from electrons moving in conductors; infrared from hot objects; visible light from very hot objects; ultraviolet from arcs and gas discharges; X rays from electrons striking a target; gamma rays from nuclei of radioactive atoms.]

The common speed of these radiations and their origin from accelerated charges is not the only evidence we have for their electromagnetic nature. There is other evidence connecting the whole spectrum of radiation from X rays to radio waves. If we accelerate charged particles back and forth with a given frequency, the radiant electric and magnetic fields that we shake off from them should have this frequency of oscillation. Each radio-transmitting station pulses charge back and forth through its antenna at a definite frequency. It must impart this frequency to the radio waves which it sends out. The oscillating electric field in these waves should in turn drive charges back and forth in the receiving antenna at the same frequency. Are those oscillating currents really there? We detect the radio sig/* p.589 */nals by tuning the radio receiver, and we pick up a particular radio station when we have tuned our receiver to exactly the same frequency that the transmitter puts out. The oscillation frequency has been carried from the transmitter to us by the electromagnetic radiation.

With various circuits and antennas we can make transmitters that will send out radio waves of frequencies from about $10^4$ cycles per second to about $3 times 10^11$ cycles per second. All of these electromagnetic waves travel with the speed of light. So we can measure by interference—which we mentioned on page 30—from the wavelengths of about 30 kilometers down to the region of a millimeter. At the long-wavelength end these waves will diffract around any normal obstacle; but as the frequency rises, they behave more and more like light, traveling in straight lines and clearly reflecting and refracting as light does.

Even at the highest radio frequencies that we can generate, the wavelength of electromagnetic radiation is many times longer than the longest wavelength of visible light. In between lies the region of heat radiation. This radiation is emitted by colliding molecules in hot gases. The thermal motions of the molecules involve accelerations of their charges with resulting emission of magnetic radiation of higher frequencies than we can produce with electrical circuits of man-made sizes.

At still higher temperatures—in arcs and sparks, for instance—the disturbed atoms emit light—infrared, visible, or even ultraviolet light. The visible part of the spectrum corresponds to frequencies of between $4 times 10^14$ cycles per second and $8 times 10^14$ cycles per second. Here we have long passed the region where we can directly measure the frequency, but we can identify the frequencies in light of a single spectral color by measuring the wavelengths. In this way, by using spectroscopes with the air pumped out, we can find the frequencies of the ultraviolet radiations emitted by atoms. These frequencies run up to a few times $10^15$ cycles per second.

For microwaves, infrared, visible light, and perhaps even ultraviolet, special intense phase-locked sources can be made. These are called masers (with an "m" for microwaves), irasers, or lasers. Their special nature was described briefly in Section 18-3. They have been made only with rather small total power so far, but that power is so concentrated in frequency and direction that the radiations have quite impressive effects on any absorbing matter.

Besides emitting light, atoms absorb it. An atom of a particular kind will absorb light of only certain very definite frequencies. Presumably, these are the frequencies of the natural motions of the electrons in the atom. The atom is tuned only to these frequencies and will respond only to electric fields which oscillate with them. We cannot tune atoms in the way that we can tune an oscillatory circuit that we build ourselves. But by looking for the right kind of

// p.590
atom, we may be able to find an electronic motion tuned in a frequency region in which we want to absorb light.

At higher frequencies we come to the region of X rays. Here we can make a crude estimate of the frequencies expected by calculating the time during which the high-speed electrons in an X-ray tube are decelerated when they crash into the target of heavy metal in the tube. We expect that the frequencies of the X rays generated will run up to approximately one divided by this time. If the frequency of the X ray is not too high, its wavelength will be about the size of an atom. Then we can use the regular grating spacing ruled in crystals by the natural repetitions of the atoms to get a measurement of the wavelength. Also, indirect measurements, measurements that you will be able to understand from the discussion in Chapter 33, agree with the frequencies we compute from the crystal-grating measurements of wavelength. These indirect measurements can be extended to still higher frequencies, and they show that the X-ray frequencies observed are those we predict from our estimates of the stopping time of the accelerated charges.

Finally, at enormously high frequencies, we come to gamma rays. They are emitted spontaneously in some radioactive decay processes. Like light, they travel in straight lines at $3 times 10^8$ m/sec and cannot be deflected by electric or magnetic fields. The same kind of measurement that we use to determine high X-ray frequencies shows that there are gamma rays with a frequency of $10^21$ cycles per second.

All these electromagnetic radiations carry energy. When they are absorbed, the body absorbing them heats up. This means that electromagnetic radiation, as we expect, can only be emitted in a process in which energy is supplied. As we assumed at the beginning, the radiating electric and magnetic fields must be set up when a force accelerates a charge. The evidence that electromagnetic radiation arises from accelerated charges is now overwhelming. Electromagnetic radiation exists; it is propagated with the speed of light, and it arises from accelerated charges.

// p.590 起章末栏目：FOR HOME, DESK, AND LAB（习题 1–31 跨 p.590–593；章末无独立 Problems 标题，全部并入本 sidebar；带 * 的题用 #short-problem）。
#sidebar[
  #block(sticky: true)[#align(center)[#text(size: 1.15em, weight: "bold")[FOR HOME, DESK, AND LAB]]]

  + #short-problem("31-1")[Where will the charges shown in Fig. 31-1 be located if the wire is moved in the opposite direction? (Section 1.)]

  + #short-problem("31-1")[\(a) In which direction is the force (due to motion through the magnetic field) on charges in the side arms of the loop of Fig. 31-2? \
    #h(1em)\(b) Does this force help push the charges around the loop? (Section 1.)]

  + \(a) Analyze the situation of Fig. 31-5 entirely from the point of view of the forces on charges in the wire as it moves through the magnetic field, and show why there is no induced current. \
    #h(1em)\(b) Continue this line of argument to show why there is induced current as one side of the loop gets into the weaker field at the edge of the magnet.

  + #short-problem("31-3")[In Fig. 31-5, would you expect induced current if the magnet were moved while the loop was held stationary? (Section 3.)]

  + #short-problem("31-3")[In Fig. 31-11, as the loop of wire rotates, at what orientation \(a) is the maximum current induced, \
    #h(1em)\(b) does the induced current reverse direction? (Section 3.)]

  + #short-problem("31-3")[Why can't you induce a current in a loop of wire by moving it parallel to itself in a uniform field? (Section 3.)]

  + #short-problem("31-3")[A loop of wire with an area of $0.5 "m"^2$ is in a uniform field of $2 times 10^(-2)$ newton/amp-m. What is the flux through the loop if the plane of the loop is perpendicular to the field? (Section 3.)]

  + What would be the magnetic flux inside a long solenoid 4.0 cm in diameter with 10 turns per cm of length when the current is 1.0 amp?

  // p.591
  + #short-problem("31-4")[If you were pulling the loop in Fig. 31-2 at a fixed speed, would you find it easier to pull if its electrical resistance were increased? (Section 4.)]

  + #short-problem("31-4")[Does it take more work to pull a coil out of a magnetic field at high speed or at low speed? (Section 4.)]

  + #short-problem("31-4")[What EMF is induced in a 5-cm-long wire moving with a speed of 10 m/sec across a field of 0.02 newton/amp-m? (Section 4.)]

  + #short-problem("31-4")[What EMF is induced in a loop of wire if the flux through the loop changes at a rate of 0.5 newton-m/amp-sec? (Section 4.)]

  + Suppose that in Fig. 31-2 the magnetic field strength is 0.5 newton/amp-m, $l$ is 10 cm, the resistance of the loop is 0.5 ohm, and the loop is moved at a constant speed of 2 m/sec. \
    #h(1em)\(a) What is the EMF generated in the wire? \
    #h(1em)\(b) What is the current in the circuit? \
    #h(1em)\(c) What is the magnetic force acting on the wire?

  + Figure 30-17 is a diagram of an electric motor. \
    #h(1em)\(a) Explain how you could use the same arrangement of magnetic fields and wire loop to make a generator that would produce current in only one direction in an external circuit. \
    #h(1em)\(b) How should the wire loop be oriented in the magnetic field when the commutator interchanges the connections between the ends of the loop and the wires of the outside circuit?

    // FIG 31-22: 线条电路图（整页宽框图：矩形导线回路 A–B–C–D，左方虚线轴 P₁，中部虚线轴 P₂，P₂ 处画旋转箭头，右边 B 点接至电磁铁 N 极；标 A、B、C、D、P₁、P₂），印刷页 p.591 左栏下部；原书图题全文：31-22 For Problem 15.
    // 图来源：CeTZ 重绘
    #fig("31-22", fig-31-22())[For Problem 15.]

  + The rectangular wire loop shown in Fig. 31-22 is in a uniform magnetic field. \
    #h(1em)\(a) In what direction (clockwise or counter-clockwise) is the induced current when the loop is in the plane of the paper and _BC_ is moving into the page about $P_1$ as an axis? About $P_2$? \
    #h(1em)\(b) For a given speed of rotation, how would the induced currents compare when the loop is rotated about $P_1$ and then about $P_2$? \
    #h(1em)\(c) For a given speed of rotation, how does the induced EMF depend on the area of the loop? \
    #h(1em)\(d) If the magnetic field has a magnitude of 1.5 newtons/amp-m, _AB_ = 10 cm, and _BC_ = 4 cm, what is the maximum induced EMF (in volts) when the loop is rotating about $P_1$ at 19.1 revolutions per second ($120/(2 pi)$ rps)?

    // FIG 31-23: 线条电路图（整页宽框图：细长 U 形导线，上边长 15 cm 标 A 端接电流表，下边距上端 2 cm 标 B 端；U 形可动导线 AB），印刷页 p.591 右栏下部；原书图题全文：31-23 For Problem 16.
    // 图来源：CeTZ 重绘
    #fig("31-23", fig-31-23())[For Problem 16.]

  + A U-shaped wire (Fig. 31-23) has a movable wire _AB_ connected to it. This arrangement is in a uniform field perpendicular to, and into, the page. \
    #h(1em)\(a) If the magnetic field strength is 40 newtons/amp-m, what is the induced EMF (in volts) when _AB_ is in the position shown and moving at 20 cm/sec? Calculate this first from the rate of flux change, and then from the magnetic force on the elementary charges in the wire. \
    #h(1em)\(b) What is the induced EMF when _AB_ is 5.0 cm from the left end and moving at 20 cm/sec? At 10 cm/sec? \
    #h(1em)\(c) At what rate is energy fed into the loop when _AB_ moves at 20 cm/sec and the induced current is 2.0 amperes? \
    #h(1em)\(d) If the induced current is 2.0 amperes, what force is needed to move _AB_ at 20 cm/sec?

  + Suppose that the moving circuit of Problem 13 has a mass of 200 grams, and that the external force is suddenly removed when it is moving at 2 m/sec. What will its motion be like afterwards?

  + #short-problem("31-5")[If we applied a constant force to the loop in Fig. 31-2, would the loop accelerate uniformly as long as the segment of length $l$ was in the magnetic field? (Section 5.)]

  // p.592
  + A loop of wire _JKL_ lies between the pole pieces of a magnet with the plane of the loop parallel to the pole pieces, as shown in Fig. 31-24(a). It is connected to a sensitive ammeter whose pointer stands at the center of the scale when there is no current, and which is so constructed that the pointer swings toward the terminal ($P$ or $Q$) at which the current enters the ammeter. \
    #h(1em)\(a) Which way does the pointer swing when the loop is pulled out of the field of the magnet? When it is put back as it is in Fig. 31-24(a)? \
    #h(1em)\(b) Which way does the pointer swing when the loop is put back as it is in Fig. 31-24(b)? \
    #h(1em)\(c) How does the pointer move when the loop is turned over from the first position to the second without being taken out of the field of the magnet?

    // FIG 31-24: 线条装置图（两幅 (a)(b)，每幅上为 S 极、下为 N 极磁体，中间导线框标 J、K、L（b 中标 J′）与电流表 P、Q，磁场 B⃗ 向上），印刷页 p.592 顶部通栏；原书图题全文：31-24 For Problem 19.
    // 图来源：CeTZ 重绘
    #fig("31-24", fig-31-24())[For Problem 19.]

  + \(a) Will the earth's magnetic field induce currents in an artificial satellite with a metal surface that is in orbit around the equator? Around the poles? \
    #h(1em)\(b) If so, how would these currents affect the motion of the satellite?

  + A bar magnet is dropped through a wire loop as shown in Fig. 31-25. \
    #h(1em)\(a) Describe the changes in the direction and magnitude of the induced current in the loop as the magnet falls through the loop. \
    #h(1em)\(b) Neglecting air resistance, will the acceleration of the falling magnet be constant?

    // FIG 31-25: 线条示意图（条形磁铁 S 上 N 下、箭头向下，穿过椭圆导线环，标 wire loop），印刷页 p.592 右栏下部；原书图题全文：31-25 For Problem 21.
    // 图来源：CeTZ 重绘
    #fig("31-25", fig-31-25())[For Problem 21.]

  + A rectangular loop of copper wire is dropped between the poles of a magnet as shown in Fig. 31-26. Describe qualitatively the motion of the loop. Neglect air friction.

    // FIG 31-26: 线条立体图（竖直矩形线圈高 10 cm、宽 2 cm，虚线轴穿过方块形磁体 N/S（宽 3 cm、高 4 cm）），印刷页 p.593 左栏顶部；原书图题全文：31-26 For Problem 22.
    // 图来源：CeTZ 重绘
    #fig("31-26", fig-31-26())[For Problem 22.]

  + #short-problem("31-6")[Do the lines of an electric field induced by a change in magnetic flux have a beginning and an end? (Section 6.)]

  + In a betatron electrons are accelerated to very high energies by a changing magnetic flux. The electrons move in a circle around the inside of an evacuated glass "doughnut" and speed up when the flux through the hole in the doughnut increases. A separate magnetic field passes through/* p.593 */
    the doughnut perpendicular to its plane to keep the electrons moving in a circle.

    An electron is traveling in a circle of 50 cm radius at 98 percent of the speed of light in the doughnut of a betatron. If the flux inside the doughnut increases at a rate of 24 newton-meters/amp-sec for $1/240$ second, how much energy (in electron volts) will be transferred to the electron? _(Note: Assume that the speed stays constant at approximately the speed of light.)_

  + #short-problem("31-7")[What determines the "equivalent current" between two parallel plates in an electric circuit? (Section 7.)]

  + #short-problem("31-7")[Is it possible to maintain indefinitely (a) a constant magnetic circulation? (b) a constant electric circulation? (Section 7.)]

  + #short-problem("31-7")[In Fig. 31-18(c), assume that the plates started with zero charge and that the current shown has been flowing for a while. \(a) What is the sign of the charges on each plate? \(b) What is the direction of the electric field? (Section 7.)]

  + Suppose that at the moment there is no electric field where you are, but a short time later there will be an electric field pointing vertically down. The boundary is moving straight toward you. When it has reached you, what will be the direction of the magnetic field at your position?

  + #short-problem("31-9")[What is the speed within a vacuum of (a) radio waves, (b) infrared waves, (c) gamma rays? (Section 9.)]

  + When electrons moving at $3 times 10^7$ m/sec hit the target in an X-ray tube, they are brought to rest in about an atomic diameter—in about $10^(-10)$ m. \
    #h(1em)\(a) What is the stopping time? \
    #h(1em)\(b) If you use one divided by this time to estimate the frequencies you might expect to see in the electromagnetic radiation arising from this deceleration, what frequency do you get? \
    #h(1em)\(c) What wavelength does this frequency give?

  + What evidence is there that sound is not electromagnetic radiation?
]

=== FURTHER READING

These suggestions are not exhaustive but are limited to works that have been found especially useful and at the same time generally available.

*HOLTON, G., and ROLLER, D. H. D.* _Foundations of Modern Physical Science._ Addison-Wesley, 1958. (Chapters 28 and 29)

*MACDONALD, D. K. C.* _Faraday, Maxwell and Kelvin._ Doubleday Anchor, 1964. Science Study Series. (Chapter 2)

*PIERCE, JOHN R.,* _Electrons and Waves._ Doubleday Anchor, 1964. Science Study Series. (Chapters 5, 6, and 7)

*WILSON, ROBERT R., and LITTAUER, RAPHAEL.* _Accelerators._ Doubleday Anchor, 1960. Science Study Series. An interesting, detailed description of modern high-energy machines of physics. (Chapters 5 and 6)
