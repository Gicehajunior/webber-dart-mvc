import 'package:universal_html/html.dart';
import 'screens/auth/login.dart'; 

void main() {
  DivElement root = querySelector('#root') as DivElement;

  DivElement loginView = buildLoginView(); 

  root.append(loginView); 

  loginView.style.display = 'block'; 

  querySelector('#login-btn')?.onClick.listen((_) {
    loginView.style.display = 'none'; 
  });
}
