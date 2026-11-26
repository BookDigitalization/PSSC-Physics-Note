= Energy and Motion of Charges in Electric Fields
#import "/common/series.typ": *
#import "/books/pssc-physics-2e/figures/ch28-figures.typ": *

// 本章脚注原书用 * 编号（同 ch27 的处理）。
#set footnote(numbering: "*")

// p.506
This chapter deals with the motions of charges in electric fields. We shall use these motions to determine the masses of charged particles and to discuss the currents in electric circuits. In particular we shall find the masses of positive hydrogen ions and of electrons, because these charged particles will be central to our later study of atoms. When charged particles accelerate, their kinetic energy changes. Energy is transferred to the particles. The energy transfers (from chemical stored energy, to the energy of moving charges, to thermal energy) will allow us in the next chapter to consider all kinds of electric circuits from a single point of view.

== Determining the Mass of the Electron and of the Proton

In this section we shall show how the mass of an electron or proton can be determined experimentally by accelerating the charged particle through a known uniform force field a known distance and measuring its speed. As we learned in Part III, if an object moves a distance $d$ in the direction of a force $arrow(bold(F))$, the work $F d$ done on the object is equal to the gain in kinetic energy of the object. Now, if the object starts from rest, this is also the final kinetic energy of the object:

$ F d = frac(1,2) m v^2. $

Hence, if we know $F$, $d$, and $v$, we can determine the mass $m$.

In these experiments we shall accelerate our charged particles in the uniform force field between two charged metal plates. From the separation of the plates and the number of standard batteries charging them, we can determine the electric force on each elementary charge. We shall do the experiments in a vacuum, so that the drag of the air which we used in the micro-microbalance in the last chapter is eliminated. Furthermore, because the protons and the electrons are so light, with masses less than $10^(-11)$ times the mass of the standard spheres we used in the micro-microbalance, we can neglect the gravitational forces in comparison with the electric forces in these experiments.

We ionize some hydrogen near a pair of charged plates and let some of the ions drift/* p.507 */ with negligible speed through a small hole into the region between the plates (Fig. 28-1). The electric force field between the plates accelerates the ions as they cross from one plate to the other, giving them a final kinetic energy $frac(1,2) m v^2$. Now, in the right-hand plate there is a small hole through which some of the ions can pass into a chamber 0.50 meter long (Fig. 28-2). This chamber is made of a conductor, and since there is no electric force inside it, the ions move its entire length without changing their velocity. It takes the ions only a few microseconds (a few times $10^(-6)$ second) to go the whole distance. Although this time interval is very short, with a special timer we can measure it accurately. Then we can find an accurate value for the speed $v$ of an ion.

// FIG 28-1: 线条图（装置示意图：左侧小盒为离子源，标 "H₂"（气体导入管）与 "to spark coil"（两条引线）；盒内画 ⊖ ⊕ 离子；右侧两块竖直平行板，左板标 −、右板成排 + 号，板间离子成串；下方引线标 "+ to 90-volt battery −"），印刷页 p.507 右栏上部；原书图题全文：28-1 Apparatus for accelerating hydrogen ions in an electric force field. The ions are formed in the box at the left, and some drift through the hole into the region between the plates. The whole setup is enclosed in an evacuated chamber.
#fig("28-1", fig-28-1())[Apparatus for accelerating hydrogen ions in an electric force field. The ions are formed in the box at the left, and some drift through the hole into the region between the plates. The whole setup is enclosed in an evacuated chamber.]
// 图来源：CeTZ 重绘（依扫描页）
// FIG 28-2: 线条图（装置示意图：左侧离子源盒与两块竖直平行板（同 28-1），右板开孔，右侧接一根很长的水平导体空腔（矩形框），腔内成排 + 号表示氢离子束直线前进；板下引线标 "+ to 90-volt battery −"），印刷页 p.507 底部跨全宽；原书图题全文：28-2 To measure the mass of hydrogen ions, we drill a hole in the right-hand plate, allowing some ions to enter a long chamber on the right, where they move without forces.
#fig("28-2", fig-28-2())[To measure the mass of hydrogen ions, we drill a hole in the right-hand plate, allowing some ions to enter a long chamber on the right, where they move without forces.]
// 图来源：CeTZ 重绘（依扫描页）
In order to measure the time it takes for the ions to pass from one end of the long chamber to the other, we must record the time at which a particular ion passes a given point at the left and the time at which the same ion reaches the far end on the right. (You can understand the idea of such a measurement by considering the experiment discussed in the box, page 510.) To mark the time when a given ion enters the long chamber, we place a couple of small deflecting plates near the entrance (Fig. 28-3). With these deflecting plates we can control the direction of the beam of hydrogen ions. When the deflecting plates are charged, the hydrogen ions are subject to a sidewise electric force which bends them out of their normal path. If the deflecting plates are then discharged, only the ions just entering the chamber have a velocity along the long axis; hence, the first ions to come out through the hole at the far end will be those which have traveled the entire 0.50 meter dur/* p.508 */ing the time since the plates were discharged. The arrival of these ions is signaled by a detector placed just outside the hole.

// FIG 28-3: 线条图（装置示意图：与 28-2 相同的离子源、平行板与长腔，入口附近加一对小偏转板（竖直短线，虚线框出），腔内离子束先侧弯后直行；右端开口外画检测器，标 "detector"；下方标 "50 cm"（腔长，带双向箭头）；板下引线标 "to 90-volt battery"），印刷页 p.508 顶部跨全宽；原书图题全文：28-3 When the deflecting plates are charged, the electric force swings the beam to the side. When the plates are uncharged, ions go straight ahead and hit the detector, as in Fig. 28-2.
#fig("28-3", fig-28-3())[When the deflecting plates are charged, the electric force swings the beam to the side. When the plates are uncharged, ions go straight ahead and hit the detector, as in Fig. 28-2.]
// 图来源：CeTZ 重绘（依扫描页）
// FIG 28-4: 线条图（装置示意图：与 28-3 相同，偏转板经导线接到盒 "A"，再接到示波器（圆屏方框）；屏上画一个尖峰，标 "pulse from A"；腔内离子束成短串直线前进），印刷页 p.508 中部跨全宽；原书图题全文：28-4 When we momentarily discharge the plates, we let through a short pulse of ions that goes straight along the chamber to the detector. The discharge is recorded as a spike on the oscilloscope, marking the time that the pulse begins its flight.
#fig("28-4", fig-28-4())[When we momentarily discharge the plates, we let through a short pulse of ions that goes straight along the chamber to the detector. The discharge is recorded as a spike on the oscilloscope, marking the time that the pulse begins its flight.]
// 图来源：CeTZ 重绘（依扫描页）
To measure the time interval between the time of discharge and the arrival of the first ions at the detector, we connect the deflecting plates in the chamber to the vertical deflecting plates of an oscilloscope (Fig. 28-4). When we discharge the plates in the long chamber, the time of the discharge is recorded as a spike in the curve traced on the face of the oscilloscope. We also connect the detector at the far end of the long chamber to the same vertical deflecting plates of the oscilloscope. (We make the electrical connections at both ends of the chamber identical.) When the beam of ions hits the detector, a second spike then appears on the face of the oscilloscope (Fig. 28-5). The two spikes occur at different places on the tube face because they are made at different times. During the intervening time interval the sweep circuit in the oscilloscope has moved the electron beam horizontally across the face. The electron beam in the oscilloscope moves the distance between the spikes in the same time that the hydrogen ions move the 0.50 m through the/* p.509 */ chamber. (You may want to look again at the same reasoning applied to the simpler experiment described in the box.)

With a modern oscilloscope, the sweep circuit can move the electron beam horizontally across the face of the tube from one side to the other in a few hundredths of a microsecond. To measure the speed of the ions, we adjust the sweep circuit to make the whole trace on the oscilloscope represent 5 microseconds. The two spikes on the trace are then well separated on the face of the oscilloscope. By measuring the distance between the spikes, we measure the time it takes the beam to cross the long chamber. We obtain the time interval from the moment when the beam is allowed to go straight ahead to the moment when it hits the detector, with an accuracy of about one-hundredth of a microsecond. With hydrogen ions and a 90-volt battery connected to two plates 9.3 mm apart providing the accelerating electric force, the time of flight is 3.82 microseconds. From this we compute the speed $v$ of the ions in the long chamber:

$ v = frac(0.50 thin "meter", 3.82 times 10^(-6) thin "sec") = 1.3 times 10^5 thin "meters/sec". $

Now, these plates are just three times as far apart as the plates of the micro-microbalance in which we did the Millikan experiment in the last chapter; also, we are using one third as many batteries. Since the force on each elementary charge is proportional to the number of batteries and is inversely proportional to the separation of the plates, we must have one ninth the force on each elementary charge, or $frac(1,9)(1.4 times 10^(-14) thin "newton")$ on each elementary charge. If we assume that the hydrogen ion carries one elementary charge, each ion experiences a force this great when it is between the plates. As the ion goes from one plate to the other, it travels a distance $9.3 times 10^(-3)$ m in the direction of the force, so the work done on it is

