= Quantum Systems and the Structure of Atoms
#import "/common/series.typ": *
#import "/books/pssc-physics-2e/figures/ch34-figures.typ": *

// p.638
With Chapter 33 we began twentieth-century physics. There direct and convincing experiment showed that the old picture of the world with waves for light and particles for matter was too simple. Nature is more subtle than these early models: the photons on the one hand, and the de Broglie waves on the other, show that subtlety. The older mechanics proved inadequate. Energy and momentum are conserved in every individual event, but the wave picture is necessary to describe the overall patterns of events. For example, each electron that hits a detector transfers the right amount of momentum and energy, but to know where electrons hit most often we need the wave picture. With the aid of the idea of probability, we found a single view combining wave and particle behavior. Chapter 33 ended with a quiet note of victory.

Chapter 32, however, ended with a jangling enigma. Scattering experiments, using alpha particles as probes, showed the atom to be a loose structure, somewhat like that giant Newtonian machine, the solar system. The electrons were there, all right, flying about like tiny planets. This much seemed to be established, but it led to a troublesome problem. As the electrons fly about in their orbits, they ought to spend their energy in radiation (Section 32-5). Unlike the earth, an electron should not remain indefinitely on the same orbit. Instead, the energy it loses in electromagnetic radiation should have just the mechanical effect of energy lost by a satellite in air friction; the steady loss should shrink the orbit toward the attracting center. In other words, because accelerated charges radiate, an atom built according to Rutherford's planetary model could not be stable, and the world could not remain as it does. That impossibility spotlighted the ultimate limitation of classical physics. The combination of Newton's mechanics and classical electromagnetism cannot describe atoms as they are.

Apart from this basic trouble—energy loss by radiation—physicists had another reason to fear that the Newtonian laws of mechanics could never explain a Rutherford atom. The solar system and the atom may both be planetary systems, but in changing the scale to the very small a qualitative difference appears.

// p.639
We can picture some agent (such as a visiting star) changing our own solar system by any amount, small, medium, or large—short of a major breakup—and when the disturbing agent is removed the new arrangement would just continue. We can imagine a solar system of planets built to any size over a wide range—with orbits, masses, and numbers of planets different from ours, and yet equally stable. A collection of similar solar systems, such as we might find around other stars, would be like the other things we see in nature, like a set of roses or of raindrops: they would bear a strong family resemblance, but with different-sized suns, and planetary orbits of different sizes, no two would be precisely alike.

Atoms are not like that. Their most remarkable property is the likeness they bear to one another. All hydrogen atoms act the same, all helium atoms are alike, and so on. Atoms of one kind are far more alike than any Grade A peas. Yet they have different histories; different stories of collisions and ionizations and chemical combination lie behind each one. Through it all they remain one and the same, showing the same spectral lines and making the same chemical reactions with the same amounts of energy.#footnote[Although the atoms of an element are all alike in essential structure, they can take in energy, as we shall see, and change to an "excited state." However, unlike a solar system which would keep any change imposed on it, an excited atom snaps back to exactly the same original form when it is left alone.] The atom may be a planetary system, but it is a planetary system that comes in myriad identical copies.

The identity of the atoms, and the stability of their internal motions, makes no sense on the basis of Newton's laws of mechanics. This repetitive quality requires a new explanation, a fundamental change in the theory. Here a wonderful thing happens. The ideas we introduced to make sense of photons and matter waves also supply a clear and powerful explanation of atomic stability and atomic sameness. To take account of the wave behavior of matter, we must modify Newton's mechanics, making it into the newer quantum mechanics. Then we find a way to understand all that we have yet seen of the structure of matter. The combined view of wave and particle behavior covers all we know about nature.

== The Experiments of Franck and Hertz; Atomic Energy Levels

For a planetary system, according to Newtonian mechanics, motions at all total energies are possible. For an atom, on the other hand, we suspect that only a limited set of motions can take place. This limitation is suggested by the repetitious behavior and by the stability of atoms. The identity of the members of an atomic species suggests the same thing.

If only certain distinct patterns of motion are possible, we would expect that an atomic system can take on only the separate total energies corresponding to those motions. Then there should be gaps between the possible energies; and in that case the internal energy of an atom can be changed only by certain definite amounts of energy transferred from the outside.

Are there really gaps between the possible energies that an atom may have? A direct test of this idea is important. It can be made by trying to change the energy of atoms directly by bombarding them with electrons. Can an atom that is hit by an electron take in some energy and keep it as a gain of internal energy? And if so, can it retain _any_ gain from small to large, or is it limited to a selection of sharply defined amounts? In Germany in 1914 such a test was made. James Franck and Gustav Hertz performed an electron-bombardment experiment for which they later received the Nobel Prize. This experiment—and the many similar ones that stem from it—are a key to the problems of atomic stability and structure. Here we shall describe an experiment somewhat different from the original Franck and Hertz experiments which gets the same information by closely related means. We choose this particular experiment because it is easier to interpret though harder to carry out.

Like Franck and Hertz we shall use electrons to bombard the atoms. We can do this by using an electron gun like the ones we described in Chapter 26. The electron gun gives kinetic energy to the electrons boiled out of the filament. If the accelerating voltage in the gun is $V_A$, the electrons leave the gun with kinetic energy of one electronic charge times $V_A$.

When the electrons leave the gun they pass into a chamber containing a gas. They enter/* p.640 */ this chamber through a small hole, and the electron gun operates in a good vacuum because we continually and rapidly pump away any gas that escapes from the chamber into the gun (Fig. 34-1). The chamber containing the gas is made of a conducting material so that it is all at one potential and there is no electric field inside it which could change the energy of the electrons. Consequently, any change in the electrons' energy arises because of their interaction with the gas atoms.

// FIG 34-1: 线条装置图（电子枪经小孔向中间的 gas 室发射电子，两个 to high speed vacuum pump，绝缘体 insulator、导体 conductor、加速电压 V_A，右侧 electron energy measurement made here 测量口，标注 electron after collisions in gas），印刷页 p.640 右栏上部；原书图题全文：34-1 The general idea of an experiment to measure the changes in the energy of electrons when they collide with gas atoms. The electrons pass through a sample of gas (mercury vapor) in the middle chamber. Electrons leave the gun with energy given by the accelerating voltage. Their energy remaining after collisions is measured in the right-hand chamber. Note that the opening into the energy-measuring region is not in the direct line of the original beam of electrons. This is to insure catching only those electrons that have been deflected by collisions.
// 图来源：CeTZ 重绘
#fig("34-1", fig-34-1())[The general idea of an experiment to measure the changes in the energy of electrons when they collide with gas atoms. The electrons pass through a sample of gas (mercury vapor) in the middle chamber. Electrons leave the gun with energy given by the accelerating voltage. Their energy remaining after collisions is measured in the right-hand chamber. Note that the opening into the energy-measuring region is not in the direct line of the original beam of electrons. This is to insure catching only those electrons that have been deflected by collisions.]
Now to investigate what happens to the electrons when they collide with the gas atoms, we allow some of the electrons to come out of the gas chamber through another small hole leading out on a slant into a second evacuated space. There we measure the energy of the electrons which have passed through the gas. We can make this measurement with any one of a number of devices. For example, we can use a magnetic mass spectrograph like that described in Chapter 30. Then, since we know the mass of the electron, the curvature of the electron path in the magnetic field allows us to determine the energy. Alternatively, we can determine the electron's energy by making the electron move against a retarding potential difference and measuring what potential difference just prevents the electrons from reaching the collector. We could even use time-of-flight measurements in the detecting chamber to find electron speed and therefore kinetic energy. The practical details of these measurements turn out to be difficult and complicated, but despite the complications we emerge with the knowledge we want of the energy of electrons after interaction with the gas atoms.

What kind of information do we get from this apparatus? Let us take a specific example. What happens when we have mercury vapor in the gas chamber? As long as the accelerating potential in the electron gun is only a few volts, we find that the electrons entering our detector after colliding with the gas atoms have almost exactly the same energy that is imparted to them by the gun. The collisions with gas atoms at this low energy are elastic. (In such collisions the massive atoms take a negligible share of kinetic energy.) However, when the accelerating potential in the gun passes 5 volts, so that the electrons bombard the atoms with 5 electron volts or more kinetic energy, a dramatic change occurs. The electrons entering the detector no longer have the energy with which they left the gun. Instead the electrons entering the detector have practically no kinetic energy. Now we increase the gun potential further so that the kinetic energy of the bombarding electrons is greater. We find that the energy of electrons reaching the detector is also greater. When we raise $V_A$ from 5 volts to 6 volts, the kinetic energy measured in the detector rises from a small fraction of an electron volt to one electron volt more than that. Careful measurements in which we determine the gun voltage accurately and the kinetic energy in the detector accurately show that in their collisions with the atoms the electrons are losing almost exactly 4.9 electron volts. This loss only sets in when the bombarding electrons have 4.9 electron volts of kinetic energy, and the amount of the/* p.641 */ loss stays the same while we increase the bombarding energy through the next couple of electron volts. The mercury atom cannot accept anything less than 4.9 electron volts of energy, and even when it is offered somewhat more energy it still accepts exactly this amount. However, 4.9 electron volts is not the only amount of energy the atom can take in. If the bombarding energy is 6.7 electron volts or more, the electrons can lose either 4.9 electron volts or 6.7 electron volts. On increasing the bombarding energy still further, we find other thresholds at which greater losses can occur and beyond which any of several different amounts of energy can be robbed from the electrons. This is the essential property Franck and Hertz looked for: atoms can change their internal energy, but the changes are restricted to sharply defined steps. The smallest amount of energy which can be accepted by an atom is called its first _excitation energy_. For mercury the excitation energy is 4.9 electron volts. For helium, which has the highest excitation energy, the value is 19.8 electron volts. The lowest excitation energy of all the atoms goes to cesium, which will accept a bundle of 1.4 electron volts. Other atoms will also accept certain definite bundles of energy, and these bundles are characteristic of the kind of atom.

