import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool hidePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _buildBackground(),
    );
  }
  final _formKey = GlobalKey<FormState>();
  
  get EmailValidator => null;
  Widget _buildPanel(){
    return Container(
      constraints: BoxConstraints(maxWidth: 600),
      padding: EdgeInsets.all(8),
      alignment: Alignment.center,
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            _buildEmailField(),
            _buildPasswordField(),
            _buildLoginButton(),
          ],
        ),
      ),
    );
  }

  // 🔹 Background + Center Form
  Widget _buildBackground() {
    final bg =
        "https://t3.ftcdn.net/jpg/04/33/72/40/360_F_433724006_Kv2UN9hyTvQRiU30z9tAXWJ3RoUz2WqC.jpg";

    return Container(
      alignment: Alignment.center,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: NetworkImage(bg),
          fit: BoxFit.cover,
        ),
      ),
      child: _buildEmailField(),
    );
  }

  // 🔹 Login Form
  Widget _buildEmailField() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: TextFormField(
        controller: _emailController,
        decoration: InputDecoration(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          prefix: Icon( Icons.email),
          hintText: "Enter your email",
        ),
        keyboardType: TextInputType.emailAddress,
        textInputAction: TextInputAction.next,
        validator: (text) {
          if(text!.isEmpty){
            return "Email cannot be blank";
          }
          else if(EmailValidator.validate(text) == false){
            return "Please enter a valid email";
          }
        },
      ),
    );
  }

Widget _buildPasswordField() {
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child:TextFormField(
      controller: _passwordController,
      decoration: InputDecoration(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        prefix: Icon( Icons.key),
        hintText: "Enter your password",
        suffixIcon: IconButton(
          icon: Icon(hidePassword ? Icons.visibility_off : Icons.visibility),
          onPressed: () {
            setState(() {
              hidePassword = !hidePassword;
            });
          },
        ),
      ),
      obscureText: hidePassword,
      validator: (text){
        if(text!.isEmpty){
          return "Password cannot be blank";
        }
        else if(text.length < 6){
          return "Password must be at least 6 characters";
        }
        return null;
      },
    ) ,
  );
}
Widget _buildLoginButton() {
  return Padding(
    padding: const EdgeInsets.all(8),
    child: SizedBox(
      width: double.maxFinite,
      child: ElevatedButton(
        onPressed: () {
          if(_formKey.currentState!.validate()){
            // Perform login action
          }
        },
        child: Text("Login"),
      ),
    ),
  );
}
}