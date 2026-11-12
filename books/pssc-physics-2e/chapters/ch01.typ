= An Introduction to Physics

// 被 #include 的章文件不继承 main.typ 的通配导入，组件需在本文件内显式导入。
#import "/common/series.typ": *

// p.2
WHEN A FLASH of lightning shatters the dark, the radio crackles and your eyes are dazzled for a few seconds. A moment later you hear the roll of thunder, and a loose windowpane rattles. Three states away in a storm-location center, a radio-locator can pinpoint the lightning stroke; and downtown the weather forecaster, hearing a faraway rumble, nods as if he had been expecting the storm.

Here is a chain of events, different events, taking place at different places and different times. They are all linked. How are they tied together, and just what is happening to eye, to ear, to the radio, and in the air itself?

Take another chain of events. In the test shops of a steel mill you can watch a thin bar of a new alloy pulled at its ends by the powerful jaws of a testing machine as big as a house, which is driven by a fast-whirring electric motor no bigger than a football. The solid bar slowly yields to the pull. It stretches out like a piece of taffy, and breaks a little later with a jangle of sound. How does it all work? What holds the bar together? Why did it finally give way? And, by the way, why is steel stronger than glass? Why is it more dense than aluminum? Why does it rust?

Men once feared the “illness of the sun,” when the sun disappeared and the earth darkened. Then we learned about the complex motion of the moon. Eclipses became far easier to predict than tomorrow’s weather. The moon has been circling our planet since long before the first dinosaur walked the earth. A man-made satellite can circle the globe for a long period without propeller, jet, or wings—a tiny synthetic moon. How do satellites move? How can we design our own? How can we visit the moon?

Physics enables us to answer such questions. It gives us the power to predict and to design, to understand and to adventure into the unknown. From what we learn in physics, new things are made. With new answers in physics, new questions are always arising. Many of these questions would never have been asked if physics itself had not been put to use.

Before the time of Galileo there were no astronomical telescopes. Once Galileo had put together two lenses to make an astronomical telescope and had discovered four moons revolving around Jupiter, more and better tele/* p.3 */scopes were designed and made. With their aid, new heavenly bodies were found, such as the many small planets called asteroids that move between the orbits of Jupiter and Mars.

New questions now arose. How could the complex motions of these moons and asteroids be explained? To answer questions like this, much of the special mathematical branch of physics called _mechanics_ was developed. Beginning in the eighteenth century, rapid advances were made in this study of how objects move when subjected to complex forces. The new knowledge of mechanics led to the better design of machines. So we see that without the telescope, mechanics would have taken a slower course.

More recently, around fifty years ago, the beginnings of the understanding of atoms made it clear how to build much better air pumps than ever before. With these new pumps, a good vacuum was easy to obtain, and with a good vacuum experiments that formerly were impossible started researchers delving into the nature of electrons and atoms. This ability to produce a high vacuum, and the knowledge it brought, led to such varied practical achievements as radio and television tubes, concentrated orange juice, and atomic energy. This atomic research also clarified the very foundation of chemistry by making it possible to determine what holds two atoms together or what keeps them apart.

So the subject grows. It is like a great building under construction, not a finished structure around which you have only to take a guided tour. Though some parts are pretty well complete, and both useful and beautiful, others are only half done. Still others are barely planned. New parts will be started and completed by the men and women of your generation, possibly by you or your classmates. Once in a while, a finished room in this structure known as physics is found unsafe, or no longer large enough for new discoveries, and the room is abandoned or rebuilt. But the great foundations are well laid and stand on pretty solid ground. These remain unchanged though changes go on above them. It is the intent of this book to let you see the plan of the building, to show you what the builders have done, to look at some of the parts they are working on now, and to notice occasionally where the design is still incomplete.

#fig("1-1", image("/books/pssc-physics-2e/figures/fig1-1.png", width: 100%))[An engraving of the laboratory of Michael Faraday at the Royal Institution in London about 100 years ago. In the lower right-hand corner is some of the apparatus he used in his work on electricity. (From “Life and Letters of Faraday,” by Dr. B. Jones, Longmans, Green.)]
// FIG 1-1: 写实雕版版画（engraving，按半色调位图处理，非线条示意图）、印刷页 p.3、图题全文：An engraving of the laboratory of Michael Faraday at the Royal Institution in London about 100 years ago. In the lower right-hand corner is some of the apparatus he used in his work on electricity. (From “Life and Letters of Faraday,” by Dr. B. Jones, Longmans, Green.)
// 图来源：扫描裁剪 p.3

