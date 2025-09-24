# OrganizaGasto 💸

Um aplicativo de finanças pessoais, construído com Flutter, para ajudar você a controlar suas receitas e despesas de forma inteligente, simples e visual.

## Índice

  - [Sobre o Projeto](https://www.google.com/search?q=%23-sobre-o-projeto)
  - [✨ Funcionalidades](https://www.google.com/search?q=%23-funcionalidades)
  - [📸 Screenshots](https://www.google.com/search?q=%23-screenshots)
  - [🛠️ Tecnologias Utilizadas](https://www.google.com/search?q=%23%EF%B8%8F-tecnologias-utilizadas)
  - [🚀 Começando](https://www.google.com/search?q=%23-come%C3%A7ando)
  - [📂 Estrutura de Pastas](https://www.google.com/search?q=%23-estrutura-de-pastas)
  - [🤝 Contribuição](https://www.google.com/search?q=%23-contribui%C3%A7%C3%A3o)
  - [📄 Licença](https://www.google.com/search?q=%23-licen%C3%A7a)

## 🎯 Sobre o Projeto

O **OrganizaGasto** foi criado para oferecer uma experiência de gerenciamento financeiro descomplicada. O objetivo é permitir que qualquer pessoa, desde estudantes a profissionais, possa registrar suas movimentações financeiras, entender para onde o dinheiro está indo e planejar seu futuro financeiro com mais consciência.

O aplicativo foca em uma interface limpa, usabilidade (UX) amigável e recursos visuais que transformam dados complexos em insights fáceis de entender.

-----

## ✨ Funcionalidades

  - **📈 Registro de Transações:** Adicione receitas e despesas de forma rápida e intuitiva.
  - **🗂️ Categorias Personalizáveis:** Organize seus gastos com categorias padrão ou crie as suas próprias.
  - **📊 Relatórios Visuais:** Acompanhe a distribuição de gastos com um gráfico de pizza e veja a evolução mensal com um gráfico de barras.
  - **💰 Saldo Mensal:** Veja um resumo claro do seu desempenho financeiro a cada mês (positivo ou negativo).
  - **🏆 Metas de Economia:** Defina objetivos financeiros e acompanhe seu progresso para alcançá-los.
  - **🔔 Alertas de Limite:** Configure alertas para ser notificado quando estiver perto de exceder o orçamento de uma categoria.
  - **🎨 Temas Claro e Escuro:** Use o app com o visual que mais lhe agrada e que melhor se adapta ao seu ambiente.

-----

## 📸 Screenshots

![inicio](/print.png)

-----

## 🛠️ Tecnologias Utilizadas

Este projeto foi construído utilizando as seguintes tecnologias:

  - **[Flutter](https://flutter.dev/)**: Framework para desenvolvimento de apps multiplataforma.
  - **[Dart](https://dart.dev/)**: Linguagem de programação.
  - **[Firebase](https://firebase.google.com/)**: Plataforma de backend como serviço (BaaS).
      - **[Cloud Firestore](https://firebase.google.com/docs/firestore)**: Banco de dados NoSQL para salvar as transações.
      - **[Firebase Authentication](https://firebase.google.com/docs/auth)**: Sistema de autenticação de usuários.
      - **[Firebase Cloud Messaging](https://firebase.google.com/docs/cloud-messaging)**: Para envio de notificações e alertas.
  - **[Provider](https://pub.dev/packages/provider)**: Para gerenciamento de estado.
  - **[fl\_chart](https://pub.dev/packages/fl_chart)**: Para a criação dos gráficos interativos.
  - **[intl](https://pub.dev/packages/intl)**: Para formatação de datas e moedas.

-----

## 🚀 Começando

Para rodar este projeto localmente, siga os passos abaixo.

### Pré-requisitos

  - Você precisa ter o [Flutter SDK](https://docs.flutter.dev/get-started/install) instalado na sua máquina.
  - Um editor de código como [VS Code](https://code.visualstudio.com/) ou [Android Studio](https://developer.android.com/studio).
  - Uma conta no [Firebase](https://firebase.google.com/).

### Instalação

1.  **Clone o repositório:**

    ```sh
    git clone https://github.com/seu-usuario/organiza-gasto.git
    ```

2.  **Navegue até a pasta do projeto:**

    ```sh
    cd organiza-gasto
    ```

3.  **Instale as dependências:**

    ```sh
    flutter pub get
    ```

4.  **Configure o Firebase:**

      - Vá até o [console do Firebase](https://console.firebase.google.com/) e crie um novo projeto.
      - Siga o assistente para adicionar um aplicativo Android e/ou iOS.
      - Siga as instruções do [FlutterFire CLI](https://firebase.flutter.dev/docs/cli) para configurar seu app automaticamente. O comando principal é:
        ```sh
        flutterfire configure
        ```
      - Isso irá gerar o arquivo `firebase_options.dart` na sua pasta `lib` e garantir que seus apps estejam conectados ao projeto Firebase.

5.  **Rode o aplicativo:**

    ```sh
    flutter run
    ```

-----

## 📂 Estrutura de Pastas

O projeto está organizado da seguinte forma para manter o código limpo e escalável:

```
lib/
├── main.dart          # Ponto de entrada da aplicação
├── models/            # Modelos de dados (Transaction, Goal, etc.)
├── providers/         # Gerenciadores de estado (ThemeProvider)
├── screens/           # Telas principais (dashboard, add_transaction, etc.)
├── services/          # Lógica de negócio e comunicação com Firebase
├── theme/             # Definições dos temas claro e escuro
└── widgets/           # Widgets reutilizáveis (cards, botões, etc.)
```

-----

## 🤝 Contribuição

Contribuições são o que tornam a comunidade de código aberto um lugar incrível para aprender, inspirar e criar. Qualquer contribuição que você fizer será **muito bem-vinda**.

1.  Faça um **Fork** do projeto.
2.  Crie uma **Branch** para sua feature (`git checkout -b feature/AmazingFeature`).
3.  Faça o **Commit** de suas mudanças (`git commit -m 'Add some AmazingFeature'`).
4.  Faça o **Push** para a Branch (`git push origin feature/AmazingFeature`).
5.  Abra um **Pull Request**.

-----

## 📄 Licença

Distribuído sob a licença MIT. Veja `LICENSE` para mais informações.