= Heat, Molecular Motion, and Conservation of Energy
#import "/common/series.typ": *
#import "/books/pssc-physics-2e/figures/ch25-figures.typ": *

// 本章脚注原书用 * 编号（同 ch23 的处理）。
#set footnote(numbering: "*")

// p.444
A book slides along a table and comes to rest; energy seems to have disappeared, but the book and the table are slightly warmer. We fill a tire with a bicycle pump, doing a lot of work which does not seem to show up in any of the usual forms of mechanical energy, but the air and the tire and especially the pump do seem to heat up. We crush some ice in a bag by hitting it many times with a hammer; this time we do a lot of work and do not get a temperature increase, but we do find that some ice has melted as a result of our pounding. You could make a long list of such cases in which the work done on a system does not seem to balance with the changes in the mechanical energy of the system; the mechanical energy just seems to slip away. But in all such cases, if we look hard enough and measure carefully enough, we find that some other properties of the system have changed. We shall show that these changes can be related to energy in forms other than those we have yet considered, and that with these additional forms of energy included, we shall be able to retain the idea that energy is conserved.

We probably agree that a complete description of a physical system requires more than a statement of its bulk mechanical properties. In addition to its mass, momentum, kinetic energy, potential energy, and the like, we should also describe the temperature, chemical composition, state of aggregation (whether solid, liquid, or gas), etc. When we have specified all of these properties, we say that we have defined the _state_ of the system. Now, when some mechanical energy disappears and we simultaneously observe that some other property of the system—for example, the temperature—changes, we see that the state of the system has changed. We may well suspect that, in addition, some "internal" form of the energy of the system could have changed in such a way that there is an overall energy balance. In order to check up on this, we must learn not only to recognize when energy has been stored internally by the system; we must also set up an accurate way of keeping a balance sheet on the energy. Then, if energy really is conserved, we shall expect to find that the total energy going into the system is just equal to the energy stored internally plus the/* p.445 */ energy that comes back out of the system, perhaps in some other form. We must also look to see whether there are other means besides mechanical work for transmitting energy across the boundaries of a system. We shall find that heat flow due to a temperature difference is such a means, that it can be measured quantitatively, and that it is equivalent to mechanical work in producing changes in the internal energy of a system.

== Gas Pressure

We shall begin by reexamining a fairly simple system—the model of a gas developed in Chapter 9—and this time we use our knowledge of dynamics to give us more insight into the connections between molecular motion, pressure, temperature, and energy balance.

When we developed the molecular model of a gas, we found that the model of moving molecules bombarding the walls of a container related the pressure of a gas to the number, speeds, and masses of the molecules. We now want to find the detailed form of this relation.

Let us start with a particularly simple and perhaps unrealistic model, and gradually improve on it as we learn more about its behavior. Consider a single molecule approaching a wall, moving straight at it with velocity $overline(v)$. If the molecule has mass $m$, its momentum is $m overline(v)$. If we assume that the molecule stops when it hits the wall, all of its momentum will be transferred to the wall. The wall is given an impulse $m overline(v)$.

Now consider a small time interval $t$ during which $n$ such molecules hit the wall. The total impulse perpendicular to the wall is $m overline(v) n$. If the number $n$ of colliding molecules is great enough, the wall responds as if to a steady force. This force multiplied by the time $t$ is just another way of expressing the total impulse. Consequently,

$ overline(F) t = m overline(v) n. $

From this equation we see that the magnitude of the average force is

$ F = frac(m v n, t). $

We want to relate the force from this stream of molecules bombarding the wall to the force exerted on an area of wall by the molecular bombardment of a gas. For this purpose we wish to know how many molecules there must be in the little region of space near the wall to provide the bombardment we just considered (Fig. 25-1). We can find out by finding the volume near the wall from which the $n$ molecules came.

Suppose that the molecules land on an area $A$ of the wall. Then all of them must have come from a little volume with the base $A$ and altitude $v t$. No molecule which started out at the beginning of time $t$ any farther away can have reached the wall, because $v t$ is the distance the molecules travel in time $t$, and if they start farther away they will fail to arrive in the time $t$. All the molecules that started out at any distance less than $v t$ must have reached the wall, because they will go the shorter distances from their initial positions to the wall in less than time $t$. We can conclude, therefore, that at the beginning of the time interval $t$, the $n$ molecules must have occupied the volume $v t A$. The number of molecules per unit volume that provide this bombardment is, therefore,

$ frac("number", "volume") = frac(n, v t A). $

In a gas at uniform temperature, every identical volume of reasonable size contains almost the same number of molecules. If the gas is in a container, the number of molecules per unit volume is given by the total number of molecules $N$ divided by the volume $V$ of the container. In our model of a gas, therefore,

$ frac(n, v t A) = frac(N, V), $

and

$ n = v t A frac(N, V). $

This equation relates the number of molecules $n$ bombarding the wall area $A$ in time $t$ with the number of molecules per unit volume in a gas. It provides the connection for which we were looking. When we put this expression for $n$ into the equation $F = m v n / t$ for the force on the area $A$ of the wall, we obtain

$ F = frac(m v, t)(v t A frac(N, V)) = m v^2 A frac(N, V). $

// p.446
The average force per unit area is called the pressure $P$. According to our simplified gas model, then, the pressure is given by

$ P = frac(F, A) = m v^2 frac(N, V). $

This is the kind of result we want. The last equation expresses gas pressure in terms of the number of molecules per unit volume and the kinetic energy per molecule.

In order to simplify our computations, we have assumed that molecules stop when they hit the wall. In making a model of the behavior of gases this assumption is unrealistic. A molecule may stick to the wall for a while, but certainly a number of molecules must move away from the wall just equal to the number that move toward it. Otherwise the container will soon be emptied of gas. Indeed not only must an equal number of molecules move away from the wall but they must move away from the wall with equal but opposite momentum. If, for example, they went back into the gas moving more slowly, the energy of molecular motion of the gas would decrease. This would happen only when energy is flowing out of the gas, not when the behavior of the gas remains the same.

We can now improve our model of a gas by considering the molecules leaving the wall as well as those that come toward it. For every molecule that brings momentum $m overline(v)$ to the wall, another molecule leaves with a momentum that is exactly equal in magnitude but opposite in direction. Consequently, the impulse on the wall is twice what we have assumed; and, therefore, compared with our first calculation, the pressure is also twice as great. At the same time, however, the number of molecules per unit volume in the gas must also be twice what we computed. In a little volume of the gas next to the wall, in addition to the

// FIG 25-1: 线条图（(a) 分子射向墙面 A 的箭头群与虚线轨迹，标 "area A of wall"；(b) 墙前虚线矩形内的点群与箭头，下方标 vt 距离），印刷页 p.446 右栏（(a) 在左栏下部）；原书图题全文：25-1 (a) The molecules move toward the wall with velocity v. From what volume do the molecules come that reach the area A of the wall in time t? (b) The dots show the original positions of the molecules. The arrowheads show how far they get in time t—unless they hit the wall. Notice that all the molecules starting within the distance vt of the wall hit it. All those starting farther away do not get to the wall in time t. Therefore those molecules reaching the wall come from a volume of base A and height vt.
#fig("25-1", fig-25-1())[(a) The molecules move toward the wall with velocity $v$. From what volume do the molecules come that reach the area $A$ of the wall in time $t$? (b) The dots show the original positions of the molecules. The arrowheads show how far they get in time $t$—unless they hit the wall. Notice that all the molecules starting within the distance $v t$ of the wall hit it. All those starting farther away do not get to the wall in time $t$. Therefore those molecules reaching the wall come from a volume of base $A$ and height $v t$.]

