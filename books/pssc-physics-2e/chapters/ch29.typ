= Electric Circuits
#import "/common/series.typ": *

// 本章脚注原书用 * 编号（同 ch27 的处理）。
#set footnote(numbering: "*")

// p.528
== Conductors, Batteries, and Potential Difference

In this section we shall make several applications of the idea of electric field and especially of electric potential difference. In particular we shall consider the fields and potentials of electrical conductors both when they are isolated and when they are connected to batteries.

In charging a conductor, electric charges move; but as we learned in Section 27-3, after charges have rearranged themselves (in response to electric forces exerted by the charged bodies in the neighborhood), all the electric field lines meet the surface of the conductor at right angles. Otherwise charge would move along the surface until the component of electric field in that direction is eliminated. Also there is no electric field inside the conductor, for if there were, charges would be moved by it until the field inside was canceled. What, therefore, is the potential difference between two points either on the surface or inside of a charged conductor? Since there is no electric field either along the surface or through the inside of the body, the force on an elementary charge is zero all along any path passing from one point to the other through the conductor. An elementary charge can therefore be moved without any expenditure of energy. The conductor is all at the same electric potential; there is no potential difference between any of its points. A body which is at a single potential (or a surface all at the same potential) is called an equipotential. In the vocabulary of potential difference we can, therefore, say that any conductor in which charges do not move is an equipotential body.

We have considered what happens when a battery drives charges around an electrical circuit. Now let us consider what happens when the circuit is open. For example, suppose we connect conductors to each battery terminal as shown in Fig. 29-1. Then the battery will move charges, concentrating negative charge on the conductor connected to the negative terminal and positive charge on the conductor connected to the positive terminal. The charges will move as long as the energy required to carry one positive elementary charge from the negative to the positive conductor is less than the energy supplied to each elementary charge by the battery.

// p.529
// FIG 29-1: 照片（电池与两个导体的实验装置：带柄金属杯接电池一端，平行金属板接另一端，导线连到电池两极），印刷页 p.529 左栏上部；原书图题全文：29-1 A battery connected to two conductors.
#todofig("29-1")[A battery connected to two conductors.]

As the charge concentrations are increased, however, any positive charge moved between them is attracted to the negative conductor and repelled from the positive conductor with increasingly greater force. Consequently, as the battery charges the conductors, the energy required to move an elementary positive charge rises. And if the charging process went on indefinitely, the energy required to move a single elementary charge between the conductors would eventually exceed the energy the battery can supply to each elementary charge. Hence, the charges stop moving, and the charge distribution stops changing, when just enough charge has been transferred so that the energy _required_ to move an elementary charge is equal to one elementary charge times the EMF of the battery.

The energy per elementary charge required to move a positive elementary charge from the negative conductor to the positive conductor is exactly what we mean by the electric potential difference (or potential drop) from the positive to the negative conductor. When the conductors are charged up, the potential difference between them is the same no matter what points we select on the conductors, for we already know that each conductor is then an equipotential body. Also, when the conductors are connected to the battery, they are always charged to the same potential difference, equal to the EMF of the battery, no matter how large the conductors are or where they are located. We can measure this potential difference with an instrument called an electrometer [Fig. 29-2 (a)], which will be explained in the next section. We can hang as many conductors from the terminals of the battery as we wish without influencing this result. Even connecting another battery as in Fig. 29-2 (b) does not change the potential difference maintained by the first one. In summary, then, when no current is flowing through a battery, we can view/* p.530 */ the battery as a machine for maintaining a definite difference in potential, the potential difference given by its EMF.

// FIG 29-2a: 照片（静电计测两导体间电势差的实验装置：电池、金属杯、平行板、静电计），印刷页 p.529 右栏上部；原书图题全文：29-2a The potential difference between any two conductors connected to a battery, as measured by an electrometer, depends only on the EMF of the battery.
#todofig("29-2a")[The potential difference between any two conductors connected to a battery, as measured by an electrometer, depends only on the EMF of the battery.]

// FIG 29-2b: 照片（同上装置另接一块电池与更多导体后静电计读数不变），印刷页 p.529 右栏中部；原书图题全文：29-2b The electrometer gives the same reading as in (a), even though one of the conductors is connected to another battery and more conductors have been added.
#todofig("29-2b")[The electrometer gives the same reading as in (a), even though one of the conductors is connected to another battery and more conductors have been added.]

A conductor in which charge has stopped flowing is an equipotential body. But what of a conductor such as a wire connected to the terminals of a battery? Charge flows steadily through it, driven by an electric field. To find the complete pattern of the field is a more complicated job than we wish to do here, but we can tell a good bit about the field nevertheless. First, the field lines inside the conductor cannot run into its surface. If they did, charge would flow onto the surface until a canceling field was built up. Indeed, charge concentrations on the surface are built up as soon as the circuit is connected. From then on the field inside the wire points from the positive battery terminal to the negative terminal. No matter how many bends there are in the conductor, inside it the field lines will follow around each curve (Fig. 29-3). This field inside is, therefore, relatively simple compared with the field outside the conductor. The field lines outside can run in any direction from the charges on the surface. Unlike the field inside, the field outside depends on the location of the battery, the shape of the conductor, and the position of the other charged bodies.

// FIG 29-3: 线条图（电池上方一根弯曲成环的导线，两端接电池 +、− 极，导线内有电场），印刷页 p.530 左栏下部；原书图题全文：29-3 When a conducting wire is connected to a battery, there is an electric field inside the wire that points from the positive to the negative battery terminal.
#todofig("29-3")[When a conducting wire is connected to a battery, there is an electric field inside the wire that points from the positive to the negative battery terminal.]

The direction of the electric field inside a conducting wire points parallel to the sides of the wire. The magnitude of $arrow(bold(E))$ must be constant throughout a uniform wire in order to drive the same current through all sections, as we shall see in Section 29-4. Hence, the work done per elementary charge as a positive charge moves from one end to the other of a wire of length $l$ equals the magnitude of the force per elementary charge times the distance moved, or $E l$. Since the battery supplies the energy which is given to the charge, the work done per elementary charge must equal the energy supplied per elementary charge by the battery, or $cal(E)$. That is:

$ cal(E) = E l. $

For a given battery connected to the ends of the wire, $cal(E)$ is constant, so the magnitude of the electric field inside the wire depends on the length of the wire.

