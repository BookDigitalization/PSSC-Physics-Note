= Refraction
#import "/common/series.typ": *

// p.220
== Refraction

In order to make an experimental study of reflection we set up apparatus to observe single pencils and beams of light being reflected from surfaces. By systematic observations we arrived at two simple laws of specular reflection. These laws, in turn, make it possible to explain the formation of images in both plane and curved mirrors. We thus see that the reduction of a wide range of phenomena to a couple of straightforward laws is a great gain in simplicity and gives us a powerful tool for prediction. It would be difficult to remember the characteristics of all the images we can produce with different mirrors and a wide variety of positions for the object. If, however, we know how to use these two laws we can arrive at a detailed description of the image formed by any combination of mirrors. Further, we can predict what kinds of images will be formed by mirrors of types that we have not studied experimentally.

Let us see if a similar study will give us simple explanations of the second group of optical phenomena we discussed in Chapter 11. There we noted that light penetrates the surface of certain materials and in doing so often changes its direction. This bending of a light beam as it passes from one material into another we called _refraction_. We saw some examples of refraction in the floating-coin illusion (Fig. 11-2) and in the bent-stick illusion (Fig. 11-1). Although the effect of the bending of light is clearly shown by/* p.221 */ such observations, they tell us little about what happens to individual pencils of light. We can simplify our study by isolating a single refracted pencil of light as shown in Fig. 13-1. This photograph shows a rather broad pencil of light passing through air, and entering the water in an aquarium. Notice that the direction of the pencil changes abruptly at the water surface and some of the light is reflected from the surface, back into the air.

// FIG 13-1: 照片（水槽中光束折射，圆形刻度盘），印刷页 p.220 右栏下方；原书图注全文（照片上方）：13-1 Light passing from air into water.
#todofig("13-1")[Light passing from air into water.]

We may call the incoming pencil of light the _incident pencil_, as we did in our study of reflection. In Fig. 13-1 the angle between this pencil and the normal to the surface is the _angle of incidence_. The light pencil after bending at the water surface is called the _refracted pencil_, and the angle that it makes with the normal is the _angle of refraction_.

By inserting a white plastic protractor into the aquarium, as in the figure, we can learn more about the direction taken by these rays. When we place the protractor perpendicular to the water surface so that the incident rays just glance along the protractor surface, the refracted rays just glance along the protractor surface also. We may repeat this experiment with different angles of incidence and different pairs of materials. For most materials we find the same result. It is summarized in the first law of refraction:

// FIG 13-2: 照片（四幅：光进入玻璃的折射，量角器刻度盘），印刷页 p.221 下部；原书图注全文（照片上方）：13-2 The refraction of light entering glass at different angles of incidence.
#todofig("13-2")[The refraction of light entering glass at different angles of incidence.]

// p.222
_The incident ray, the refracted ray, and the normal to the surface are all in the same plane._#footnote[In some crystalline substances the incident ray, the normal to the surface, and the refracted ray are not in the same plane.]

Notice the similarity between the first law of refraction and the first law of reflection (Section 12-4).

== Experiments on the Angles in Refraction

The second law of reflection tells us that the angles of incidence and reflection are equal. Will experimental observation help us to arrive at some similar relationship between the angles of incidence and refraction?

If we wish to make reasonably accurate measurements of the angles of incidence and refraction, we need narrower pencils of light than those shown in Fig. 13-1, so that we can approximate single rays. We must change the angle of incidence through a wide range and measure the various angles of refraction. Finally we must do all this for various pairs of materials to find a general law.

Using air and glass we carried out the experiment indicated in Fig. 13-2. We constructed a light source that is moved easily through an angle of nearly 90 degrees and is adjustable so that the narrow pencil of light coming from it can just glance along the surface of a piece of white paper to make the pencil visible. A semicircle of glass, placed in the path of the pencil of light as shown, served as the second material. The back of this plate was ground until slightly rough and then painted white so that the pencil is visible as it traverses the glass. The glass semicircle is mounted on a circular scale with both centers at the same point, and the normal to the diameter of the semicircle passes through zero on the scale indicating the number of degrees. The incoming narrow ray is directed exactly at the common center. We can therefore measure the angle of incidence and the angle of refraction associated with it. The reflected ray is also visible in the pictures, and we can use the measured angle of reflection to check the accuracy of alignment.