// p.447
molecules we have considered which are coming toward the wall, there is an equal number of molecules now leaving the wall. In all there are twice as many molecules per unit volume.

Now look back at our equation for the pressure. When we double the pressure _and_ double the number of molecules per unit volume, we need make no change in the equation. Consequently,

$ P = m v^2 frac(N, V) $

gives the pressure of a gas of molecules bouncing back and forth between the two walls in a container. It expresses the pressure according to a rather good model of a gas.

In a moment we shall make the model even better, but we already find in this model all the features we discussed in Chapter 9. Briefly, the pressure is proportional to the number of molecules per unit volume $N / V$ and to the kinetic energy $m v^2 / 2$ of each molecule. This result agrees with Boyle's law and with the idea that the Kelvin temperature is proportional to the kinetic energy. At a given temperature, then, $m v^2$ has the same value for all kinds of molecules. Consequently, the model predicts that the pressure is proportional to the number of molecules and inversely proportional to the volume they occupy, regardless of the nature of the gas. This is just what we found for real gases as long as the molecules are far apart.

In establishing the relation

$ P = m v^2 frac(N, V), $

we have introduced all the essential factors in a molecular model of gas pressure. However, there are two final improvements we shall make in the model: we shall make the molecules move about in all directions instead of confining them to motion perpendicular to the walls and we shall allow them to have different speeds instead of assuming that all move at the same speed.

In a gas it is the random thermal motions of the molecules that bring them to the walls. The molecules go into the wall at all angles, not just perpendicularly. The net effect (as we show in the box) is to replace $m v^2$ by $frac(1,3) m v^2$. In a manner of speaking, only $frac(1,3)$ of the molecular motions are perpendicular to the wall—the other $frac(2,3)$ are parallel to the wall at right angles to each other. Consequently, the gas pressure is

$ P = frac(1,3)(m v^2) frac(N, V). $

Now since $frac(m v^2, 2)$ is the kinetic energy $E_K$,

$ frac(1,3) m v^2 = frac(2,3)(frac(m v^2, 2)) = frac(2,3) E_K. $

We can, therefore, write our expression for the pressure as

$ P = frac(2,3) E_K frac(N, V). $

This equation says that the pressure is $frac(2,3)$ of the kinetic energy of a molecule times the number of molecules per unit volume. This form of the equation emphasizes the role of the molecular kinetic energy in determining the pressure.

Finally, in a gas the molecular speeds are not all the same and the molecules may have different masses. Here, however, the last equation tells us what to do. It says that on a long enough average each molecule contributes to the pressure in proportion to its kinetic energy. The same equation will therefore tell us the pressure if we interpret $E_K$ as the kinetic energy per molecule _averaged_ over all the molecules. The average times the number is the same as adding together the contributions of the individual molecules.

We should be careful to say that the kinetic energy involved is the kinetic energy associated with motions of the centers of mass of the molecules. It is not the kinetic energy of the motion of the parts of the molecule vibrating or rotating about the center of mass. We can see that only the kinetic energy of center-of-mass motion is in question by remembering that the $m v^2$ arises from the momentum $m v$ of each molecule times the speed $v$ bringing the molecules to the wall. It is the speed of the molecules moving toward the wall that determines how many get to the wall per second and how big an impulse each gives the wall. This is the center-of-mass motion, and the gas pressure therefore depends on the average kinetic energy in this motion.

// p.448
#sidebar[
  #align(center)[*TAKING ACCOUNT OF THE RANDOM DIRECTIONS OF MOLECULAR MOTION*]

  In Section 25-1 we show that a stream of molecules hitting a wall head on exerts a pressure on the wall

  $ P = m v^2 frac(N, V). $

  When the wall is bombarded by molecules coming at it in all directions, the pressure is

  $ P = frac(1,3) m v^2 frac(N, V). $

  We can account for the extra factor $frac(1,3)$ in the case of bombardment in all directions as follows: First, the components of molecular momentum parallel to the wall lead to no force on the wall. This is true because along every line parallel to the wall equal numbers of molecules move in opposite directions. And therefore equal numbers of molecules hit the wall with parallel components in one direction and with parallel components in the opposite direction. Now that we are rid of the parallel components, we look at the perpendicular components. In place of the momentum $m v$, we must now use the component $m v_perp$; and in place of $v$ for the speed which brings molecules to the wall, we must use $v_perp$. Therefore in place of $m v^2$ we must now have $m v_perp^2$. In other words, the square of one component of the velocity replaces the square of the velocity.

  In the gas the velocities of the molecules must point equally often in all directions. We must therefore find the relation of the average of the square of the particular component $v_perp$ to the square of the vector $v$ when the vector points equally often in every direction. This can be done by expressing $v^2$ in terms of the squares of its components along three rectangular directions, say $x$, $y$, and $z$, where we have chosen $z$ as the direc-

  // FIG 25-2: 线条图（三维直角坐标 x、y、z 与速度矢量 v 的分量分解：v_x 沿 x、v_y 沿 y、v_z 竖直虚线，v_∥ 在 xy 面内，阴影直角三角形带竖直细线填充），印刷页 p.448 框内右部；原书图题全文：25-2 By the Pythagorean theorem, in the shaded right triangle v² = v∥² + vz². And v∥² = vx² + vy² by using the same theorem on the right triangle with sides vx, vy, and v∥. Therefore, v² = vx² + vy² + vz².
  #fig("25-2", fig-25-2())[By the Pythagorean theorem, in the shaded right triangle $v^2 = v_parallel^2 + v_z^2$. And $v_parallel^2 = v_x^2 + v_y^2$ by using the same theorem on the right triangle with sides $v_x$, $v_y$, and $v_parallel$. Therefore, $v^2 = v_x^2 + v_y^2 + v_z^2$.]

  tion perpendicular to the wall. As Fig. 25-2 shows, $v^2 = v_x^2 + v_y^2 + v_z^2$. Now, when $v$ points equally often in all directions, the average values of $v_x^2$, $v_y^2$, and $v_z^2$ must all be the same: that is, $overline(v_x^2) = overline(v_y^2) = overline(v_z^2)$, where the bar means "average." Thus

  $ v^2 = overline(v_x^2) + overline(v_y^2) + overline(v_z^2) = 3 overline(v_z^2). $

  And since $v_perp = v_z$,

  $ v^2 = 3 overline(v_perp^2) quad "or" quad overline(v_perp^2) = frac(1,3) v^2. $

  This factor $frac(1,3)$ between $overline(v_perp^2)$ and $v^2$ accounts for the difference between the pressure of a stream of molecules hitting a wall head on and the pressure of molecules hitting a wall from all directions. Since the molecules in a gas move in all directions, the gas pressure is $P = frac(1,3) m v^2 frac(N, V)$.
]

// p.449
== Temperature and Molecular Kinetic Theory; Internal Energy

