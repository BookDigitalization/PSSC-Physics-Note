= Reflection and Images
#import "/common/series.typ": *
#import "/books/pssc-physics-2e/figures/ch12-figures.typ": *

// p.200
== Shadows

Examine your own shadow, cast by the sun on a smooth floor or pavement. Notice the difference in sharpness between the outline of the shadow of your feet and that of your head. This difference is even more noticeable in the shadow of a thin vertical stick or rod as shown in the top half of Fig. 12-1. Apparently the shadow becomes wider and less sharp as the distance from the object to the edge of its shadow increases. The fuzziness of shadows also depends on the source of light. The bottom half of Fig. 12-1 shows the shadow cast when the source is a lamp behind a screen in which a very small hole has been punched. This shadow is quite sharply defined over its entire length. The shadows cast by tiny light sources are generally/* p.201 */ quite sharp, indicating that light propagates in straight lines.

// FIG 12-1: 照片（两张半色调照片：细杆在扩展光源与小孔点光源下的影子），印刷页 p.200 右栏下部；原书图注全文：12-1 Shadows cast by an extended source of light (top) and by a point source of light (bottom). Notice the difference in their sharpness.
// 图来源：扫描裁剪 p.200，rect=1005,850,1632,1868 @200 dpi（灰度 PNG）
#fig("12-1", image("/books/pssc-physics-2e/figures/fig12-1.png", height: 16cm))[Shadows cast by an extended source of light (top) and by a point source of light (bottom). Notice the difference in their sharpness.]

The sharp shadows cast by a source of light so small that it may be considered a point give us a hint about the reason for the less sharp appearance of shadows in sunlight. Every point on the surface of the sun sends out light, and the shadow as a whole is not really a single shadow but is the combination of a very large number of individual shadows cast by light from each point on the sun's surface. Figure 12-2 indicates how the shadow is formed when the source of light has considerable extent, like the sun. Traveling in straight lines, light from no part of the source can reach the circular region between $c$ and $d$; hence this region of the shadow is black. In the dotted region between the circle $a b$ and the circle $c d$, light from some parts of the source gets past the object and onto the screen. Hence the shadow is less dark, and it finally fades off to an indistinct edge at the circle $a b$. Outside the shaded region between $a$ and $b$, light arrives from all places on the source.

// FIG 12-2: 线条图（光源、障碍物与屏的截面示意图，标注 light source / screen / obstacle / a / b / c / d），印刷页 p.201 右栏上部；原书图注全文：12-2 Formation of a shadow from an extended light source. Sketch is a cross section through the light source and obstacle in a plane perpendicular to the screen.
// 图来源：CeTZ 矢量重绘（扫描页见 // FIG 注释）
#fig("12-2", fig-12-2())[Formation of a shadow from an extended light source. Sketch is a cross section through the light source and obstacle in a plane perpendicular to the screen.]

The dark part of a shadow, which no light from the source reaches, is called the umbra. The less black parts make up the penumbra. When we are in the umbra of the shadow of the moon, the sun is in total eclipse. When we are in the penumbra, we can see part of the sun, and we say the eclipse is partial.

// FIG 12-3: 照片（两张：小孔形成的锥形光束；双孔形成细光笔），印刷页 p.201 底部通栏；原书图注全文：2-3 Beams and pencils of light. In the top picture, light coming from the source through a pinhole forms a cone-shaped beam. Below, a second pinhole in line with the first produces a narrow pencil of light.
// 原书图号印作 "2-3"（应为 12-3，疑似原书漏印 1，见 notes 报告）。
// 图来源：扫描裁剪 p.201，rect=281,1128,1608,1948 @200 dpi（灰度 PNG）
#fig("12-3", image("/books/pssc-physics-2e/figures/fig12-3.png", width: 100%))[Beams and pencils of light. In the top picture, light coming from the source through a pinhole forms a cone-shaped beam. Below, a second pinhole in line with the first produces a narrow pencil of light.]

// p.202
== Light Beams, Pencils, and Rays

Point sources of light clearly give less complicated shadows than extended sources. Figure 12-3 (top) shows beams of light coming from a point source through a pinhole. In the upper picture, we see a cone marked out by the beam. Can you explain why it is a cone rather than a cylinder? The axis of the cone (the line joining the center of the pinhole to the center of the base of the cone) passes through the center of the source and the pinhole.

By putting two pinholes in line, as shown in Fig. 12-3 (bottom), we get a very narrow _pencil_ of light. It is often convenient to imagine such a pencil of light that is smaller and finer than any pencil that we can produce in practice. The finest pencil that one can imagine is just a straight line. We call this extreme pencil a _ray_ of light. Of course, we can never produce single light rays, but the idea of a ray is a very useful one. It allows us to draw on paper lines that represent the directions in which light is traveling. A pencil of light can be found in nature; a ray of light is something we have invented to represent a very small pencil.

// FIG 12-4: 照片（两张：两束光交叉穿过同一小孔的实验），印刷页 p.202 左栏下部；原书图注全文：12-4 An experiment showing that two beams of light can pass through each other.
// 图来源：扫描裁剪 p.202，rect=248,851,897,1948 @200 dpi（灰度 PNG）
#fig("12-4", image("/books/pssc-physics-2e/figures/fig12-4.png", height: 15cm))[An experiment showing that two beams of light can pass through each other.]

// FIG 12-5: 素描线条图（男孩用手中铁丝去触另一根铁丝，测单眼判断距离），印刷页 p.202 右栏上部；原书图注全文：12-5 An experiment for testing your ability to judge distance with one eye.
// 图来源：CeTZ 矢量重绘（扫描页见 // FIG 注释）
#fig("12-5", fig-12-5())[An experiment for testing your ability to judge distance with one eye.]

We often draw a few rays, for example, to indicate the limits of the illuminated region, the umbra and penumbra in Fig. 12-2. The rays we draw are not distinguishable in the light, which apparently goes in all directions from all points on the surface of the source. The rays we draw are useful like the lines on an architect's plan, but they are no more light than his lines are walls or windows. Light does not make rays; we do. They help us describe the way light behaves.

We know that light beams or pencils striking reflecting objects illuminate them so that they act as new sources. Light thus interacts with the material on which it falls, i.e., the light beam influences the material, and the material influences the behavior of the light beam. Can light beams also interact with each other? We can answer this question by letting the light beams from two different sources pass through a single pinhole, as is shown in Fig. 12-4. We find that each beam passes through the hole as if the other beam were not there.

// p.203
In general, each light beam from two or more sources behaves as if the other beams were not present, and this independence of action is very important. The procedure of studying the pencils or rays from different sources or different parts of a source would otherwise be of little value. Tracing the rays that show the directions of two jets of water, for example, does not tell us much about where they go when they hit each other. It is because the light from each of two sources acts as if it were alone, that we can trace rays to find the regions of light and shadow when both sources are present.

== How We Locate Objects

We can always locate the position of a point source of light if we know the directions of several of the rays that come from this source. We simply draw two or more of these rays backward until they meet. The point of intersection is the location of the source. When a cone of rays comes to our eye from such a source, we automatically change the shape of the eye so that the diverging rays from the source are focused, and we can see an image of the source. This process of focusing our eyes gives us information equivalent to that of tracing back the rays, and in certain circumstances, without being aware of it, we use this information to estimate the distance to the source.

