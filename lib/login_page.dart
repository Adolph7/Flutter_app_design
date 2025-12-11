import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ButtonStyle _styleButton = ElevatedButton.styleFrom(
      backgroundColor: Colors.blue,
      foregroundColor: Colors.white,
      padding: EdgeInsets.symmetric(horizontal: 120),
      textStyle: TextStyle(
        color: Colors.white,
        fontSize: 25,
        fontWeight: FontWeight.bold
      )
    );
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Stack(
            children: [
              SizedBox(
                height: MediaQuery.of(context).size.height,
                width: MediaQuery.of(context).size.width,
                child: Image(
                  image: AssetImage('assets/images/imaj.jpg'), 
                  fit: BoxFit.cover,
                ),

              ),
              Positioned(
                top: 100,
                left: 150,
                child: Text(
                  'Login',
                 style: TextStyle(
                  color: Colors.white,
                  fontSize: 45,
                  fontWeight: FontWeight.bold
                 ),
                )
              ),
              Positioned(
                top: 200,
                left: 40,
                child: Column(
                  children: [
                    UserTextField(),
                    SizedBox(height: 30,),
                    PasswordTextField(),
                    SizedBox(height: 50,),
                    ElevatedButton(
                      style: _styleButton,
                      onPressed: (){
                        //do something
                      }, 
                      child: Text('Login',),
                      
                    ),
                    SizedBox(height: 0,),
                    Padding(
                      padding: EdgeInsetsGeometry.all(50),
                      child: Text(
                        'Forget you Password click Here.',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white
                        ),
                      ),
                    ),
                    SizedBox(height: 15,),
                    Row(
                      children: [
                        Container(
                          width: 100,
                          height: 3,
                          color: Colors.amber,
                        ),
                        Text(' Or connect with ',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white
                          )
                        ),
                        Container(
                          width: 100,
                          height: 3,
                          color: Colors.amber,
                        ),
                      ],
                    ),
                     SizedBox(height: 65,),
                    Row(
                      children: [
                            Container(
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: Colors.blue,
                                borderRadius: BorderRadius.circular(35)
                              
                              ),
                              height: 42,
                              width: 120,
                              child: Text('Facebook',
                              style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.white
                            ),
                              ),
                            ),
                            SizedBox(width: 18,),
                             Container(
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: Colors.purpleAccent,
                                borderRadius: BorderRadius.circular(35)
                              
                              ),
                              height: 42,
                              width: 120,
                              child: Text('Twitter',
                              style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.white
                            ),
                              ),
                            ),
                      ],
                    ),
                    SizedBox(height: 20,),
                    Padding(
                      padding: EdgeInsetsGeometry.all(50),
                      child: Text(
                        'If you don\' account click Here.',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white
                        ),
                      ),
                    ),
                  ],
                )
              )
            ],
          )
        ],
      ),
    );
  }

  Container PasswordTextField() {
    return Container(
                  width: 300,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(35)
                  ),
                  child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Icon(Icons.person),
                      ),
                      Expanded(
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: 'Enter your Passeword...',
                            border: InputBorder.none
                          ),
                        )
                      )
                    ],
                  ),
                );
  }

  Container UserTextField() {
    return Container(
                    width: 300,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(35)
                    ),
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Icon(Icons.person),
                        ),
                        Expanded(
                          child: TextField(
                            decoration: InputDecoration(
                              hintText: 'Enter your email...',
                              border: InputBorder.none
                            ),
                          )
                        )
                      ],
                    ),
                  );
  }
}