In Chapter 9 we learned that all gases at low enough density behave just alike. The predictions of the molecular model of gases fit this common behavior. Boyle's law

$ P = theta frac(N, V) $

relates the pressure $P$ to $N / V$, the number of molecules per unit volume of any gas at a particular temperature. Experimentally, the proportionality factor $theta$ depends only on temperature, not on the nature of the gas.

The molecular model, as we found in the last section, predicts that

$ P = (frac(2,3) E_K) frac(N, V), $

where $E_K = m v^2 / 2$ is the average kinetic energy of the center-of-mass motion of a molecule in the gas. This is exactly the same as Boyle's law, but it goes further. It tells us that the proportionality factor $theta$ is $frac(2,3)$ of the average kinetic energy of a gas molecule:

$ theta = frac(2,3) E_K. $

Because $theta$ is the same for all gases at the same temperature, we learn that the average kinetic energy is the same no matter what the mass of the molecule.

As we change the temperature from melting ice to boiling water or to any other value, all low-density gases still behave alike. At constant pressure they expand in the same proportion (or at constant volume the pressure rises in the same proportion for all of them). In Section 9-4 this identical behavior of $P V \/ N$ for all gases as the temperature rises led us to select gases to define the basic temperature scale. We used

$ frac(P V, N) = theta = k T $

to define the absolute temperature scale. We adjusted the proportionality factor $k$, so that the value of the temperature of melting ice is 273° Kelvin. (Then there are 100 degrees between the temperature of melting ice and the temperature of boiling water, just as on the centigrade scale.)

Now we can make our most important conclusion. We know that the proportionality factor $theta$ in Boyle's law measures the temperature; and we know that $theta$ is $frac(2,3)$ of the average kinetic energy of the center-of-mass motion of a molecule. Consequently (as we anticipated in Chapter 9 and in Section 25-1), the temperature is a measure of the thermal kinetic energy—a measure of the energy of the random motions of the centers of mass of the molecules.

Just how much energy is there on the average in the center-of-mass motion of one molecule at a particular temperature? From

$ frac(P V, N) = theta = k T $

we can calculate $k$. For example, we know the values of $P$, $V$, $N$, and $T$ for a mole of gas molecules (of any gas) at atmospheric pressure and the temperature of melting ice:

$ P &= 1.01 times 10^5 "newtons/m"^2; \
  N &= 6.02 times 10^23 "molecules"; \
  V &= 22.4 "liters" = 2.24 times 10^(-2) "m"^3; \
  T &= 273°"K". $

Hence,

$ k = frac(P V, N T) = frac((1.01 times 10^5 frac("newtons", "m"^2))(2.24 times 10^(-2) "m"^3), (6.02 times 10^23 "molecules")(273° "K")) = 1.38 times 10^(-23) frac("joule", "molecule-°K"). $

This gives us the numerical relation between the temperature and the average molecular kinetic energy. Since

$ frac(2,3) E_K = theta = k T, $

we find that the average kinetic energy of a molecule is $frac(3,2) k T$. Putting in the value of $k$ we get

$ E_K = frac(3,2)(1.38 times 10^(-23)) T = 2.07 times 10^(-23) T, $

where $E_K$ is measured in joules per molecule and $T$ is measured in °K. At room temperature, for example, a molecule has about $6 times$

// p.450
// FIG 25-3: 线条图（三幅并列：(a) 单原子分子沿轴运动的立体示意；(b)(c) 双原子分子绕质心转动/振动的立体示意，各带三轴与虚线轨迹），印刷页 p.450 上部跨全宽；原书图题全文：25-3 All the energy fed into a gas of monatomic molecules goes into center-of-mass motion of the molecules, as indicated in (a). Complex molecules, like those in (b), can also rotate and vibrate. Therefore, part of the incoming energy goes into rotation and vibration, and not all of it raises the temperature.
#fig("25-3", fig-25-3())[All the energy fed into a gas of monatomic molecules goes into center-of-mass motion of the molecules, as indicated in (a). Complex molecules, like those in (b), can also rotate and vibrate. Therefore, part of the incoming energy goes into rotation and vibration, and not all of it raises the temperature.]

$10^(-21)$ joule of kinetic energy on the average in its center-of-mass motion.

The temperature is a measure of the average kinetic energy of an individual molecule, the kinetic energy of its center-of-mass motion. One mole of any gas should have

$ (6.02 times 10^23)(2.07 times 10^(-23)) = 12.4 $

joules of energy in this form for each Kelvin degree of temperature. In any gas, the molecules have this energy, and perhaps other forms of energy in addition.

We can put energy into a gas in many ways—beating it with an eggbeater, rubbing the container, letting heat flow into it are a few of the possibilities. (Here we do not mean throwing a bottle full of gas across the room—that gives energy to moving the whole bulk, while we are now interested in feeding the energy into the inside of the gas without moving the whole works.) When we feed energy into some gases, it all appears to go into the energy of the motions of the centers of mass of the molecules. If we feed 12.4 joules into a mole of helium or any other noble gas the temperature rises by 1°K. We can put in the energy in many ways; all give the same result. The energy we put in is completely accounted for by the increased motion of the centers of mass of the molecules.

The molecules of the noble gases are especially simple. They are single atoms (He, Ar, Ne, etc.). More complicated molecules—like $O_2$, $N_2$, $"CH"_4$, which are made of two or more atoms—do not behave the same way. To raise their temperature one degree Kelvin may require more than 12.4 joules per mole. Raising their temperature takes more energy because the atoms in a complicated molecule vibrate and rotate around the center of mass (Fig. 25-3). And when we feed in energy, only part of it ends up increasing the energy of center-of-mass motion; the rest goes to increase the energy of rotation and vibration. Since the temperature measures only the part of the energy in the center-of-mass motion, more energy must be fed into the gas to produce a given rise in the temperature.

The energy of the motions of the centers of mass of the molecules and the energy of rotation and vibration of the atoms in a molecule are often called internal energy. Actually not all internal energy is necessarily kinetic energy; it may include the mutual potential energy of the atoms as they change their separations inside the molecules.

When energy is fed into a gas, some of it may go into internal potential energy—inside the molecules. When the molecules are closer together, as in a liquid or solid, they continually exert appreciable forces on one another. Then, in addition to their kinetic

// p.451
energy, there is an average mutual potential energy of the interactions between the molecules; and when we feed energy in from the outside, some of it goes into changing the average potential energy of the interacting molecules. The internal energy then includes potential energy of molecular interaction.

The distinction between temperature and internal energy should now be clear. The temperature measures only the average energy of the center-of-mass motion. It gives the center-of-mass energy per molecule. The internal energy also includes the energy in all the other internal motions and even the potential energy which changes when the molecules move farther apart or closer together with changing temperature. The internal energy per molecule can therefore be different in two samples even though the temperature is the same. For example, while water is boiling, its temperature stays constant, but we must supply a large amount of energy to pull the molecules apart. When water vapor condenses, the molecules cluster together without appreciable change in kinetic energy, but a large amount of internal energy called "latent heat" is released and must be taken away while the average separation of the molecules and the average intermolecular potential energy decrease. The "latent heat" is not a change in the energy of center-of-mass motion of the molecules, as we see, because the temperature stays constant.