We can estimate distances more easily with two eyes than we can with one. To convince yourself of this, have a friend hold a thin piece of wire away from other objects (Fig. 12-5). With another similar wire in your hand, try to touch the end of his wire when it is about as far away as you can reach. You will find that you can do this with considerable accuracy. Now try the same experiment with one eye closed. You will find it much more difficult to bring the two wires together.

One of the reasons you judge distances better with both eyes open is indicated by this experiment. Light coming from the end of an object must travel in different directions to reach the two eyes (Fig. 12-6). This is a simple case of triangulation (see Chapter 3). Here the base line is the distance between the eyes; and if the two eyes were independent persons, they could figure out the distance to the object by plotting the base line and the angles to the lines of sight or by doing trigonometric calculations. Of course our brain does not tell us the distance by such calculation. Instead the whole act of converging our eyes on the right sight lines and focusing them to the right cones of rays has been calibrated by our past experience. Our acquired knowledge of the distances associated with the particular act of converging and focusing tells us directly where the object is---and it tells us with more accuracy than just the act of focusing with one eye.

If you leave other objects around when you try to measure distance, or if you use blocks instead of thin wires, you will be able to touch one object to another still more easily. In such circumstances our brains take advantage of other clues, for example, the stereo effect that arises from the slightly different view of the faces of the blocks seen by each eye. These two views differ more as the object is moved closer. The size and position of nearby objects also help the brain to judge the distance of the wires.

// FIG 12-6: 素描线条图（双目视觉：男孩观察时两眼视线会聚于铁丝端点），印刷页 p.203 右栏下部；原书图注全文：12-6 Binocular vision. We judge distance by the angle at which the eyes are converged on the subject, as well as by focusing them on the cones of rays.
// 图来源：CeTZ 矢量重绘（扫描页见 // FIG 注释）
#fig("12-6", fig-12-6())[Binocular vision. We judge distance by the angle at which the eyes are converged on the subject, as well as by focusing them on the cones of rays.]

// p.204
There are many clues, such as size, shadows, and motion of familiar objects, that help us to estimate how far an object is from us. When these clues are present, the direct interpretation of the rays in the cones of light entering the eyes and of the angle between the cones becomes less important, but at short distances these obvious physical clues are definitely used.

// FIG 12-7a: 照片（光束射向抛光金属面产生清晰反射束，标注 I / R / P），印刷页 p.204 左栏上部；原书图注全文：12-7a Specular reflection. A beam of light striking a polished metal surface produces a sharply defined reflected beam.
// 图来源：扫描裁剪 p.204，rect=195,198,935,650 @200 dpi（灰度 PNG）
#fig("12-7a", image("/books/pssc-physics-2e/figures/fig12-7a.png", width: 100%))[Specular reflection. A beam of light striking a polished metal surface produces a sharply defined reflected beam.]

// FIG 12-7b: 照片（光束射向白纸发生漫反射），印刷页 p.204 左栏中部；原书图注全文：12-7b Diffuse reflection. When a beam of light strikes a piece of white paper, light is reflected in all directions.
// 图来源：扫描裁剪 p.204，rect=195,772,935,1270 @200 dpi（灰度 PNG）
#fig("12-7b", image("/books/pssc-physics-2e/figures/fig12-7b.png", width: 100%))[Diffuse reflection. When a beam of light strikes a piece of white paper, light is reflected in all directions.]

// FIG 12-8: 照片叠加光路图（入射束 I、反射束 R、法线、两侧 50° 角、板 P），印刷页 p.204 左栏下部；原书图注全文：12-8 An experiment that demonstrates the first and second laws of specular reflection. The beams seem to cross because you see in the mirror the reflections of the lighted regions on the cardboard.
// 图来源：扫描裁剪 p.204，rect=195,1405,935,1900 @200 dpi（灰度 PNG）
#fig("12-8", image("/books/pssc-physics-2e/figures/fig12-8.png", width: 100%))[An experiment that demonstrates the first and second laws of specular reflection. The beams seem to cross because you see in the mirror the reflections of the lighted regions on the cardboard.]

== The Laws of Reflection

All that we have said in the last section applies to finding the _apparent_ position of a source of light. This position, however, need not be the actual position of the source. If the rays of light coming from the source have had their direction changed by reflection or refraction (see Chapter 11), when we trace the rays straight backward their point of intersection will not be the actual point from which the rays started. Nevertheless we shall see the source apparently located at the point of intersection. We are seeing an image of the source, not the source itself.

In Chapter 11 we briefly discussed the images seen in mirrors. We noted, for example, the fact that your image in a plane mirror appears to be a distance behind the mirror equal to your distance in front of it. Can we find laws of reflection that explain the position of such images? Figure 12-7 (a) shows a pencil of light falling on a polished metal plate; the pencil is made visible by smoke. We notice at once that the _reflected_ pencil $P R$ is as sharply defined as is the _incident_ pencil $I P$. Polished metals, liquid surfaces, and mirrors that reflect in such a fashion that the reflected pencils are sharply defined are said to be _specular reflectors_. Materials such as white paper give _diffuse reflection_. [See Fig. 12-7(b).]

To study specular reflection we place a sheet of white cardboard on the reflecting plate in such a way that the two pencils just skim along its surface as in Fig. 12-8. We find that the cardboard must be held perpendicular to the reflecting surface. If we do the experiment over and over again, changing the direction in which the incident pencil strikes the surface, we always get the same result---the cardboard (and therefore the plane of the two pencils) is always perpendicular to the reflecting surface.

// p.205
As a further step draw a line through the middle of the cardboard at right angles to one edge. Then place the cardboard in a position perpendicular to the reflecting surface as before, with the end of the line just touching the point at which the incident pencil strikes. Since the line is on the cardboard, it is in the same plane as the two pencils of light and also perpendicular to the reflecting surface. This observation gives us the first law of specular reflection:

#block(inset: (left: 2em, right: 2em))[
  _When light is reflected from a plane specular surface, the incident ray, the reflected ray, and the normal (the perpendicular) to the surface at the point of contact all lie in the same plane._
]

Now suppose that we measure the angles between the normal and the two rays, as indicated in Fig. 12-8. We find that the angle between the reflected ray and the normal, called the _angle of reflection_, is equal to the angle between the incident ray and the normal, called the _angle of incidence_. This result is confirmed whenever we compare these two angles; hence we can state the second law of specular reflection:

#block(inset: (left: 2em, right: 2em))[
  _The angle of reflection is equal to the angle of incidence._
]

== Images in Plane Mirrors

Can these two laws of reflection help us locate and explain the nature of the images in ordinary mirrors? In Fig. 12-9 an arrow, $H T$, is placed near a mirror. We now ask whether light rays starting from any point, such as the head of the arrow $H$, and reflected from the mirror to the eye, seem to come from a common point. The reflected rays were accurately drawn according to the laws of reflection. As the figure shows, the two rays from $H$ reach the eye as if they came from the common point $H'$. This suggests that the head of the arrow appears to be at $H'$. Similarly, the white rays in the figure indicate that the tail of the arrow $T$ appears to us as if it were at $T'$.

If we were to draw a third ray originating from $H$, would it also appear to come from $H'$?

