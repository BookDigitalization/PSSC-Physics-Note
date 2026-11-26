= The Magnetic Field
#import "/common/series.typ": *
#import "/books/pssc-physics-2e/figures/ch30-figures.typ": *

// 本章脚注原书用 * 编号（同 ch29 的处理）。
#set footnote(numbering: "*")

// p.546
When Albert Einstein wrote his life story at the age of 67, he recalled the day when he was a little boy of four, happy to get a new toy from his father. That toy was a compass needle; and the wonder it aroused remained with Einstein all his life. Most of us have shared that wonder, and a good many of us as children experienced the fascination of a horseshoe magnet, which attracts iron. In this chapter we shall discuss magnetic forces and the concept of the magnetic field by which we can best interpret them.

== The Magnetic Needle

A compass needle free to rotate about a vertical axis will line up in the north-south direction. We say that it aligns in the magnetic field of the earth (which originates deep in the core of the globe). We call the tip of the needle that points north the northern tip.#footnote[Actually, the northern tip of the needle points _approximately_ to the geographic North Pole as long as we are south of the Arctic Circle (and north of the Antarctic Circle). In the Northern Hemisphere the northern tip of a compass needle pivoted on a horizontal axis also points down, measuring the "dip" of the earth's magnetic field.] In any region where a compass needle feels forces that tend to align it, we say that there is a _magnetic field_ (Fig. 30-1). The direction of the field is the direction taken by a compass needle which is free to line up. We say that the field points in the direction that runs from the southern to the northern compass tip. Just as we used grass seeds to show the direction of an electric field, so we use a magnetic needle to explore the direction of a magnetic field. You can see that a compass needle itself has a magnetic field by bringing up another compass needle and watching the two influence each other: each pulls on the other. Each produces a magnetic field, and tends to line up in the direction of the other.

As early as 600 B.C. the ancient Greeks were acquainted with magnetism. Thales of Miletus, often called the father of Greek science, knew about a mineral (magnetite) which attracts ordinary iron, and found that the iron itself becomes magnetized by touching the magnetic mineral. The Chinese discovered, probably about the eleventh century, that a magnet acts as a compass. The unifying idea that the earth/* p.547 */ itself is a magnet was provided by William Gilbert, who was working at the court of Queen Elizabeth of England in 1600, just about the time Shakespeare was writing _Hamlet_.

// FIG 30-1: 照片（罗盘针置于条形磁铁上方，针沿磁感线方向取向；灰白半色调照片），印刷页 p.547 左栏上部；原书图题全文：30-1 A compass needle in a magnetic field lines up in the direction of the field.
// 图来源：扫描裁剪 p.547
#fig("30-1", image("/books/pssc-physics-2e/figures/fig30-1.png", width: 100%))[A compass needle in a magnetic field lines up in the direction of the field.]

One of the most striking features of magnets is that if we break one in two, each piece is also a magnet (Fig. 30-2). We might ask how far we can continue subdividing before "half a magnet" is no longer a magnet. The answer is that this never happens. We can continue right down to the subatomic scale and find that electrons, protons, and neutrons themselves are magnets.

== Magnetic Fields of Magnets and Currents

Magnetite and magnetized iron are not the only sources of magnetic fields. Let us perform an experiment in which we produce a magnetic field without using such materials.

We attach a long piece of wire to the terminals of a battery through a switch as shown in Fig. 30-3. With the switch open, we hold the wire above a compass needle and parallel to it. Then we close the switch. If the current in the wire is sufficiently strong, we see the compass needle suddenly deflected. It now points across the wire. We therefore conclude that electric currents produce magnetic fields in the surrounding space.

// FIG 30-2: 线条图（(a) 一根条形磁铁 S—N 及其磁感线；(b) 磁铁折成两半各自带 S/N 极、再折成四段的示意，共四行磁铁图形），印刷页 p.547 右栏上部；原书图题全文：30-2 (a) When we break a magnet, each piece has opposite poles at its ends. (b) Any of these pieces will line up in a magnetic field.
// 图来源：CeTZ 重绘
#fig("30-2", fig-30-2())[(a) When we break a magnet, each piece has opposite poles at its ends. (b) Any of these pieces will line up in a magnetic field.]

// FIG 30-3: 照片（(a) 电池经开关接一根长导线，导线平放在罗盘针上方，开关断开，针沿磁场取向；(b) 合上开关后针偏转指向横过导线的方向），印刷页 p.547 右栏下部；原书图题全文：30-3 (a) A wire is placed over a compass needle and parallel to it. The switch is open, and no current flows in the wire. (b) When current flows, the needle is deflected and points across the wire.
// 图来源：扫描裁剪 p.547（2 幅）
#fig("30-3", [
  #image("/books/pssc-physics-2e/figures/fig30-3a.png", width: 100%)
  #image("/books/pssc-physics-2e/figures/fig30-3b.png", width: 100%)
])[(a) A wire is placed over a compass needle and parallel to it. The switch is open, and no current flows in the wire. (b) When current flows, the needle is deflected and points across the wire.]

Today this fact is common knowledge, so that it is difficult to appreciate the revolutionary/* p.548 */ impact of its discovery by the Danish schoolteacher Oersted early in the nineteenth century. Until that time, electric and magnetic effects had been regarded as entirely separate. Oersted's discovery revealed an unsuspected relationship; it tied the origin of magnetic fields to the motion of electric charges.

The experiment last described is one you can do, and is probably enough to convince you that moving electric charges generate magnetic fields. But there is an even more direct experiment, though a far more difficult one. It was performed by Henry Rowland in Baltimore in 1876. He put the biggest electric charge that he could onto a hard-rubber disc about 20 cm across. Then he spun the disc at about 60 revolutions per second. In this way he could look for the magnetic effect of the moving charges directly. He found that the spinning electric charge did produce a weak magnetic field.

In Chapter 28 we learned that positive charges moving in one direction have the same electrical effects as negative charges moving in the opposite direction. Experiment shows that they also have the same magnetic effects. Suppose that we replace a part of the circuit of Fig. 30-3 with an electrolytic conductor, as shown in Fig. 30-4. When the current in the electrolyte is the same in magnitude and direction as the current in the wire of Fig. 30-3, the compass needle still deflects by the same amount and in the same direction. In the first circuit the current is due entirely to the motion of negative charges, whereas in the second the current is due to the motion of both positive charges and negative charges. Thus in describing the magnetic effects of steady currents, we need not worry about the sign of the particles which move.

// FIG 30-4: 照片（与 Fig. 30-3 相同的电路，但导线中段换成一个标着 "tube containing electrolyte" 的管子，管下有罗盘针），印刷页 p.548 左栏下部；原书图题全文：30-4 If we replace part of the circuit of Fig. 30-3 with a tube containing electrolyte, the compass needle deflects just as before if the current in the circuit is the same as before.
// 图来源：扫描裁剪 p.548
#fig("30-4", image("/books/pssc-physics-2e/figures/fig30-4.png", width: 100%))[If we replace part of the circuit of Fig. 30-3 with a tube containing electrolyte, the compass needle deflects just as before if the current in the circuit is the same as before.]

We describe magnetic fields by drawing magnetic field lines, just as we describe electric fields by drawing electric field lines. If a magnetic field is sufficiently strong, and if you are not interested in great accuracy, you can "see" the field lines by spreading some fine iron filings on a piece of paper. The grains of iron line up along field lines like grass seeds in an electric field (see Section 27-3). Tap the paper gently if the filings stick. The photographs in Fig. 30-5 are iron-filing pictures.

Of course, we do not get the direction of the field, only the pattern of the field from the iron filings. We can determine the direction by placing a small compass needle at a number of different positions in the field. Then we can draw the field lines for the various patterns, indicating their directions with arrowheads. Figures 30-6 and 30-7 show the magnetic fields produced by various magnets and currents. You may compare them with Fig. 27-8 and 27-10 showing various electric fields.

Electric field lines from charges at rest begin and end at the charges producing the field; but the lines of the magnetic fields produced by currents have no beginning nor end. They encircle the wires carrying the current (Fig. 30-7). The lines of the magnetic fields produced by permanent magnets (Fig. 30-6) _appear_ to begin and end at the surface of the magnets, but this is only because we have not drawn the lines inside the magnets where we cannot place an ordinary compass needle. Using neutrons as the compass needles, we can explore the inside of a permanent magnet. We then see that the lines do not stop at the surface.

You can remember how the direction of the field is related to the direction of the current by the "right-hand" rule. In imagination place your _right_ hand with the thumb in the direction of the current; then your fingers curled around the wire point in the direction of the field (Fig. 30-8). Notice that this rule also gives the direction of the field through a loop of wire.

// p.549
// FIG 30-5: 照片五幅（铁屑磁感线图形：(a) 条形磁铁；(b) 长直导线电流；(c) 得到 (b) 的装置全景；(d) 线圈电流；(e) 螺线管电流），整页印刷页 p.549；原书图题全文：30-5 Photographs of iron-filing magnetic field patterns. (a) A bar magnet. (b) Current in a long straight wire. (c) An overall view of the arrangement used to get (b). (d) Current in a loop of wire. (e) Current in a solenoid. [(e) From "Textbook of Physics," R. Kronig, Ed., Pergamon Press, Inc., 1959.]
// 图来源：扫描裁剪 p.549（5 幅）
#fig("30-5", [
  #grid(columns: (1fr, 1fr), gutter: 6pt,
    image("/books/pssc-physics-2e/figures/fig30-5a.png", width: 100%),
    image("/books/pssc-physics-2e/figures/fig30-5b.png", width: 100%),
    image("/books/pssc-physics-2e/figures/fig30-5c.png", width: 100%),
    image("/books/pssc-physics-2e/figures/fig30-5d.png", width: 100%),
    image("/books/pssc-physics-2e/figures/fig30-5e.png", width: 100%),
  )
])[Photographs of iron-filing magnetic field patterns. (a) A bar magnet. (b) Current in a long straight wire. (c) An overall view of the arrangement used to get (b). (d) Current in a loop of wire. (e) Current in a solenoid. [(e) From "Textbook of Physics," R. Kronig, Ed., Pergamon Press, Inc., 1959.]]