The experiment we have described is an idealization; the results we have quoted were collected in a number of similar experiments, all of which agree. Thus the Franck-Hertz experiment and its later modifications have shown us that atoms can accept only parcels of energy. The internal energy content of an atom cannot be continuously changed. It changes only in steps. The successive internal energies which an atom can take on are called its _energy levels_. Often they are diagrammed as we show them in Fig. 34-2.

// FIG 34-2: 坐标图/能级图（两幅：(a) mercury 汞原子能级，纵轴 Energy above ground state in ev，水平刻度 0、4.86、6.67、8.84、10.4 与 ionization 顶部阴影；(b) cesium 铯原子能级，刻度 0、1.38、2.3、3.87 与 ionization 顶部阴影），印刷页 p.641 右栏上部；原书图题全文：34-2 (a) Some of the energy levels of the mercury atom. In this diagram the normal "ground state" is taken as the zero of the energy scale; and we have plotted a few of the amounts of energy that the atom will accept. (b) A similar diagram for the cesium atom.
// 图来源：CeTZ 重绘
#fig("34-2", fig-34-2())[(a) Some of the energy levels of the mercury atom. In this diagram the normal "ground state" is taken as the zero of the energy scale; and we have plotted a few of the amounts of energy that the atom will accept. (b) A similar diagram for the cesium atom.]
The ground state is the state in which we normally find the atom before any excitation energy has been fed into it. Above it lie the various excited states, separated by gaps. These excited states are formed when enough energy is supplied by the impinging electrons. Finally, when an atom is hit by an electron of sufficient energy, the atom is in fact disrupted. An electron is ejected from the atom and a positive ion left behind. Since the energy of the ejected electron can take on any value, the atom can accept any parcel of energy larger than the ionization energy. For mercury, as we have indicated in Fig. 34-2, the ionization energy turns out to be 10.4 electron volts.

The atoms of many elements have been studied by electron collision. From these experiments, we find that every kind of atom has its own set of energy levels and its own ionization energy. They identify the atom much as its chemical reactions or its optical spectra identify it.

== Dissecting Atomic Spectra: Excitation and Emission

A completely different means of measurement fully confirms the existence of energy levels. While we are bombarding a gas with electrons, we observe the light emitted by the gas. At low bombarding energies, we see no appreciable/* p.642 */ light emitted by the gas. But when we pass the first excitation energy, light suddenly appears. Examining the light with a spectroscope, we see a sharp line indicating light of a definite wavelength and frequency, photons of a single energy.

With mercury, for example, when the energy of the bombarding electrons passes 4.9 electron volts, a spectroscope with which we are observing the gas will suddenly show the presence of ultraviolet light having a wavelength of 2537 angstroms. This strong spectral line is one of the lines by which the mercury spectrum is recognized. But this single-line mercury spectrum is most unusual. From a discharge tube filled with mercury vapor we usually see many characteristic mercury spectral lines, many lines of definite wavelength which identify the element mercury. We have produced only one part of the normal mercury spectrum.

The experiments we described in the last section tell us that we have succeeded in feeding energy bundles of 4.9 electron volts to some of the mercury atoms in the gas. Only when such energy bundles have been transferred do we see any light from the mercury. Apparently the excitation energy which we feed in from the kinetic energy of the electrons is radiated as photons by the individual atoms as they return to the ground state. (Remember that the ground state is the lowest energy state, the state in which the mercury atom is normally found before the 4.9 electron volts of energy are transferred to it by a colliding electron.) If all the energy taken in by an individual atom is radiated in one lump, the photons should have 4.9 electron volts energy, and the wavelength of the corresponding light should be#footnote[This expression is derived in the box in Section 33-6.]

$ lambda = (12","400 "ev-A") / E = (12","400 "ev-A") / (4.9 "ev") = 2530 "A". $

If a mercury atom could radiate its extra energy in more than one photon, light of longer wavelengths would be visible. The experiment with the spectroscope therefore shows that the atoms not only take a definite amount of energy from the electrons but that they can only radiate exactly this amount in returning to the ground state. Both in accepting energy from electron bombardment and in emitting energy as light, the atoms change in one jump between two energy states a little less than 4.9 electron volts apart (Fig. 34-3). This is a magnificent confirmation of the idea that atoms can make only definite shifts of internal energy.

Let us continue to experiment with the spectroscope, increasing the energy with which the electrons bombard the mercury atoms and observing the light they emit. As we increase the bombarding energy, the rest of the familiar lines of the mercury spectrum appear. They enter in groups as the bombarding energy rises successively above the thresholds for excitation of higher and higher energy states. This procedure therefore allows us to dissect the mercury spectrum and to see how it arises.

Before an atom is hit by an electron, the atom is in its lowest internal energy state, the ground state. When an atom is hit by an electron of less than the energy difference between the ground state and its first excitation state, nothing happens. A higher-energy electron, however, may transfer energy into the atom. If there is only sufficient energy to reach the first excited atomic state, just the first excitation energy will be taken from an electron, and the atom will then radiate a photon which helps to make the 2537-angstrom line which we first saw. Many atoms contribute photons, and each photon has the same energy because each of the individual atoms falls from the first excitation state back to the ground state. When the electrons can supply still more energy, individual atoms can be excited to still higher internal energy states. Then as an atom returns to the ground state, it can radiate a photon of greater energy, or possibly several photons with energies equal to the energy differences between the several internal energy states at which the atom can exist.

In radiating photons—as in every other process that we know—energy is conserved. The energy of the emitted photon, $h nu$, is equal to the difference between the initial internal energy and the final internal energy of the atom as it jumps from one state to another:

$ E_"photon" = h nu = E_"initial" - E_"final". $

Each spectral line consists of the radiation from many atoms, all jumping between the same in/* p.643 */ternal energy states independently of each other. Figure 34-4, in the box, shows the analysis of the mercury spectrum and its connection with the energy levels of the mercury atom. The vertical lines on the energy-level diagrams show the energies of the photons that can be emitted. For each photon emitted, some single atom must jump from a higher state down to a lower state, and the photon carries off the energy given up.

// FIG 34-3: 线条示意图（三幅 before/after 对比图 (a) 弹性碰撞、(b) 非弹性碰撞使原子激发到第二能级、(c) 原子由激发态返回基态发射光子；图中"load"表示电子动能，原子与能级画成矩形"bill-boards"），印刷页 p.643 上半跨栏；原书图题全文：34-3 The changes of energy when an atom is bombarded by electrons. (a) An elastic collision between a bombarding electron and an atom. The arrow shows the path of the incoming electron. The "load" above the electron represents its kinetic energy. The atom and its energy levels are represented by the rectangular "bill-boards." In this case the electron does not have enough energy to raise the atom to the next higher energy level so it scatters off elastically, keeping its kinetic energy. (b) Here the electron has more energy. The atom absorbs just the right amount of energy to reach its second level, and the electron goes on with only the surplus kinetic energy. The collision is inelastic. (c) The atom is at its second energy level, an "excited state." In returning to the ground state, the atom emits a photon with energy equal to the difference in energy between the two states.
// 图来源：CeTZ 重绘
#fig("34-3", fig-34-3())[The changes of energy when an atom is bombarded by electrons. (a) An elastic collision between a bombarding electron and an atom. The arrow shows the path of the incoming electron. The "load" above the electron represents its kinetic energy. The atom and its energy levels are represented by the rectangular "bill-boards." In this case the electron does not have enough energy to raise the atom to the next higher energy level so it scatters off elastically, keeping its kinetic energy. (b) Here the electron has more energy. The atom absorbs just the right amount of energy to reach its second level, and the electron goes on with only the surplus kinetic energy. The collision is inelastic. (c) The atom is at its second energy level, an "excited state." In returning to the ground state, the atom emits a photon with energy equal to the difference in energy between the two states.]
Notice that the longer wavelength lines of mercury correspond to jumps between states both of which are above the ground state. Their energy differences are smaller, so the photons emitted have lower frequency and longer wavelength. To make such long wavelength lines, however, some of the mercury atoms must first be sent into the higher energy states. To get them there takes more than 5 electron volts. Thus we can explain what

