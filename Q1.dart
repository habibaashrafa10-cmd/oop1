
import 'dart:io';
class BankAcoount{
  int? accountId;
  int balance;
  BankAcoount(this.accountId,this.balance);
  BankAcoount.Noargs(): accountId=0,balance=0;

  void DepoistMoney (int amount ){

    balance += amount;
  }

  void WithDraw ( int amount){
    if (amount > balance){
      print("Insufficient balance");
    }
    else {
      balance -= amount; // Subtracts the amount from the balance
      print("Withdrawal successful");
      print("your balance after withdraw = $balance ");
    }

  }

}

void main (){
  BankAcoount bk = BankAcoount(15, 2480);
  print("How much money you want to depose ");
  int dep = int.parse(stdin.readLineSync()!);
  print("How much money you want to withdraw ");
  int wthd = int.parse(stdin.readLineSync()!);
  bk.DepoistMoney(dep);
  bk.WithDraw(wthd);

}