= Functions and Scaling

// #include 的章文件是独立作用域，不继承 main.typ 的 import；组件须在此显式引入。
#import "/common/series.typ": *
#import "/books/pssc-physics-2e/figures/ch04-figures.typ": *

// p.40
VERY OFTEN in physical science we are interested in measuring values for one physical property as we change the value of some other property by known amounts. For example, in the laboratory experiment with the bell timers we might wish to measure the time of vibration of the clapper for various loads attached to the clapper. We should then have a collection of measurements relating these two properties and probably, for neatness at least, we should want to collect these measurements into a table of data. A glance at the table allows us to find the value of one of these quantities for any value of the other quantity which appears in the table. However, suppose we wish to know the values for a case that does not appear in the table. Then it is necessary to make some estimates between the values that do appear, with a resulting uncertainty in the correctness of our estimate; or we could return to the physical system and collect additional data, which may be very inconvenient.

Another procedure is available to us which usually turns out to be both more meaningful and more accurate. We can present the data from the table in the form of a graph, thus giving some visual impression of the way the two quantities depend on each other. If we connect the experimental points with a smooth curve, it is then possible to read off intermediate points by reference to the curve. Graphical methods offer us some very powerful tools, and we shall use them frequently in this course. However, it is well to realize at the start that there are also pitfalls and uncertainties in this method, as we shall find later.

By far the most satisfactory procedure is to hunt for a mathematical relation which shows how these two quantities depend upon each other. If such a relation can be found and checked at a large number of experimental points, then the prediction of values at intermediate points can be made with high confidence and considerable accuracy. Many of the laws of physics are expressed most usefully by such mathematical relations, and we shall be constantly seeking such relations throughout this course.

In this chapter we shall discuss several common but useful examples of the way in which one quantity might depend upon another. We/* p.41 */ shall use all three methods of presenting the data—tables, graphs, and mathematical relations—to show the methods of going from one to the other. We shall then be able to discuss the interesting question of why scale models of things cannot be made to resemble exactly the original things themselves.

== Direct Proportion

Suppose we wish to look at the relation between the volume of a piece of iron and its weight. If we make measurements on pieces of iron we find that 1 ft³ weighs 440 pounds, 2 ft³ weighs 880 pounds, 3 ft³ weighs 1320 pounds, and so on. This is shown in the following table:

*Weight versus Volume of Iron*

#table(
  columns: (1fr, 1fr),
  align: center,
  [VOLUME], [WEIGHT],
  [1 ft³], [440 pounds],
  [2 ft³], [880 pounds],
  [3 ft³], [1320 pounds],
)

This kind of relation, in which doubling the volume doubles the weight, tripling the volume triples the weight, etc., is called direct proportion. It is one of the simplest relations between two quantities, and you will meet it frequently in physics.

We can display this relation between weight and volume on a graph. We must choose scales—one for the vertical direction, marking off some number of pounds for each vertical division of the paper; and one for the horizontal direction, marking off volumes in ft³. Now we can mark a point on the graph for each of the pairs of values given in the table. The graph is a straight line, as shown in Fig. 4-1. All direct proportions are represented by straight-line graphs such as this one. In a real experiment, of course, the data may not be nearly so regular as it is in our example; the points may scatter somewhat on the graph. If it is reasonable that the cause of the scatter is the experimental uncertainty of the measurements, a single straight line that passes as close as possible to all of the points is the best graph to draw.

We can describe this direct-proportion relation in other ways. In words, we can say the weight of iron “is proportional to” its volume, or weight “varies directly” with volume. In symbols we write

$ W prop V, $

where $W$ is the weight of a piece of iron, $V$ its volume, and the symbol $prop$ means “is proportional to.” If we have two different volumes of iron, $V$ and $V'$, the fact that their weights are proportional to their volumes can also be expressed as

$ frac(W', W) = frac(V', V). $

Another useful form of this relation expresses the fact that when weight and volume are related by direct proportion they have a constant ratio. If we divide the weight of a sample of iron by its volume, the result will be the same as that obtained by dividing the weight of any other sample by its volume:

$ (frac(W, V))_"one sample" = (frac(W', V'))_"another sample" = k. $

The constant $k$ is called the _proportionality constant_. In our example of iron, $k = 440$ pounds per cubic foot. We can express this relation as an equation for _any_ piece of iron:

$ frac(W, V) = k quad "or" quad W = k V. $

#fig("4-1", fig-4-1())[Graphic representation of a direct proportion. If the weight of 1 ft³ of iron were less, would the graph be steeper? or less steep?]
// 图来源：CeTZ 重绘 p.41
// FIG 4-1: 线条图（坐标图）、印刷页 p.41、图题全文：Graphic representation of a direct proportion. If the weight of 1 ft³ of iron were less, would the graph be steeper? or less steep? 图中标注：纵轴 Weight (lb.)，刻度 300 / 600 / 900 / 1200 / 1500；横轴 Volume (ft³)，刻度 1 / 2 / 3 / 4；点为 (1, 440)、(2, 880)、(3, 1320) 的直线。

// p.42
Returning to the graph, you can see from the similar triangles of base lengths 1 ft³, 2 ft³, and 3 ft³ that the ratio $W/V$ is the same for all three cases. The graph, then, presents to the eye the meaning of the equation $W = k V$. It is said to represent this equation. Because the graph of this equation is a straight line, the equation is called a _linear equation_. Any relation between $x$ and $y$ of the form $y = k x$, where $k$ is some constant, is a _linear relation_. In other words, all direct proportions are linear relations.

== Power Laws and Similar Figures

Another type of relation occurs when one quantity varies as the square of another. For example, the area $A$ of a square of side $L$ is equal to $L^2$:

$ A = L^2 quad (k = 1). $

If $L$ is measured in meters, the area $A$ will be in square meters (m²). Also, the area $A$ of a circle of radius $R$ is given by