Pictures were made with this experimental arrangement with the pencil of light adjusted to angles of incidence of 0°, 10°, 20°, 30°, 40°, 50°, 60°, 70°, and 80°. Some of the pictures are shown in Fig. 13-2, and all the data appear in Table 1. Study this series of pictures carefully. Do you agree that the following conclusions can be reached?

(1) The angle of refraction for light passing from air to glass is always less than the angle of incidence, except when the latter is 0°.

(2) The behavior of the reflected pencil is described by the ordinary laws of specular reflection.

(3) The light passing through the glass travels along a radius and therefore hits the curved surface perpendicularly. It is not refracted at this boundary but goes straight out as it passes again into the air.

#pagebreak(weak: true)
#align(center)[#text(weight: "bold")[TABLE 1]]

#table(
  columns: (auto, auto, auto),
  align: (right, right, right),
  inset: (x: 6pt, y: 2.5pt),
  stroke: none,
  table.hline(stroke: 0.8pt),
  table.header(
    table.cell(align: center)[*ANGLE OF \ INCIDENCE $i$ \ IN DEGREES*],
    table.cell(align: center)[*ANGLE OF \ REFRACTION $r$ \ IN DEGREES*],
    table.cell(align: center)[*RATIO $i\/r$*],
  ),
  table.hline(stroke: 0.4pt),
  [0], [0], [Indeterminate],
  [10], [6.7], [1.50],
  [20], [13.3], [1.50],
  [30], [19.6], [1.53],
  [40], [25.2], [1.59],
  [50], [30.7], [1.63],
  [60], [35.1], [1.71],
  [70], [38.6], [1.81],
  [80], [40.6], [1.97],
  table.hline(stroke: 0.8pt),
)

#align(center)[_Relation between the angle of incidence $i$ and the angle of refraction $r$ for the passage of light from air to glass._]

Each of these observations will be important to us eventually. For the moment let us concentrate on the first, studying the relation of the angles more closely. Table 1 shows the values of the angle of incidence $i$ and refraction $r$ which we measured.

Certainly, angle $r$ is always smaller than the corresponding angle $i$. We might try to investigate the ratio $i\/r$ to see whether it is constant, but we find, as shown in the last column of Table 1, that when we calculate the ratios they vary from about 1.5 at small angles $i$ to more than 1.9 when $i = 80 degree$. The ratio is not a constant, but the angles of refraction do vary in a regular way with the angles of incidence. This regular relation becomes clear when we plot the graph shown in Fig. 13-3. This is the graph of the angle $r$ versus angle $i$. It was made by plotting the experimental points, which are marked, and drawing a smooth curve through the points.

// p.223
// FIG 13-3: 曲线图（$r$ 对 $i$：air 直线、water 虚线、glass 实线带实验点），印刷页 p.223 顶部通栏；原书图注全文（图下方）：13-3 Graph of r versus i.
#todofig("13-3")[Graph of $r$ versus $i$.]

We can use the graph to predict what the angle of refraction would be for any given angle of incidence. For example, we can be quite sure what angle of refraction we shall find when the angle of incidence is 45°. From the graph we get 27.8°. A measurement taken with the same apparatus with which we got our original data gave the value 27.6°, in close agreement with our expectation.

Now a question naturally arises. Is the graph we have drawn correct for all pairs of materials, or is it true only for the passage of light from air into glass? To answer this question we may try a new experiment with a different pair of materials. The dashed line in Fig. 13-3 shows the graph obtained from a series of measurements made with light passing from air into water. Notice that for a given angle of incidence the angle of refraction is always greater in water than it is in glass. Furthermore, when light just passes from air into more air of the same density, the pencil of light is not bent and therefore $r = i$. This gives a straight-line graph at 45° slope instead of a curve that bends over. Evidently, different pairs of materials lead to different graphs of $r$ versus $i$.

== The Index of Refraction: Snell's Law

It is possible to perform a series of similar experiments, using many different materials, and to plot a whole series of graphs of the type shown in Fig. 13-3. A book full of these graphs could be very useful in describing just how light is refracted in any pair of substances that have been studied. But it is less convenient than having a single law.

We have already tried the relation $i\/r = "constant"$ and found that it does not hold for all angles. But, as Fig. 13-4 shows, for small angles of incidence the law is that $i\/r$ is constant, about 1.5 for glass and 1.33 for water. At larger angles the constancy fails, and $i\/r$ rises.

