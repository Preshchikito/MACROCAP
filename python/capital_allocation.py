
from scipy.optimize import linprog

# 1. Initial portfolio assumptions (USD millions)

assets = ["FXE", "GLD", "SPY", "USO"]

holdings = [16, 10, 6, 4]
adv = [20, 50, 30, 20]
max_weights = [0.40, 0.25, 0.20, 0.15]

initial_nav = 40
initial_cash = 4
participation = 0.05


# 2. Reusable capital allocation function

def analyse_allocation(subscription, days, liquidity_shock):

    # Fund accounting
    nav = initial_nav + subscription
    cash = initial_cash + subscription

    # Cash mandate
    min_cash = nav * 0.10
    max_cash = nav * 0.15

    min_deployment = max(0, cash - max_cash)
    max_deployment = cash - min_cash

    # Individual security constraints
    bounds = []

    for i in range(len(assets)):
        stressed_adv = adv[i] * (1 - liquidity_shock)
        liquidity = stressed_adv * participation * days
        headroom = nav * max_weights[i] - holdings[i]

        effective_capacity = min(liquidity, headroom)
        bounds.append((0, effective_capacity))

    # Combined capital capacity
    combined_capacity = 0

    for bound in bounds:
        combined_capacity += bound[1]

    deployable_amount = min(combined_capacity, max_deployment)

    shortfall = max(0, min_deployment - deployable_amount)

    # Linear programming formulation
    c = [-1, -1, -1, -1]

    A_ub = [
        [1, 1, 1, 1],
        [-1, -1, -1, -1]
    ]

    b_ub = [max_deployment, -min_deployment]

    result = linprog(
        c=c,
        A_ub=A_ub,
        b_ub=b_ub,
        bounds=bounds,
        method="highs"
    )

    # Financial results
    print(f"Subscription: ${subscription:.2f}m")
    print(f"NAV: ${nav:.2f}m")
    print(f"Available cash: ${cash:.2f}m")
    print(f"Execution horizon: {days} days")
    print(f"Liquidity shock: {liquidity_shock * 100:.0f}%")
    print(f"Minimum deployment: ${min_deployment:.2f}m")
    print(f"Combined capacity: ${combined_capacity:.2f}m")
    print(f"Maximum deployable amount: ${deployable_amount:.2f}m")
    print(f"Deployment shortfall: ${shortfall:.2f}m")

    if result.success:
        purchases = result.x
        deployment = sum(purchases)
        remaining_cash = cash - deployment
        cash_weight = remaining_cash / nav * 100

        print("Status: FEASIBLE")

        for i in range(len(assets)):
            print(f"{assets[i]} purchase: ${purchases[i]:.2f}m")

        print(f"Total deployment: ${deployment:.2f}m")
        print(f"Remaining cash: ${remaining_cash:.2f}m")
        print(f"Cash weight: {cash_weight:.2f}%")

        print("Constraint slack:")

        for i in range(len(assets)):
            liquidity = adv[i] * (1 - liquidity_shock) * participation * days
            headroom = nav * max_weights[i] - holdings[i]

            liquidity_slack = liquidity - purchases[i]
            concentration_slack = headroom - purchases[i]

            print(
                f"{assets[i]}: "
                f"Liquidity ${liquidity_slack:.2f}m, "
                f"Concentration ${concentration_slack:.2f}m"
            )

        print(f"Minimum cash slack: ${remaining_cash - min_cash:.2f}m")
        print(f"Maximum cash slack: ${max_cash - remaining_cash:.2f}m")

    elif result.status == 2:
        print("Status: INFEASIBLE")
        print("No fully compliant allocation exists.")

    else:
        print("Optimisation unsuccessful.")
        print(result.message)


# 3. Research scenarios

scenarios = [
    ("A - Normal liquidity", 20, 3, 0.00),
    ("B - Stressed liquidity", 20, 3, 0.20),
    ("C - Extended horizon", 20, 4, 0.20),
    ("D - Extended horizon", 20, 5, 0.20),
    ("E - Smaller subscription", 10, 3, 0.00),
    ("F - Larger subscription", 25, 3, 0.00)
]


# 4. Evaluate all scenarios

for name, subscription, days, shock in scenarios:

    print("\n" + "=" * 45)
    print(name)
    print("=" * 45)

    analyse_allocation(subscription, days, shock)