$ F d = frac(1,9)(1.4 times 10^(-14) thin "newton")(9.3 times 10^(-3) thin "m") = 1.4 times 10^(-17) thin "joule". $

Hence,

$ frac(1,2) m v^2 = frac(1,2) m (1.3 times 10^5 thin "m/sec")^2 = 1.4 times 10^(-17) thin "joule" $

and solving for $m$, the mass of the hydrogen ion, we find

$ m = 1.7 times 10^(-27) thin "kg". $

But this mass is familiar to us. To within our accuracy it is the same as the mass of the hydrogen atom which we computed in Chapter/* p.510 */ 8. There we knew the number of hydrogen molecules in a given sample of hydrogen gas and the mass of the sample; we found that the mass of a hydrogen molecule was $3.34 times 10^(-27)$ kg, and the mass of one atom was therefore $1.67 times 10^(-27)$ kg.

We can now state our result. If the hydrogen ion is singly charged, we find it has almost the same mass as the hydrogen atom. In fact, we can go one step further and assert that the hydrogen ion actually does carry a single charge and does have practically the mass of the atom. This must be true, because the assumption that the ion carries more charge leads to an absurd result. For example, if an ion carried two elementary charges, the actual value of $m v^2 \/ 2$/* p.511 */ would be just twice what we used above. Since we measured $v$, this could only mean that the mass of the ion is twice what we found. Such a hydrogen ion would have twice the mass of the atom of which it is a fragment. And that conclusion is unlikely enough that we reject it.

// 加框栏目 A MEASUREMENT OF SPEED BY TIME OF FLIGHT 原书印于 p.510 下半页（框内双栏小字，右栏含图 28-6 与 28-7），此处按左栏→右栏顺序合并为单栏 #sidebar。
#sidebar[
  #align(center)[A MEASUREMENT OF SPEED BY TIME OF FLIGHT]

  We can understand the idea of this experiment by measuring the speed of a metal ball moving steadily along a trough. In Fig. 28-6 the trough is shown. At two points on the ball's path there are contacts in the trough; and as the ball passes each contact, it completes a circuit. When the ball passes the first contact a current flows for a moment from a battery in Box $A$ through the ball. At the same time, triggered by the flow of current, Box $A$ sends a pulse to the oscilloscope so that a spike appears on the oscilloscope face. The horizontal position of this spike tells the time at which the ball passes the contact.

  While the ball moves from the first contact to the second one, the sweep circuit of the oscilloscope continues to trace the curve on the face from left to right. When the ball passes the second contact, an identical mechanism in Box $B$ puts a second spike on the face of the oscilloscope. The position of this second spike corresponds to the time when the ball passes the second contact. The distance between the two spikes measures the time interval, the "time of flight" of the ball, between the first and second contacts in the trough. Figure 28-7 shows a record plotted out on the face of an oscilloscope in such a measurement. The sweep traced the curve steadily, moving from one side of the grid of lines on the face of the oscilloscope to the other in 1 second. So the distance between spikes corresponds to 0.38 sec. In this time the ball moved 24 cm from contact to contact. So its speed was 0.63 meter per second.

  // FIG 28-6: 线条图（实验示意：左上画一道斜槽（trough）上有金属球，槽上两个触点经弯曲线条分别接入下方方盒 "A" 与 "B"，两盒再接到示波器（圆屏方框），屏上画两个尖峰，标 "pulse from A" 与 "pulse from B"），印刷页 p.510 框内右栏上部；原书只有图号 28-6，无图题文字。
  #fig("28-6", fig-28-6())[]
  // 图来源：CeTZ 重绘（依扫描页）
  // FIG 28-7: 照片（示波器面板正面照：圆形屏幕上显示基线与两个尖峰，面板上有旋钮与标注 VOLTS、FOCUS、POWER、SCALE 等），印刷页 p.510 框内右栏下部；原书只有图号 28-7，无图题文字。
  #fig("28-7", image("/books/pssc-physics-2e/figures/fig28-7.png", width: 100%))[]
  // 图来源：扫描裁剪 p.510
]

We have already had indications that electrons are small building blocks common to all atoms. Presumably a hydrogen ion is a hydrogen atom that has lost an electron. Furthermore, we never see a positive fragment of hydrogen with two positive elementary charges in either these or any other experiments. This is one of many indications that the positive hydrogen ion is an elementary building block. It is the proton. And as we mentioned in Chapter 27, protons are also found in alpha particles and fragments of heavier atoms.

When hydrogen is split into charged fragments, as we just found out, the proton has almost the whole mass of the atom. The electron therefore must be very light. We can use the same apparatus to measure the electron mass and thus verify this conclusion.

If hydrogen ions are made by taking an electron out of a hydrogen atom, the source of ions at the left of our apparatus should also provide electrons. By turning the battery around, we can accelerate the electrons that drift through the hole in the left-hand plate and reject the hydrogen ions. (Alternatively we can use the electrons boiled out of a hot filament—with either source we get the same results.) Since the electrons are pushed across between the plates with the same force through the same distance, they will gain the same value of $m v^2 \/ 2$—that is,

$ m v^2 \/ 2 = 1.4 times 10^(-17) thin "joule". $

Because they are much lighter than the positive ions, they will be moving faster when they pass through the hole in the second plate and cross the long chamber. Consequently, when we measure the speed with which the electrons pass through the long chamber, we find that we are closer to the limits imposed by our apparatus. With the sweep circuit adjusted so that the distance across the tube face corresponds to a time interval of about 0.12 microsecond, we can see the two spikes recorded on the face of the oscilloscope. They are about nine one-hundredths of a microsecond apart. However, to measure the exact time interval between them to better than 10 percent accuracy requires an unusually fast oscilloscope and very sharp spikes. Taking 0.090 microsecond as a first approximation, we find that the speed is about $5.6 times 10^6$ meters per second. Consequently, the mass of an electron (computed in the same way as the mass of positive ions) is about $0.9 times 10^(-30)$ kg. Accurate measurements of the electron give $0.911 times 10^(-30)$ kg, about a two-thousandth of the mass of a hydrogen atom.#footnote[With modern fast oscilloscopes and amplifiers, we can measure time intervals within $10^(-9)$ sec. Therefore it is now possible to use this technique to get an accuracy of about 1 percent. Earlier, precision measurements were made by other methods which we shall come to in Section 30-7.]

In measuring the masses of the ions, we can change the details of the experiments so that we use different known electric forces and different separations between the plates. We then get different values of $m v^2 \/ 2$. But we always get the same masses. We can use other methods to measure the masses—and we shall describe another one in Chapter 30. The results are the same. Indeed, the masses of many ions are now extremely well established, and they lead to accurate masses of the atoms.

The experiments we have just described tell us about two of the fundamental building blocks from which atoms are made, protons and electrons. In interpreting these experiments, we naturally used the Newtonian mechanics that we studied in Part III. Because our results are sensible and consistent, we may now conclude that Newtonian mechanics can be applied over an enormous range. It gives an accurate description of the motions of large masses at large distances, of the planets in the solar system; it applies to moderate masses at the moderate dimensions of everyday life; and it also applies to the small masses of electrons moving through relatively small distances at huge speeds. Consequently, it is reasonable to try to apply the same mechanics and the same forces to the electrons within atoms. In particular, we can make a model of a hydrogen atom in which a single electron moves around the relatively massive proton under the influence of the Coulomb force. Because the Coulomb force has the same inverse-square dependence as the gravitational/* p.512 */ force between the sun and a planet, we shall call this model a planetary model of the atom. In the planetary model of hydrogen, the electron moves around the proton in an elliptical orbit like a planet around the sun. The planetary model, as we shall see in Section 32-5, meets with some difficulties, but it is a good first approximation to actual atomic behavior. Since Rutherford introduced it in 1911, it has played a central role in our understanding of atoms.

== Electric Current

The beams of protons and electrons in the experiments described in the last section are electric currents. The natural measure of these currents is the number of elementary charges transported per second.

If we catch a beam of positive particles in a metal cup, the cup becomes more and more positively charged as time goes on. For this reason we say that the direction of this electric current is into the cup. The current is in the same direction as the motion of the positive particles.

A beam of negative particles is also an electric current. But when we catch it in a metal cup, the charge of the cup decreases. If we catch beams of positive and of negative particles at the same time, they neutralize each other. When the same number of positive and of negative particles arrive in the cup per second, the charge of the cup does not change. There is no incoming electric current. Even though the beam of negative particles moves _toward_ the cup, it constitutes an electric current _away_ from the cup, emptying the cup of positive charge as fast as the positive beam fills it. In other words, a beam of negative particles constitutes an electric current in the direction opposite to the motion of the negative particles.

In general an electric current can be brought about by the motion of both positive and negative particles. The total electric current is made of the number of positive elementary charges passing per second (contributing to the electric current in their direction of motion) _plus_ the number of negative elementary charges passing per second (contributing to the electric current in the direction opposite to their motion). You already know an example of an electric current made of charges of both signs moving in opposite directions. In an electrolytic cell such as that shown in Fig. 28-8, ions move in both directions. The positive ions moving from $A$ to $C$ are part of an electric current toward $C$. The rest of that electric current is given by negative ions moving in the opposite direction.