If the wire is not uniform, the magnitude of $arrow(bold(E))$ varies from point to point. But if we plot $E$ against the distance along the wire from the positive battery terminal, the area under the curve between the end points of the wire is equal to the energy supplied per elementary charge to a positive charge moving the entire distance; that is, it is equal to the potential difference between the terminals. For instance (Fig. 29-4), if the wire is a good conductor for the length $l_1$ and a poor conductor for the length $l_2$ charge will accumulate at the junction between the two conductors until the field $E_2$ in $l_2$ is sufficiently stronger and the field $E_1$ in $l_1$ is sufficiently weaker so that the same current flows in each. The sum, $E_1 l_1 + E_2 l_2$, is then the potential difference between the positive and negative battery terminals. This is the total energy per elementary charge supplied to charges passing through the wire between the terminals and it is determined by $cal(E)$, the EMF of the battery. If it were less than $cal(E)$, the battery would quickly increase it by forcing more positive charge onto the positive terminal and more negative charge onto the negative terminal; if it were more than $cal(E)$, the battery would be pre/* p.531 */vented from separating charge until the terminals discharged and the energy per elementary charge required to force charges onto them again became $cal(E)$.

// FIG 29-4: 坐标图（纵轴 Magnitude of electric field in wire，横轴 Distance along wire；低台阶 E_1 段 l_1 与高台阶 E_2 段 l_2 的阶梯曲线，虚线框出面积），印刷页 p.531 左栏上部；原书图题全文：29-4 A graph of the magnitude E of the electric field in a wire vs. the distance l along the wire. Here the wire is a good conductor for one part of its length and a poor conductor for the other. The area El under each part of the curve gives the energy transferred per elementary charge in this length. The total area gives the potential difference between the two ends of the wire.
#todofig("29-4")[A graph of the magnitude $E$ of the electric field in a wire vs. the distance $l$ along the wire. Here the wire is a good conductor for one part of its length and a poor conductor for the other. The area $E l$ under each part of the curve gives the energy transferred per elementary charge in this length. The total area gives the potential difference between the two ends of the wire.]

We have just seen that the EMF of the battery equals the total potential difference, $E_1 l_1 + E_2 l_2$, between the positive and negative battery terminal. That is,

$ cal(E) = E_1 l_1 + E_2 l_2. $

This potential difference appears on the right-hand side of the equation in two parts: $E_1 l_1$ is the potential difference across the good conductor of length $l_1$, and $E_2 l_2$ is the potential difference across the poor conductor of length $l_2$. In fact as we go along the conductor from the positive battery terminal to the negative terminal, the potential difference measured from the positive terminal to any point on the wires changes continuously. From one end to the other of any little length of wire $Delta l$ the potential changes by the amount $Delta V = E Delta l$ where $E$ is the magnitude of the electric field in this piece of wire. For every elementary charge passing through the piece of wire of length $Delta l$ the energy $(Delta V)(1 "elem. ch.")$ is transferred from electrical potential energy to energy of the moving charge. Then as the charge makes collisions with the atoms of the wire, the energy goes into thermal energy heating that section of wire. We shall be able to check up on these statements experimentally as soon as we have discussed measurement of potential difference. (See Section 29-2.) We then find that our conclusions describe the experimental facts.

Since the energy transferred to one elementary charge as it moves between two points whose potential difference is $Delta V$ is equal to $(Delta V)(1 "elem. ch.")$, it may seem that the energy transferred to any charge $q$ is $(Delta V) q$. Often this conclusion is correct. But it depends on the assumption that the neighboring charges which produce the electric field stay in the same positions and thus exert the same forces that they do when we move only a single elementary charge. Remember that in the last chapter we specified that if the charges producing the field were nailed down, the energy would indeed be $(Delta V) q$. However, if these charges are on a conducting body, it is impossible to nail them down; they will move under the influence of the Coulomb forces exerted on them by $q$. Even a single elementary charge will induce a redistribution of charges when it moves from one place to another in the neighborhood of a conducting body. In fact, when a charged body is brought near an _uncharged_ conductor, a redistribution of charges takes place and the charged body experiences an attractive force [Fig. 29-5 (a)]. On the other hand, if the conductor has a great enough excess of charges, the change in the electric field due to induced charges will be negligible [Fig. 29-5 (b)]. In that case, we can use the potential due to the charges on the conductor, neglecting the redistribution of charges, to give the change in potential energy as $(Delta V) q$.

The potential $V$ at a point is really the potential difference between that point and infinity, since we have chosen the potential at infinity to be zero. From now on we shall use the symbol $V$ alone, rather than $Delta V$, to represent the potential difference between any two points, whether or not one of them is at infinity.

In addition to the case in which induced charges are negligible, we have been dealing with another kind of example in which $q V$ yields correct results. When a particular difference of potential $V$ is maintained between conductors/* p.532 */ by a battery or by some other source of EMF, the motion of the charge $q$ from one place to another is accompanied by just such a redistribution of other charges that the potential difference is maintained. In this case the source of EMF supplies any needed energy or absorbs any excess energy. The energy transfer is correctly given by $q V$ because the potential is not allowed to vary.

// FIG 29-5a: 半色调印刷示意图（带电小球靠近不带电大圆导体，大导体内感应出 -、+ 电荷分布），印刷页 p.532 左栏中部；原书图题全文：29-5a If we bring a charged body near an uncharged conductor, it induces a distribution of charge. These induced charges exert a force on the charged body, showing that there is an electric field from the induced charges.
#todofig("29-5a")[If we bring a charged body near an uncharged conductor, it induces a distribution of charge. These induced charges exert a force on the charged body, showing that there is an electric field from the induced charges.]

// FIG 29-5b: 半色调印刷示意图（带电小球靠近带大量 + 电荷的大圆导体，感应电荷分布不明显），印刷页 p.532 左栏下部；原书图题全文：29-5b A charged body is brought near a conductor with a large excess of charges. As long as the two bodies are not too close, the induced charges will not noticeably change the original electric field of the conductor.
#todofig("29-5b")[A charged body is brought near a conductor with a large excess of charges. As long as the two bodies are not too close, the induced charges will not noticeably change the original electric field of the conductor.]

Let us end this section by applying the ideas we have discussed to the motion of a positive ion which moves through space from a positive to a negative conductor. As the ion moves away from the positive conductor, the positive charge is gradually replaced behind it. As it approaches the negative conductor, negative canceling charge gradually concentrates directly in front of it. If the two conductors are connected through a battery, positive charge is gradually transported through the battery from the negative plate to the positive plate. Thus at the end of the process the canceling negative charge has been supplied to the negative conductor, and a replacement positive charge has been given to the positive conductor. Also, as the charge is transported through the battery, the battery supplies an amount of energy equal to that which goes into the kinetic energy of the positive charge moving between the conductors. When this whole process is finished, the situation on the conductors is the same as it was at the beginning. Only the chemical energy of the battery and the thermal energy of the conductors change. The next charge that goes across between the conductors will get exactly the same energy as the first one, and if charges whose total charge is $q$ go across, they will receive the energy $q V$.

