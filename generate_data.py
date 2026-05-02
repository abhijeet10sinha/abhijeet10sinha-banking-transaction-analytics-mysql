import csv
import random
import os
from datetime import datetime, timedelta

# --------------------------------------------------
# PROJECT FOLDER SETUP
# --------------------------------------------------

# Get the folder location where this Python file is saved
BASE_DIR = os.path.dirname(os.path.abspath(__file__))

# Create/use the "data" folder inside the same project folder
DATA_DIR = os.path.join(BASE_DIR, "data")

# Create the data folder if it does not already exist
os.makedirs(DATA_DIR, exist_ok=True)

# This makes sure the generated data remains the same every time we run the file
random.seed(42)

# --------------------------------------------------
# SAMPLE VALUES
# --------------------------------------------------

cities = [
    ("Kolkata", "West Bengal"),
    ("Delhi", "Delhi"),
    ("Mumbai", "Maharashtra"),
    ("Bangalore", "Karnataka"),
    ("Chennai", "Tamil Nadu"),
    ("Hyderabad", "Telangana"),
    ("Pune", "Maharashtra"),
    ("Jaipur", "Rajasthan"),
    ("Lucknow", "Uttar Pradesh"),
    ("Ahmedabad", "Gujarat")
]

first_names = [
    "Abhijeet", "Amit", "Priya", "Rahul", "Sneha", "Arjun", "Neha", "Rohit", "Pooja",
    "Karan", "Anjali", "Vikram", "Simran", "Sourav", "Riya", "Abhishek",
    "Ishita", "Manish", "Tanya", "Deepak", "Nisha"
]

last_names = [
    "Sinha", "Sharma", "Singh", "Verma", "Das", "Mehta", "Kumar", "Gupta",
    "Roy", "Chatterjee", "Patel", "Yadav", "Mishra", "Khan"
]

account_types = ["Savings", "Current", "Salary"]
account_statuses = ["Active", "Active", "Active", "Inactive", "Closed"]

transaction_types = ["Debit", "Credit"]
payment_modes = ["UPI", "ATM", "Net Banking", "Card", "Bank Transfer"]
channels = ["Mobile Banking", "Internet Banking", "ATM", "Branch", "POS"]

merchant_categories = [
    "Groceries", "Shopping", "Travel", "Bills", "Food", "Fuel",
    "Entertainment", "Healthcare", "Education", "Transfer"
]

loan_types = ["Personal Loan", "Home Loan", "Car Loan", "Education Loan", "Business Loan"]
loan_statuses = ["Active", "Closed", "Defaulted"]
risk_levels = ["Low", "Medium", "High", "Critical"]

# --------------------------------------------------
# HELPER FUNCTIONS
# --------------------------------------------------

# This function creates a random date between two dates
def random_date(start_date, end_date):
    start = datetime.strptime(start_date, "%Y-%m-%d")
    end = datetime.strptime(end_date, "%Y-%m-%d")

    total_days = (end - start).days
    random_days = random.randint(0, total_days)

    return start + timedelta(days=random_days)


# This function creates a random time
def random_time():
    hour = random.randint(0, 23)
    minute = random.randint(0, 59)
    second = random.randint(0, 59)

    return f"{hour:02d}:{minute:02d}:{second:02d}"


# --------------------------------------------------
# 1. CREATE branches.csv
# --------------------------------------------------

with open(os.path.join(DATA_DIR, "branches.csv"), "w", newline="") as file:
    writer = csv.writer(file)

    writer.writerow([
        "branch_id",
        "branch_name",
        "city",
        "state",
        "manager_name",
        "opened_date"
    ])

    for branch_id in range(1, 26):
        city, state = random.choice(cities)
        manager_name = random.choice(first_names) + " " + random.choice(last_names)
        opened_date = random_date("2010-01-01", "2022-12-31").date()

        writer.writerow([
            branch_id,
            f"{city} Branch {branch_id}",
            city,
            state,
            manager_name,
            opened_date
        ])


# --------------------------------------------------
# 2. CREATE customers.csv
# --------------------------------------------------

with open(os.path.join(DATA_DIR, "customers.csv"), "w", newline="") as file:
    writer = csv.writer(file)

    writer.writerow([
        "customer_id",
        "customer_name",
        "age",
        "gender",
        "city",
        "state",
        "signup_date",
        "customer_segment"
    ])

    for customer_id in range(1, 1001):
        customer_name = random.choice(first_names) + " " + random.choice(last_names)
        age = random.randint(18, 70)
        gender = random.choice(["Male", "Female"])
        city, state = random.choice(cities)
        signup_date = random_date("2018-01-01", "2024-12-31").date()

        if age < 30:
            customer_segment = "Young Adult"
        elif age <= 50:
            customer_segment = "Adult"
        else:
            customer_segment = "Senior"

        writer.writerow([
            customer_id,
            customer_name,
            age,
            gender,
            city,
            state,
            signup_date,
            customer_segment
        ])