The total electric current does not begin or end in the electrolytic cell. It comes in through the wire from the positive battery terminal to $A$ and it goes out through the wire from $C$ to the negative battery terminal. In each of these wires the moving charged particles are electrons, and these negative particles move in the opposite direction from the electric current. For example, they go from $A$ to the positive terminal, causing the effective transport of positive charges from the terminal to $A$. Looking at the whole circuit, we see that the electric current is flowing from the positive to the negative battery terminal around the external circuit. Inside the battery, on the other hand, the current goes from the negative to the positive battery terminal. The battery moves more positive charges to the positively charged terminal and negative charges to the negative terminal despite the electric repulsions. In this process the/* p.513 */ battery uses chemical energy to force the charges onto the terminals.

// FIG 28-8: 线条画（电解池与电池：左侧画一只干电池（矩形盒，标 +、−），两条导线接入右侧烧杯中的两块电极，左电极标 A、右电极标 C；杯内液体中散布成排 + 与 − 号表示正负离子），印刷页 p.512 右栏下部；原书图题全文：28-8 An electrolytic cell in series with a battery. The current in the cell is made up of the positive ions moving from A to C plus the negative ions moving from C to A.
#fig("28-8", fig-28-8())[An electrolytic cell in series with a battery. The current in the cell is made up of the positive ions moving from $A$ to $C$ plus the negative ions moving from $C$ to $A$.]
// 图来源：CeTZ 重绘（依扫描页）
// p.513（本页左栏整栏为图 28-9a、28-9b、28-9c，正文只有右栏）
The net rate of flow of elementary charges is the same all around the circuit. This must be true because, when the current is running steadily, charge does not accumulate in any region of the circuit. The same number of elementary charges, therefore, goes in one end of any region as comes out the other (Fig. 28-9).

// FIG 28-9a: 线条图（一段圆柱形导体的立体图，左端面画三个带箭头的 + 号进入、右端画一个带箭头的 + 号离开——进出数目相同），印刷页 p.513 左栏上部；原书图题全文：28-9a When the same number of elementary charges goes in one end and out the other end of a section of a circuit, no charge accumulates in that section.
#fig("28-9a", fig-28-9a())[When the same number of elementary charges goes in one end and out the other end of a section of a circuit, no charge accumulates in that section.]
// 图来源：CeTZ 重绘（依扫描页）
// FIG 28-9b: 线条图（同 28-9a 的圆柱段，左端三个 + 号进入、右端仅一个 + 号离开——进入多于离开），印刷页 p.513 左栏中部；原书图注编号印作 "8-9b"（"2" 疑漏印，按 28-9b 处理）；原书图题全文：28-9b If more elementary charges go in than go out, charge accumulates in the region. Therefore, the observation that charge does not accumulate shows that the current into one end of the region must equal the current out the other end.
#fig("28-9b", fig-28-9b())[If more elementary charges go in than go out, charge accumulates in the region. Therefore, the observation that charge does not accumulate shows that the current into one end of the region must equal the current out the other end.]
// 图来源：CeTZ 重绘（依扫描页）
// FIG 28-9c: 线条画（烧杯电解池立体图：一条导线从上方接入液体中的电极（标 A），杯内液体中散布 + 与 − 号，杯外画几个带箭头的 ⊖ 与 ⊕ 离子及一个 + 号箭头），印刷页 p.513 左栏下部；原书图题全文：28-9c In the region of the circuit shown, electrons flow through the wire and ions move in the electrolytic cell. Because no charge accumulates, we know that the sum of negative and positive ions passing through the center of the cell must equal the number of electrons passing through the cross section of the wire.
#fig("28-9c", fig-28-9c())[In the region of the circuit shown, electrons flow through the wire and ions move in the electrolytic cell. Because no charge accumulates, we know that the sum of negative and positive ions passing through the center of the cell must equal the number of electrons passing through the cross section of the wire.]
// 图来源：CeTZ 重绘（依扫描页）
The steady electric current cannot be measured by observing changes in charge; but we may imagine an observer who can count elementary charges passing any particular point in the circuit. If he watched the charges passing through the wire at a particular place, he would find $I$ negative elementary charges, $I$ electrons, passing per second. If he looked at the charges passing through the electrolytic cell at a particular place, he would also see $I$ elementary charges passing. But here he must count the negative ones moving one way and the positive ones moving the opposite way and add the two numbers in order to get the total electric current which measures the net transport of charge (Fig. 28-9 and 28-10). In the next section we shall see how a real measurement of a steady current can be carried out.

// FIG 28-10: 线条图（电解池剖面示意：容器内左右两块竖直电极，左电极标 −、右电极标 +；液体中画若干带箭头的水平线连接 ⊕ 与 ⊖ 离子对，指向各自电极；中部画一条竖直虚线作为计数边界），印刷页 p.513 右栏下部；原书图题全文：28-10 When any number of ion pairs is produced in the cell, this number of positive ions will be collected at the negative electrode, and this number of negative ions will be collected at the positive electrode. The arrows show how the ions go to the electrodes. Count the arrows passing through the dotted boundaries. The total number of positive and negative ions crossing any boundary between the electrodes is the same. Try adding the pairs produced at any place you want.
#fig("28-10", fig-28-10())[When any number of ion pairs is produced in the cell, this number of positive ions will be collected at the negative electrode, and this number of negative ions will be collected at the positive electrode. The arrows show how the ions go to the electrodes. Count the arrows passing through the dotted boundaries. The total number of positive and negative ions crossing any boundary between the electrodes is the same. Try adding the pairs produced at any place you want.]
// 图来源：CeTZ 重绘（依扫描页）
// p.514
== Electrolytic Measurement of Electric Currents

The observer who can see elementary charges passing is imaginary. But in certain circumstances we can make equivalent observations. For instance, we have already counted electrons in a weak beam from an electron gun. In this section we shall describe the measurement of the number of elementary charges by observing the amounts of mass transported by ions in solution.

For this purpose we connect a number of electrolytic cells _in series_ with a battery as shown in Fig. 28-11. With this arrangement, the same amount of charge flows through each cell. The various cells contain solutions of salts of different metals, for example silver and copper. The electrodes are made of platinum (or carbon) which does not react chemically with either of these solutions. We also include a cell filled with dilute acid such as hydrochloric acid (HCl), whose molecules contain hydrogen instead of a metal, and a complicated cell containing aluminum in the compound $"Al"_2 "O"_3$. The electrolytic cells for copper, silver, and hydrogen ions are ones that you can handle. The cell for the aluminum ion is different. Aluminum oxide, $"Al"_2 "O"_3$, is dissolved in molten cryolite, and the aluminum which goes to the negative electrode is also molten. This kind of cell is actually used in refining aluminum.

As ions move through the solutions, the negative electrodes become coated with the metals present in the dissolved salts. Also, hydrogen gas bubbles out at the negative electrode of the cell full of acid. This shows that when the molecules of the salts are ionized, the positive ions carry the metal atoms with them (or perhaps they _are_ positively charged metal atoms). When these ions arrive at the negative electrodes, the metal atoms usually remain attached to the electrodes. It also shows that the hydrogen ions are positive, and when they are neutralized at the negative electrode hydrogen gas is formed.

By weighing the electrodes before and after an electric current has passed through the cells, we can determine the mass of metal that has been deposited in each cell. From this mass and from the mass of a mole of the metal we can compute the number of moles deposited. Similarly, we can determine the number of moles of hydrogen. When these computations are made, a remarkable fact appears. For each mole of silver deposited there is a mole of hydrogen atoms, half a mole of copper, and one third of/* p.515 */ a mole of aluminum.

// FIG 28-11: 线条图（四个串联电解池的立体示意图：顶部一只电池（标 +、−）经导线依次把四个烧杯中的电极连成一串，各池电极标 +、−；池 1（化合物 Al₂O₃）内散布 O⁻⁻ 与 Al⁺⁺⁺ 离子，底部标 "aluminum deposits"；池 2 内散布 Cl⁻ 与 H⁺ 离子，标 "hydrogen gas bubbles up"；池 3 内散布 SO₄⁻⁻ 与 Cu⁺⁺ 离子，标 "copper deposits"；池 4 内散布 NO₃⁻ 与 Ag⁺ 离子，标 "silver deposits"），印刷页 p.514 底部跨全宽；原书图题全文：28-11 Electrolytic cells in series with a battery.
#fig("28-11", fig-28-11())[Electrolytic cells in series with a battery.]
// 图来源：CeTZ 重绘（依扫描页）
Since a mole of any element contains the same number of atoms, we see that the charge carried by one ion of silver is the same as that carried by one ion of hydrogen; the charge carried by one ion of copper is twice that carried by one ion of silver; and the charge carried by one ion of aluminum is three times as large. In general, we find that the charges of all ions in solution are small whole-number multiples of a unit charge, the charge of the silver ion (or of the hydrogen ion). This great discovery was made by Faraday in 1833. It was the first cogent evidence of the existence of an elementary charge.