// p.550
// FIG 30-6: 线条图（(a) 条形磁铁 N—S 及其磁感线；(b) 马蹄形磁铁 N—S 及其磁感线），印刷页 p.550 左栏上部；原书图题全文：30-6 Diagrams of the magnetic field lines of permanent magnets. (a) A bar magnet. (b) A horseshoe magnet.
// 图来源：CeTZ 重绘
#fig("30-6", fig-30-6())[Diagrams of the magnetic field lines of permanent magnets. (a) A bar magnet. (b) A horseshoe magnet.]

// FIG 30-7: 线条图（(a) 竖直导线通电流 I，周围平面画圆形磁感线；(b) 线圈电流，平面磁感线；(c) 螺线管电流 I 与磁感线），印刷页 p.550 左栏中部；原书图题全文：30-7 Diagrams of the magnetic field lines around current-carrying wires. (a) A long straight wire. (b) A loop of wire. (c) A solenoid.
// 图来源：CeTZ 重绘
#fig("30-7", fig-30-7())[Diagrams of the magnetic field lines around current-carrying wires. (a) A long straight wire. (b) A loop of wire. (c) A solenoid.]

// FIG 30-8: 照片（右手握导线，拇指沿电流 I 方向，四指卷曲方向即磁感线 B 的绕向），印刷页 p.550 右栏上部；原书图题全文：30-8 The "right-hand rule." When your thumb points in the direction of the current in a wire, your fingers curl the way the magnetic field goes around the current.
// 图来源：扫描裁剪 p.550
#fig("30-8", image("/books/pssc-physics-2e/figures/fig30-8.png", width: 100%))[The "right-hand rule." When your thumb points in the direction of the current in a wire, your fingers curl the way the magnetic field goes around the current.]

== The Vector Addition of Magnetic Fields

We have seen that a freely swinging compass needle aligns itself in certain directions as it is moved around in a magnetic field, and we have used the direction in which it points to define the direction of a magnetic field. Furthermore, we have a good idea of what we might mean by the magnitude of a field, or magnetic field strength: with a compass needle close to a large magnet, it takes more force to twist the needle out of the direction of the field than with the compass in only a relatively weak field such as the field of the earth. If a magnetic field can be characterized by both a magnitude and a direction, it is natural to suppose that two magnetic fields, acting together, would add like vectors. Let us check up on this experimentally.#footnote[Not everything with magnitude and direction is a vector. For example, the rotations of a body in three dimensions cannot be added vectorially. Try rotating a book 90° around a horizontal axis and then rotating it 90° around a vertical axis. Now try doing the rotation in the opposite order. You do not get the same final result. The rotations do not add vectorially. (We know that vectors can be added in any order.)]

We begin by investigating a simple case, the addition of two fields of equal magnitude. We shall use a small compass needle, pivoted on a vertical axis, to detect the resultant field. Since the earth's field is always present, let us choose this as one of our two test fields. The other test

// p.551
// FIG 30-9: 线条图（(a) 电流环套在罗盘针上，图中标 I、N、S、earth's field、current loop field；(b) 罗盘针与两个矢量：earth's field 向上、field of current loop 向左，针指向合成方向），印刷页 p.551 顶部通栏；原书图题全文：30-9 (a) A magnetic field, equal in magnitude to the earth's field (as measured by a horizontal compass needle), is added at right angles to the earth's field. (b) The horizontal needle points at 45° away from magnetic north. For any other angles between the equal-magnitude fields, the compass needle always bisects the angle. Magnetic fields appear to add like vectors.
// 图来源：CeTZ 重绘
#fig("30-9", fig-30-9())[(a) A magnetic field, equal in magnitude to the earth's field (as measured by a horizontal compass needle), is added at right angles to the earth's field. (b) The horizontal needle points at 45° away from magnetic north. For any other angles between the equal-magnitude fields, the compass needle always bisects the angle. Magnetic fields appear to add like vectors.]

field can be produced with any convenient current arrangement for which we know the direction of the field. We shall choose a circular loop, because the field at its center is fairly uniform and has the direction of the axis of the loop [Fig. 30-5 (d)]. To make the field at the center of the circular loop equal in magnitude to the earth's field, we place the compass needle at the center of the loop and, when the current is zero, align the axis of the loop along the direction of the needle. We choose the direction of the current by the right-hand rule so that its field is opposite to the earth's field. As we increase the current in the loop, we find a value at which the compass needle swings freely. There is no force to align it in any particular direction; the needle indicates zero magnetic field. Thus the magnetic field of the earth has been just balanced by an equal and opposite magnetic field due to the current in the loop.

Now let us add these two equal fields together at right angles to each other. We rotate the loop about a vertical diameter so that its axis turns through 90°. If the current has not changed, we find that the compass needle now points at 45° to the direction of the earth's field (Fig. 30-9). This is what we expect if magnetic fields add like vectors. But one experimental check is not enough. We can try other angles between the directions of the two fields: 30°, 45°, 60°; the compass needle always exactly bisects the angle between the two equal-magnitude fields.

// FIG 30-10: 线条图（两条垂直矢量：标 1 的竖直矢量与标 2 的水平矢量，合矢量与短矢量夹角标 63½°），印刷页 p.551 右栏中部；原书图题全文：30-10 Two perpendicular vectors, with a two-to-one ratio of magnitudes, have a resultant lying at an angle of 63½° from the shorter of the two vectors. If we define magnetic field strength as proportional to the current producing it, we find that magnetic fields add in this way also. Therefore, magnetic fields are vectors.
// 图来源：CeTZ 重绘
#fig("30-10", fig-30-10())[Two perpendicular vectors, with a two-to-one ratio of magnitudes, have a resultant lying at an angle of $63 1/2 degree$ from the shorter of the two vectors. If we define magnetic field strength as proportional to the current producing it, we find that magnetic fields add in this way also. Therefore, magnetic fields are vectors.]

Vector addition looks good, at least for fields of equal strength. But what about fields that have different magnitudes? Here we run into a problem, for we do not yet have a way of measuring field strength. But we might reason as follows: if one loop carrying a certain current gives a field just equal to the earth's field, then two equal loops placed right together should give twice the earth's field if magnetic fields/* p.552 */ really do add like vectors. Indeed, one loop carrying twice the current should also give twice the field strength. Let us therefore define magnetic field strength $B$ as proportional to the current producing it, and again check on vector addition. We return to the arrangement in which the field of the loop and the field of the earth were at right angles to each other. With the original current, the compass needle stands at 45° to the direction of the earth's field; with twice this current, the angle increases to $63 1/2 degree$. This is just what we expect for the addition of perpendicular vectors having lengths in the ratio of two to one (Fig. 30-10). No matter how we change the current and direction of the loop, we find again and again that the direction of the total magnetic field is correctly given by the vector addition of the individual fields, if we define magnetic field strength as proportional to the current producing it. We can now represent the magnitude and direction of a magnetic field by the vector symbol $arrow(bold(B))$.

== Forces on Currents in Magnetic Fields—A Unit of Magnetic Field Strength

Electric charges produce electric fields which exert forces on other electric charges. Now we find that electric currents produce magnetic fields and we might guess that, correspondingly,/* p.553 */ magnetic fields exert forces on electric currents. They do, and with ordinary fields and currents the forces are quite sizable. It is these magnetic forces which spin the world's electric motors.

// FIG 30-11: 线条图两幅（(a) 电池经开关接一根可弯折导线，导线在磁场中下垂，开关断开无电流；(b) 通电流后导线被拉直绷紧，图中标 +、−），印刷页 p.552 顶部通栏；原书图题全文：30-11 (a) A flexible wire in a magnetic field. The switch is open, no current flows, the wire hangs down. (b) When current flows, there is a magnetic force on the wire that pulls it taut.
// 图来源：CeTZ 重绘
#fig("30-11", fig-30-11())[(a) A flexible wire in a magnetic field. The switch is open, no current flows, the wire hangs down. (b) When current flows, there is a magnetic force on the wire that pulls it taut.]

// FIG 30-12: 照片（U 形导线架在天平边缘，置于两个大线圈的磁场中心，图中标 balance、I、U-shaped wire、F、B），印刷页 p.552 右栏下部；原书图题全文：30-12 A U-shaped wire runs on the edge of a light balance in the center of the magnetic field of two large coils. When the coils are separated a distance equal to their radii, the magnetic field at the center is almost uniform. (Such coils are called Helmholtz coils.) The straight section of wire on the end of the balance is acted on by a force F tending to tip the balance. By putting weights on the other end we measure F. By turning the balance, we find how the angle between the wire and B affects F. / Because the current runs in opposite directions in the two arms of the U, in a uniform field the forces on the arms cancel. Since the field is not perfectly uniform, these forces do not cancel exactly. However, the twist they apply to the balance is very small compared with the twist applied by F.
// 图来源：扫描裁剪 p.552
#fig("30-12", image("/books/pssc-physics-2e/figures/fig30-12.png", width: 100%))[A U-shaped wire runs on the edge of a light balance in the center of the magnetic field of two large coils. When the coils are separated a distance equal to their radii, the magnetic field at the center is almost uniform. (Such coils are called Helmholtz coils.) The straight section of wire on the end of the balance is acted on by a force $F$ tending to tip the balance. By putting weights on the other end we measure $F$. By turning the balance, we find how the angle between the wire and $B$ affects $F$. Because the current runs in opposite directions in the two arms of the U, in a uniform field the forces on the arms cancel. Since the field is not perfectly uniform, these forces do not cancel exactly. However, the twist they apply to the balance is very small compared with the twist applied by $F$.]

Suppose, to begin with, that we hang a flexible wire in a magnetic field (Fig. 30-11). The field may be either the field of a permanent magnet or the field of a current which we control. When we turn on an electric current in the flexible wire, this wire is pushed across the magnetic field.