// FIG 12-9: 线条图（箭 HT 在平面镜内成像，实线光线与虚线延长线，标注 Mirror / H / H' / T / T'），印刷页 p.205 右栏中部；原书图注全文：12-9 The formation of an image in a plane mirror.
// 图来源：CeTZ 矢量重绘（扫描页见 // FIG 注释）
#fig("12-9", fig-12-9())[The formation of an image in a plane mirror.]

What about a fourth ray? We shall use the laws of reflection to prove that all the rays originating from $H$ and reflected from the mirror appear to come from $H'$.

Consider a ray from $H$. In accord with the laws of reflection, this ray, the perpendicular to the mirror's surface, and the reflected ray are in a plane. Figure 12-10 is drawn in this plane and in it the angles of incidence $i$ and reflection $r$ are equal. The plane itself is perpendicular to the surface of the mirror. Consequently the perpendicular to the mirror from $H$ is also included in the same plane. This perpendicular is the line $H M$ in the figure. The dotted extension of the reflected ray cuts this perpendicular at some point $H'$ (still in the same plane).

Now the angles marked 1 and 2 in the figure are equal because angles 1 and $i$ are equal and/* p.206 */ angles $r$ and 2 are equal. Therefore, the two right triangles have all their corresponding angles equal and they have a common side $L M$ between corresponding angles. Hence, the corresponding sides $H' M$ and $H M$ are equal. $H'$ is therefore as far behind the mirror (on the perpendicular through $H$) as $H$ is in front of the mirror.

// FIG 12-10: 线条图（平面镜反射单条光线的几何图：镜、法线、角 i 与 r、角 1 与 2，点 H、H'、L、M，屏底 H、H），印刷页 p.205 右栏下部；原书图注全文：12-10 The geometry of a single ray reflected from a plane mirror.
// 图来源：CeTZ 矢量重绘（扫描页见 // FIG 注释）
#fig("12-10", fig-12-10())[The geometry of a single ray reflected from a plane mirror.]

We can repeat this reasoning, using another ray leaving $H$ in a different direction. The point $L$ on the mirror will be different, but the points $H$ and $M$ are the same. Consequently the right triangle $H M L$ will still be congruent to the right triangle $H' M L$. Therefore, the point $H'$ will be the same as before. We can apply the argument to a third ray and so on. Therefore all the rays which originated from $H$ and were reflected by the mirror appear to diverge from $H'$. The point $H'$ is the image of $H$. This image $H'$ is on the perpendicular to the mirror through $H$ and is the same distance behind the mirror as $H$ is in front of the mirror.

Summing up our findings, we have shown that those rays which start originally at the point $H$ and are reflected by the mirror appear to diverge from the point $H'$ located on the extended perpendicular from $H$ to the mirror. The point $H'$ is as far behind the mirror as $H$ is in front of it. As far as the eye is concerned, then, there appears to be a point source of light at $H'$. We speak of this point as the image of $H$.

By the same reasoning we can locate the image of any point on the arrow, and thus find the complete image of the arrow. Every point on the image is exactly opposite the corresponding point on the object and equally far from the mirror surface. The image and object are exactly similar and of the same size.

In our construction we have extended the reflected rays behind the mirror, but it is quite clear that we could not find the light from the arrow by going behind the mirror. Because the mirror causes the rays to appear as if they come from the points of the image, although they actually do not, we say that a _virtual image_ is formed. We use this term to distinguish it from a _real image_, which we shall meet later.

We have obtained the location of the virtual image by a calculation based on the two laws of reflection. It is easy to verify the results of this calculation by a simple experiment. A small/* p.207 */ mirror is mounted perpendicular to a tabletop, and an object having a height somewhat greater than the mirror is placed in front of it, as shown in Fig. 12-11. An identical object is then placed behind the mirror and is moved about until its top portion (seen over the top of the mirror) appears as a continuation of the image when it and the image are viewed _from any possible position_. The real object behind the mirror then is in the same position as the virtual image. Measurements show that this is the position given by our calculation.

// FIG 12-11: 照片（平面镜垂直于桌面，镜前物与镜后相同物重合成像），印刷页 p.206 左栏上部；原书图注全文：12-11 Location of the virtual image. This experiment verifies our calculations based on the laws of reflection.
// 图来源：扫描裁剪 p.206，rect=195,190,935,820 @200 dpi（灰度 PNG）
#fig("12-11", image("/books/pssc-physics-2e/figures/fig12-11.png", width: 100%))[Location of the virtual image. This experiment verifies our calculations based on the laws of reflection.]

Now that we have found a way to locate images in one mirror, we can easily locate all the images where there are several mirrors as in Fig. 12-12. For example, in Fig. 12-12 we see a candle and its three images formed in the mirrors which are set at right angles to each other. The location of the only image difficult to understand is illustrated in Fig. 12-13. By tracing back the "rays" entering the eye, using only the laws of specular reflection, we do find that they diverge from the candle.

// FIG 12-12: 照片（一支蜡烛在成直角的两面镜中产生三个反射像），印刷页 p.206 左栏下部；原书图注全文：12-12 Multiple reflections in two mirrors. One candle produces three reflected images. Can you explain why?
// 图来源：扫描裁剪 p.206，rect=195,990,935,1775 @200 dpi（灰度 PNG）
#fig("12-12", image("/books/pssc-physics-2e/figures/fig12-12.png", width: 100%))[Multiple reflections in two mirrors. One candle produces three reflected images. Can you explain why?]

// p.207
== Parabolic Mirrors

On the top of the Pic du Midi in the French Pyrenees research workers curious about the effects of ultrahigh temperatures have been able to use mirrors to concentrate enough sunlight to cook steel. In India, using inexpensive "mirror ovens," housewives cook dinner with concentrated sunlight. Astronomers use the large mirrors in their telescopes to concentrate the faint light from distant stars; they can thus produce images on photographic plates of stars that cannot be seen by the eye alone. What shape mirror has this ability to concentrate light?

We cannot concentrate light with a plane mirror, for the light always diverges, appearing to come from the virtual image behind the mirror. But by using several plane mirrors, we can cause several pencils of light from the same source to cross each other in a small region of space. To be specific let us assume that the source is far away---a star, perhaps---and therefore the pencils of light that come from it to our mirrors are almost parallel. The farther the source, the smaller the angles between the pencils of light, until for a star all the pencils reaching the earth are practically parallel. In Fig. 12-14 twenty-five mirrors cocked at slightly different angles are arranged to reflect parallel light so that it passes through a single small region. We see the region because the smoke there scatters some of the light in the many crossing pencils. Other regions are equally/* p.208 */ smoke-filled but appear darker, because few pencils of light cross there. The pencils of light pass through the small region of overlap and then diverge from one another, each going on just as it does when others do not cut across it.

// FIG 12-13: 线条图（两面成直角的镜子经两次反射成像，标注 candle 与眼），印刷页 p.207 右栏上部；原书图注全文：12-13 Formation of an image by double reflection.
// 图来源：CeTZ 矢量重绘（扫描页见 // FIG 注释）
#fig("12-13", fig-12-13())[Formation of an image by double reflection.]

// FIG 12-14: 照片（25 块小平面镜把平行光会聚到一个小区域），印刷页 p.207 右栏下部；原书图注全文：12-14 Construction of an approximately parabolic mirror from plane mirrors.
// 图来源：扫描裁剪 p.207，rect=945,1255,1625,1918 @200 dpi（灰度 PNG）
#fig("12-14", image("/books/pssc-physics-2e/figures/fig12-14.png", width: 100%))[Construction of an approximately parabolic mirror from plane mirrors.]

