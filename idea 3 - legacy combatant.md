idea 3 - legacy combatant

/trigger AlterTo_Legacy_Combatant

replicate a "1.8 pvp" player

meant for those legacy pvp crutchers, either to make them more comfortable playing on newer versions, or to make them realistically be on equal footing on a one on one battle in newer versions

the toughest part about this origin will surely be balancing combat with one less variable (attack cooldown). formula for the damage is below.

the idea is to make the player's abilities as default's as a human's, whilst merging them with "1.8 pvp"

### passive abilities
- no attack cooldown - done
- damage nerf (has to be %) - done
- offhand no shield (works mainhand) - done

to-do: maybe projectile kb

probably useful:

on desmos online calc, a=attack speed, b=damage:

mc multiplier assumes multiplying by 0 is x*1

0-2.999 speed = 1.8^{-0.05b-0.01a}\cdot(0.368a^{0.37}+0.24a)b | multiplier = -1+\frac{1.8^{-0.05b-0.01a}\cdot(0.368a^{0.37}+0.24a)b}{b}

3+ speed = 2^{\left(0.001b\right)}\cdot0.7b | multiplier = -1+\frac{2^{\left(0.001b\right)}\cdot0.7b}{b}