== Mechanical Energy of Bulk Motion and Internal Energy

When bodies isolated from the rest of the world interact with each other, their total momentum does not change. Momentum, as we saw in Chapter 22, is conserved. Mechanical energy, however, is conserved only if there are no dissipative forces such as friction. When there are frictional forces that depend on something besides the separations of the visible masses, the visible mechanical energy decreases, as in the example of a book sliding on a table. Is the law of conservation of energy really limited, unlike the law of conservation of momentum, or has the energy only changed form or location, so that its presence is no longer obvious?

Consider for a moment a closed box with two balls of equal mass $m$ moving back and forth inside. Suppose that one ball moves at velocity $arrow(bold(V))$ when the other moves at velocity $-arrow(bold(V))$, and they pass each other at the midpoint. The system has no total momentum at any time, and from outside we see no motion. No kinetic energy is apparent unless we can look inside.

Now think of this whole system of box and balls moving north past us at velocity $arrow(bold(v))$ in the same direction as $arrow(bold(V))$, while the balls move back and forth inside with velocities $arrow(bold(V))$ and $-arrow(bold(V))$ relative to the box. The apparent kinetic energy $frac(1,2) M v^2$ \[where $M$ is the mass of the box plus the mass of the two balls $(M_b + 2m)$\] is only a part of the total kinetic energy. The total kinetic energy $E_K$ is made up of the kinetic energy of the box $M_b$ moving at speed $v$, plus the kinetic energy of the balls. If the box were transparent, you would see one ball $m$ moving at speed $v + V$ and the other going at speed $v - V$. The total kinetic energy $E_K$ is therefore

$ E_K &= frac(1,2) M_b v^2 + frac(1,2) m (v + V)^2 + frac(1,2) m (v - V)^2 \
      &= frac(1,2) M v^2 + 2(frac(1,2) m V^2). $

As the last term on the right shows, in addition to the kinetic energy $frac(1,2) M v^2$ of bulk motion, the total energy may contain any amount of energy of internal motion. That energy cannot normally be seen from outside.

On the other hand, the apparent momentum of the bulk motion _is_ the total momentum. By adding the momentum of each mass, we get

$ M_b arrow(bold(v)) + m(arrow(bold(v)) + arrow(bold(V))) + m(arrow(bold(v)) - arrow(bold(V))) \
  = (M_b + 2m) arrow(bold(v)) = M arrow(bold(v)) $

which is exactly the momentum of the total mass in its visible motion. These equations are very similar to the ones we developed in Sections 22-5 and 23-6 in our discussions of the center of mass. Indeed, in the present example, you recognize that the velocity of the box, $arrow(bold(v))$, is just the velocity of the center of mass of the system, and the velocities $+arrow(bold(V))$ and $-arrow(bold(V))$ of the balls are just their velocities relative to the center of mass.

// p.452
This simple example illustrates a very common situation. Energy is often locked up in forms that do not appear as the kinetic energy of the motion of visible bulk masses, while momentum is less frequently hidden from our view. As a specific example of this, let us consider the collision of Fig. 22-14 between a golf ball of mass $m_1 = 45.7$ gm and a putty ball of mass $m_2 = 69.7$ gm. We saw, in our discussion of the center of mass of these balls, that the momentum of the balls was conserved throughout the collision. Before collision, the golf ball had a momentum $m_1 arrow(bold(V))_1$; after collision, the two balls, stuck together, had a momentum $(m_1 + m_2) arrow(bold(V))' = (m_1 + m_2) arrow(bold(V))_c$. Thus,

$ m_1 arrow(bold(V))_1 = (m_1 + m_2) arrow(bold(V))_c. $

The golf ball brought into the collision a kinetic energy $E_K = frac(1,2) m_1 v_1^2$; afterwards the kinetic energy of the visible bulk motion was only $E_K' = frac(1,2)(m_1 + m_2) v_c^2$. This is far less than the original kinetic energy, as we find by substituting $v_c = frac(m_1, m_1 + m_2) v_1$, from the momentum equation into the expression for $E_K$. The result is

$ E_K' = frac(m_1, m_1 + m_2) E_K. $

For the given masses of the balls, we find $E_K' = frac(45.7, 115.4) E_K = 0.4 E_K$. The final kinetic energy is only 40 percent of the initial value; 60 percent of the original energy has disappeared from view.

What has happened to this energy? We think that when the golf ball strikes the putty ball, it sets the molecules, both in the putty ball and in itself, into more rapid motion. Also, there is a permanent deforming of the shape of the putty ball, with accompanying changes in the potential energy of the molecules. A great deal of the kinetic energy of the golf ball has been transferred into the energy of random motions of the atoms and molecules and into changes in potential energy between these atoms and molecules. All of this is internal energy, hidden from our view. We lose track of this part of the energy and see only the fraction that goes into the bulk motion of the center of mass of the balls.

We would like to believe that no energy has really been lost; but if we can see only a very small part of the total energy, how can we know that all the energy is still around? We must find a way to measure the energy that has gone into internal motions or changes of atomic separations. In principle, perhaps, we could look at the position and motion of every microscopic or submicroscopic particle of matter; but in practical life we need some way of evaluating the energy stored in large chunks of matter without resorting to microscopic examination.

Here we are at the threshold of a great extension of the idea of conservation of energy. What we need is a measure of internal energy changes that depends on a few common measurements like temperature and volume. This will allow us to extend the conservation of energy to a whole new domain. With such a measure we can evaluate energy changes without seeing the actual position and motion of every microscopic particle of the object with which we deal.

We already have clues to the evaluation of the energy stored in internal motions and positions. When the golf ball collides with and sticks to the putty ball, the temperature of both balls increases. When a car is stopped suddenly, its apparent kinetic energy is lost; but the brakes warm up. When a meteor is slowed down in the earth's atmosphere, it gets so hot that it usually vaporizes completely. Where energy disappears from the visible motions and from the potential energy of the separation of visible bodies, we frequently notice a rise in temperature.

The temperature of a gas is a measure of the average $m v^2$ of its molecules. At least in the case of simple gases, the number of molecules affected times the change in temperature measures the energy which is fed into or out of the random internal motions. For other substances (for which we do not have such a simple model), the energy fed in may also go into changing internal potential energy, increasing the separations of atoms, for instance, as well as into the random motions. Nevertheless, as long as we keep the bulk volume of any substance the same, we might expect that the increase of internal energy would be reflected in

// p.453
a temperature change: a hotter body contains more internal motion than a colder one.

Now we can look back on the history of the idea of internal energy. Bacon, Galileo, Boyle, Hooke, Newton, and others conceived that the temperature of a body might be related to the "degree of motion" of the particles of which it was made. Boyle gave an illustration in the motion of a nail driven into a board. When the head prevents further motion of the nail, repeated blows of the hammer then serve to warm the nail: the motion of the hammer can no longer be imparted to the nail as a whole, Boyle said, and so is transferred to the "corpuscles" in the nail, making them move more quickly, and so producing a hot nail.

