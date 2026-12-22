import '../models/contact.dart';
import '../models/intro_suggestion.dart';

class IntroMatcherService {
  const IntroMatcherService();

  static String pairKeyFor(String idA, String idB) {
    final ids = <String>[idA, idB]..sort();
    return '${ids[0]}::${ids[1]}';
  }

  List<IntroSuggestion> suggest(List<Contact> contacts) {
    return const <IntroSuggestion>[];
  }
}