On the other hand, if there is no battery, the positively charged conductor permanently loses the charge of the ion, and the negative conductor has one of its negative charges permanently canceled. The potential difference between the positive and the negative conductor drops because of the reduction in charge. The next charge to cross between the conductors will, therefore, be given somewhat less energy, and each successive charge crossing will get a progressively smaller amount. Consequently, the total charge $q$ crossing receives less than the energy $q V$, where $V$ is the original potential difference.

As an extreme example, we consider two oppositely charged metal plates. As elementary charges pass between them, the plates discharging, the potential $V$ also goes to zero, staying proportional to the charges on the plates. Consequently, although the first charge receives/* p.533 */ the energy $(1 "elem. ch.") V$ where $V$ is the potential difference between the fully charged plates, successive charges receive smaller and smaller amounts of energy until the last charge receives no energy at all. The average amount of energy received per elementary charge is just half the original potential difference. Thus the total energy received by a total charge $q$ passing from one plate to the other is $1\/2 q V$. You can see that this must be true by looking at Fig. 29-6 where we have plotted the energy transferred per elementary charge vs. the charge then on the plates. When all the elementary charges have been transferred, the total energy transfer is given by the area shaded under the curve. Because it is a triangle, that area is $1\/2 q V$. It represents the energy stored originally when the charges were concentrated on the plates. In other words $1\/2 q V$ is the electric potential energy of all the charges in their positions on the two plates. Clearly this total electric potential energy is to be distinguished from the electric potential difference $V$ and from the energy $q V$ that would be given to a total charge $q$ passing between the plates if the potential were maintained by a battery.

// FIG 29-6: 坐标图（纵轴 Energy trans/elem ch，横轴 Charge on plates；自原点至 (q, V) 的斜直线，线下三角形区域画阴影，顶部虚线标 V），印刷页 p.533 右栏上部；原书图题全文：29-6 As charge is transferred from one charged metal plate to another oppositely charged plate, the potential difference between the plates decreases as the net charge on each plate decreases. The potential difference for any given amount of charge on the plates tells how much energy per elementary charge is given to a charge crossing from one plate to the other. When all the charges have been transferred, the total energy they have received is given by the shaded area under the curve.
#todofig("29-6")[As charge is transferred from one charged metal plate to another oppositely charged plate, the potential difference between the plates decreases as the net charge on each plate decreases. The potential difference for any given amount of charge on the plates tells how much energy per elementary charge is given to a charge crossing from one plate to the other. When all the charges have been transferred, the total energy they have received is given by the shaded area under the curve.]

== Measurement of Potential Difference

We can use a shielded electrometer to measure potential differences (Fig. 29-2). An electrometer gives a particular reading when the forces on the stem have a particular value; and these forces are determined by the charge on the stem and the induced charge on the inside of the shield. For a particular charge on the stem there is a definite electric field in between the stem and the inside of the shield, and the electric potential difference has a particular value. The reading of the electrometer corresponds to this value of electrical potential difference. Conversely, whenever the electrical potential difference between stem and shield has the same value, the fields and charges inside the electrometer must be the same, and the electrometer will give the same reading.

We can measure potential difference with an electrometer. Often, however, it is more convenient to measure potential difference by using a current meter and a high-resistance wire in series (Fig. 29-7). When we apply various differences of potential $V$ across the ends of this circuit, the electric fields driving charges through the circuit are proportional to the differences in potential. For example, if the difference of potential is maintained by concentrations of charge on conductors at the two ends of the circuit, the fields and the potential difference are proportional to those charge concentrations. Consequently we see that a higher/* p.534 */ potential means larger forces on the charges which are free to move through the high-resistance wire and the current meter. These larger forces lead to bigger currents through the circuit; and the current that we read is a measure of the potential difference. With ordinary resistance wires, as we shall see in Section 29-4, the current is actually proportional to the potential difference, but in any case we can calibrate the current meter with its high-resistance wire against known potential differences maintained by batteries. Once we have calibrated the current meter with its high resistance, it becomes a potential-difference meter. Such meters are usually known as voltmeters.

// FIG 29-7: 线条电路图（high resistance 的电阻与 current meter 的圆圈串联，两端各画向下箭头，下方标 potential difference），印刷页 p.533 右栏中部；原书图题全文：29-7 A voltmeter to measure potential differences is made by connecting a high resistance and a current meter in series. Often the high resistance is included inside the case containing the meter.
#todofig("29-7")[A voltmeter to measure potential differences is made by connecting a high resistance and a current meter in series. Often the high resistance is included inside the case containing the meter.]

Voltmeters are convenient to use as long as the resistance in them is so high that the current through the voltmeter is small compared to any other currents we would like to maintain in the circuit, or as long as we can make a potential-difference measurement in a time so short that the current does not appreciably change any charge concentrations that we wish to maintain. When these conditions are not met, you must use more complicated circuits, for instance the circuits known as potentiometers which you can explore in the laboratory.

== A Further Check on Potential Difference and Energy

A battery maintains a constant potential difference. In the absence of currents any point on a good conductor is at the same electrical potential. Consequently by maintaining a fixed potential difference between any two conductors with a battery, we can accelerate charged bodies to predetermined kinetic energies in the electric field between the two conductors. The conductors need not be large parallel plates.

We can allow some current in the conductors without losing our knowledge of the potential difference between them. Because charges move freely in the conductor practically no energy is required to move a charge from one point to another, and the conductor may be approximately at a single potential even though the charges are forced to move. (We shall make these considerations more quantitative in Section 29-5.)

We can apply these ideas to get a check on our knowledge of potential difference and energy. For example, we can compute the energy of the electrons emitted by the electron gun described in Chapter 26. This gun consists of a hot filament which boils out electrons with negligible speeds, and a plate which is maintained at a constant difference of potential with respect to the filament. The electrons are accelerated between the filament and the plate. Then they pass through a hole in the plate with a kinetic energy proportional to the potential difference. A thousand-volt potential difference between filament and plate will give each electron a kinetic energy of $1000 times 1.6 times 10^(-19)$ joule, because the charge of each electron is one elementary charge. The electric field in the region between the filament and the plate is something we need not know in detail. Actually, it is very large near the filament and small near the plate. But the energy given per elementary charge as the particles pass from one to the other depends only on the difference of potential.

We can check up experimentally on this fact by running the electrons from the electron gun into a uniform retarding electric field between parallel plates where we know the retarding/* p.535 */ force (Fig. 29-8). The electrons will go across the space between the parallel plates as long as the retarding potential difference between the parallel plates is smaller than the accelerating potential difference between the filament and plate of the electron gun. They stop reaching the far end of the system and the current through the meter stops as soon as the retarding potential difference exceeds the accelerating potential difference. This experiment shows that it is the potential difference imposed by the batteries which determines the energy; the shape of the conductors is irrelevant.