Let us try to discover the rules describing the force experienced by a current in a magnetic field. We can find this force by measuring the force needed to hold a movable section of wire in place when a magnetic field is applied. Using experimental arrangements like that in Fig. 30-12, we find the following:

(i) _The force is perpendicular to both the magnetic field and the current._ Here is a simple rule to enable you to remember the actual arrangement of directions. Stretch out your _right_ arm with your hand open and your thumb sticking out at right angles to your fingers. Turn your right hand till the _thumb points along the current_ and your _fingers point along the external magnetic field_. Then the _force_ on the current is in the direction pointing _straight out from the palm of your hand_; the force is in the direction in which you would push with your hand (Fig. 30-13).

// FIG 30-13: 照片（左侧为 Fig. 30-11 装置的一部分：磁场中的载流导线，标 F、I、B；右侧为一只摊开的手掌示意同方向的 F、I、B），印刷页 p.553 顶部通栏；原书图题全文：30-13 A rule to give the direction of the magnetic force on a current. Extend the fingers of your right hand in the direction of the magnetic field, and turn your hand so your thumb points along the current. The magnetic force then points out from your palm—in the direction you would push with your hand.
// 图来源：扫描裁剪 p.553
#fig("30-13", image("/books/pssc-physics-2e/figures/fig30-13.png", width: 100%))[A rule to give the direction of the magnetic force on a current. Extend the fingers of your right hand in the direction of the magnetic field, and turn your hand so your thumb points along the current. The magnetic force then points out from your palm—in the direction you would push with your hand.]

(ii) By changing the strength of the magnetic field without changing its direction, we find that the force on the current is proportional to the magnitude of the field. By changing the direction of the field we find that only $arrow(bold(B))_perp$, the component of $arrow(bold(B))$ perpendicular to the current, contributes to the force. Therefore, _the force is proportional to $B_perp$, the magnitude of the perpendicular component of the magnetic field_ (Fig. 30-14).

To find how the force depends on the current and on the length of wire, we then reason as follows. Two wires placed side by side and carrying equal currents in a magnetic field together experience twice the force experienced by each wire alone. But the two wires combined carry twice the current of one wire. Thus, doubling the current doubles the force:

_The force, $F$, is proportional to current, $I$._

// p.554
// FIG 30-14: 线条图（两块竖直平面成直角相交，竖直矢量标 arrow(bold(B)) 与 B⊥，水平导线通电流 I，长 l，水平力矢量 F），印刷页 p.554 左栏上部；原书图题全文：30-14 The magnetic force on a piece of wire carrying a current is proportional to B⊥, the magnitude of the component of the magnetic field B perpendicular to the wire. The vector representing this force is perpendicular to the wire and to B⊥; its direction is given by the right-hand rule.
// 图来源：CeTZ 重绘
#fig("30-14", fig-30-14())[The magnetic force on a piece of wire carrying a current is proportional to $B_perp$, the magnitude of the component of the magnetic field $arrow(bold(B))$ perpendicular to the wire. The vector representing this force is perpendicular to the wire and to $B_perp$; its direction is given by the right-hand rule.]

Next, two short straight wires of the same length placed end to end to form one longer wire experience together double the force experienced by each length alone. Thus doubling the length of the wire doubles the force:

_The force, $F$, is proportional to length of wire, $l$._

To summarize our results, we now know the direction of the force and we know that the force is proportional to $B_perp$, to $I$, and to $l$. In the form of an equation, we can write this as

$ F = ("const.") I l B_perp, $

where the proportionality constant depends only on the choice of units.

Now we shall settle on a definite unit of magnetic field by defining it in terms of the units we have already adopted for $F$, $I$, and $l$. We measure $F$ in newtons, $I$ in amperes, and $l$ in meters, and we choose the unit of magnetic field to make the constant equal to 1. Then

$ F = I l B_perp $

and the unit of $B$ is $display(("1 newton")/(("1 ampere")("1 meter")))$. A magnetic field of 1 newton/amp-meter exerts a force of 1 newton on a current of 1 ampere running perpendicularly across it for a distance of 1 meter. Another unit of magnetic field strength, frequently used in practical work, is the _gauss_.#footnote[This unit is named for the great mathematician Carl Friedrich Gauss, who initiated absolute measurements of the earth's field, developing a unit of magnetic field strength independent of "standard" magnets. One gauss turns out to be the field strength at the center of a circular wire loop having a radius of $2 pi$ cm and carrying a current of 10 amperes.] One gauss is $10^(-4)$ newton/amp-meter.

== Meters and Motors

The delicate pointers which measure small currents and the big shafts that turn the rollers of a steel mill are moved by the same sort of forces: those exerted by a magnetic field on a loop or coil of wire carrying a current. Large currents mean large forces; small currents can exert only very small forces. Iron is found in most such devices; it provides the engineer with a way to increase magnetic fields from a given supply of current.

It is clear to anyone in our country that the use of this kind of force is very widespread, and that a great deal of understanding and skill must have been employed in inventing, designing, and building all the devices in which it is used. This is the work of electrical engineers, who have for about 75 years carried the applications of this force to constantly new uses. We are not going to try to describe the ingenious and often complex ways they have found to use the force; that is another subject. But we shall give a short account of two simple devices which depend on magnetic forces.

(a) _Moving-Coil Ammeters._ Figure 30-15 shows the forces on a loop of wire in a magnetic field. The loop coil is rectangular with sides $l$ and $w$; and its plane makes an angle with the field of strength $B$. When a current $I$ runs around the loop, the forces on the sides are $B I l$ and $- B I l$. They are parallel, but they do not cancel out because they do not pull along the same line. They form a "couple" which twists the coil around the vertical axis. The forces on the top and bottom are $B_perp I w$ and $- B_perp I w$, equal and opposite. They tend to stretch the coil, but do not move it as a whole.

// FIG 30-15: 线条图（矩形线圈 l × w 置于平行磁感线 arrow(bold(B)) 中，电流 I 从顶部引线流入，线圈两边画力箭头与扭转示意，顶部与底部画虚线受力），印刷页 p.555 左栏上部；原书图题全文：30-15 A schematic diagram of an ammeter. When current flows through the rectangular coil the magnetic force IlB and −IlB tend to twist the coil. It turns until the magnetic forces are just balanced by springs. A motor is usually made so the angle of twist is proportional to the current.
// 图来源：CeTZ 重绘
#fig("30-15", fig-30-15())[A schematic diagram of an ammeter. When current flows through the rectangular coil the magnetic force $I l B$ and $- I l B$ tend to twist the coil. It turns until the magnetic forces are just balanced by springs. A motor is usually made so the angle of twist is proportional to the current.]

In an ordinary ammeter for direct currents/* p.555 */ (D.C.) the coil is carried on an axle with pivots, and its twisting is opposed by the elastic forces of a pair of hairsprings (Fig. 30-16). The magnetic field is produced by a permanent magnet whose field gives a radial pattern. (This is produced by shaped pole pieces and a cylindrical block of iron that is held in the open space inside the coil.) Then even when the coil turns, it still finds the magnetic field perpendicular to its sides in such a direction that the magnetic forces twist it equally hard no matter how far it has turned. On the other hand, the opposing forces due to the springs increase as the coil turns. Consequently, the coil turns until the spring forces balance the magnetic forces. The greater the current, the greater the magnetic forces and the farther the coil must twist to reach equilibrium. Since the spring forces are usually proportional to the angle of twist, this angle is proportional to the current: the ammeter's scale is linear. Such meters are made in a wide range of sizes and scales.

(b) _D.C. Motors._ A motor is a more robust coil, carrying current in a strong magnetic field. The D.C. motor's magnet can be either a permanent magnet or an electromagnet, carrying a current from the supply driving the motor. The coil is mounted on an axle in the magnetic field. If the current through the coil were always in/* p.556 */ the same direction, the coil would not continue to rotate; it would reach an equilibrium position. But a motor has a device to reverse the current in the coil every half turn. The coil is pulled around for half a turn; the current is then reversed and the coil is pulled around for another half turn. One arrangement of this reversing switch, or commutator, is shown in simple form in Fig. 30-17. Real motors do not have a single coil but rather a whole group of coils placed so as to give steadier turning forces. Also, the coils are wound on a block of iron to increase the magnetic field.

// FIG 30-16: 照片两幅（(a) 拆开的动圈式电流表：游丝、多匝矩形线圈、固定铁圆柱与大永久磁铁的极靴；(b) 动圈部分特写），印刷页 p.555 右栏上部；原书图题全文：30-16 (a) An ammeter. When current enters the rectangular coil of many turns through the hairspring at the front of the shaft, the coil rotates around a fixed iron cylinder. The cylinder and the specially shaped poles of the large permanent magnet give a radial magnetic field of nearly uniform magnitude. (b) Close-up of the moving coil.
// 图来源：扫描裁剪 p.555（2 幅）
#fig("30-16", [
  #image("/books/pssc-physics-2e/figures/fig30-16a.png", width: 100%)
  #image("/books/pssc-physics-2e/figures/fig30-16b.png", width: 100%)
])[(a) An ammeter. When current enters the rectangular coil of many turns through the hairspring at the front of the shaft, the coil rotates around a fixed iron cylinder. The cylinder and the specially shaped poles of the large permanent magnet give a radial magnetic field of nearly uniform magnitude. (b) Close-up of the moving coil.]

// FIG 30-17: 照片（简易 D.C. 电动机：矩形大线圈、电池、换向开关，磁感线 arrow(bold(B)) 横过线圈），印刷页 p.555 右栏下部；原书图题全文：30-17 A D.C. motor is similar to a moving-coil meter. The coil is bigger, and a reversing switch or commutator is provided to reverse the direction of current flow every half turn.
// 图来源：扫描裁剪 p.555
#fig("30-17", image("/books/pssc-physics-2e/figures/fig30-17.png", width: 100%))[A D.C. motor is similar to a moving-coil meter. The coil is bigger, and a reversing switch or commutator is provided to reverse the direction of current flow every half turn.]

