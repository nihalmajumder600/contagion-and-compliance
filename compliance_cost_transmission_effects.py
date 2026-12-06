import numpy as np
from scipy.integrate import solve_ivp
import matplotlib.pyplot as plt

def run_simulation(c_val, show_title=True, show_legend=True):
    # --- Data Setup ---
    b = np.linspace(0, 10, 100)
    tspan = (0, 500)
    e_values = [0.25, 0.50, 0.75, 1.0]

    # --- Model Parameters ---
    gamma = 1.0
    mu = 0.2
    alpha_NN = 0.8
    alpha_NI = 0.4
    alpha_IN = 0.4
    alpha_II = 0.1
    y0 = [0.99, 0.01, 0.75]

    # --- Styling Variables ---
    line_thick = 2.5
    label_fs = 15
    title_fs = 16
    axis_fs = 12
    legend_fs = 14 if show_legend else 12

    fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(11, 4.5), facecolor='w')

    for e in e_values:
        i_eq = np.zeros_like(b)
        x_eq = np.zeros_like(b)

        for idx, beta in enumerate(b):
            def odefun(t, y):
                s, inf, x = y
                ds = mu - beta * (1 - e * x) * s * inf - mu * s
                dinf = beta * (1 - e * x) * s * inf - (gamma + mu) * inf
                dx = x * (1 - x) * (beta * inf * (x * (alpha_IN - alpha_II - alpha_NN + alpha_NI) + alpha_NN - alpha_IN) - c_val)
                return [ds, dinf, dx]

            # RK45 is the direct equivalent of MATLAB's ode45
            sol = solve_ivp(odefun, tspan, y0, method='RK45', t_eval=[tspan[1]])
            i_eq[idx] = sol.y[1, -1]
            x_eq[idx] = sol.y[2, -1]

        # --- Subplot 1: Infection Equilibrium ---
        ax1.plot(b, i_eq, linewidth=line_thick, label=f'e = {e:.2f}')

        # --- Subplot 2: Adherence Equilibrium ---
        ax2.plot(b, x_eq, linewidth=line_thick, label=f'e = {e:.2f}')

    # --- Final Formatting for Subplot 1 ---
    ax1.set_xlabel(r'Transmission Rate ($\beta$)', fontsize=label_fs)
    ax1.set_ylabel(r'Infection level ($i_{eq}$)', fontsize=label_fs)
    if show_title:
        ax1.set_title('Epidemic Equilibrium', fontsize=title_fs)
    ax1.tick_params(labelsize=axis_fs, direction='out')
    ax1.spines['top'].set_visible(False)
    ax1.spines['right'].set_visible(False)
    ax1.set_ylim([0, 0.2])
    ax1.grid(True)
    if show_legend:
        ax1.legend(fontsize=legend_fs, loc='best')

    # --- Final Formatting for Subplot 2 ---
    ax2.set_xlabel(r'Transmission Rate ($\beta$)', fontsize=label_fs)
    ax2.set_ylabel(r'Adherence level ($x_{eq}$)', fontsize=label_fs)
    if show_title:
        ax2.set_title('Behavioral Equilibrium', fontsize=title_fs)
    ax2.tick_params(labelsize=axis_fs, direction='out')
    ax2.spines['top'].set_visible(False)
    ax2.spines['right'].set_visible(False)
    ax2.set_ylim([0, 1.1])
    ax2.grid(True)

    plt.tight_layout()
    plt.show()

# Run Section 1 (c = 0.1, with titles and legend)
run_simulation(c_val=0.1, show_title=True, show_legend=True)

# Run Section 2 (c = 0.3, without titles and legend as commented out in MATLAB)
run_simulation(c_val=0.3, show_title=False, show_legend=False)