The smallest charge carried by an electrolytic ion, the charge of the silver ion or hydrogen ion, must be equal to the elementary charge we found in the Millikan experiment in Section 27-5. There are a number of reasons for being sure that this is so. For example, when an electrolytic hydrogen ion moves to the negative electrode in an electrolytic solution, it is made neutral by an electron from the platinum. Then the neutral hydrogen atoms combine to form hydrogen gas which bubbles out at the negative electrode. Because the platinum supplies ordinary electrons—there are no other—and because the hydrogen gas released is the same as any other hydrogen, the hydrogen ions in solution must be the same as the hydrogen ions whose mass we measured in Section 28-1. Like those hydrogen ions, these ions must carry exactly one positive elementary charge which can be neutralized by the negative elementary charge of the electron.

At the other electrode in the same electrolytic cell, negative ions are neutralized and neutral gas molecules are formed. The negative ions lose their negative charge by giving up ordinary electrons to the positive electrode; these electrons then flow through the wire toward the positive terminal of the battery.

In general the ions of any kind which come to the electrodes in any electrolytic cell are turned into neutral atoms or molecules, and this neutrality is brought about by combining with ordinary electrons from a platinum electrode or by supplying ordinary electrons to the electrode. All the ionic charges must therefore be multiples of the elementary charge, and presumably the smallest ionic charge is the same as the elementary charge we detected in the Millikan experiment.

By itself the kind of evidence we have mentioned is reasonably convincing. There is no reason to assume that there are two kinds of unit charges in the universe; and the unit charge found in electrolysis seems to fit together perfectly with the unit charge found in the Millikan experiment. We shall be able to give another check on this conclusion in the next section. Furthermore, by the end of this part of the book we shall have plenty of evidence to show that atoms are made of electrons and of positively charged particles which exactly neutralize them. Since we already know that each electron carries one negative elementary charge, it then follows that anything built of atoms must either be neutral or carry a whole number of elementary charges. Because everything, including ions, is so built, we again conclude that the ionic charges are multiples of the elementary charge.

We now know that hydrogen ions and silver ions each carry one positive elementary charge; each copper ion carries two positive elementary charges, and each aluminum ion carries three positive elementary charges. (Also, the charges of some negative ions are indicated in Fig. 28-11.) We can use this information to measure the total amount of charge transported across an electrolytic cell. For instance, when only hydrogen ions come to the negative electrode, the number of elementary charges transported is the same as the number of hydrogen ions that arrive. Consequently, by measuring the mass of hydrogen released and dividing by the mass of one atom, we find the number of elementary charges.

We can use a similar method to measure a current. For instance, by putting an electrolytic cell containing silver ions in a circuit and measuring the _rate_ at which silver is deposited, we can measure the electric current in elementary charges per second. Since one elementary charge is transported for each silver atom deposited, the electrolytic cell becomes an electric current meter. Indeed, electrolytic cells depositing silver are often used as standards to measure currents. Usually, however, it is more convenient to employ a different form of meter. We can use any device which responds differently and reproducibly to different currents, but/* p.516 */ we must calibrate at least one of these other meters. We calibrate any other meter by putting it in series with the electrolytic cell. Since the same current passes through both meters, we can mark the scale of the other meter with the values of the current in elementary charges per second measured by the rate of deposition of silver in the electrolytic cell.

== Experimental Checks on Energy Transfer, Electric Forces, and Elementary Charges

In Section 28-1 we used a known electric force $F$ to accelerate ions across a distance $d$. The ions started from rest and acquired the final speed $v$. We used the relation

$ F d = frac(1,2) m v^2 $

to predict their kinetic energy after the acceleration. Now that we can measure an electric current or a total charge transported in terms of elementary charges, we can do an experiment which shows that $F d$ correctly predicts the kinetic energy $frac(1,2) m v^2$ that the ions gain.

For this experiment we use electrons boiled off a hot wire. We accelerate them in a known electric force field between two parallel metal plates, just as we did in measuring the mass of an electron in Section 28-1. The electrons which are accelerated from the negatively charged plate crash into the positively charged plate and lose their kinetic energy. This energy is transformed into thermal energy, heating the plate. With reasonable currents the heating of the plate can be great enough so that an appreciable rise in temperature occurs within a few seconds. By measuring this temperature rise we can determine the amount of energy transferred. And by measuring the current we can determine the number of elementary charges. We thus obtain the kinetic energy of each elementary charge. The results of these experiments confirm our prediction that the kinetic energy of each elementary charge is given by the electric force $F$ acting on an elementary charge times the distance $d$ through which the charge accelerates.

It may seem that this verification that $F d$/* p.517 */ gives the kinetic energy is unnecessary. Indeed there is no surprise in our result, but we can draw two valuable conclusions from it. In the first place, when we computed the work $F d$ which measures the transfer of energy into the kinetic energy of motions of the electrons, we used the value of the force $F$ on each elementary charge that we had already measured on elementary charges at rest or in slow motion in the micro-microbalance experiment mentioned in Section 27-7. Up to now we have assumed without experimental evidence that this same force acts on a fast-moving elementary charge. The experiments we have just described show that the electric force on a moving charge is actually independent of its speed. Because electrons accelerated between the charged parallel plates of Section 28-1 attain a speed of about $10^7$ m/sec, we see that the electric force on an elementary charge is the same at any speed between zero and this enormous value.

Secondly, these experiments show that the unit charge found in electrolytic experiments is the same as the elementary charge found in the Millikan experiment. We measure the currents with meters which are calibrated against electrolytic cells. The number of charges which transfer their kinetic energy into heat at the positive plate is therefore given as the number of electrolytic unit charges. Consequently, our experiments measure the kinetic energy of each electrolytic unit charge. On the other hand, we predict kinetic energy in terms of the force in the Millikan experiment. Consequently, the kinetic energy predicted is the kinetic energy of each Millikan elementary charge. The agreement between the predicted and the experimental results now shows that the electrolytic unit charge and the elementary charge found in the Millikan experiment must be the same. There is only one elementary unit of electric charge.

Measurements like those we have discussed in this section were performed in 1897 by J. J. Thomson when he determined the mass per elementary charge of the electron; he made such thermal measurements of the kinetic energy per elementary charge in a stream of moving electrons. Then to complete the determination of the mass, he performed another experiment. He measured the motion under the influence of a known force. Although the details of that experiment were entirely different, it was equivalent to the experiment we described in Section 28-1, where we measured the speed of the electrons. His experiment actually measured their momentum $m v$, and he then found the mass $m$ and the speed $v$ from the known values of $m v$ and of the kinetic energy $frac(1,2) m v^2$. We shall study the method he used in Chapter 30.

== EMF and the Energy Supplied by a Battery

In the last few sections we have discussed the direction of the electric current and the measurement of its strength. Also we have seen that energy is transferred to the charged particles and may be taken from them as thermal energy. Indeed, there is no electric current without some energy transfer.

Clearly, the details of the flow of energy in a circuit are often complex. The electric field serves as a medium through which kinetic energy is supplied to the charges in the external circuit, and inside the battery charged particles are moved against the electric forces from the charges at the terminals. In the rest of this chapter, we shall look at the electric fields and at the energy in more detail. Although we shall not find it practical to establish the exact electric-field patterns for most circuits, we shall arrive at an understanding of the overall flow of energy in all sorts of circuits.

So far in this chapter we have employed batteries as the source of the energy dissipated as thermal energy elsewhere in the circuit. How much energy does a battery supply and on what does that amount depend? We shall find that a battery which uses stored chemical energy to supply electrical energy usually supplies the same energy to each elementary charge.

Consider, for example, the energy supplied by a battery to each elementary charge in an ion beam accelerated from one charged metal plate to another parallel charged plate. In Chapter 27, we learned that the electric force field between the plates is uniform, and if the plates remain connected to a battery, the force is inversely proportional to the distance between the plates. Consequently, the force on an elementary charge times the distance between the plates does not depend on the plate separation. As we have just verified in Section 28-4, this product $F d$ gives the energy transferred to an elementary charge. Hence, no matter how we change the plate separation, the energy supplied to each elementary charge by a given battery is always the same.

Not only can we change the separation between the plates, but we can also change the plate area. The electric force on an elementary charge between the plates does not change; and, as we expect, the energy supplied to each ion that passes between the plates stays the same. The battery moves more charges when it initially charges up the plates, but this does not influence the energy supplied to each elementary charge moving across in the ion beam.

The energy supplied per elementary charge does not depend on the magnitude of the current. By using a bigger source of hydrogen ions or by boiling more electrons out of a hot wire filament, we can increase the ion currents that we used in our earlier experiments. The energy per elementary charge supplied by the battery does not change. (Later we shall see more evidence that the energy per elementary charge does not depend on the strength of the current.)

We have used the ion currents because they are easy to understand. They are not essential to our result. If we connect a current meter and a high-resistance wire in series between positive and negative terminals of a battery, we can measure the number of elementary charges transported past any point in the circuit in a specified time. In such a circuit almost all the energy that the moving charges acquire from the electric field is turned immediately into thermal energy in the high-resistance wire. By measuring the heat dissipated in the wire, we can calculate the energy supplied by the battery per elementary charge (Fig. 28-12). We find that the energy supplied per elementary charge is the same in this different circuit as it is for an ion beam between parallel metal plates, as long as we use the same battery each time.