// FIG 29-8: 装置照片＋示意图（电子枪实验：source of electrons 标注指向弯形灯丝，右侧平行板，箭头标 ammeter，下方电池与电阻），印刷页 p.534 右栏上部；原书图题全文：29-8 An experiment to show that the energy gained by charged particles depends only on the potential difference through which they move and not on the shape of the charged plates. The current through the ammeter stops whenever the potential difference measured across the plates becomes greater than the potential difference across the gun.
#todofig("29-8")[An experiment to show that the energy gained by charged particles depends only on the potential difference through which they move and not on the shape of the charged plates. The current through the ammeter stops whenever the potential difference measured across the plates becomes greater than the potential difference across the gun.]

== Current versus Potential Difference

How do the currents in ionized gases, the currents of electrons boiled out of metals, and the currents in metals depend on potential differences maintained across these circuit elements? This is the question we shall now examine.

_A. Ionized Gases._ We shall begin with the case of ionized gases. The experimental arrangement is shown in Fig. 29-9. Two parallel metal plates are connected to a variable voltage supply, and a sensitive current meter is inserted in one of the connecting wires. The plates are at a distance of several centimeters, and the space between is filled with the gas under investigation. When ionizing radiation (X rays or rays from a radioactive source) passes through the gas, the meter shows a current.

// FIG 29-9: 照片（电离气体实验装置：带灯丝的玻璃放电管、管内平行板、串接 A 电流表、电阻与电池组成的可变电压电源），印刷页 p.535 左栏下部；原书图题全文：29-9 Apparatus to investigate electric currents in ionized gases.
#todofig("29-9")[Apparatus to investigate electric currents in ionized gases.]

Figure 29-10(a) shows how the current depends on the potential difference between the metal plates in one typical experiment. The gas is argon at atmospheric pressure and the radiation comes from a sample of radium. As the potential difference is increased, the current increases rapidly at first, then more slowly, and eventually reaches a certain limiting value called the saturation current.

// FIG 29-10a: 坐标图（纵轴 Current，横轴 Potential difference in volts，刻度 100、200、300；电流先陡升后趋平的曲线），印刷页 p.535 右栏上部；原书图题全文：29-10a Current vs. potential difference for argon gas at low voltages.
#todofig("29-10a")[Current vs. potential difference for argon gas at low voltages.]

The saturation current is reached when all the ions formed are swept out of the gas by the electric field and collect on the appropriate plates. For singly charged ions, such as those produced in argon, the ionization current (in elementary charges per second) equals the number of positive ions per second reaching the negative electrode (and this is the same as the number of negative ions—in this case electrons—reaching the positive electrode). Therefore the saturation current measures the total number of pairs of ions produced every second in the gas between the plates.

Why is the current less when there is a small difference of potential between the plates? The field moving the ions toward the plates is then weaker, and the ions move toward the plates more slowly. As they gradually get pushed toward the plates, they move in all directions because of their random thermal motions, and/* p.536 */ sometimes a positive and a negative ion will collide. Occasionally they will even recombine to form a neutral atom. When the systematic motion of the ions toward the plates is very slow, many positive and negative ions recombine instead of reaching the plates.

If we increase the potential difference between the plates far beyond the value necessary to establish saturation, we find that the current eventually begins to increase again. Then with a little more voltage it rises to very large values [Fig. 29-10 (b)]. At these potential differences, the gas between the plates glows and there are often crackling noises. Just what we observe at this stage varies greatly with the pressure, the nature of the gas, and the distance between the electrodes. At low pressures the current and the glow are more or less constant. At atmospheric pressure, on the other hand, we have a series of sparks.

// FIG 29-10b: 坐标图（纵轴 current，横轴 Potential difference in volts，标 10,000；饱和平台后末端再陡升的曲线），印刷页 p.536 左栏上部；原书图题全文：29-10b Current-potential difference curve for argon up to a high voltage.
#todofig("29-10b")[Current-potential difference curve for argon up to a high voltage.]

These _gas discharges_ are quite complex; but we can understand their fundamental cause. The electric field accelerates the positive and negative ions of an ionized gas in opposite directions. Each ion picks up energy until it collides with a gas molecule. On the average, in these collisions, the ions then lose the extra kinetic energy they have acquired since the previous collision; and this energy is transferred to thermal energy of the gas. So the gas warms up.

The situation, however, becomes different when the electric field is very strong. Then in the short time between collisions, some of the ions acquire sufficient kinetic energy to break up the gas molecules against which they collide. The new fragments are themselves ions which are accelerated by the electric field. They too become capable of disrupting the gas molecules which they encounter along their path. So an avalanche of more and more ions is produced. The gas suddenly acquires an enormous electrical conductivity, and a sudden discharge occurs. Geiger counters detect charged particles by using such an avalanche to turn the slight ionization along the track of a particle into an appreciable electric pulse.

_B. Thermionic Emission._ A somewhat similar relation between current and potential difference occurs for the electrons boiled out by a heated piece of metal (Fig. 29-11). When the potential difference between the heated filament and the surrounding collecting plate is big, we find a saturation current. Raising the potential difference does not change the number of electrons that cross from filament to plate, because all the electrons boiled out of the filament per second at a given temperature are already being pulled over to the plate. When the potential difference is low enough, however, the current drops beneath the saturation value. Apparently the electrons emitted from the filament do not move away sufficiently fast, and while they are in the neighborhood of the filament they push back electrons which would otherwise boil out. Detailed calculations actually show that this "space charge" limitation accounts for the current-voltage curves observed.

If the potential difference between filament and plate is reduced to zero, we observe something else of interest. A small current still passes. Even when the plate is made slightly negative with respect to the filament, a few electrons continue to get across. Apparently some electrons are boiled out of the filament with sufficient kinetic energy to go across despite a slight retarding potential difference. Careful measurements show that the potential difference necessary to stop the current is about two-tenths of a volt.#footnote[To make these measurements it is necessary for all the hot metal to be at the same potential. Otherwise the potential differences from one place to another in the metal may be as large as the potential difference we wish to measure. We therefore use a separate heater instead of having a large electric current flowing in the hot metal.] This corresponds to the ther/* p.537 */mal energy of a particle at the temperature of the filament.

// FIG 29-11: 坐标图（纵轴 Current in units of 10^(-3) amperes，刻度 0、.4、.8、1.2、1.6；横轴 Potential difference in volts，刻度 0、20、60、100、140；三条曲线分别标 2100°K、2035°K、1925°K），印刷页 p.537 左栏上部；原书图题全文：29-11 Current vs. potential difference curves for electrons boiled out of a heated wire at different filament temperatures in a diode.
#todofig("29-11")[Current vs. potential difference curves for electrons boiled out of a heated wire at different filament temperatures in a diode.]

_C. Electrons in Metals._ As a last example of the relation between current and voltage, we shall take a metal conductor. Then the relation between potential difference and current is a particularly simple one: the two quantities are proportional to each other. That is,

$ V = R I. $