== Forces on Moving Charged Particles in a Magnetic Field

We have seen that a conductor carrying a current experiences a force when it is placed in a magnetic field. Since an electric current is a motion of electric particles, we naturally expect that the magnetic field acts directly on the individual charged particles—on the ions or electrons whose motion produces the current. The force exerted on the conductor as a whole is simply the resultant of the forces acting on the particles.

We can check up on this idea by firing a beam of electrons from an electron gun through mercury or hydrogen gas at low pressure. The electrons emerging from the slit make the low-pressure gas glow. Thus, the path of the beam is clearly visible in a darkened room (Fig. 30-18). Now we bring a magnet near the tube, pointed so that its magnetic field runs straight out from us across the tube. The beam is deflected at right angles to its motion and to the magnetic field.

// FIG 30-18: 照片两幅（(a) 电子枪竖直向上发射电子束，低气压气体发光留下径迹，无磁场；(b) 加磁场后径迹弯成圆弧），印刷页 p.556 右栏上部；原书图题全文：30-18 An experiment to show the deflection of moving charged particles in a magnetic field. In (a), electrons accelerated by the gun travel vertically upward, leaving a path of glowing gas. There is no magnetic field. When there is a magnetic field (b), the path of the electrons is bent into a circular arc. (We used a pair of coils rather than a bar magnet, to get a uniform field in a space into which we can look.)
// 图来源：扫描裁剪 p.556（2 幅）
#fig("30-18", [
  #image("/books/pssc-physics-2e/figures/fig30-18a.png", width: 100%)
  #image("/books/pssc-physics-2e/figures/fig30-18b.png", width: 100%)
])[An experiment to show the deflection of moving charged particles in a magnetic field. In (a), electrons accelerated by the gun travel vertically upward, leaving a path of glowing gas. There is no magnetic field. When there is a magnetic field (b), the path of the electrons is bent into a circular arc. (We used a pair of coils rather than a bar magnet, to get a uniform field in a space into which we can look.)]

To be specific, the electrons originally move vertically upward. Since electrons are negatively charged particles, this beam corresponds to a current directed vertically downward. Then, according to our rule for directions, the force acting on the moving particles must pull them to the right. In fact, as the beam goes up it is deflected to the right. If we reverse the magnet, the beam is deflected the opposite way.

We shall now compute the force acting on an individual charged particle moving with a given velocity in a known magnetic field. For this purpose we shall consider a stream of elementary charges evenly spaced and all moving with the same velocity, producing a current $I$ (Fig. 30-19). Then using $F = I l B_perp$ we can find the force $F_1$ on one of these elementary charges. If there are $N$ elementary charges in the length $l$, then

$ F_1 = (I l B_perp)/N. $

Thus, in order to get the force $F_1$ in terms of the speed $v$ of the charges, we must evaluate the current in terms of the number of charges $N$ in/* p.557 */ the length $l$. To see how $I$ is expressed in terms of $N$, $l$, and $v$, we imagine an observer posted at the beginning of the length $l$ to count the elementary charges as they go by. Because every charge is moving at speed $v$, all $N$ charges in the length $l$ stream by him in the time $t = l\/v$.

Now, the current $I$ is just the total charge passing per second, or $N(1 "elem. ch.")\/t$. By putting in $l\/v$ for the time, we can express this as

$ I = (N(1 "elem. ch."))/t = (N(1 "elem. ch."))/(l\/v) = (N v (1 "elem. ch."))/l. $

When we put this expression for $I$ into our previous expression for $F_1$, we get

$ F_1 = (I l B_perp)/N = [(N v (1 "elem. ch."))/l][(l B_perp)/N] = v B_perp (1 "elem. ch."). $

As we should have expected, the expression for the force on an elementary charge is a function only of its speed and of the magnitude of the perpendicular component of the magnetic field. If a particle moving at speed $v$ carries $n$ elementary charges, the force on it will be just $n$ times as great. In other words, the force experienced by a particle carrying a charge $q$, equal to $n(1 "elem. ch.")$, and moving with a speed $v$ in a magnetic field is

$ F = n F_1 = q v B_perp. $

Let us show experimentally that this expression for the magnetic force on a moving charge is correct by shooting charged particles across a magnetic field and observing their deflection by the magnetic force. Because the magnetic force is always perpendicular to the velocity, it cannot do work on charged particles shot across the field. They, therefore, move at constant speed. Consequently, $q v B_perp$ always has the same value. In other words, as long as the field is uniform, the magnetic force is a deflecting force of constant magnitude. The particles should go around in a circle (see Fig. 30-18), and we can compute the radius of this circle by equating the magnetic deflecting force with $m v^2 / r$, the centripetal force necessary to make a particle of mass $m$ moving at speed $v$ go around the arc of a circle of radius $r$ (Fig. 30-20). From $m v^2 / r = q v B_perp$, we find that $r = m v \/ q B_perp$. Therefore, we can test our expression for the magnetic deflecting force by sending particles of known momentum and charge across a given magnetic field and measuring the radius of the circular arc on which they move.

// FIG 30-19: 线条图两幅（上：观察者俯身数一串以速度 v 移动的元电荷点，长度 l，右端箭头标 v；下：t = l/v 之后，长度 N = l 的点列全部经过观察者），印刷页 p.557 右栏中部；原书图题全文：30-19 An imaginary observer is watching a stream of elementary charges moving with speed v. He counts N particles passing him when a length l of the stream goes by. This takes a time t = l/v.
// 图来源：CeTZ 重绘
#fig("30-19", fig-30-19())[An imaginary observer is watching a stream of elementary charges moving with speed $v$. He counts $N$ particles passing him when a length $l$ of the stream goes by. This takes a time $t = l\/v$.]

// FIG 30-20: 线条图（磁场 arrow(bold(B)) 横过一圆盘状区域，圆内画螺旋径迹；标注 F = qvB 与 r = mv/qB），印刷页 p.557 右栏下部；原书图题全文：30-20 When a charged particle moves across a magnetic field, it experiences a magnetic force F = qvB at right angles to its path. If the field is uniform, the particle moves in a circle of radius r = mv/qB.
// 图来源：CeTZ 重绘
#fig("30-20", fig-30-20())[When a charged particle moves across a magnetic field, it experiences a magnetic force $F = q v B$ at right angles to its path. If the field is uniform, the particle moves in a circle of radius $r = m v \/ q B$.]

We already have the information for protons with which we can make this test. In Section 28-1 we measured the mass of a proton and found it was $1.7 times 10^(-27)$ kg. We also learned that when protons are accelerated from rest through a 90-volt potential difference, they/* p.558 */ emerge with a speed of $1.3 times 10^5$ meters per second. In this way we can produce protons of known momentum

$ m v = 1.7 times 10^(-27) "kg" times 1.3 times 10^5 "m/sec" = 2.2 times 10^(-22) frac("kg-m", "sec"). $

Now we shoot test protons perpendicularly into a magnetic field. A good practical magnetic field, for example, might be $1.0 times 10^(-2)$ newtons/amp-m, and in elementary-charge units this is

$ 1.6 times 10^(-21) "newton/(elem. ch./sec)(meter)." $

In that field the magnetic deflecting force should cause the protons to go around a circle of radius

$ r = (m v)/(q B_perp) = (2.2 times 10^(-22))/(1 times 1.6 times 10^(-21)) = 0.14 "m". $

This expected radius is actually observed when protons of 90 electron-volts energy are shot into that magnetic field. Thus, experiments show that the magnetic deflecting force is indeed given by $q v B_perp$, in agreement with our reasoning from the magnetic force on currents.

== #text(hyphenate: false)[Using Magnetic Fields to Measure the Masses of Charged Particles]

To measure the masses of electrons and protons in Section 28-1, we used a known potential difference to accelerate electrons or protons to a known kinetic energy, $1\/2 m v^2$. Then we determined the speed $v$ of these particles by doing a time-of-flight experiment.

We have another, older method of making very accurate mass measurement. Instead of measuring the speed $v$ of the particles we can find their momentum $m v$ by observing their deflection in a known magnetic field. If we know their kinetic energy and momentum, we can easily compute their mass. This is the method by which our most precise measurements of the masses of ions have been made in the past. It is particularly valuable for electrons because their high speeds make time-of-flight measurements difficult.

The measurement of momentum by deflecting a beam of particles in a magnetic field is basically the same measurement that we made at the end of the last section. There we used the/* p.559 */ deflection of protons as an experimental check on the expression $F = q v B_perp$ for the magnetic force. Here we shall use the known magnetic force to find unknown masses.

// FIG 30-21: 线条图（简易质谱仪：左侧离子源与加速板（标 +、−、potential difference），中部磁铁 S 极，离子束弯成弧线打到右侧屏幕；虚直线标 beam with no field），印刷页 p.558 底部通栏；原书图题全文：30-21 A simple mass spectrograph. Ions are accelerated to a known kinetic energy by the electric field between the plates. In the magnetic field their path is bent into a circular arc. The ions strike a screen or photographic plate, and from the deflection we can calculate the radius of the arc.
// 图来源：CeTZ 重绘
#fig("30-21", fig-30-21())[A simple mass spectrograph. Ions are accelerated to a known kinetic energy by the electric field between the plates. In the magnetic field their path is bent into a circular arc. The ions strike a screen or photographic plate, and from the deflection we can calculate the radius of the arc.]

To use this method to measure ionic masses, we accelerate the ions of unknown mass through a known electrical potential difference, $V$ (Fig. 30-21). This tells us their kinetic energy: $1/2 m v^2 = q V$. Then we allow the ions to go perpendicularly into the known magnetic field and measure the radius of the circular arc on which they move. The required centripetal force $m v^2 / r$ is supplied by the magnetic deflecting force $q v B_perp = q v B$. Thus, $m v^2 / r = q v B$, and so we get $m v = q B r$. Consequently, by measuring the radius of the circular arc, we can evaluate the momentum of the particle.