All these experiments indicate that a battery is a device which supplies a definite amount of energy per elementary charge; for example, as we calculated in Section 28-1, a 90-volt battery supplies $1.4 times 10^(-17)$ joule per elementary charge. The energy supplied per elementary/* p.518 */ charge is known as the EMF of the battery. You should read this name as "ee em eff." The old name from which the initials come is the electromotive force, but this name is misleading for we are not dealing with a force in the usual sense at all. Almost everyone now calls the energy per elementary charge the EMF rather than using the old words. We shall symbolize the EMF by the letter $cal(E)$.

Suppose we take three identical batteries, each of which supplies an EMF of $1.4 times 10^(-17)$ joule per elementary charge. If we connect them in series in a circuit, each should supply $1.4 times 10^(-17)$ joule for each elementary charge. The total EMF—that is, the total amount of energy supplied by all the batteries per elementary charge—should therefore be

$ (3)(1.4 times 10^(-17) thin "joule/elem. ch.") \
  = 4.2 times 10^(-17) thin "joule/elem. ch." $

This is exactly what we find; and indeed it is exactly what you would expect on the basis of the experiments with the batteries in series that we mentioned in Section 27-6. There, when we connected three hundred 90-volt "B" batteries in series to make a large electric balance, we increased the force between the parallel metal plates in proportion to the number of batteries. Consequently, the batteries also supplied energy per elementary charge in proportion to their number.

// FIG 28-12: 线条画（量热器装置：左侧圆形电流表（表盘画指针与刻度）经导线接到右侧圆柱形量热器剖面——外壳内点纹隔热层（标 heat insulation），内含水（标 water）与电阻丝（锯齿线），顶部插温度计；下方一只电池经两条导线接入电路），印刷页 p.518 左栏上部；原书图题全文：28-12 We can measure the energy dissipated as heat in a resistance wire by the temperature rise of the water surrounding the wire. Since the current meter indicates the number of elementary charges that pass per second, we can calculate the energy supplied per elementary charge by the battery.
#fig("28-12", fig-28-12())[We can measure the energy dissipated as heat in a resistance wire by the temperature rise of the water surrounding the wire. Since the current meter indicates the number of elementary charges that pass per second, we can calculate the energy supplied per elementary charge by the battery.]
// 图来源：CeTZ 重绘（依扫描页）
Now we are in a position to answer the question of how much energy a battery supplies to an electrical circuit. This energy is just the product of $cal(E)$, the EMF of the battery, times the total charge $q$ that is transported:

$ q cal(E) = ("elem. ch.")("joules/elem. ch.") = "joules". $

If no charges are transported the battery supplies no energy.

If instead of the total charge $q$ we know the current $I$, or the rate at which charge is transported, then the rate at which the battery supplies energy is given by $I cal(E)$:

$ I cal(E) = ("elem. ch./sec")("joules/elem. ch.") \
  = "joules/sec". $

The rate at which energy is supplied to a circuit is known as the _power_ supplied. The unit of power 1 joule/sec is called a watt after James Watt, the steam-engine maker. During a time interval $t$, the battery supplies a total energy of $I cal(E) t$; in other words, the energy supplied by the battery is equal to the product of the power and the time.

== Electric Field and Electric Potential

We have used batteries as the ultimate sources of stored energy. That energy is used to concentrate charges, and the electric force fields originating from these concentrations of charge in turn convey the energy to the ions moving between the metal plates or to the electrons moving in metal wires. The electric force fields are set up whenever we concentrate charges, whether we make these concentrations by the action of a battery, by rubbing, or by any other means. We should, therefore, discuss the energy of an elementary charge in an electric force field without restricting the discussions to a particular source of EMF. For this reason we shall now return to the electric force field.

In Section 27-3, we discussed the electric force field produced by a fixed distribution of charges. The electric force field is the pattern/* p.519 */ of electric force that would be exerted by a given distribution of charges on another charged object. In imagination we place this other charge successively at each point in space, and we either measure or compute the force that would be exerted on it at all the different points.

The magnitude and direction of the electric force at any point depend not only on the distribution of the charges exerting the force but also on the charge and position of the body on which the force is exerted. We now define the _electric field_ $arrow(bold(E))$ as the electric force per elementary charge, acting on a positive elementary charge. In other words, the force at any particular point in space on one elementary charge is given by one elementary charge times the electric force $arrow(bold(E))$ arising from all other charges. Hence, the electric force $arrow(bold(F))$ on a body carrying a charge $q$, where $q$ can be any number of elementary charges, is $q$ times the electric field; that is,

$ arrow(bold(F)) = q arrow(bold(E)). $

Because the charge $q$ times the electric field gives the force $arrow(bold(F))$ exerted on that charge, the units of electric field are newtons per elementary charge.

From the vector equation $arrow(bold(F)) = q arrow(bold(E))$ we can see that the electric field is in the same direction as the force on a positive charge, and in the opposite direction from the force on a negative charge. We can picture the electric field with the same lines we drew in Chapter 27 to picture the electric force field exerted by charged bodies, since we drew the force field lines to show the direction of the force exerted on a positive charge. For example, the electric field due to a positive point charge points outward, and the electric field due to a negative point charge points inward.

Suppose we know that a micro-microbalance exerts a force of $3.0 times 10^(-14)$ newton on each elementary charge between its plates. We can say this now in a different way: the electric field between the plates of the microbalance is $3.0 times 10^(-14)$ newton per elementary charge (pointing from the positively charged plate to the negatively charged plate). If a plastic sphere having a charge of two elementary charges is between the plates of this micro-microbalance, the electric force on it is $6.0 times 10^(-14)$ newton, but the electric field of the micro-microbalance is still $3.0 times 10^(-14)$ newton/elem. ch. The electric field depends only on the micro-microbalance and not on the charge of the plastic sphere on which the force is exerted.

The electric field of a micro-microbalance is due to the net effect of all the charges on the plates of the apparatus. Let us consider a much simpler example: the electric field around a body of charge $q_1$ located at a fixed point. Coulomb's law tells us that a body of charge $q_2$, located a distance $r$ away from the first body, will experience a force of magnitude

$ F = frac(k q_1 q_2, r^2) = E q_2, $

so the electric field due to the first body has magnitude

$ E = frac(k q_1, r^2). $

The direction of $arrow(bold(E))$ points outward from the first body if the charge on it is positive, inward if it is negative. Notice that the magnitude of $arrow(bold(E))$ varies from point to point in this case, while it was the same at all points between the plates of the micro-microbalance (since the force on a given charge was the same at all points between the plates). In general, the value of the electric field at a point due to a charged body depends upon where the point is in relation to the body.

As you can see, the electric field is an aid that allows us to say what the force will be on any charge placed at any position. When the field is due to a collection of charges located at one point, the equation for the field is simply a restatement of Coulomb's law. Even when the electric field is produced by charges located at many different points, the vector sum of the Coulomb forces exerted by all the charges on another charge $q$ is equal to $q arrow(bold(E))$.

Although the electric field does not contain any new information, it is a great convenience. At times we can evaluate it without going through the detailed computation of the force based on knowing the magnitude and position of the charges. Later we shall find it even more important. For example, in Chapter 31 we shall discover electric fields that arise in other ways.

We have introduced the electric field here mainly for the purpose of discussing the energy/* p.520 */ of an elementary charge as it moves from one point in space to another. For the simple case of an elementary charge moving from one point to another in the vicinity of the charge $q_1$, we already know a great deal about the energy. We know about this energy because the Coulomb field of force has exactly the same form as the gravitational field of force that we studied in Part III. In Section 24-5 we found that two masses which attract each other with a gravitational force

$ arrow(bold(F)) = G frac(m_1 m_2, r^2), "attractive" $

have a corresponding gravitational potential energy

$ U_g = - G frac(m_1 m_2, r). $

The zero of potential energy is chosen to be at infinite separation, and the minus sign indicates that the potential energy is then negative at any separation $r$. The potential energy is negative because the masses attract each other as indicated.

Now we know that two charged bodies interact with an electric force

$ arrow(bold(F)) = k frac(q_1 q_2, r^2), "repulsive (for like charges)." $

So in exactly the same way, they have an electric potential energy

$ U_e = k frac(q_1 q_2, r). $

There is no minus sign in this expression because charges of the same sign repel, instead of attracting, each other like gravitating masses. The potential energy of two like charges, which has been taken as zero at infinite distance, will have a positive value for any finite value of $r$. The potential energy of two unlike charges is also taken to be zero at infinite separation, but is negative for finite values of $r$, because the charges attract.

Now, since the potential energy when the charge $q_2$ is a distance $r$ from the charge $q_1$ is $k q_1 q_2 \/ r$, then the potential energy per elementary charge due to the electric field of $q_1$ is

$ V = frac(k q_1, r). $

We shall call this potential energy per elementary charge the _electric potential_ $V$ at the distance $r$, or the electric potential drop between $r$ and infinity. If the charge $q_1$ is held in position and $q_2$ is moved from $r$ to infinity under the influence of the Coulomb force alone, it will gain kinetic energy equal to $V q_2$. Since $V$ is the potential energy per elementary charge, it is measured in joules per elementary charge. Like the electric field, the electric potential at a point depends only on the charges producing the field and on the position of the point. However, electric potential is a scalar, not a vector. It is positive when $q_1$ is positive, negative when $q_1$ is negative.

