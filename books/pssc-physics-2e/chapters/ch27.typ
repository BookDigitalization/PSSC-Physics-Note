= Coulomb's Law and the Elementary Electric Charge
#import "/common/series.typ": *
#import "/books/pssc-physics-2e/figures/ch27-figures.typ": *

// 本章脚注原书用 * 编号（同 ch21/ch23 的处理）。
#set footnote(numbering: "*")

// p.483
SO FAR, our study of electric forces has been qualitative. It indicated that the electric attraction and repulsion between large bodies is due to attraction and repulsion between the subatomic particles of which they are made. Our next task will be to describe experiments that provide quantitative information about these forces.

== Force vs. Distance

The way in which the attraction or repulsion between charges depends on distance was established experimentally by the French physicist Charles Coulomb in 1785. In his experiment Coulomb used a torsion balance, like the instrument Cavendish used to study gravitational attraction (see Section 21-10). Figure 27-1 is a diagram of this kind of apparatus. When the charged sphere $A$ is put in place, the electric force it exerts on the charged sphere $B$ pushes the horizontal arm around. The arm then comes to rest in a new position with the suspension twisted. The more the suspension is twisted, the greater the force must be. From the angle of twist, therefore, Coulomb could measure the electric force. And by changing the distance between the charged spheres, he measured the force as a function of separation. Because the charges are distributed all over the spheres, the spheres must be far enough apart so that the slight differences in distance and direction do not matter.#footnote[When charged bodies are far apart compared with their dimensions, they are often called point charges because the detailed positions of the charges on the bodies are then unimportant.]

Using both positively and negatively charged spheres, Coulomb showed that the electric force is always inversely proportional to the square of the distance between the charges. He established this result with an accuracy of about 3 percent. Later indirect tests—using the shielding effect of conductors—have shown it with much higher precision. Cavendish attained 1 percent accuracy; and in the latter part of the nineteenth century Maxwell established the exponent 2 (the _square_ in the inverse square) to within one part in 40,000. It is now known to one part in $10^9$. Note that electric forces and/* p.484 */ gravitational forces vary with distance in exactly the same manner. We have no explanation of this similarity, but because of it we can often understand gravitational and electrical effects in the same way.

// FIG 27-1: 照片＋线条图（(a) 库仑扭秤示意图，悬丝下水平杆两端小球标 A、B；(b) 库仑原始论文中仪器的素描），印刷页 p.484 左栏；原书图题全文：27-1 (a) Schematic diagram of Coulomb's torsion balance. (b) A sketch of Coulomb's apparatus which appeared in his original paper.
#fig("27-1", grid(columns: 2, gutter: 4pt, image("/books/pssc-physics-2e/figures/fig27-1a.png", width: 100%),image("/books/pssc-physics-2e/figures/fig27-1b.png", width: 100%)))[(a) Schematic diagram of Coulomb's torsion balance. (b) A sketch of Coulomb's apparatus which appeared in his original paper.]
// 图来源：扫描裁剪 p.484（两幅）
We believe that the force of attraction or repulsion of one charged object on another is the vector sum of all forces that the electric particles of the first object exert upon the electric particles of the second. And in all cases, we find experimentally that the force varies in inverse proportion to the square of the separation. So we naturally conclude that _the force of one individual electric particle on another varies as the inverse square of their separation._ Like the other interaction forces we have studied which are a function of separation, the force of one charged particle on another is equal and opposite to the force exerted on the first particle by the second.

Since 1910 a great many experiments have been done with subatomic particles. We can fire them at one another or at the charged nuclei of atoms. As we shall see in Chapter 32, these experiments also show that the electric force between the particles varies as the inverse square of the separation.

== Electric Charge and Electric Force

In an electrically neutral body the effects of positive and negative electric particles cancel. A positively charged body contains uncanceled positive particles, and a negatively charged body contains uncanceled negative particles. Thus the charge of a body depends on the uncanceled excess of positive or of negative particles, measured from neutral.

The force between two charged bodies depends on their separation and increases with the excess of positive or of negative electric particles on each body. Just how does the force depend upon the excess of electric particles? To answer this question we need a scheme to divide the excess of particles in a known way—in half, in thirds, etc. Suppose we touch a charged metal sphere with an identical uncharged sphere (Fig. 27-2). Then the electric particles will move around until they are shared equally by both spheres. Each sphere will have half the original charge.

// p.485
// FIG 27-2: 线条图（电荷平分的三个圆球示意图：(a) 带正电球与不带电球；(b) 两球接触；(c) 分开后各带一半电荷，球内画 + 号），印刷页 p.485 左栏上部；原书图题全文：27-2 The sharing of electric charge. When a charged sphere is touched to an identical uncharged one, the excess of electric particles divides equally. The final distribution of charge must be symmetrical, as shown in (c).
#fig("27-2", fig-27-2())[The sharing of electric charge. When a charged sphere is touched to an identical uncharged one, the excess of electric particles divides equally. The final distribution of charge must be symmetrical, as shown in (c).]
// 图来源：CeTZ 重绘（依扫描页）
// FIG 27-3: 线条图（比较两电荷的示意图：上为球 A 与球 X 相距 d，A 上标力矢量 F_A；下为球 B 与球 X 相距 d，B 上标力矢量 F_B），印刷页 p.485 左栏下部；原书图题全文：27-3 To compare two charges, A and B, we place them in turn at the same distance from any other charge X, and measure the forces. The ratio of the charges equals the ratio of the forces: q_A/q_B = F_A/F_B. What do you think is the ratio of the forces exerted on X?
#fig("27-3", fig-27-3())[To compare two charges, $A$ and $B$, we place them in turn at the same distance from any other charge $X$, and measure the forces. The ratio of the charges equals the ratio of the forces: $q_A \/ q_B = F_A \/ F_B$. What do you think is the ratio of the forces exerted on $X$?]
// 图来源：CeTZ 重绘（依扫描页）
What happens to the electric forces when charges are shared? We measure the force of repulsion between two charged spheres $A$ and $C$ at a certain separation. Then we halve the charge on $A$ by sharing it with an identical sphere $B$. The force of repulsion between $A$ and $C$ (still at the same separation) is _also_ cut in half. Furthermore, we get the same force when $A$ is replaced by $B$, the identical sphere with which it shared its charge. Apparently, charge and force are proportional, as we might have guessed.

Such experiments give us a way of comparing charges quantitatively. Two charges are equal if they experience equal forces at a given distance from any third charge. One charge is twice another when it experiences twice the force. When a charge is halved by charge sharing, the force exerted on it by a third charge is also halved. In general, charges are compared by the ratio of the forces exerted on them by any other charge at a given distance. This _ratio_ does not depend on the magnitude of the "other" charge nor on the distance apart (Fig. 27-3). Equivalently, we can compare the ratio of the forces exerted _on_ the "other" charge by each of the two charges being compared.

Now let us summarize our knowledge in algebraic language. The electric force on a charge $q$ is proportional to the charge: $F prop q$. When this force is the force of interaction on the charge $q$ by another small body of charge $Q$, the force is also proportional to the other charge. We can write this proportionality to both the charges as $F prop q Q$.

We now have a definite meaning for charge, and we know how the electric force depends on the charges. We can combine this knowledge with Coulomb's experiments. They tell us that the force is inversely proportional to the square of the separation $r$ between the charges. So we arrive at the complete expression for the force of interaction between two charges. The magnitude of the force on either charged body is

$ F = frac(k Q q, r^2), $

where the proportionality factor $k$ depends only on the units in which we measure forces, separations, and charges. If $Q$ and $q$ have the same sign, the forces are repulsive and the force on/* p.486 */ each charged body points outward along the line joining the two bodies. On the other hand, if $Q$ and $q$ have _opposite_ signs, the forces are attractive and the force on each body points inward along the line joining them. We shall call the expression for the magnitude of the force _Coulomb's law_, and the forces themselves the Coulomb forces.

When we first began speaking of electric charge, we gave this word only a qualitative meaning. An electric charge was simply the result of adding or removing some positive or negative electric particles from a neutral object. Now, however, we have learned to compare charges numerically; and we can speak of the charges of the individual particles themselves. We shall say that two particles have the same charge if they exert the same force on another charge placed at the same distance from each. If the forces exerted by the two particles are different, we shall say that their charges are in the ratio of these forces.

One thing is still missing. We need a standard unit of charge, something reproducible so that we can compare charges at widely separated places. For this purpose many different arbitrary units have been used. Fortunately, however—as we shall see in Section 27-5—nature itself provides a fundamental unit.