One way to look for a convenient representation of the relation of $r$ to $i$ is to try to extend the constancy of the ratio $i\/r$ by finding simple functions of $i$ and $r$ that maintain the constant ratio at all angles. Following this program we would look for functions which are proportional to the angles when they are small and which compensate for the rise in $i\/r$ when the angles get large. That we shall find such functions is not clear before we start; in fact, data on refraction/* p.224 */ were known to Ptolemy and used for a thousand years before an adequate simple law of refraction was stated. Finally in 1621 Willebrord Snell found a beautiful way to describe the relation of $i$ and $r$. The same relation was published by Descartes in 1638 in the form we now use.

// FIG 13-4: 曲线图（$i\/r$ 对 $i$：air to glass 实线、air to water 虚线），印刷页 p.224 顶部通栏；原书图注全文（图下方，斜体）：13-4 Graph of i/r versus i.
#todofig("13-4")[Graph of $i\/r$ versus $i$.]

We can explain the discovery of Snell and Descartes with the aid of Fig. 13-5. In the figure a ray of light is indicated coming in from the upper left. It enters the glass at the point $P$ where it is refracted. A circle has been drawn in the plane of the rays with its center at $P$; and the normal to the surface of the glass is shown. The arcs $A B$ and $E D$ on the circumference of the circle are proportional to the angles $i$ and $r$. Therefore

$ i/r = (A B)/(E D). $

This is the ratio plotted in Fig. 13-4, the ratio found to be nearly constant for small angles but not for large ones.

In effect, what Descartes and Snell did was to try to relate $i$ and $r$ by examining the ratio of the semichords $A C$ and $F D$. That is, in place of $A B\/E D$ they calculated $A C\/F D$ for a wide range of angles. For small angles, their ratio is the same as $i\/r$ because the chords and arcs are almost equal, but for large angles the chords and arcs are substantially different so that the chord ratio behaves differently. Let us look at this chord ratio for our experimental data taken with glass (Table 1).

We can find $A C\/F D$ by measuring the semichords in a series of figures like Fig. 13-5. We make the figures with the measured angles $i$ and $r$ from our table of experimental results. Measuring the semichords and calculating their ratio gives the results shown in Table 2.

#pagebreak(weak: true)
#align(center)[#text(weight: "bold")[TABLE 2]]

#table(
  columns: (auto, auto, auto, auto, auto),
  align: (right, right, right, right, right),
  inset: (x: 6pt, y: 2.5pt),
  stroke: none,
  table.hline(stroke: 0.8pt),
  table.header(
    table.cell(align: center)[*$i$ \ IN DEG.*],
    table.cell(align: center)[*$A C$ \ IN CM*],
    table.cell(align: center)[*$r$ \ IN DEG.*],
    table.cell(align: center)[*$F D$ \ IN CM*],
    table.cell(align: center)[*$A C\/F D$*],
  ),
  table.hline(stroke: 0.4pt),
  [10], [3.47], [6.7], [2.30], [1.50],
  [20], [6.84], [13.3], [4.60], [1.49],
  [30], [10.00], [19.6], [6.71], [1.49],
  [40], [12.83], [25.2], [8.52], [1.51],
  [50], [15.32], [30.7], [10.20], [1.50],
  [60], [17.32], [35.1], [11.50], [1.51],
  [70], [18.79], [38.6], [12.50], [1.50],
  [80], [19.69], [40.6], [13.02], [1.51],
  table.hline(stroke: 0.8pt),
)

#align(center)[_The ratio of the semichords for the refraction of light in glass (see Fig. 13-5). The constancy of the ratio of the semichords (last column) illustrates Snell's law._]

// p.225
Our measurements of $i$, $r$, $A C$, and $F D$ are not absolutely precise; our last written figures are indeed subject to slight question in each case. Nevertheless the values of $A C\/F D$ are very nearly the same for all the angles of incidence; and it seems very likely that $A C\/F D$ is a constant. The value of this constant for the particular kind of glass we used is clearly between 1.49 and 1.51, probably very close to 1.50. If we assume that we really are dealing with a constant and in line with our data try the value 1.50, we find that all our measurements are compatible. All agree with 1.50 to within experimental accuracy. Better experiments with smaller experimental uncertainties confirm that we have a constant whose value is close to 1.50.

We can also get the same ratio by using what are known as the sines of the angles. In a right triangle (Fig. 13-6) we define the sine of one of the acute angles as the ratio of the side opposite this angle to the hypotenuse:

