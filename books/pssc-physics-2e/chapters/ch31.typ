= Electromagnetic Induction and Electromagnetic Waves
#import "/common/series.typ": *

// 本章脚注原书用 * 编号（同 ch29 的处理）。
#set footnote(numbering: "*")

// p.572
== Induced Current

After Oersted's discovery that an electric current is accompanied by a magnetic field, several people began to look for an "inverse" effect: Can a magnet produce a current?

Suppose you wanted to do some experiments to determine whether a magnet can produce a current. How would you proceed? You might wrap some wire around a magnet, connect it to a current meter to complete the circuit, and see what happens. When you found that the meter continues to read zero, you might try a bigger magnet. Disappointed, you try a more sensitive meter. Or, instead of a permanent magnet, you may want to get your magnetic field by passing current through a coil of wire. You would put a piece of soft iron inside the coil, making an electromagnet and thus getting a stronger magnetic field. And if you tried all of these things, you would be treading in the footsteps of that great experimenter, Michael Faraday. But, like Faraday, you wouldn't see the needle of your current meter budge.

Next you might see if what you know about the motion of charged particles in a magnetic field gives you any clues. From Chapter 30, you remember that the force on an electric charge in a magnetic field is proportional to the speed of the charge. So a stationary charge has no force on it, regardless of how strong the magnetic field. Immediately you might conclude: If I want to get a current in a wire in a magnetic field, I have to _move_ the wire!

In Fig. 31-1, a short, straight wire is being moved to the left across the magnetic field. The right-hand rule tells us the direction of the force on negative charges in the wire. The force is directed toward $Q$. Positive charges would be pushed toward the near end and negative charges toward the far end of the wire. Of course, you don't expect anything like complete separation of charges, because the electrostatic forces fight back. The positive charges near $P$ attract the negative charges near $Q$ and repel other positives from their end. This is just what happens in any open circuit when it is connected to a battery: charges build up on the ends of the wire. Figure 29-2 shows these charges registering on an electrometer.

In Fig. 31-2, the circuit has been completed/* p.573 */ outside the magnetic field, and a meter is inserted to indicate a possible current. Now charge can flow around the circuit. Will the meter register any current?

If you were to try this experiment in the laboratory, you would be pretty confident of seeing the meter needle deflect. This time your hopes are based on previous knowledge, not just on a hunch. If you saw nothing, you might again try a bigger magnet, or faster motion of the wire in the field, or a more sensitive meter. And eventually you would detect a current! We say that the motion of the wire loop through the magnetic field has _induced_ a current in the loop.

// FIG 31-1: 照片（装置模型：短直导线在磁极 N/S 间向左移动，箭头标 v，导线两端标 P、Q 与 + 电荷），印刷页 p.573 左栏中部；原书图题全文：31-1 As the wire moves to the left across the field of the magnet, charges in the wire are pushed toward the two ends.
#todofig("31-1")[As the wire moves to the left across the field of the magnet, charges in the wire are pushed toward the two ends.]

// FIG 31-2: 照片（装置模型：手拉导线框横过磁极 N/S，框内接电流表 A，箭头标 v 与 I），印刷页 p.573 左栏下部；原书图题全文：31-2 As the wire loop is pulled across the magnetic field by an external force, current is induced in the loop. Note that part of the loop is in a region of very weak field, well away from the magnet.
#todofig("31-2")[As the wire loop is pulled across the magnetic field by an external force, current is induced in the loop. Note that part of the loop is in a region of very weak field, well away from the magnet.]

== Relative Motion

But suppose you moved the wire loop and the magnet together, at the same velocity (Fig. 31-3). Would you expect to induce a current in the loop?

When you think about this question, you realize that nowhere in Chapter 30 was anything said about moving magnets. You might make a shrewd guess at the answer, but it would be only a guess at this stage and you would have to check it by experiment. The result is—no induced current.

What do you conclude from this? You might, of course, conclude that you have to hold/* p.574 */ the magnet stationary to get induced current. Or you might be tempted to try the experiment shown in Fig. 31-4: keep the loop stationary and move the magnet. And if you did it, you would find that moving the magnet to the right and holding the loop at rest induces the same current in the loop as moving the loop to the left and keeping the magnet at rest, as in Fig. 31-2. Apparently, it is only relative motion that counts.

// FIG 31-3: 照片（装置模型：磁铁与导线框以同速 v 一起移动，框内电流表 A 读数为零，标 I = 0），印刷页 p.573 右栏下部；原书图题全文：31-3 When magnet and loop move along together, no current is induced.
#todofig("31-3")[When magnet and loop move along together, no current is induced.]