We can concentrate the light further if we use more and smaller mirrors. Cut each one of our twenty-five mirrors into four pieces, for example. Then each pencil has only one-fourth of the previous cross-sectional area, and we can make them converge into a smaller region. Now cut the mirrors again, making them still smaller. The region of overlap is cut down still more. Do it all over, time after time. Eventually the mirrors are infinitely small, or at least as small as we can make them; but they intercept the same amount of light that our original twenty-five mirrors did. They reflect the same amount and send it all through a single tiny spot.

To carry out the construction of a mirror which focuses a large amount of light at a single spot by successively dividing and adjusting the orientation of plane mirrors hung up in space is easy in concept but difficult in practice. We can illustrate the procedure, however, with the somewhat easier job of concentrating parallel light on a line instead of a spot. Two stages in this process which you can carry out without too much difficulty are shown in Fig. 12-15. It is easy to imagine the similar processes carried out in space to produce the single spot.

// FIG 12-15: 照片（(a) 五块平面镜会聚光；(b) 十块镜会聚到更小区域），印刷页 p.208 右栏上部；原书图注全文：12-15 (a) The converging of light by five plane mirrors. (b) As the number of mirrors is increased to ten, the light is converged into a smaller region.
// 图来源：扫描裁剪 p.208，rect=978,560,1610,1310 @200 dpi（灰度 PNG）
#fig("12-15", image("/books/pssc-physics-2e/figures/fig12-15.png", height: 13cm))[(a) The converging of light by five plane mirrors. (b) As the number of mirrors is increased to ten, the light is converged into a smaller region.]

As we subdivide and reorient plane mirrors in space, we construct closer and closer approximations to a mirror with a continuously curved surface; and we can imagine the indefinite continuation of the process which results in a smooth mirror which focuses the parallel light. The shape of the smooth surface (called a paraboloid of revolution or parabolic mirror) is determined exactly by our imaginary procedure. The spot $F$ to which all the reflected light converges is called the _principal focus_ of the parabolic mirror. In Fig. 12-16 a cross section is shown through the principal focus parallel to the direction of the incident light. Each of the rays we draw indicates how the light is reflected. It stays in the plane of the figure according to the laws of reflection; and the angle of reflection of each ray equals the angle of incidence. The curve shown, which is the intersection of the parabolic mirror with the plane of the figure, is called a parabola. The surface of the mirror is called a paraboloid of revolution because it can be generated by rotating the parabola of Fig. 12-16 about the incident ray through the principal focus $F$.

// FIG 12-16: 线条图（曲线镜将平行光会聚于焦点 F 的截面图，箭头表示光线），印刷页 p.208 右栏下部；原书图注全文：12-16 The converging of light by a curved mirror.
// 图来源：CeTZ 矢量重绘（扫描页见 // FIG 注释）
#fig("12-16", fig-12-16())[The converging of light by a curved mirror.]

When we make parabolic mirrors, we usually start by making a smooth surface that is approximately/* p.209 */ parabolic; then, if necessary, we improve it by distorting, grinding, and polishing until light sent in parallel to the axis of revolution is brought to an accurate focus.

// p.209
== Searchlights

We have seen that all of the light that falls on a parabolic mirror in a direction parallel to the axis is reflected in such a way that it passes through the principal focus. Since light can travel in either direction over a given path, by putting a tiny intense source of light at the principal focus of a parabolic mirror we can interchange the incident and reflected rays. It follows, then, that any light starting from the principal focus will, after reflection, be traveling parallel to the axis of the mirror. Many searchlights are constructed on this principle as shown in Fig. 12-17. All light from the source that strikes the parabola travels outward in parallel paths to form a narrow, intense beam that penetrates to great distances through space. The light emitted from the source within the cone $A F B$, however, never strikes the mirror, and it therefore spreads out. But even this light can be used if a small spherical mirror, shown dark gray in the figure, is mounted in front of the source in such a location that the center of the sphere is at the source. Such a spherical mirror will reflect all rays back through the principal focus because the rays will all hit perpendicular to the mirror and will be reflected back along the same path to the parabolic mirror (see also the end of Section 12-9). Of course the small mirror will block off the light reflected from the central section of the big one, but this loss is not very important if the little mirror is made very small and is mounted close to the source at $F$.

// FIG 12-17: 线条图（抛物面镜探照灯：黑射线平行反射，白射线散开，小灰球面镜把它们折回，标注 A / B / F），印刷页 p.209 右栏上部；原书图注全文：12-17 A searchlight. The "black" rays from the source are reflected parallel; the "white" rays spread out unless the small, "dark-gray" mirror reflects them back to the parabolic mirror.
// 图来源：CeTZ 矢量重绘（扫描页见 // FIG 注释）
#fig("12-17", fig-12-17())[A searchlight. The "black" rays from the source are reflected parallel; the "white" rays spread out unless the small, "dark-gray" mirror reflects them back to the parabolic mirror.]

How narrow is the parallel beam of light sent out by a searchlight? That depends on the opening of the parabolic mirror. Furthermore, the construction of the mirror also depends on the distance between the principal focus and the central point on the surface of the parabolic mirror. Once this distance is chosen, the shape of the parabola is fixed. The distance from the focus to the center of the mirror is therefore very important. It is given a special name and called the _focal distance_ or the _focal length_ of the parabola. We shall use the letter $f$ for the focal length of any parabolic mirror.

== Astronomical Telescopes

We know that a parabolic mirror brings to a focus all the light that arrives parallel to the axis of revolution; also, when we place a tiny source at the focus of such a mirror it sends out a parallel beam. What happens to light that does not come in parallel to the axis or to light that diverges from a source which is not at the principal focus? The answers to these questions will lead us to understand such varied devices as astronomical telescopes and shaving mirrors.

Two ways are open to answer our questions. We can do experiments with parabolic mirrors, or we can decide logically what should happen according to the two laws of reflection. Indeed, no one will stop us from using both or mixing/* p.210 */ the two methods; and we certainly must check our logical conclusions by appropriate measurements.

Let us start again with the light from a star hitting a parabolic mirror. Suppose this time that the parallel pencils of light do not come in along the axis of the mirror; instead, the direction of the rays is at an angle $alpha$ to the axis. In Fig. 12-18 a plane is shown which includes the axis of the mirror and some of the rays representing the propagation of light from a star. By carefully constructing the reflected rays so that the angle of reflection in each case equals the angle of incidence, we can find out crudely how we expect the mirror to work. As we see in the figure, the various reflected rays pass through a small region located near the principal focus on the side of the axis opposite the star. They do not pass through a single point, because to make them do so we should have to have the axis parallel to the incident rays; but very careful construction (or calculation based on geometry) shows that they do come close to one point even when we include those rays that are not in the plane of the figure. The mirror should therefore form a blurred spot of light at the position $I$ where the light almost focuses.

// FIG 12-18: 线条图（星光与镜轴成角 α 入射抛物面镜，反射线聚于焦点附近小区域 I，标注 to star / axis / α / F / I），印刷页 p.210 右栏上部；原书图注全文：12-18 Formation of the image of a star that is not on the axis of the telescope.
// 图来源：CeTZ 矢量重绘（扫描页见 // FIG 注释）
#fig("12-18", fig-12-18())[Formation of the image of a star that is not on the axis of the telescope.]