$ sin A = a/c. $

The sines of all angles have been tabulated, and a table is included in the Appendix. Looking back at Fig. 13-5, we see that

$ sin i = (A C)/(A P) "and" sin r = (F D)/(P D) $

Because $A P$ and $P D$ are both radii of the same circle we can express $sin r$ as $F D\/A P$; and consequently

$ (sin i)/(sin r) = ((A C)/(A P))/((F D)/(A P)) = (A C)/(F D). $

The ratio of the sines of the angles of incidence and refraction is the same as the ratio of the semichords. It is equal to the same constant that we found experimentally for their ratio. In going from air to glass, therefore,

$ (sin i)/(sin r) = 1.50 $

according to our experiments. Because the sines of all angles have been tabulated, this form of our result is often more convenient than the expression in terms of the ratio $A C\/F D$. We need not construct and measure the semichords on a set of drawings; we only look up the values of sines in the tables. (See Appendix.)

// FIG 13-5: 线条图（折射几何：圆、法线、入射线与折射线，标注 B、A、C、P、r、F、D、air、glass），印刷页 p.225 右栏上部；原书图注全文：13-5 The geometry of refraction from which Snell's law is found.
#todofig("13-5")[The geometry of refraction from which Snell's law is found.]

// FIG 13-6: 线条图（直角三角形，顶点 A、B、C，边 a、b、c，直角在 C），印刷页 p.225 右栏中部；原书图注全文：13-6 The sine of angle A is a/c.
#todofig("13-6")[The sine of angle $A$ is $a/c$.]

The use of the sines of $i$ and $r$ in place of the angles has allowed us to carry through our idea of trying to find a function that gives a constant ratio at all angles, large angles as well as small. We have thus found a simple law of refraction describing the passage of light from air to glass at any angle.

The next question is obvious: when the light passes from air into some other substance, is the ratio $sin i\/sin r$ also independent of the angle of incidence? For many substances the experimental answer is "yes." For water, for example, $sin i\/sin r$ is constant, and the value of the constant is 1.33. We might even have expected this value since we already know that $i\/r$ for water is about 1.33 for small angles where the ratio of the sines and the ratio of the angles is nearly the same. (See Fig. 13-4.) For other substances/* p.226 */ the constant ratio $sin i\/sin r$ has different values. The value for a particular substance is a property of the substance like its boiling or melting temperature. It may even help to identify the substance. The constant is called the _index of refraction_ of the substance or, if you want to be more careful, the index of refraction for light going from air into the substance. Some of these indices are listed in Table 3.

The law that $sin i\/sin r$ is constant for all angles of incidence is Snell's law. It tremendously simplifies our description of refraction. If we wish to know how light will be bent on entering any material from air, we need have available only the index of refraction of the material. A collection of these indices, sufficient to include nearly all important substances, can be placed on a single page of a book and can replace many books full of graphs of the type shown in Fig. 13-3. Further, when we start on the development of a theory, or model, of light in Chapter 14, we now have a simple and general law of behavior of light that our theory must explain. We can test any model that we invent by seeing whether it can account for Snell's law, the second law of refraction for which we have been searching.

== The Absolute Index of Refraction

We should note that all our photographs of the refraction of light have been for cases of light passing from _air_ into glass, or water, etc. What would we find for the index of refraction when the light travels from a _vacuum_ into glass? As a matter of fact, with the limited accuracy of our experimental equipment, we would notice no difference: the same value for the index would result. This we might expect because of the very low density of air. But measurements made with great precision actually show a slightly greater index for light passing from a vacuum into glass than for air to glass. For a sample of glass with index 1.50000 in air, the index in a vacuum is 1.50044.

The index of refraction of any substance in a vacuum is called its absolute index of refraction. The value of the index from air to the substance is so close to the value of the absolute index that we rarely need to distinguish between them.

#pagebreak(weak: true)
#align(center)[#text(weight: "bold")[TABLE 3]]

#table(
  columns: (auto, auto),
  align: (left, right),
  inset: (x: 6pt, y: 2.5pt),
  stroke: none,
  table.hline(stroke: 0.8pt),
  table.header(
    table.cell(align: center)[*SUBSTANCE*],
    table.cell(align: center)[*INDEX OF REFRACTION*],
  ),
  table.hline(stroke: 0.4pt),
  [Glass#footnote[The index of glass depends on its composition. Most ordinary glasses have indices slightly above 1.5.]], [1.5-1.9],
  [Diamond], [2.42],
  [Fused quartz], [1.46],
  [Quartz crystal], [1.54],
  [Glycerin], [1.47],
  [Carbon disulfide], [1.63],
  [Oleic acid], [1.46],
  [Water], [1.33],
  table.hline(stroke: 0.8pt),
)