The law expressed by this equation is called Ohm's law, and the proportionality constant $R$ is called the electric resistance of the conductor. If $V$ is measured in volts and $I$ in amperes, $R$ is measured in a unit called an ohm.

Ohm's law says that the current in a metal wire is proportional to the potential difference between one end and the other. Because the electric field in a given piece of metal is proportional to the potential difference imposed on its ends, we can just as well say that the current is proportional to the electric field. We can understand this law by returning for a moment to the model of the conductivity of metals, in which we picture electrons running freely around inside the metal like the molecules of a gas (Section 26-12). Because the electrons are so light, at normal temperatures they have tremendous speeds—about $10^5$ meters per second. They rush around inside the metal, colliding with the positive metal ions with great frequency. The average time between collisions of a single electron with one or another of the metal ions is extremely short, only about $3 times 10^(-15)$ second. It is determined by the distance between metal ions and the _thermal speed_ of the electrons. Furthermore, at each collision the electron bounces off in a new direction. So a single electron runs in all directions in its random thermal dance.

Now we add the electric field to our picture. In the short time between collisions, it accelerates the electrons along the wire. The small extra velocity which the electrons acquire along the wire is just proportional to the strength of the field and to the time between collisions. Because of the random changes in direction at each collision, or at worst after every few collisions, the extra velocity along the wire is wiped out and has to be reestablished by the action of the field. Our complete picture then looks like this: the electrons rush around in all directions at huge speeds, but superposed on top of these random motions is a small systematic velocity along the wire. This systematic velocity is proportional to the strength of the field and to the time between collisions. With a potential difference of a few volts across a meter of wire, the systematic velocity is about a centimeter a second. It is this systematic velocity that results in a current. The bigger the systematic velocity the bigger the current; so the current is proportional to the electric field. Our model therefore predicts the experimental result embodied in Ohm's law.

The model also makes another prediction about the electrical resistance. It should increase with increasing temperature. As the temperature goes up, so does the speed of the electrons. Therefore the time between collisions diminishes; and the same field yields less current. This conclusion agrees with the experimental observation that the resistance usually does become greater. This agreement is not perfect, however; detailed experiments show that the resistance usually increases in direct proportion to the temperature, while the model predicts that the resistance should be proportional to only its square root. The discrepancy is explained by two facts. In the first place, because of its high density, we should not expect the electron gas to behave like an ideal gas. The electrons are so close together that the forces between them always influence their motion. Secondly, when a gas of identical particles is dense, quantum effects, which we shall/* p.538 */ study later in this book, become important. When these effects are included, the improved model is in accurate correspondence with the experimental facts. Our model remains useful as one of the essential steps to a more complete description.

== An Overall View of a Circuit

When a battery lights a flashlight bulb, runs an electric motor, or maintains the current in an electrolytic cell, the battery delivers energy to the external circuit (the bulb, the motor, or the electrolytic cell). There this energy is transformed into heat, or into mechanical energy. If the circuit contains a radio tube with a heated filament, the electrons gain a large amount of kinetic energy as they cross the vacuum from the filament and crash into the plate. In a tube designed so that the electrons hit a small region of the plate, they may make it white hot. In a metal wire the energy supplied by the battery also goes initially into kinetic energy of motion of the electrons. Then as the electrons collide with the atoms of the wire this kinetic energy is transformed into the energy of random motion of the atoms. Because the collisions take place frequently, the electrons never acquire much kinetic energy. The energy fed in becomes heat almost at once. If the circuit contains a motor, most of the energy may be used to raise weights, though some of the energy always comes out as heat.

Let us think of the circuit sketched in Fig. 29-12. Each electron passing from filament to plate acquires a kinetic energy proportional to the potential difference maintained between them by the battery. Each electron that goes across takes one negative charge from the filament and cancels one positive charge at the plate. If you disconnected the battery by opening the switch, the current would soon stop. With the battery connected, when one electron moves across, another one is forced along the wire from the negative battery terminal, taking the place of the one that has left. A current equal to the current from filament to plate is thus flowing through the wire. A small electric field in the wire forces the electrons to move. So when the current flows, the different parts of the conducting wire are not exactly at the same potential. If the wire is long and thin enough, and if the current is sufficiently great, the potential difference from one end to the other will be big enough for us to measure.

// FIG 29-12: 线条图（灰底：圆形二极管管内画灯丝与板极，管内画虚线电子束并标 +，两条螺旋导线自管子两极引到下方电池，电池两极标 −、+），印刷页 p.538 右栏下部；原书图题全文：29-12 A large potential difference moves electrons from filament to plate in a diode.  Smaller potential differences move the electrons in the wires.
#todofig("29-12")[A large potential difference moves electrons from filament to plate in a diode. Smaller potential differences move the electrons in the wires.]

The potential difference between the battery terminals—the energy per elementary charge supplied by the battery—is split up into potential differences across the various elements of the circuit. A small potential difference drives the electrons from the negative battery terminal to the filament. It accounts for the energy given to each electron and then dissipated in heat as the electron moves through the wire. A large potential difference accelerates the electrons from the filament to the plate and accounts for the kinetic energy with which they crash into the plate. Finally, another small potential difference drives the electrons through the wire back to the positive battery terminal. The sum of these potential differences is the energy per elementary charge moved through the battery. All this energy is dissipated, heating the wires or heating the plate. All this energy is supplied by the battery.

How the potential difference imposed by the battery is divided between the various elements of a circuit and how large the current is for a given potential difference depends on the physical nature of the circuit elements. In Section 29-4 we have examined the relation between the currents that occur and the potential differ/* p.539 */ences for a few circuit elements. We can now apply what we learned there to more complicated circuits containing more than one circuit element.

// FIG 29-13: 坐标图（上下两幅同型坐标图：纵轴 I、横轴 V，无刻度数字；上图曲线旁标 circuit element no. 1（S 形趋于饱和），下图标 circuit element no. 2（近直线），各有一条竖直虚线自曲线上的点落到横轴），印刷页 p.539 左栏上部；原书图题全文：29-13 I-V curves for two circuit elements.
#todofig("29-13")[I-V curves for two circuit elements.]

Suppose that we have two circuit elements for which the curves of current vs. potential difference are known, for example, the circuit elements represented by the graphs of Fig. 29-13. If these two elements are connected in parallel as in Fig. 29-14, the potential difference $V$ across their ends from $A$ to $B$ is _automatically_ the same for both elements. The current that comes in at $A$ and goes out at $B$ splits up, and part of it passes through each circuit element. The total current is the sum of the currents through the two elements. It can be found by adding the current $I_1$ that flows through element 1 at the particular value for the potential difference and the current $I_2$ that flows through element 2 at the same value of the potential difference. By adding up the two currents determined from Fig. 29-13 at each value of potential difference, we can make a graph of the total current $I = I_1 + I_2$ passing from $A$ to $B$ versus the potential difference $V$ (Fig. 29-15).