// p.644 — 整页栏目框（box）
#sidebar[
  #block(sticky: true)[#align(center)[#smallcaps[The Dissection of the Spectrum of Mercury]]]

  // FIG 34-4: 照片与能级图组合（四组 (a) 7.0 ev、(b) 8.4 ev、(c) 8.9 ev、(d) 9.9/10.4 ev 的水银蒸气受电子轰击光谱照片，右侧配 ev above ground state 能级图，标 6.67、4.86、7.8±0.1、8.8 与 2537A 跃迁），印刷页 p.644 整页栏目框；原书图题全文：34-4 The photographs show the spectral lines that appear when mercury vapor is bombarded with electrons. In each case the bombarding electrons have a definite energy which is recorded at the side of the photograph. (Photos from: John A. Eldridge, "The Spectrum of Mercury Below Ionization," Physical Review, Vol. 23, Series 2, 1924.)
  // 图来源：扫描裁剪 p.644
  #fig("34-4", image("/books/pssc-physics-2e/figures/fig34-4.png", height: 19cm))[The photographs show the spectral lines that appear when mercury vapor is bombarded with electrons. In each case the bombarding electrons have a definite energy which is recorded at the side of the photograph. (Photos from: John A. Eldridge, "The Spectrum of Mercury Below Ionization," _Physical Review_, Vol. 23, Series 2, 1924.)]
  (a) With electrons of any energy above 4.9 ev, the strong ultraviolet line of wavelength 2537 angstroms is emitted. This corresponds, as shown at the right, to an energy change in the atom from the first excited state to the ground state. By the time the energy is 7 ev, there is also an energy change from 6.67 ev to the ground state, giving a line of wavelength 1849 angstroms. The wavelength of this light, however, is too short to affect the photographic plate. Here this transition is shown by a dotted arrow. In the subsequent figures that arrow is omitted.

  (b) At 8.4 ev three new lines of longer wavelength show up in the region photographed. The photons of this light have energy given by the transitions from the levels around 7.8 ev to the levels around 4.9 ev.

  (c) With bombarding energy raised to 8.9 ev, two more lines of intermediate wavelength appear. The photons have energies given by the transitions from the levels around 8.8 ev to the levels around 4.9 ev.

  (d) As the electron-accelerating voltage is further increased, more and more lines appear. At 10.4 ev the atom is ionized and the complete spectrum is produced. In this case the classifications above and below the photo help to sort out the various sets of lines.
]

/* p.645 */otherwise would seem strange: the longer wavelength lines of mercury consist of photons of lower energy than 5 electron volts. Yet more electron energy is needed to produce them than to produce the strong line at 2537 angstroms. The reason is clear: spectral lines are formed by the transitions of atoms between particular internal energy states. And none of the initial states required for these long wavelength transitions can be reached from the mercury ground state without energy transfers well above 5 electron volts.

So far in our discussion we have assumed that the mercury atoms are normally found in the lowest energy level, or ground state. This is true at room temperature. As temperature increases, however, the collisions among mercury atoms become more violent. At sufficiently high temperature, some atomic collisions can be inelastic just as electron collisions can. They leave one or both of the colliding atoms in an excited state. So as the temperature rises, more and more atoms are moved into excited states. When enough atoms are in excited states, the gas glows. The light is emitted as the atoms rapidly return to the ground state, sometimes stepping from energy level to energy level, emitting photons as they go, sometimes jumping from a high level to a low one emitting a high-frequency photon.

High temperatures, electron collisions, and every other way of producing emission of light from gas atoms are all means of promoting atoms to excited states. The atoms then emit the photons whose energies correspond to the energy differences between the atomic energy levels. These emitted photons make up the atom's spectrum. A given kind of atom can emit only the lines which have the characteristic frequencies:

$ nu = (E_"initial" - E_"final") / h $

determined by the differences between its energy levels.

Of course, different ways of putting energy into the gas can result in different proportions of atoms in the various excited states. As we shall see in the next section, photons from light of a single wavelength can excite atoms to a single high energy state; and only a few other states may be reached as the atoms radiate their way back to the ground state. The carefully adjusted electron beam of 5 electron volts excites only the first excitation state of mercury. High temperatures act differently. The collisions of the randomly moving atoms raise the internal energies of a few atoms to high energy levels, but there are more atoms in lower states. Thus the brightness of lines can vary, but an individual line of an atom always has the same frequency whenever it is present.

== Absorption Spectra

Emission spectra—the bright lines we see in the spectra of excited atoms—are not the only spectra which reveal the internal energy states of the atoms. We get similar information about those states when we send white light through a gas and then analyze it with a spectroscope. The white light is a mixture of all frequencies; it contains photons of all energies. Most of these photons pass through the gas and show up in the spectrum on the spectrographic plate. They are not absorbed, because the energy of the photon cannot be taken up by the atom as it makes a transition from one internal energy level to another. But some of the photons are taken up. Their absence is shown by narrow gaps in the spectrum of the light which passes through the gas. Each missing photon has been absorbed by an atom, causing a transition from one internal energy level to another. These gaps in the spectrum then tell us about the internal energy states (Fig. 34-5).

Here the same interpretation and the same rule of energy conservation apply; only the

// FIG 34-5: 照片（钠的吸收光谱短波长区，深色连续背景上以亮线显示被吸收的波长，上方标波长刻度），印刷页 p.645 右栏下部；原书图题全文：34-5 The short wavelength region of the absorption spectrum of sodium. Since this is a reproduction of a photographic negative, the wavelengths absorbed appear as light lines on a continuous dark background. (From: H. Kuhn, "Über Spektren von unecht gebundenen Molekülen (Polarisationsmolekülen) K₂, Na₂, Cs₂, und Verbreiterung von Absorptionslinien," Zeitschrift für Physik, Vol. 76, 1932.)
// 图来源：扫描裁剪 p.645
#fig("34-5", image("/books/pssc-physics-2e/figures/fig34-5.png", width: 100%))[The short wavelength region of the absorption spectrum of sodium. Since this is a reproduction of a photographic negative, the wavelengths absorbed appear as light lines on a continuous dark background. (From: H. Kuhn, "Über Spektren von unecht gebundenen Molekülen (Polarisationsmolekülen) K₂, Na₂, Cs₂, und Verbreiterung von Absorptionslinien," _Zeitschrift für Physik_, Vol. 76, 1932.)]
/* p.646 */ order of the process is different (Fig. 34-6). In this case the initial state of the atom is the lower internal energy state; the final state is the higher, because it must have the full energy of the original atom plus that of the absorbed light photon:

$ E_"final" = E_"initial" + E_"photon" = E_"initial" + h nu $

In this way one can see, for example, why mercury vapor at room temperature is transparent to visible light. No photon in visible light has enough energy to promote the mercury atom from the ground state to its first excited state. The right photons come only in ultraviolet light of 2537 angstroms wavelength. As we should expect, that particular light is very strongly absorbed. The same argument applies to the other common colorless gases—oxygen, nitrogen, helium, and the rest. They can absorb light only in the ultraviolet. And there we find a series of absorption lines.

Once the frequency of the light is sufficiently high, in the deep ultraviolet or beyond, a photon can take an electron completely out of an atom. The atom is ionized, and any surplus energy is carried away by the electron as kinetic energy. This _is_ the photoelectric effect. There is no limitation on the amount of kinetic energy the electron can be given. So there are no restrictions on the frequency of the light that ejects electrons, provided it exceeds a certain minimum "threshold" value. The observed threshold of the photoelectric effect in atoms is just the minimum frequency required to break an electron loose from the atom. The evidence of spectra in this matter agrees perfectly with the evidence obtained by observing the photoelectrons.

All light, all electromagnetic radiation can excite atoms, or be emitted by them in jumps or transitions between energy levels. Consider one example far outside the range of visible light. Although we are apt to think of radio waves interacting with antennas rather than with atoms, the study of atomic spectra at radio and microwave frequencies is a modern and powerful tool for physicist and chemist. Because radio waves are long, their photons carry little energy, so they arise from levels which lie very close together in energy. All the alkali metals, lithium, potassium, rubidium, and cesium, have pairs of close-lying energy levels. The photons from transitions between these pairs of energy states are in the radio-frequency part of the spectrum. In particular, the ground state of the element cesium is really a pair of energy levels separated by about $4.14 times 10^(-5)$ electron volt. Precisely, the radiation from this transition between energy levels has a frequency of

$ nu = 9.19263177 times 10^9 "cycles per second". $

This frequency is now used as a standard of frequency and time. Clocks working directly with it are commercially available.

