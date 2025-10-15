enum Status { active, inactive, suspended }
enum AccountType { savings, current, business }
enum AccountID { A100, B102, C103, D104 }

class BankAccount {
    // TODO
    AccountType accountType;
    double balance;
    Status status;
    AccountID accountId;
    BankAccount(this.accountType, this.balance, this.status, this.accountId);

    double getBalance(){
      return balance;
    }
    void withdraw(double amount){
      if(amount <= balance){
        balance -= amount;
        print('Successfully with $amount from account $accountId');
      }
      else{
        print('Amount is not balance');
      }
    }

    void credit(double amount){
      balance += amount;
      print('Successfully $amount to account $accountId');
    }
}

class Bank {
    // TODO
    AccountID accountId;
    String name;
    String address;
    int contactNumber;
    String email;
    Bank({required this.accountId, required this.address, required this.contactNumber, required this.email, required this.name});

//sorry teacher this one i really don't understand. that why i need ai to help me
    BankAccount createAccount(String accountId, String accountOwner){
      AccountID? accId = AccountID.values.firstWhere(
        (e) => e.toString().split('.').last == accountId,
        orElse: () => throw Exception('Account with ID $accountId does not exist!'),
      );
      // For simplicity, always create a new account with zero balance, active status, and savings type
      BankAccount newAccount = BankAccount(AccountType.savings, 0.0, Status.active, accId);
      print('$accountId is owned by $accountOwner');
      return newAccount;
    }
}


void main() {

  Bank myBank = Bank(name:  "CADT Bank", accountId: AccountID.A100, address: 'National Road 2', contactNumber: 012234567, email:'ronanKonKhmer@gmail.com' );
  BankAccount ronanAccount = myBank.createAccount('A100', 'Ronan');

  print('Balance Currently: ${ronanAccount.balance}'); // Balance: $0
  ronanAccount.credit(100);
  print('Ronan has ${ronanAccount.balance}'); // Balance: $100
  ronanAccount.withdraw(50);
  print('Ronan has ${ronanAccount.balance}'); // Balance: $50

  try {
    ronanAccount.withdraw(75); // This will throw an exception
  } catch (e) {
    print(e); // Output: Insufficient balance for withdrawal!
  }

  try {
  myBank.createAccount('100', 'Honlgy'); // This will throw an exception
  } catch (e) {
    print(e); // Output: Account with ID 100 already exists!
  }
}