Just as we can work out the electric field $arrow(bold(E))$ throughout space, so we can work out the electric potential $V$ for every point in space. To illustrate this potential field around a positive charge $q_1$ we start by plotting a graph of $V$ versus $r$. To visualize the field of electric potential at all points on a plane through the charge $q_1$, we swing the graph around a vertical axis passing through $r = 0$ (Fig. 28-13). In other words, we swing it around the position of the charge $q_1$. As it sweeps around, the graph generates a potential "hill" whose height above any point on the plane represents the potential at that point. The potential "hill" for a plane passing through a point charge is shown in Fig. 28-14. We shall find this potential "hill" of great value in Chapter 32 when we discuss the motion of one charged particle in the Coulomb field of another.

// FIG 28-13: 线条图（左上方为 $V$–$r$ 曲线（网格状双曲线一支）绕竖直轴旋转示意：顶部画旋转轴与旋转箭头，曲线自轴处陡升向外衰减；下方画一块平面，平面上标 $q_1$ 位置与指向曲线的旋转箭头），印刷页 p.521 左栏顶部；原书图注编号印作 "8-13"（"2" 疑漏印，按 28-13 处理，同 p.513 的 28-9b）；原书图题全文：28-13 A graph of electric potential V versus the distance r from a charge q₁ is rotated around a vertical axis passing through r = 0 in order to create the potential "hill" of Fig. 28-14.
#fig("28-13", fig-28-13())[A graph of electric potential $V$ versus the distance $r$ from a charge $q_1$ is rotated around a vertical axis passing through $r = 0$ in order to create the potential "hill" of Fig. 28-14.]
// 图来源：CeTZ 重绘（依扫描页）
// FIG 28-14: 线条画（三维"势能山"：中央尖峰（近轴处陡峭细高）四周接平坦网格平面，峰身画网格曲面线与中心竖直虚线轴），印刷页 p.521 左栏中部；原书图题全文：28-14 The height of the potential "hill" directly above any point on the plane represents the electric potential at that point on the plane.
#fig("28-14", fig-28-14())[The height of the potential "hill" directly above any point on the plane represents the electric potential at that point on the plane.]
// 图来源：CeTZ 重绘（依扫描页）
We can extend the idea of electric potential to include potentials which are due to more than a single point charge. At any point, the potential $V$ of a system of several point charges is just the algebraic sum of the potentials at that point due to each point charge. The potential "hill" for such a system could be drawn, but it would have a much more complicated surface than that of Fig. 28-14. If a charge $q$ is brought from infinity to any point _P_ and the other charges are prevented from moving, the change in potential energy of the combined system, including $q$, would be $V q$, where $V$ is the potential at point _P_. Sometimes we are interested in knowing how the potential energy of a system changes as a charge is moved from one point to another within the system. Now, the Coulomb force/* p.521 */ between each pair of charged bodies depends not on the individual positions of the bodies, but only on the separation between them. We saw in Chapter 24 that, for forces of this type, the change in potential energy of the system as one of the bodies moves along any path from some point _A_ to another point _B_ depends only on the positions of _A_ and _B_, and not on the particular path (Fig. 28-15). Suppose we nail down all of the charges in the system but one, of size $q$, and let it move from _A_ to _B_. Then the change in electric potential energy, equal to the potential energy when $q$ is at _B_ minus the potential energy when $q$ is at _A_, is just $q$ times the difference between the electric potentials at the points _B_ and _A_ due to all of the other charges. Thus,

$ Delta U = q (V_B - V_A). $

The quantity $(V_B - V_A)$ is called the _electric potential difference_ between points _B_ and _A_ in the field of all the nailed-down charges.

For example, suppose that in a Millikan experiment a positive elementary charge gains a kinetic energy of $5.0 times 10^(-17)$ joule as it is accelerated from the positive plate to the negative plate. This tells us that the electric potential difference between the plates is $5.0 times 10^(-17)$ joule/elem. ch. Since the charge has gained kinetic energy and the system has lost potential energy, the potential at the negative plate is lower than the potential at the positive plate. The potential falls from the positive plate to the negative plate. If the charge were to move from the negative to the positive plate, on the other hand, it would be moving to a region of higher potential. A positive charge acted upon by the Coulomb force alone would decelerate and lose kinetic energy, while the potential energy of the system would increase.

// FIG 28-15: 照片（灰底：多条白色弯曲轨迹线自左下 _A_ 附近蜿蜒延伸至右上 _B_，部分轨迹端部带箭头，示同一电荷在电场中的不同路径），印刷页 p.521 右栏下部；原书图题全文：28-15 When a charge moves from a point A to a point B in an electric field produced by nailed-down charges, the change in potential energy does not depend on what path the charge takes.
#fig("28-15", image("/books/pssc-physics-2e/figures/fig28-15.png", width: 100%))[When a charge moves from a point _A_ to a point _B_ in an electric field produced by nailed-down charges, the change in potential energy does not depend on what path the charge takes.]
// 图来源：扫描裁剪 p.521
// p.522
== Batteries, Volts, and Amperes

In Section 28-5 we looked at some of the evidence that batteries supply a definite amount of energy per elementary charge, but we did not examine why or how the battery maintains a constant EMF. Although we shall not attempt a detailed explanation here, we shall try to get a crude idea of how this comes about.

Batteries are made by connecting a large number of electrochemical cells in series. In a single electrochemical cell charges are forced onto the terminals against the electric repulsion of the charges already present. Their electric potential energy is thus increased. This increased potential energy of charges at the terminals is supplied by chemical energy released in chemical reactions between the constituents of the cell. In each individual chemical reaction the chemical potential energy is reduced a definite amount. Also because each individual chemical reaction involves a definite number of atoms or ions moving across the cell, this particular amount of energy is used to push a definite number of elementary charges up the electrical hills at the terminals. Therefore the cell gives a fixed energy per elementary charge. Also, a battery of cells in series gives an energy per elementary charge in direct proportion to the number of cells.

As long as the chemical composition and the positions of the constituents of a cell stay substantially the same, each individual chemical reaction is just like every other one. So a fixed EMF is maintained. When too much charge has been transferred, however, too many chemical reactions have taken place, and the composition of the cell is changed.

Then the cell no longer provides the same chemical reactions with the same ions moving through the same distances. The EMF falls off and we say that the battery has run down. In some cells, by forcing a current to pass in the opposite direction, we can reverse the chemical reactions, thus "recharging" the battery. Here "recharging" means restoring the chemical energy. We do not change the electrical charge of the battery.

The reactions that go on in electrochemical cells of many different kinds transfer about the same number of joules per individual chemical reaction (the same number of joules per elementary charge), in many cases about 1 or $2 times 10^(-19)$ joule per elementary charge. It is therefore convenient to use a practical unit of EMF of about this size. The practical unit that is commonly used is called the _volt_. We define the volt as $1.60 times 10^(-19)$ joule per elementary charge. A flashlight dry cell, for example, gives 1.5 volts or $2.4 times 10^(-19)$ joule per elementary charge; and, as we know, the 90-volt balancing battery gives $90 times 1.6 times 10^(-19) = 1.4 times 10^(-17)$ joule per elementary charge.#footnote[We have defined the volt as $1.60 times 10^(-19)$ joule per elementary charge. Often the practical unit of current is defined first, and the volt is defined in terms of it. As we shall see later, the two definitions agree.]

We have defined the volt as a certain number of joules per elementary charge. Thus if we want to measure the number of volts supplied by a given battery, we must perform an experiment using this battery to provide energy to a measured number of charges. However, we need to do this only once, because we can keep our calibrated battery as a standard, just as we can keep a good meter stick on hand to use in distance measurements. (Prescriptions for making standard cells, the Weston cell for instance, will be found in treatises on electricity.)

Using the volt as the unit of EMF will prove convenient not only in practical work dealing with electrochemical cells or batteries, but also in studying the fundamental structure of atoms. The chemical reactions which transfer a few volts—a few times $1.6 times 10^(-19)$ joule per elementary charge—are rearrangements of the structure of atoms and molecules. The energy required to pull out an electron or to move one around from one atom to another is therefore about a volt times an elementary charge. For this reason, physicists often state energies in electron volts. These are parcels of $1.6 times 10^(-19)$ joule, and they are of just the right size to measure the energies of individual chemical reactions or the energies required to ionize individual atoms. In the box we have estimated the energy needed to ionize an atom, and it is a reasonable number of electron volts.

We chose our basic unit of EMF, the joule per elementary charge, so that, when the charge is measured in numbers of elementary charges, $q cal(E)$ gives the energy in joules. We would like to con/* p.523 */tinue to measure the energy in joules even when we shift the unit of EMF to the practical unit, the volt (or $1.60 times 10^(-19)$ joule per elementary charge). We therefore introduce a new unit of charge. We design the new unit, the coulomb, so that one coulomb times an EMF of one volt gives one joule.

$ (1 "coul")(1 "volt") = 1 "joule". $