We can find the approximate position of $I$ by tracing just two rays. These we choose so as to make the job of tracing as easy as possible. In particular we know that a ray through the principal focus will go out parallel to the axis. Also a ray that comes in parallel to the axis will go out through the focus. And finally a ray that hits the center of the symmetric mirror will leave it on the other side of the axis, going out on a symmetric path. Two of these rays will always allow us to find the image $I$. In Fig. 12-19 we locate $I$ by tracing the ray that comes in through $F$ (and therefore must go out parallel to the axis) and the ray that hits the mirror just at the center point. The image $I$ lies at approximately the same distance from the center of the mirror as $F$, but it is at the same angle on one side of the axis that the star is on the other. Consequently, the images of several stars as seen from the center of the mirror form the same pattern as the stars themselves do in the sky; they are just turned top for bottom and right for left. Also, a photograph taken on a photographic plate placed perpendicular to the axis at $F$ shows the spacing of the stars correctly (Fig. 12-20). The parabolic mirror therefore makes an astronomical telescope. It gathers light from the stars and concentrates it on nearby spots in positions corresponding to the positions of the stars on the celestial sphere. Nearly all modern large telescopes use parabolic mirrors.

// FIG 12-19: 线条图（图 12-18 的简化版：两条特殊光线定像点 I，标注 axis / α / F / I），印刷页 p.210 右栏中部；原书图注全文：12-19 Simplified version of Fig. 12-18, showing how to find the position of the image.
// 图来源：CeTZ 矢量重绘（扫描页见 // FIG 注释）
#fig("12-19", fig-12-19())[Simplified version of Fig. 12-18, showing how to find the position of the image.]

// FIG 12-20: 素描示意图（(a) 星空所见星形排列；(b) 望远镜拍摄底片上的星像排列，两侧标注 stars as seen / stars as photographed），印刷页 p.210 右栏下部；原书图注全文：12-20 A sketch of stars as seen in the sky and photographed with a telescope. Try looking at the page upside down.
// 图来源：CeTZ 矢量重绘（扫描页见 // FIG 注释）
#fig("12-20", fig-12-20())[A sketch of stars as seen in the sky and photographed with a telescope. Try looking at the page upside down.]

The heart of the Hale telescope at Mt. Palomar is a parabolic mirror 5 meters in diameter.

// p.211
A metal framework which supports the parabolic mirror is mounted on axles and bearings in such a way that it can be pointed at various spots in the heavens. Figure 12-21 shows the actual reflecting telescope and gives an idea of the mounting required. This mounting can be controlled so that it follows the apparent motion of a star from east to west while a picture is being taken. With such telescopes photographs of the sky are taken, and every detail of our predictions and of the more careful calculations that predict the extent of blurring is borne out.

A photographic film, exposed for a long time, will gather more light and record a fainter image than can our eyes. It also gives a permanent record of the relative intensity and positions of star images. Large astronomical telescopes are seldom used to produce images directly visible to the eye, for the eye is too insensitive and unreliable as a recording instrument.

// FIG 12-21: 照片（Hale 望远镜内部，箭头指向主镜），印刷页 p.211 下部通栏；原书图注全文：12-21 The Hale telescope at Mt. Palomar Observatory. The arrow (bottom, center) points to the mirror.
// 图来源：扫描裁剪 p.211，rect=254,940,1640,2032 @200 dpi（灰度 PNG）
#fig("12-21", image("/books/pssc-physics-2e/figures/fig12-21.png", width: 100%))[The Hale telescope at Mt. Palomar Observatory. The arrow (bottom, center) points to the mirror.]

Even with long exposure times, we need as much light as we can get to record images of faint stars and galaxies on a photographic plate; and so telescopes with large-diameter mirrors are used to increase the amount of light collected. The largest telescopes gather enough light so that, with very sensitive photographic plates and long exposure times, faint galaxies as far away as $10^(22) "km"$ have been recorded. The light-gathering power of large telescopes is even great enough so that the light from stars can be photographed through a spectroscope attached to the telescope. Thus we observe the characteristic spectra of the elements in stars and learn that they are made of the same elements we find in our own sun and on earth (Section 7-8).

// p.212
== Images and Illusions

You can shoot bullets through the light bulb of Fig. 12-22 without marring its surface or causing the light to flicker. You can pass your hand right through the bulb without feeling a thing. It's the little lamp that isn't there. The light is there, all right; and it was perfectly visible to someone near the camera when the picture was taken. The ruler in the picture was there too, made of genuine wood. If your bullets hit it, it would splinter; your hand could not pass through it.

The little bulb is an image, the image of an honest light bulb located well out of sight about 17 meters in front of the image. The image was formed by a parabolic mirror almost 2 meters behind the illusory bulb.

Thus we see that parabolic mirrors do form images of extended nearby objects. Indeed, this experiment can tell us more. We know that the genuine light bulb stood upright on its base while its image was suspended in space upside down. If we change the distance to the light bulb, the image moves, and it changes size. When we move the genuine bulb toward the mirror, the image moves away from the mirror toward the incoming source. It also grows bigger.

// FIG 12-22: 照片（抛物面镜成的实像：灯泡像旁立厘米刻度尺），印刷页 p.212 左栏下部；原书图注全文：12-22 Real image formed by a parabolic mirror. Notice the size measured on the centimeter scale.
// 图来源：扫描裁剪 p.212，rect=253,1292,895,1932 @200 dpi（灰度 PNG）
#fig("12-22", image("/books/pssc-physics-2e/figures/fig12-22.png", width: 100%))[Real image formed by a parabolic mirror. Notice the size measured on the centimeter scale.]

From a series of such experiments, using parabolic mirrors of different focal lengths and moving the source through a whole set of distances in front of each mirror, we can discover simple systematic relations between the distances and between the size of the image and of the object, as the source is usually called in this kind of work. To discover these relations from the results of such experiments without using the laws of reflection is possible, but it requires lots of experiment and a good guess about how to represent the results simply and accurately.

On the other hand, once we know from experiment that images are actually formed, tracing a few rays in accord with the laws of reflection will lead us to the relations between object and image with very little work. A few checks with experimental results will then show that the laws of reflection are not leading us astray, and we can predict confidently what will happen with any parabolic mirror and an object at any distance in front of it.

Suppose that an object is located in front of a parabolic mirror a distance $S_o$ beyond the principal focus (Fig. 12-23). The height of the object above the axis is $H_o$. Let us consider the light coming from the top of the object that hits the mirror. In particular follow the two rays drawn in the figure. One represents light passing through the focus, $F$, to the mirror and back out parallel to the axis. The other starts parallel to the axis and therefore must be reflected through the focus. Where they intersect after reflection must be the place where the light comes together again to form the image of the top of the object. These two rays are all we need, because any other reflected rays from the top of the object will pass through a very small region of space surrounding the intersection of the two rays we chose. We found the same thing was true for light coming from a star when the incident light was not entirely parallel to the mirror axis.