$ A = pi R^2 quad (k = pi). $

Both of these equations show that one quantity, an area, varies with the square of another, a length.

All circles are similar figures: all have the same shape. They are just magnified or reduced copies of one another. Also, all squares are similar figures. But these are not the only similar figures. All sorts of figures may be made in magnified or reduced copies. The two curious areas in Fig. 4-2 are similar. One was made by magnifying the other until every linear dimension was tripled. You can check this statement by seeing that the sides of every square in the larger area are just three times what they are in the small one. This means that every square in the large area has just nine times the area of the corresponding small one. The total area of the large figure is therefore also nine times that of the smaller one. Just as in the case of circles and squares, the areas of any similar figures “go up as” (vary as) the square of a linear dimension. When the linear dimension is multiplied by 3, the area is multiplied by 9. In general, then, for similar figures

$ A prop L^2. $

#fig("4-2", fig-4-2())[These two figures are similar; every linear dimension of the larger figure is the same multiple of the corresponding dimension of the smaller. In this case the dimensions of the larger figure are three times those of the smaller. You can check this by measuring corresponding squares.]
// 图来源：CeTZ 重绘 p.42
// FIG 4-2: 线条图（带方格的两个相似图形）、印刷页 p.42、图题全文：These two figures are similar; every linear dimension of the larger figure is the same multiple of the corresponding dimension of the smaller. In this case the dimensions of the larger figure are three times those of the smaller. You can check this by measuring corresponding squares. 图中标注：小图与大图内均为方格，无数字刻度。

Notice that it does not matter which linear measurement you take for $L$, as long as you use the corresponding measure for all the similar figures you are comparing. For example, for a square you could use the diagonal just as well as the side. When the side of one square is $n$ times as long as that of another, the diagonals are in the same ratio. And the area of the first square is $n^2$ times as large as that of the second. The same thing applies to the corresponding lengths in any two similar figures. (See Fig. 4-3.)

Some figures that have the same name may _not_ be similar. Not _all_ rectangles, for example, are similar. We can have two rectangles with the same base $b$ but different heights $h$. The area is given as the product of the two linear dimensions: $A = b h$. Although such examples are different from similar figures, they have in common the fact that the area is always measured in units of the square of a length. If we use the meter as the measure of all lengths, the areas will be specified in terms of the number of meters squared.

Just as all areas are the product of two lengths, all volumes are the product of three linear dimensions. Again we must distinguish between solid figures like cylinders which may have the same base and different heights, and/* p.43 */ sets of similar solid figures like spheres or cubes in which every linear dimension is magnified or shrunk by the same factor. For similar solid figures, when the linear dimensions are multiplied by the factor $n$, the volumes are multiplied by the factor $n^3$, one $n$ for each linear dimension. For example, the volume of a sphere is

$ V = frac(4 pi, 3) R^3, $

where $R$ is its radius. Then a sphere of radius $R' = n R$ has a volume

$ V' = frac(4 pi, 3) (R')^3 $

$ = frac(4 pi, 3) n^3 R^3 $

$ = n^3 V. $

This is just a particular example of the general rule: the ratio of the volumes of similar solids is the cube of the ratio of their linear dimensions. Check this yourself for cubes or for some curious solid that you build. One good way is to make the figure of blocks or bricks, then find the ratio of the numbers of bricks you must use to make a similar solid with every linear dimension doubled. You will find that you use eight times—that is, $2^3$ times—the original number of bricks.

#fig("4-3", fig-4-3())[Because these two figures are similar, the ratio of their areas is the same as the ratio of the squares of any two corresponding dimensions. Here, since $L'$ is twice $L$ ($M'$ is also twice $M$) the area of the larger figure is four times the area of the smaller.]
// 图来源：CeTZ 重绘 p.43
// FIG 4-3: 线条图（两个相似不规则图形）、印刷页 p.43、图题全文：Because these two figures are similar, the ratio of their areas is the same as the ratio of the squares of any two corresponding dimensions. Here, since L' is twice L (M' is also twice M) the area of the larger figure is four times the area of the smaller. 图中标注：小图标 L、M，大图标 L'、M'。

For particular similar figures such as squares or circles, we can do more than show the proportionality of area and linear dimension: $A prop L^2$. We can write equations including the proportionality constant: $A = L^2$ for the square and $A = pi R^2$ for the circle. Just as we could represent the equation $W = k V$ by a graph, so we can represent these equations by graphs. The relation between length of edge and area for a square is shown in the table.

*Area of a Square versus Length of Edge*

#table(
  columns: (1fr, 1fr),
  align: center,
  [LENGTH OF EDGE], [AREA],
  [1 m], [1 m²],
  [2 m], [4 m²],
  [3 m], [9 m²],
  [4 m], [16 m²],
  [.], [.],
  [.], [.],
  [.], [.],
)

In Fig. 4-4 we have used the values in this table to draw the graph of $A = L^2$.

#fig("4-4", fig-4-4())[Graphic representation of the area of a square versus the length of a side. How can you use this graph to find the area of a square if you know the length of a side? How would you use it to find the length of a side, knowing the area?]
// 图来源：CeTZ 重绘 p.43
// FIG 4-4: 线条图（坐标图）、印刷页 p.43、图题全文：Graphic representation of the area of a square versus the length of a side. How can you use this graph to find the area of a square if you know the length of a side? How would you use it to find the length of a side, knowing the area? 图中标注：纵轴 Area in (m²)，刻度 0 / 20 / 40 / 60 / 80 / 100；横轴 Length of Edge in Meters，刻度 0 / 2 / 4 / 6 / 8 / 10。