Let us take a specific example. We accelerate singly charged sodium ions through an electric potential difference of 90 volts. Any singly charged ion accelerated through 90 volts acquires $1.44 times 10^(-17)$ joule of kinetic energy. With this kinetic energy the sodium ions enter a uniform magnetic field of strength 0.100 newton/(amp-meter) at right angles to their direction of motion. Now we measure the radius of the arc through which they travel in the magnetic field, and we find that it is 0.066 meter. Since the ions are singly charged, each with $1.60 times 10^(-19)$ coulomb,

$ q B r = (1.60 times 10^(-19) "coul") ((0.100 "newton")/("amp-m")) (0.066 "m") $

$ = 1.05 times 10^(-21) "newton-sec." $

This is the momentum of the ions. Now from the kinetic energy, $1/2 m v^2$, and the momentum $m v$, we can get both $m$ and $v$. The speed is easy:

$ v = (2(1/2 m v^2))/(m v) = (2(1.44 times 10^(-17) "joule"))/(1.05 times 10^(-21) "newton-second") $

$ = 2.74 times 10^4 "meters/second." $

Finally, dividing this speed into the momentum, we get the mass of the ions:

$ m = (m v)/v = (1.05 times 10^(-21))/(2.74 times 10^4) = 3.84 times 10^(-26) "kg." $

This is the mass of sodium ion—good to within a percent. The mass of a sodium atom, which is made by adding one electron to the sodium ion, must be almost identical. So our value can be compared with the values obtained for the mass of sodium in other experiments. The accepted value for the mass of a sodium atom is $3.82 times 10^(-26)$ kg.

The apparatus that we have diagrammed in Fig. 30-21 is known as a mass spectrograph, and the procedure of measuring masses with such apparatus is called mass spectroscopy. Our mass spectrograph is very crude. One that is made for high-precision measurements usually contains auxiliary devices to "focus" the particles on a small spot and to make sure that only particles in a very narrow range of velocities can enter the magnetic field. With a good spectrograph masses of ions can be determined to many significant figures.

#align(center)[
  #text(weight: "bold")[TABLE I] \
  #emph[A few of the isotopes of some common elements. One atomic mass unit is $1/12$ of the atomic mass of the most common carbon isotope.]
]
#table(
  columns: 3,
  align: (left, center, center),
  inset: (x: 6pt, y: 2.5pt),
  stroke: none,
  table.hline(stroke: 0.8pt),
  table.header(
    [*ELEMENT*],
    [*MASSES OF THE \ ISOTOPES IN ATOMIC \ MASS UNITS*],
    [*RELATIVE \ ABUNDANCE: \ PERCENT*],
  ),
  table.hline(stroke: 0.4pt),
  [Hydrogen], [1.008], [99.98],
  [], [2.014], [0.02],
  [Lithium], [6.015], [7.42],
  [], [7.016], [92.58],
  [Carbon], [12.000 (standard)], [98.89],
  [], [13.003], [1.11],
  [Nitrogen], [14.003], [99.63],
  [], [15.000], [0.37],
  [Oxygen], [15.995], [99.76],
  [], [16.999], [0.04],
  [], [17.999], [0.20],
  [Neon], [19.992], [90.92],
  [], [20.994], [0.26],
  [], [21.991], [8.82],
  [Sodium], [22.999], [100],
  [Magnesium], [23.985], [78.70],
  [], [24.986], [10.13],
  [], [25.983], [11.17],
  [Chlorine], [34.969], [75.53],
  [], [36.966], [24.47],
  [Iron], [53.940], [5.82],
  [], [55.935], [91.66],
  [], [56.935], [2.19],
  [], [57.933], [0.33],
  [Silver], [106.905], [51.82],
  [], [108.905], [48.18],
  [Lead], [203.973], [1.5],
  [], [205.975], [23.6],
  [], [206.976], [22.6],
  [], [207.977], [52.3],
  table.hline(stroke: 0.8pt),
)

// p.560
Ever since J. J. Thomson introduced mass spectroscopy about fifty years ago, it has been a powerful tool of atomic research. In particular, because mass spectrographs sort the ions by their individual masses, the masses of the isotopes of a single element were largely determined by mass spectrographic measurement. Although some evidence for the existence of isotopes among the heavy radioactive elements was pointed out in the first few years of this century, it was Thomson's measurement showing the existence of the isotopes of neon that clinched the idea and started the accumulation of systematic data on isotopes. By now we have accumulated so much information that a huge table would be needed to exhibit it. Only a small sample of the known masses of isotopes is shown in Table I.

== What Alpha Particles Are

In Chapter 32 we shall take a look at some of the evidence about structure of atoms accumulated by Rutherford and his co-workers in the first few decades of this century. Rutherford's chief experiments were done with alpha particles. We already know how Rutherford and Geiger determined that alpha particles carry two elementary charges (see Section 27-9). Now we shall describe two experiments equivalent to those done by Rutherford and Robinson to determine the mass of the alpha particle. In one of these experiments we determine the momentum of an ion by measuring its deflection in a magnetic field. Because we have just described this kind of experiment in the last section, we only mention the result. When we do this experiment using polonium as the source of alpha particles, we find that their momentum is $m v = 1.06 times 10^(-19)$ kg-meter/sec.

Now, to obtain the mass of the alpha particle, we must measure its speed. We could make this measurement by stopping the alpha particles with a retarding electric potential difference, thus determining their kinetic energy. This would require a potential difference of a million volts or so. But we can get the speed more directly by applying an electric field across the motion of the alpha particles at the same time that we apply a magnetic one. We put on this electric field so that the electric force on the alpha particles is just opposite to the magnetic force. Then the net force on the moving particles is zero, and they move straight ahead, following the same path that they take in the absence of both fields (Fig. 30-22). The electric force on the particles is $q E$, and the magnetic force $q B v$; and when these forces balance, $q B v = q E$. The speed of the particles is therefore given by $v = E\/B$, and since we know both the magnetic and the electric field, we know the answer. For polonium alpha particles the measured speed is $v = 1.6 times 10^7$ meters per second. Consequently, the mass is

$ m = (m v)/v = (1.06 times 10^(-19))/(1.6 times 10^7) = 6.6 times 10^(-27) "kg." $

Within the experimental accuracy, this mass is almost exactly equal to the mass of a helium atom. It is thus natural to conclude that alpha particles are doubly charged helium ions. We can test this conclusion directly by placing a strong source of alpha particles in an evacuated glass tube. Such an experiment was done by Rutherford and Royds in 1908. After waiting for a sufficiently long time, they found a detectable amount of helium.

We shall use our knowledge of what alpha particles are to explore the structure of atoms in Chapter 32.

== Magnetic Field Near a Long Straight Wire

When we were studying the electric field due to a stationary charge, one of the first questions we answered was how the field falls off with distance from the charge. We have not yet asked how the magnetic field of a steady current varies with distance from the current.

In 1820 the French physicists Biot and Savart announced the results of the first quantitative investigation of a magnetic field produced by an electric current. This was the field near a long straight wire (Fig. 30-23). Near the middle of such a wire, the field arises almost entirely from the current nearby. The other parts of the current do not contribute much field because the magnetic effects decrease rapidly with distance. (You can check this by moving the other/* p.561 */ parts of the circuit.) The field lines form concentric circles around the wire [Fig. 30-5(b) and Fig. 30-7(a)]; and the strength $B$ of the field at a distance $r$ from the wire was found by Biot and Savart to be inversely proportional to $r$. We have seen earlier in this chapter that $B$ is directly proportional to $I$. Consequently,

$ B_"st. wire" = K I/r. $

As usual, the proportionality constant depends on the choice of units. We shall make an experimental measurement of this constant in Section 30-11.

== Circulation

An important general relation can be derived from the formula for the magnetic field of a straight-line current. If we multiply both sides of the expression $B = K I/r$ by $2 pi r$ we obtain

$ 2 pi r B = 2 pi K I. $

// FIG 30-22: 线条示意图（整页宽：左侧铅盒源发出 α 粒子束穿过 S 形磁铁与一对水平金属板打到右方屏幕；虚线标 beam 与 beam if B is only field；板上标 +、−），印刷页 p.561 顶部通栏；原书图号印作 30-22（扫描字形近 "40-22"，正文作 Fig. 30-22）；原书图题全文：30-22 Measuring the speed of alpha particles. With a pair of metal plates placed horizontally in the tube we can apply an electric force equal and opposite to the magnetic force. Then the particles are not deflected, and their speed v = E/B. This figure is schematic. In a real experiment, we must change the dimensions to obtain known uniform electric and magnetic fields. Also, the apparatus is in a vacuum system to avoid scattering and energy loss by alpha particles hitting air molecules.
// 图来源：CeTZ 重绘
#fig("30-22", fig-30-22())[Measuring the speed of alpha particles. With a pair of metal plates placed horizontally in the tube we can apply an electric force equal and opposite to the magnetic force. Then the particles are not deflected, and their speed $v = E\/B$. This figure is schematic. In a real experiment, we must change the dimensions to obtain known uniform electric and magnetic fields. Also, the apparatus is in a vacuum system to avoid scattering and energy loss by alpha particles hitting air molecules.]

// FIG 30-23: 线条图（电池经导线形成不规则回路，导线附近标 I 与磁场 B 矢量），印刷页 p.561 左栏下部；原书图题全文：30-23 The field near the middle of the wire (where the field is shown) is uninfluenced by the parts of the circuit which are far away. See Fig. 30-5(b) and (c) and 30-7(a).
// 图来源：CeTZ 重绘
#fig("30-23", fig-30-23())[The field near the middle of the wire (where the field is shown) is uninfluenced by the parts of the circuit which are far away. See Fig. 30-5(b) and (c) and 30-7(a).]

