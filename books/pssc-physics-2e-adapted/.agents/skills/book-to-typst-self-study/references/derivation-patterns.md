# Generic Derivation Patterns and Quality Checks

Use these patterns as compact checklists while expanding a source formula. Keep all intermediate equations unnumbered unless the source already numbered that exact equation.

## Local governing equation

1. State the variables, domain, units, and independent/dependent quantities.
2. Write the local law or balance statement in its primitive form.
3. List every approximation used to simplify it.
4. Apply the relevant derivative, algebraic operation, or substitution line by line.
5. Insert a trial function, mode expansion, or transform only after explaining why it is appropriate.
6. Compare coefficients or cancel only factors known to be nonzero.

Check: dimensions, sign convention, order of derivatives, and the limit in which the neglected term vanishes.

## Separated or modal solution

1. Write the governing equation in the chosen coordinates.
2. State the symmetry, regularity, decay, periodicity, or endpoint requirements.
3. Separate variables and derive the independent equations.
4. List all solution branches before discarding any.
5. Keep only the branches allowed by the stated physical or mathematical conditions.
6. Normalize the remaining constants and explain the meaning of each mode or component.

Check: completeness assumptions, orthogonality or independence when used, and behavior at singular points or infinity.

## Boundary or interface problem

1. Write the solution on every region or side.
2. State the boundary laws in words and equations.
3. Evaluate each required trace, derivative, flux, or jump explicitly.
4. Assemble the resulting linear system.
5. Solve the system using elimination, substitution, or a displayed determinant.
6. Substitute the solution back into all boundary equations.
7. Identify the observable or source-numbered expression only after this check.

Check: number of independent conditions equals the number of unknown constants; verify both sides in simple limiting cases.

## Averaging and effective quantities

1. Define the microscopic quantity and the averaging domain.
2. Explain whether the average is spatial, temporal, ensemble, weighted, or asymptotic.
3. Derive which quantity remains continuous or conserved across subregions.
4. Write the averaged relation without silently replacing an average of a product by a product of averages.
5. State the closure, self-consistency, or effective-medium assumption.
6. Solve for the effective quantity and test pure-component and dilute limits.

Check: the averaging scale is compatible with the intended approximation and local fluctuations are not being mistaken for the average response.

## Endpoint, recurrence, or transfer relation

1. Choose a complete set of forward/backward, incoming/outgoing, left/right, or state-vector components.
2. Express the endpoint state in terms of those components.
3. Eliminate internal coefficients to construct the transfer or recurrence relation.
4. Apply the external data and solve for measured quantities.
5. If inversion is required, show which invariant or identity removes internal propagation factors.
6. Track branch, phase, normalization, and reference-plane choices.

Check: identity propagation, zero-thickness, matched-boundary, or decoupled limits recover the expected result.

## Response, storage, and dissipation model

1. Identify the driving quantity, response quantity, stored quantities, and dissipative channels.
2. Write the balance equation before introducing a compact model.
3. Derive the response denominator from the balance equation.
4. Separate geometric, material, coupling, radiation, and loss parameters when possible.
5. Interpret poles, zeros, linewidths, and sign changes only after checking the time/frequency convention.

Check: resonance or characteristic scales have the correct dimensions; the weak-coupling and zero-loss limits are transparent.

## Matrix, eigenvalue, and stability problem

1. Assemble the unknown vector and its linear or linearized evolution equation.
2. Display the matrix/operator rather than jumping to its spectrum.
3. Compute trace, determinant, characteristic polynomial, and eigenvalues.
4. Derive eigenvectors or mode ratios from the original rows.
5. Apply initial, endpoint, or matching data with an explicit linear solve.
6. Explain how degeneracy, complex roots, or unstable roots alter the solution.

Check: reconstruct the matrix from the eigenpairs and verify the solution satisfies the original equation.

## Integral, transform, and conservation argument

1. State the integral quantity that is invariant, conserved, or being transformed.
2. Define orientation, measure, limits, and normalization.
3. Perform the change of variables or integration step by step.
4. Explain boundary terms and why they vanish or remain.
5. Convert the result back to the desired local or spectral quantity.

Check: units of the measure, sign of orientation, endpoint terms, and a simple test function.

## Geometry and coordinate mapping

1. Define old and new coordinates and the direction of the map.
2. Compute line elements, area/volume elements, and the Jacobian.
3. Derive how scalar, covector, vector, density, or flux quantities transform from their defining invariance.
4. Insert the transformed quantities into the constitutive or governing relation.
5. Evaluate inner, outer, singular, and identity-map limits.

Check: the identity map returns the original problem; a rigid motion preserves isotropic quantities; the determinant and orientation are handled consistently.

## Final checks

- Check every source-numbered equation appears once and every cross-reference resolves.
- Check the compiler output for errors and warnings (unresolved labels, duplicate labels, missing images, font fallback or missing-glyph warnings).
- Render pages containing long derivations, formula tags, figures, and chapter transitions.
- Inspect visual output rather than trusting text extraction alone.
- Confirm that the skill contains workflow guidance, not a hidden domain-specific mini-textbook.