Since the equation for the areas of any set of similar figures can always be written $A = k L^2$, we can use the graph of Fig. 4-4 for the relation of area and linear dimension for any set of similar figures. All we have to do is to change the vertical scale to account for the different values of $k$. For example, since $A = pi R^2$ for a circle, we can read the radius on the horizontal/* p.44 */ scale and the area on the vertical one by multiplying every vertical reading by $pi$.

We can make the same kind of graphical representation for the volumes of similar figures. The table shows a few values of the relation for the volume of a cube, $V = L^3$.

#block(breakable: false)[
*Volume of a Cube versus Length of Edge*

#table(
  columns: (1fr, 1fr),
  align: center,
  [LENGTH OF EDGE], [VOLUME],
  [1 m], [1 m³],
  [2 m], [8 m³],
  [3 m], [27 m³],
  [.], [.],
  [.], [.],
  [.], [.],
)
]

We have graphed these values in Fig. 4-5. Again we can use this figure for all sets of similar volumes by adjusting the vertical scale for the value of $k$ in $V = k L^3$. For example, if we read the radius of a sphere on the horizontal scale, the volume is $frac(4 pi, 3)$ times the number on the vertical scale.

#fig("4-5", fig-4-5())[Graphic representation of the volume of a cube versus the length of its side.]
// 图来源：CeTZ 重绘 p.44
// FIG 4-5: 线条图（坐标图）、印刷页 p.44、图题全文：Graphic representation of the volume of a cube versus the length of its side. 图中标注：纵轴 Volume (m³)，刻度 0 / 10 / 20 / 30 / 40 / 50 / 60 / 70；横轴 Length (m)，刻度 0 / 1 / 2 / 3 / 4。

Relations in which one quantity is proportional to a power, like the square, cube, etc., of another occur often in physics. They are called power laws. In addition to first, second, and third power laws, such as $W = k V$, $A = k L^2$, $V = k L^3$, which we discussed here, we also find inverse-power laws, such as $I = frac(k, d^2)$—intensity of light is inversely proportional to the second power of the distance from the light source. We shall discuss the inverse-square relation in Section 4-3.

Whenever we have a relation between the values of one quantity and the values of another, such that for every value of the first quantity there is one unique value of the second quantity, we have what is called a _mathematical function_. For example, the area of a square is a function of the length of its side, and the volume of a sphere is a function of its radius. Furthermore, sometimes we have relations between the values of three or more different quantities—the area, height, and base of a rectangle, for example. In this case, for every pair of values of the height and base, there is a unique value of the area, so the area of a rectangle is a function of its height _and_ its base. On the other hand, some relations are not functions at all, because there is not a unique value of one quantity associated with each value of the other. If you are told only the color of someone's eyes you cannot determine his age. So the age of a person is not a function of the color of his eyes.

The idea of functional relation is a very general one. For example, the expected time of arrival of a train at any station along a route is a function of the station's position along the route. A railroad timetable represents a set of such functions, for various trains and routes. Equations, tables, and graphs, as we have seen, are all useful ways of representing mathematical functions. Mathematicians have extended the ideas of function and relation far beyond what we have indicated here. If you are interested, see some of the references at the end of the chapter.

== The Inverse-Square Relation

Look at a row of street lights that stretch away from you in the distance. The lamps themselves are all the same—that is, each gives off the same amount of light each second—but the/* p.45 */ closer each one is to you the more intense it appears. If the light spreads out equally in all directions (which is nearly true for a street lamp and a star and many other sources), it can be pictured as shown in Fig. 4-6. Here we consider just a portion of the light moving out through a sort of “pyramid” from the point $P$. As the distance from the source increases, the light is spread over a greater area and the light appears less intense. This suggests that the intensity of the light is inversely proportional to the area it falls on.

$ I prop frac(1, A), $

where $I$ represents the intensity and $A$ the area. For the moment let us assume that this relation holds for light. Later you will study light intensities experimentally.

Each of the sides of the squares in Fig. 4-6 is proportional to its distance from $P$. Therefore, the area of each square is proportional to the square of that distance. If we call the distance $d$, this can be expressed as

$ A prop d^2. $

Combining this relation with $I prop frac(1, A)$ we find that

$ I prop frac(1, d^2). $

This is the inverse-square relation, which for light says that the intensity is inversely proportional to the square of the distance from the source.

In detail you can see that $I prop frac(1, d^2)$ by remembering that

$ I prop frac(1, A) $

#grid(
  columns: (auto, 1fr, auto),
  column-gutter: 1em,
  row-gutter: 1.4em,
  align: (left + horizon, center + horizon, right + horizon),
  [means], [$ frac(I', I) = frac(A, A') $], [(1)],
  [and that], [$ A prop d^2 $], [],
  [means], [$ frac(A, A') = frac(d^2, (d')^2). $], [(2)],
)

So, combining (1) and (2) gives

#grid(
  columns: (1fr, auto),
  align: (center + horizon, right + horizon),
  [$ frac(I', I) = frac(d^2, (d')^2). $], [(3)],
)

This is the same as

$ I prop frac(1, d^2). $

Note that relation (3) holds for a single source at distances $d'$ and $d$. It also holds for two identical sources, one at distance $d'$ and the other at distance $d$. For example, suppose we have two street lamps, which we call 1 and 2, at different distances $d_1$ and $d_2$ from a white wall which they illuminate. Then, their intensities at the wall are in the ratio

$ frac(I_1, I_2) = frac(d_2^2, d_1^2). $

#fig("4-6", fig-4-6())[The inverse-square relation. Light from a point (P) radiates in all directions. Since the light spreads out to cover four times the area at twice the distance, it follows that it can be only ¼ as intense. Thus, when the distance is doubled, the intensity decreases to ¼, or the intensity is inversely proportional to the square of the distance.]
// 图来源：CeTZ 重绘 p.45
// FIG 4-6: 线条图（示意图，点光源锥形光束）、印刷页 p.45、图题全文：The inverse-square relation. Light from a point (P) radiates in all directions. Since the light spreads out to cover four times the area at twice the distance, it follows that it can be only ¼ as intense. Thus, when the distance is doubled, the intensity decreases to ¼, or the intensity is inversely proportional to the square of the distance. 图中标注：点 P，截面 4 m²、16 m²，距离 6 m、12 m。