// FIG 31-4: 照片（装置模型：导线框静止，磁极 N/S 以速度 v 向右移动，框内电流表 A 与 I），印刷页 p.574 左栏上部；原书图题全文：31-4 With the magnet moving to the right at speed v and the loop stationary, the induced current is the same as with the loop moving to the left at speed v and the magnet stationary. Apparently it is the relative motion that counts.
#todofig("31-4")[With the magnet moving to the right at speed $v$ and the loop stationary, the induced current is the same as with the loop moving to the left at speed $v$ and the magnet stationary. Apparently it is the relative motion that counts.]

This idea may be familiar to you from your study of mechanics. You probably have had the experience of sitting in a car stopped at a traffic light and suddenly thinking you were rolling slowly backward, realizing a moment later that you were being fooled by the truck in the next lane moving slowly forward. If your car had no windows, is there any experiment you could perform inside to tell whether the car was moving forward, backward, or standing still? The laws of mechanics tell you that no dynamics experiment can detect absolute rest or uniform motion. Now it appears that the laws of electricity and magnetism show the same indifference to absolutes. They won't tell you "who is moving." They are the same in one frame of reference as in any other whose motion is uniform with respect to the first. This refusal of physical laws to give preference to one frame of reference over another became, in the hands of Albert Einstein, the cornerstone of the special theory of relativity.

// FIG 31-5: 照片（装置模型：小导线框整个处于磁极 N/S 间的均匀场内，框上标 R、Q、S、P 与电流表 A），印刷页 p.574 右栏下部；原书图题全文：31-5 When the whole loop is in a uniform magnetic field, the motion induces no current.
#todofig("31-5")[When the whole loop is in a uniform magnetic field, the motion induces no current.]

== Magnetic Flux Change

In reading the last section, you have frequently come across the phrase "moving the magnet." How can we say the same thing in the language of magnetic field, without referring to the magnet which is the source of the field? Let us try some more experiments with induced currents and look for hints. Suppose we repeated the experiment of moving a loop in a magnetic field using a very small loop, small enough so that it stays in a region of uniform field throughout the motion (Fig. 31-5). It is only when part of the loop gets near the edge of the magnet, where the field gets weaker, that we see the meter needle budge. Is this a hint? Is it that the magnetic field has to be _changing_ at some part of the circuit?

We can test that hypothesis without moving either the circuit or the magnet. Using an electromagnet (Fig. 31-6), we can change the magnetic field by changing the current in the coils. When we throw the switch to start the current in the coils, a current is briefly induced/* p.575 */ in the loop. And when we open the switch to stop the current in the coils, a current is induced again, but in the opposite direction.#footnote[Historically, it was through this type of experiment that induced currents were discovered in 1831, by Michael Faraday in England and, independently, by Joseph Henry, who was teaching in a boys' school in Albany, New York.] It looks as if the hint that induced current is related to changing magnetic field has put us on the right track.

// FIG 31-6: 照片（装置：C 形电磁铁带线圈，导线 I 接开关；极间放带电流表 A 的导线框），印刷页 p.575 左栏中部；原书图题全文：31-6 Current can be induced in a stationary loop by changing the magnetic field of the electromagnet.
#todofig("31-6")[Current can be induced in a stationary loop by changing the magnetic field of the electromagnet.]

// FIG 31-7: 照片（装置：同一电磁铁，大导线框套在极外、导线本身处于极弱场区，串接电流表），印刷页 p.575 左栏下部；原书图题全文：31-7 Current can be induced in a stationary loop when the magnetic field changes, even though the wire itself is in a region of very weak field.
#todofig("31-7")[Current can be induced in a stationary loop when the magnetic field changes, even though the wire itself is in a region of very weak field.]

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
#todofig("31-8a")[The magnetic flux $phi_B$ through the circuit $P Q R S$ is the product of the field $B$ times the area $A$ of the circuit: $phi_B = B A$.]

// FIG 31-8b: 立体线条图（导线框对磁场倾斜，有效面积为阴影 PQRS'），印刷页 p.576 左栏下部；原书图题全文：31-8b When the circuit PQRS is oblique to the magnetic field, it intercepts less magnetic flux. The effective area A is now the shaded area PQRS'.
#todofig("31-8b")[When the circuit $P Q R S$ is oblique to the magnetic field, it intercepts less magnetic flux. The effective area $A$ is now the shaded area $P Q R S'$.]