== Electric Force Fields

Suppose we move a positive charge to various positions near another small charged body fixed at a particular place. The force exerted on the movable charge varies inversely as the square of the separation and always points along the line between the charges. We can draw a diagram of the force vectors around the stationary charge, showing the size and the direction of the force on the movable charge at a large number of points. Figure 27-4 shows such a set of vectors for both a positive fixed charge and a negative fixed charge. The set of vectors is very much like the set of vectors indicating the gravitational field of the earth (Fig. 20-1), except that the gravitational field vectors of the earth all point toward the earth, while these vectors point away from the stationary charge when the force is repulsive and toward it when the force is attractive. The set of force vectors exerted on a movable charge for all points in space is called the force field of the charge; it gives the value of the force felt by the movable charge at any point. Note that the magnitude of each force vector depends on the magnitude of the movable charge, and the direction of the force vector depends on the sign of the movable charge. The drawings in this section show the/* p.487 */ direction of the force field exerted on a _positive_ movable charge. If the movable charge is negative, the force vectors must all point the other way.

// FIG 27-4: 半色调印刷矢量场图（灰底上白线箭头自中心电荷向外辐射：(a) 正固定电荷，中心 ⊕；(b) 负固定电荷，中心 ⊖），印刷页 p.486 下部跨全宽；原书图题全文：27-4 The electric force field exerted on a positive movable charge by (a) a positive fixed charge and (b) a negative fixed charge. It is the set of vectors showing the force on the movable charge at each point in space.
#fig("27-4", image("/books/pssc-physics-2e/figures/fig27-4.png", width: 100%))[The electric force field exerted on a positive movable charge by (a) a positive fixed charge and (b) a negative fixed charge. It is the set of vectors showing the force on the movable charge at each point in space.]
// 图来源：扫描裁剪 p.486
// FIG 27-5: 线条图（(a) 三个固定电荷 1、2、3 对可动电荷 exert 力矢量 F_1、F_2、F_3 与合力 F；(b) 同一矢量三角形，F 为 F_1、F_2、F_3 之和），印刷页 p.487 左栏上部；原书图题全文：27-5 (a) Three fixed charges 1, 2, and 3 exert forces on a movable charge. (b) The net force F（矢量记号）is the vector sum of the forces F_1, F_2, and F_3（矢量记号）exerted by the fixed charges.
#fig("27-5", fig-27-5())[(a) Three fixed charges 1, 2, and 3 exert forces on a movable charge. (b) The net force $arrow(bold(F))$ is the vector sum of the forces $arrow(bold(F))_1$, $arrow(bold(F))_2$, and $arrow(bold(F))_3$ exerted by the fixed charges.]
// 图来源：CeTZ 重绘（依扫描页）
// FIG 27-6: 线条图（平面上两固定电荷 A、B 对可动电荷 C 施力：C 靠近平面时合力矢量 F 变短，C' 处画矢量三角形），印刷页 p.487 左栏下部；原书图题全文：27-6 Two fixed charges A and B on a plane exert forces on a movable charge C. As C moves nearer to the plane, the forces tend to push against each other. So the net force does not increase as much as we might expect. What is the sum of the forces exerted by A and B when C is just in between them?
#fig("27-6", fig-27-6())[Two fixed charges $A$ and $B$ on a plane exert forces on a movable charge $C$. As $C$ moves nearer to the plane, the forces tend to push against each other. So the net force does not increase as much as we might expect. What is the sum of the forces exerted by $A$ and $B$ when $C$ is just in between them?]
// 图来源：CeTZ 重绘（依扫描页）
// FIG 27-7: 线条图（均匀带电平面附近的力场：平面两侧画成排的 + 号，上下各三行平行竖直箭头指离平面），印刷页 p.487 右栏上部；原书图题全文：27-7 The electric force field around an evenly charged plane.
#fig("27-7", fig-27-7())[The electric force field around an evenly charged plane.]
// 图来源：CeTZ 重绘（依扫描页）
Now suppose we have a collection of many charges nailed down at different positions. They exert a force on a movable charge placed at any position, and this force is the vector sum of the forces that each of the nailed-down charges would exert individually (Fig. 27-5). The net force on the movable charge in this situation does _not_ vary as the inverse square of the separation from any one of the nailed-down charges. But we can compute the net force by adding all the individual forces, or we can measure it experimentally. We can represent it by making a plot of the net force vectors at a large number of positions; and we thus get an idea of the field of force from the whole collection of nailed-down charges.

As an example, suppose we have a large number of charges spread evenly on a large plane. We then find that the net force does _not_ increase noticeably as we move closer to the plane. Although we are getting nearer to the charges, the forces from them push more and more nearly in opposite directions and become progressively less effective (Fig. 27-6). When we actually carry through the vector addition of all the forces, we find that the net force does not change either in magnitude or direction as we approach the plane. The force field is uniform. (A proof is outlined in the box on page 491.) If the charges on the plane and the movable charge are of the same sign, this uniform force field points straight away from the plane. Figure 27-7 is a diagram of this field. We shall get/* p.488 */ an experimental demonstration of its uniformity in the next section. Often instead of drawing a collection of net-force vectors, we represent an electric force field in a slightly different way by drawing a number of electric field lines. A line is constructed by moving a point continuously in the direction of the force exerted on a movable particle. As the force changes direction, so does the line. The patterns of electric field lines around a single small charged object and around several separated charged bodies are illustrated in Fig. 27-8. The direction of each line is the direction of the net force on a movable positive charge placed on the line. Sometimes we can show the electric field lines experimentally by taking advantage of the fact that small oblong bodies will line up along them. For example, we can suspend grass seed in an insulating liquid. Then, if we make an electric field by putting charged objects in the liquid, the seeds line up forming a picture of the field. Figure 27-9 shows photographs of the grass-seed patterns of several electric fields. [Compare the center of Fig. 27-9 (f) with Fig. 27-7.]

In Fig. 27-9 the charged objects are metal conductors. Notice that the electric field lines meet their surfaces at right angles. This is easy to understand. In a metal conductor electrons are free to move from point to point within the metal, but cannot easily leave its surface. If the electric forces which act on the electrons in a metal surface have any component parallel to that surface, they drag the electrons along the surface. This flow of electrons is a current. The currents will continue until the electrons have so arranged themselves that electric field lines become perpendicular to every metal sur/* p.489 */face. This rearrangement takes a very small fraction of a second; what we measure in these experiments is the field after the charges have stopped moving.

// FIG 27-8: 半色调印刷场线图（四幅灰底白线图：(a) 单个带正电球，中心 ⊕；(b) 两个异号带电球 ⊖ ⊕，场线相连；(c) 两个同号带电球 ⊕ ⊕，场线互斥；(d) 小带电球 ⊖ 靠近带 + 电的大平面导体，板上标成排 + 号），印刷页 p.488 顶部跨全宽；原书图题全文：27-8 The electric force field exerted on a positive movable charge by (a) a single positively charged sphere; (b) two charged spheres of opposite sign; (c) two charged spheres of the same sign; (d) a small charged sphere near a large charged plane conductor of the opposite sign. Note that close spacing of the field lines indicates a region where the field is strong. Diverging lines indicate that the field is growing weaker.
#fig("27-8", image("/books/pssc-physics-2e/figures/fig27-8.png", width: 100%))[The electric force field exerted on a positive movable charge by (a) a single positively charged sphere; (b) two charged spheres of opposite sign; (c) two charged spheres of the same sign; (d) a small charged sphere near a large charged plane conductor of the opposite sign. Note that close spacing of the field lines indicates a region where the field is strong. Diverging lines indicate that the field is growing weaker.]
// 图来源：扫描裁剪 p.488
// FIG 27-9: 照片（六张 Grass 种子在绝缘液体中排成力场线图样的照片，培养皿俯视，各含子图题），印刷页 p.489 整页；原书图题全文：27-9 Photographs of electric force field patterns formed by grass seeds in an insulating liquid. 子图题：(a) A single charged rod. (b) Two rods with equal and opposite charges. (c) Two rods with the same charge. (d) Two parallel plates, no electric field. (e) Two parallel plates with opposite charges. (f) A single charged metal plate.
#fig("27-9", grid(columns: 2, gutter: 4pt, image("/books/pssc-physics-2e/figures/fig27-9a.png", width: 100%),image("/books/pssc-physics-2e/figures/fig27-9b.png", width: 100%),image("/books/pssc-physics-2e/figures/fig27-9c.png", width: 100%),image("/books/pssc-physics-2e/figures/fig27-9d.png", width: 100%),image("/books/pssc-physics-2e/figures/fig27-9e.png", width: 100%),image("/books/pssc-physics-2e/figures/fig27-9f.png", width: 100%),[#text(size: fig-font-size)[(a) A single charged rod.]],[#text(size: fig-font-size)[(b) Two rods with equal and opposite charges.]],[#text(size: fig-font-size)[(c) Two rods with the same charge.]],[#text(size: fig-font-size)[(d) Two parallel plates, no electric field.]],[#text(size: fig-font-size)[(e) Two parallel plates with opposite charges.]],[#text(size: fig-font-size)[(f) A single charged metal plate.]]))[Photographs of electric force field patterns formed by grass seeds in an insulating liquid.]
// 图来源：扫描裁剪 p.489（六幅，子图题按原书照录）
// p.490（原书 p.490 首行 "face." 起于上行 sur/* p.489 */face 的跨页点；此处标记辅助定位该页第一段）
In the next section we are going to use the electric force on a small object between two oppositely charged plane parallel metal plates close together (Fig. 27-10). Except at the edges, the charge on each plate spreads out evenly over the inner surface. Consequently, in the region between the plates, the electric field should be uniform and point straight across from one plate to the other. As long as a charge between the plates is not too close to the edges, the force on it should be the same at every point. This force is proportional to the charges on the plates.