// p.46
This relation enables us to estimate the distance of one lamp if we have another equal lamp at a known distance. For example, suppose we find that a lamp 10 meters ($d_1$) away gives an intensity that is 16 times that of an identical lamp at some unknown distance $d_2$. (Photoelectric cells, camera light meters, and photographic plates can give accurate measures of relative intensity. So can the eye with the aid of a special screen on which to make comparisons.) How can we find $d_2$? We know that $I_1\/I_2$ is 16 and we know that $d_1$ is 10 meters.

$ 16 = frac(I_1, I_2) = frac(d_2^2, ("10 meters")^2). $

Solving for $d_2$ we get

$ d_2 = sqrt(16 times ("10 meters")^2) = 4 times "10 meters" = "40 meters". $

We can make a graph of the intensity of the light from a lamp versus the distance from the lamp, even if we do not know the value of the intensity. Let us say the intensity at 10 meters is $I_1$. As we have just found, the intensity at 40 meters is $I_1\/16$. We could make the following table by making a few more similar calculations:

_Intensity of a Lamp versus Distance from Lamp_

#table(
  columns: (1fr, 1fr),
  align: center,
  [DISTANCE], [INTENSITY],
  [10 m], [$I_1$],
  [20 m], [$I_1\/4$],
  [30 m], [$I_1\/9$],
  [40 m], [$I_1\/16$],
  [50 m], [$I_1\/25$],
)

The graph of this table is shown in Fig. 4-7.

#fig("4-7", fig-4-7())[Graphic representation of an inverse-square relation—the intensity of light versus the distance from the lamp.]
// 图来源：CeTZ 重绘 p.46
// FIG 4-7: 线条图（坐标曲线图，灰色底纹网格，照片式印刷）、印刷页 p.46、图题全文：Graphic representation of an inverse-square relation—the intensity of light versus the distance from the lamp. 图中标注：纵轴 Intensity（刻度 0、1），横轴 Distance (m)（刻度 0、10、20、30、40、50），数据点 I₁（10 m）、¼ I₁（20 m）、1/9 I₁（30 m）、1/16 I₁（40 m）、1/25 I₁（50 m）。

The method used to find the relative distances of the two street lamps can be used to find the distances of stars so far away that their distances cannot be measured by the geometric methods using the diameter of the earth’s orbit as a base line. The measurement is made by comparing the intensity of the faint image of a faraway star on a photographic plate with the intensity of a nearby star which appears to give off the same amount of light. The measurement is at best a rough one, because we do not expect that the two stars are really equally strong sources of light. But in this rough way we can go far beyond the possibilities of triangulation methods and at least determine the order of magnitude of the distance to far-off stars.

We can see how the inverse-square relation works by using it to measure the distance of a nearby star, $alpha$ Centauri A, whose distance we can measure geometrically. Judging from its color and calculated mass, this star is very similar to the sun. But the intensity of illumination here at the earth is $10^11$ times greater from the sun than from $alpha$ Centauri A. From the inverse-square relation we learn that $alpha$ Centauri A must be about $sqrt(10^11) = 3 times 10^5$ times as far away from us as the sun is. The sun is $1.5 times 10^11 "m"$ away, so the star must be about $4.5 times 10^16 "m"$ away. And this is almost exactly what a geometrical measurement also tells us. In this case the inverse-square relation proves itself as a method of distance measurement. When we apply the inverse-square relation to measurement of distances of stars farther away, our confidence is strengthened because it agrees with other indirect methods of measurement.

We were able to find the distance to a star by two methods, but we do not have much hope of finding the size geometrically. The angle subtended at our eye is much too small to be measured visually or even with the best instruments. If the star is the same size as the sun, this angle is about the same as the angle a dime would subtend at a distance of 300 km. That is about the distance from New York to Washington. No/* p.47 */ wonder the sizes of stars cannot be measured directly even through the largest telescopes.

The inverse-square relation has given us a powerful new way to measure great distances. Many other mathematical relations in physics can be exploited to tell us things about the physical world. Often these do not appear to be closely related to the experiments which gave us the relation in the first place. We have introduced the inverse-square relation here to illustrate the use of such relations in physics, not to discuss the nature of light. Light will be our topic later on.

We must realize, however, that the inverse-square method of distance measurement has its limitations. The inverse-square relation will certainly not apply if there is anything between the eye and the source that makes light deviate from a straight-line path or absorbs some of it. Obviously, a patch of fog would reduce the intensity from a distant lamp and upset any calculations based on the inverse-square law. There must also be some definite meaning given to the distance between eye and source. This sounds obvious—and it is, if we think of a street lamp in the next block. We measure from where we stand to any point on the lamp. Since the lamp is so far away, all these measurements give essentially the same distance $d$. Thus you can see that the inverse-square relation will be true if the physical dimensions of the light source are small (less than 5 percent, say) compared with the distance between eye and source. The inverse-square relation describes many situations in nature where something—light, particles, or lines of electric force—radiates from a point in straight lines uniformly in all directions. Many experimental verifications of this law have proved its truth and verified the deductions we made from geometry.

== Interpolation and Extrapolation

Suppose we measure the volumes and corresponding radii of a number of spheres and plot the results (volume against radius). From the measurements, we are sure of the positions of a number of points on this plot, one for each sphere. If we now draw a smooth curve through these points, we obtain a curve from which we can find the volume of a sphere for any radius—not only for the values of the radii we have measured. The process of finding from this plot new values located between the measured ones is called _interpolation_. Such a process is meaningful and useful when there are good reasons to believe that the curve is valid for values between the measured ones. Then one gets information which is not immediately available from the measurements.