// p.562
The left side, $2 pi r B$, is simply the strength of the field multiplied by the length of the closed circular path to which it is tangent. And since $B$ is inversely proportional to the radius of the circle, the product $2 pi r B$ is the same for all circles surrounding a straight-line current $I$. This product $2 pi r B$ is a special case of what is called the _circulation_ of $arrow(bold(B))$. More generally, we may take any closed path, a smooth circle or an irregular loop, such as shown in Fig. 30-24, multiply the length of each small, nearly straight segment of the path by the component of $arrow(bold(B))$ along that segment and sum these products for all segments; the result is the circulation of $arrow(bold(B))$ for the path loop.

The importance of the idea of circulation is that for any loop the circulation depends only on the net current threading the loop. In Fig. 30-25, for example, the circulations in loop (1) and loop (2) are the same since the same current, $I$, threads both loops. The circulation of the adjacent loop (3), on the other hand, is zero even though it is in the magnetic field of $I$, since no current threads it.

To see why this is so, consider first the counterclockwise solid line of path $a b c d$ of Fig. 30-26. The contributions to the circulation of $arrow(bold(B))$ come only from segments $b$ and $d$, since $arrow(bold(B))$ has no component along the radial segments $a$ and $c$. The length of the arc $b$ is proportional to its radius, and $B$ is inversely proportional to the radius, so that the contribution to the circulation, $b B$, depends only on the angle subtended by the arc. This is true for all arcs, of any radius, so that if one goes _around_ the current along the path $a b c d$ the total circulation is $2 pi K I$. Suppose, on the other hand, the loop is made along the path $a b c d'$. The component of $arrow(bold(B))$ is opposite to the direction of the path along the dashed segment $d'$ and the contribution from $d'$ will cancel that from $a b c$; the total circulation of the path $a b c d'$ is therefore zero. Thus we see that, even though a loop may lie in a region of magnetic field, it will have a zero circulation if it is not threaded by a current.

If the position of the loop with respect to the current threading it does not matter, and the circulation depends only on the current threading the loop, two currents $I$ and $I'$ passing through different points in the loop will simply produce a circulation proportional to $I + I'$ (Fig. 30-27). The circulation of $arrow(bold(B))$ depends only on the total current passing through the surface bounded by the loop. It need not even be a/* p.563 */ plane surface, and the loop itself need not be planar (Fig. 30-28). The currents need not even be confined to long, straight narrow filaments. The general theorem relating a property of the magnetic field to currents was the culmination of the thorough investigation by Ampère (1775–1836) on the magnetic effects of steady currents. It is called Ampère's circuital law, or the circulation theorem for magnetic fields.

// FIG 30-24: 线条图（不规则闭合回路由多段小弧组成，每段标 Δl 与该段的 B 分量 B∥；内圈同心圆磁感线绕中心电流 I），印刷页 p.562 底部通栏；原书图题全文：30-24 The circulation around the irregular loop is the sum around the loop of the products of each tiny segment of length Δl times B∥, the component of B along the segment.
// 图来源：CeTZ 重绘
#fig("30-24", fig-30-24())[The circulation around the irregular loop is the sum around the loop of the products of each tiny segment of length $Delta l$ times $B_parallel$, the component of $arrow(bold(B))$ along the segment.]

// FIG 30-25: 线条图（三个闭合回路 (1)(2)(3) 绕同一电流 I；回路 (1)(2) 各穿过的电流为 I，(3) 不穿过电流），印刷页 p.563 左栏上部；原书图题全文：30-25 The circulation around loop (1) equals the circulation around loop (2), but the circulation around loop (3) is zero.
// 图来源：CeTZ 重绘
#fig("30-25", fig-30-25())[The circulation around loop (1) equals the circulation around loop (2), but the circulation around loop (3) is zero.]

// FIG 30-26: 线条图（电流垂直纸面向外（⊙ I），周围同心圆磁感线；两条闭合路径 a b c d 与 a b' c' d'，径向段 a、c 与圆弧 b、d），印刷页 p.563 左栏中部；原书图题全文：30-26 Circulation paths about a current-carrying wire that is perpendicular to the page. The direction of the current is out of the page and the direction of the magnetic field is therefore counterclockwise.
// 图来源：CeTZ 重绘
#fig("30-26", fig-30-26())[Circulation paths about a current-carrying wire that is perpendicular to the page. The direction of the current is out of the page and the direction of the magnetic field is therefore counterclockwise.]

// FIG 30-27: 线条图（不规则闭合回路内两处电流 I 与 I'，合环流正比于 I + I'），印刷页 p.563 右栏上部；原书图题全文：30-27 The circulation around the loop is proportional to I + I'.
// 图来源：CeTZ 重绘
#fig("30-27", fig-30-27())[The circulation around the loop is proportional to $I + I'$.]

// FIG 30-28: 照片三幅（三根竖直载流导线 I，周围画磁感线；示意环绕电流的曲面可取不同形状），印刷页 p.563 右栏中部；原书图题全文：30-28 The circulation of B depends only on the total current passing through the surface bounded by the loop. This is true even when the surface is not a plane surface; indeed, even the loop itself need not lie in a plane.
// 图来源：扫描裁剪 p.563
#fig("30-28", image("/books/pssc-physics-2e/figures/fig30-28.png", width: 100%))[The circulation of $arrow(bold(B))$ depends only on the total current passing through the surface bounded by the loop. This is true even when the surface is not a plane surface; indeed, even the loop itself need not lie in a plane.]

== Uniform Magnetic Fields

To get a magnetic field that does not change with time, all we have to do is keep the current constant that generates it.#footnote[What happens when magnetic fields change with time is taken up in the next chapter.] But how do we make a field that is uniform over a reasonable volume of space? From Chapter 27 you will remember that to make a uniform electric field in space we used two parallel, closely spaced metal plates carrying equal and opposite charges. With such an arrangement, the elec-/* p.564 */tric field was constant between the plates except near the edges.

Does the analogous prescription work here? Does a large uniform sheet of current, like a large uniform sheet of charge in the electric case, give rise to a uniform magnetic field? It does. In fact, in the case of a magnetic field we can bend the plane current sheet into a cylinder and still get a uniform field inside. In practice, the current sheet is composed of one long wire wound closely and uniformly as a cylindrical coil. The field inside is along the axis of the coil [Fig. 30-5(e)] and uniform except near the ends.

To find the magnetic field inside such a coil, or "solenoid" as it is often called, we can use the circulation theorem discussed in the last section. For our loop we take a rectangle with one side inside the coil and parallel to its axis where the field is $B$; the rectangle is completed outside the coil, where the field is very weak (Fig. 30-29). [Notice that in Fig. 30-5(e) the iron filings are not noticeably lined up in any direction just outside the coil, except very near the ends.] This side therefore does not contribute anything of significance to the circulation. Neither do the two short sides since the field lines are very nearly perpendicular to these segments, and only the component of field parallel to the path contributes to circulation. So, nearly the entire circulation comes from the length $l$ inside the coil. We conclude, therefore, that the circulation around the rectangle is just $B l$.

Suppose the rectangle threads $n$ turns of wire. Then, from Ampère's theorem, the circulation of $arrow(bold(B))$ around the loop is $B l = 2 pi K n I$ and the field inside is $B = 2 pi K n I \/ l$. That is, it depends only on the number of windings per unit length of the coil $n\/l$ and on the current $I$. It does not depend on the length or diameter of the coil, as long as $n\/l$ is constant and the length of the coil is large compared with the diameter. If you displace the rectangle to the right or left (but stay away from the ends) the current it threads does not change, since the coil is uniformly wound. The same holds for a displacement of the rectangle forward or backward, up/* p.565 */ or down, as long as the segment stays inside the coil. So, according to Ampère's theorem, the circulation around the rectangle does not change. Figure 30-5(e) shows that the field lines inside the coil are everywhere parallel to the side $l$. Therefore, not only is the circulation constant, but also the field $B$ is constant inside the coil, except near the ends. If we put $N = n\/l$, the number of windings per unit length in the coil, the expression for the field inside the coil is $B = 2 pi N K I$.

Now, to determine the value of $K$ in this expression all we need to do is make a measurement of the uniform field in a long solenoid having $N$ windings per unit length and carrying a current $I$. We can do this with the "current balance" shown in Fig. 30-30(a). The end of the balance carrying a short, straight section of wire of length $l'$ is placed in the uniform field of the solenoid [Fig. 30-30(b) and (c)]. With a current $I'$ in the coil and $l'$ in the loop, different known masses $m$ are placed on the end of the/* p.566 */ balance outside the coil until balance is obtained. Then since $F = I' l' B_perp$, the field $B$ inside the coil is $m g \/ I' l'$. Equating this value for $B$ to the expression for $B$ we obtained using the circulation theorem, we have $m g \/ I' l' = 2 pi K N I$. This gives for the value of the constant

$ K = (m g)/(2 pi N I I' l'). $

When this experiment is carefully performed, the value of $K$ is found to be $2.00 times 10^(-7)$ nt/amp². We can now include the value of the constant in the equations for the circulation, the field about a long straight wire, and the field inside a long solenoid:

$ "Circulation" = (4 pi times 10^(-7) "nt/amp"^2) I $

$ B_"st. wire" = (2 times 10^(-7) "nt/amp"^2) I/r $

$ B_"solenoid" = (4 pi times 10^(-7) "nt/amp"^2) N I. $

Here $I$ must be measured in amperes and lengths in meters; then the field $B$ comes out in $"newtons"/("amp-m")$ as we expect. You may wonder why the proportionality constant, $K$, came out to be such a simple number as $2.00 times 10^(-7)$ nt/amp². The answer lies in the choice of units we made in Chapter 27 when we picked the ampere to be $6.25 times 10^18$ elementary charges per second. This made our unit for current agree with the "absolute ampere" which is usually determined by choosing $K$ to be _exactly_ $2 times 10^(-7)$ and doing an experiment similar to the one described here.

Looking back at the contents of this and the previous chapters, you will realize that we have dealt so far with electric fields produced by electric charges at rest, and with magnetic fields produced by steady currents. Such fields are constant in time. In the next chapter we shall again turn to experiment to learn what happens when electric and magnetic fields vary with time.