== Measuring Small Electric Forces

As we shall see, ions have charges of very few particles, often an excess of only one or two. By studying them we shall find that electric particles all have charges of the same size. Charge comes in separate grains; and every grain, whether positive or negative, is of the same magnitude as any other. The identity of the grains of charge, like the identity of atoms of matter, provides us with natural units. Their discovery is one of the great landmarks distinguishing modern physics from ancient. It allows us to specify the charge on an object by counting the extra number of electric particles of one sign as compared with those of the other sign. It makes our picture of charge simple. Of course, the fact that elementary charges all have the same magnitude does not guarantee that particles are the same in all other respects. As we shall see later, there are particles of several different masses, all with the same charge.

For the moment we shall study the electric forces on ions, and then use them to establish the units of charge. The electric forces we can exert on ions are small; these forces will not move ordinary-sized objects or stretch springs appreciably. In any case, we cannot tie single ions to a spring or be sure that we have only one ion on any object of visible size. We must therefore find a way of handling really tiny objects with an excess of only a few elementary electric particles on them. In this section, we shall discuss one method of manipulating such objects and of measuring the minute electric forces we can exert on them. Then we shall be equipped to understand the evidence given in the next section for the natural unit of charge.

// FIG 27-10: 线条图（两块竖直平行金属板，左板标 −、右板标 +，板间画弯曲力场线，两端各标 "negatively charged"、"positively charged"，板上下端另标 +、−），印刷页 p.490 右栏上部；原书图题全文：27-10 The force field exerted on a positive charge by two oppositely charged metal plates placed together and parallel to each other. The force on the charge is the same anywhere between the plates, except near the edges.
#fig("27-10", fig-27-10())[The force field exerted on a positive charge by two oppositely charged metal plates placed together and parallel to each other. The force on the charge is the same anywhere between the plates, except near the edges.]
// 图来源：CeTZ 重绘（依扫描页）
// FIG 27-11: 电子显微镜照片（几颗塑料小球，斜投长影），印刷页 p.490 右栏中部；原书图题全文：27-11 An electron-microscope photograph of a few plastic spheres magnified about 2500 ×.
#fig("27-11", image("/books/pssc-physics-2e/figures/fig27-11.png", width: 100%))[An electron-microscope photograph of a few plastic spheres magnified about $2500 times$.]
// 图来源：扫描裁剪 p.490
We need objects which are much larger than/* p.491 */ ions or gas molecules and yet small enough to be moved about by the electric forces we can exert on ions. Objects visible to the naked eye are too massive for our purpose. Microscopic plastic spheres about $10^(-6)$ meter in diameter turn out to be about right (Fig. 27-11). Although they are large enough to be seen as spots of light through an optical microscope, the mass of each is only about $10^(-15)$ kg, or a micro-microgram. Since these spheres are manufactured for calibrating the distances seen with electron microscopes, a large number of almost identical spheres are available.

// 加框栏目 THE ELECTRIC FORCE ON A CHARGE ABOVE A UNIFORMLY CHARGED PLANE 原书印于 p.491 上半页（框内双栏小字，右栏含图 27-12），此处按左栏→右栏顺序合并为单栏 #sidebar。
#sidebar[
  #align(center)[THE ELECTRIC FORCE ON A CHARGE ABOVE A UNIFORMLY CHARGED PLANE]

  Imagine you are on the charge. The plane is directly below you: and you look down on it, looking at some angle to the vertical through a small cone—like a long, thin megaphone (Fig. 27-12). The area of the little patch of plane you see through the cone increases with the square of your height above the plane. For example, if you move twice as far from the plane, you see a patch of twice the original length and twice the original width on the plane. The patch has four times the original area, and therefore the charge of the patch is four times the original charge seen at that angle. Also, this charge is twice the original distance away. So the force from a given amount of charge is one quarter what it was originally. The ratio of the force at a given angle to the original force at that angle is changed by two factors, the factor 4 from the fourfold charge and the factor $1/4$ from the square of the doubled distance. The net effect—because $4 times 1/4 = 1$—is to give exactly the original force.

  // FIG 27-12: 线条图（上下两幅立体示意：人从高处经窄圆锥俯视平面，圆锥内平面露出小片区域；标注 force on charge exerted by charge in shaded patch、height、shaded patch is area of plane visible through cone），印刷页 p.491 框内右栏；原书图题全文：27-12 Looking down at a plane through a narrow cone, you see an area of the plane that depends upon your height above it.
  #fig("27-12", fig-27-12())[Looking down at a plane through a narrow cone, you see an area of the plane that depends upon your height above it.]
  // 图来源：CeTZ 重绘（依扫描页）
  The falling off of the force from a given amount of charge and the increase in the amount of charge seen through the megaphone always compensate—$1/r^2$ and $r^2$. Therefore the force coming up at any angle is the same at all heights as long as we do not have to look off the edge of the plane.

  Finally, since all the forces coming up at all angles stay the same, the net force also stays the same. It does not depend on the height above the plane. Note that with any other force law you would not obtain a uniform force field. The $1/r^2$ force law is the only one that will cancel with the geometrical $r^2$. Consequently, the observation of a uniform force field in this case verifies Coulomb's law.

  Of course, at really great heights, so great that the whole charged plane looks like a point, the force falls off as $1/r^2$. The force starts to decrease appreciably when we get about $1/20$ as far away as the smallest dimension of the charged region.
]

In air these spheres move rather slowly./* p.492 */ Looking at them, we see that they fall steadily (Fig. 27-13) with only a slight amount of Brownian motion, and no apparent acceleration. On the average, the net force on them must be zero. This zero net force is the vector sum of the gravitational force, which pulls a sphere down, and the opposing force of air resistance. When a sphere starts falling, the air resistance is zero, but the faster the sphere goes the greater the air resistance. So the drag of the air increases quickly until it balances the small gravitational force. From then on the sphere moves with a constant velocity, called the terminal velocity.

// FIG 27-13: 照片（塑料小球受重力下落的多重曝光照片，经显微镜每隔 1 秒拍摄一次，左侧竖直标尺刻度 0、10、20、30、40、50，球沿略超 1 mm 的网格逐格下落），印刷页 p.492 顶部跨全宽；原书图题全文：27-13 Photographs of a plastic sphere driven downward by gravity, taken through a microscope at one-second intervals. The sphere falls about the same distance in each interval across a grid slightly over 1 mm long.
#fig("27-13", image("/books/pssc-physics-2e/figures/fig27-13.png", width: 100%))[Photographs of a plastic sphere driven downward by gravity, taken through a microscope at one-second intervals. The sphere falls about the same distance in each interval across a grid slightly over 1 mm long.]
// 图来源：扫描裁剪 p.492
// FIG 27-14: 线条图（(a) 实物布置素描：两块平行板接电池，上板标注 "+charges on under surface"；(b) 同一装置的示意画法：两横线代表板，上板标 +、下板标 −，板间球上画力矢量 F_E（向下）与 F_g（向上），下方接电池标 +、−），印刷页 p.492 左栏；原书图题全文：27-14 By choosing the right battery and the right plate separation, we can hold a sphere motionless between the plates. The electric force and the gravitational force must be equal: (a) shows the way the plates and the battery are arranged; (b) is a sketch of the same apparatus with schematic plates.
#fig("27-14", fig-27-14())[By choosing the right battery and the right plate separation, we can hold a sphere motionless between the plates. The electric force and the gravitational force must be equal: (a) shows the way the plates and the battery are arranged; (b) is a sketch of the same apparatus with schematic plates.]
// 图来源：CeTZ 重绘（依扫描页）
If we place some of these plastic spheres between two charged plates, we find that there is an electric force acting on the spheres, in addition to the gravitational force. Some of the spheres move upward, others fall downward. Apparently, the spheres carry an electric charge. As a sphere starts to move under this net driving force (the vector sum of the gravitational and electric), the air resistance will change until the sphere will again move with constant velocity. This terminal velocity will be different from the terminal velocity with only the gravitational force acting.