#fig("1-2", image("/books/pssc-physics-2e/figures/fig1-2.png", width: 100%))[A typical modern American physics laboratory. Compare it with Faraday’s lab shown in Fig. 1-1.]
// FIG 1-2: 照片、印刷页 p.3、图题全文：A typical modern American physics laboratory. Compare it with Faraday’s lab shown in Fig. 1-1.
// 图来源：扫描裁剪 p.3

// p.4
#fig("1-3", image("/books/pssc-physics-2e/figures/fig1-3.png", width: 100%))[In 1896 the French physical chemist Henri Becquerel discovered radioactivity by exposing a photographic plate to a uranium salt. The photographic plate was wrapped in black paper, and crystals of uranium acetate were laid on top.]
// FIG 1-3: 照片、印刷页 p.4、图题全文：In 1896 the French physical chemist Henri Becquerel discovered radioactivity by exposing a photographic plate to a uranium salt. The photographic plate was wrapped in black paper, and crystals of uranium acetate were laid on top.
// 图来源：扫描裁剪 p.4

#fig("1-4", image("/books/pssc-physics-2e/figures/fig1-4.png", width: 100%))[The resulting exposure, like the one reproduced here, could only result from some invisible yet penetrating emanations from the salt, since light was never permitted to strike the photographic plate. Here is an example of a simple means used to obtain an important fundamental result.]
// FIG 1-4: 照片、印刷页 p.4、图题全文：The resulting exposure, like the one reproduced here, could only result from some invisible yet penetrating emanations from the salt, since light was never permitted to strike the photographic plate. Here is an example of a simple means used to obtain an important fundamental result.
// 图来源：扫描裁剪 p.4

== The Tools of Physics

Physics requires tools—tools of every kind. As with nearly all activities of human beings, the key tool of the physicist is his mind. Next, he needs language to make clear to himself and to others what he thinks and has done, and what he wants to do. Mathematics, which can be thought of as a special, supremely clear and flexible international language of relation and quantity, is also an important tool in his kit—and his own eyes, ears, and hands are very important indeed. He regards these as the first instruments for collecting information about the events of the world, a world which he tries to understand and to control. Then, to aid his senses, and to produce the special circumstances he sometimes wants to study, he must make use of a rich variety of other tools, instruments, machines, or contrivances.

Sometimes the tools of physics may be simple. In 1896 Henri Becquerel discovered the strange radioactive properties of uranium, and began the branch called _nuclear physics_, with no other equipment than a photographic plate, wrapped in black paper, and a few crystals of a special chemical salt. In 1934 Fermi and his associates in Rome discovered the slow-neutron basis of atomic energy. They used simple apparatus—a hospital radium supply, a marble fountain basin of water, some pieces of silver and cadmium, and an instrument made of little pieces of thin metal leaf mounted on a small microscope. Following up the work of Fermi, five years later Hahn and Strassmann discovered the fission of uranium. They worked with simple chemical equipment and a commonplace Geiger counter. Who will next found a branch of science with simple tools and a really good idea? We do not know, but it is bound to happen.

Sometimes the tools of physics may become wonderfully complex. The instrument-filled satellite and the space probe are tools of the physicist who seeks to understand the rain of particles falling upon the earth from outer space, or the properties of that space itself. The giant bevatron at Berkeley, California, (Fig. 1-5) and its accompanying liquid-hydrogen bubble chamber (Fig. 1-6) are the tools of the physicist interested in studying the properties of the tiny particles which somehow constitute the atom (Fig. 1-7).

