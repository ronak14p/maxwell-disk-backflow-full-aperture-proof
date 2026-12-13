# Source record and limits of the priority search

Ronak Patel · Avon Labs · Open preprint · v1.0.0 · December 13, 2026

AI tools assisted with research, programming and writing. A separate AI system independently reviewed the work. This preprint has not undergone journal peer review.

## Starting point

The Avon Labs publication catalog was read in place. The initial 47 entries included the two recent geometry and optics papers, the qubit, cloning, Fermi, Lieb–Oxford, four-term and Hoffman papers. A later read included a 48th entry on quadratic fields. No other catalog entry studied full-aperture disk flux. The final catalog SHA-256 was 3ef76e62f520a73157b8b2322353eca0f7d9057b5e2eaa0d1cff8b6d97cd3235.

[Ronak Patel, Sharp Maxwell Disk Backflow Bounds at NA 0.8](https://doi.org/10.5281/zenodo.25143776), Avon Labs, CC BY 4.0. The [eight-page PDF](https://zenodo.org/records/25143776/files/maxwell-disk-backflow-na08.pdf?download=1) had SHA-256 ebac7f73a3ffbf73618f94bf9e13feaf85e14da4d60340fd8324477d43f1f389. We inspected the normalization and series on pp. 3–4, interval and crossing proof on pp. 5–6, and half-wave result and limits on pp. 7–8.

We adapt the sector convention and Bessel expansion with attribution. The parent controls a range of radii at a fixed positive lower cosine 3/5. At the half-wave radius its winning sector is −3. Here the domain reaches zero cosine. We recompute all numerical bounds, establish ordinary absolute flux integrability for the extremizers, and analyze the loss under two regularizations. Only the inference that a sector tie occurs between the two apertures uses the parent's result. Its proof programs and witnesses are unnecessary for the full-aperture result.

## Search record

SEARCH.json gives the query URLs and returned identifiers, retaining ordering and duplicates. We screened titles and selected related works for closer inspection. There were 19 successful requests and 225 returned rows before deduplication. Each request was limited to 15 records. These totals include irrelevant results. Three Crossref requests initially received HTTP 429 and later succeeded.

| Index | Query field | Queries | Rows |
|---|---|---:|---:|
| arXiv | conjunction over all fields | 5 | 15 |
| Crossref | bibliographic query | 7 | 105 |
| OpenAlex | search | 7 | 105 |

The common searches were “optical backflow”, “Poynting backflow numerical aperture”, “maximum optical backflow disk”, “maximizing electric field focal region” and “backward energy flow tight focusing”. Crossref and OpenAlex also received “optical backflow grazing incidence optimum energy constraint” and “maximum integrated negative Poynting flux backflow”. Additional web searches combined full aperture, optical backflow, integrated Poynting flux, sharp bounds and variational optimization.

## Closest comparisons

- [Teuwen and Urbach, arXiv 1801.02450](https://arxiv.org/abs/1801.02450). Full-text comparison of the disk operator, weighted spectral norm and compactness discussion, Eqs. 47–50. PDF SHA-256 ded2c548415c72b8864df438628362f18ea4f543c44800fc0512e3a25a6241cf. The objective is electric energy in the region. Its compact-operator approach is established prior art.
- [Guo et al.](https://doi.org/10.3389/fphy.2026.2015542). Article excerpts on structured beams, local axial energy-flow velocity and its dependence on aperture and charges. These do not give a sharp integral over all forward fields.
- [Saari and Besieris](https://www.mdpi.com/2304-6732/11/12/1129). Selected text and figures on unidirectional waves and backward versus forward flow. Different spatial and temporal observables.
- [Sumaya-Martínez and Olmos-López](https://doi.org/10.1088/2040-8986/aeacf7). Bibliographic and abstract screening. Power integrated over individual slits of a conducting array has different boundary conditions.
- [Optical vortex backflow](https://doi.org/10.1088/1555-6611/aae02f), [ring apertures](https://doi.org/10.1016/j.optcom.2019.05.057) and [paraxial polarization control](https://arxiv.org/abs/2606.15804). Metadata or abstract screening only. These motivate comparison with restricted pupils and local reversal.
- Standard mathematical inputs are the Bessel power series, Fourier and Poisson representations, recurrences and fixed-order asymptotics. See NIST DLMF [10.2](https://dlmf.nist.gov/10.2), [10.6](https://dlmf.nist.gov/10.6), [10.9](https://dlmf.nist.gov/10.9), [10.17](https://dlmf.nist.gov/10.17).

The screen found no matching hemisphere optimum, sharp intensity-budget prefactor or equal-cost factor in this optical setting. The queries were English-language and relevance-limited. They can miss alternate terminology, general operator-theoretic precedents, recent deposits and unindexed sources. No first-in-literature claim is established.