We see an image of the top of the object because the light moving along various paths is sent through an image point and diverges from there to our eye or camera just as if a small version of the object were located there. The intersection of the two rays tells not only how far away from $F$ the image of the top is, but also determines the length $H_i$ of the whole image as/* p.213 */ it extends down from the axis. Anytime we want to draw such a two-ray picture to scale, we can find out what the laws of reflection predict about the image. For example, consider the first experiment we discussed in this section. We used the following setup to obtain the photograph in Fig. 12-22. The genuine light bulb was placed 17.50 m in front of the principal focus of the mirror. The focal length of the mirror, determined by using parallel light from the sun, was 1.75 m. So the distance between source and mirror was 19.25 m. The image is seen 0.175 m in front of the focal point or 1.92 m from the mirror. Furthermore, an ordinary large electric light bulb 19 cm high was the source; and the image, as measured on the centimeter scale beside it, is only 1.9 cm high as well as upside down. Tracing our two rays on a scale drawing of this setup shows that the image should lie 17.5 cm, or 0.175 m, in front of $F$, and that it should be only $1/10$ as tall as the object, in agreement with the experimental facts. With similar drawings you can predict the size and position of the image for other arrangements of object and mirror, or for mirrors of different focal length.

// FIG 12-23: 线条图（双光线定像的位置与大小：H_o、axis、F、H_i、S_i、f、S_o），印刷页 p.213 顶部通栏；原书图注全文：12-23 Finding the size and location of an image of an object at finite distance. The image is located by tracing two rays.
// 图来源：CeTZ 矢量重绘（扫描页见 // FIG 注释）
#fig("12-23", fig-12-23())[Finding the size and location of an image of an object at finite distance. The image is located by tracing two rays.]

The geometry of these two-ray drawings is so simple that it hardly seems necessary to go further in specifying the relations. But it is a nuisance to draw diagrams all the time, and the simplicity of the geometry suggests that we can express our results in extremely simple forms for numerical computation. Let's start with the relation of image to object size. In Fig. 12-24 we have left out everything but the ray from the top of the object going through the principal focus. Because this ray is reflected parallel to the axis and passes through the image, the "top" of the image must lie the same distance away from the axis as the reflected portion of this ray. Therefore, $H_i$ has the same height as the perpendicular from $F$ to the reflected ray. Now we can get the ratio of $H_i$ and $H_o$ immediately from the shaded similar triangles. Because $f$ and $S_o$ are the bases and $H_i$ and $H_o$ the corresponding altitudes, we get

$ H_i/H_o = f/S_o. $

// FIG 12-24: 线条图（相似三角形求像物大小比：H_i、H_o、axis、F、S_o、f，斜线阴影三角形），印刷页 p.213 右栏下部；原书图注全文：12-24 Finding the ratio of image size to object size by similar triangles. The ray from the top of the object through the principal focus is used to relate the ratio of the sizes to the ratio of the focal length and object distance.
// 图来源：CeTZ 矢量重绘（扫描页见 // FIG 注释）
#fig("12-24", fig-12-24())[Finding the ratio of image size to object size by similar triangles. The ray from the top of the object through the principal focus is used to relate the ratio of the sizes to the ratio of the focal length and object distance.]

// p.214
In fact, the base of the little triangle is a bit shorter than $f$ because of the curvature of the mirror; but, as long as the object isn't too big, the ray will cut the axis at a small angle; and the point where it hits the mirror will be almost exactly the distance $f$ away from the principal focus.

In this excellent approximation, then, to determine the ratio of image size to object size all we need to know is the ratio of focal length to the distance of the object from the principal focus. Using the example of Fig. 12-22 with $f = 1.75 "m"$ and $S_o = 17.5 "m"$, we get

$ H_i/H_o = 1.75/17.5 = 1/10. $

In the experiment it was also $1/10$.

Now let's see what additional information we can obtain from the ray which comes in parallel to the axis and is reflected through the principal focus. We can use it to construct the shaded similar triangles in Fig. 12-25. From these triangles we find

$ H_i/H_o = S_i/f $

again with a small error because in place of $f$ we should use $f$ minus the small distance pointed out in the figure. When this relation is combined with $H_i/H_o = f/S_o$, we get $S_i/f = f/S_o$

#align(center)[$"or" quad S_i S_o = f^2. $]

The distances of image and object from the focus are in inverse proportion. As the object comes toward the mirror, the image must move out so that the product $S_o S_i$ stays equal to $f^2$. This, of course, is just what we found when we moved the light bulb at the beginning of this section. Originally $S_o$ was 17.5 m and $S_i$ was 0.175 m, giving the product $S_o S_i = (17.5)(0.175) = (1.75)^2$, which is the square of the focal length. You should work out what $S_o$ and $S_i$ were after we moved the light 8.75 m closer to the mirror. Use the new $S_o$ and the equation $S_i = f^2/S_o$ to find $S_i$. Experimentally the illusory little bulb moves 0.175 m and doubles in height. Does your calculation agree?

// FIG 12-25: 线条图（过焦点平行轴光线构成的相似三角形：H_o、H_i、F、small distance、S_i、f），印刷页 p.214 左栏下部；原书图注全文：12-25 Finding another relation between image and object size. The ray from the top of the object parallel to the axis is used to relate the ratio of the sizes to the ratio of focal length and image distance.
// 图来源：CeTZ 矢量重绘（扫描页见 // FIG 注释）
#fig("12-25", fig-12-25())[Finding another relation between image and object size. The ray from the top of the object parallel to the axis is used to relate the ratio of the sizes to the ratio of focal length and image distance.]

Using $S_i = f^2/S_o$ and $H_i = f/S_o H_o$, we can quickly predict the positions and sizes of images in any parabolic mirror.

One example of the application of $S_o S_i = f^2$ is too attractive to resist. Let us ask: at what distance from the principal focus must the object be placed so that the image will be at the same place? That is, when are $S_o$ and $S_i$ equal? Clearly the answer is: when both $S_o$ and $S_i$ are equal to $f$; that is, when object and image are both located at a distance $2f$ from the central point of the mirror surface. Furthermore, image and object are the same size, for

$ H_i = f/S_o H_o quad "gives" quad H_i = H_o. $

When the object not only is located on the axis at the point a distance $f$ in front of the focal point, but also is very small, the mirror will then reflect the light back into the small region surrounding the object itself. The idea that light striking a parabolic mirror can bounce back where it came from might be surprising. As we saw when we discussed the searchlight, a spherical mirror will bounce light coming from the point at the center of the sphere right back to that point. Apparently, the effective portion of a parabolic mirror must closely resemble a portion of a sphere. In particular, a parabolic mirror of focal length $f$ must be almost the same as a section of a sphere of radius $2f$.

The relation is shown in Fig. 12-26 where a circle with center $C$ and a parabola with focus at $F$ are both drawn through the central point on the mirror surface. It is only far from the axis that we find appreciable difference as the sphere closes around in front and the parabo/* p.215 */loid opens up. As long as we use only the central portion, we can just as well use a spherical mirror in place of a parabolic one. In fact, because it is usually cheaper to build part of a sphere than part of a paraboloid, we often use spherical mirrors of radius $2f$ when we want to obtain a mirror of focal length $f$.

// FIG 12-26: 线条图（球与抛物面关系：C、F、两段 f，曲线标 sphere 与 paraboloid），印刷页 p.215 左栏上部；原书图注全文：12-26 The relation of spherical and parabolic mirrors. The common principal focus is at F, and the center of the sphere is at C.
// 图来源：CeTZ 矢量重绘（扫描页见 // FIG 注释）
#fig("12-26", fig-12-26())[The relation of spherical and parabolic mirrors. The common principal focus is at F, and the center of the sphere is at C.]