// FIG 13-7: 照片（光通过平行面玻璃砖），印刷页 p.226 右栏中部；原书图注全文：13-7 Light passing through a block of glass with parallel faces.
#todofig("13-7")[Light passing through a block of glass with parallel faces.]

// FIG 13-8: 线条图（光通过平行面玻璃砖的光路图，标注 theta_air、theta_glass、theta_glass、theta_air），印刷页 p.226 右栏下部；原书图注全文：13-8 The angles and their relations for light passing through a block of glass with parallel faces.
#todofig("13-8")[The angles and their relations for light passing through a block of glass with parallel faces.]

// p.227
== The Passage of Light from Glass (or Water) to Air: Reversibility

Thus far we have concentrated our attention on what happens to light as it enters glass or some other substance from air. Suppose that we now investigate what happens when light goes in the opposite direction, from glass into air. We have already found out that when light reaches the surface along the normal, the part that goes out enters the air without being bent. To find out what happens when the light approaches the glass-air surface at other angles we may make use of a glass block with parallel surfaces. As we see in Fig. 13-7, a pencil of light that is incident on one side of the glass leaves the glass on the other side traveling parallel to the incident direction. The refraction in going from glass to air, therefore, is exactly the opposite of the refraction in going from air to glass.

This situation is illustrated in the ray diagram of Fig. 13-8. Here the light is traveling in the direction shown by the arrows. As it passes from air to glass, the angle of incidence is $theta_"air"$ and the angle of refraction is $theta_"glass"$. The two are related according to Snell's law by the equation:

$ (sin theta_"air")/(sin theta_"glass") = n_"glass", $

where $n_"glass"$ is the index of refraction of light passing from air into glass (very nearly the absolute index of glass). When the light approaches the second surface on its way from glass to air, it is incident on the surface at the angle $theta_"glass"$ because the two surfaces are parallel. Furthermore we found experimentally that the rays entering and leaving the glass are parallel; and since the two normals are parallel, the two angles in air are equal. Therefore the rays leave the glass at the angle $theta_"air"$. We can therefore conclude that in leaving the glass the angles of incidence and of refraction are related as

$ sin i/sin r = (sin theta_"glass")/(sin theta_"air") = 1/n_"glass". $

This is Snell's law again, the ratio of $sin i$ to $sin r$ is a constant; and the index of refraction for light going from glass to air is just the inverse of the index for light going the other way. Because one index is the inverse of the other, we do not need two indices of refraction, one from air to glass and another from glass to air. We can use the single air-to-glass index, and write the relation of the angles in passing either from air to glass or from glass to air as

$ sin theta_"air" = n_"glass" sin theta_"glass". $

From experiments in which light goes from other substances into air we conclude that Snell's law applies equally well to light entering or leaving a substance. It is therefore convenient to write the law in the general form

$ sin theta_"air" = n_m sin theta_m, $

where $n_m$ is the index for light going from air into the material $m$, and $theta_m$ is the angle between the normal to the surface and the rays in that material. The letter $m$ stands for the name of the material. For example, for light traveling from air to diamond or diamond to air, we will have

$ sin theta_"air" = n_"diamond" sin theta_"diamond" \
  = 2.42 sin theta_"diamond". $

The general relation, $sin theta_"air" = n_m sin theta_m$, implies that light paths described by Snell's law are reversible. In this respect they are just like light paths in which specular reflection takes place (Section 12-7). You can easily convince yourself of this reversibility with experiments like this: Suppose one of us is under water and the other above. As in Fig. 13-9, we are looking each other in the eye. From the general form of Snell's law, the path of the rays of light going through the water's surface is described by

$ sin theta_a = 1.33 sin theta_w $

regardless of whether $theta_a$ or $theta_w$ is the angle of incidence; thus the light rays from your eye to mine should follow the same path as those from my eye to yours. Now comes the test. We arrange a barrier ($c$ in Fig. 13-9) with a small hole in it that you can just see my eye through it. I then find that this is just the position of the barrier that also allows me to see your eye. Many experiments with many different substances confirm the prediction of Snell's law and the laws of reflection that such light paths are reversible.

