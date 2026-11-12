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

The constant $k$ is called the *proportionality constant*. In our example of iron, $k = 440$ pounds per cubic foot. We can express this relation as an equation for *any* piece of iron:

$ frac(W, V) = k quad "or" quad W = k V. $

#fig("4-1", fig-4-1())[Graphic representation of a direct proportion. If the weight of 1 ft³ of iron were less, would the graph be steeper? or less steep?]
// 图来源：CeTZ 重绘 p.41
// FIG 4-1: 线条图（坐标图）、印刷页 p.41、图题全文：Graphic representation of a direct proportion. If the weight of 1 ft³ of iron were less, would the graph be steeper? or less steep? 图中标注：纵轴 Weight (lb.)，刻度 300 / 600 / 900 / 1200 / 1500；横轴 Volume (ft³)，刻度 1 / 2 / 3 / 4；点为 (1, 440)、(2, 880)、(3, 1320) 的直线。

// p.42
Returning to the graph, you can see from the similar triangles of base lengths 1 ft³, 2 ft³, and 3 ft³ that the ratio $W/V$ is the same for all three cases. The graph, then, presents to the eye the meaning of the equation $W = k V$. It is said to represent this equation. Because the graph of this equation is a straight line, the equation is called a *linear equation*. Any relation between $x$ and $y$ of the form $y = k x$, where $k$ is some constant, is a *linear relation*. In other words, all direct proportions are linear relations.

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

Some figures that have the same name may *not* be similar. Not *all* rectangles, for example, are similar. We can have two rectangles with the same base $b$ but different heights $h$. The area is given as the product of the two linear dimensions: $A = b h$. Although such examples are different from similar figures, they have in common the fact that the area is always measured in units of the square of a length. If we use the meter as the measure of all lengths, the areas will be specified in terms of the number of meters squared.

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

We have graphed these values in Fig. 4-5. Again we can use this figure for all sets of similar volumes by adjusting the vertical scale for the value of $k$ in $V = k L^3$. For example, if we read the radius of a sphere on the horizontal scale, the volume is $frac(4 pi, 3)$ times the number on the vertical scale.

#fig("4-5", fig-4-5())[Graphic representation of the volume of a cube versus the length of its side.]
// 图来源：CeTZ 重绘 p.44
// FIG 4-5: 线条图（坐标图）、印刷页 p.44、图题全文：Graphic representation of the volume of a cube versus the length of its side. 图中标注：纵轴 Volume (m³)，刻度 0 / 10 / 20 / 30 / 40 / 50 / 60 / 70；横轴 Length (m)，刻度 0 / 1 / 2 / 3 / 4。

Relations in which one quantity is proportional to a power, like the square, cube, etc., of another occur often in physics. They are called power laws. In addition to first, second, and third power laws, such as $W = k V$, $A = k L^2$, $V = k L^3$, which we discussed here, we also find inverse-power laws, such as $I = frac(k, d^2)$—intensity of light is inversely proportional to the second power of the distance from the light source. We shall discuss the inverse-square relation in Section 4-3.

Whenever we have a relation between the values of one quantity and the values of another, such that for every value of the first quantity there is one unique value of the second quantity, we have what is called a *mathematical function*. For example, the area of a square is a function of the length of its side, and the volume of a sphere is a function of its radius. Furthermore, sometimes we have relations between the values of three or more different quantities—the area, height, and base of a rectangle, for example. In this case, for every pair of values of the height and base, there is a unique value of the area, so the area of a rectangle is a function of its *height and* its base. On the other hand, some relations are not functions at all, because there is not a unique value of one quantity associated with each value of the other. If you are told only the color of someone's eyes you cannot determine his age. So the age of a person is not a function of the color of his eyes.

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