== Real and Virtual Images

The illusory light bulb of Section 12-9 is a real image. The pencils of light that we see really converge to it and diverge from it to our eyes. It is thus distinguished from the virtual image seen in a plane mirror. There may be no light passing through a virtual image, but the light is sure to pass through a real image, and a photograph can be made by putting the film at the image as we noted in the case of the astronomical telescope. It would hardly help to put a film behind a plane mirror at an image position.

By studying parabolic mirrors (or their approximate spherical equivalents), we can learn a bit about the circumstances in which mirrors form real images and those in which the images are virtual. The clue is provided by our pre/* p.216 */vious conclusions. From the relation $S_i = f^2/S_o$, we find that as we bring the object nearer to the focal point, the image runs away. When $S_o$ gets very small, $S_i$, the image distance, becomes huge; and as the object passes through the principal focus, the real image disappears at infinite distance in front of the mirror.

If we continue to move the object closer to the mirror, we are not surprised to find a virtual image approaching from far behind the mirror and reaching the surface when the object does. After all, a small-enough section of the mirror is hard to tell from a plane; and when the object is close, only a small section of the mirror reflects light from the object to us. The small effective section of the mirror then acts like a plane mirror and forms a virtual image. (See Fig. 12-27.)

// FIG 12-27: 素描示意图（凹面镜成放大虚像：object、image、两小段镜面的反射标注，左下角眼睛素描），印刷页 p.215 底部通栏；原书图注全文：12-27 The formation of a virtual image in a concave mirror. The rays entering the eye from a point on the object are reflected by a very small section of the mirror, which can be treated approximately as a piece of plane mirror. Two such small sections are indicated. Note that they are oriented slightly differently. These differences in orientation result in a magnified virtual image.
// 图来源：CeTZ 矢量重绘（扫描页见 // FIG 注释）
#fig("12-27", fig-12-27())[The formation of a virtual image in a concave mirror. The rays entering the eye from a point on the object are reflected by a very small section of the mirror, which can be treated approximately as a piece of plane mirror. Two such small sections are indicated. Note that they are oriented slightly differently. These differences in orientation result in a magnified virtual image.]

A two-ray diagram (Fig. 12-28) now makes it easy to see that whenever the object is between the focus and the mirror we get a virtual image. We use the same two rays---the principal rays, they are called---the one parallel to the axis, which must reflect through the focus, and the one coming from the focus to the mirror and then going out parallel to the axis. As Fig. 12-28 shows, after reflection these rays appear to come from an intersection behind the mirror, and the image is always magnified compared to the object. Ray tracing will work out the details just as before; and if you want to check experimentally, the inside of a shiny metal bowl or even a large spoon will do almost as well as a shaving mirror. An accurate sphere or parabola will help to get accurate measurements, but won't change the nature of your observations.

// FIG 12-28: 线条图（凹面镜虚像的双光线光路：H_o、F、S_o、f、H_i、axis of revolution、S_i），印刷页 p.216 中部通栏；原书图注全文：12-28 Formation of a virtual image in a concave mirror. The object lies between the principal focus F and the mirror. The principal rays are used to find the expected location of the image.
// 图来源：CeTZ 矢量重绘（扫描页见 // FIG 注释）
#fig("12-28", fig-12-28())[Formation of a virtual image in a concave mirror. The object lies between the principal focus F and the mirror. The principal rays are used to find the expected location of the image.]

// p.217
#sidebar[
  #block(sticky: true)[#align(center)[#text(size: 1.15em, weight: "bold")[FOR HOME, DESK, AND LAB]]]

  + #short-problem("12-1")[In Fig. 12-2, is it possible to place the screen in such a way as to obtain the penumbra without the umbra? (Section 1.)]

  + Figure 12-2 shows how a fuzzy shadow is produced. How could you produce a sharper shadow of the same obstacle?

  + We sometimes see total eclipses of the sun by the moon, and sometimes annular eclipses. In the latter, a ring of light from the sun is seen around the edge of the moon. \
    #h(1em)\(a) By drawing a diagram of the earth, moon, and sun, explain why two different kinds of solar eclipses occur. Do the distances of the moon from the earth and of the earth from the sun remain the same? \
    #h(1em)\(b) The moon is about a quarter of a million miles from the earth, and the sun is about 93 million miles away. If the moon has a diameter of two thousand miles, what is the approximate diameter of the sun?

  + #short-problem("12-2")[In the upper photo of Fig. 12-3, what would happen to the cone of light if the source were moved farther away? (Section 2.)]

  + #short-problem("12-3")[Two surveyors are determining the location of a tower by triangulation. One of them is fooled by a mirror, as shown in Fig. 12-29. Where will they locate the tower? (Section 3.)]
    // FIG 12-29: 线条图（两名测量员经平面镜看塔的光路折线，标 first surveyor、tower、second surveyor、mirror），印刷页 p.217 右栏上部；原书图注全文：12-29 For Problem 5.
    // 图来源：CeTZ 矢量重绘（扫描页见 // FIG 注释）
    #fig("12-29", fig-12-29())[For Problem 5.]

  + #short-problem("12-4")[In Fig. 12-30, which is the angle of incidence and which is the angle of reflection? (Section 4.)]
    // FIG 12-30: 线条图（入射线与镜面反射线，四角标 1、2、3、4，镜点处直角记号），印刷页 p.217 右栏中部；原书图注全文：12-30 For Problem 6.
    // 图来源：CeTZ 矢量重绘（扫描页见 // FIG 注释）
    #fig("12-30", fig-12-30())[For Problem 6.]

  + #short-problem("12-4")[How many different rays can strike a mirror at the same point and with the same angle of incidence? (Section 4.)]

  + #short-problem("12-4")[For a given incident ray of light striking a mirror, how many possible reflected rays are there? (Section 4.)]

  + If you can see the eyes of someone in a complicated system of mirrors, is it possible for him to see your eyes?

  + In studying Brownian motion a pencil of light was used to amplify the twisting motion of a small mirror bombarded by air molecules (Fig. 9-14). When used in this way, to amplify small motions, a combination of light source and mirror is called an optical lever or amplifier. \
    #h(1em)\(a) If the mirror twists through an angle of .06°, through what angle does the reflected pencil move? What fraction of 360° does this angle represent? \
    #h(1em)\(b) If the distance from mirror to camera is 2 m, about how far does the reflected pencil move across the camera lens? \
    #h(1em)\(c) What effect does the position of the light source have on the amplification?

  + Place a plane mirror (one about 30-40 cm high is convenient) with its center approximately at eye level. Hold a meter stick vertically just in front of your face, with the middle of the stick at eye level; stand in front of and facing the mirror. \
    #h(1em)\(a) Move toward and away from the mirror. Does your motion change the amount of the stick that you can see? \
    #h(1em)\(b) Formulate a general rule connecting the length of the stick that can be seen with the height of the mirror. By making a ray diagram, show that this rule holds for all distances from the mirror. \
    #h(1em)\(c) Clothing stores often have mirrors that extend all the way to the floor, designed to allow a customer to see his or her full length. Is it necessary for this purpose for the mirror to be as long as it is? \
    #h(1em)\(d) If the shortest customer has eyes at a height of 5 ft. 0 in., what is the maximum allowable height of the bottom of the mirror from the floor if the customer's feet are to be visible?