// FIG 30-29: 线条图（长螺线管纵剖面：上下两排线圈截面，外部与内部磁感线；虚线矩形回路一边在管内长 l，一边在管外），印刷页 p.564 顶部通栏；原书图题全文：30-29 To find the magnetic field inside a long solenoid, we take the circulation around a rectangle, one side of which is inside the coil and the other outside.
// 图来源：CeTZ 重绘
#fig("30-29", fig-30-29())[To find the magnetic field inside a long solenoid, we take the circulation around a rectangle, one side of which is inside the coil and the other outside.]

// FIG 30-30a: 照片（"current balance" 装置：矩形线圈架在支点上，一端为小方框电流元件，另一端挂砝码），印刷页 p.564 右栏下部；原书图题全文：30-30a One form of the "current balance" which can be used to determine absolute units for the magnetic field, B.
// 图来源：扫描裁剪 p.564
#fig("30-30a", image("/books/pssc-physics-2e/figures/fig30-30a.png", width: 100%))[One form of the "current balance" which can be used to determine absolute units for the magnetic field, $B$.]

// FIG 30-30b: 线条电路图（线圈经可变电阻、安培计接电流源；下方 "loop" 支路含短电流元件 l'、电流 I' 与可变电阻），印刷页 p.565 顶部通栏；原书该图题无图号前缀，正文作 Fig. 30-30(b)；原书图题全文：The far end of the current balance, carrying the short current element I'l', is in the center of the solenoid where the magnetic field is uniform. Short pieces of string of known mass are hung on the near end to balance the magnetic force on the current element.
// 图来源：CeTZ 重绘
#fig("30-30b", fig-30-30b())[The far end of the current balance, carrying the short current element $I' l'$, is in the center of the solenoid where the magnetic field is uniform. Short pieces of string of known mass are hung on the near end to balance the magnetic force on the current element.]

// FIG 30-30c: 照片（实验电路连接：左为安培计，中为螺线管，导线与接线柱），印刷页 p.565 底部通栏；原书该图题无图号前缀，正文作 Fig. 30-30(c)；原书图题全文：The circuit connections for the experiment.
// 图来源：扫描裁剪 p.565
#fig("30-30c", image("/books/pssc-physics-2e/figures/fig30-30c.png", width: 100%))[The circuit connections for the experiment.]

// p.566 章末栏目：FOR HOME, DESK, AND LAB（习题 1–34 跨 p.566–570；p.567–570 页眉均为 FOR HOME, DESK, AND LAB，章末无独立 Problems 标题，习题全部并入本栏目）。
#sidebar[
  #block(sticky: true)[#align(center)[#text(size: 1.15em, weight: "bold")[FOR HOME, DESK, AND LAB]]]

  + #short-problem("30-2")[If a long straight wire carrying a current were placed flat on a paper and iron filings were sprinkled on the paper, what would you expect the iron filings to do? (Section 2.)]

  + #short-problem("30-2")[Do magnetic field lines have a beginning and ending? (Section 2.)]

  + #short-problem("30-2")[What is the direction of the magnetic field produced by positive charges moving directly away from you? Negative charges moving toward you? (Section 2.)]

  + #short-problem("30-3")[Two identical coils carry equal currents, have a common center, and are at right angles to each other. How does the magnitude of the field they produce compare with the magnitude of the field from just one of them? (Section 3.)]

  + #short-problem("30-3")[How does the field produced by a current-carrying wire depend on the magnitude of the current? (Section 3.)]

  + A horizontal uniform magnetic field $arrow(bold(B))$ is perpendicular to the horizontal component $arrow(bold(B))_e$ of the earth's magnetic field and points east. \
    #h(1em)\(a) The ratio $B\/B_e = sqrt(3)$; in which direction will a compass needle point? \
    (_Note:_ the compass needle rotates in a horizontal plane.) \
    #h(1em)\(b) If the compass needle points northeast, what is the magnitude of $B$ now?

  // p.567
  + Two circular wire loops of equal radius are set up at right angles to each other with a common center (Fig. 30-31). If $I_1 = 3.0$ amperes and $I_2 = 4.0$ amperes, what is the direction of the magnetic field at the center, $O$?
    // FIG 30-31: 线条图（两个互相垂直的等半径圆线圈共中心 O，各标电流 I₁、I₂ 与流向箭头），印刷页 p.567 左栏上部；原书图题全文：30-31 For Problem 7.
    // 图来源：CeTZ 重绘
    #fig("30-31", fig-30-31())[For Problem 7.]

  + Suppose two loops are fixed at right angles and you can run a current in either direction through either loop. Neglecting the earth's field, how many different magnetic fields could you produce if a current of 2 amps flows whenever a loop is connected?

  + #short-problem("30-4")[In what direction can an electric charge move through a magnetic field without having a force exerted on it? (Section 4.)]

  + #short-problem("30-4")[Suppose a wire carries a current from left to right through a magnetic field whose direction is toward you. In what direction is the magnetic force on the wire? (Section 4.)]

  + #short-problem("30-4")[What is the force on a wire 0.20 meter long, carrying a current of 3.0 amps, which is placed within a uniform magnetic field of 5.0 newtons/amp-m at an angle of 45° to the field? (Section 4.)]

  + The magnetic field inside a long solenoid is uniform and parallel to the axis of the solenoid. \
    #h(1em)\(a) What is the force on a current-carrying wire inside the solenoid and parallel to the axis? \
    #h(1em)\(b) What is the force on the wire shown in Fig. 30-32 which carries a current of 1.0 ampere, if the field $B$ in the solenoid is $1.0 times 10^(-2)$ newton/amp-m and the length $C D$ of the wire is 2 cm? \
    #h(1em)\(c) How much mass $m$ should be placed on the other end of the balance to keep it from tilting? \
    #h(1em)\(d) Describe how you could use this setup as an ammeter.
    // FIG 30-32: 线条图（长螺线管纵剖面：左侧天平横杆一端挂质量 m，短导线段 C D 位于管内磁场 B 中，导线电流 I = 1 amp），印刷页 p.567 底部通栏；原书图题全文：30-32 For Problem 12.
    // 图来源：CeTZ 重绘
    #fig("30-32", fig-30-32())[For Problem 12.]

  + \(a) Show that a square loop of wire carrying a current will always tend to align itself in a magnetic field so that the plane of the loop is perpendicular to the field. \
    #h(1em)\(b) What do the magnetic forces tend to do to the loop in this position? (Hint: draw a side view.)

  // p.568
  + In the moving-coil ammeter of Fig. 30-16, the magnetic force on the coil is balanced by a torsion spring. An ammeter can also be constructed as shown in Fig. 30-33, using a small spring balance to measure the magnetic force on the coil. By adjustment of the position of the support, the conductors can be kept in the same position in the magnetic field for different currents. One such coil, 4.0 cm wide by 25 cm high, was constructed of 100 turns and weighed 2.4 newtons. The spring balance had a scale of 0 to 5 newtons. \
    #h(1em)\(a) When supported in a magnetic field, as shown, the spring balance changed from 2.4 to 2.7 newtons as the current was increased from 0 to 0.5 ampere. What is the maximum current that could be measured on this spring balance? \
    #h(1em)\(b) What is the magnetic field in the air gap of the magnet?
    // FIG 30-33: 线条图（弹簧秤悬挂矩形线圈置于马蹄形磁铁 N、S 极间，线圈经导线接电池与安培计 A、锯齿电阻），印刷页 p.568 左栏上部；原书图题全文：30-33 For Problem 14.
    // 图来源：CeTZ 重绘
    #fig("30-33", fig-30-33())[For Problem 14.]

  + #short-problem("30-5")[How does the force that opposes the magnetic force in a moving-coil ammeter depend on the angle of rotation of the pointer on the ammeter's scale? (Section 5.)]

  + #short-problem("30-5")[How could the direction of rotation of the coil in Fig. 30-17 be reversed? (Section 5.)]

  + #short-problem("30-6")[What happens to the radius of the circle in Fig. 30-18(b) if the accelerating potential inside the electron gun is raised? (Section 6.)]

  + #short-problem("30-6")[Upon what does the magnetic force on a moving electric charge depend? (Section 6.)]

  + How do the momenta of a proton and an electron compare if both are moving perpendicular to the same magnetic field in circles of the same radius?

  + Would it be easier for a mass spectrograph to separate the isotopes of light elements or heavy elements?

  + A beam of protons of kinetic energy $E_k$ is injected into a region of uniform magnetic field $arrow(bold(B))$ at right angles to the direction of the beam. \
    #h(1em)\(a) Find expressions for the radius and the period of the resulting circular motion in terms of the magnetic field strength. \
    #h(1em)\(b) How would your answers to (a) be affected if the incident energy were four times as great? \
    #h(1em)\(c) Protons of energy $4.60 times 10^5$ electron volts are injected into a proton synchrotron in which the magnetic field strength is $2.10 times 10^(-2)$ newton/amp-m. Calculate the period and the radius of the circular motion.

  + #short-problem("30-7")[What is the kinetic energy of alpha particles accelerated by a potential difference of 180 volts? (Section 7.)]

  + Charged particles are accelerated by a uniform electric field and then deflected by a magnetic field. What quantities must be measured to determine the mass of the particles from the experiment?

  + When helium gas is fed into the apparatus shown in Fig. 30-21, mounted in a chamber from which the gas can be pumped to keep the pressure low, $"He"^+$ and $"He"^(++)$ ions are produced. These two ions form two spots on the screen below the position of the beam with no field. The face of the magnet is 3.0 cm by 1.5 cm and the center of the face is 10 cm from the screen. The strength of the magnetic field is $1.5 times 10^(-2)$ newton/amp-m. \
    #h(1em)\(a) Compute the radius of the circular part of the path of each ion while it is in the magnetic field. \
    #h(1em)\(b) Make a scale drawing and determine the position of each spot on the screen. \
    #h(1em)\(c) What would be the path of a $"He"^(++)$ ion/* p.569 */ which gains one electron while in the electric field? Describe it qualitatively. \
    #h(1em)\(d) What would be the path of a $"He"^(++)$ ion which gains one electron while in the magnetic field? Describe it qualitatively.

  + A nearly uniform electric field is set up parallel to the surface of a glass-topped table by charging two large parallel, vertical metal plates. The plates are 0.50 m apart and the potential difference between them is 20 kv. A small Dry Ice puck with a total mass of 60 grams carries a copper-coated Ping-Pong ball which has a charge of $2.2 times 10^(-8)$ coulomb. \
    #h(1em)\(a) What is the electric force on the ball when it is placed between the plates? \
    #h(1em)\(b) What would be the shape of its path if it were given a brief push perpendicular to the field lines? \
    #h(1em)\(c) Even in a restricted region, the largest magnetic field that can be obtained fairly easily is 0.50 newton/amp-m. If you projected the puck through such a field perpendicular to the field at a speed of one meter/second, what would be the magnetic force on the puck?

  + A beam of singly charged ions moves into a region of space where there is a uniform electric field $E = 1.0 times 10^3$ newton per coulomb, and a uniform magnetic field $B = 2.0 times 10^(-2)$ newton/amp-m. The electric and magnetic fields are at right angles to each other and both are perpendicular to the beam so that the electric and magnetic forces on an ion oppose each other. What is the speed of those ions which move _undeflected_ through these crossed electric and magnetic fields?

  + The undeflected ions of Problem 26 are passed through a slit and move into a region where there is a uniform magnetic field $B = 0.09$ newton/amp-m at right angles to their motion. If the ions are a mixture of the neon ions of mass 20 and 22 atomic mass units, how far apart will these ions land on a photographic plate after they have moved through a semicircle?

  + #short-problem("30-10")[A wire carrying a current $I$ threads a square loop 2 cm on a side. What is the circulation around the square? (Express your answer in terms of $K$.) (Section 10.)]

  + #short-problem("30-10")[What is the circulation around the loop shown in Fig. 30-34? (Section 10.)]
    // FIG 30-34: 线条图（矩形框内水平长直导线载流 I = 10 amps，导线穿过方框两次），印刷页 p.569 左栏上部；原书图题全文：30-34 For Problem 29.
    // 图来源：CeTZ 重绘
    #fig("30-34", fig-30-34())[For Problem 29.]

  + #short-problem("30-11")[What is the field in the center of a long solenoid having 10 turns/cm and carrying a current of 5 amp? (Section 11.)]

  + Two very long straight parallel wires, one carrying 10 amperes and the other 20 amperes, are separated by a distance of 10 cm (Fig. 30-35). Find the magnitude and direction of $arrow(bold(B))$ at the points $P$, $Q$, and $R$ shown in the figure.
    // FIG 30-35: 线条图（两条水平平行长直导线，上导线电流 I₁ = 10 amps 向右，下导线 I₂ = 20 amps 向右；竖直虚线穿过 P、Q、R，各段间距 5 cm），印刷页 p.569 右栏中部；原书图题全文：30-35 For Problem 31.
    // 图来源：CeTZ 重绘
    #fig("30-35", fig-30-35())[For Problem 31.]

  + A long straight wire carrying a current $I = 100$ amperes is perpendicular to a uniform magnetic field of strength $B = 1.0 times 10^(-3)$ newton/amp-m (Fig. 30-36). What is the strength and direction of the resultant $arrow(bold(B))$ field at the points $P$, $Q$, $R$, $S$ on a circle of radius 1 cm around the wire?
    // FIG 30-36: 线条图（竖直向上的匀强磁场 B = 10⁻³ newton/amp-meter；中部水平长直导线载流 I = 100 amps 指向纸内，周围画圆形磁感线，圆上标 P、Q、R、S，半径 1 cm），印刷页 p.569 右栏下部；原书图题全文：30-36 For Problem 32.
    // 图来源：CeTZ 重绘
    #fig("30-36", fig-30-36())[For Problem 32.]

  // p.570
  + Suppose we have a beam of electrons moving at a speed $v = 3.00 times 10^6$ m/sec and carrying a current of 1.00 microampere. \
    #h(1em)\(a) How many electrons per second pass a given point? \
    #h(1em)\(b) How many electrons are in 1.00 meter of the beam? \
    #h(1em)\(c) What magnetic field does the beam produce at 1.00 m distance? \
    #h(1em)\(d) What is the total force on all of the electrons in 1.00 m of the beam if it passes through a field of 0.10 newton/amp-m? \
    #h(1em)\(e) What is the force on a single electron if you assume that each electron experiences the same force?

  + Point $A$ is 2 cm from each of 3 currents $I_1$, $I_2$, and $I_3$, as shown in Fig. 30-37. All three currents are carried by long wires perpendicular to the paper. \
    #h(1em)\(a) If $I_1 = I_2 = I_3 = 10$ amperes, and all three currents are directed out of the paper, what is the magnitude and direction of the magnetic field at $A$ due to the currents in the wires? \
    #h(1em)\(b) If $I_1 = I_2 = I_3 = 10$ amperes, but $I_2$ is into the paper while $I_1$ and $I_3$ are out, what is the magnitude and direction of the magnetic field at $A$ due to the currents in the wires?
    // FIG 30-37: 线条图（点 A 位于中心，三条电流 I₁、I₂、I₃ 分别在其正上方 2 cm、左方 2 cm、右方 2 cm，均垂直纸面），印刷页 p.570 左栏下部；原书图题全文：30-37 For Problem 34.
    // 图来源：CeTZ 重绘
    #fig("30-37", fig-30-37())[For Problem 34.]
]