In the example of the relation between the volumes and radii of spheres, we know from the equation $ V = frac(4 pi, 3) R^3 $ that the volume changes smoothly with the radius. So a smooth curve through a few computed or measured points is reasonable. When no formula is known, however, we depend only on experimental measurements. Then drawing a smooth curve expresses our belief that things change smoothly in nature. Interpolation always carries with it some element of risk. Even if things do change smoothly, we must get experimental values quite close together if we want to know how the graph goes in any region where it curves sharply. Interpolation is of no use at all for graphs of functions which cannot be represented by smooth curves.

_Extrapolation_, carrying the plot out beyond the range of the data, is even more risky. Error can arise here more easily, but so can discovery. For example, the problems encountered by aircraft in breaking the sound barrier were foreseen by extrapolation of equations which describe the exact behavior of aircraft at speeds well below that of sound. Extrapolation from the behavior of gases at normal temperatures leads to the idea of a lowest possible temperature, absolute zero, and indeed, no lower temperature can be produced. On the other hand, extrapolation from the behavior of things moving at ordinary speeds to the behavior of things moving at speeds close to the speed of light leads to predictions which are in serious disagreement with experiment.

In our examples of the volumes of a series of spheres and the areas of squares, extrapolation would be quite as safe as interpolation, for we know the equations to hold according to the geometry of Euclid for spheres or squares of any size, however large. But the physicist has to/* p.48 */ admit that he has no certain test for the validity of Euclid’s geometry beyond the distances to the galaxies. Indeed, theoretical physicists have invented proposals to change the laws of Euclid whenever enormous distances are involved. From the point of view of physics, the geometry of space is subject to experiment. Euclid’s geometry may not be an accurate description of our measurements if the shapes we study range in size over many orders of magnitude. Naturally, we shall not change our description unless it gets us into trouble. In this course the geometry of Euclid will serve us well.

== Scaling—The Physics of Lilliput

The fictional traveler Lemuel Gulliver spent a busy time in a kingdom called Lilliput, where all living things—men, cattle, trees, grass—were exactly similar to the corresponding things in our world, except that they were all built on the scale of one inch to the foot. Lilliputians were a little under six inches high, on the average, and built proportionately just as we are. Gulliver also visited Brobdingnag, the country of the giants, who were exactly like men but twelve times as tall. As Swift described it, daily life in both kingdoms was about like ours (in the eighteenth century). His commentary on human behavior is still worth reading, but we shall see that people of such sizes just could not have been as he described them.

Long before Swift lived, Galileo understood why very small or very large models of man could not be like us, but apparently Dean Swift had never read what Galileo wrote. One character in Galileo’s “Two New Sciences” says, “Now since . . . in geometry, . . . mere size cuts no figure, I do not see that the properties of circles, triangles, cylinders, cones, and other solid figures will change with their size. . . .” But his physicist friend replies, “The common opinion is here absolutely wrong.” Why?

We start with the strength of a rope. It is easy to see that if one man who pulls with a certain strength can almost break a certain rope, two such ropes will just withstand the pull of two men. A single large rope with the same total area of cross section as the two smaller ropes combined will contain just double the number of fibers of one of the small ropes, and it will also do the job. In other words, the breaking strength of a wire or rope is proportional to its area of cross section, or to the square of its diameter. Experience and theory agree in this conclusion. Furthermore, the same relation holds, not only for ropes or cables supporting a pull, but also for columns or struts supporting a thrust. The thrust which a column will support, comparing only those of a given material, is also proportional to the cross-sectional area of the column.

Now the body of a man or an animal is held up by a set of columns or struts—the skeleton—supported by various braces and cables, which are muscles and tendons. But the weight of the body which must be supported is proportional to the amount of flesh and bone present, that is, to the volume.

Let us now compare Gulliver with the Brobdingnagian giant, twelve times his height. Since the giant is exactly like Gulliver in construction, every one of his linear dimensions is twelve times the corresponding one of Gulliver’s. Hence, the bodies of the giant and of Gulliver are exactly similar in cross section and in shape. Because the strength of the giant’s columns and braces is proportional to their cross-sectional area, which is $(12)^2$ times the cross-sectional area of Gulliver’s bones, his bones will be 144 times as strong as Gulliver’s. Because his weight is proportional to his volume, which is $(12)^3$ times Gulliver’s volume, it will be 1728 times as great as Gulliver’s. So the giant will have a strength-to-weight ratio a dozen times smaller than ours. Just to support his own weight, he would have as much trouble as we should have in carrying eleven men on our back.

In reality, of course, Lilliput and Brobdingnag do not exist. But we can see real effects of a difference in scale if we compare similar animals of very different sizes. The smaller ones are not scale models of the larger ones. Figure 4-8 shows the corresponding leg bones of two closely related animals of the deer family: one a tiny gazelle, the other a bison. Notice that the bone of the large animal is not at all similar geometrically to that of the smaller. It is much thicker for its length, thus counteracting the scale change, which would make a strictly similar bone too weak.

// p.49
Galileo wrote very clearly on this very point, disproving the possibility of Brobdingnag, or of any normal-looking giants: “. . . if one wishes to maintain in a great giant the same proportion of limb as that found in an ordinary man he must either use a harder and stronger material for making the bones, or he must admit a diminution of strength in comparison with men of medium stature; for if his height be increased inordinately he will fall and be crushed under his own weight. Whereas, if the size of a body be diminished, the strength of that body is not diminished in the same proportion; indeed, the smaller the body the greater its relative strength. Thus a small dog could probably carry on his back two or three dogs of his own size; but I believe that a horse could not carry even one of his own size.” The sketch of Fig. 4-9 is taken from Galileo, who drew it to illustrate the paragraph just quoted.

