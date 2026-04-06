import numpy as np
import matplotlib.pyplot as plt

# -----------------------------
# IMAGE 1 : Courbe de taux
# -----------------------------

maturities = np.linspace(0.5, 30, 100)

# courbe stylisée (forme réaliste)
rates = 0.01 + 0.02 * (1 - np.exp(-maturities / 7)) + 0.002 * np.sin(maturities / 2)

plt.figure()
plt.plot(maturities, rates)
plt.xlabel("Maturité (années)")
plt.ylabel("Taux")
plt.title("Courbe de taux (Yield Curve)")
plt.grid()

plt.savefig("image1.png", dpi=300, bbox_inches="tight")
plt.close()


# -----------------------------
# IMAGE 2 : Cashflows ALM
# -----------------------------

time = np.arange(1, 21)

# passif : paiements réguliers (ex : contrats/artistes)
liabilities = np.exp(-time / 10) * 100

# actif : portefeuille obligataire (approximation)
assets = 95 * np.exp(-time / 12) + 5 * np.cos(time / 2)

plt.figure()
plt.plot(time, liabilities, label="Passifs")
plt.plot(time, assets, linestyle="--", label="Actifs")

plt.xlabel("Temps (années)")
plt.ylabel("Cashflows")
plt.title("Matching Actif-Passif")
plt.legend()
plt.grid()

plt.savefig("image2.png", dpi=300, bbox_inches="tight")
plt.close()


print("Images générées : image1.png et image2.png")
