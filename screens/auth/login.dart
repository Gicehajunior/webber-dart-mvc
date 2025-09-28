import 'package:universal_html/html.dart';

DivElement buildLoginView() {
  DivElement container = DivElement();
  container.id = 'login-view';
  container.innerHtml = """
    <h2>Login</h2>
    <input type='text' id='username' placeholder='Username'/>
    <input type='password' id='password' placeholder='Password'/>
    <button id='login-btn'>Login</button>
  """;

  // Add event listener
  container.querySelector('#login-btn')?.onClick.listen((_) {
    window.alert("Login clicked!");
  });

  return container;
}