#fig("4-8a", image("/books/pssc-physics-2e/figures/fig4-8a.png", width: 100%))[The front leg bones of a bison and a gazelle. The animals are related, but the gazelle is much smaller. The photos show the approximate relative sizes of the bones.]
// 图来源：扫描裁剪 p.49
// FIG 4-8a: 照片（半色调，灰度裁剪）、印刷页 p.49、图题全文：The front leg bones of a bison and a gazelle. The animals are related, but the gazelle is much smaller. The photos show the approximate relative sizes of the bones. 图上部有刻度尺，中段有手写体标注 “4 inches”（括线）。

#fig("4-8b", image("/books/pssc-physics-2e/figures/fig4-8b.png", width: 100%))[The leg bone of a gazelle enlarged to the same length as the bison bone. Note that the bone of the larger animal is much thicker in comparison to its length than that of the gazelle. The small deer is generally more lightly and gracefully built. Can you visualize how much different Lilliputians must have been from men of normal size?]
// 图来源：扫描裁剪 p.49
// FIG 4-8b: 照片（半色调，灰度裁剪）、印刷页 p.49、图题全文：The leg bone of a gazelle enlarged to the same length as the bison bone. Note that the bone of the larger animal is much thicker in comparison to its length than that of the gazelle. The small deer is generally more lightly and gracefully built. Can you visualize how much different Lilliputians must have been from men of normal size?

An elephant is already so large that his limbs are clumsily thickened. However, a whale, the largest of all animals, may weigh forty times as much as an elephant; yet the whale’s bones are not proportionately thickened. They are strong enough because the whale is supported by water. What is the fate of a stranded whale? His ribs break. Some of the dinosaurs of old were animals of whalelike size; how did _they_ get along?

Following Galileo, we have investigated the problems of scaling up to giants. Now let’s take a look at some of the problems that arise when we scale down.

When you climb dripping wet out of a pool there is a thin film of water on your skin. Your fingers are no less wet than your forearm; the thickness of the water film is much the same over most of your body. Roughly, at least, the amount of water you bring out is proportional to the surface area of your body. Perhaps you carry out of the pool a glassful or so, which amounts to about a 1 percent increase in what you have to move about. A Lilliputian who is $frac(1,12)$ times as tall as you and exactly similar will have a weight only $(frac(1,12))^3$ times as great as yours.

#fig("4-9", image("/books/pssc-physics-2e/figures/fig4-9.png", width: 100%))[Galileo’s drawing illustrating scaling. Over 300 years ago, Galileo wrote concerning the fact that a bone of greater length must be increased in thickness in greater proportion in order to be comparably strong.]
// 图来源：扫描裁剪 p.49
// FIG 4-9: 雕版版画（Galileo 骨骼示意图，灰度裁剪）、印刷页 p.49、图题全文：Galileo's drawing illustrating scaling. Over 300 years ago, Galileo wrote concerning the fact that a bone of greater length must be increased in thickness in greater proportion in order to be comparably strong. 图中为一大一小两根骨骼，无数字标注。

// p.50
However, his surface area will be $(frac(1,12))^2$ times as great, so the amount of water he carries out of a pool will be $(frac(1,12))^2$ times the amount you carry out. Hence, for him, the ratio (amount of water)\/(original weight) is 12 times as much as for you. He carries out about 12 percent of his weight, which would be equivalent to a heavy winter suit of clothing with an overcoat. Getting out of the pool would be no fun! If a fly gets wet, his body load doubles, and he is all but imprisoned by the drop of water.

There is a still more important effect of the scale of a living body. Your body loses heat mainly through the skin (and some through breathing out warm air). It is easy to believe—and it can be checked by experiment—that the heat loss is proportional to the surface area, keeping other factors, like the temperature, nature of skin, and so on, constant. The food taken in must supply this heat, as well as the surplus energy we use in moving about. So minimum food needs are proportional to surface area. If a man like Gulliver can live off a leg of lamb and a loaf of bread for a day or two, a Lilliputian with the same body temperature will require a volume of food only $(frac(1,12))^2$ as large. But his leg of lamb, scaled down to his world, will be smaller in volume by a factor of $(frac(1,12))^3$. Therefore, he would need a dozen of his roasts and loaves to feel as well fed as Gulliver did after one. Lilliputians must be a hungry lot, restless, active, graceful, but easily waterlogged. You can recognize these qualities in many small mammals, like a mouse.

We can see why there are no warm-blooded animals much smaller than the mouse. Fish and frogs and insects can be very much smaller because their temperature is not higher than their surroundings. In accord with the scaling laws of area and volume, small, warm-blooded animals need relatively a great deal of food; really small ones could not gather or even digest such an enormous amount. Certainly the agriculture of the Lilliputians could not have supported a kingdom like the one Gulliver described.

Now we see that neither Brobdingnag nor Lilliput can really be a scale model of our world. But what have these conclusions to do with physics?

Let’s start again with the very large. As we scale up any system, the load will eventually be greater than the strength of the structure. This effect applies to every physical system, not just to animals, of course. Buildings can be very large because their materials are stronger than bone, their shapes are different, and they do not move. These facts determine the constants like $k$ in the equation

$ "strength" = k ("thickness")^2, $

but the same laws hold. No building can be made which will look like the Empire State but be as high as a mountain, say ten thousand meters. Mountains are solid structures, for the most part, without interior cavities. Just as the bones of a giant must be thick, an object of mountainous size on the earth must be all but solid, or else built of new materials yet unknown.

