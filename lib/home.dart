import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';


class homePage extends StatelessWidget {
   homePage({super.key});


  final TextEditingController emailText = TextEditingController();
  final TextEditingController phonenumber = TextEditingController();
  final TextEditingController passController = TextEditingController();

  final formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBar(),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Form(
            key: formkey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
            
              children: [
                
                  
                Text('Enter your mobile number',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold
                    ),
                  ),
            
                SizedBox(height: 15,), 
            
                SizedBox(
                  height: 80,
                  child: TextFormField(
                    keyboardType: TextInputType.phone,
                    controller: phonenumber,  //ConTroller and Validator of Numberfield
                    validator: (value) {
                      if(value == null || value.isEmpty){
                        return 'Please Enter Phone NUmber';
                      }else if(value.length != 11){
                        return 'Invalid number';
                      }else{
                        return null;
                      }
                    },
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15), 
                      ),
                      suffixIcon: Icon(Icons.check_circle, color: Colors.black,),
                      hintText: 'Enter mobile Number',
                      hintStyle: TextStyle(
                        color: Color(0xffDDDADA),
                        fontSize: 14
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                          color: Colors.black,
                          width:2
                        )
                      )
                    ),
                    
                  ),
                ),
            
                Text('Enter your email',style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),),
            
                SizedBox(height: 15,),
            
                SizedBox(
                  height: 80,
                  child: TextFormField(
                    controller: emailText,  //Email Field Controller annd Validator 

                    validator: (value) {
                      if(value == null || value.isEmpty){
                        return 'Email must be filled';
                      }else{
                        return null;
                      }
                    },

                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15), 
                      ),
                      
                      hintText: 'Email',
                      hintStyle: TextStyle(
                        color: Color(0xffDDDADA),
                        fontSize: 14
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide(
                          color: Colors.black,
                          width:2
                        )
                      )
                    ),
                    
                  ),
                ),
            
                Text('Enter your password',style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),),
            
                SizedBox(height: 15,),
            
                SizedBox(
                  height: 80,
                  child: TextFormField(
                    controller: passController,
                    validator: (value) {
                      if(value == null || value.isEmpty){
                        return 'Please Enter password';
                      }else if(value.length < 8){
                        return 'At least 8 character needed';
                      }else{
                        return null;
                      }
                    },

                    obscureText: true,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15), 
                      ),
                      
                      suffixIcon: Icon(Icons.remove_red_eye,color: const Color.fromARGB(255, 158, 155, 155),),
                      hintText: 'Password',
                      hintStyle: TextStyle(
                        color: Color(0xffDDDADA),
                        fontSize: 14
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide(
                          color: Colors.black,
                          width:2
                        )
                      )
                    ),
                    
                  ),
                ),
            
                Text('Re-Enter your password',style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),),
            
                SizedBox(height: 15,),
            
                SizedBox(
                  height: 80,
                  child: TextFormField(
                    obscureText: true,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15), 
                      ),
                      
                      suffixIcon: Icon(Icons.remove_red_eye,color: const Color.fromARGB(255, 158, 155, 155),),
                      hintText: 'Re-enter Password',
                      hintStyle: TextStyle(
                        color: Color(0xffDDDADA),
                        fontSize: 14
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide(
                          color: Colors.black,
                          width:2
                        )
                      )
                    ),
                    
                  ),
                ),
            
                SizedBox(height:20),
            
                GestureDetector(
                  onTap: (){
                    if(formkey.currentState!.validate()){

                      print('Login Successfull');
                      print('Phone Number: ${phonenumber.text}');
                    }
                  },
                  child: Container(
                    alignment: Alignment.center,
                    height: 60,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(20),
                    ),
                  
                    child: Text(
                      'Sign Up',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 18
                      ),
                    ),
                  ),
                ),
              
                SizedBox(height: 20,),
            
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 50),
                      child: Text('Don\'t have an account?',
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.blueGrey,
                      ),
                      ),
                    ),
                    SizedBox(width: 4,),
                    Text('Sign in',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black
                    ),
                    ),
                  ],
                ),
            
                SizedBox(height: 10,),
            
                Padding(
                  padding: const EdgeInsets.only(left: 160),
                  child: Text('or',style: TextStyle(fontSize: 16),),
                ),
            
                SizedBox(height: 10,),
            
                Container(
                  height: 60,
                  width: double.infinity,
            
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(width: 1,color: const Color.fromARGB(255, 160, 159, 159)),
                  ),
            
                  child: Row(
                    children: [
                      SizedBox(width: 70,),
                      FaIcon(FontAwesomeIcons.google,size: 25,color: Colors.red,),
                      SizedBox(width: 10,),
                      Text('Continue with Google',
                        style: TextStyle(
                          fontSize: 16,
                        ),
                      )
                    ],
                  ),
                ),
            
                SizedBox(height: 20,),
            
                Container(
                  height: 60,
                  width: double.infinity,
            
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(width: 1,color: const Color.fromARGB(255, 160, 159, 159)),
                  ),
            
                  child: Row(
                    children: [
                      SizedBox(width: 70,),
                      Icon(Icons.apple, size: 30,),
                      SizedBox(width: 10,),
                      Text('Continue with Apple',
                        style: TextStyle(
                          fontSize: 16,
                        ),
                      )
                    ],
                  ),
                )
              
                 
                 
            
              ],
            
            ),
          ),
        ),
      ),
    );
  }

  AppBar appBar() {
    return AppBar(
      title: Text('Register',
       style: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
       ),
      ),
      centerTitle: true,
      elevation: 0.0,
    );
  }
}