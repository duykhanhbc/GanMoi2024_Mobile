import 'package:dichvukhanghang/controllers/login.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController userCtl = TextEditingController();
  TextEditingController passCtl = TextEditingController();
  LoginController loginCtl = Get.put(LoginController());
  final _key = GlobalKey<FormState>();
  @override
  void dispose() {
    super.dispose();
    userCtl.dispose();
    passCtl.dispose();
  }
  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      body: SafeArea(
          child: GestureDetector(
            onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
            child: SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: size.height*0.3,
                     alignment: Alignment.center,
                        child:  Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children:  const [
                              Text(
                                "Phần Mềm Quản Lý",
                                style: TextStyle(fontSize: 30.0,fontWeight: FontWeight.bold),),
                              Text(
                                "Dịch Vụ Cấp Nước",
                                style: TextStyle(fontSize: 30.0,fontWeight: FontWeight.bold),),

                            ]
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.only(top: size.height*0.075,left: 20.0,),
                        child: const Text(
                          'LOGGIN',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30.0),
                        ),
                      ),
                      _formLogin(),
                      Container(
                        padding: const EdgeInsets.only(left: 20.0),
                        child: Obx(
                              () => Text(
                            loginCtl.isValidatorStatusLoginActive(),
                            style: const TextStyle(color: Colors.red),
                          ),
                        ),
                      ),
                      _buttonLogin(size, context),
                    ],
                  ),
                )),
          ),
    );
  }

  Form _formLogin() {
    return Form(
      key: _key,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextFormField(
              controller: userCtl,
              decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.person),
                  hintText: "UserName",
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15.0))),
              validator: (value) => loginCtl.validatorUserName(value),
            ),
            const SizedBox(
              height: 30,
            ),
            Obx(
                  () => TextFormField(
                controller: passCtl,
                obscureText: loginCtl.isObscurePassword.value,
                decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.lock_open),
                    suffixIcon: IconButton(
                      icon: Icon(loginCtl.isObscurePassword.value
                          ? Icons.visibility
                          : Icons.visibility_off),
                      onPressed: () {
                        loginCtl.isObscurePasswordActive();
                      },
                    ),
                    hintText: "Password",
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15.0))),
              ),
            )
          ],
        ),
      ),
    );
  }

  Padding _buttonLogin(Size size, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      child: SizedBox(
        width: size.width,
        height: 50,
        child: ElevatedButton(
          onPressed: () {
            if (_key.currentState!.validate()) {
              loginCtl.isLogginAppActive(
                  context,
                  userCtl.text.toString(),
                  passCtl.text.toString());
            }
          },
          child: const Text("Login"),
        ),
      ),
    );
  }
}