How is the terminal velocity related to this net driving force? Let us consider a sphere placed between two charged metal plates connected to a battery, as shown in Fig. 27-14. If we vary the electric charge on the plates, we can change the electric force acting on the sphere. By choosing the right battery and plate separation, we can have an electric force acting on the/* p.493 */ sphere which will be equal in magnitude but opposite in direction to the gravitational force. Thus, the sphere will be held in balance between the plates. What will happen if we reverse the connections of the two plates with the terminals of the battery (Fig. 27-15)? The electric force is still equal in magnitude to the gravitational force, but now it points in the same direction as the gravitational force. Thus, the net driving force on the sphere is now twice the gravitational force alone. If we measure the terminal velocity with which the sphere moves, we find it is twice the terminal velocity with which the sphere moved under gravitation alone. This result suggests that the terminal velocity of the sphere is directly proportional to the driving force. This relation has been checked and holds over a wide range of velocities.

Apparatus with which this experiment was actually performed is shown in Fig. 27-16 and 27-17. With this apparatus we can balance the force of gravity acting on a small sphere, whose mass is of the order of a micro-microgram, with an electrical force. We shall refer to the apparatus as a micro-microbalance.

With the micro-microbalance we can show that the electric force is proportional to the number of identical batteries connected in series with the plates. Suppose we first measure the terminal velocity of a plastic sphere when no electric force acts on it [Fig. 27-18 (a)]. Then we select the battery and plate separation which will produce an electric force which just balances the gravitational force, so that the terminal velocity is zero [Fig. 27-18 (b)]. We now connect an additional battery, identical to the first, in series and find that the sphere moves upward with a terminal velocity equal and opposite to the terminal velocity with no electric force [Fig. 27-18 (c)]. This leads us to conclude that the electric force when two batteries are used is twice the electric force when only one is used. Indeed, if we add a third battery in series to the other two, the sphere moves upward with a terminal velocity of twice the magnitude of the terminal velocity with no electric force. While one battery just cancels the force of gravity, the other two produce a net force on the sphere which is double in magnitude and opposite in direction to the gravitational force.

Let us note one more thing. As we haul the/* p.494 */ charged sphere up and down between the metal plates, it moves at the same terminal velocity, no matter where it is between the plates. The electric force is therefore the same at all points between the plates. This is an experimental proof of the constancy of the electric force field between charged plates. It agrees with the theoretical conclusion stated in the last section where we asserted that the field _should_ be constant.

// FIG 27-15: 线条图（两块水平平行板接电池，平衡电池反接后的示意图：上板标 −、下板标 +，板间球上画力矢量 F_E（向下）与 F_g（向下），左侧接电池标 +、−），印刷页 p.493 右栏上部；原书图题全文：27-15 With the connections of the balancing battery reversed, the electric force now acts downward. The driving force is twice the gravitational force.
#fig("27-15", fig-27-15())[With the connections of the balancing battery reversed, the electric force now acts downward. The driving force is twice the gravitational force.]
// 图来源：CeTZ 重绘（依扫描页）
// FIG 27-16: 照片（micro-microbalance 装置：木架上装显微镜、金属板与管路，左侧大橡皮球与压力表，右侧接线与夹钳），印刷页 p.493 右栏中部；原书图题全文：27-16 The micro-microbalance. The large bulb is squeezed to force plastic spheres out of the jar, up through the tube, and into the space between the two metal plates, which are connected to batteries by the wires at the right. A bright light source, at the left center of the picture, illuminates the spheres so that they can be seen through the microscope at the right.
#fig("27-16", image("/books/pssc-physics-2e/figures/fig27-16.png", width: 100%))[The micro-microbalance. The large bulb is squeezed to force plastic spheres out of the jar, up through the tube, and into the space between the two metal plates, which are connected to batteries by the wires at the right. A bright light source, at the left center of the picture, illuminates the spheres so that they can be seen through the microscope at the right.]
// 图来源：扫描裁剪 p.493
// FIG 27-17: 照片（micro-microbalance 极板特写：显微镜已移开，可见两块金属板及其与电池的接线），印刷页 p.493 右栏下部；原书图题全文：27-17 A close-up of the micro-microbalance plates. The microscope has been removed to show the plates and their connections to the batteries more clearly.
#fig("27-17", image("/books/pssc-physics-2e/figures/fig27-17.png", width: 100%))[A close-up of the micro-microbalance plates. The microscope has been removed to show the plates and their connections to the batteries more clearly.]
// 图来源：扫描裁剪 p.493
// FIG 27-18: 线条图（灰底，左右两列并排、各三行 (a)(b)(c)：左列标 Terminal Velocity——(a) 板间小球标 $arrow(v)_0$ 向下；(b) 接电池，标 $arrow(v) = 0$；(c) 两电池串联，标 $arrow(v)_0$ 向上；右列标 Driving Force——(a) 标 $arrow(F)_g$ 向下；(b) 标 $arrow(F)_e$ 向上、$arrow(F)_g$ 向下；(c) 标 $2 arrow(F)_e$ 向上、$arrow(F)_g$ 向下；上下两块粗横线为极板，各接下方电池并标 +、−），印刷页 p.494 中部跨全宽；原书图题全文：27-18 We can show that the electric force on a sphere is proportional to the number of batteries in series by (a) measuring the terminal velocity when no electric force is acting, (b) balancing the gravitational force on the sphere with an equal and opposite electric force, and (c) measuring the terminal velocity after a second identical battery has been added in series. The final terminal velocity is equal and opposite to the terminal velocity in (a), showing that now the electric force on the sphere must have twice the magnitude of the gravitational force.
#fig("27-18", fig-27-18())[We can show that the electric force on a sphere is proportional to the number of batteries in series by (a) measuring the terminal velocity when no electric force is acting, (b) balancing the gravitational force on the sphere with an equal and opposite electric force, and (c) measuring the terminal velocity after a second identical battery has been added in series. The final terminal velocity is equal and opposite to the terminal velocity in (a), showing that now the electric force on the sphere must have twice the magnitude of the gravitational force.]
// 图来源：CeTZ 重绘（依扫描页）
// p.494 右栏（27-5 节标题与首段起，首句跨页接 p.495 左栏）
== The Elementary Charge

Suppose somebody gives you a set of stiff paper bags, sealed shut, with various numbers of marbles in them. He challenges you to tell whether the marbles he put in are all alike and how many are in each bag—without breaking the seals. You weigh the bags and find the masses for the marbles given in Table 1. By plotting these masses as in Fig. 27-19, you see that they are/* p.495 */ all multiples of 0.00560 kg. Then you might very well decide that all the marbles have equal mass. This would make sense, because with marbles of 0.00560 kg there would be 5 in bag _A_, 1 in bag _B_, 3 in bag _C_, 2 in _D_, and 4 in _E_. (You would probably rattle bag _B_ to see whether your idea was correct.)

On the other hand, if there are huge numbers of marbles in each bag, you probably will not suspect that every marble has the same mass. For example, suppose that the collections of marbles have masses of 5.76 kg, 6.27 kg, 3.24 kg, 4.82 kg, etc., that is, about 1030, 1120, 580, 860 . . . marbles. With such masses, even if you suspect that the marbles are identical, you will find it hard to convince yourself. In order to be sure that all the collections are whole numbers of identical marbles, you would have to measure to a small fraction of 1-marble accuracy. That means weighing to something like 1 part in 10,000, which is a much more difficult and much less convincing job. If the numbers of identical objects involved are still larger, like the numbers of atoms in a mole—$6 times 10^23$ of them—the job would be hopeless.

