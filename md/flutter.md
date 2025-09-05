Anotações das aulas FTEAM

    - O flutter possui 3 tipos de widgets, O StatelessWidget, StatefulWidget, InheritedWidget. Os mais utilizados no dia a dia são StatelessWidget e StatefulWidget. 
        O StatelessWidget é um widget que não possui estado, ou seja, não realiza alterações na tela, é estático e é utilziado para telas que não vão alterar seu estado enquanto a aplicação estiver rodando. Já o StatefulWidget, é um widget que possui estado, ou seja, é composto por estruturas que conseguem gerenciar o estado da tela, realizado alterações na tela enquanto a aplicação estiver ativa. (Olhar arquivo widgets.dart).

    Widgets mais comumente utilizados: Container, Column, Row, Stack, InkWell, Text, Scaffold.
    Column: Trabalha empilhando Widgets na tela. (vertical).
    Row: Coloca os elementos na horizontal. 
    InkWell: É usado para ação. Transforma componentes em botões clicáveis.
    Text: Escrita de textos.
    Stack: Trabalha com sobreposição, camadas.
    Scaffold: (andaime), Já traz os themekit da google para ser utilizado na tela. 
    OBS: Uma row, e uma column são por natureza é uma lista do tipo Widget chamada de children, e essa lista tem que ser implementada obrigatóriamente para que dê certo.
    