// FIG 31-9: 立体线条图（大扁平导线框罩在磁极区上方，两极间强场区画阴影），印刷页 p.576 右栏上部；原书图题全文：31-9 When the magnetic field is not uniform over the circuit, we consider the circuit as divided into a network of little loops. Each loop of the net is small enough so that it may be considered as being in a uniform field, and we can use our definition of flux. The flux through the whole circuit is defined as the sum of the fluxes through the separate loops of the net. The magnetic field is strong in the region between the poles and falls off rapidly outside this region. Hence, the major contribution to the flux comes from the region between the poles (shown shaded).
#todofig("31-9")[When the magnetic field is not uniform over the circuit, we consider the circuit as divided into a network of little loops. Each loop of the net is small enough so that it may be considered as being in a uniform field, and we can use our definition of flux. The flux through the whole circuit is defined as the sum of the fluxes through the separate loops of the net. The magnetic field is strong in the region between the poles and falls off rapidly outside this region. Hence, the major contribution to the flux comes from the region between the poles (shown shaded).]

// p.577
In Fig. 31-3, there is no relative motion, the flux through the circuit does not change; no current is induced.

In Fig. 31-6, the effective area of loop in the field stays the same (no motion). The flux threading the loop changes when the field changes: current is induced.

The same holds for Fig. 31-7, although there the flux is dense (the field is strong) only near the middle of the loop, well away from the wire. If this loop is placed with some of the wire in the strong part of the field, less flux is enclosed by the loop, so a given change of current in the coils gives less flux change through the loop and less induced current. To see that less flux passes through the loop in the displaced position, it may be helpful to think of the electromagnet as providing a given amount of flux for a given coil current. Then, in the displaced position, some of the flux which was passing through the loop now lies outside it. In fact, if the loop is moved over by half its own width, so that one wire goes right down the middle of the face of the electromagnet, it then encloses only half the flux it did before. (Incidentally, if the electromagnet is left on during the displacement, you will see the needle of the current meter twitch.)

Now let us look at some new situations:

In Fig. 31-10, the field is uniform over a circuit made of a spring. As the circuit is allowed to shrink, the flux through it decreases and current is induced.

In Fig. 31-11 (a), the loop is entirely in a uniform magnetic field, just as in Fig. 31-5, but the flux is changed by rotating the loop about a horizontal axis. The effective area $A$ (see Fig. 31-8 (b)) is now the projection of the loop on a horizontal plane. As the loop is turned out of the horizontal plane, the flux through it de/* p.578 */creases, and current is induced in the direction shown. When the loop is turned through 90°, the flux through it drops to zero [Fig. 31-11 (b)]. On further rotation, the flux starts increasing. From the point of view of the magnet (and of the reader), this is flux _down_ through the loop, as before; but from the point of view of someone riding on the loop, this is flux in the opposite direction. So the flux change has the same sign as before, and the current induced is still in the same direction in the loop. But when the loop has turned through 180°, its plane is horizontal again, the flux through it is maximum, so the rate of change of flux is instantaneously zero. Further rotation [Fig. 31-11 (c)] decreases the flux, giving rise to induced current in the opposite direction. What we have just described is, of course, a simple alternating-current generator. The huge generators that supply electric power for entire cities operate on the same principle.

The credit for unifying the description of such apparently different situations by the use of the flux concept must go to Michael Faraday. He was not only a most resourceful gadgeteer and experimenter, but in addition had the creative imagination to see that the results of many very different experiments could all be explained in terms of one general principle.

// FIG 31-10: 照片（两幅并置：双手把张长的弹簧圈压扁；压扁后的弹簧圈放在磁极 N/S 间的台面上，导线接电流表 A），印刷页 p.577 下部通栏；原书图题全文：31-10 Current is induced by changing the area of the circuit. Here an extended spring is allowed to contract to a smaller area.
#todofig("31-10")[Current is induced by changing the area of the circuit. Here an extended spring is allowed to contract to a smaller area.]

// FIG 31-11a: 照片（装置模型：导线框在磁极 N/S 间绕水平轴旋转，标 R、Q、S、P 与电流表 A、I），印刷页 p.578 左栏上部；原书图题全文：31-11a Current is induced by changing the orientation of the circuit with respect to the magnetic field. As the loop rotates, the area of its projection on the horizontal plane changes.
#todofig("31-11a")[Current is induced by changing the orientation of the circuit with respect to the magnetic field. As the loop rotates, the area of its projection on the horizontal plane changes.]