#block(breakable: false)[
#align(center)[TABLE 1]

#table(
  columns: 4,
  align: (col, row) => if row == 0 { center } else if col == 1 { right } else { center },
  stroke: none,
  table.hline(y: 0),
  table.hline(y: 1),
  table.hline(y: 6),
  table.header(
    [BAG],
    [MASS OF MARBLES \ IN THE BAG],
    [SUPPOSED NUMBER \ OF MARBLES],
    [MASS PER \ MARBLE],
  ),
  [A], [0.02800 kg], [], [],
  [B], [0.00560 kg], [], [],
  [C], [0.01680 kg], [], [],
  [D], [0.01120 kg], [], [],
  [E], [0.02240 kg], [], [],
)
]

// FIG 27-19: 柱状图（灰底，五根竖直箭头柱 A–E，高度对应 Table 1 各袋质量：A 0.0280、B 0.0056、C 0.0168、D 0.0112、E 0.0224 kg；y 轴标 mass in kg，刻度 0.0100、0.0200、0.0300，图中画横向虚线便于比较），印刷页 p.495 左栏下部；原书图题未印图号（正文称 Fig. 27-19，疑似原书漏印图号），图题全文：The masses of the five bags of marbles. The horizontal broken lines are to make comparison easier.
#fig("27-19", fig-27-19())[The masses of the five bags of marbles. The horizontal broken lines are to make comparison easier.]
// 图来源：CeTZ 重绘（依扫描页）
// p.495 右栏（p.495 左栏末句 "3.24 kg," 已与右栏段首 "4.82 kg, etc.," 在上段内合并；本段起于右栏第二段）
Because there are so many atoms even in a very small sample, the masses of atoms were not established by weighing small numbers of them. A less direct method was used (see Chapter 8). For the same reason, the elementary unit of charge was not discovered by measuring large charges and seeing that they come in multiples of a single unit. The charges we normally deal with involve huge numbers of elementary electric charges, millions of millions of them, and the presence or absence of one more charge is far too hard to detect. Consequently, the earliest evidence for an elementary charge came indirectly, in the nineteenth century. Because this evidence is indirect and because it is tied to other aspects of atomic theory, we shall deal with it in Section 28-3. Here instead we shall look at some evidence which became available early in the present century. At that time micro-microbalances like the one described in the last section were being developed for measuring ionic charge. In 1909 R. A. Millikan perfected a balance much like the one we have described, and he performed a series of experiments which clearly show the existence of the elementary unit of charge. Where we use plastic spheres of known mass, he used tiny oil drops—and he had to measure their masses while examining their charges. Our experiment is therefore easier than his, but otherwise it is nearly the same.#footnote[In Millikan's time there were no standardized plastic spheres and no electron microscopes with which to see that they are all the same. He was forced to do something different.]

Suppose that we place several spheres like those shown in Fig. 27-11 between the plates of the micro-microbalance. When the plates are/* p.496 */ uncharged and no electric force is acting, all the spheres have the same terminal velocity. This occurs because the spheres have the same mass, so the driving force due to gravity is the same on each sphere. On the other hand, when the plates are charged, the terminal velocities are no longer the same for each sphere. The driving force is now part electric and part gravitational, so the terminal velocity is the vector sum of a part due to the electric and a part due to the gravitational driving force. If we subtract the terminal velocity due to the gravitational driving force, we will find the terminal velocity each sphere would have if the only driving force were electric. Since we know that the terminal velocity is proportional to the driving force, we will be able to determine the electric force acting on each sphere.

The terminal velocities of several spheres were measured in an experiment using the equipment of Fig. 27-16 and 27-17. The terminal velocity due to the gravitational driving force alone was subtracted from each observed value, and the resulting velocities due to the electric driving force alone are plotted in Fig. 27-20. Note that the values are not distributed randomly. They cluster around certain values which are multiples of the lowest one. For this particular experiment, the velocities cluster around 6.8, 13.5, 20.4, and 27.3 (in units which were convenient to use in this experiment), as seen by rearranging them in order of magnitude (Fig. 27-21). Since the terminal velocity is proportional to the driving force, we conclude from these data that the electric force is also distributed around certain values. Now, the electric force is proportional to the charge on the plates and to the charge on the spheres. The charge on the plates is fixed throughout the experiment; thus, the differences in the electric/* p.497 */ force on each sphere must arise from differences in the electric charge on each sphere. These differences come in multiples of a basic unit.

// FIG 27-20: 线条图（柱状图：电场驱动力所致终端速度分布，纵轴单位为实验方便单位），印刷页 p.496 页顶跨全宽；原书图注全文：27-20 The terminal velocities (measured in units convenient for this experiment) due to the electric part of the driving force acting on several plastic spheres. The terminal velocity due to the gravitational part of the driving force has been subtracted from the observed values.
// （补占位说明：第九批续录 agent 遗漏，由主会话依据 notes/ch27-notes.md ③-2 登记的图题全文与 p.496 扫描补建，2026-11-16。）
#fig("27-20", fig-27-20())[The terminal velocities (measured in units convenient for this experiment) due to the electric part of the driving force acting on several plastic spheres. The terminal velocity due to the gravitational part of the driving force has been subtracted from the observed values.]
// 图来源：CeTZ 重绘（依扫描页）
// FIG 27-21: 线条图（柱状图：图 27-20 的终端速度按大小递增重排，数值聚簇于最小值的整数倍附近），印刷页 p.496 页顶跨全宽（与 27-20 并列）；原书图注全文：27-21 The terminal velocities of Fig. 27-20 replotted in order of increasing magnitude. Note that the magnitudes cluster around certain values which are whole-number multiples of the lowest one.
#fig("27-21", fig-27-21())[The terminal velocities of Fig. 27-20 replotted in order of increasing magnitude. Note that the magnitudes cluster around certain values which are whole-number multiples of the lowest one.]
// 图来源：CeTZ 重绘（依扫描页）
We can do other experiments like this with spheres of different size and different material, and many were done by Millikan. For example, with a sphere of twice the mass, the balancing force is twice as big. The ratio of velocity to driving force is also different. But when we take all the changes into account, we find that all the experiments give the same natural unit of charge. We can use different gases; we can ionize them in different ways; we can even send in electrons or other charged particles—we always find the same unit. We shall call it the elementary charge.

== A Large Electric Balance

With a micro-microbalance we can measure the charge of an object as a certain number of elementary charges. We know that this method will work when the number of elementary charges is small and the object is microscopic. Will it also work for large numbers of elementary charges? A really large number of elementary charges will not stay on a microscopic object. On the other hand, if the object is large enough to retain a large amount of charge, it will be too large for the micro-microbalance. Consequently, the micro-microbalance will not work for large numbers of elementary charges.

How, then, are we going to measure a large charge as a number of elementary charges? There are several ways, but the most obvious is to build a bigger balance. We want a balance large enough to accommodate a sphere from a Coulomb experiment (see Sections 27-1 and 27-2) or some similar object. If we can measure the charge on such an object in terms of the number of elementary charges, we should then be able to measure all charges as numbers of elementary charges. Indeed, we shall see in the next section that once we have measured one big charge, the Coulomb experiment will let us measure any other in terms of elementary charges.

The new balance must be large enough to accommodate a reasonably large object, and at the same time we must know the electric force on an elementary charge between the plates. (Unless we know the force on an elementary charge in the balance, we can use it only to measure big charges in terms of an arbitrary unit of charge.) If we could do an accurate Millikan experiment in a large balance, we could compare a big charge directly with an elementary charge. Unfortunately, to do a Millikan experiment with a large balance is impractical. However, there is a way around this difficulty: we can build a large balance in which the force on each elementary charge between the plates is exactly the same as the force on an elementary charge in the micro-microbalance. To design the large balance in this way, we must learn how the dimensions of a balance are related to the force it exerts. Then we can increase the size of the balance without changing the force.

In order to scale up a balance, we shall have to change both the area of the plates and their separation. We can learn the effect of each of these changes by experiment, both with the micro-microbalance and with widely separated charged plates exerting forces on large charges.

When we use plates of larger area at the same distance apart and connected to the same battery (Fig. 27-22), the force on a charge between them is the same. However, if we again keep the same battery connected, but now increase the separation between the plates, the force decreases, going in inverse proportion to the separation. We can compensate for this by using more batteries. Since the force increases in proportion to the number of batteries (Section 27-4), we must double the number of batteries whenever we double the separation of the plates. Direct tests demonstrate the same thing. As long as the plates are big compared with their distance apart, we keep the same electric force by increasing the separation and increasing the number of batteries in the same proportion. The exact area of the plates does not matter. Therefore, to scale up the micro-microbalance to a convenient size, we use big parallel metal plates a convenient distance apart. And we make sure that the electric force on an elementary charge between the plates is the same as in the micro-microbalance by charging the plates with a sufficient number of batteries in series.