The spectrum has become the best clue to the energy levels of any radiating atom. But realizing this and establishing the energy levels from these clues required great ingenuity. Once the spectral wavelengths are known, they must be converted to frequencies, and the frequencies examined and fitted together to find the energy levels themselves. Each spectral line gives a difference of two energy levels, and a few levels can give quite a complicated collection of lines. So the job is not easy. To disentangle the levels, absorption spectra help. So does excitation by photon absorption, and other special forms of excitation. Following up all these clues, the spectroscopist finally presents his results in the form of a table or diagram of energy levels belonging to the atom he is studying. As the result of his labor, many internal energy states have been precisely established for practically all kinds of atoms.

== The Energy Levels of Hydrogen

The energy levels of atomic hydrogen and some of the spectral lines with which each one is associated are displayed in Fig. 34-7. It is the fruit of the work of a generation or two of spectroscopists; in it we see displayed the level structure of the simplest of atoms.

What is remarkable is that these many energy levels, which gave rise to still more numerous spectral lines, all can be represented by a very simple formula

$ E_n = E_I - E_I / n^2, $

// p.647 — 整页图 34-6
// FIG 34-6: 线条示意图（四幅 before/after 对比图 (a) 光子能量不足以激发、(b) 光子能量正好激发到第一激发态、(c) 光子能量超过激发能但不足以到其它激发态而被再发射、(d) 光子能量足以使原子电离；"load" 示意光子能量），印刷页 p.647 整页；原书图题全文：34-6 The change in energy when an atom is bombarded by light photons of various energies. The "load" sketched above the photon represents its energy. (a) The atom is in the ground state, and the photon has too little energy to change the atom to the next excited state. The photon simply passes through or scatters off elastically. (b) The photon is one that has exactly the right energy to raise the atom to its first excited state. The atom absorbs the photon, taking on all the energy of the photon. (c) The photon is one that has more than enough energy to excite the atom but not enough to reach another excited state. This photon, too, must scatter elastically, for if it were absorbed the atom could not both conserve energy and be in an allowed energy level. The only alternative is the reemission of the photon. (d) In this case the photon is one with enough energy to ionize the atom. It raises the atom to a region filled with positive energy levels. This is another way of saying that the atom is broken up and the electron carries away the energy above the ionization threshold as kinetic energy. (Note that an atom which is already excited can be ionized by a photon of lower energy which would simply have been scattered elastically from an atom in its ground state.)
// 图来源：CeTZ 重绘
#fig("34-6", fig-34-6())[The change in energy when an atom is bombarded by light photons of various energies. The "load" sketched above the photon represents its energy. (a) The atom is in the ground state, and the photon has too little energy to change the atom to the next excited state. The photon simply passes through or scatters off elastically. (b) The photon is one that has exactly the right energy to raise the atom to its first excited state. The atom absorbs the photon, taking on all the energy of the photon. (c) The photon is one that has more than enough energy to excite the atom but not enough to reach another excited state. This photon, too, must scatter elastically, for if it were absorbed the atom could not both conserve energy and be in an allowed energy level. The only alternative is the reemission of the photon. (d) In this case the photon is one with enough energy to ionize the atom. It raises the atom to a region filled with positive energy levels. This is another way of saying that the atom is broken up and the electron carries away the energy above the ionization threshold as kinetic energy. (Note that an atom which is already excited can be ionized by a photon of lower energy which would simply have been scattered elastically from an atom in its ground state.)]
// p.648 左栏：图 34-7a/b/c
// FIG 34-7a: 坐标/能级图（氢原子能级图，纵轴 Energy above ground state in ev 与 Energy below ionized state in ev，标 ionization、13.6、Lyman series 向下箭头、Balmer series Hα Hβ Hγ Hδ 跃迁箭头），印刷页 p.648 左栏上部；原书图题全文：34-7a The energy level diagram of the simplest atom, hydrogen. The arrows show the energy changes for two of the sets of spectral lines characteristic of hydrogen. The jumps marked Hα, Hβ, etc., are called the Balmer series. The lines of the Lyman series in the ultraviolet are also shown. This diagram is considerably simplified, because the scale does not permit drawing the "fine structure."
// 图来源：CeTZ 重绘
#fig("34-7a", fig-34-7a())[The energy level diagram of the simplest atom, hydrogen. The arrows show the energy changes for two of the sets of spectral lines characteristic of hydrogen. The jumps marked $H_alpha$, $H_beta$, etc., are called the Balmer series. The lines of the Lyman series in the ultraviolet are also shown. This diagram is considerably simplified, because the scale does not permit drawing the "fine structure."]
// FIG 34-7b: 照片（辉光氢气产生的巴尔末系前十几条谱线），印刷页 p.648 左栏中部；原书图题全文：34-7b A photograph of the first dozen lines in the Balmer series produced by glowing hydrogen gas.
// 图来源：扫描裁剪 p.648
#fig("34-7b", image("/books/pssc-physics-2e/figures/fig34-7b.png", width: 100%))[A photograph of the first dozen lines in the Balmer series produced by glowing hydrogen gas.]
// FIG 34-7c: 照片（巴尔末系从 n = 6 到 n = 20 以上的谱线照片），印刷页 p.648 左栏下部；原书图题全文：34-7c A photograph of the Balmer series, from n = 6 as high as n = 20 or more. Their positions fit the predicted values to within one part in ten thousand or even better. (Photos from: G. Herzberg, "Über die Spektren des Wasserstoffs," Annalen der Physik, Vol. 84, 1927.)
// 图来源：扫描裁剪 p.648
#fig("34-7c", image("/books/pssc-physics-2e/figures/fig34-7c.png", width: 100%))[A photograph of the Balmer series, from $n = 6$ as high as $n = 20$ or more. Their positions fit the predicted values to within one part in ten thousand or even better. (Photos from: G. Herzberg, "Über die Spektren des Wasserstoffs," _Annalen der Physik_, Vol. 84, 1927.)]
/* p.648 */where $E_I$ is the ionization energy of 13.6 electron volts, and $n$ is any positive whole number. When $n = 1$, this formula gives $E_1 = 0$, setting our zero of energy at the ground state. When $n = 2$, we get

$ E_2 = 13.6 "ev" - (13.6 "ev") / (2)^2 = 10.2 "ev", $

which is the energy of the first excited state. For other values of $n$ we get the other observed energy states. Scores of levels have been identified at their predicted positions. The formula works wonderfully well, fitting experiments to one part in ten thousand or better.

In all these energy states, the electron and proton are bound together. They cannot get infinitely far apart. For higher values of $n$, however, the energy states approach the ionization energy, and as $n$ becomes infinitely large we reach the energy at which the electron can just escape from the proton.

At still higher energies the electron and proton are no longer bound together. The electron is just moving past the proton. At these energies, even when the electron gets infinitely far from the proton, there will be kinetic energy left over. On the energy-level diagram you will notice the essential difference between these energy states in which the electron moves freely away with any energy and the bound states (beneath the ionization energy). There are free states at all energies above ionization, while there are gaps between the individual bound energy states.

In Chapter 32, we saw that the atom resembled a planetary system. In particular, on the Rutherford model the hydrogen atom consists of a proton sun with a single electron planet. The Coulomb force between them goes with the inverse square of their separation, just like the force between the sun and a planet, and the force between the earth and a satellite. In Section 24-5 we studied the binding and the escape of satellites in just these systems. There we found that it was natural to choose the zero of energy when the sun and planet, the earth and satellite, or the proton and electron are standing still infinitely far apart. That energy marks the border between bound states and free states. For the atom it is the ionization energy.

When we raise the zero of the energy scale/* p.649 */ by 13.6 ev, the formula for the energy states of hydrogen becomes even simpler. It is

$ E_n = (-13.6 "electron volts") / n^2 $

Now $E_1 = -13.6$ ev, which tells us directly that the ground state is 13.6 ev lower than the ionized state. The atom is bound together by 13.6 electron volts. The equality

$ E_2 = (-13.6 "ev") / (2)^2 = -3.4 "ev" $

says the first excited state is only 3.4 electron volts below ionization level; and so on. On the right-hand edge of Fig. 34-7 we have added an energy scale with its zero at the ionized state. You can compare these answers with the energy levels measured against that scale.

Originally the simple formula for the energy states was obtained from the measurements of spectral lines. The spectroscopists Balmer and Rydberg developed it in fitting the spectra into a neat pattern, and what we now call the energy levels were called the term values in their purely spectroscopic analysis. Then in 1913 Niels Bohr showed the connection between the planetary model and the formula $E_n = (-13.6 "ev")/n^2$. He was actually able to derive the value 13.6 from the fundamental constants of nature: the Coulomb constant $k$, Planck's constant $h$, and the mass $m$ of the electron. We may take Bohr's success as marking the beginning of our present theory of the structure of matter.#footnote[Bohr justified his derivation by appealing to a general principle which we now name his Correspondence Principle. Suppose we have a successful theory—a theory developed to deal with the known facts in some region of knowledge. As new knowledge is gained, the theory may show difficulties; it may fail to fit all the new facts. Then a new theory has to be developed to replace the old. But, the new theory has no hope of success unless it agrees with the old theory in all matters where the old theory itself agreed with the facts. In other words, new theory must make the same predictions, in the same form, as old theory in the region where the old was adequate. In this way the structure and content of old theory can provide an essential check on new theory and may even go further and show the direction in which unknown new theory must develop.