// FIG 31-11b: 照片（装置模型：同框转过 90° 竖立，电流表 A 与 I），印刷页 p.578 左栏中部；原书图题全文：31-11b The flux through the loop is now zero. The area of the loop's horizontal projection will start to increase as the loop rotates. However, from the point of view of someone riding on the loop, the direction of the field will now be in the opposite direction through the loop. Hence, the flux is still decreasing and the induced current is still in the same direction as before.
#todofig("31-11b")[The flux through the loop is now zero. The area of the loop's horizontal projection will start to increase as the loop rotates. However, from the point of view of someone riding on the loop, the direction of the field will now be in the opposite direction through the loop. Hence, the flux is still decreasing and the induced current is still in the same direction as before.]

// FIG 31-11c: 照片（装置模型：框转过 180° 倒置，电流表 A 与 I），印刷页 p.578 右栏上部；原书图题全文：31-11c The situation is now the same as in (a) except that the loop now is upside down. As viewed from the outside, the current will flow in the same direction as in (a), but the ammeter will register a current in the opposite direction.
#todofig("31-11c")[The situation is now the same as in (a) except that the loop now is upside down. As viewed from the outside, the current will flow in the same direction as in (a), but the ammeter will register a current in the opposite direction.]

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
#todofig("31-12")[When the flux changes through the shaded area, the magnitude of the electric field that circles around it must be the same everywhere along the wire. Therefore the energy per elementary charge received by a charge pushed all the way around the wire is $2 pi r E$.]

// FIG 31-13: 立体喷修示意图（同一圆柱与 Δφ_B，但无导线，只有三层圆形电场线，标 E 与 r，图中注 E = Δφ_B/2πr），印刷页 p.580 右栏中部；原书图题全文：31-13 The induced electric field around a changing magnetic flux runs around in circles. Its magnitude varies inversely with the distance.
#todofig("31-13")[The induced electric field around a changing magnetic flux runs around in circles. Its magnitude varies inversely with the distance.]

// p.581
We see that the electric field does have a constant magnitude around a circle of radius $r$, just as we expected. But we also see that if we have a wire loop of greater radius, the $E$ field at that greater radius must be proportionally smaller, since the product of the field times the circumference must always equal the negative of the rate of change of flux.

But in Chapter 28 the electric field was defined to describe the force per charge regardless of whether a charge is really there or not. Maxwell pointed out that the law of induction should hold whether or not there are any actual circuits, that the lines of $E$ around a cylinder of changing magnetic flux would also exist in empty space, as indicated in Fig. 31-13. That this field is really there can be tested experimentally with charged particles not confined to a conducting circuit. There is a modern high-energy accelerating machine, the betatron, which speeds up the individual charged particles to high energies by using just such circular electric fields. In this machine, electrons in an evacuated ring are caused to move faster and faster around a changing magnetic flux (Fig. 31-14). They speed up in exactly the way we/* p.582 */ predict from the action of the electric field that arises from electromagnetic induction.

// FIG 31-14: 线条图（betatron 示意：中央立柱与外圈环形磁铁段，中部环形真空室），印刷页 p.581 下部通栏；原书图题全文：31-14 A schematic diagram of a betatron. The changing flux in the center produces an electric field which accelerates electrons. The electrons are made to move in circular paths by the outer ring of magnets. We correctly predict the paths from the local magnetic field for deflection and from the induced electric field giving the acceleration along the path.
#todofig("31-14")[A schematic diagram of a betatron. The changing flux in the center produces an electric field which accelerates electrons. The electrons are made to move in circular paths by the outer ring of magnets. We correctly predict the paths from the local magnetic field for deflection and from the induced electric field giving the acceleration along the path.]

// FIG 31-15: 线条图（四幅 (a)(b)(c)(d)：感应电场矢量 E⃗ 沿环形路径的分布；(a) 圆路径环绕减小中的磁通，(b) 不对心，(c) 非圆路径，(d) 不共面；(a)(d) 含带 Δφ_B 的阴影圆柱），印刷页 p.582 上部通栏；原书图题全文：31-15 The circulation law for the induced electric field around a changing magnetic flux. Divide the path into small segments. For each one take the component of E along the segment times the length of that segment. The sum of the contributions along the entire path is the circulation of E, or the induced EMF, and equals minus the rate of change of magnetic flux through the region bounded by the path, no matter what the shape of the path. In (a) the path is circular and is centered around a region of decreasing magnetic flux, as in Fig. 31-12. When viewed from directly above, the electric field vectors have the same length at every point on the path. In (b) the path is not centered around the changing flux; in (c) the path is not circular, and in (d) the path is not even in one plane. In these three cases the magnitude of E is not the same at every point on the path. Yet the circulation of E still equals minus the rate of change of the magnetic flux enclosed by the path.
#todofig("31-15")[The circulation law for the induced electric field around a changing magnetic flux. Divide the path into small segments. For each one take the component of $arrow(E)$ along the segment times the length of that segment. The sum of the contributions along the entire path is the circulation of $arrow(E)$, or the induced EMF, and equals minus the rate of change of magnetic flux through the region bounded by the path, no matter what the shape of the path. In (a) the path is circular and is centered around a region of decreasing magnetic flux, as in Fig. 31-12. When viewed from directly above, the electric field vectors have the same length at every point on the path. In (b) the path is not centered around the changing flux; in (c) the path is not circular, and in (d) the path is not even in one plane. In these three cases the magnitude of $arrow(E)$ is not the same at every point on the path. Yet the circulation of $arrow(E)$ still equals minus the rate of change of the magnetic flux enclosed by the path.]

