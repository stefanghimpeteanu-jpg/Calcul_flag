# Unitate de Calcul și Generare Flag-uri CPU (SystemVerilog / FPGA)

Circuit digital RTL proiectat și verificat în SystemVerilog care implementează logica de calcul aritmetic și generare a indicatorilor de stare (status flags) specifici unei unități centrale de prelucrare (CPU), alături de un testbench complet de simulare.

## Ierarhia Modulelor

- top.sv — Modulul principal care interconectează blocul de calcul, detectoarele de flag-uri, decodificatorul și logica de selecție.
- compute_block.sv — Unitatea centrală de procesare a operanzilor și dirijare a rezultatelor intermediare.
- adder.sv — Sumator binar utilizat pentru efectuarea operațiilor aritmetice de bază.
- overflow_detect.sv — Modul combinațional care detectează depășirea capacității de reprezentare (Overflow Flag).
- comparator_eq.sv — Comparator de egalitate care semnalizează rezultatul nul sau egalitatea operanzilor (Zero / Equal Flag).
- parity_bit.sv — Generator/detector al bitului de paritate pentru rezultatul calculat.
- parity_nr_ones.sv — Modul combinațional care numără biții de 1 din rezultat pentru determinarea parității.
- decodor.sv — Decodificator de stare/control pentru activarea semnalelor de ieșire.
- mux2_3b.sv — Multiplexor 2-la-1 pe 3 biți pentru selectarea grupului de flag-uri de ieșire.
- special.sv — Bloc logic auxiliar pentru tratarea condițiilor speciale de operare.
- and_gate.sv — Poartă logică ȘI (AND) utilizată în rețeaua de validare a semnalelor.
- testbench.sv — Modul de simulare care verifică generarea corectă a flag-urilor pe diverse combinații de intrare.

## Tehnologii Utilizate

- Limbaj HDL: SystemVerilog (Design RTL și Verificare)
- Mediu de dezvoltare și simulare: Xilinx Vivado (XSim)