// FIG 29-14: 线条电路图（两个方框分别标 circuit element no. 1 与 circuit element no. 2，并联于左节点 A 与右节点 B 之间，A、B 处画结点圆点并左右引出导线），印刷页 p.539 右栏上部；原书图题全文：29-14 Two circuit elements connected in parallel.
#todofig("29-14")[Two circuit elements connected in parallel.]

// FIG 29-15: 坐标图（纵轴 I、横轴 V，无刻度数字；三条自原点出发的曲线：实线最陡，两条虚线居下，其中一条渐趋饱和），印刷页 p.539 右栏中部；原书图题全文：29-15 I-V curve for the equivalent circuit element made by placing the circuit elements of Fig. 29-13 in parallel.  It is obtained by adding the currents of the two individual circuit elements when the potential difference has the same value for both.
#todofig("29-15")[I-V curve for the equivalent circuit element made by placing the circuit elements of Fig. 29-13 in parallel. It is obtained by adding the currents of the two individual circuit elements when the potential difference has the same value for both.]

In this way we combine the two elements in parallel into a new single element represented by the new $I$ versus $V$ graph. This procedure can be extended to handle more circuit elements in parallel by adding the individual currents at each potential difference. Thus, we can always replace a group of circuit elements connected in parallel by an equivalent circuit element that acts in the same way as the whole parallel combination.

For any potential difference $V$ across the parallel combination the energy per elementary charge is still given by the potential difference. Consequently, the power used in the parallel combination is $I V$, where $I$ is the total current—the current that flows through the combination viewed as a single element. This power used is/* p.540 */ made up of the power used in each of the individual elements. For example, if there are two elements,

$ I V = I_1 V + I_2 V, $

where $I_1$ and $I_2$ are the currents through the individual elements that we have connected in parallel. In this equation, each of the terms on the right is the power used in a particular individual circuit element, and their sum on the left is the total power consumed by the whole group combined in parallel.

If we connect individual circuit elements in series, the analysis is somewhat different. The same current must flow through each of the individual elements. Let us start by assuming that this current has a particular value. By using the graphs of current vs. potential difference for each individual circuit element, we can read off the corresponding potential differences. Then to find the potential difference from one end of the series circuit to the other, we must add all of these individual potential drops. On Fig. 29-13, we have marked the same current on each of the current vs. potential difference curves and indicated by the dashed lines how to find the corresponding potential drops. When these two elements are in series, the potential drop across the series circuit is given by the sum of the two potential drops we read on the horizontal axes of the individual $I$ versus $V$ graphs. By following this scheme for each possible current, we can establish the relation between the current and the potential difference across the whole series circuit. We can again graph it as a curve of current vs. potential difference (Fig. 29-16). In this way we can turn the series circuit into an equivalent single circuit element represented by this new curve of current vs. potential difference.

Now that we have found the behavior of this equivalent single circuit element, we can find the current that will flow through the series circuit when any specified potential difference is applied across its ends. As always, this potential difference represents the energy used per elementary charge passing through the circuit. Again the power consumed is $I V$, where $V$ is the potential difference from one end to the other of the whole series circuit. In this case, however, $V$ is the sum of the individual poten/* p.541 */tial drops across the individual elements forming the series circuit. If the circuit is made of two elements, that sum is $V = V_1 + V_2$. Consequently,

$ I V = I V_1 + I V_2. $

In this equation the power consumption of each element is represented by a term on the right-hand side; and the total power consumption $I V$ is just the sum of the power used in each individual element.

We have seen how the potential differences and the currents actually come into adjustment in a real circuit. The results fit into our overall view of a circuit. In every case the sum of the potential difference taken in series around the circuit matches up with the EMF's of the batteries or generators supplying the energy per elementary charge. The energy passed out per elementary charge is equal in each circuit element to the difference in potential from one end of the element to the other. The energy thus transferred into other forms such as chemical stored energy, mechanical energy or heat is supplied by the applied EMF; and the conservation of energy shows us that the sum of the potential differences is always equal to that applied EMF.

// FIG 29-16: 坐标图（纵轴 I、横轴 V，无刻度数字；三条自原点出发的曲线：实线最陡，虚线居中，点线最低渐趋平缓），印刷页 p.540 右栏下部；原书图题全文：29-16 I-V curve for the equivalent circuit element when the circuit elements of Fig. 29-13 are connected in series.  It is obtained by adding the potential differences across the two circuit elements when the current has the same value through both.  You can visualize this addition by looking at the picture from the left.  There if you pick a given current, the potential difference needed to produce it in circuit element 1 is given by the distance along the V axis to the dotted curve.  The potential difference needed to produce this current in circuit element 2 is given by the distance along the V axis to the dashed curve.  The sum of these two potentials is the potential difference needed across the two circuit elements in series to produce the same current.
#todofig("29-16")[I-V curve for the equivalent circuit element when the circuit elements of Fig. 29-13 are connected in series. It is obtained by adding the potential differences across the two circuit elements when the current has the same value through both. You can visualize this addition by looking at the picture from the left. There if you pick a given current, the potential difference needed to produce it in circuit element 1 is given by the distance along the $V$ axis to the dotted curve. The potential difference needed to produce this current in circuit element 2 is given by the distance along the $V$ axis to the dashed curve. The sum of these two potentials is the potential difference needed across the two circuit elements in series to produce the same current.]