We have considered only a special and very simple example of the description of the law of induction in "field" language. In the general case, when we do not have the nice symmetry of Fig. 31-12, we must take the component of $arrow(E)$ along the path times the length of path for which $arrow(E)$ has that component, and add up these contributions once around the given loop. We find that the resulting EMF still equals the negative of the rate of change of flux through the region bounded by the loop. Indeed, the loop need not be circular; it need not even lie in a plane; the law of induction still holds (Fig. 31-15). It is one of the fundamental laws of physics. It is often called a "circulation law" for electric fields.

== Magnetic Fields Around Changing Electric Fluxes

The electric field surrounding a cylinder of changing magnetic field (Fig. 31-13) is very similar to the magnetic field surrounding an electric current [Fig. 30-7 (a)]. It is perhaps not too surprising that the circulation laws for the two cases also come out to be very similar. We saw in Section 30-10 that

$ 2 pi r B = 2 pi K I $

is Ampère's circulation law for $arrow(bold(B))$. This is compared with

$ 2 pi r E = - (Delta phi_B)/(Delta t), $ /* p.583 */
the circulation law for $arrow(E)$, in Fig. 31-16 (a) and 31-16 (b).

In the first case, the magnetic field $arrow(bold(B))$ circles the current, and its magnitude falls off as $1\/r$ if the current remains constant; in the second case, the electric field $arrow(E)$ circles the changing magnetic flux, and its magnitude also falls off as $1\/r$ if the rate of change of magnetic flux remains constant. Only the direction of the arrows along the axes of the loops are different, as expected from the minus sign of the second equation. Also, both of these equations are only simple cases of the more general laws. For example, the general form of Ampère's circulation law tells us that the component of $arrow(bold(B))$ along a closed path times the length of path having that component, summed over the complete loop, is equal to $2 pi K$ times the total current crossing the surface bounded by the loop.

But what happens if the current is not steady? Let us consider the magnetic field near a long, straight wire which has been broken open so that two parallel plates, spaced a short distance apart, can be connected into the current path as shown in Fig. 31-17 (a). We can put the rest of the circuit so far away that we can assume axial symmetry, even make the plates circular so that we can be sure that any lines of $B$ will be circles. Charges will be supplied to the plates by the current in the wire, and during the pro-

// FIG 31-16a: 立体喷修示意图（竖直导线/针状电极通电流 I，周围画圆形磁场线，标 1/r），印刷页 p.583 左栏下部；原书图题全文：31-16a The magnetic field of an electric current circles the current, falling off in magnitude as 1/r.
#todofig("31-16a")[The magnetic field of an electric current circles the current, falling off in magnitude as $1\/r$.]

// FIG 31-16b: 立体喷修示意图（带阴影圆柱标 Δφ_B/Δt 下箭头，周围圆形电场线，标 1/r），印刷页 p.583 右栏上部；原书图题全文：31-16b Similarly the electric field around a changing magnetic flux circles the flux and falls off as 1/r far from the region of strong magnetic field.
#todofig("31-16b")[Similarly the electric field around a changing magnetic flux circles the flux and falls off as $1\/r$ far from the region of strong magnetic field.]

// FIG 31-17: 立体喷修示意图（两幅 (a)(b)：长直导线中断接入两块平行圆板，电流 I 沿导线与板轴流动，导线周围画圆形磁场线标 B），印刷页 p.583 右栏中部；原书图题全文：31-17 (a) A long straight wire has been broken and two parallel circular plates have been connected into the current path. (b) While the current flows, charging the plates, there will be circular magnetic field lines around the wire.
#todofig("31-17")[(a) A long straight wire has been broken and two parallel circular plates have been connected into the current path. (b) While the current flows, charging the plates, there will be circular magnetic field lines around the wire.]