// p.228
// FIG 13-9: 插图（潜水员与栈桥上持卡片的人互视，标注 (c)、theta_air、theta_water），印刷页 p.228 左栏上部；原书图注全文：13-9 The reversibility of light paths.
#todofig("13-9")[The reversibility of light paths.]

== The Passage of Light from Glass to Water

We can now predict what happens when light goes from glass to water. Suppose for a moment there is a layer of air between two parallel surfaces of glass and water as in Fig. 13-10. Then as the light leaves the glass, it goes into the air at angle $theta_"air"$ such that

$ sin theta_"air" = n_"glass" sin theta_"glass". $

It next enters the water and proceeds through the water at angle $theta_"water"$ such that

$ sin theta_"air" = n_"water" sin theta_"water" $

Therefore

$ n_"glass" sin theta_"glass" = n_"water" sin theta_"water". $

This expression relates $theta_"water"$ to $theta_"glass"$, and is independent of the thickness of air between the glass and the water. Consequently we may hope that it relates $theta_"glass"$ to $theta_"water"$ in the special case when the thickness of the air layer is zero; that is, when the water and glass are touching. Indeed, if you try it, you will find that this relation holds. Further, it is not restricted to glass and water. In general, for two materials, 1 and 2, for which Snell's law holds

$ n_1 sin theta_1 = n_2 sin theta_2 $

no matter which way the light is going. The symmetry of this form of Snell's law shows the reversibility of light paths as they pass any surface for which the law is valid.

It may seem that in going from the form $sin i\/sin r = "const"$ to $n_1 sin theta_1 = n_2 sin theta_2$, we have substantially modified Snell's law. That this is not the case, we can see by a slight rearrangement of the above equation. In going from material 1 to material 2, $theta_1$ is the angle of incidence, and $theta_2$ is the angle of refraction. Our general statement can then be read

$ sin i/sin r = (sin theta_1)/(sin theta_2) = n_2/n_1. $

It still says that the ratio of the sines of the angle of incidence and refraction is a constant since $n_2\/n_1$ is constant. This constant is called the _relative_ index of the two materials or the index of refraction of light passing from material 1 into material 2. It is often written $n_(12)$ (read $n_"one two"$).

// FIG 13-10: 线条图（光经空气层从玻璃进入水的光路图，分层标注 glass、air、water，角度 theta_glass、theta_air、theta_air、theta_water），印刷页 p.228 右栏下部；原书图注全文：13-10 Light passing from glass to water through a layer of air.
#todofig("13-10")[Light passing from glass to water through a layer of air.]

// p.229
The statement

$ (sin theta_1)/(sin theta_2) = n_(12), $

therefore, takes us back to the basic statement of the law.

Moreover, since

$ n_(12) = n_2/n_1, $

we can find the relative indices for any pairs of materials in terms of their absolute indices. From the relatively few absolute indices, all the relative indices can be computed. For example, the relative index for light going from water to glass is

$ n_"wg" = n_g/n_w = (1.50)/(1.33) = 1.13. $

== Total Internal Reflection

If we apply Snell's law blindly to all possible cases, we soon get into trouble. A difficulty arises when we try to compute the direction of the refracted ray for light traveling from a medium with a higher absolute index of refraction to a medium with a lower index. For example, consider light passing from glass, with $n = 1.50$, to air, at the particular angle of incidence of 41.8°. The sine of this angle is 0.667. The sine of the angle of refraction is given by Snell's law as

$ sin theta_"air" = n_"glass" sin theta_"glass". $

Hence

$ sin theta_"air" = 1.50(0.667) = 1.00. $

When $sin theta = 1$, $theta$ is 90°; therefore $theta_"air"$ is 90°. In other words, the refracted light emerges from the glass in a direction parallel to the surface; it just glances along the surface. This angle of refraction is the largest one possible. What if a beam strikes the surface at an angle of incidence greater than 41.8°?

Let us try to set up an experiment that will tell us what actually happens. We can do this with the arrangement shown in Fig. 13-11, in which several pencils of light, diverging from one another, enter the left side of a glass prism. After refraction at the first surface, they meet the surface at the top of the prism at different angles. Notice that the pencils in the right-hand part of the beam do not result in any refracted pencils; instead, they are totally reflected back into the glass. This phenomenon is known as _total internal reflection_. The smallest angle of incidence for which total internal reflection occurs is called the _critical angle_. If you measure the angle of incidence for the last two pencils on the right you will find that they are larger than 41.8°.