Bohr's first use of this Correspondence Principle was in justifying his derivation of the constant for hydrogen energy levels. He imagined the atom excited until it is almost ionized so that the electron moves around the proton in a huge orbit of man-sized dimensions, a meter or so across ($n = 10,000$ or so). An orbit like that is the size of a radio antenna or a synchrotron, and we know that in such cases the frequency radiated is the frequency of the motion (up and down the antenna, or around the racetrack). Therefore, the frequency of photons emitted in a hydrogen atom's quantum jumps between levels near ionization must be the same as the frequency of the orbital motion. Equating the photon frequency and the orbital frequency tells us the combination of $k$, $h$, and $m$ which must appear in the expression for these energy states and for all other energy states of the hydrogen atom. In this way, Bohr derived his result by relying on an overall principle of fitting together new theory and old. Here, however, we shall derive the result from other considerations in Section 34-6.]

Despite their similarities, the description of a hydrogen atom must be different from that of a planet moving around the sun. The description must account for the stability of the ground state, for the existence of special excited states, and for the identity of all the individual hydrogen atoms in the universe. An atom can remain for any length of time only in one or another of its separate energy levels. If the atom is in any energy level above the ground state, it will not stay there forever. Sooner or later it will radiate; it will lose energy, not until the electron coincides with the proton, but only until it reaches the ground state. In the next sections we shall see how the properties of the de Broglie waves which describe the electron moving in the electrostatic field of its proton allow us to calculate the values of the internal energy states of hydrogen.

== The Origin of Energy Levels

How can we understand the presence of definite internal energy levels and the simple numerical relations they sometimes have? We hope to do this by using the ideas of the last chapter. In it we learned of matter waves, waves whose intensity at any place indicates the probability of finding a particle there. How does that idea explain separate, well-defined energy levels?

The matter wave for a particular energy level must stay the same for a very long time. We know from the Franck-Hertz experiments and from the definite line spectra of elements that there are definite separate energy states in atoms. We should not find that behavior if the matter wave for a particular energy level wobbled around and did not remain the same for a long time. Also, there must be a different matter/* p.650 */ wave corresponding to each separate energy level, because the energy levels are different. We must therefore look for several distinct wave patterns, each one different from the others and each unchanging. The only waves which show the same patterns all the time and do not travel away are standing waves. These are the stationary waves that you find on vibrating strings or in tubs of water. They do not move about. Instead, they stay in place and keep their shape while the displacements periodically grow and collapse without moving along. Look at Fig. 34-8, for example, at the second picture from the left, at the two ends of the tube and in the middle there are nodes—points which do not move. In between each pair of nodes are regions of maximum displacement. These regions always stay at the same place along the tube, but as _time_ goes on the displacement ranges from maximum in one direction through zero to maximum in the other direction. Everywhere, the displacement oscillates back and forth in the same way, but nothing appears to move along the tube.

There is no substitute for making standing waves yourself. Tie a rubber tube between two firm supports. Wiggle the tube up and down with your hand near one support. By choosing the right frequency for the motion of your hand, you can set up a standing wave pattern in which the tube oscillates up and down but the pattern does not travel along. It may be a pattern with one loop between the end supports, or two loops, three loops, four loops, and so on (Fig. 34-8). Now stop moving your hand and watch the motion. Except for friction losses, the motion persists with the tube oscillating in the same fixed pattern. The standing wave stays in place and continues unchanging. That is the kind of wave motion we are going to picture for a stable state of an atom.

Notice that these standing waves are naturally determined. With the ends held fixed, only the patterns with a whole number of loops (and corresponding definite frequencies) will stand on the tube. If you try to drive the tube with any other frequency, you will find that the motion of your hand undoes some of the tube's existing motion rather than being in step and increasing the motion. So, unless you use the right frequency, your efforts produce very little effect. You fail to build up a standing wave that can stay on the tube. The set of distinct standing waves with whole numbers of loops is the only set of unchanging wave patterns.

Although standing waves just oscillate up and down, we can view them as the superposition of two equal traveling wave trains moving in opposite directions. If you draw two wave patterns, move them across each other, and add their displacements to find the resultant, you will find that they make a standing wave. Also, you will find that the loops of the standing wave are just $1/2 lambda$ long, where $lambda$ is the wavelength of either wave train. We did something like this in Section 15-3.

If it is hard to see that standing waves are thus made by two separate equal wave trains traveling in opposite directions across each other, you should try it experimentally with real waves. Get a long rope and have two people hold it. Then let each of them send out a train of, say, a dozen wavelengths along the rope. Watch what happens when the two wave trains pass across each other.

On this view the standing waves between two supports are just like standing waves you have already seen in front of a reflecting wall in a ripple tank. There, you can drive the wave toward the wall with any frequency; and the reflected waves returning from the wall combine with your forward waves to make standing waves. However, for a given position of driver and wall you must choose the "right" frequency or you will find you have to give the driver a large motion to get a big effect. With the right frequency, a very small motion of the driver builds up a large effect.

As you can see from Fig. 34-8, we can make good standing waves on a rubber tube by tying one end to a rigid support and wiggling the other end very slightly with the "right" frequency. Then, the reflection by the support at the other end supplies the opposite wave train which combines with the forward one to make standing waves. When such a standing wave is established, we may imagine that two rigid reflecting walls are suddenly installed at nodes in the standing wave pattern. Because we install the walls at places of no motion, they would trap a section of standing wave between them. In any such section we would see the standing/* p.651 */ wave as a pattern of oscillation instead of a moving wave pattern.

// FIG 34-8: 照片（四幅：一名学生在一根竖直橡胶管顶端左右摆动，随驱动频率增加依次形成 1、2、3、4 个波腹的驻波图案；管下端为固定端），印刷页 p.651 顶部全宽；原书图题全文：34-8 Standing waves. As one end of the tube is moved from side to side with increasing frequency, patterns with more and more loops are formed. Note, however, that there are only certain definite frequencies that will produce fixed patterns.
// 图来源：扫描裁剪 p.651
#fig("34-8", image("/books/pssc-physics-2e/figures/fig34-8.png", width: 100%))[Standing waves. As one end of the tube is moved from side to side with increasing frequency, patterns with more and more loops are formed. Note, however, that there are only certain definite frequencies that will produce fixed patterns.]
You can now see that the standing wave pattern on the tube between the rigid supports can be generated by adding two wave trains, a forward one and a returning reflected train. To trap a standing wave pattern the supports must be one half-wavelength apart, or two half-wavelengths, or three, and so on. We shall now use standing waves in discussing atom models.

We know there are matter waves. And when they are confined to a limited region of space, as they are in atoms, they must take the form of standing wave patterns. We shall see how these standing matter-wave patterns explain the observed energy levels in atoms. But to get the general idea, we shall start with an example that is simpler than any atom. We shall consider a particle traveling steadily to and fro between reflecting walls and we shall look for the standing wave pattern which fits that motion. When the particle moves at constant speed in one direction between the walls, it has constant momentum, so there is a definite de Broglie wavelength associated with its motion. When it rebounds and moves in the opposite direction, the mag/* p.652 */nitude of the momentum is the same, so that a reflected wave with the same de Broglie wavelength is also associated with the motion. We picture both these matter waves existing together in the region between the walls. The wavelength is determined by the magnitude of the particle's momentum. And if that wavelength is suitable, the two wave trains will set up a standing wave pattern between the walls.

This is where the wave nature enters in an essential way. Between fixed end walls only certain standing waves can exist, so only certain particular motions of the particle with corresponding definite magnitudes of momentum can take place. The simplest standing wave looks like the first photograph in Fig. 34-8. There the wavelength is twice the distance between the walls: $lambda = 2d$. This is the wavelength belonging to one of the possible motions of the particle. (Other patterns of several loops give shorter wavelengths and bigger momenta. Therefore this "one loop" wave gives the slowest motion a particle can have.) We can find the energy of the particle in this motion from the relation

$ E = frac(1,2) m v^2 = frac(1,2) (m v)^2 / m = frac(p^2, 2m) $

By using the de Broglie relation, $p = h/lambda$, we then find

$ E = frac(h^2, 2 m lambda^2) $

And since $lambda = 2d$, we get a definite value

$ E = frac(h^2, 8 m d^2) $

for the kinetic energy of the particle bouncing back and forth in a "box" of length $d$. This is the lowest energy at which the de Broglie standing wave can maintain itself. At lower energy the wavelength is too long and no wave associated with a particle of mass $m$ can stand in the box. Although in Newtonian mechanics the particle could move with less energy, in our wave mechanics there is no possible state of motion at lower energy. So this lowest energy is the ground state.

Now when we think back to the hydrogen atom, we can see that we are following a promising road. For just such reasons, the hydrogen atom must have a ground state—although Newtonian mechanics would allow it indefinitely lower energies. Thus an explanation of the stability of atoms is already in sight. Furthermore, there are many matter waves of higher energy that can stand in the box. There are the standing waves with 2 loops, 3 loops ... n loops, and so on. These stationary wave states, with their definite values of energy, provide a model for the excited states of the atom.

