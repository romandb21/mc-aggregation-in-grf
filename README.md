# mc-aggregation-in-grf
Markov Chain Aggregation of strategy evolution in Google Research Football RL agents.

## Overview

This project applies **Markov Chain Aggregation (MCA)** to formally model how 
strategies emerge and evolve in reinforcement learning agents trained in the 
[Google Research Football](https://github.com/google-research/football) environment.

Inspired by Scott, Fujii & Onishi (2022), who showed that competitive RL agents 
spontaneously develop football strategies similar to real players, we go beyond 
their descriptive analysis by modelling strategy evolution as a dynamical system. 
Using the MCA framework of Banisch (2015), we identify discrete strategic regimes 
and characterise the transitions between them via a chi-squared lumpability test.

## Results

We identify three persistent macro-states on the `academy_pass_and_shoot_with_keeper` scenario:

| Macro-state | Phase | Mean reward | Success rate | Episode length |
|---|---|---|---|---|
| 2 | Sterile possession | 0.708 | 0% | 263.7 steps |
| 1 | Unstable offensive transition | 0.917 | 8.3% | 97.3 steps |
| 0 | Direct attacking policy | 1.256 | 36.4% | 58.6 steps |

The lumpability test does not reject the 3-macro-state partition (X² = 1.86, p = 0.40).

## Pipeline

1. **Training** — PPO agent trained for 500k timesteps with 8 parallel environments, checkpoints saved every 10k steps (55 snapshots)
2. **Feature extraction** — each checkpoint evaluated over 50 episodes; behavioural feature vector including reward, possession, spatial progression, action frequencies and pass network metrics
3. **Micro-state discretisation** — k-means clustering guided by spectral gap analysis (k=4)
4. **Transition matrix estimation** — empirical transition matrix estimated from the ordered checkpoint sequence
5. **Macro-state aggregation** — k-means on transition matrix rows, validated via lumpability test

## Reproducibility

### Google Colab
Open `notebooks/grf_pipeline.ipynb` directly in Colab — the notebook handles all installation automatically.

### Local (Docker)
```bash
docker compose up
```

## Repo structure
notebooks/          # Main pipeline notebook
Dockerfile          # Ubuntu 20.04 + GRF + dependencies
docker-compose.yml  # Jupyter server with GPU support
paper.pdf           # See below

## Paper

- 📄 [Read the paper (PDF)](https://romandb21.github.io/mc-aggregation-in-grf/paper.pdf)
- 📝 [View on Overleaf](https://www.overleaf.com/read/tdvgghjqwncn#bdc3aa)

## References

- Banisch, S. *Markov Chain Aggregation for Agent-Based Models*. Springer, 2015.
- Kurach, K. et al. *Google Research Football: A Novel Reinforcement Learning Environment*. arXiv:1907.11180, 2019.
- Scott, A., Fujii, K., and Onishi, M. *How does AI play football?* ICAART, 2022.
- Jernigan, R.W. and Baran, R.H. *Testing lumpability in Markov chains*. Statistics & Probability Letters, 2003.
- Schulman, J. et al. *Proximal Policy Optimization Algorithms*. arXiv:1707.06347, 2017.
- Raffin, A. et al. *Stable-Baselines3: Reliable Reinforcement Learning Implementations*. JMLR 22(268), 2021.