// p.5
#fig("1-5", image("/books/pssc-physics-2e/figures/fig1-5.png", width: 100%))[The bevatron at the University of California Lawrence Radiation Laboratory is an example of a large and complex tool. The man in the lower right gives an idea of the dimensions of this giant accelerator. The huge ring-shaped magnet weighs as much as a ship and requires as much power as a small town. This large tool is used in obtaining evidence of the behavior of particles too small to be seen with any device so far developed by man. (Courtesy: University of California Lawrence Radiation Laboratory.)]
// FIG 1-5: 照片、印刷页 p.5、图题全文：The bevatron at the University of California Lawrence Radiation Laboratory is an example of a large and complex tool. The man in the lower right gives an idea of the dimensions of this giant accelerator. The huge ring-shaped magnet weighs as much as a ship and requires as much power as a small town. This large tool is used in obtaining evidence of the behavior of particles too small to be seen with any device so far developed by man. (Courtesy: University of California Lawrence Radiation Laboratory.)
// 图来源：扫描裁剪 p.5

#fig("1-6", image("/books/pssc-physics-2e/figures/fig1-6.png", width: 100%))[Here again is a very complex instrument to extend our senses. This liquid-hydrogen bubble chamber is used to make visible trails (Fig. 1-7) of the tiny subatomic particles coming from the bevatron (Fig. 1-5).]
// FIG 1-6: 照片、印刷页 p.5、图题全文：Here again is a very complex instrument to extend our senses. This liquid-hydrogen bubble chamber is used to make visible trails (Fig. 1-7) of the tiny subatomic particles coming from the bevatron (Fig. 1-5).
// 图来源：扫描裁剪 p.5

#fig("1-7", image("/books/pssc-physics-2e/figures/fig1-7.png", width: 100%))[Even though the instruments used to produce this picture are wonderfully complex (Fig. 1-5 and 1-6), the final data appear on a photographic film in much the same way that Becquerel’s data appeared (Fig. 1-4).]
// FIG 1-7: 照片、印刷页 p.5、图题全文：Even though the instruments used to produce this picture are wonderfully complex (Fig. 1-5 and 1-6), the final data appear on a photographic film in much the same way that Becquerel’s data appeared (Fig. 1-4).
// 图来源：扫描裁剪 p.5

// p.6
== The People of Physics

The people who design and use the kind of equipment you have been reading about are physicists. When their skills are primarily those of designing and performing experiments, they are called experimental physicists. When, on the other hand, they are skilled primarily in the use of mathematics in the problems of physics, they are called theoretical physicists. Benjamin Franklin and Mme. Marie Curie were experimental physicists. Isaac Newton and Albert Einstein were theoretical physicists—perhaps the greatest.

In the earlier days, the tools, both experimental and mathematical, were so simple that a single man or woman could become skilled in the use of both kinds. Isaac Newton not only made the thrilling experiment of breaking sunlight into colors with a prism, but actually invented for his own use one of the most useful forms of mathematics, the calculus. Franklin contributed to electrical theory, besides inventing and performing many key experiments. Nowadays some of the tools are so complex that few physicists are versatile enough to become masters of all of them. But whether theorists or experimenters, the people who build physics are all physicists.

However, most of the people who study the fundamentals of physics do not go on to become physicists. Many go into related fields, such as engineering or other sciences, and many will leave science altogether. But whether you go on or not, you can find in the physicists’ story of nature a great deal that will help you in understanding the changing and exciting world in which we live. For physics lies behind the headlines, behind the gadgets that create the new jobs, and behind the new problems every citizen has to face. In studying this growing subject, one of the most significant in the history of man, you will have a chance to nourish that curiosity about the world which marks us humans off so sharply from the other animals, that wonderful feeling of _wanting to know_ which can be a deep satisfaction throughout a whole lifetime.

=== FURTHER READING

These suggestions are not exhaustive but are limited to works that have been found especially useful and at the same time generally available.

ANDRADE, E. N. DA C., _Sir Isaac Newton_. Doubleday Anchor, 1958. Science Study Series, 1965. A short, readable, and authoritative biography.

BITTER, FRANCIS, _Magnets—The Education of a Physicist_. Doubleday Anchor, 1959: Science Study Series. A brief, interesting autobiography of a modern scientist.

FERMI, LAURA, _Atoms in the Family_. University of Chicago Press, 1954. A readable and entertaining account of Enrico Fermi’s life and work.

FERMI, LAURA, and BERNARDINI, GILBERTO, _Galileo and the Scientific Revolution_. Basic Books, 1961. A most readable little biography.

TAYLOR, F. SHERWOOD, _A Short History of Science and Scientific Thought_. Norton, 1949. This provides a general background of man’s concepts of his physical surroundings from the Egyptians to the present.
