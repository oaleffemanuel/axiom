import 'dart:math';

class QuoteItem {
  final String id;
  final Map<String, String> _text;
  final String author;

  const QuoteItem({
    required this.id,
    required Map<String, String> text,
    required this.author,
  }) : _text = text;

  String text(dynamic lang) {
    return _text[lang.code] ?? _text['EN']!;
  }
}

const List<QuoteItem> quoteBank = [
  QuoteItem(
    id: 'aristotle_01',
    text: {
      'EN': 'We are what we repeatedly do. Excellence is a habit.',
      'PT': 'Somos o que fazemos repetidamente. A excelência é um hábito.',
      'ES': 'Somos lo que hacemos repetidamente. La excelencia es un hábito.',
      'IT': 'Siamo ciò che facciamo ripetutamente. L\'eccellenza è un\'abitudine.',
    },
    author: 'Aristotle',
  ),
  QuoteItem(
    id: 'aristotle_02',
    text: {
      'EN': 'The roots of education are bitter, but the fruit is sweet.',
      'PT': 'As raízes da educação são amargas, mas o fruto é doce.',
      'ES': 'Las raíces de la educación son amargas, pero el fruto es dulce.',
      'IT': 'Le radici dell\'educazione sono amare, ma il frutto è dolce.',
    },
    author: 'Aristotle',
  ),
  QuoteItem(
    id: 'aristotle_03',
    text: {
      'EN': 'Knowing yourself is the beginning of all wisdom.',
      'PT': 'Conhecer a si mesmo é o princípio de toda sabedoria.',
      'ES': 'Conocerse a uno mismo es el principio de toda sabiduría.',
      'IT': 'Conoscere se stessi è l\'inizio di ogni saggezza.',
    },
    author: 'Aristotle',
  ),
  QuoteItem(
    id: 'aristotle_04',
    text: {
      'EN': 'The more you know, the more you realize you do not know.',
      'PT': 'Quanto mais você sabe, mais percebe que não sabe.',
      'ES': 'Cuanto más sabes, más te das cuenta de que no sabes.',
      'IT': 'Più sai, più ti rendi conto di non sapere.',
    },
    author: 'Aristotle',
  ),
  QuoteItem(
    id: 'euclid_01',
    text: {
      'EN': 'There is no royal road to geometry.',
      'PT': 'Não há caminho real para a geometria.',
      'ES': 'No hay camino real hacia la geometría.',
      'IT': 'Non c\'è strada reale per la geometria.',
    },
    author: 'Euclid',
  ),
  QuoteItem(
    id: 'seneca_01',
    text: {
      'EN': 'It is not that we have a short time to live, but that we waste much of it.',
      'PT': 'Não é que temos pouco tempo, mas que desperdiçamos muito dele.',
      'ES': 'No es que tengamos poco tiempo, sino que desperdiciamos mucho de él.',
      'IT': 'Non è che abbiamo poco tempo, ma che ne sprechiamo molto.',
    },
    author: 'Seneca',
  ),
  QuoteItem(
    id: 'seneca_02',
    text: {
      'EN': 'Luck is what happens when preparation meets opportunity.',
      'PT': 'Sorte é o que acontece quando a preparação encontra a oportunidade.',
      'ES': 'La suerte es lo que ocurre cuando la preparación encuentra la oportunidad.',
      'IT': 'La fortuna è ciò che accade quando la preparazione incontra l\'opportunità.',
    },
    author: 'Seneca',
  ),
  QuoteItem(
    id: 'seneca_03',
    text: {
      'EN': 'Difficulties strengthen the mind, as labor does the body.',
      'PT': 'As dificuldades fortalecem a mente, assim como o trabalho fortalece o corpo.',
      'ES': 'Las dificultades fortalecen la mente, como el trabajo fortalece el cuerpo.',
      'IT': 'Le difficoltà rafforzano la mente, come il lavoro rafforza il corpo.',
    },
    author: 'Seneca',
  ),
  QuoteItem(
    id: 'seneca_04',
    text: {
      'EN': 'While we hesitate, life is running away.',
      'PT': 'Enquanto hesitamos, a vida escapa.',
      'ES': 'Mientras dudamos, la vida se escapa.',
      'IT': 'Mentre esitiamo, la vita fugge.',
    },
    author: 'Seneca',
  ),
  QuoteItem(
    id: 'plato_01',
    text: {
      'EN': 'The beginning is the most important part of the work.',
      'PT': 'O começo é a parte mais importante do trabalho.',
      'ES': 'El principio es la parte más importante del trabajo.',
      'IT': 'L\'inizio è la parte più importante del lavoro.',
    },
    author: 'Plato',
  ),
  QuoteItem(
    id: 'plato_02',
    text: {
      'EN': 'An unexamined life is not worth living.',
      'PT': 'Uma vida sem reflexão não vale a pena ser vivida.',
      'ES': 'Una vida sin examen no vale la pena vivirla.',
      'IT': 'Una vita senza riflessione non vale la pena di essere vissuta.',
    },
    author: 'Plato',
  ),
  QuoteItem(
    id: 'marcus_aurelius_01',
    text: {
      'EN': 'Waste no more time arguing what a good man should be. Be one.',
      'PT': 'Não perca mais tempo discutindo o que um homem bom deveria ser. Seja um.',
      'ES': 'No pierdas más tiempo discutiendo qué debe ser un buen hombre. Sé uno.',
      'IT': 'Non perdere più tempo a discutere cosa dovrebbe essere un uomo buono. Sii uno.',
    },
    author: 'Marcus Aurelius',
  ),
  QuoteItem(
    id: 'marcus_aurelius_02',
    text: {
      'EN': 'The impediment to action advances action. What stands in the way becomes the way.',
      'PT': 'O impedimento à ação impulsiona a ação. O que está no caminho torna-se o caminho.',
      'ES': 'El impedimento a la acción impulsa la acción. Lo que obstaculiza se vuelve el camino.',
      'IT': 'L\'impedimento all\'azione fa avanzare l\'azione. Ciò che ostacola diventa la via.',
    },
    author: 'Marcus Aurelius',
  ),
  QuoteItem(
    id: 'marcus_aurelius_03',
    text: {
      'EN': 'You have power over your mind, not outside events.',
      'PT': 'Você tem poder sobre sua mente, não sobre eventos externos.',
      'ES': 'Tienes poder sobre tu mente, no sobre eventos externos.',
      'IT': 'Hai potere sulla tua mente, non sugli eventi esterni.',
    },
    author: 'Marcus Aurelius',
  ),
  QuoteItem(
    id: 'pascal_01',
    text: {
      'EN': 'All of man\'s troubles come from not sitting quietly in a room.',
      'PT': 'Todos os problemas do homem vêm de não conseguir sentar quieto em um quarto.',
      'ES': 'Todos los problemas del hombre vienen de no sentarse tranquilo en una habitación.',
      'IT': 'Tutti i problemi dell\'uomo derivano dal non saper stare seduto in silenzio in una stanza.',
    },
    author: 'Pascal',
  ),
  QuoteItem(
    id: 'pascal_02',
    text: {
      'EN': 'The heart has its reasons which reason does not know.',
      'PT': 'O coração tem razões que a própria razão desconhece.',
      'ES': 'El corazón tiene razones que la razón no conoce.',
      'IT': 'Il cuore ha le sue ragioni che la ragione non conosce.',
    },
    author: 'Pascal',
  ),
  QuoteItem(
    id: 'newton_01',
    text: {
      'EN': 'If I have seen further, it is by standing on the shoulders of giants.',
      'PT': 'Se enxerguei mais longe, foi por estar sobre os ombros de gigantes.',
      'ES': 'Si he visto más lejos, es porque estoy sobre los hombros de gigantes.',
      'IT': 'Se ho visto più lontano, è perché stavo sulle spalle di giganti.',
    },
    author: 'Newton',
  ),
  QuoteItem(
    id: 'newton_02',
    text: {
      'EN': 'What we know is a drop; what we do not know is an ocean.',
      'PT': 'O que sabemos é uma gota; o que não sabemos é um oceano.',
      'ES': 'Lo que sabemos es una gota; lo que no sabemos es un océano.',
      'IT': 'Ciò che sappiamo è una goccia; ciò che non sappiamo è un oceano.',
    },
    author: 'Newton',
  ),
  QuoteItem(
    id: 'gauss_01',
    text: {
      'EN': 'It is not knowledge, but the act of learning that grants the greatest enjoyment.',
      'PT': 'Não é o conhecimento, mas o ato de aprender que proporciona o maior prazer.',
      'ES': 'No es el conocimiento, sino el acto de aprender lo que otorga el mayor placer.',
      'IT': 'Non è la conoscenza, ma l\'atto di apprendere che dà il massimo piacere.',
    },
    author: 'Gauss',
  ),
  QuoteItem(
    id: 'gauss_02',
    text: {
      'EN': 'Few, but ripe.',
      'PT': 'Poucos, mas maduros.',
      'ES': 'Pocos, pero maduros.',
      'IT': 'Pochi, ma maturi.',
    },
    author: 'Gauss',
  ),
  QuoteItem(
    id: 'davinci_01',
    text: {
      'EN': 'Learning never exhausts the mind.',
      'PT': 'Aprender nunca esgota a mente.',
      'ES': 'Aprender nunca agota la mente.',
      'IT': 'Imparare non esaurisce mai la mente.',
    },
    author: 'Leonardo da Vinci',
  ),
  QuoteItem(
    id: 'davinci_02',
    text: {
      'EN': 'Simplicity is the ultimate sophistication.',
      'PT': 'A simplicidade é a sofisticação suprema.',
      'ES': 'La simplicidad es la máxima sofisticación.',
      'IT': 'La semplicità è l\'estrema sofisticazione.',
    },
    author: 'Leonardo da Vinci',
  ),
  QuoteItem(
    id: 'davinci_03',
    text: {
      'EN': 'Study without desire spoils the memory.',
      'PT': 'Estudar sem desejo prejudica a memória.',
      'ES': 'Estudiar sin deseo arruina la memoria.',
      'IT': 'Studiare senza desiderio rovina la memoria.',
    },
    author: 'Leonardo da Vinci',
  ),
  QuoteItem(
    id: 'archimedes_01',
    text: {
      'EN': 'Give me a place to stand, and I shall move the earth.',
      'PT': 'Dê-me um ponto de apoio e moverei a Terra.',
      'ES': 'Dame un punto de apoyo y moveré la Tierra.',
      'IT': 'Datemi un punto d\'appoggio e solleverò il mondo.',
    },
    author: 'Archimedes',
  ),
  QuoteItem(
    id: 'pythagoras_01',
    text: {
      'EN': 'Be silent, or say something better than silence.',
      'PT': 'Fique em silêncio, ou diga algo melhor que o silêncio.',
      'ES': 'Permanece en silencio, o di algo mejor que el silencio.',
      'IT': 'Taci, o di qualcosa di meglio del silenzio.',
    },
    author: 'Pythagoras',
  ),
  QuoteItem(
    id: 'pythagoras_02',
    text: {
      'EN': 'No one is free who has not obtained the empire of himself.',
      'PT': 'Ninguém é livre se não conquistou o domínio de si mesmo.',
      'ES': 'Nadie es libre si no ha obtenido el dominio de sí mismo.',
      'IT': 'Nessuno è libero se non ha ottenuto il dominio di se stesso.',
    },
    author: 'Pythagoras',
  ),
  QuoteItem(
    id: 'epictetus_01',
    text: {
      'EN': 'No man is free who is not master of himself.',
      'PT': 'Ninguém é livre se não é mestre de si mesmo.',
      'ES': 'Ningún hombre es libre si no es dueño de sí mismo.',
      'IT': 'Nessun uomo è libero se non è padrone di se stesso.',
    },
    author: 'Epictetus',
  ),
  QuoteItem(
    id: 'epictetus_02',
    text: {
      'EN': 'First say to yourself what you would be; and then do what you have to do.',
      'PT': 'Primeiro diga a si mesmo o que você quer ser; depois faça o que precisa fazer.',
      'ES': 'Primero di a ti mismo qué quieres ser; luego haz lo que tienes que hacer.',
      'IT': 'Prima di\' a te stesso cosa vuoi essere; poi fai ciò che devi fare.',
    },
    author: 'Epictetus',
  ),
  QuoteItem(
    id: 'aquinas_01',
    text: {
      'EN': 'There is nothing on this earth more to be prized than true friendship.',
      'PT': 'Não há nada nesta terra mais valioso do que a verdadeira amizade.',
      'ES': 'No hay nada en esta tierra más valioso que la verdadera amistad.',
      'IT': 'Non c\'è nulla su questa terra di più prezioso della vera amicizia.',
    },
    author: 'Thomas Aquinas',
  ),
  QuoteItem(
    id: 'aquinas_02',
    text: {
      'EN': 'To one who has faith, no explanation is necessary.',
      'PT': 'Para quem tem fé, nenhuma explicação é necessária.',
      'ES': 'Para quien tiene fe, no es necesaria ninguna explicación.',
      'IT': 'Per chi ha fede, nessuna spiegazione è necessaria.',
    },
    author: 'Thomas Aquinas',
  ),
  QuoteItem(
    id: 'boethius_01',
    text: {
      'EN': 'In other living creatures, ignorance of self is nature; in man it is vice.',
      'PT': 'Em outras criaturas, a ignorância de si é natureza; no homem é vício.',
      'ES': 'En otras criaturas, la ignorancia de sí misma es naturaleza; en el hombre es vicio.',
      'IT': 'Nelle altre creature, l\'ignoranza di sé è natura; nell\'uomo è vizio.',
    },
    author: 'Boethius',
  ),
  QuoteItem(
    id: 'cicero_01',
    text: {
      'EN': 'A room without books is like a body without a soul.',
      'PT': 'Um quarto sem livros é como um corpo sem alma.',
      'ES': 'Una habitación sin libros es como un cuerpo sin alma.',
      'IT': 'Una stanza senza libri è come un corpo senza anima.',
    },
    author: 'Cicero',
  ),
  QuoteItem(
    id: 'cicero_02',
    text: {
      'EN': 'The authority of those who teach is often an obstacle to those who want to learn.',
      'PT': 'A autoridade de quem ensina é frequentemente um obstáculo para quem quer aprender.',
      'ES': 'La autoridad de quienes enseñan suele ser un obstáculo para quienes quieren aprender.',
      'IT': 'L\'autorità di chi insegna è spesso un ostacolo per chi vuole imparare.',
    },
    author: 'Cicero',
  ),
  QuoteItem(
    id: 'descartes_01',
    text: {
      'EN': 'I think, therefore I am.',
      'PT': 'Penso, logo existo.',
      'ES': 'Pienso, luego existo.',
      'IT': 'Penso, dunque sono.',
    },
    author: 'Descartes',
  ),
  QuoteItem(
    id: 'heraclitus_01',
    text: {
      'EN': 'The only constant in life is change.',
      'PT': 'A única constante na vida é a mudança.',
      'ES': 'La única constante en la vida es el cambio.',
      'IT': 'L\'unica costante nella vita è il cambiamento.',
    },
    author: 'Heraclitus',
  ),
  QuoteItem(
    id: 'heraclitus_02',
    text: {
      'EN': 'Much learning does not teach understanding.',
      'PT': 'Muito aprendizado não ensina compreensão.',
      'ES': 'Mucho aprendizaje no enseña comprensión.',
      'IT': 'Molto apprendimento non insegna comprensione.',
    },
    author: 'Heraclitus',
  ),
  QuoteItem(
    id: 'augustine_01',
    text: {
      'EN': 'Patience is the companion of wisdom.',
      'PT': 'A paciência é a companheira da sabedoria.',
      'ES': 'La paciencia es la compañera de la sabiduría.',
      'IT': 'La pazienza è la compagna della saggezza.',
    },
    author: 'Augustine',
  ),
  QuoteItem(
    id: 'augustine_02',
    text: {
      'EN': 'The world is a book, and those who do not travel read only a page.',
      'PT': 'O mundo é um livro, e quem não viaja lê apenas uma página.',
      'ES': 'El mundo es un libro, y quienes no viajan leen solo una página.',
      'IT': 'Il mondo è un libro, e chi non viaggia ne legge solo una pagina.',
    },
    author: 'Augustine',
  ),
  QuoteItem(
    id: 'escriva_01',
    text: {
      'EN': 'Great things are made of small things done with great love.',
      'PT': 'Grandes coisas são feitas de pequenas coisas realizadas com grande amor.',
      'ES': 'Las grandes cosas están hechas de pequeñas cosas hechas con gran amor.',
      'IT': 'Le grandi cose sono fatte di piccole cose fatte con grande amore.',
    },
    author: 'St. Josemaria Escriva',
  ),
  QuoteItem(
    id: 'escriva_02',
    text: {
      'EN': 'Don\'t let your life be sterile. Be useful. Blaze a trail.',
      'PT': 'Não deixe sua vida ser estéril. Seja útil. Abra caminhos.',
      'ES': 'No dejes que tu vida sea estéril. Sé útil. Abre caminos.',
      'IT': 'Non lasciare che la tua vita sia sterile. Sii utile. Traccia un sentiero.',
    },
    author: 'St. Josemaria Escriva',
  ),
  QuoteItem(
    id: 'hilbert_01',
    text: {
      'EN': 'We must know. We will know.',
      'PT': 'Devemos saber. Saberemos.',
      'ES': 'Debemos saber. Sabremos.',
      'IT': 'Dobbiamo sapere. Sapremo.',
    },
    author: 'Hilbert',
  ),
  QuoteItem(
    id: 'hilbert_02',
    text: {
      'EN': 'Mathematics knows no races or geographic boundaries.',
      'PT': 'A matemática não conhece raças nem fronteiras geográficas.',
      'ES': 'Las matemáticas no conocen razas ni fronteras geográficas.',
      'IT': 'La matematica non conosce razze né confini geografici.',
    },
    author: 'Hilbert',
  ),
  QuoteItem(
    id: 'lewis_01',
    text: {
      'EN': 'You can never get a cup of tea large enough or a book long enough to suit me.',
      'PT': 'Você nunca encontrará uma xícara de chá grande o bastante ou um livro longo o bastante para mim.',
      'ES': 'Nunca encontrarás una taza de té lo suficientemente grande o un libro lo suficientemente largo para mí.',
      'IT': 'Non troverai mai una tazza di tè abbastanza grande o un libro abbastanza lungo per me.',
    },
    author: 'C.S. Lewis',
  ),
  QuoteItem(
    id: 'lewis_02',
    text: {
      'EN': 'Hardships often prepare ordinary people for an extraordinary destiny.',
      'PT': 'As adversidades frequentemente preparam pessoas comuns para um destino extraordinário.',
      'ES': 'Las adversidades a menudo preparan a las personas comunes para un destino extraordinario.',
      'IT': 'Le avversità spesso preparano le persone comuni a un destino straordinario.',
    },
    author: 'C.S. Lewis',
  ),
  QuoteItem(
    id: 'leibniz_01',
    text: {
      'EN': 'Nothing is more important than to see the sources of invention.',
      'PT': 'Nada é mais importante do que ver as fontes da invenção.',
      'ES': 'Nada es más importante que ver las fuentes de la invención.',
      'IT': 'Niente è più importante che vedere le fonti dell\'invenzione.',
    },
    author: 'Leibniz',
  ),
  QuoteItem(
    id: 'fibonacci_01',
    text: {
      'EN': 'With numbers, one can demonstrate everything.',
      'PT': 'Com números, pode-se demonstrar tudo.',
      'ES': 'Con números, se puede demostrar todo.',
      'IT': 'Con i numeri, si può dimostrare tutto.',
    },
    author: 'Fibonacci',
  ),
  QuoteItem(
    id: 'euler_inspired_01',
    text: {
      'EN': 'The study of mathematics is the best exercise for the mind.',
      'PT': 'O estudo da matemática é o melhor exercício para a mente.',
      'ES': 'El estudio de las matemáticas es el mejor ejercicio para la mente.',
      'IT': 'Lo studio della matematica è il miglior esercizio per la mente.',
    },
    author: 'Inspired by Euler',
  ),
  QuoteItem(
    id: 'aquinas_inspired_01',
    text: {
      'EN': 'Wonder is the desire for knowledge.',
      'PT': 'A admiração é o desejo pelo conhecimento.',
      'ES': 'La admiración es el deseo de conocimiento.',
      'IT': 'La meraviglia è il desiderio di conoscenza.',
    },
    author: 'Inspired by Aquinas',
  ),
  QuoteItem(
    id: 'plato_inspired_01',
    text: {
      'EN': 'The measure of a man is what he does with power.',
      'PT': 'A medida de um homem é o que ele faz com o poder.',
      'ES': 'La medida de un hombre es lo que hace con el poder.',
      'IT': 'La misura di un uomo è ciò che fa con il potere.',
    },
    author: 'Inspired by Plato',
  ),
  QuoteItem(
    id: 'boethius_inspired_01',
    text: {
      'EN': 'True freedom is mastery of the self.',
      'PT': 'A verdadeira liberdade é o domínio de si mesmo.',
      'ES': 'La verdadera libertad es el dominio de uno mismo.',
      'IT': 'La vera libertà è il dominio di se stessi.',
    },
    author: 'Inspired by Boethius',
  ),
];

QuoteItem randomQuote({QuoteItem? exclude}) {
  final random = Random();
  QuoteItem selected;
  do {
    selected = quoteBank[random.nextInt(quoteBank.length)];
  } while (exclude != null && selected.id == exclude.id && quoteBank.length > 1);
  return selected;
}

QuoteItem dailyQuote() {
  final now = DateTime.now();
  final dayOfYear = now.difference(DateTime(now.year, 1, 1)).inDays;
  final seed = now.year * 1000 + dayOfYear;
  final random = Random(seed);
  return quoteBank[random.nextInt(quoteBank.length)];
}