# --------------------------------------------------
# 3. CREATE accounts.csv
# --------------------------------------------------

with open(os.path.join(DATA_DIR, "accounts.csv"), "w", newline="") as file:
    writer = csv.writer(file)

    writer.writerow([
        "account_id",
        "customer_id",
        "branch_id",
        "account_type",
        "balance",
        "account_status",
        "opened_date"
    ])

    for account_id in range(1, 1201):
        customer_id = random.randint(1, 1000)
        branch_id = random.randint(1, 25)
        account_type = random.choice(account_types)
        balance = round(random.uniform(1000, 500000), 2)
        account_status = random.choice(account_statuses)
        opened_date = random_date("2018-01-01", "2024-12-31").date()

        writer.writerow([
            account_id,
            customer_id,
            branch_id,
            account_type,
            balance,
            account_status,
            opened_date
        ])


# --------------------------------------------------
# 4. CREATE transactions.csv
# --------------------------------------------------

high_risk_transaction_ids = []

with open(os.path.join(DATA_DIR, "transactions.csv"), "w", newline="") as file:
    writer = csv.writer(file)

    writer.writerow([
        "transaction_id",
        "account_id",
        "transaction_type",
        "amount",
        "transaction_date",
        "transaction_time",
        "payment_mode",
        "transaction_channel",
        "location",
        "merchant_category"
    ])

    for transaction_id in range(1, 10001):
        account_id = random.randint(1, 1200)
        transaction_type = random.choice(transaction_types)

        # 8% transactions will be high-value transactions
        if random.random() < 0.08:
            amount = round(random.uniform(75000, 500000), 2)
            high_risk_transaction_ids.append(transaction_id)
        else:
            amount = round(random.uniform(100, 50000), 2)

        transaction_date = random_date("2023-01-01", "2025-12-31").date()
        transaction_time = random_time()
        payment_mode = random.choice(payment_modes)
        transaction_channel = random.choice(channels)
        city, state = random.choice(cities)
        merchant_category = random.choice(merchant_categories)

        writer.writerow([
            transaction_id,
            account_id,
            transaction_type,
            amount,
            transaction_date,
            transaction_time,
            payment_mode,
            transaction_channel,
            city,
            merchant_category
        ])


# --------------------------------------------------
# 5. CREATE loans.csv
# --------------------------------------------------

with open(os.path.join(DATA_DIR, "loans.csv"), "w", newline="") as file:
    writer = csv.writer(file)

    writer.writerow([
        "loan_id",
        "customer_id",
        "branch_id",
        "loan_type",
        "loan_amount",
        "interest_rate",
        "loan_status",
        "issue_date",
        "tenure_months"
    ])

    for loan_id in range(1, 401):
        customer_id = random.randint(1, 1000)
        branch_id = random.randint(1, 25)
        loan_type = random.choice(loan_types)
        loan_amount = round(random.uniform(50000, 5000000), 2)
        interest_rate = round(random.uniform(7.0, 15.0), 2)
        loan_status = random.choice(loan_statuses)
        issue_date = random_date("2020-01-01", "2025-12-31").date()
        tenure_months = random.choice([12, 24, 36, 48, 60, 120, 180, 240])

        writer.writerow([
            loan_id,
            customer_id,
            branch_id,
            loan_type,
            loan_amount,
            interest_rate,
            loan_status,
            issue_date,
            tenure_months
        ])


# --------------------------------------------------
# 6. CREATE fraud_flags.csv
# --------------------------------------------------

fraud_reasons = [
    "High-value transaction",
    "Late-night transaction",
    "Unusual location",
    "Multiple high-value transactions",
    "Suspicious ATM withdrawal",
    "Large transfer through net banking"
]

# Choose 250 high-value transactions as fraud/suspicious flags
selected_transactions = random.sample(high_risk_transaction_ids, 250)

with open(os.path.join(DATA_DIR, "fraud_flags.csv"), "w", newline="") as file:
    writer = csv.writer(file)

    writer.writerow([
        "flag_id",
        "transaction_id",
        "flag_reason",
        "risk_level",
        "flagged_date"
    ])

    for flag_id, transaction_id in enumerate(selected_transactions, start=1):
        flag_reason = random.choice(fraud_reasons)
        risk_level = random.choice(risk_levels)
        flagged_date = random_date("2023-01-01", "2025-12-31").date()

        writer.writerow([
            flag_id,
            transaction_id,
            flag_reason,
            risk_level,
            flagged_date
        ])


# --------------------------------------------------
# FINAL MESSAGE
# --------------------------------------------------

print(f"CSV files generated successfully inside: {DATA_DIR}")