== The Wave Theory of Hydrogen Energy Levels

Now let us apply the idea of standing waves to the hydrogen atom. An atom is not a box with hard walls between which a particle bounces, but the Coulomb force between the nucleus and the electron prevents the electron from running away. This force makes the electron bounce back and forth or run around inside a small region near the nucleus. The hydrogen atom therefore sets us the problem of a standing wave in three dimensions, a wave in a region of changing Coulomb force in place of the simpler wave in the space between hard walls. This problem is like the problem of finding the standing wave patterns on water in a cup. (You can see these beautiful symmetrical patterns in the cup just by jiggling the cup. See also Fig. 34-9.) The mathematical theory of waves is fully able to handle such wave patterns, and in the same way it can handle the waves in the hydrogen atom. Here we shall take a few shortcuts; we shall try to make the result plausible, though we cannot claim a perfectly logical demonstration.

// FIG 34-9a: 照片（波纹槽中圆形环内驻波的长曝光照片，环外行波被抹去；中心与环上有标 O），印刷页 p.653 左栏上部；原书图题全文：34-9a A time exposure of standing waves in a circular ring in a ripple tank. The whole tank was vibrated, but the moving waves outside the ring are blurred out.
// 图来源：扫描裁剪 p.653
#fig("34-9a", image("/books/pssc-physics-2e/figures/fig34-9a.png", width: 100%))[A time exposure of standing waves in a circular ring in a ripple tank. The whole tank was vibrated, but the moving waves outside the ring are blurred out.]
// FIG 34-9b: 照片（中心固定的金属板上的驻波图案，即 Chladni 图形，细沙聚集在静止节线上），印刷页 p.653 右栏上部；原书图题全文：34-9b Standing wave patterns in a metal plate held rigidly at the center. Such patterns (often called Chladni's figures) are formed by fine sand sprinkled on the plate when it is set into vibration. The sand accumulates on the stationary nodal lines.
// 图来源：扫描裁剪 p.653
#fig("34-9b", image("/books/pssc-physics-2e/figures/fig34-9b.png", width: 100%))[Standing wave patterns in a metal plate held rigidly at the center. Such patterns (often called Chladni's figures) are formed by fine sand sprinkled on the plate when it is set into vibration. The sand accumulates on the stationary nodal lines.]
// FIG 34-9c: 照片（电话听筒振动膜上的驻波砂纹图案），印刷页 p.653 右栏下部；原书图题全文：34-9c Sand patterns formed by standing waves on the diaphragm of a telephone receiver. (Photos b and c from F. A. Saunders, "A Survey of Physics for College Students," Henry Holt & Co., New York, 1930.)
// 图来源：扫描裁剪 p.653
#fig("34-9c", image("/books/pssc-physics-2e/figures/fig34-9c.png", width: 100%))[Sand patterns formed by standing waves on the diaphragm of a telephone receiver. (Photos b and c from F. A. Saunders, "A Survey of Physics for College Students," Henry Holt & Co., New York, 1930.)]
To start with, we consider an electron moving in a circular orbit at distance $r$ from the center of the atom. The centripetal force needed to keep the electron moving on the circle is the electrostatic attraction $k q_1 q_2 / r^2$. Consequently,

$ frac(m v^2, r) = frac(k q_1 q_2, r^2) " " "or" " " m v^2 = frac(k q_1 q_2, r) $

This equation relates the speed $v$ to the radius $r$. Because the electron moves at a constant dis/* p.653 */tance from the nucleus and therefore at constant speed, the magnitude of its momentum around the orbit stays constant. In such an orbit, therefore, the matter wave associated with electronic motion has a well-defined de Broglie wavelength:

$ lambda = frac(h, m v) $

Of course the matter wave cannot really move around a classical orbital path, for all waves in the atom, like those in a cup, extend over some region sidewise as well as along the orbit. But we can hope to approximate the behavior of the matter wave by thinking of it as a wave around a narrow circular channel of radius $r$. In this channel a standing wave can persist only if there is a whole number of wavelengths around the circumference of the "orbit." Then the traveling waves moving in opposite directions, which make up the standing wave, come back around the orbit with a maximum on top of a maximum in the wave displacement and a minimum on top of a minimum (Fig. 34-10). If there were not a whole number of wavelengths around the orbit, on going around a number of times we would find that a minimum now lies on top of a maximum, so that no stand/* p.654 */ing wave can actually exist. There are therefore only certain orbits or channels in which the waves can stand; and, for the circular channels in particular, we must have

$ n lambda = 2 pi r. $

Because the de Broglie wavelength is determined by the momentum ($lambda = h/(m v)$), this condition gives us a second relation between the radius $r$ of the orbit and the speed of the electron:

$ frac(n h, m v) = 2 pi r. $

From the two conditions, the one for standing waves in a channel and the other which tells us how the channels fit into the box made by the Coulomb force, we can find the speeds and the corresponding radii for which standing wave patterns can exist. The algebra by which we evaluate the velocities and radii is shown on the next page. Once we know the speed and the radius, we can compute both the kinetic energy $frac(1,2) m v^2$ and the electric potential energy $-frac(k q_1 q_2, r)$.

// FIG 34-10: 线条示意图（两幅环形窄水槽中的水波，(a) 环路为波长的整数倍，波峰叠波峰、波谷叠波谷形成固定驻波；(b) 环路非整数倍波长，波峰波谷不重合而相互抵消），印刷页 p.654 左栏下部；原书图题全文：34-10 (a) A schematic diagram of water waves in a narrow circular channel producing a standing wave pattern. A wave moving around the channel comes back to its starting point so that crest meets crest and trough meets trough. This will happen when the channel is a whole number of wavelengths long. (b) The channel is not a whole number of wavelengths long. In this case, when the wave comes back to its starting point, crests and troughs do not exactly come together. The waves tend to cancel and no fixed pattern is produced.
// 图来源：CeTZ 重绘
#fig("34-10", fig-34-10())[(a) A schematic diagram of water waves in a narrow circular channel producing a standing wave pattern. A wave moving around the channel comes back to its starting point so that crest meets crest and trough meets trough. This will happen when the channel is a whole number of wavelengths long. (b) The channel is not a whole number of wavelengths long. In this case, when the wave comes back to its starting point, crests and troughs do not exactly come together. The waves tend to cancel and no fixed pattern is produced.]
This gives us the energies of the standing wave states. The result (obtained opposite) is

$ E = -frac(1,2) m (frac(2 pi k q_1 q_2, n h))^2 $

Now in order to compare these energies for the standing wave patterns with the actual energy states in hydrogen, we must put in the values of Planck's constant, the constant in Coulomb's law, and the mass of the electron:

$ h = 6.62 times 10^(-34) " joule-sec" $
$ k = 2.3 times 10^(-28) " newton (meters)"^2 "/" ("elem. ch.")^2 $
$ m = 0.911 times 10^(-30) " kg" $

Then remembering that the charges of electron and proton are each one elementary unit of charge, we get

$ E = -frac(1,2) frac((0.911 times 10^(-30))(2 pi times 2.3 times 10^(-28) times 1 times 1)^2, (6.62 times 10^(-34))^2) times frac(1, n^2) $
$ E = -frac(2.17 times 10^(-18), n^2) " joules where " n = 1, 2, 3, ... $

Since each joule is $6.25 times 10^18$ electron volts, this gives

$ E_n = frac(-13.6, n^2) " ev" $

for the energies of the standing wave states in hydrogen. This is exactly the same as the expression for the energy levels of the hydrogen atom which we had in Section 34-4. There the expression came from the experimental work of the spectroscopists. It represents the energy states of hydrogen which lead to the observed spectral lines in the light it emits and absorbs. It also agrees with the measured energy necessary to ionize the hydrogen atom; 13.6 electron volts is just the energy necessary to take a hydrogen atom from its ground state, the lowest-energy standing wave state in which $n = 1$, and bring it to zero energy which we set at the point where the hydrogen atom is just ionized. Our result for the standing wave therefore agrees/* p.655 */

