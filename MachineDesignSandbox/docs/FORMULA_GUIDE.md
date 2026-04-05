# Formula Guide

## Rotational power
- \( \omega = 2\pi n / 60 \)
- \( T = P / \omega \)

## Gear first-pass
- Ratio: \( i = z_2 / z_1 \)
- Pitch diameter: \( d = mz \)
- Tangential force: \( F_t = 2T/d \)

### Helical
- \( m_t = m_n / \cos \beta \)
- \( \tan \phi_t = \tan \phi_n / \cos \beta \)
- \( F_r = F_t \tan \phi_t \)
- \( F_a = F_t \tan \beta \)

### Worm
- \( \eta \approx \tan \lambda / \tan(\lambda + \tan^{-1}\mu) \)

## Shaft
- Torsional stress:
  \( \tau = 16T / (\pi d^3) \)
- Bending stress:
  \( \sigma = 32M / (\pi d^3) \)
- von Mises estimate:
  \( \sigma_{vm} = \sqrt{\sigma^2 + 3\tau^2} \)

## Key
- Tangential force at shaft surface:
  \( F = 2T/d \)
- Shear stress:
  \( \tau = F/(bL) \)
- Bearing stress:
  \( \sigma_c = F/((h/2)L) \)

## Bearing life
- \( L_{10} = (C/P)^a \cdot 10^6 \) rev

## Clutches / brakes
- \( T = \mu W R_m n \)

## Belts
- \( T_1/T_2 = e^{\mu \theta} \)

## Spring
- Spring rate:
  \( k = Gd^4 / (8D^3N_a) \)