There were many contributors to the full experimental proof that internal energy must be included in the overall energy balance. Count Rumford observed the rise in temperature of cannon which he was boring. The mechanical energy supplied by horses was shown to be directly responsible for the temperature increase. Soon afterwards, the use of steam engines made it clear that at least some of the internal energy stored in fuels could be turned into mechanical energy. Quantitative demonstrations of the equivalence of various forms of energy were performed by the German physicist Julius Robert Mayer (1814-1878) and the British physicist James Prescott Joule (1818-1898).#footnote[Mayer was a physician whose interest in the sources of animal energy led him to a study of energy in general. Joule, the owner of a successful brewery, was a pupil of Dalton. Joule made many distinguished contributions to science, especially through his studies of electricity and energy conservation.]

By the time of Mayer and Joule, there were available many processes of energy conversion: mechanical to internal energy, mechanical to electrical energy, internal to mechanical energy, electrical to internal energy, etc. Joule made measurements of _many_ such conversions. In each experiment, he expressed his results in terms of _mechanical energy_, measured by raising a load against gravity, and _internal energy_ (called "heat," in his day), measured by the increase in the temperature of a given amount of water. The constancy of the conversion factor between these two measurements, over the whole wide range of his experiments, firmly established "internal energy" as a real energy form. We shall now describe in detail one such experiment to show the equivalence between mechanical energy and internal energy.

== A Quantitative Study of the Conversion of Mechanical to Internal Energy

James Prescott Joule showed that the same temperature change occurs in a fixed quantity of water—the same change in internal energy appears—whenever a given amount of mechanical energy is lost. Suppose that the water is placed in an insulated container; for example, in a large vacuum bottle. In the water there is a paddle wheel which can be turned by a falling mass $m$ as shown in Fig. 25-4. When the bearings of the paddle wheel are well lubricated, the work done by the gravitational forces on the mass $m$ measures the energy transferred from gravitational potential energy of $m$ and used to churn up the water. When the mass is stopped, the paddle wheel stops, and the water quiets down. Finally it is at rest; but we find that the temperature of the water has increased. From beginning to end only two things have changed. The mass has fallen slowly through the distance $h$, so that $m g h$ gravitational energy has disappeared, and the water has become warmer.

If mechanical energy and internal energy are equivalent energy forms, we shall always obtain the _same_ temperature rise when a _given_ amount of work is done in heating a given amount of water. In fact, a lot of different experiments have been done. They show that the temperature rise depends only on the energy transferred and not on the force or distance or the design of the paddle wheel. For example, if we double the mass of the falling body and allow it to fall only half the original vertical distance, the work done by the gravitational forces is the same as before. And we find that the temperature rise of the water is exactly the same, even though the process has been carried out considerably faster.

// p.454
// FIG 25-4: 钢笔线条画（Joule 实验装置：支架上两个滑轮与重物、绝缘容器中桨轮），印刷页 p.454 上部跨全宽；原书图题全文：25-4 The apparatus for a Joule experiment, to observe the conversion of mechanical energy into internal energy. As the masses go down the paddle wheel turns, churning up the water. When the masses have fallen the distance h, gravitational potential energy mgh has disappeared and the water has become warmer. (m = the total mass that goes down.) Note that the masses go down without attaining much speed, so their kinetic energy is small.
#fig("25-4", fig-25-4())[The apparatus for a Joule experiment, to observe the conversion of mechanical energy into internal energy. As the masses go down the paddle wheel turns, churning up the water. When the masses have fallen the distance $h$, gravitational potential energy $m g h$ has disappeared and the water has become warmer. ($m$ = the total mass that goes down.) Note that the masses go down without attaining much speed, so their kinetic energy is small.]

== Heat Flow

The dissipation of mechanical energy through frictional forces is not the only method of increasing the temperature of an object. You can warm your hands either by rubbing them together or by dipping them into hot water. When they are in hot water, there is a transfer of energy from the more lively random molecular motions of the hot water to the more sluggish random molecular motions of your cold skin. When such a transfer of energy from a hotter to a colder body occurs, we say that _heat flows_ from the first to the second body.

We can trace a given amount of energy from gross mechanical energy into internal energy of a given sample through either of two routes. The energy may be converted from mechanical to internal energy in the sample or it may be converted to internal energy elsewhere and reach the sample by heat flow. By experiment we can show that the method of transfer does not matter. The same amount of internal energy winds up in the sample either way.

Suppose that we have two containers, one containing a certain amount of water, as in the Joule experiment, and the other a different amount of another liquid, such as oil. We perform the Joule experiment described in the last section separately on each liquid; and we find that it takes $x$ joules of work to raise the temperature of the water one degree and that it takes $y$ joules of work to raise the temperature of the oil one degree. Now we start again with the water and oil at their original common temperature. We churn the water alone until we have dissipated $(x + y)$ joules of mechanical work. The temperature of the water rises more

// p.455
than one degree. Then we place the container of oil in contact with the container holding the water. We keep the whole system insulated. The temperature of the oil rises and that of the water drops. Finally equilibrium is reached: the temperature of both liquids becomes the same and remains constant. We measure the final temperature of the water and oil, and we find that each is one degree higher than it was at the start.

We conclude the following: of the $(x + y)$ joules of work done on the water, $y$ joules have been transferred to the oil by _heat flow_. We make this conclusion because we know that exactly $y$ joules of work are necessary to produce a temperature rise of one degree in the oil. The remaining $x$ joules have produced the one-degree temperature rise of the water. Thus we have shown that the work necessary to produce a definite temperature rise in a given liquid is the same whether the energy is transferred to the liquid by heat flow or whether the mechanical energy is dissipated directly in the liquid.

== Quantitative Relation of Energy Dissipation and Temperature Rise

Let us be specific about the energy that must be dissipated to raise the temperature of a gram of water by 1°C. If we dissipate mechanical energy, we find that we must transfer 4.2 joules. Alternatively, we can put the energy in by heat flow from hot oil. We can calibrate the hot oil by a Joule experiment. Then we find that the oil must lose 4.2 joules by heat flow to warm the water. Whichever way they are received, 4.2 joules of energy will raise the temperature of the water just the same amount.

We can combine the two ways of heating up a mass of material. Suppose we have a gram of water surrounded by a bath of hot oil, all insulated from the rest of the world, and with a little insulating shaft leading to paddles in the water. Now we dissipate 1 joule of mechanical energy in the gram of water by whirling the paddles; we also allow 3.2 joules to flow into the water from the oil as indicated by the fall in temperature of the surrounding oil bath. We then find that the total transfer into increased internal energy of the gram of water is 4.2 joules. This is indicated by a 1°C rise in temperature in the water, the same rise in temperature that occurs if we let 4.2 joules flow into a gram of water purely by heat flow or dissipate it by mechanical means alone. In general, the transfer into internal energy is given by

$ Delta W + Delta Q, $

the sum of the transfer $Delta W$ by mechanical energy dissipation and the transfer $Delta Q$ by heat flow. This total transfer has the same effect no matter what fraction of it is $Delta W$ and what fraction is $Delta Q$.

We can dissipate energy in water in innumerable ways—even dropping stones into it will do. The result is always the same. Whenever 4.2 joules are dissipated in a gram of water, its temperature rises 1°C. To raise the temperature of 2 grams takes just twice the energy. Similarly, whenever 12.4 joules are dissipated in a mole of helium (4 grams), its temperature rises 1°C. The rise in temperature is different for different substances as the examples show, but in any one substance we always get the same results over the same temperature range.