Our arguments are not restricted to the surface of the earth. We can imagine building a tremendous structure far out in space away from the gravitational pull of the earth. The load then is not given by the earth’s gravitational pull, but as we shall see in Chapter 21, as the structure is built larger and larger each part pulls gravitationally on every other and soon the outside of the structure is pulled in with great force. The inside, built of ordinary materials, is crushed, and large protuberances on the surface break off or sink in. As a result any large structure like a planet has a simple shape, and if it is large enough the shape is close to a sphere. Any other shape will be unable to support itself. Here is the essential reason why the planets and the sun tend to be spherical. The pull of gravity is important for us on earth, but as we extend the range of dimensions which we study, it becomes absolutely dominant in the very large. Only motion can change this result. The great masses of gas which are nebulae, for example, are changing in time, and hence the law that large objects must be simple in shape is modified.

When we go from our size to the very small, gravitational effects cease to be important. But as we saw in investigating Lilliput, surface effects become significant. If we go far enough toward the very small, surfaces no longer appear smooth, but are so rough that we have difficulty in defining a surface. Other descriptions must/* p.51 */ be used. In any case, it will not come as a complete surprise that in the domain of the atom, the very small, scale factors demonstrate that the dominant pull is one which is not easily observed in everyday experience.

Such arguments as these run through all of physics. Like order-of-magnitude measurements, they are extremely valuable when we begin the study of any physical system. How the behavior of a system will change with changes in the scale of its dimensions, its motion, and so on, is often the best guide to a detailed analysis.

Even more, it is by the study of systems built on many unusual scales that physicists have been able to uncover unsuspected physical relations. When changing scale, one aspect of the physical world may be much emphasized and another one may be minimized. In this way we may discover, or at least get a clearer view of, things which are less obvious on our normal scale of experience. It is largely for this reason that physicists examine, in and out of their laboratories, the very large and the very small, the slow and the rapid, the hot and the cold, and all the other unusual circumstances they can contrive. In examining what happens in these circumstances we use instruments both to produce the unusual circumstances and to extend our senses in making measurements.

It is hard to resist pointing out how much the scale of man’s own size affects the way he sees the world. It has been largely the task of physics to try to form a picture of the world which does not depend upon the way we happen to be built. But it is hard to get rid of these effects of our own scale. We can build big roads and bridges which are long and thin, but are essentially not three-dimensional, complex structures. The very biggest things we can make which have some roundness, which are fully three-dimensional, are buildings and great ships. These lack a good deal of being a thousand times larger than men in their linear dimensions.

Nor can we, as yet, build anything complex like a watch or a radio tube which is scaled down to $10^(-3)$ of our own length. In this range of magnitudes lies all our engineering. Physics goes much beyond, outward to the galaxies and inward to the nucleus of the atom. The extension of our engineering technology to the very small and to the really giant belongs to the future. Power plants a mile high, or radio circuits built into a pinhead, would represent enormous new possibilities for technology. They may come, but for the foreseeable future the human scale will fix the physical nature of most of our endeavors.

Even within our present technology our scaling arguments are important. If we design a new large object on the basis of a small one, we are warned that new effects too small to detect on our scale may enter and even become the most important things to consider. We cannot just scale up and down blindly, geometrically; but by scaling in the light of physical reasoning we can sometimes foresee what changes will occur. In this way we can employ scaling in intelligent airplane design, for example, and not arrive at a jet transport that looks like a bee—and won’t fly.