// p.218
  + The rearview mirror of a car is so placed that its upper and lower edges are horizontal and its center is at the same level as the center of the rear window. The driver's eye is also at this level, and the line of sight from his eye to the center of the mirror makes an angle of 30° with the line joining the centers of the mirror and the window. (See Fig. 12-31.) The distance from his eye to the mirror is 2.0 ft., and that from the mirror to the window is 8.0 ft. What is the least width of the mirror that is needed if the entire width (3.0 ft.) of the rear window is to be seen?
    // FIG 12-31: 线条图（后视镜题图：8'-0"、3'-0"、2'-0"、30°，标 mirror 与 window），印刷页 p.218 右栏上部；原书图注全文：12-31 For Problem 12.
    // 图来源：CeTZ 矢量重绘（扫描页见 // FIG 注释）
    #fig("12-31", fig-12-31())[For Problem 12.]

  + A _periscope_ can be made by mounting two plane mirrors at the ends of a tube. (Fig. 12-32.) The mirrors face each other, are parallel, and each makes an angle of 45° with the axis of the tube. An eyehole is cut in the tube opposite the center of one mirror, and a larger hole is cut in the other end of the tube, opposite the other mirror. Suppose that the distance between the two mirrors is 4 ft. 0 in., and that you are using the periscope to look over a fence at a man 6 ft. 0 in. tall who is 50 ft. away. \
    #h(1em)\(a) What is the smallest possible height of the hole in the top of the periscope? \
    #h(1em)\(b) What is the smallest possible size of the top mirror? \
    Hint: Draw rays from the man to the eye, and remember the properties of similar triangles.
    // FIG 12-32: 线条图（潜望镜题图：管内两块 45° 镜，标 mirror、45°、4'-0"，左下眼睛），印刷页 p.218 右栏中部；原书图注全文：12-32 The periscope of Problem 13.
    // 图来源：CeTZ 矢量重绘（扫描页见 // FIG 注释）
    #fig("12-32", fig-12-32())[The periscope of Problem 13.]

  + #short-problem("12-7")[Measure the focal length in millimeters on the drawing of the parabolic mirror in Fig. 12-17. (Section 7.)]

  + #short-problem("12-7")[What would happen to the rays of light in Fig. 12-16 if a small plane mirror were placed at $F$ facing the mirror? (Section 7.)]

  + #short-problem("12-8")[Why do we need to use only two rays in Fig. 12-19 to locate the image of the star? (Section 8.)]

  + (a) What will happen if, in Fig. 12-23, the real light bulb is placed at the position where the real image was previously formed? \
    #h(1em)\(b) Can you state a general rule about moving an object to the position of its real image?

  + #short-problem("12-9")[In Fig. 12-23, if you put your eyes at the position of the letter $S_i$, could you see the image? (Section 9.)]

  + A nail 4.0 cm high stands in front of a concave mirror at a distance of 15 cm from the principal focus. The focal length of the mirror is 20 cm. What is the size of the image?

  + The image of a candle is 30 cm from the center of a concave mirror. The candle is 10 cm long and its image is 5.0 cm long. What is the focal length of the mirror?

  + An arrow 6 cm in length is placed 1 cm above and parallel to the principal axis of a concave mirror with a focal length of 5 cm. The arrow points toward the mirror with its point 11 cm from the mirror. \
    #h(1em)\(a) Before making a ray diagram, describe what you think the image will look like, and its position. \
    #h(1em)\(b) Construct a full-scale ray diagram and locate the image. \
    #h(1em)\(c) Describe what happens to the image as the tail of the arrow is raised to a position 3 cm above the axis, while the point of the arrow is kept in a fixed position. Show this final position of object and image on your ray diagram in another color. \
    #h(1em)\(d) In what direction will the object arrow point when the image is parallel to the axis? \
    #h(1em)/* p.219 */\(e) If the arrow were on the principal axis, and all dimensions the same, where would the image be located? Would the image be the same length as before?

  + How large an image of the sun will be formed by the Palomar telescope, whose focal length is 18 m? The sun's diameter is about $1.4 times 10^9$ m, and it is $1.5 times 10^11$ m away.

  + What is the focal length of a plane mirror?

  + The distances of an object and its image in a concave mirror are often measured from the center of the mirror, instead of from the principal focus. We call these distances $D_o$ and $D_i$, respectively. We have $S_o = D_o - f$ and $S_i = D_i - f$ where $f$ is the focal length. Using these relations, show that from $S_o S_i = f^2$ follows

    $ 1/D_o + 1/D_i = 1/f. $

  + #short-problem("12-10")[Is a real image formed by a parabolic mirror ever larger than the actual object? (Section 10.)]

  + #short-problem("12-10")[Is a virtual image formed by the parabolic mirror of Fig. 12-28 ever smaller than the actual object? (Section 10.)]

  + In Section 12-9 the question is asked: At what distance from the principal focus must the object be placed so that the image will be at the same place? Show that this question has two answers and explain the second answer, which was not discussed in the chapter.

  + Be prepared to discuss what happens to the image as the object is moved along the principal axis of a concave mirror from infinity to the mirror.

  + Our discussion of curved mirrors has been limited to the inner, or concave, surface. The outer, or convex, surfaces of these curves will also produce images. Such mirrors are called convex mirrors and are often used as side mirrors on a car or as ornamental mirrors in a room. Using the laws of reflection and assuming the surface to be parabolic, demonstrate the following facts by suitable constructions. \
    #h(1em)\(a) The area reflected to the eye by a convex circular mirror is larger than that reflected by a plane mirror of the same diameter in the same position. \
    #h(1em)\(b) Light rays parallel to the axis reflect as though they were coming from a point behind the mirror. This is the principal focus of the mirror. It is called a virtual focus. Why? \
    #h(1em)\(c) Rays starting from a fixed point on the axis are reflected in such a way that they seem to come from a point on the axis behind the mirror. The image is therefore virtual. \
    #h(1em)\(d) The image formed is smaller than the object and is not inverted. \
    #h(1em)\(e) As the object moves in from a great distance, the image moves toward the mirror. \
    #h(1em)\(f) There is a limit to the distance of the image from the mirror---that is, this distance can never be greater than a certain value. What is this value? Try drawing ray diagrams.

  + Compare Fig. 12-16, a paraboloid which reflects all rays parallel to its principal axis through its principal focus, with Fig. 12-26 and explain why all parallel rays striking the surface of the sphere would not reflect through $F$.
]

=== FURTHER READING

These suggestions are not exhaustive but are limited to works that have been found especially useful and at the same time generally available.

GRIFFIN, DONALD R., _Echoes of Bats and Men._ Doubleday Anchor, 1959: Science Study Series.

JENKINS, FRANCIS A., and WHITE, HARVEY E., _Fundamentals of Optics._ McGraw-Hill, 1957. Covers geometric optics on plane and spherical surfaces. (Chapters 2, 3, and 6)

LITTLE, NOEL C., _Physics._ D. C. Heath, 1953. Treats lenses and mirrors with the Newton form of the lens equation. This is one of the few college texts that do. (Chapter 5)

MINNAERT, M., _Light and Color in the Open Air._ Dover, 1954. A very handy reference explaining many light phenomena.
