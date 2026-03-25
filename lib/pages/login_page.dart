import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            "lib/src/background.png",
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
          Center(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                child: Container(
                  padding: EdgeInsets.all(25),
                  width: size.width * 0.7,
                  height: 400,
                  decoration: BoxDecoration(color: Colors.white.withAlpha(40)),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 45),
                    child: Column(
                      children: [
                        //Título LOGIN
                        Text(
                          "LOGIN",
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        //Espaço
                        SizedBox(height: 30),

                        //Email
                        TextFormField(
                          decoration: InputDecoration(
                            label: Padding(
                              padding: const EdgeInsets.only(left: 20),
                              child: Text(
                                "Email",
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                            suffixIcon: Icon(Icons.email_outlined),
                            isDense: true,
                          ),
                        ),

                        //Espaço
                        SizedBox(height: 15),

                        //Senha
                        CustomTextField(),

                        //Esqueceu a senha
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text("Esqueceu a"),
                            TextButton(
                              style: ButtonStyle(
                                padding: WidgetStatePropertyAll(
                                  EdgeInsets.all(1),
                                ),
                              ),
                              onPressed: () {},
                              child: Text(
                                "senha?",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ],
                        ),

                        //Lembrar acesso
                        LembrarCheckBox(),

                        //Expansão
                        Expanded(child: SizedBox()),

                        //Botão Login
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color.fromARGB(
                                  255,
                                  49,
                                  107,
                                  155,
                                ),
                              ),
                              onPressed: () {},
                              child: Text(
                                "Login",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),

                        //Espaço
                        SizedBox(height: 10),

                        //Não tem uma conta / Registrar
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Não tem uma conta?",
                              style: TextStyle(color: Colors.white),
                            ),
                            TextButton(
                              style: ButtonStyle(
                                padding: WidgetStatePropertyAll(
                                  EdgeInsets.all(1),
                                ),
                              ),
                              onPressed: () {},
                              child: Text(
                                "Registrar",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class LembrarCheckBox extends StatelessWidget {
  LembrarCheckBox({super.key});

  RxBool lembrar = false.obs;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Obx(
          () => Checkbox(
            value: lembrar.value,
            onChanged: (q) {
              lembrar.value = q ?? false;
            },
          ),
        ),
        SizedBox(width: 2),
        Text("Manter conectado", style: TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }
}

class CustomTextField extends StatelessWidget {
  CustomTextField({super.key});

  RxBool visibility = false.obs;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => TextFormField(
        obscureText: visibility.value,
        decoration: InputDecoration(
          label: Padding(
            padding: const EdgeInsets.only(left: 20),
            child: Text("Senha", style: TextStyle(fontWeight: FontWeight.bold)),
          ),
          suffixIcon: IconButton(
            onPressed: () {
              visibility.value = !visibility.value;
            },
            icon: Icon(
              visibility.value
                  ? Icons.visibility_outlined
                  : Icons.visibility_off_outlined,
            ),
          ),

          isDense: true,
        ),
      ),
    );
  }
}