// p.498（原书 p.498 顶部跨全宽为图 27-22，随后 27-7 节起于左栏）
// FIG 27-22: 线条图（灰底，两组装置上下排列：(a) 上为两块小平行板间距标 d、接一个电池（标 −、+），板间画点状电荷与向上箭头，下为两块大平行板间距标 d、接一个电池；(b) 上为两块板间距标 d 接一电池，下为两块板间距标 2d 接一电池），印刷页 p.498 顶部跨全宽；原书图题全文：27-22 (a) If we increase the area of the plates without changing the separation or the battery, the force on an elementary charge anywhere between the plates remains the same. (b) If we double the distance between the plates with the same battery connected, the force is halved. In general, the force is proportional to 1/d, where d is the distance between plates.
#fig("27-22", fig-27-22())[(a) If we increase the area of the plates without changing the separation or the battery, the force on an elementary charge anywhere between the plates remains the same. (b) If we double the distance between the plates with the same battery connected, the force is halved. In general, the force is proportional to $1\/d$, where $d$ is the distance between plates.]
// 图来源：CeTZ 重绘（依扫描页）
== The Constant in Coulomb's Law

When we discussed Coulomb's law and the electric charge in Sections 27-1 and 27-2, we found that

$ F = k frac(q_1 q_2, r^2), $

where $F$ is the force one charge exerts on the other, $q_1$ and $q_2$ are the charges, and $r$ is the separation between them. The proportionality factor $k$ is a constant. Its value depends on the units in which we measure force, separation, and charge. Now we are in a position to evaluate the constant $k$ in Coulomb's law.

We can measure the forces that two equally charged spheres exert on each other by doing a Coulomb experiment. In one such experiment,#footnote[This experiment was performed by Prof. Eric Rogers in the film "Coulomb Force Constant."] it was found that two equally charged spheres a distance 0.15 meter apart repelled each other with forces of $6.7 times 10^(-4)$ newton.

// p.499（原书 p.499 右栏为图 27-23 两幅照片及图题）
A large electric balance like the one described in the last section was used to find the charge on each sphere. In this balance the force on each elementary charge was the same as that between the plates of the micro-microbalance used in a previously done Millikan experiment.#footnote[Shown in the film "Millikan Experiment."] The force on each elementary charge was kept the same by using plates 100 times as far apart and by using 100 times as many batteries in series.

In the Millikan experiment, a charged sphere was held at rest between plates $3.1 times 10^(-3)$ meter apart connected to three 90-volt "B" batteries in series. The mass of the sphere was known to be $2.9 times 10^(-15)$ kg, so the gravitational force on it was $2.8 times 10^(-14)$ newton. Hence the magnitude of the balancing electric force must also have been $2.8 times 10^(-14)$ newton. It was determined later in the experiment that the sphere had two elementary charges on it. Therefore, the micro-microbalance exerted a force of $1.4 times 10^(-14)$ newton on each elementary charge.

The force exerted by the plates of a large electrical balance on a charged Coulomb sphere was measured by attaching the sphere to the end of an insulating balance arm [Fig. 27-23 (a)]. First, with the plates uncharged and not connected to any batteries, the position of the scale was adjusted so that the pointer on the balance arm was at zero. Then, with the plates connected to three hundred 90-volt batteries, the change in the pointer's position due to the electric force on the sphere was noted [Fig. 27-23 (b)] and was found to correspond to a force of $3.55 times 10^(-3)$ newton. Since the plates exerted a force of $1.4 times 10^(-14)$ newton on each elementary charge, the charge on the sphere must have been

$ q = frac(3.55 times 10^(-3) "newton", 1.4 times 10^(-14) "newton"\/"elem. ch.") \
  = 2.5 times 10^(11) "elementary charges!" $

// FIG 27-23: 照片两幅 (a)(b)（大电力天平：(a) 无人施力时天平横梁水平、右侧立竖直标尺；(b) 接电池组后塑料横梁下压、指针偏转；实验者立于装置旁，桌上堆叠电池组与配重，背景有 DANGER 标牌），印刷页 p.499 右栏上下两幅；原书图题全文：27-23 A large electric balance. (a) When no electric force is acting, the scale is set so that the pointer is at zero. (b) When the large plates are connected to the stack of batteries, the electric force on the sphere pushes down on it, causing the plastic balance arm to pivot on the vertical support. The entire balance arm, support, and scale are jacked up in order to keep the sphere in the center of the plates, where the force field is most nearly uniform. The scale is calibrated by placing a tiny known mass on the sphere (with the plates uncharged) and noting how many divisions correspond to the known gravitational force on the mass.
#fig("27-23", grid(columns: 1, gutter: 4pt, image("/books/pssc-physics-2e/figures/fig27-23a.png", width: 100%),image("/books/pssc-physics-2e/figures/fig27-23b.png", width: 100%)))[A large electric balance. (a) When no electric force is acting, the scale is set so that the pointer is at zero. (b) When the large plates are connected to the stack of batteries, the electric force on the sphere pushes down on it, causing the plastic balance arm to pivot on the vertical support. The entire balance arm, support, and scale are jacked up in order to keep the sphere in the center of the plates, where the force field is most nearly uniform. The scale is calibrated by placing a tiny known mass on the sphere (with the plates uncharged) and noting how many divisions correspond to the known gravitational force on the mass.]
// 图来源：扫描裁剪 p.499（两幅）
In the Coulomb experiment described at the beginning of this section, we now have values for all of the experimental quantities. We can, therefore, solve for the constant $k$ in Coulomb's law./* p.500 */ We have:

$ k = frac(F r^2, q_1 q_2) \
  = frac((6.7 times 10^(-4) "newton")(0.15 "meter")^2, (2.5 times 10^(11) "elem. ch.")(2.5 times 10^(11) "elem. ch.")) \
  = 2.4 times 10^(-28) frac("newton-m"^2, ("elem. ch.")^2). $

We can check on the value of $k$ by doing other Coulomb experiments and using the large balance to measure the charges. As we expect, the value of $k$ always comes out the same. It is one of the universal constants of nature. A great deal of work with all sorts of experiments has gone into measuring $k$ accurately. The results of all these experiments are in close agreement, and the value given by the best experiments is almost exactly $2.306 times 10^(-28) "newton-m"^2\/("elem. ch.")^2$.

Consequently, we now write Coulomb's law as

$ F = (2.306 times 10^(-28) frac("newton-m"^2, ("elem. ch.")^2)) frac(q_1 q_2, r^2) $

where $q_1$ and $q_2$ are the numbers of elementary charges and $r$ is the separation.

As we remarked in the last section, once we can measure an ordinary charge by counting the elementary charges, we should be able to devise a procedure for measuring any charge in terms of elementary charges without going to the extreme of bringing each charge into a large electrical balance. Our knowledge of the value of $k$ is the key to measuring charges. By charge sharing we can always get two equal charges. After measuring the force between them at a definite distance we know $F$, $r$, and $k$ in Coulomb's law, and we can therefore work out $q$ in elementary charges. Using one of the charged bodies as a standard, we can then measure the number of elementary charges on any other body by measuring the force between it and the standard.

In addition to giving us a practical way of counting the numbers of elementary charges by measuring electric forces between ordinary-sized objects, the constant $2.306 times 10^(-28) "newton-m"^2\/("elem. ch.")^2$ tells us directly the force between two elementary charges one meter apart. They exert just $2.306 times 10^(-28)$ newton on each other. No doubt that force looks absolutely negligible. But in fact it is huge. The gravitational attraction between two hydrogen atoms at this distance is about $2 times 10^(-64)$ newton. The electric force between two elementary charges is $10^36$ times as big. (If you say this in terms of millions of millions, you have to say the word "million" six times over.) The force is so big that two moles of elementary charge (two collections of $6 times 10^23$ charges) placed one on each side of the earth would push on each other with a force of half a million newtons—50 tons. Two moles of the heaviest atoms placed at opposite ends of a diameter of the earth would have no appreciable gravitational effect on each other.

== Conservation of Charge