// p.655 顶部整页栏目框：Computation of the Standing Wave Energies
#sidebar[
  #align(center)[#smallcaps[Computation of the Standing Wave Energies]]

  Two conditions relate the speed to the radius of the orbit on which a charged particle travels around the nucleus. Because the Coulomb force must provide the necessary deflecting force to keep the particle on the orbit, we have

  $ frac(m v^2, r) = frac(k q_1 q_2, r^2) $

  or

  $ m v^2 = frac(k q_1 q_2, r). #h(2em) (1) $

  For matter waves that can form a standing pattern

  $ n lambda = 2 pi r " " "and" " " lambda = h/(m v), $

  so

  $ frac(n h, m v) = 2 pi r. #h(2em) (2) $

  By multiplying equations (1) and (2) together, left side with left side and right side with right side, we get

  $ [m v^2][frac(n h, m v)] = [frac(k q_1 q_2, r)][2 pi r] $

  $ n h v = 2 pi k q_1 q_2. $

  This gives us the possible speeds of the orbiting particle

  $ v = frac(2 pi k q_1 q_2, n h) #h(2em) "where " n = 1, 2, 3, ... #h(2em) (3) $

  On substituting (3) into (2), we obtain the corresponding radii of the orbits:

  $ r = frac(n h, 2 pi m v) = frac(n^2 h^2, (2 pi)^2 m k q_1 q_2) #h(2em) (4) $

  where $n = 1, 2, 3, ...$

  The total internal energy is

  $ E = "kinetic energy" + "potential energy" = (frac(1,2) m v^2) + (-k q_1 q_2 / r). $

  On putting the possible values of $v$ from (3) into $frac(1,2) m v^2$ and the corresponding values of $r$ from (4) into $-frac(k q_1 q_2, r)$, we obtain for the total internal energies

  $ E = -frac(1,2) m (frac(2 pi k q_1 q_2, n h))^2 . #h(2em) (5) $
]

completely with the experimental evidence. We can check up on our theoretical result in several other ways. According to our analysis of the standing wave states, the energies should be proportional to the square of the number of elementary charges on the nucleus. Therefore, any atomic structure with a central nucleus and only one electron should give a spectrum like that of hydrogen, but with all the energies increased in proportion to the square of the nuclear charge. For example, a helium atom may lose one of its two electrons. The helium ion then consists of an electron moving around a nucleus with two positive elementary charges. This ion of helium is present where an atom of helium has been excited beyond its ionization energy. Its spectrum has been observed in the atmospheres of blue-hot stars, and in the laboratory when intense sparks are sent through helium. Figure 34-11 displays some of its spectral lines. They are exactly represented by our formula for hydrogen energy levels with a factor of 4 for the square of the nuclear charge. The/* p.656 */ observed spectrum of doubly ionized lithium is also in agreement with the wave-mechanical formula, but there the nuclear charge is 3 rather than 2 elementary charges. Consequently, the energies are all nine times those for hydrogen. Actually, hydrogen itself comes in three different forms. In addition to normal hydrogen, there are two rare heavy isotopes. The spectra of these isotopes look almost exactly like those of ordinary hydrogen, but there are minute differences. To understand them, we must look more closely at our computations for the energy levels in hydrogen. In finding the energy states, we assumed that the heavy nucleus remained at rest. But this is only approximately true. The two attracting masses, nucleus and electron, rotate about their mutual center of mass, like earth and sun. This center of mass nearly coincides with the nucleus, because it is so much heavier than its partner. But the small distance between center of mass and the nucleus implies that the energy levels depend just a little bit on the nuclear mass. The size of this effect was calculated by Bohr in his original paper in which he used an approach entirely different from the one we have discussed. For a nucleus of mass $M$ (instead of infinite mass), every energy should be multiplied by the factor

$ frac(1, (1 + frac(m, M))) $

Since the proton is about 2000 times as massive as the electron, this means that each frequency in the spectrum of ordinary hydrogen should be about one part in 2000 less than we previously predicted. (Indeed it is after making this correction that the predictions and the experimental results agree to better than a part in 10,000.) For the other isotopes we now get slightly different predictions. For example, the mass of the deuterium nucleus—the deuteron—is about double that of the proton. Consequently, the deuterium frequencies are lower than those for an atom with an infinitely heavy nucleus by only one part in 4000. The frequencies in the spectrum of deuterium should thus be slightly greater than those for ordinary hydrogen. Spectroscopy is so refined a tool that this small difference can be detected. In fact it played a role in the discovery of deuterium (Fig. 34-12).

// FIG 34-11: 照片（单次电离氦的光谱，波长以埃标注，谱线集中在极紫外区），印刷页 p.655 左栏下部；原书图题全文：34-11 The spectrum of singly ionized helium with the wavelengths marked in angstroms. These lines correspond to the Lyman series of hydrogen (see Fig. 34-7) modified for a nuclear charge of 2 units. Notice that they are in the extremely short ultraviolet range. (From: P. G. Kruger, "Arc and Spark Spectrum of He," Physical Review, Vol. 36, Series 2, July–December, 1930.)
// 图来源：扫描裁剪 p.655
#fig("34-11", image("/books/pssc-physics-2e/figures/fig34-11.png", width: 100%))[The spectrum of singly ionized helium with the wavelengths marked in angstroms. These lines correspond to the Lyman series of hydrogen (see Fig. 34-7) modified for a nuclear charge of 2 units. Notice that they are in the extremely short ultraviolet range. (From: P. G. Kruger, "Arc and Spark Spectrum of He," _Physical Review_, Vol. 36, Series 2, July–December, 1930.)]
// FIG 34-12: 照片（两条氢光谱线细节，右侧可见氘的微弱伴线；上下两幅），印刷页 p.656 左栏上部；原书图题全文：34-12 Photos showing the details of two different hydrogen spectral lines. The faint spectral lines of deuterium are seen slightly to the right (one or two angstroms shorter wavelength) of the much overexposed lines of ordinary hydrogen. This experiment showed for the first time that the heavy isotope of hydrogen did exist. The deuterium lines are faint because the concentration of deuterium atoms in natural hydrogen is only about 1 in 6500. For these photographs the concentration was increased somewhat by evaporating liquid hydrogen. With modern techniques one can separate the isotopes and produce relatively pure deuterium, and that makes it easier to check the wavelength of the line. (From: H. C. Urey, F. G. Brickwedde, and G. M. Murphy, "A Hydrogen Isotope of Mass 2 and Its Concentration," Physical Review, Vol. 40, Series 2, April–June, 1932.)
// 图来源：扫描裁剪 p.656
#fig("34-12", image("/books/pssc-physics-2e/figures/fig34-12.png", width: 100%))[Photos showing the details of two different hydrogen spectral lines. The faint spectral lines of deuterium are seen slightly to the right (one or two angstroms shorter wavelength) of the much overexposed lines of ordinary hydrogen. This experiment showed for the first time that the heavy isotope of hydrogen did exist. The deuterium lines are faint because the concentration of deuterium atoms in natural hydrogen is only about 1 in 6500. For these photographs the concentration was increased somewhat by evaporating liquid hydrogen. With modern techniques one can separate the isotopes and produce relatively pure deuterium, and that makes it easier to check the wavelength of the line. (From: H. C. Urey, F. G. Brickwedde, and G. M. Murphy, "A Hydrogen Isotope of Mass 2 and Its Concentration," _Physical Review_, Vol. 40, Series 2, April–June, 1932.)]
== Conclusion

In a certain sense the story that we have been telling is now complete. Waves, which we first met in Part II, have turned out to be associated with the energy and momentum we met in Part III. However, this association was not revealed until Part IV, where the probing of the atom required us to refine Newtonian mechanics by the more subtle quantum theory. In the world of the atom and the photon, both the wave and particle aspects of nature are essential to our understanding.

In the last section we found the energy states of hydrogen, using a standing wave model that supplies some of the possible wave patterns. There are other standing wave patterns that do not correspond to circular channels, but the full wave theory shows that those other patterns give the same energy levels that we have computed. Our success here is important, both because of the quantitative agreement of our theoretical calculation of the constant, 13.6/* p.657 */ electron volts, with its observed value, and even more because the general picture of standing wave states gives us confidence that the matter waves are essential to the description of all atoms. In successfully describing hydrogen on the combined picture of waves and particles we are not at the end. Instead we are really at the beginning of our ability to understand nuclei, atoms, molecules, etc.: the structure of matter. Energy levels with significant separations occur in all these physical systems and all of them can be understood in terms of standing wave patterns. In these fields questions arise that could never be properly answered within the framework of Newtonian dynamics. Other questions could not even be formulated without the insight we get from wave mechanics.

But this is not all. Wave behavior differs from the behavior of particles as predicted from Newtonian mechanics, not only in leading to definite separated energy states (and an irreducible ground state), but also in other unexpected ways. One example may suggest some of the new insights into the behavior of particles that arise from considering the associated matter waves. The wave patterns often spread into regions where, according to Newtonian mechanics, particles would never penetrate at all. For light a Newtonian particle picture would make us expect to have _either_ reflection _or_ transmission at a surface between air and glass, but not both. The waves, however, split up: they are partially reflected and partially transmitted, and photons are found with some probability in either the reflected or the transmitted light. In the same way, matter waves may undergo partial reflections and partial transmissions where, according to Newtonian mechanics, only one or the other would take place. In just this way matter waves have led to an understanding of radioactive decay by the transmission of particles through a region where no particle would penetrate in Newtonian mechanics. A similar mechanism also explains some chemical reactions.

We have therefore come to the threshold of many new developments. In the years since 1925 (when wave mechanics was formally stated) wave mechanics has given us a great deal of understanding of the physics that was previously mysterious. There is much to be studied in these new fields, some of it already fairly well understood and a great deal of it the subject of present work. This book is barely an introduction. A life can be well spent in study of the physical world.

