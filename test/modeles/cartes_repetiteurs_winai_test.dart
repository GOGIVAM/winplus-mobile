import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:winplus/services/chatbot_service.dart';
import 'package:winplus/shared/winai/winai_tutor_cards.dart';

import '../helpers/faux_reseau.dart';

/// Repetiteurs recommandes par WinAI (30/11/2026) : cartes du flux (camelCase)
/// et cartes enregistrees avec le message (piece jointe « tutors », snake_case).
void main() {
  const flux = {
    'userId': 12,
    'name': 'Awa Nkemdirim',
    'fromHourlyRateXaf': 3500,
    'averageRating': 4.7,
    'reviewCount': 9,
    'subjects': ['Mathématiques'],
    'levels': ['Terminale'],
    'isDiplomaVerified': true,
    'offersOnline': true,
    'nextAvailableSlot': '2026-12-02T15:00:00Z',
    'subject': 'Mathématiques',
  };
  const enregistree = {
    'user_id': 13,
    'name': 'Bob Tchami',
    'from_hourly_rate_xaf': 2000,
    'review_count': 0,
    'subjects': ['Physique'],
    'is_diploma_verified': false,
    'offers_online': false,
    'subject': 'Physique',
  };

  test('lit les cartes du flux et celles enregistrees, ignore le reste', () {
    final cartes = WinAITutorCard.listFrom([flux, enregistree, {'name': 'sans id'}, 'x']);
    expect(cartes.map((c) => c.userId), [12, 13]);
    expect(cartes[0].isDiplomaVerified, isTrue);
    expect(cartes[0].nextAvailableSlot, DateTime.utc(2026, 12, 2, 15));
    expect(cartes[1].fromHourlyRateXaf, 2000);
    expect(cartes[1].subject, 'Physique');
    expect(WinAITutorCard.listFrom('pas du json'), isEmpty);
  });

  test('un message relu reaffiche ses cartes depuis la piece jointe « tutors »', () {
    final m = ApiChatMessage.fromJson({
      'role': 'assistant',
      'content': 'Voici des repetiteurs.',
      'createdAt': '2026-11-30T09:00:00Z',
      'attachments': [
        {'type': 'tutors', 'data': jsonEncode([enregistree])},
      ],
    });
    expect(m.tutors.single.userId, 13);
    expect(ApiChatMessage.fromJson({'role': 'assistant', 'content': 'x'}).tutors, isEmpty);
  });

  test('repli REST (/chatbot/message) : les cartes jointes a la reponse sont relayees (01/12/2026)', () async {
    final faux = preparerEnvironnement();
    faux.repond('POST', '/chatbot/message', {
      'conversationId': 7,
      'assistantMessage': {
        'role': 'assistant',
        'content': 'Voici un tuteur.',
        'attachments': [
          {'type': 'tutors', 'data': jsonEncode([enregistree])},
        ],
      },
    });
    var cartes = <WinAITutorCard>[];
    final reponse = await ChatbotService.instance.sendMessage(message: 'un tuteur de physique', onTutors: (t) => cartes = t);
    expect(reponse, 'Voici un tuteur.');
    expect(cartes.single.userId, 13);
  });
}