Since 1 volt is $1.60 times 10^(-19)$ joule per elementary charge, this is

$ (1 "coul")(1.60 times 10^(-19) thin "joule/elem. ch.") = 1 "joule". $

Consequently,

$ 1 "coulomb" = frac(1 thin "joule", 1.60 times 10^(-19) thin "joule/elem. ch.") \
  = 6.25 times 10^18 thin "elem. ch." $

The unit of current that goes along with this unit of charge is called an _ampere_. An ampere is a flow of charge of 1 coulomb per second. Therefore 1 ampere = $6.25 times 10^18$ elementary charges per second.

When we deal with light bulbs or electric irons the ampere is a more convenient unit of current than the basic current unit of one elementary charge per second. The current that runs an ordinary light bulb is about an ampere. It would be clumsy to say that the lamp current is about $10^19$ elementary charges per second. Most current meters are calibrated in amperes, that is, in units of $6.25 times 10^18$ elementary charges per second. The common name for a current meter is an ammeter.

The volt and the ampere are designed to fit together in the same way that the joule per elementary charge fits with a current measured in elementary charges per second.

In other words, when the current is measured in elementary charges per second and the EMF in joules per elementary charge the power is $I cal(E)$ watts. In just the same way, if we measure the current in amperes (coulombs per second) and the EMF in volts (joules per coulomb), the power $I cal(E)$ again is given in watts. The practical units fit together in the same way as the natural units, because we have designed the coulomb so that, when a charge of 1 coulomb moves through an EMF of 1 volt, a joule of energy is transferred.

// 加框栏目 ELECTRON VOLTS AND ATOMS 原书印于 p.523 右栏（整栏框内文字），此处按 #sidebar 呈现（同 p.510 的做法）。
#sidebar[
  #align(center)[ELECTRON VOLTS AND ATOMS]

  We can see that the volt ($1.6 times 10^(-19)$ _joule per elementary charge_) and the electron volt ($1.6 times 10^(-19)$ _joule_) are of the right size for atomic affairs by computing the electric potential energy of an electron at the outside of an atom. Since atoms are neutral, such an electron must be acted on by the electric force from one positive elementary charge at about the distance given by the atomic radius. For hydrogen it is the force exerted by the proton. We know that atomic dimensions are in the range of an angstrom, that is $10^(-10)$ meter. Then since the charges are of opposite sign and each is one elementary charge in magnitude, the electric potential energy is

  $ U_e = k frac(q_1 q_2, r) \
    = frac((2.3 times 10^(-28) thin frac("newton-m"^2, ("elem. ch.")^2)) (1 "elem. ch.")(-1 "elem. ch."), 10^(-10) thin "m") \
    = -2.3 times 10^(-18) thin "joule". $

  This energy may not be the only energy. For instance, in a planetary model, as we know from Chapter 24, the kinetic energy of the electron is half as great and, of course, positive. But in any case this electric potential energy gives us an estimate of the order of magnitude of the energy we must supply in order to take the electron away from the atom. Therefore, the binding or ionization energy of an atom is of the order of $10^(-18)$ joule. Since electron volts are $1.6 times 10^(-19)$ joule at a throw, this estimate is about 6 electron volts. The actual amount of energy necessary to ionize an atom depends on the kind of atom, but it runs from about 2 to about 20 electron volts. This indicates that the electric forces holding the atom together account for the energy necessary to rearrange or pull apart the electric particles of which it is made.
]

Motors, light bulbs, and other electrical ap/* p.524 */pliances are usually designed to use energy at a particular rate. The power, which is the energy they consume per unit time, is usually specified; and so is the voltage at which they will use this power. From the power and the voltage you can determine what current they will draw. For example, a 60-watt, 110-volt light bulb will draw a current of $frac(60,110) = 0.545$ ampere when an EMF of 110 volts is placed across its terminals.

Although the volt is a convenient unit of EMF and the ampere is a convenient unit of current, the coulomb turns out to be an appallingly large unit of charge. If two charges, each one a coulomb, are placed a meter apart, the force between them is about ten billion newtons. When dealing with the forces between charges, therefore, it is often more convenient to use the microcoulomb ($10^(-6)$ coulomb) as the unit of charge. A toy balloon charged by being rubbed on a woolly sleeve might have a charge of a few tenths of a microcoulomb.

== Status Report

In this chapter we have considered charges that move and energy transferred under the influence of the Coulomb forces exerted by charges at rest. In Section 28-4, we found that as long as the charges exerting the force were at rest, the electric force on a moving charge is the same as the force on a charge standing still at the same position. Because the Coulomb forces depend only on the separations between the charges, there is a well-defined electrical potential energy.

Except for the forces exerted by batteries or generators, in this chapter we have used only the same electric forces that we had studied in the last chapter. Now in considering the forces, two problems remain. In the first place, what can we say about the forces on charges moving through batteries and generators, the forces that apparently move the charges against the Coulomb forces exerted by the concentrations of charge standing still? Secondly, what happens when a charge exerting a force on another charge is itself in motion?

In Chapter 30 we shall see that Coulomb's law does not adequately describe the force between two charged particles when both of the particles are moving. Then we find that in addition to the Coulomb force, a new force appears—a force that depends upon the motions. This additional force is of great practical importance, for it runs most of our electrical machinery. Furthermore, as we shall see in Chapter 31, this same additional force is responsible for the EMF of electric generators. Finally we are left with the forces and the EMF's supplied by batteries. As we have indicated here, their explanation can be given only in terms of the energy transfers taking place in chemical reactions. In other words, the energy supplied by a battery can be understood only when we look inside the atoms. We shall just be able to start examining the internal energy of atoms in the last chapter of the book.

In the next chapter, we shall look in more detail at energy flow and electric currents. We shall be especially concerned with the application of these ideas to electric circuits.