// p.657 章末栏目：FOR HOME, DESK, AND LAB（p.657–659，题 1–24；章末无独立 Problems 标题，习题全部并入本 sidebar；带 * 的题用 #short-problem）
#sidebar[
  #block(sticky: true)[#align(center)[#text(size: 1.15em, weight: "bold")[FOR HOME, DESK, AND LAB]]]

  + #short-problem("34-1")[An electron whose kinetic energy is 4.2 ev collides with a mercury atom. What will be the kinetic energy of the electron after the collision? (Section 1.)]

  + Suppose you are going to bombard a vapor of cesium atoms with 4.00-electron-volt electrons. Use Fig. 34-2 to predict some of the things that you would expect to happen.

  + If we heat helium gas to a high enough temperature, the average kinetic energy of an atom in its thermal motion will be so high that an inelastic collision between two helium atoms can easily excite one of them to its first excited state at 19.8 electron volts above the ground state. Estimate this temperature, obtaining any data you need from Part III.

  + Figure 34-13 is a schematic sketch of a vacuum tube in which electrons emitted by $S$ can be accelerated by either of the potential differences $V_1$ or $V_2$. Suppose the tube contains some mercury vapor and is used to perform the Franck-Hertz experiment.
    // FIG 34-13: 线条示意图（真空管电路：阴极 S、加速电压 V₁、栅极 G₁ 与 G₂、电压 V₂/V₃、电流表 I），印刷页 p.657 右栏；原书图题全文：34-13 For Problem 4.
    // 图来源：CeTZ 重绘
    #fig("34-13", fig-34-13())[For Problem 4.]
    #h(1em)\(a) If $V_1 = 0$ volts, $V_2 = 5.0$ volts, and the field between $G_1$ and $G_2$ is uniform, in what region of the space between $G_1$ and $G_2$ can electrons give up 4.9 ev in inelastic collisions? \
    #h(1em)\(b) If $V_1 = 0$ volts and $V_2 = 10.0$ volts, in what/* p.658 */ region of the space between $G_1$ and $G_2$ can electrons give up 4.9 ev in inelastic collisions? In what region 6.7 ev? \
    #h(1em)\(c) If $V_1 = 10$ volts and $V_2 = 0$ volts, how far do the electrons have to go through the gas before they can lose 4.9 electron volts in inelastic collisions? How far before they can lose 6.7 ev? What electron energies should it be possible to measure to the right of $G_2$? \
    #h(1em)\(d) The 6.7-ev transfer of energy is observed when the apparatus is operated as in (c), but it is not observed when the apparatus is operated as in (b). Explain this result in terms of your answers to (b) and (c).

  + #short-problem("34-2")[Mercury vapor is bombarded by electrons whose kinetic energy is 6.67 ev. What are the possible energies of the emitted photons? (Section 2.)]

  + #short-problem("34-2")[Suppose a certain atom emits a photon with a wavelength of 6838 A. How much energy does the atom lose? (Section 2.)]

  + Figure 34-14 shows a mechanical model of energy levels with platforms at four different levels above the ground. A number of uniform putty balls are located on top of $A$. When balls are pushed over the side from $A$ and land somewhere below, their temperature will rise in direct proportion to their loss in potential energy. Balls which land on $B$, $C$, and $D$ are again pushed until they reach the ground. How many different changes in temperature are possible? Draw the "energy levels" and mark the possible jumps.
    // FIG 34-14: 线条示意图（四级台阶式能级机械模型，平台标 A/B/C/D，地面标 G，若干油灰球置于 A 上），印刷页 p.658 下半；原书图题全文：34-14 For Problem 7.
    // 图来源：CeTZ 重绘
    #fig("34-14", fig-34-14())[For Problem 7.]
  + If ordinary table salt is introduced into a gas flame or a soft glass rod is heated in it, the flame/* p.659 */ is colored with the characteristic light from sodium atoms, whose wavelength is 5890 angstroms. This light is emitted by electrons returning to the ground state from the first excited energy level. \
    #h(1em)\(a) What is the energy of this level above the ground state, in electron volts? \
    #h(1em)\(b) What would be the temperature of a gas whose molecules had an average kinetic energy of this amount? \
    #h(1em)\(c) The average temperature of the molecules in a gas flame is about $2100 degree "K"$. How is it possible for a gas flame to raise sodium atoms to the first excited energy level?

  + #short-problem("34-3")[Compare the amount of energy absorbed when mercury vapor is bombarded with a 6-ev electron and when it is bombarded by a 6-ev light photon. (Section 3.)]

  + #short-problem("34-4")[If the energy of an ionized mercury atom is designated as the zero of the energy scale, what is the ground state energy of mercury? (Section 4.)]

  + #short-problem("34-4")[Of the seven "jumps" marked with arrows in the energy-level diagram in Fig. 34-7(a), which corresponds to the spectral line with the shortest wavelength? (Section 4.)]

  + #short-problem("34-4")[Calculate $E_10$ for hydrogen when the zero of the energy scale is at (a) the ground level; (b) the ionization level. (Section 4.)]

  + #short-problem("34-4")[(a) With electrons of what energy would you bombard hydrogen atoms to excite them to the first excitation state shown in Fig. 34-7? This state is 10.2 electron volts above the ground state. /* p.659 */\(b) If you send in electrons of 12.1 electron volts kinetic energy (just enough to excite the second excited state), what energies can they lose in inelastic collisions with the hydrogen atoms? (Section 4.)]

  + In Fig. 34-7(b) and (c), the lines on the right side of the photo approach a limit. What is the wavelength of this limit?

  + The visible spectrum extends from 4000 to 7500 angstroms. Are all lines of the Balmer series in the spectrum of hydrogen visible?

  + \(a) What energy electrons would you have to use in a Franck-Hertz experiment in order to "see" the Lyman $alpha$ line? (See Fig. 34-7.) \
    #h(1em)\(b) In order to "see" the $H_alpha$ line? \
    #h(1em)\(c) What other spectral lines would you expect to "see" if you can see the $H_alpha$ line?

  + \(a) What wavelength of light is necessary to excite hydrogen atoms in their ground state so that they emit the $H_alpha$ line (Fig. 34-7)? \
    #h(1em)\(b) What is the longest wavelength that can be absorbed by the hydrogen atoms in making a transition from the ground state (Fig. 34-7)? \
    #h(1em)\(c) Compare this with the $H_alpha$ wavelength. (You need only one really significant figure.)

  + #short-problem("34-5")[When a length $d$ is chosen for the "box" discussed in Section 34-5, does this restrict the particle in the "box" to only one fixed energy? (Section 5.)]

  + #short-problem("34-5")[What is the order of magnitude of the kinetic energy of an electron (mass $10^(-30)$ kg) bouncing back and forth in a "box" of length 1 A. (Section 5.)]

  + \(a) Estimate the kinetic energy of a neutron in a nucleus of radius $R = 6 times 10^(-15)$ m. (This is a big nucleus.) Assuming the nucleus is a box of length $R$ will be good enough. \
    #h(1em)\(b) If the nucleus is smaller, should the kinetic energy be smaller?

  + Suppose that an electron is confined within a small cubic crystal about 1 micron ($10^(-6)$ m) on a side. Would quantum effects be detectable if you observed changes in the energy of the electron? (Hint: Calculate the lowest possible energy, considering the electron as a standing wave within the crystal.)

  + Suppose the particle between fixed walls (Section 34-5) is charged and can, therefore, radiate. What is the frequency of its radiation as it goes from the first excited state to the ground state? Express your answer in terms of $h$, $m$, and $d$.

  + #short-problem("34-6")[Is the wavelength of the electron in the hydrogen atom the same in the ground state as it is in the second excited state? (Section 6.)]

  + \(a) Compute the first two wavelengths that you expect for the Lyman series of hydrogen. \
    #h(1em)\(b) Compare these with the spectrum of singly ionized helium (Fig. 34-11). Explain why your comparison indicates that Fig. 34-11 is the Lyman series for ionized He.
]

=== FURTHER READING

These suggestions are not exhaustive but are limited to works that have been found especially useful and at the same time generally available.

BITTER, FRANCIS, _Magnets—The Education of a Physicist_. Doubleday Anchor, 1959: Science Study Series. (Chapters 3 and 7)

HOFFMANN, BANESH, _Strange Story of the Quantum_. Dover, 1959. Understandable and helpful. (Chapters 4, 5, and 8)

HUGHES, DONALD J., _The Neutron Story_. Doubleday Anchor, 1959: Science Study Series. (Chapters 6 and 7)

ROMER, ALFRED, _The Restless Atom_. Doubleday Anchor, 1960: Science Study Series. (Chapter 16)

WEISSKOPF, VICTOR F., _Knowledge and Wonder_. Doubleday Anchor, 1963: Science Study Series. (Chapters 5, 7, and 9)

// p.660 空白；p.661 为 "Appendix / Index / Answers to short problems" 分隔页；p.662 空白。本章正文（p.638–659）至此录完。