Our picture of particles of electric charge leads to the idea of the conservation of charge. When we charge bodies by rubbing them, we transfer charged particles from one to another. What one body gains in charge the other one loses. When we charge the plates of an electric balance with a battery, the battery transfers charge from one plate to the other. The charges of the plates are equal and opposite.

In certain very unusual circumstances we can "create" charged particles, but we shall find that we always create them in pairs, and the charge of one particle is equal and opposite to the charge of the other. Sometimes nature "creates" charged particles automatically; for instance, a neutron turns into a proton and an electron. The proton and electron thus created have equal and opposite charges. The total charge is zero before and after the creation.

All our evidence indicates that the total amount of charge never changes. Like the conservation of energy, the conservation of charge is a law of nature which extends over everything we know.

== The Electric Charge of Electrons and Other Particles of Matter

We already know that electrons have a negative electric charge, but we have yet to find out whether their charge equals one or several ele/* p.501 */mentary charges. We can determine the charge of an electron by counting electrons as we add them to a neutral body and then measuring the charge on the body in numbers of elementary charges.

With an electron gun (Section 26-13) we can produce a beam of high-speed electrons which will make a luminous spot on a fluorescent screen. If the number of electrons passing per second in the beam is small enough, the individual electrons will cause individual scintillations like the scintillations with which we counted radioactive disintegrations in Sections 8-3 and 8-7. Although each scintillation gives off very little light, the scintillations can be detected by looking at them with a photoelectric cell. Thus the electrons can be counted individually. The electrons can also be counted directly by using a special kind of amplifier called an electron multiplier. With such counting, we can determine experimentally the number of electrons passing per second in the electron beam [Fig. 27-24(a)].

After we have measured the number of electrons per second in the beam, we can catch the beam in a metal bottle [Fig. 27-24(b)]. The electrons which enter the bottle stop in the metal walls, and even if they eject other electrons from the inner surfaces of the wall, hardly any particles will find their way out of the small neck of the bottle. The bottle therefore is charged up only by the charge brought in by the electrons. After a sufficiently long time, the bottle will acquire enough charge to be measured, and we can therefore determine the charge brought into the bottle in each second. By dividing the charge per second by the number of electrons per second in the beam, we then find the charge of an electron. It is exactly one negative elementary charge.

// FIG 27-24: 线条图两幅 (a)(b)（真空管内电子束实验：(a) 束自左射向 electron multiplier，其下接 counter 方框，管内标 vacuum；(b) 同一电子束射入 metal bottle（球形瓶），管内标 vacuum），印刷页 p.501 右栏上部；原书图题全文：27-24 (a) We can measure the number of electrons per second passing in an electron beam by directing the beam at a counter. (b) We can determine the rate at which the same beam carries charge by firing the beam at a "bottle" with a narrow opening for a long enough time to accumulate a measurable charge on the bottle.
#fig("27-24", fig-27-24())[(a) We can measure the number of electrons per second passing in an electron beam by directing the beam at a counter. (b) We can determine the rate at which the same beam carries charge by firing the beam at a "bottle" with a narrow opening for a long enough time to accumulate a measurable charge on the bottle.]
// 图来源：CeTZ 重绘（依扫描页）
We can also use the same kind of measurement to measure the charge of the particles shot out in the radioactive disintegration of polonium. Indeed, the first experiment of this kind was done by Rutherford and Geiger in 1908 in order to find the charge of these atomic fragments, which we usually call alpha particles. They found that an alpha particle carries exactly two positive elementary charges. Later experiments showed that an alpha particle can be decomposed into more basic units, into two protons and two neutrons. As we already know, the neutrons are neutral. Each of the protons, on the other hand, has one positive elementary charge. A number of other charged particles are now known which differ in mass from electrons or protons. But when we carry the decomposition of matter far enough, all the electric particles found always have either one positive or one negative elementary charge.

// p.502 章末栏目：FOR HOME, DESK, AND LAB（本章习题栏，习题 1–5 在原书 p.502；p.503、p.505 页眉均为 FOR HOME, DESK, AND LAB，章末无独立 Problems 标题，习题 1–24 全部并入本栏目）
#sidebar[
  #block(sticky: true)[#align(center)[#text(size: 1.15em, weight: "bold")[FOR HOME, DESK, AND LAB]]]

  + #short-problem("27-1")[Two small electrified objects _A_ and _B_ are separated by 0.03 meter, and repel each other with a force of $4.0 times 10^(-5)$ newton. If we move body _A_ an additional 0.03 meter away, what is the electric force now? (Section 1.)]

  + Three equally charged objects are located as shown in Fig. 27-25. The electric force exerted by _A_ on _B_ is $3.0 times 10^(-6)$ newton. \
    #h(1em)\(a) What electric force does _C_ exert upon _B_? \
    #h(1em)\(b) What is the net electric force on _B_?

    // FIG 27-25: 线条图（方框内水平线上三点 A、B、C，A–B 段标 2 cm、B–C 段标 1 cm，双箭头标距），印刷页 p.502 左栏中部；原书图题全文：27-25 For Problem 2.
    #fig("27-25", fig-27-25())[For Problem 2.]
    // 图来源：CeTZ 重绘（依扫描页）
  + Suppose that we place three small charged spheres, with equal charges on them, as shown in Fig. 27-26. Sphere _C_ exerts a force of $4 times 10^(-6)$ newton on _B_. \
    #h(1em)\(a) What force does _A_ exert on _B_? \
    #h(1em)\(b) What is the net force on _B_?

    // FIG 27-26: 线条图（方框内：A 与 B 两球水平相距，A–B 间标分式 $2\/sqrt(3)$ cm，B 正下方为 C，B–C 间标 1 cm），印刷页 p.502 左栏下部；原书图题全文：27-26 For Problem 3.
    #fig("27-26", fig-27-26())[For Problem 3.]
    // 图来源：CeTZ 重绘（依扫描页）
  + Four identical conducting spheres mounted on Dry Ice pucks are held on a smooth level table at the four corners of a square. Two of them carry a charge of $+q$ and the other two carry a charge of $-q$ each, as shown in Fig. 27-27. \
    #h(1em)\(a) Make a vector diagram, to scale, showing the electric forces on sphere 1. \
    #h(1em)\(b) If all the pucks are released at the same time, in what direction will each of them move?

    // FIG 27-27: 线条图（方框内正方形四角四个圆球：左上球 1 标 +q、右上球 2 标 −q、左下球 3 标 −q、右下球 4 标 +q；上边 1–2 间与右边 2–4 间各标距离 r，双箭头标距），印刷页 p.502 右栏上部；原书图题全文：27-27 For Problem 4.
    #fig("27-27", fig-27-27())[For Problem 4.]
    // 图来源：CeTZ 重绘（依扫描页）
  + Two equally charged identical conducting spheres _A_ and _B_ repel each other with a force of $2.0 times 10^(-5)$ newton [Fig. 27-28(a)]. Another identical uncharged sphere _C_ is touched to _A_ [Fig. 27-28(b)] and then moved over right next to _B_ [Fig. 27-28(c)]. \
    #h(1em)\(a) What is the electric force on _A_ now? \
    #h(1em)\(b) What is the net electric force on _C_ (after it has touched _A_) when it is halfway between _A_ and _B_?

    // FIG 27-28: 线条图（方框内三行 (a)(b)(c)：(a) 球 A 与球 B 左右分开；(b) 球 A 与球 C 上下相接触、球 B 在右；(c) 球 A 在左、球 B 与球 C 右侧相接触；各球为带短线阴影的圆），印刷页 p.502 右栏下部；原书图题全文：27-28 For Problem 5.
    #fig("27-28", fig-27-28())[For Problem 5.]
    // 图来源：CeTZ 重绘（依扫描页）