=== FURTHER READING

These suggestions are not exhaustive but are limited to works that have been found especially useful and at the same time generally available.

ANDRADE, E. N. DA C., _Rutherford and the Nature of the Atom_. Doubleday Anchor, 1964: Science Study Series.

BITTER, FRANCIS, _Magnets—The Education of a Physicist_. Doubleday Anchor, 1959: Science Study Series. (Chapters 2, 3, and 5)

BONDI, HERMANN, _The Universe at Large_. Doubleday Anchor, 1960: Science Study Series. Explains the effects of magnetic fields in space and in the earth's atmosphere and suggests the possible source of the earth's magnetism. (Chapters 8 and 12)

MACDONALD, D. K. C., _Faraday, Maxwell and Kelvin_. Doubleday Anchor, 1964: Science Study Series.

PIERCE, JOHN R., _Electrons and Waves_. Doubleday Anchor, 1964: Science Study Series. (Chapter 4)

WEISSKOPF, VICTOR F., _Knowledge and Wonder_. Doubleday Anchor, 1963: Science Study Series. (Chapter 3)

WILSON, ROBERT R., and LITTAUER, RAPHAEL, _Accelerators_. Doubleday Anchor, 1960: Science Study Series. (Chapters 5 and 6)

// p.571 章末科学家肖像页：五幅无编号肖像，原书仅以人名作图注，按出现顺序编为 30-38…30-42；图题照录人名。
// FIG 30-38: 照片（Michael Faraday 半身像，黑白半色调），印刷页 p.571 左上；原书图注全文：Michael Faraday.
// 图来源：扫描裁剪 p.571
#fig("30-38", image("/books/pssc-physics-2e/figures/fig30-38.png", width: 100%))[Michael Faraday]

// FIG 30-39: 照片（Heinrich Hertz 侧面半身像，黑白半色调），印刷页 p.571 右上；原书图注全文：Heinrich Hertz.
// 图来源：扫描裁剪 p.571
#fig("30-39", image("/books/pssc-physics-2e/figures/fig30-39.png", width: 100%))[Heinrich Hertz]

// FIG 30-40: 照片（J. J. Thomson 坐姿正面像，黑白半色调），印刷页 p.571 右中；原书图注全文：J. J. Thomson.
// 图来源：扫描裁剪 p.571
#fig("30-40", image("/books/pssc-physics-2e/figures/fig30-40.png", width: 100%))[J. J. Thomson]

// FIG 30-41: 照片（James Clerk Maxwell 坐于仪器旁的半身像，黑白半色调），印刷页 p.571 左下；原书图注全文：James Clerk Maxwell.
// 图来源：扫描裁剪 p.571
#fig("30-41", image("/books/pssc-physics-2e/figures/fig30-41.png", width: 100%))[James Clerk Maxwell]

// FIG 30-42: 照片（Ernest Rutherford 侧面像，黑白半色调），印刷页 p.571 右下；原书图注全文：Ernest Rutherford.
// 图来源：扫描裁剪 p.571
#fig("30-42", image("/books/pssc-physics-2e/figures/fig30-42.png", width: 100%))[Ernest Rutherford]

_Michael Faraday_ (1791–1867) was one of the great electrical pioneers. Among his discoveries were electromagnetic induction and the laws of electrolysis. He emphasized the significance of the ideas of electric and magnetic fields.

_James Clerk Maxwell_ (1831–1879) built on the work of Faraday; he developed the formal electromagnetic theory. He introduced the idea that a changing electric flux produces a magnetic field equivalent to that produced by an electric current. His theory shows that electromagnetic waves should behave like light.

_Heinrich Hertz_ (1857–1894) established the existence of what are today called radio waves, seventeen years after they were predicted by Maxwell. He generated the waves with electric sparks and demonstrated their wave nature by forming standing waves.

_J. J. Thomson_ (1856–1940) contributed further to electromagnetic theory: for example, he introduced the idea of electromagnetic momentum. He established the existence of the electron and showed that it must be a particle with a negative electric charge and a mass very small compared to even the lightest atom. He pointed out that electrons are one of the building blocks of all atoms.

The experiments done by _Ernest Rutherford_ (1871–1937) and his students established the nature of alpha particles. He then used these particles to explore the structure of atoms, establishing the nuclear model.

(Pictures of Faraday, Maxwell, and Thomson, courtesy British Information Services. Picture of Rutherford from _British Scientists of the Twentieth Century_, 1952, Routledge & Kegan Paul Limited. Picture of Hertz, courtesy _Journal of Chemical Education_.)