// p.52
#sidebar[
  #block(sticky: true)[*FOR HOME, DESK, AND LAB*]

  #short-problem("4-1")[1\. If $W = k V$, what is the effect on $W$ of tripling $V$? (Section 1.)]

  #short-problem("4-1")[2\. If $W = k V$, what does a graph of $W$ as a function of $V$ look like? (Section 1.)]

  3\. The total thickness of 500 sheets of a particular sample of paper is 40 mm. Assuming that they are of uniform thickness, plot a graph of the total thickness against the number of sheets. From your graph determine the thickness of 200 sheets. Of 300 sheets. Of 600 sheets.

  4\. A book is to have a total of 600 pages or 300 sheets (2 pages to a sheet).

  (a) Write an expression for the total thickness of the book in terms of the thickness of one sheet.

  (b) Plot the thickness of the book versus the thickness of each sheet, assuming that the sheets can be any thickness from 0.060 mm to 0.120 mm.

  (c) Actually, paper is available only in certain specified thicknesses. If we assume that the thicknesses are multiples of 0.005 mm between these two limits, can we connect the points of our graph with a smooth line? Why?

  #short-problem("4-2")[5\. The total surface area of a rectangular solid is the sum of the areas of the six faces. If each dimension of a given rectangular solid is doubled, what effect does this have on the total surface area? (Section 2.)]

  #short-problem("4-2")[6\. How many state maps of scale 1:1,000,000 would you need to cover the state with those maps? (Section 2.)]

  #short-problem("4-2")[7\. Two similar right triangles have hypotenuses that are 3 cm and 30 cm respectively. What is the ratio of (a) their areas? (b) the volumes they generate by being rotated 360° about their hypotenuses as axes? (Section 2.)]

  8\. The volume of one cylinder is eight times the volume of another similar cylinder.

  (a) If the circumference of the base of the smaller cylinder is 0.5 m, what is the circumference of the base of the larger cylinder?

  (b) If another cylinder, also having eight times the volume, has the same height as the smaller cylinder, what is the circumference of its base?

  9\. A hollow metal sphere has a wall thickness of 2 cm. If you increase both the diameter and the thickness of this sphere by the same factor so that the overall volume is three times the original overall volume, how thick will the shell of the new sphere be?

  #short-problem("4-3")[10\. What will be the area of a square surface constructed in the pyramid shown in Fig. 4-6 if it is 10 m from point $P$? (Section 3.)]

  11\. If two identical lamps are 60 cm apart, where should a screen be placed between them so that the intensity on one side of the screen is four times the intensity on the other side?

  #short-problem("4-3")[12\. The intensity of illumination on the earth’s surface from two identical stars is found to be in the ratio of 9 to 1. What is the ratio of their distances from the earth? (Section 3.)]

  #short-problem("4-4")[13\. In Fig. 2-5, how far from the position of the bullet in the first frame will the bullet be at the midpoint of the time interval between frames 2 and 3? In the ninth frame how far will the bullet be from its position in the first frame? (Section 4.)]

  14\. Solid materials resist the application of forces tending to distort them. Clamp a meter stick to a table and hang various known weights from the end. Measure the amount of bending in each case and plot these values against the corresponding weight.

  (a) Does your graph suggest that the amount of distortion is directly proportional to the weights applied?

  (b) Does this relation hold for extremely small weights? Large weights?

  15\. (a) The temperature at which a liquid boils depends upon the air pressure acting on its surface. Plot the pressures and the corresponding boiling temperatures of water from the data in the following table.

  (One atmosphere is the pressure exerted by the air at sea level.)

  #block(breakable: false)[#table(
    columns: (auto, auto, auto, auto),
    align: center,
    [TEMP. \ ($degree C.$)], [PRESSURE \ (_atmospheres_)], [TEMP. \ ($degree C.$)], [PRESSURE \ (_atmospheres_)],
    [0], [$6.05 times 10^(-3)$], [70], [$3.12 times 10^(-1)$],
    [10], [$1.21 times 10^(-2)$], [80], [$4.67 times 10^(-1)$],
    [20], [$2.30 times 10^(-2)$], [90], [$6.92 times 10^(-1)$],
    [30], [$4.20 times 10^(-2)$], [100], [1.00],
    [40], [$7.30 times 10^(-2)$], [110], [1.43],
    [50], [$1.22 times 10^(-1)$], [120], [1.96],
    [60], [$1.97 times 10^(-1)$], [130], [2.67],
  )]

  (b) Notice that your graph does not present the data for low pressures clearly. Make a special plot for temperatures up to 60°. What do you observe?

  (c) The starch in potatoes will not convert to the edible form at temperatures of less than about 90°C. What is the lowest pressure where potatoes may be cooked by boiling in an open pan?

  16\. The pressure of the atmosphere decreases as the altitude increases. At sea level the pressure is one atmosphere, and at approximately 5500/* p.53 */ meters the pressure is 0.5 atmospheres. It continues to decrease by approximately half with each increase of 5500 meters up to 16,000 m.

  (a) Plot the pressure $P$ in atmospheres as a function of altitude $A$ in meters.

  (b) Is the representation improved by plotting $1\/P$?

  (c) What is the pressure at the top of Mt. Everest (8800 meters)?

  (d) What is the pressure in atmospheres at an altitude of 100 kilometers? Do you believe your answer?

  17\. If you start at any time with a given amount of polonium, one-half of it will remain at the end of 138 days. With this information, make a graph from which you can predict how much of a sample of radioactive polonium you have today will remain after any number of days up to a year. About what percent of a given sample of polonium will remain after one year?

  18\. Consider a one-celled animal which reproduces by binary fission (one cell divides and becomes two) on an average of every 30 minutes when food and other conditions are right. Assume that each cell reaches a diameter of about $10^(-5)$ meter before it divides.

  (a) Make a graph of the total population as a function of time, starting with one individual.

  (b) Write an expression for the total population after $n$ periods of 30 minutes.

  (c) Can you extrapolate the graph back to the point where the population is zero? Can you interpolate the graph between the points?

  (d) Can you extrapolate the graph ahead for 50 hours? (Hint: calculate number and the volume they would occupy.)

  #short-problem("4-5")[19\. Suppose you scale up all the linear dimensions of a steel wire by a factor of three. By what factor does each of the following change?

  (a) volume

  (b) mass

  (c) surface area

  (d) breaking strength (Section 5.)]

  20\. The leg bones of one animal are twice as strong as those of another, closely related animal of similar shape.

  (a) What would you expect to be the ratio of these animals’ heights?

  (b) What would you expect to be the ratio of their weights?

  21\. A hummingbird must eat very frequently and even then must have a highly concentrated form of food such as sugar. What does the concept of scaling tell you about the size of a hummingbird?

  22\. According to the zoo, an elephant of mass $4.0 times 10^3 "kg"$ consumes $3.4 times 10^2$ times as much food as a guinea pig of mass $"0.70 kg"$. They are both warm-blooded, plant-eating, similarly shaped animals. Find the ratio of their surface areas, which is approximately the ratio of their heat losses, and compare it with the known ratio of food consumed.

  23\. Horror movies sometimes present a creature such as a spider large enough to devour a human being. Is such a creature a possibility? Why?

  24\. A sphere of iron is suspended from a wire, 0.1 cm in diameter, which is just strong enough to support it. What must be the diameter of the wire needed to support a similar iron sphere having

  (a) five times the original volume?

  (b) five times the original diameter?

  25\. A rectangular water tank is supported above the ground by four pillars 5 meters long whose diameters are 20 cm. If the tank were made ten times longer, wider, and deeper, what diameter pillars would be needed? How much more water would the tank hold? Neglect the weight of its pillars.

  #short-problem("4-5")[26\. About how many Lilliputians would it take to equal the mass of one citizen of Brobdingnag? (Section 5.)]
]

=== FURTHER READING

These suggestions are not exhaustive but are limited to works that have been found especially useful and at the same time generally available.

BITTER, FRANCIS, _Mathematical Aspects of Physics: An Introduction._ Doubleday Anchor, 1963: Science Study Series. An excellent demonstration of use of data in analyzing a problem. (Chapter 3)

BOCKE, KEES, _Cosmic View: The Universe in 40 Jumps._ Day, 1957. Gives perspective to relative sizes.

HALDANE, J. B. S., “On Being the Right Size.” _World of Mathematics_, Vol. II, edited by James R. Newman. Simon & Schuster, 1956. A great help to the understanding of scaling.