In general for light going from medium 1 into medium 2 as in Fig. 13-11, the critical angle in medium 1 occurs when $theta_2 = 90 degree$; then from Snell's law,

$ n_1 sin theta_1 &= n_2 sin theta_2, \
  "we get" quad n_1 sin theta_c &= n_2; \
  "or" quad sin theta_c &= n_2/n_1. $

Clearly, total reflection can occur only when $n_1$ is greater than $n_2$.

It may seem strange that light suddenly stops being refracted and is totally reflected when the critical angle is reached. In fact there is no sudden change. As you see in Fig. 13-11, when the angle of incidence at the glass-to-air surface/* p.230 */ increases, more light (a brighter beam) is reflected and less light (a dimmer beam) is refracted; and as the critical angle is approached, we arrive at the point where all the light is reflected and none transmitted.

Sometimes light is piped around corners by means of total internal reflections. The "light pipe" consists of a cylindrical rod of transparent plastic. Light enters at one end of the rod nearly normal to the end surface. Any part of this light which reaches the side walls will have an incident angle greater than the critical angle and therefore will not escape into the surrounding air. Instead, a succession of total reflections will carry it around in the rod and it will finally emerge at the far end.

An interesting example of total internal reflection may be seen by a fish that looks upward through the surface of a large, smooth pond or lake (Fig. 13-12). He sees the trees around the pond hanging overhead in a small circle. They are surrounded by a mirror that reflects a man swimming near the bottom so that he appears to be swimming somewhere above the surface.

== Refraction by Prisms; Dispersion

When we send light through a slab of glass having parallel faces, the rays emerging are parallel to the incident rays. We can, however, change the direction of a light beam by using a piece of glass with two nonparallel faces (Fig. 13-13). In fact, whenever the two faces are not parallel, the light will emerge in a new direction.

Furthermore, a careful examination shows that, even when the incident beam is made of parallel pencils of light, the beam emerging from the prism diverges, or spreads out (Fig. 13-14). To investigate this spreading, which does not seem to be quite consistent with the laws of refraction, we shall allow the light to travel a considerable distance from the prism and then examine it. We shall use a very narrow incident pencil so that the spreading will be large compared to the pencil width. A simple arrangement for doing this is shown in Fig. 13-15 (a). Light from a distant white source, such as the sun or an incandescent light bulb, is allowed to pass through a narrow aperture in an opaque barrier. This aperture produces a

// FIG 13-11: 照片（多束光进入玻璃棱镜，部分全反射），印刷页 p.229 右栏下部；原书图注全文：13-11 Pencils of light entering a glass prism from the lower left. The two pencils entering nearest the bottom of the prism are totally reflected at the horizontal glass-to-air surface; the other four pencils are partially reflected and partially refracted at this surface.
#todofig("13-11")[Pencils of light entering a glass prism from the lower left. The two pencils entering nearest the bottom of the prism are totally reflected at the horizontal glass-to-air surface; the other four pencils are partially reflected and partially refracted at this surface.]

// FIG 13-12: 线条图（鱼看岸上树与水中人的虚像光路图），印刷页 p.230 下部通栏；原书图注全文：13-12 The effect of refraction and total reflection on the images seen by a fish. The rays of light from the tree appear to be coming from the virtual image up in the sky. Because this image is far away, the fish may not notice that the trunk stretches off toward infinite distance. From his point of view it is foreshortened. The fish can hardly see any of the ground, because it is compressed into such a small angle in the image. (The images of the swimmer and of the tree were drawn by following more than one ray from each of several points, such as the top of the tree, its base, and so on. Only one of the rays is shown from each point.)
#todofig("13-12")[The effect of refraction and total reflection on the images seen by a fish. The rays of light from the tree appear to be coming from the virtual image up in the sky. Because this image is far away, the fish may not notice that the trunk stretches off toward infinite distance. From his point of view it is foreshortened. The fish can hardly see any of the ground, because it is compressed into such a small angle in the image. (The images of the swimmer and of the tree were drawn by following more than one ray from each of several points, such as the top of the tree, its base, and so on. Only one of the rays is shown from each point.)]

// p.231 起的内容（Section 13-8 的后续段落、Fig. 13-13 … 13-15 及本章后段）留给下一批次，未录入。