// p.541 章末栏目：FOR HOME, DESK, AND LAB 从本页开始（习题 1–27 跨 p.541–545；p.542–545 页眉均为 FOR HOME, DESK, AND LAB，章末无独立 Problems 标题，习题全部并入本栏目）。
#sidebar[
  #align(center)[#text(size: 1.15em, weight: "bold")[FOR HOME, DESK, AND LAB]]

  + #short-problem("29-1")[What can you conclude about the field in a current-carrying wire from the fact that the current is always in the direction of the wire? (Section 1.)]

  + #short-problem("29-1")[A uniform high-resistance wire, 10 meters long, is connected to a battery having an EMF of 30 volts as in Fig. 29-3. What is the electric field in this wire? (Section 1.)]

  + #short-problem("29-1")[Assume that a second wire, identical to the first, is connected in parallel with the wire of the previous problem. What changes will occur in the electric field? (Section 1.)]

  + #short-problem("29-1")[If a uniform high-resistance wire, 20 meters long, is connected to a 30-volt battery, what is the potential difference between two points 3 and 15 meters from one end? (Section 1.)]

  + \(a) How would you connect a 90-volt "B" battery and a 1.5-volt flashlight cell to obtain the maximum potential difference? \
    #h(1em)\(b) How big is that potential difference? \
    #h(1em)\(c) Suppose you disconnect the 90-volt battery, turn it end for end, and then reconnect it. What potential difference do you get?

  + \(a) Plot the electric field intensity against position along _AB_ for the cases shown in Fig. 29-17. The circuits in (2) and (3) are the same as in (1), except that in (2) _AC_ consists of two parallel lengths of the same uniform wire and in (3) there are two large parallel plates at _C_ whose separation is $1\/3$ the distance _AB_. The EMF of the battery is the same in every case. \
    #h(1em)\(b) Plot the difference in potential between _B_ and each intermediate point against position along _AB_ for the three cases.

    // FIG 29-17: 线条电路图（整页宽框图，三幅并排小图 (1)(2)(3)：各画矩形导线回路接下方电池（+ − 标极）；(2) 中 A 到 C 之间画双线（两根平行导线）；(3) 中 C 处画两块竖直平行板），印刷页 p.541 页底；原书图题全文：For Problem 6.（原书此图题无图号前缀，正文题 6 引用 Fig. 29-17，编号按 29-17 处理）
    #todofig("29-17")[For Problem 6.]

  + Two uncharged parallel plates are connected as shown in Fig. 29-18. When the switches are closed, connecting the plates to a 270-volt battery, charges flow until each plate has $6.4 times 10^(-9)$ coulomb. \
    #h(1em)\(a) How much work does the battery do in charging the plates? \
    #h(1em)\(b) How much energy is stored in the charged plates? \
    #h(1em)\(c) Where does the rest of the energy go?

    // FIG 29-18: 线条电路图（左为两条水平平行板，经导线各接一开关，上支串接锯齿电阻，右下为电池盒，接线端标 +、−），印刷页 p.541 右栏上部；原书图题全文：29-18 For Problem 7.
    #todofig("29-18")[For Problem 7.]

  + The two plates of Problem 7 are charged with the 270-volt battery so that each plate has $6.4 times 10^(-9)$ coulomb or $4.0 times 10^10$ elementary charges. The battery is disconnected and the negative plate is heated until electrons are emitted from its surface and accelerated toward the positive plate. \
    #h(1em)\(a) What is the kinetic energy in joules of an electron arriving at the positive plate when this process has just begun? \
    #h(1em)\(b) What is the kinetic energy of one of these electrons when $3.0 times 10^10$ elementary charges are left on the negative plate? \
    #h(1em)\(c) What is the total kinetic energy which these electrons bring to the positive plate if the process/* p.542 */ continues until the plates are completely discharged?

  + #short-problem("29-2")[Why is it desirable that an electrometer should not remove much charge from the object on which it takes a reading? (Section 2.)]

  + #short-problem("29-2")[Under what condition can you use a current-type voltmeter to measure potential difference between two points in a closed circuit? (Section 2.)]

  + Suppose you were given two electrometers which measure potential differences in the 10,000-volt range. One of them is calibrated but the other is not. You are also given a glass rod and a piece of cloth, but you are forbidden to buy any batteries. Can you calibrate the second electrometer by connecting it to the first?

  + An electron gun shoots a stream of electrons between two deflecting plates of length $l = 6.0$ cm (Fig. 29-19). The electron mass is $0.91 times 10^(-30)$ kg. The potential difference between the filament and plate of the gun is 2500 volts ($2.5 times 10^3 times 1.6 times 10^(-19)$ joule per elementary charge). The electric field $E$ between the deflecting plates is 1000 newtons per coulomb (1000 newtons per $6.25 times 10^18$ elementary charges). \
    #h(1em)\(a) If the deflecting plates are separated by 0.20 cm, what is the potential difference from one deflecting plate to the other? \
    #h(1em)\(b) What is the speed of the electrons leaving the gun? \
    #h(1em)\(c) How long do the electrons take to pass through the length $l$? \
    #h(1em)\(d) As an electron passes between the deflecting plates, it picks up a sidewise velocity because of the electric force exerted on it. How big is this sidewise velocity when the electron leaves the deflecting plates? \
    #h(1em)\(e) How far is the electron pushed sidewise in passing between the plates?

    // FIG 29-19: 线条图（整页宽：左侧电子枪弧形板（引线下标 − V 2500 volts +），水平偏转板对（板长标 l = 6 cm，板间画竖直箭头与 − 电荷行），下方标 E = 1000 newtons/coulomb；三束虚线轨迹：beam when E = 0（水平）、beam deflected（下斜），板端标 distance beam pushed sideways；右下角矢量图（v 与 v_x）），印刷页 p.542 页顶（跨栏）；原书图题全文：29-19 For Problem 12.
    #todofig("29-19")[For Problem 12.]

  + \(a) For the apparatus used in Problem 12, find a formula for the sidewise displacement of any ion accelerated through the same potential difference $V$ in the gun and deflected by the same deflecting field $E$. Write the formula in terms of $E$, $V$, and $l$, the length of the deflecting field. \
    #h(1em)\(b) What is the influence of the mass of the ion? \
    #h(1em)\(c) What is the influence of the charge of the ion?

  + #short-problem("29-3")[Assume that the battery shown connected to the source of electrons in Fig. 29-8 is one of 45 volts. What will be the kinetic energy of the electrons passing through the hole in the curved plate? (Section 3.)]

  + #short-problem("29-3")[Assume that the electrons in Fig. 29-8 are accelerated by a 45-volt battery and that the potential divider and two batteries across the parallel plates are replaced by a 30-volt storage battery. Describe what happens to the kinetic energy of an electron which passes through the hole in the plate at the left and strikes the plate at the right. (Section 3.)]

  + #short-problem("29-4")[Assume that the diode whose current vs. potential curves are shown in Fig. 29-11 is connected, in series with a variable resistor, to a 90-volt battery. If the filament is heated to 2100° K, what resistance in the resistor will limit the current to $1.2 times 10^(-3)$ ampere? (Section 4.)]

  // p.543
  + Figure 29-20 shows a device for calibrating the ammeter $A$. It is an insulated can with a coil of wire in it. Water flows in at the top of the diagram and passes thermometer $T_1$. Then, after flowing past the coil of wire, it flows out at the bottom of the diagram past thermometer $T_2$. The difference of potential across the coil in the calorimeter is measured, using a calibrated electrometer, so that we know the potential difference between the points $alpha$ and $beta$. In an experiment (i) the flow of water is 1 gram per second, (ii) thermometer $T_2$ reads a temperature 1°C higher than thermometer $T_1$ and (iii) the electrometer reads a potential difference of 2.09 volts. \
    #h(1em)\(a) What is the current through the ammeter? \
    #h(1em)\(b) How would you calibrate an ammeter with this device?

    // FIG 29-20: 线条图（量热器装置：左上烧杯向管内倒水，水平圆管外套 heat insulation（箭头标注），管内画线圈，轴线两端标 α（左）、β（右），管右接安培计 A，进水口温度计 T_1、出水龙头旁温度计 T_2，龙头下接烧杯，下方一台仪器（左端经箭头接线），整图加框），印刷页 p.543 左栏中部；原书图题全文：For Problem 17.（原书图号印作 "·20"，"29-" 未见于扫描（仅余一点），正文题 17 引用 Figure 29-20，按 29-20 处理，同 p.527 的 28-18 前例）
    #todofig("29-20")[For Problem 17.]

  + In the circuit shown in Fig. 29-21, two resistors, a diode, an electric motor $M$, and an electrolytic cell are connected in series with a battery. The difference of potential across each of these circuit elements is measured and it is found that they are all the same. A certain amount of heat is dissipated per second in the first resistor. Compare this with the amount of heat dissipated per second \
    #h(1em)\(a) In the second resistor. \
    #h(1em)\(b) In the diode. \
    #h(1em)\(c) In the motor which runs a fan. \
    #h(1em)\(d) If there is actually less heat dissipated in the electrolytic cell than in resistor $R_1$, which terminal $A$ or $B$, would be positive when the cell is used as a source of potential difference?

    // FIG 29-21: 线条图（灰底：电池盒（标 −、+），锯齿电阻 R_1，风扇马达 M（画叶片），锯齿电阻 R_2，烧杯电解槽内两极板 A、B，串联回路；烧杯右侧标 heating current，右下注明 R_1 and R_2 are metal resistors），印刷页 p.543 右栏下部；原书图题全文：29-21 For Problem 18.
    #todofig("29-21")[For Problem 18.]

  + \(a) In Problem 17, what is the resistance in ohms of the coil? \
    #h(1em)\(b) Show that the power dissipation from the coil is given by $I^2 R$.

  + If the conduction electrons in a metal move freely through it like the molecules of a gas, what is the mean thermal speed of the electrons at 27°C?

  + \(a) A copper wire has $n$ conduction electrons per unit volume. The wire is carrying a current $I$ produced by a systematic drift of the conduction electrons parallel to its length with an average velocity $v$. The area of cross section of the wire is $A$. How many electrons pass a marked point on the wire during the time $Delta t$? \
    #h(1em)\(b) If each electron carries a charge $q$, what is the current in the wire? \
    #h(1em)\(c) Suppose that each copper atom in the wire contributes one conduction electron. Calculate the number of conduction electrons per cubic centimeter, taking the atomic mass of copper as 63 and its density as 8.9 gm/cm³. \
    #h(1em)\(d) A common size of wire has an area of cross section of 0.83 mm². A reasonable current for this wire is 5 amperes. What is the systematic drift velocity of the electrons along it?

  + #short-problem("29-5")[If the marks in Fig. 29-13 refer to volts and amperes and we connect the two circuit elements in series with a battery, what voltage would be needed to give a current of 2.0 amperes? (Section 5.)]

  // p.544
  + We have two lengths of wire made of exactly the same metal and of exactly the same cross-sectional area. One wire is twice as long as the other. \
    #h(1em)\(a) When the same difference of potential is imposed on the ends of both wires, what is the ratio of the currents that will pass through the wires? \
    #h(1em)\(b) How does the resistance of a wire depend on its length?

  + There are two wires of identical material of exactly the same length and the same cross-sectional area. \
    #h(1em)\(a) If the same difference of potential is imposed across their ends, what is the ratio of the current that will pass through them? \
    #h(1em)\(b) If the wires side by side are viewed as a single conductor, what is the ratio of the current through this combined conductor to the current through one of the single wires with the same potential difference across its ends? \
    #h(1em)\(c) If we have a wire of twice the cross-sectional area and the same length and material as each of the original ones, what current do you expect will flow through it compared to one of the original wires, with the same potential difference across its ends? \
    #h(1em)\(d) What do you expect to be the dependence of the resistance of a wire on its cross-sectional area?

  + In Fig. 29-22(a), the current through a metal circuit is plotted as a function of the potential difference across its ends. In Fig. 29-22 (b), we plot the current through a diode as a function of the potential difference across it. \
    #h(1em)\(a) If a current of $5 times 10^(-3)$ ampere passes through both circuit elements in series, what is the potential difference from one end to the other of the resistor? What is the potential difference across the diode? \
    #h(1em)\(b) If the diode and the resistor are connected in parallel as in Fig. 29-22(c), and the potential difference across the diode is 100 volts, what is the current through each of the circuit elements? \
    #h(1em)\(c) What then is the total current passing point $A$ in the figure? \
    #h(1em)\(d) What is the resistance in ohms of the resistor?

    // FIG 29-22a: 坐标图（纵轴 Current in units of 10^(-3) amperes，刻度 5、10、15；横轴 Potential difference in volts，刻度 200、400、600；过原点直线），印刷页 p.544 右栏上部；原书图题全文：29-22a For Problem 25.
    #todofig("29-22a")[For Problem 25.]

    // FIG 29-22b: 坐标图（同轴与刻度；曲线先陡升后在约 7–8 处趋饱和变平），印刷页 p.544 右栏中部；原书图题全文：29-22b For Problem 25.
    #todofig("29-22b")[For Problem 25.]

    // FIG 29-22c: 线条电路图（上方电池盒（标 −、+），中部锯齿电阻（标 resistor），下方二极管符号（标 diode，圆内画灯丝与板极），右侧导线上标结点 A，三者并联），印刷页 p.544 右栏下部；原书图题全文：29-22c For Problem 25.
    #todofig("29-22c")[For Problem 25.]

  + The same diode and resistor as were used in Problem 25 are connected in series. The potential difference from one end of the circuit to the other is 1000 volts. \
    #h(1em)\(a) What current flows through the circuit? \
    #h(1em)\(b) What is the potential difference between one end and the other of the resistor?

  // p.545
  + Connect a 270-volt battery in series with a 1,000,000-ohm and a 2,000,000-ohm resistor. \
    #h(1em)\(a) What potential difference do you expect across the megohm resistor? \
    #h(1em)\(b) What potential difference do you expect across the 2,000,000-ohm resistor? \
    Now suppose you measure the potential differences with a voltmeter. \
    #h(1em)\(c) If the voltmeter has a resistance of 10 megohms, what potential difference would you expect across the 2,000,000-ohm resistor? \
    #h(1em)\(d) What potential difference would you expect to read across the megohm resistor?
]

// p.545（FURTHER READING 在原书 p.545 左栏；本章至此完结，p.545 右栏空白）
=== FURTHER READING

These suggestions are not exhaustive but are limited to works that have been found especially useful and at the same time generally available.

FINK, DONALD G., and LUTYENS, DAVID M., _The Physics of Television_. Doubleday Anchor, 1960: Science Study Series.

WILSON, ROBERT R., and LITTAUER, RAPHAEL, _Accelerators_. Doubleday Anchor, 1960: Science Study Series. A good treatment of modern high-energy machines of physics.