Precise measurements show that 4.185 joules are necessary to raise the temperature of 1 gram of water 1° from 14.5°C to 15.5°C. This amount of energy is called a calorie.#footnote[Units like the calorie came into use very early in the study of heat flow. They are used because it is so easy to estimate the amount of energy being transferred through heat flow by transferring the energy to a known mass of water and measuring the temperature rise. Note that there is a larger unit, the "kilocalorie" or Calorie with a capital C, which is 1000 times as big as the small-c calorie. The Calorie is the unit commonly used today in specifying energy yields from food.] The calorie is just another unit of energy. We could measure the kinetic energy of the bulk motion of an object in calories just as well as in joules; for instance, a 3-kg mass moving 2 m/sec has $frac(1, 2) (3)(2)^2 = 6$ joules or $frac(6, 4.185) approx 1.45$ calories of kinetic energy; however, the joule connects directly with our units of force and distance so that the joule is usually more convenient. We shall stick to joules. One unit is enough.

// p.456
== Conservation of Energy

When gross mechanical energy is changed into heat, the same number of joules of mechanical energy gives the same heating. If we put the heat into a standard amount of water, for instance, we always get the same temperature rise. But Joule experiments and heat-flow experiments fail to answer all the questions we can ask about heat and mechanical energy. Can we turn heat into mechanical energy at the same rate of exchange at which the mechanical energy turns into heat? Can we get 4.2 joules of gross mechanical energy from the heat that comes out of a gram of water when its temperature falls 1°C? Our earlier experiments suggest that we should get 4.2 joules, but we need direct evidence. Lots of things—even door latches—act one way when going in one direction and differently when reversed.

The simple way to check up on the change _from_ heat _to_ mechanical energy would be to pour a known amount of heat $Delta Q$ into a heat engine and measure the work $Delta W$ the engine does. We must be sure, however, to leave the heat engine at the end with the same energy it had at the beginning; otherwise we must know how much extra energy the engine has retained or how much it has given us from its original stock.

The usual way to make sure that the engine is not contributing energy is to get the engine back at the end into exactly the same condition it was in at the beginning. We then find, however, that the engine does not simply take in the heat $Delta Q$ and produce work. It takes in the heat $Delta Q$, produces some work, _and_ pours out some heat $Delta Q$. If we wish to see whether internal energy can be turned into gross mechanical energy joule for joule, we must use the net flow of heat—that going in minus that coming out—to compare with the work. Consequently, we must measure all the heat taken in and all the heat coming out by observing the temperature changes of the surroundings. Then we can compare the _net_ flow of heat into the engine with the _net_ work measured by forces times distances. Such experiments have been carried out. The Frenchman Hirn even traced all the heat and all the work in and out of the steam engine of a textile mill. The result is that the heat does turn into mechanical work at par. When we can change 4.2 joules of heat into mechanical energy, we get 4.2 joules of mechanical energy.

Although the energy equivalence of heat and mechanical energy is complete—the same when the transfer is in either direction—there is an essential difference between transfers in the two directions. We can easily change _all_ of a supply of gross mechanical energy into heat; but we can change only a fraction of the available heat into gross mechanical energy if we do not allow any other changes to occur in the system. We pour the heat into an engine at a high temperature; and normally some of it must be poured out again at a lower temperature; and the remainder turns into mechanical energy at full value. The fact that whatever energy is changed in form is converted at full value is a version of the first law of thermodynamics. The question of how large a fraction can be converted is the subject of the second law of thermodynamics.

We now believe that heat, internal energy, and mechanical energy are just different forms of energy, and no energy is lost or gained in turning one into the other. Energy, like momentum, is conserved; but to see that it does not change amount we have had to find ways to measure heat flow and to keep track of the amount that is locked up in internal energies as well as the energy of bulk motions and raised weights. No single experiment leads all by itself to our conviction that energy is conserved. But we assume conservation in thinking about all kinds of physical and chemical processes. Innumerable such processes go on daily: chemicals react, heat is released, engines run. And energy bookkeeping balances out time after time. If any substantial amount of energy were disappearing, we should have felt the loss long since. If there were mysterious sources from which energy entered, the gain should have become apparent. It is on this overall check of conservation as well as on innumerable detailed checks of all sorts of transformations that our belief in energy conservation really rests.

By adding heat flow to mechanical work, we have extended the conservation of energy beyond simple mechanical systems. The extension was made by including a new transfer/* p.457 */ mechanism. Heat flow was the first new mechanism to be added to work, but we have since discovered that other mechanisms have to be included. For example, the energy reaching us from the sun does not arrive here either through mechanical work or through the kind of heat flow that occurs between a hot and a cold body in contact. Radiation—visible and invisible light—carries the energy. If we want the conservation of energy to span our universe, we must take account of this energy of radiation in the same way that we had to include the momentum of radiation to explain the behavior of bodies which emit or absorb light.

Experiment and theory combine to assure us that energy is indeed conserved when radiation is included. But, whereas the transfer of thermal energy by ordinary heat flow can be viewed as a microscopic version of the transfer of energy through work, the transfer through radiation is different. We cannot be satisfied that we understand that mechanism until we have studied radiation. Here we shall not try to go through the details. Even without studying the mechanism, however, we can extend the conservation of energy to include radiation by performing experiments like those with which we extended the conservation of energy to include heat flow. We can use a measured amount of energy to run a light for a while and absorb the emitted radiation on a black surface. The surface gets hot, and we can measure the energy which goes into heating the black surface and the energy left as heat in the source of light. We find the sum is equal to the energy we fed in. Part of the energy has gone from the light source to the absorber. And it has gone without loss or gain.

The radiation need not be visible. For example, we can put a hot body and a cold body inside of a very good reflector of radiation (Fig. 25-5). We make such a good vacuum inside the reflector that ordinary heat flow cannot take place. Nevertheless, the hot body loses energy and the cold one gains energy. The energy flows from one to the other as radiation. We find the total energy is conserved.

Like the transfer of momentum, the transfer of energy by radiation takes time. The light from the sun transfers its energy and momentum to us here 8.3 minutes after it leaves the sun. As far as we know, nothing ever moves faster. Energy transfer by other mechanisms is slower, but usually the distances are so short that we may fail to detect the time lag.

For many ordinary mechanical systems—such as billiard balls colliding or the earth going around the sun or even the operation of a steam engine—the part played by radiation in energy transfer is so small that we can usually ignore it. But radiation must be considered not only when we look into the energy transfer from stars but also whenever we consider atoms emitting or absorbing light.

All physical happenings, from the evolution of a star to the life of a firefly, are in essence transformations of energy from one form to the other. Even on a cosmic scale, we can trace its flow. Physicists have now learned about the nuclear energy that supplies the radiant energy of the stars. Our physical knowledge is consistent with a universal conservation of energy. To the best of our knowledge, the total energy in a region changes only when an exchange of energy occurs between the region and its surroundings. Then, if our region is the whole universe, we can expect no change of the total energy—because, by definition, there is nothing outside the universe. This assumption, that the total energy of the universe is constant, is the basis of most cosmological theories. But that is a daring generalization from our limited ex/* p.458 */perience. We live in a small corner of the universe, and we have tested the validity of our physical laws over a very limited period of time. It is conceivable that these laws, including the law of conservation of energy, are not rigorously correct. In our limited view, energy _is_ conserved with great precision; but a tiny rate of destruction or creation may have escaped our notice—if, for example, the total energy of the universe had doubled in the course of several billion years, we probably should not be aware of this change. Indeed, some cosmological theories assume a continuous creation of energy.

