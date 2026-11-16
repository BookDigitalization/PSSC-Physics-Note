= Heat, Molecular Motion, and Conservation of Energy
#import "/common/series.typ": *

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

// FIG 25-1: 线条图（(a) 分子射向墙面 A 的箭头群与虚线轨迹，标 "area A of wall"；(b) 墙前虚线矩形内的点群与箭头，下方标 vt 距离），印刷页 p.446 右栏（(a) 在左栏下部）；原书图题全文：25-1 (a) The molecules move toward the wall with velocity v. From what volume do the molecules come that reach the area A of the wall in time t? (b) The dots show the original positions of the molecules. The arrows show how far they get in time t—unless they hit the wall. Notice that all the molecules starting within the distance vt of the wall hit it. All those starting farther away do not get to the wall in time t. Therefore those molecules reaching the wall come from a volume of base A and height vt.
#todofig("25-1")[(a) The molecules move toward the wall with velocity $v$. From what volume do the molecules come that reach the area $A$ of the wall in time $t$? (b) The dots show the original positions of the molecules. The arrows show how far they get in time $t$—unless they hit the wall. Notice that all the molecules starting within the distance $v t$ of the wall hit it. All those starting farther away do not get to the wall in time $t$. Therefore those molecules reaching the wall come from a volume of base $A$ and height $v t$.]

// p.447
molecules we have considered which are coming toward the wall, there is an equal number of molecules now leaving the wall. In all there are twice as many molecules per unit volume.

Now look back at our equation for the pressure. When we double the pressure _and_ double the number of molecules per unit volume, we need make no change in the equation. Consequently,

$ P = m v^2 frac(N, V) $

gives the pressure of a gas of molecules bouncing back and forth between the two walls in a container. It expresses the pressure according to a rather good model of a gas.

In a moment we shall make the model even better, but we already find in this model all the features we discussed in Chapter 9. Briefly, the pressure is proportional to the number of molecules per unit volume $N / V$ and to the kinetic energy $m v^2 / 2$ of each molecule. This result agrees with Boyle's law and with the idea that the Kelvin temperature is proportional to the kinetic energy. At a given temperature, then, $m v^2$ has the same value for all kinds of molecules. Consequently, the model predicts that the pressure is proportional to the number of molecules and inversely proportional to the volume they occupy, regardless of the nature of the gas. This is just what we found for real gases as long as the molecules are far apart.

In establishing the relation

$ P = m v^2 frac(N, V), $

we have introduced all the essential factors in a molecular model of gas pressure. However, there are two final improvements we shall make in the model: we shall make the molecules move about in all directions instead of confining them to motion perpendicular to the walls and we shall allow them to have different speeds instead of assuming that all move at the same speed.

In a gas it is the random thermal motions of the molecules that bring them to the walls. The molecules go into the wall at all angles, not just perpendicularly. The net effect (as we show in the box) is to replace $m v^2$ by $frac(1,3) m v^2$. In a

// p.448
#sidebar[
  #align(center)[*TAKING ACCOUNT OF THE RANDOM DIRECTIONS OF MOLECULAR MOTION*]

  In Section 25-1 we show that a stream of molecules hitting a wall head on exerts a pressure on the wall

  $ P = m v^2 frac(N, V). $

  When the wall is bombarded by molecules coming at it in all directions, the pressure is

  $ P = frac(1,3) m v^2 frac(N, V). $

  We can account for the extra factor $frac(1,3)$ in the case of bombardment in all directions as follows: First, the components of molecular momentum parallel to the wall lead to no force on the wall. This is true because along every line parallel to the wall equal numbers of molecules move in opposite directions. And therefore equal numbers of molecules hit the wall with parallel components in one direction and with parallel components in the opposite direction. Now that we are rid of the parallel components, we look at the perpendicular components. In place of the momentum $m v$, we must now use the component $m v_z$; and in place of $v$ for the speed which brings molecules to the wall, we must use $v_z$. Therefore in place of $m v^2$ we must now have $m v_z^2$. In other words, the square of one component of the velocity replaces the square of the velocity.

  In the gas the velocities of the molecules must point equally often in all directions. We must therefore find the relation of the average of the square of the particular component $v_z$ to the square of the vector $v$ when the vector points equally often in every direction. This can be done by expressing $v^2$ in terms of the squares of its components along three rectangular directions, say $x$, $y$, and $z$, where we have chosen $z$ as the direc-

  // FIG 25-2: 线条图（三维直角坐标 x、y、z 与速度矢量 v 的分量分解：v_x 沿 x、v_y 沿 y、v_z 竖直虚线，v_∥ 在 xy 面内，阴影直角三角形带竖直细线填充），印刷页 p.448 框内右部；原书图题全文：25-2 By the Pythagorean theorem, in the shaded right triangle v² = v∥² + vz². And v∥² = vx² + vy² by using the same theorem on the right triangle with sides vx, vy, and v∥. Therefore, v² = vx² + vy² + vz².
  #todofig("25-2")[By the Pythagorean theorem, in the shaded right triangle $v^2 = v_parallel^2 + v_z^2$. And $v_parallel^2 = v_x^2 + v_y^2$ by using the same theorem on the right triangle with sides $v_x$, $v_y$, and $v_parallel$. Therefore, $v^2 = v_x^2 + v_y^2 + v_z^2$.]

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
#todofig("25-3")[All the energy fed into a gas of monatomic molecules goes into center-of-mass motion of the molecules, as indicated in (a). Complex molecules, like those in (b), can also rotate and vibrate. Therefore, part of the incoming energy goes into rotation and vibration, and not all of it raises the temperature.]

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