// p.524 章末栏目：FOR HOME, DESK, AND LAB 从本页右栏开始（习题 1–30 跨 p.524–527；p.525–527 页眉均为 FOR HOME, DESK, AND LAB，章末无独立 Problems 标题，习题全部并入本栏目）。
#sidebar[
  #block(sticky: true)[#align(center)[#text(size: 1.15em, weight: "bold")[FOR HOME, DESK, AND LAB]]]

  + #short-problem("28-1")[Suppose we use two 90-volt batteries in the apparatus of Fig. 28-1, and use doubly charged ions: what energy will each ion have when it hits the negative plate? (Section 1.)]

  + Two large parallel metal plates, 6.2 cm apart in a vacuum tube, are connected to the terminals of two 90-volt batteries in series. A doubly charged oxygen ion starts from rest at the surface of one plate and is accelerated across to the other plate. \
    #h(1em)\(a) With what kinetic energy $frac(1,2) m v^2$ does the oxygen ion crash into the other plate? \
    #h(1em)\(b) If the ion starts halfway between the plates, with what kinetic energy does it hit the negative plate?

  + #short-problem("28-1")[If singly charged helium ions were put through the apparatus of Fig. 28-4, what would be the time of flight? (Section 1.)]

  + In a time-of-flight experiment like that described in this chapter, you have adjusted the sweep circuit of the oscilloscope so that the beam moves across the tube in 0.5 sec. The total length of the trace made in that time is 10 cm. The contact points on the track for the rolling ball are 1.2 m apart. If the spikes on the oscilloscope trace are 8.0 cm apart, what is the speed of the ball?

  + In the apparatus used to measure the mass of the positive hydrogen ion (proton) of Section 28-1,/* p.525 */ you use a source of heavy hydrogen and observe a spike which corresponds to ions arriving with a time of flight 1.4 times that of the usual positive hydrogen ions. \
    #h(1em)\(a) What is their mass if they are singly charged? \
    #h(1em)\(b) If doubly charged? \
    #h(1em)\(c) Could they be singly charged helium ions? Doubly charged helium ions? \
    Remember that the mass of a helium atom is 4 atomic mass units, and the mass of a hydrogen atom 1 atomic mass unit.

  + #short-problem("28-2")[If $2 times 10^16$ pairs of singly charged ions are produced per second and reach the plates of Fig. 28-10 without recombining, what is the current in the battery connected to the plates? (Section 2.)]

  + #short-problem("28-2")[A poorly made diode tube has considerable residual gas left inside. When the filament is heated and a battery connected between filament and anode, there is a current within the tube consisting of both electrons and positive ions. Consider a plane close to the filament. In each second, $3.0 times 10^16$ electrons are emitted by the filament and move across the plane toward the anode. Also, $0.6 times 10^16$ singly charged positive ions per second pass through this surface in the opposite direction. What is the current through the plane? (Section 2.)]

  + You ionize some gas between parallel metal plates, making equal numbers of negative and positive ions in every small volume between the plates. There is a battery and a current meter connected in series with the plates, and a steady current is flowing through the circuit. The positive plate is on the left, and the negative on the right. \
    #h(1em)\(a) In what direction do you expect the electric current to go between the plates? \
    #h(1em)\(b) If the current meter measures $10^16$ elementary charges per second, how many positive elementary charges are brought per second by the ions coming to the negative plate? \
    #h(1em)\(c) How many negative elementary charges are coming per second to the negative plate? \
    #h(1em)\(d) In one second, how many positive ions cross to the right through a plane halfway between the plates?

  + You are given some metal wire, batteries, and a calibrated current meter. How can you calibrate a second current meter?

  + You are given a half dozen identical current meters, one of which has a single calibration point—that is, a mark correctly indicating when a 1-ampere current (a current of $6.25 times 10^18$ elementary charges per second) is passing through it. You also have a few batteries and a large number of identical metal wires. Answer the following questions to complete the calibration of the current meter. \
    #h(1em)\(a) Assume you have marked a number of current meters to read 1 ampere. Then you connect three as in Fig. 28-16. Explain how you can get a 2-ampere calibration point on one of them. \
    #h(1em)\(b) Make sketches showing how to connect the current meters in order to mark one scale at 3 and 4 amperes. \
    #h(1em)\(c) How would you connect the current meters so as to calibrate one of them to read $frac(1,2)$ and $frac(1,3)$ amperes? (Use sketches.)

    // FIG 28-16: 线条图（方框内：顶部三只圆形电流表经导线互连（两只居上、一只在左下），标注 identical wires（两处，箭头指导线）与 current meters（箭头指表）；下方接锯齿形电阻（标 uniform coil of resistance wire），电阻两端经导线接到电池盒），印刷页 p.525 右栏中部；原书图题全文：28-16 For Problem 10.
    #fig("28-16", fig-28-16())[For Problem 10.]
    // 图来源：CeTZ 重绘（依扫描页）
  + #short-problem("28-3")[When $3.00 times 10^22$ atoms of aluminum are deposited in the apparatus of Fig. 28-11, how many atoms of copper will be deposited? (Section 3.)]

  + A current meter has been built and you want to calibrate its scale. It is connected in series with an electrolytic cell containing a solution of silver nitrate ($"Ag"^(+) "NO"_3^(-)$) and a battery. A steady current which deflects the meter to the upper part of the scale flows for half an hour. At the end of this period, it is found by weighing that the negative electrode has 1.92 gm of silver deposited on it. \
    #h(1em)\(a) How many elementary electric charges per second passed through the circuit? (_Note:_ A mole of silver has a mass of 108 grams.) \
    #h(1em)\(b) What would you do to complete the calibration of the instrument?

  + #short-problem("28-4")[A doubly charged ion is accelerated from rest by a force of $3.10 times 10^(-15)$ newton over a distance of 9.3 millimeters. How much kinetic energy does the ion gain? (Section 4.)]

  // p.526
  + #short-problem("28-4")[Other measurements on the ion of the previous problem, after it had been accelerated, show its momentum to be $1.24 times 10^(-21)$ kg meters/second. What is the mass of the ion? (Section 4.)]

  + In Fig. 28-17, electrons emitted at _F_ are accelerated toward _B_. \
    #h(1em)\(a) How much energy will the electrons have which hit plate _B_? \
    #h(1em)\(b) What is the electric field between _A_ and _B_ and between _B_ and _C_? \
    #h(1em)\(c) Some will travel through the hole in _B_. Where will they go?

    // FIG 28-17: 线条图（方框内：三块竖直金属板 _A_、_B_、_C_，顶部标板间距 1.0 cm（_A_–_B_）与 0.5 cm（_B_–_C_，双向箭头）；左侧画灯丝 _F_（两根引线）；下方两只电池盒分别标 100 volts 与 200 volts，接线上标 +、− 极），印刷页 p.526 左栏中部；原书图题全文：28-17 For Problem 15.
    #fig("28-17", fig-28-17())[For Problem 15.]
    // 图来源：CeTZ 重绘（依扫描页）
  + With the same apparatus as in Problem 2, how many doubly charged oxygen ions would have to go from the positive plate to the negative plate before that plate is heated up by one joule by the dissipation of kinetic energy of the ions?

  + Suppose the doubly charged ions in the last problem were made by ripping electrons off oxygen atoms located halfway between the plates. Then the oxygen ions are accelerated in one direction and the electrons are accelerated in the opposite direction from the midpoint between the plates. How much energy will the electrons have dissipated heating the positive plate in the time that one joule is dissipated at the negative plate?

  + What evidence do you have that all elementary charges are the same? Be prepared to discuss it in class.

  + #short-problem("28-5")[Three 90-volt batteries are connected in series across two parallel plates 1.00 mm apart. What is the force on an elementary charge between the plates? (Section 5.)]

  + #short-problem("28-5")[A battery with an EMF of $2.9 times 10^(-17)$ joule/elementary charge is transporting charge at the rate of $6.0 times 10^16$ elementary charges/second. What is the power supplied by the battery? (Section 5.)]

  + #short-problem("28-6")[A single elementary charge is now at a distance $r$ from a fixed charge $q$. If the elementary charge is allowed to move freely away under the repulsion of the Coulomb field, what will be its kinetic energy at a very large separation? (Section 6.)]

  + #short-problem("28-6")[An excess of $1 times 10^10$ negative elementary charges is placed on a small object. What would be the electric field and electric potential at a point 0.5 m away? (Section 6.)]

  + (a) Find the electric and the gravitational forces on an electron and a proton between two large parallel metal plates, 20 cm apart. The potential difference between the plates is maintained by 20,000 volts' worth of battery. The plates are horizontal; consider the upper plate positive. \
    #h(1em)\(b) Move the particles up 1 cm. What are the forces now? \
    #h(1em)\(c) What are the changes in gravitational potential energy and in electric potential energy in this motion?

  + In nuclear fission, the nucleus of an atom of uranium 238 sometimes breaks into just two fragments, owing to the Coulomb force of repulsion between its protons. Imagine that the split has just happened, and the two fragments are still touching each other (roughly $10^(-14)$ m apart, center-to-center) and at rest. Find their total kinetic energy when they are very far apart, if one has $Z_1 = 42$ elementary charges and the other has $Z_2 = 50$ elementary charges. Give your answer in joules and in millions of electron volts (Mev).

  + (a) Two protons are released from rest $10^(-10)$ m apart. What will their kinetic energy be at large separation? \
    #h(1em)\(b) Suppose one of the protons is nailed down. What will the kinetic energy be at large separation?

  + Two vertical metal plates stand parallel to each other (Fig. 28-18). Both are mounted on insulating bases, but plate _A_ is bolted to the table and plate _B_ is set on a Dry Ice puck so that it can move freely. They are connected by an insulating spring which can be either stretched or compressed. \
    #h(1em)\(a) Plate _B_ is held fast in such a position that/* p.527 */ there is no force exerted by the spring, and the two plates are charged by connecting them to a battery. The battery is disconnected and plate _B_ is let go. Describe the motion qualitatively but in detail. \
    #h(1em)\(b) Can you think of a purely mechanical system which behaves in the same way?

    // FIG 28-18: 线条图（方框内：两块竖直金属板 _A_、_B_，顶端由螺旋弹簧（线圈）连接，各自立在水平底座上，右底座上画一小矩形块（干冰盘），底部为台面横线），印刷页 p.527 左栏下部；原书图注编号印作 "8-18"（"2" 疑漏印，按 28-18 处理，同 p.513 的 28-9b、p.521 的 28-13）；原书图题全文：28-18 For Problem 26.
    #fig("28-18", fig-28-18())[For Problem 26.]
    // 图来源：CeTZ 重绘（依扫描页）
  + Two identical charges $q$ are nailed in place on the $y$ axis, equal distances $a$ above and below the origin of coordinates. \
    #h(1em)\(a) Find an expression for the potential energy due to the interaction of an elementary charge on the $x$ axis, a distance $x$ from the origin, with one of the nailed-down charges; with both of the nailed-down charges. \
    (_Note:_ Measure the potential energy with the zero chosen when the elementary charge is at infinity. Express your answer in terms of the constant $k$ in Coulomb's law, the distances $a$ and $x$, and the charge $q$.) \
    #h(1em)\(b) What would be the potential energy due to the interaction of the elementary charge if the two nailed-down charges were equal and opposite?

  + #short-problem("28-7")[A battery connected to an electric heater supplies $3.12 times 10^19$ elementary charges per second and produces an output of 60 joules per second (watts). What is the EMF of the battery in joules per elementary charge? In volts? (Section 7.)]

  + #short-problem("28-7")[What is the current in amperes when $3.12 times 10^19$ elementary charges per second flow in a circuit? (Section 7.)]

  + #short-problem("28-7")[In Problem 27 of Chapter 24, we found that the binding energy of the electron to the proton was $2.3 times 10^(-18)$ joule. How many electron volts is this? (Section 7.)]
]

// p.527（FURTHER READING 在原书 p.527 右栏；习题图 28-18 在 p.527 左栏，已随题 26 放置）
=== FURTHER READING

These suggestions are not exhaustive but are limited to works that have been found especially useful and at the same time generally available.

MacDONALD, D. K. C., _Near Zero_. Doubleday-Anchor, 1961: Science Study Series. (Chapter 3)

MAGIE, WILLIAM FRANCIS, _A Source Book in Physics_. McGraw-Hill, 1935. Extract from Faraday's paper of 1834 on laws of electrolysis. (Pages 492–498)