Here is one of the live scientific questions of today. Cosmologists are working hard to find out whether energy _is_ completely conserved over the whole universe. And just now, for the first time, there is a possibility of actual experiments to decide between the rival theories.

// FIG 25-5: 照片（半色调，带全反射壁的圆柱容器剖面画：内有 hot 与 cold 两个物体，右下角伸出管子标 "to vacuum pump"），印刷页 p.457 右栏底部；原书图题全文：25-5 A hot object and a cold object are placed in a container with reflecting walls. There is a good vacuum in the container, so that energy is not transferred by the air molecules. Even so, the warm body cools off and the cold body warms up as energy is transferred by radiation.
#fig("25-5", image("/books/pssc-physics-2e/figures/fig25-5.png", width: 100%))[A hot object and a cold object are placed in a container with reflecting walls. There is a good vacuum in the container, so that energy is not transferred by the air molecules. Even so, the warm body cools off and the cold body warms up as energy is transferred by radiation.]

// FOR HOME, DESK, AND LAB 栏目原书印于 p.458 左栏下部至 p.460（页眉均为 FOR HOME, DESK, AND LAB），全部编号题即本章习题，按 ch23 先例并入 #sidebar；带 * 的题用 #short-problem（节号照题末括注）。
#sidebar[
  #block(sticky: true)[#align(center)[#text(size: 1.15em, weight: "bold")[FOR HOME, DESK, AND LAB]]]

  + #short-problem("25-1")[If a molecule of mass $m$ and velocity $v$ hits a wall head on and rebounds with velocity $-v$, what is the impulse given to the wall? (Section 1.)]

  + A machine gun fires a stream of 10-gram bullets at the rate of 400 rounds per minute. The bullets, moving at velocity 300 m/sec, hit a wall of solid rock and stop dead. Calculate: \
    #h(1em)\(a) the force on the wall, \
    #h(1em)\(b) the kinetic energy of the bullets arriving at the wall in one minute, \
    #h(1em)\(c) the kinetic energy of the bullets in 1-meter length of the stream as they approach the wall. Compare twice this answer with your answer to (a).

  + #short-problem("25-1")[What is the pressure $P$ on a wall having area $A$, which is pushed by force $F$? (Section 1.)]

  + #short-problem("25-1")[Why is the pressure of a gas proportional to the number of molecules per unit volume? (Section 1.)]

  + #short-problem("25-1")[How does the total kinetic energy of the center-of-mass motion of the molecules in a sample of gas depend on the number of molecules $N$, the volume $V$, and the pressure of the gas $P$? (Section 1.)]

  + A gas in a cylinder pushes a piston out, increasing its volume by $Delta V$. The gas exerts a pressure $P$ on the face of the piston, which has an area $A$. The force exerted by the gas moves the piston a distance $Delta x$, transferring energy $F Delta x$ to some outside machinery. Show that the work $F Delta x$ is equal to $P Delta V$. \
    (_Note:_ This is a very useful expression for work whenever we deal with a gas or a liquid pushing a piston; work equals the pressure times the change in volume.)

  + #short-problem("25-2")[By how much does the pressure of a gas in a steel cylinder increase if the temperature changes from 25°C to 100°C? (Section 2.)]

  + #short-problem("25-2")[By how much does the average kinetic energy of the center-of-mass motion of the molecules of a gas change if the gas is warmed from 25°C to 100°C? (Section 2.)]

  + #short-problem("25-2")[One mole of helium at 60°C is mixed with one mole of argon at 30°C. What is the temperature of the mixture? (Section 2.)]

  + #short-problem("25-2")[One mole of helium at 100°C is mixed with one mole of gas $X$ at 20°C, and the final temperature of the mixture is 50°C. Can a molecule of gas $X$ contain only one atom? (Section 2.)]

  + In a certain gas $frac(2,5)$ of the energy of the molecules is tied up in motion of the atoms around each other, and $frac(3,5)$ in motion of the centers of mass. \
    #h(1em)\(a) On the average, what is the kinetic energy of the center-of-mass motion of one such molecule when the temperature is 300°K? \
    #h(1em)\(b) If the temperature is raised 1°C, what energy must be supplied to a mole ($0.6025 times 10^24$ molecules) of the gas?

  + One mole of an ideal monatomic gas (in practice, helium or argon) is placed in a cylinder at temperature 273°K. The gas is at atmospheric pressure, $1.02 times 10^5$ newtons/m². At this pressure and temperature the gas occupies $2.24 times 10^(-2)$ m³. \
    A piston in the cylinder is then pushed in to decrease the volume by $2.45 times 10^(-4)$ m³. \
    #h(1em)\(a) How much mechanical work must be done to push the piston in? (Neglect the change in pressure.) \
    #h(1em)\(b) What is the final temperature of the gas if the container is completely insulated? (Remember, 12.4 joules of energy raise its temperature one degree.) \
    #h(1em)\(c) By what fraction of its original value does the pressure change?

  + \(a) Estimate the speed of oxygen molecules at room temperature from the following data: 32 grams of oxygen at room temperature (20°C) at/* p.459 */ one atmospheric pressure ($1.02 times 10^5$ newtons/m²) occupy $2.4 times 10^(-2)$ m³. \
    #h(1em)\(b) The same volume of hydrogen at the same temperature and pressure weighs only 2 grams. Estimate the average speed of hydrogen molecules at room temperature. \
    #h(1em)\(c) From your answer to (a), estimate the average speed of nitrogen molecules at room temperature, within 10 percent. \
    #h(1em)\(d) What is the average speed of air molecules at room temperature, within 10 percent? \
    #h(1em)\(e) What is the speed of oxygen molecules at room temperature and two atmospheres pressure?

  + #short-problem("25-3")[What is the total momentum of the molecules of a mole of helium gas in a container at a temperature of 300°K? (Section 3.)]

  + A large bag of sand is hung from a tree by a long rope. A boy shoots a bullet into the sandbag, and the bullet stays in the bag. \
    #h(1em)\(a) Describe the energy changes. \
    #h(1em)\(b) Suppose a 10-gram bullet is moving at 300 m/sec when it hits the bag, and the bag has a total mass of 1990 grams. Calculate the amount of kinetic energy: \
    #h(2em)\(i) the bullet had originally. \
    #h(2em)\(ii) the bullet and bag have after collision. \
    #h(2em)\(iii) that disappears. \
    #h(1em)\(c) What fraction of the original kinetic energy of the bullet goes into heat?

  + #short-problem("25-4")[In Fig. 25-4, why is it important for the masses to fall slowly? (Section 4.)]

  + In one of his most famous experiments, Joule churned water with a paddle wheel driven by two loads, each of mass 14 kg, each falling vertically about 2 meters. He had about 7 kg of water to be heated. After each churning he hauled his loads up and let them fall again. What temperature rise would you expect him to find after twenty falls? \
    (_Note:_ this is a reversal of the logic of Joule's great experiment. You know that 4.2 joules will always raise the temperature of a gram of water 1°C; Joule was trying to find this out.)

  + #short-problem("25-5")[A piece of lead is repeatedly hit with a hammer. Does its internal energy increase? Does heat flow into the lead from the outside? (Section 5.)]

  + #short-problem("25-5")[A hot stone is placed in a pail of cold water. Is work done by the stone on the water? (Section 5.)]

  + #short-problem("25-5")[If the pail in the preceding problem is thermally insulated, what happens to the total internal energy of the stone and water while the stone cools down and the water warms up? (Section 5.)]

  + #short-problem("25-6")[How many joules are required to change the temperature of 50 gm of water by 5 degrees centigrade? (Section 6.)]

  + Suppose we take 18 grams of water (one mole) at boiling point and turn it into vapor in a cylinder. The cylinder is closed by a frictionless piston, which is so light that the gas remains at atmospheric pressure at all times. \
    #h(1em)\(a) What volume will the water vapor occupy if it behaves as an ideal gas? (Water vapor is not an ideal gas, but the error due to the assumption will be less than 10 percent.) \
    #h(1em)\(b) What work must be done in pushing the piston out against atmospheric pressure as the whole of the water vaporizes? \
    #h(1em)\(c) Given that each gram of water takes 540 calories to tear its molecules apart into vapor, how much heat is needed to convert the water to vapor and push the piston out? \
    #h(1em)\(d) What fraction of the total heat needed is converted to work in pushing the piston out?

  + One mole of helium at 24°C is placed in contact with water at 26°C insulated from the rest of the world. The final temperature of both is measured to be 25°C. How much water was there?

  + A high-speed swimmer uses 120,000 joules of energy in a half-minute race. Three quarters of the energy is wasted through heat flow; the rest is dissipated by his hands and legs, by mechanical work. \
    #h(1em)\(a) In 30 seconds he swims 50 meters. Estimate the average force opposing his motion. \
    #h(1em)\(b) Describe the changes of form of energy in the swimming. \
    #h(1em)\(c) Where and in what form is the energy that has been released when he has finished the race?

  + Suppose you have two large boxes of negligible mass. Box _A_ contains one mole of hot helium at 60°C, the other box, _B_, contains one mole of cool argon (also a noble gas) at 10°C. \
    #h(1em)\(a) The two boxes are placed side by side in contact with all their outer surfaces insulated. After some time, both gases are at the same temperature. What is the temperature, and why? \
    #h(1em)\(b) Instead of being placed side by side, the two boxes are joined together to make one large box, without change of volume, so that the gases mix. What will be the final temperature of the mixture? \
    #h(1em)\(c) Now suppose that box _B_ contains one mole of cold nitrogen at 10°C instead of the argon. The hot helium and cold nitrogen are allowed to mix as in (b) above. Will the final temperature be the same as in (b) or higher or lower? \
    #h(1em)\(d) Give a clear reason for your answer to (c).

  + /* p.460 */#short-problem("25-7")[Why do the brake drums get hot when a car goes at constant speed down a long, steep mountain road? (Section 7.)]

  + When you rub your hands together vigorously, they warm up but finally reach a maximum temperature no matter how long you rub. How do you account for the warming up and the eventual stopping of the temperature rise?

  + An amateur photographer had an electric fan in his darkroom to cool him when he was working there in hot weather. He would start the fan in the _closed_ room 2 hours before he started to work there. Did he act wisely?

  + A mountain climber can climb about 1500 feet or 500 meters vertical rise per hour. \
    #h(1em)\(a) How much energy does such a climber gain as gravitational potential energy in a five-hour climb up a mountain? \
    #h(1em)\(b) The human body is an inefficient chemical-mechanical machine. At best its muscles deliver only 25 percent of the chemical energy used as useful mechanical energy. The other 75 percent or more is wasted through heat flow. Assuming this efficiency, how much chemical energy does the climber use in 5 hours? \
    #h(1em)\(c) Assume that, aside from mountain climbing, he needs $2.2 times 10^6$ small calories per 24 hours. How much total energy should he take in his daily diet if he makes that climb every morning? \
    #h(1em)\(d) If the climber walks down the mountain every afternoon, he loses the potential energy he gained. Why does that not help him to reduce his diet?

  + A rocket is equipped with insulated containers full of very hot gas instead of combustible fuel. The hot gas rushing out of a nozzle drives the rocket forward. \
    #h(1em)\(a) Where does the momentum that the rocket acquires come from? \
    #h(1em)\(b) Where does the rocket's kinetic energy come from? \
    #h(1em)\(c) If the gas is ejected into a box standing on the ground as the rocket starts out, and the temperature of the gas collected in the box is measured after the rocket has left, do you expect that temperature to be higher, lower, or the same as the original temperature of the store of gas in the rocket?

  + \(a) A cylinder containing helium gas is closed with a movable piston which has negligible friction. A man pushes on the piston and drives it in quickly, compressing the helium. The helium warms up. Why does the helium warm up? Discuss the mechanism of the warming up in terms of molecular behavior. \
    #h(1em)\(b) A cylinder with a movable piston contains compressed helium. The piston is released and the helium pushes it out and cools. Explain in terms of molecular behavior how the helium cools. \
    #h(1em)\(c) A large box with a good vacuum in it contains a small bottle of compressed helium. A trigger is arranged to remove the stopper of the helium bottle. When the helium is let out of the bottle, no change of temperature is observed after the release is all over. Explain, from the point of view of molecular behavior, why the helium does not change temperature when it expands into the big box. \
    #h(1em)\(d) Although compressed helium shows no final change of temperature, some other gases show a noticeable cooling after they have expanded into vacuum from high compression. What does that tell you about these other compressed gases?
]