We already have clues to the evaluation of the energy stored in internal motions and positions. When the golf ball collides with and sticks to the putty ball, the temperature of both balls increases. When a car is stopped suddenly, apparent kinetic energy is lost; but the brakes warm up. When a meteor is slowed down in the earth's atmosphere, it gets so hot that it usually vaporizes completely. Where energy disappears from the visible motions and from the potential energy of the separation of visible bodies, we frequently notice a rise in temperature.

The temperature of a gas is a measure of the average $m v^2$ of its molecules. At least in the case of simple gases, the number of molecules affected times the change in temperature measures the energy which is fed into or out of the random internal motions. For other substances (for which we do not have such a simple model), the energy fed in may also go into changing internal potential energy, increasing the separations of atoms, for instance, as well as into the random motions. Nevertheless, as long as we keep the bulk volume of any substance the same, we might expect that the increase of internal energy would be reflected in

// p.453
a temperature change; a hotter body contains more internal motion than a colder one.

Now we can look back on the history of the idea of internal energy. Bacon, Galileo, Boyle, Hooke, Newton, and others conceived that the temperature of a body might be related to the "degree of motion" of the particles of which it was made. Boyle gave an illustration in the motion of a nail driven into a board. When the head prevents further motion of the nail, repeated blows of the hammer then serve to warm the nail; the motion of the hammer can no longer be imparted to the nail as a whole, Boyle said, and so is transferred to the "corpuscles" in the nail, making them move more quickly, and so producing a hot nail.

There were many contributors to the full experimental proof that internal energy must be included in the overall energy balance. Count Rumford observed the rise in temperature of cannon which he was boring. The mechanical energy supplied by horses was shown to be directly responsible for the temperature increase. Soon afterwards, the use of steam engines made it clear that at least some of the internal energy stored in fuels could be turned into mechanical energy. Quantitative demonstrations of the equivalence of various forms of energy were performed by the German physicist Julius Robert Mayer (1814-1878) and the British physicist James Prescott Joule (1818-1898).#footnote[Mayer was a physician whose interest in the sources of animal energy led him to a study of energy in general. Joule, the owner of a successful brewery, was a pupil of Dalton. Joule made many distinguished contributions to science, especially through his studies of electricity and energy conservation.]

By the time of Mayer and Joule, there were available many processes of energy conversion: mechanical to internal energy, mechanical to electrical energy, internal to mechanical energy, electrical to internal energy, etc. Joule made measurements of _many_ such conversions. In each experiment, he expressed his results in terms of _mechanical energy_, measured by raising a load against gravity, and _internal energy_ (called "heat," in his day), measured by the increase in the temperature of a given amount of water. The constancy of the conversion factor between these two measurements, over the whole wide range of his experiments, firmly established "internal energy" as a real energy form. We shall now describe in detail one such experiment to show the equivalence between mechanical energy and internal energy.

== A Quantitative Study of the Conversion of Mechanical to Internal Energy

James Prescott Joule showed that the same temperature change occurs in a fixed quantity of water—the same change in internal energy appears—whenever a given amount of mechanical energy is lost. Suppose that the water is placed in an insulated container; for example, in a large vacuum bottle. In the water there is a paddle wheel which can be turned by a falling mass $m$ as shown in Fig. 25-4. When the bearings of the paddle wheel are well lubricated, the work done by the gravitational forces on the mass $m$ measures the energy transferred from gravitational potential energy of $m$ and used to churn up the water. When the mass is stopped, the paddle wheel stops, and the water quiets down. Finally it is at rest; but we find that the temperature of the water has increased. From beginning to end only two things have changed. The mass has fallen slowly through the distance $h$, so that $m g h$ gravitational energy has disappeared, and the water has become warmer.

If mechanical energy and internal energy are equivalent energy forms, we shall always obtain the _same_ temperature rise when a _given_ amount of work is done in heating a given amount of water. In fact, a lot of different experiments have been done. They show that the temperature rise depends only on the energy transferred and not on the force or distance or the design of the paddle wheel. For example, if we double the mass of the falling body and allow it to fall only half the original vertical distance, the work done by the gravitational force is the same as before. And we find that the temperature rise of the water is exactly the same, even though the process has been carried out considerably faster.

// p.454
// FIG 25-4: 钢笔线条画（Joule 实验装置：支架上两个滑轮与重物、绝缘容器中桨轮），印刷页 p.454 上部跨全宽；原书图题全文：25-4 The apparatus for a Joule experiment, to observe the conversion of mechanical energy into internal energy. As the masses go down the paddle wheel turns, churning up the water. When the masses have fallen the distance h, gravitational potential energy mgh has disappeared and the water has become warmer. (m = the total mass that goes down.) Note that the masses go down without attaining much speed, so their kinetic energy is small.
#todofig("25-4")[The apparatus for a Joule experiment, to observe the conversion of mechanical energy into internal energy. As the masses go down the paddle wheel turns, churning up the water. When the masses have fallen the distance $h$, gravitational potential energy $m g h$ has disappeared and the water has become warmer. ($m$ = the total mass that goes down.) Note that the masses go down without attaining much speed, so their kinetic energy is small.]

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
