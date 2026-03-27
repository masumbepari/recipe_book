import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<StatefulWidget> createState() {
    return _LoginPageState();
  }

}

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Login'),
      ),
      body: SafeArea(child: _buildUI()),
    );
  }
Widget _buildUI(){
   return SizedBox(
    width: MediaQuery.sizeOf(context).width,
     child: Column(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        _title(),
        _loginForm(),
        _loginButton()
      ],
     ),
   );
}
Widget _title(){
  return Text("Recipe Book", 
    style: TextStyle(
    fontSize:35, 
    fontWeight: FontWeight.w300),);
}
Widget _loginForm(){
  return SizedBox(
    width: MediaQuery.sizeOf(context).width*0.90,
    height: MediaQuery.sizeOf(context).height*0.30,
    child: Form(child:
     Column(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        TextFormField(
          decoration: const InputDecoration(
            label: Text("Email"),
            prefixIcon: Icon(Icons.email),
            border: OutlineInputBorder()
          ),
        ),
        TextFormField(
          decoration: const InputDecoration(
            label: Text("Password"),
            prefixIcon: Icon(Icons.lock),
            border: OutlineInputBorder()
          ),
        )
      ],
     )
     ),
    

  );
}
Widget _loginButton(){
  return SizedBox(
    width: MediaQuery.sizeOf(context).width*0.60,
    height: 50,
    child: ElevatedButton(onPressed: (){},
    style:ElevatedButton.styleFrom(
      backgroundColor: Colors.deepOrangeAccent,
    ) , 
    child: const Text("Login", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black)),
    ),
  );
}

}