// p.503（习题 6–12 在原书 p.503）
  + Two charged balls _A_ and _B_ each with mass _m_ are placed as shown in Fig. 27-29. The ball _A_ is free to move; _B_ is fixed in position. \
    #h(1em)\(a) How does the force $F_e$ between them depend upon _X_? \
    #h(1em)\(b) Find the relationship between the electric force $F_e$ and the weight $m g$ in terms of _X_ and _l_. \
    #h(1em)\(c) If the charge remains the same and the separation _X_ is cut in half, how must the weight have changed?

    // FIG 27-29: 线条图（方框内：顶部斜线阴影悬点，两根摆线均标 $l$，左线吊球 A（标 $F_e$ 水平向左箭头、$m g$ 竖直向下箭头），A、B 间水平虚线标 X，右线竖直吊球 B），印刷页 p.503 左栏上部；原书图题全文：27-29 For Problem 6.
    #fig("27-29", fig-27-29())[For Problem 6.]
    // 图来源：CeTZ 重绘（依扫描页）
  + The graph in Fig. 27-30 shows the electric force of repulsion on a tiny charged conducting sphere as a function of its separation from a large conducting sphere. The large sphere has a radius of 1 cm, and has 10 times the charge of the small sphere. \
    #h(1em)\(a) How is the force changing as the separation changes from 5 cm to 3 cm? \
    #h(1em)\(b) Explain the behavior of the force between separations 2 cm and 1 cm.

    // FIG 27-30: 坐标图（方框网格：y 轴标 Force of repulsion in $10^(-7)$ newtons，刻度 0、2.0、4.0；x 轴刻度 0–5、无印刷轴标签（本扫描本有铅笔手写 "distance from large sphere in cm"，非印刷内容，未录）；曲线在 x≈1.15 处自图底陡升至峰（x≈1.4、y≈3.7）后单调缓降），印刷页 p.503 左栏下部；原书图题全文：27-30 For Problem 7.
    #fig("27-30", fig-27-30())[For Problem 7.]
    // 图来源：CeTZ 重绘（依扫描页）
  + #short-problem("27-3")[What would happen to the force on the movable charge in Fig. 27-5 if charge 3 changed to the opposite sign? (Section 3.)]

  + #short-problem("27-3")[Match the fields shown in Fig. 27-8 with the grass-seed patterns of Fig. 27-9. (Section 3.)]

  + #short-problem("27-3")[Can electric field lines cross one another? (Section 3.)]

  + #short-problem("27-3")[If a charged particle is free to move, will it travel along an electric field line? (Section 3.)]

  + If you continue the experiment shown in Fig. 27-18, what sphere velocities will you expect to get in the situations in Fig. 27-31?

    // FIG 27-31: 线条图（方框内三行 (a)(b)(c)：(a) 两块水平粗横板上标 −、下板标 +，板间一点，下接一个电池标 −、+；(b) 上板标 − −、下板标 + +，板间一点，下接两个串联电池；(c) 上板标 + + +、下板标 − − −，板间一点，下接三个串联电池标 −、+），印刷页 p.503 右栏下部；原书图题全文：27-31 For Problem 12.
    #fig("27-31", fig-27-31())[For Problem 12.]
    // 图来源：CeTZ 重绘（依扫描页）
// p.504（习题 13–24 在原书 p.504）
  + Suppose we measure the speed of the plastic spheres between the plates of a micro-microbalance and find it is three halves of their speed under gravity alone. The weight of a sphere is $2.8 times 10^(-14)$ newton. \
    #h(1em)\(a) What is the electrical force on them if they are moving upward? \
    #h(1em)\(b) If they are moving downward?

  + There is a relationship between the charge on two parallel plates and the force they exert on a charged object between them. There is also a relationship between the number of batteries connected and the force on a charged object between the plates. What is the relationship between the number of batteries and the amount of charge the batteries put on the plates?

  + How would increasing the size of the plastic spheres used in a Millikan experiment affect their terminal velocity?

  + #short-problem("27-6")[If the force on each elementary charge in a Millikan experiment was $1.4 times 10^(-14)$ newton, what would it be if we increased the distance between the plates by a factor of 10? (Section 6.)]

  + Refer to Fig. 27-22(b). \
    #h(1em)\(a) Without moving the plates, how can we increase the force on the elementary charge between the plates which are a distance $2 d$ apart so that it will equal the force on the plates which are a distance _d_ apart? \
    #h(1em)\(b) The plates which are a distance _d_ apart are insulated so that when they are disconnected from their battery the number of charges on the plates remains constant. When the plates are disconnected and then separated to a distance $3 d$, it is found that the force on the elementary charge has not changed. If they are reconnected to batteries, how many batteries would have to be connected in series with these plates so that force will not change?

  + Only one of several identical metal spheres is charged. The charged sphere _A_ experiences a force $F = 1.0 times 10^(-4)$ newton when placed midway between certain charged parallel plates. \
    #h(1em)\(a) Sphere _A_ is then touched to one of the uncharged spheres (_B_). What force does _A_ now experience when placed between the same plates? \
    #h(1em)\(b) _A_ is touched to another of the uncharged spheres (_C_). What force does _A_ now experience? \
    #h(1em)\(c) What force is exerted on sphere _B_ when it is between the plates? On sphere _C_?

  + Two large metal plates are separated by 0.10 m. They are connected to the terminals of a battery. A small charged ball halfway between them experiences an electric force of $3 times 10^(-4)$ newton. The plates are now moved apart until the separation is 0.15 m. The same battery is connected to them. \
    #h(1em)\(a) What force now acts on the ball? \
    #h(1em)\(b) If we add two more identical batteries in series at the new separation, what is the force on the ball?

  + #short-problem("27-7")[What will be the force of repulsion between two small spheres 1.0 meter apart if each has an excess of $10^6$ elementary charges? (Section 7.)]

  + A plastic sphere of mass $3.06 times 10^(-15)$ kg is in an electric force field which exerts an upward force of $1.00 times 10^(-14)$ newton on each positive electric particle. The electric force exerted on the sphere is sufficient to balance the force of gravity on it. \
    #h(1em)\(a) What is the excess of electric particles on the sphere? \
    Suppose that each molecule has a mass of $3.00 times 10^(-26)$ kg. \
    #h(1em)\(b) How many molecules are there in the sphere? \
    #h(1em)\(c) What fraction of the molecules in the sphere have lost or gained an elementary charge?

  + A sphere of mass $4.5 times 10^(-3)$ kg is hanging on a string 2.0 meters long between two oppositely charged parallel plates as shown in Fig. 27-32. At equilibrium the ball has been pulled 2.0 cm from its original position. \
    #h(1em)\(a) What is the magnitude of the electric force on the sphere? \
    The electric force on each elementary charge between the plates is $3.0 times 10^(-14)$ newton. \
    #h(1em)\(b) What is the excess of electric particles on the ball?

    // FIG 27-32: 线条图（方框内：顶部悬点吊细长摆线，线底小球位于两块竖直平行板之间；总摆长标 2.0 meters（自悬点至球心双箭头），两板间距标 2.0 cm），印刷页 p.505 左栏上部；原书图题全文：27-32 For Problem 22.
    #fig("27-32", fig-27-32())[For Problem 22.]
    // 图来源：CeTZ 重绘（依扫描页）
  + In an experiment two small conducting spheres (120 milligrams each) were suspended on two fine insulating fibers 82 cm long. When equal charges were placed on the two spheres, they separated and came to rest with a distance of 10 cm between centers. What was the number of elementary charges on each sphere?

  + A thin layer of radioactive material emitting beta particles is painted on a small conducting sphere. The sphere is then hung on an insulating thread in an evacuated chamber (Fig. 27-33). \
    After 50 days we measure the charge on the sphere and find it to be $4.32 times 10^(10)$ positive elementary charges. (The sphere has been kept in an evacuated chamber, so very few charges have leaked off.) In a separate experiment with a Geiger counter we find beta particles shooting out at the average rate of $1.00 times 10^4$ per second. \
    #h(1em)\(a) What is the charge of one beta particle? \
    #h(1em)\(b) What do you think beta particles may be?

    // FIG 27-33: 线条图（方框内：圆柱形容器（透视，柱壁画竖直细线），内挂细线吊点画阴影小球；标注 evacuated chamber（箭头指容器）、radioactive source（箭头指球）、small sphere（箭头指球）），印刷页 p.505 左栏下部；原书图题全文：27-33 For Problem 24.
    #fig("27-33", fig-27-33())[For Problem 24.]
    // 图来源：CeTZ 重绘（依扫描页）
]

// p.505（FURTHER READING 在原书 p.505 右栏；习题图 27-32、27-33 亦在 p.505 左栏，已随题 22、24 放置）
=== FURTHER READING

These suggestions are not exhaustive but are limited to works that have been found especially useful and at the same time generally available.

BORN, MAX, _The Restless Universe_. Dover, Second Revised Edition, 1957. A complete and understandable picture of the mass, charge, and energy relationships of the electron. (Chapter II)

MAGIE, WILLIAM FRANCIS, _A Source Book in Physics_. McGraw-Hill, 1935. Extracts from Coulomb's work in 1785. (Pages 408–420)

MILLIKAN, R. A., _The Electron_. University of Chicago Press. 1924; Phoenix Books, reissue, 1964.