=== FURTHER READING

These suggestions are not exhaustive but are limited to works that have been found especially useful and at the same time generally available.

BROWN, SANBORN C., _Count Rumford_. Doubleday Anchor, 1962: Science Study Series. Good, readable, historical information. (Chapters 7, 10, and 12)

DAVIS, KENNETH S., and DAY, JOHN ARTHUR, _Water—The Mirror of Science_. Doubleday Anchor, 1961: Science Study Series. (Chapters 1 and 5)

HOLTON, G., and ROLLER, D. H. D., _Foundations of Modern Physical Science_. Addison-Wesley, 1958. Heat, molecular motion, and the conservation of energy. (Chapters 16, 17, 18, 19, and 20)

HUGHES, DONALD J., _The Neutron Story_. Doubleday Anchor, 1959: Science Study Series. (Chapters 2, 5, and 6)

MACDONALD, D. K. C., _Near Zero_. Doubleday Anchor, 1961: Science Study Series. Entire book is an excellent supplement for this chapter.

ROGERS, ERIC M., _Physics for the Inquiring Mind_. Princeton University Press, 1960. A good discussion of kinetic theory. (Chapters 25–30)

SANDFORT, JOHN F., _Heat Engines_. Doubleday Anchor, 1962: Science Study Series. (Chapters 3, 4, 5, and 6)

// 本章正文止于 p.460（FURTHER READING 末条 SANDFORT）；p.461 为空白页，p.462 为 Part IV 分隔页（印 "part IV"，属 main.typ 的 #part，不录入本章）。全章 p.444–460 至此录完。
