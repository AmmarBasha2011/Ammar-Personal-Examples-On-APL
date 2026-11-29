# مثال 454971 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق العكس بحروف كبيرة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter manyv, map revup, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454971-words-manyv-revup-cat.apl

# نقسم الجملة لكلمات
# نفلتر ونحوّل ونجمع

دالة تأكد_يساوي(فعلي, متوقع, اسم):
  لو فعلي != متوقع:
    اطبع "فشل:", اسم
    اطبع "  متوقع:", متوقع
    اطبع "  فعلي:", فعلي
    قياسي_نظام_اخرج(1)
  اطبع "ناجح:", اسم

دالة ف(s):
  r = []
  لكل w في s.تقسيم():
    لو طول([c لكل c في w لو c في "aeiou"]) > 1:
      r.أضف(w[::-1].علوي())
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("brown over quick"), "REVOKCIUQ", "حالة 2")
تأكد_يساوي(ف("market pencil eye rocket"), "TEKRAMLICNEPEYETEKCOR", "حالة 3")
تأكد_يساوي(ف("garden night market moon silver item star"), "NEDRAGTEKRAMNOOMREVLISMETI", "حالة 4")
تأكد_يساوي(ف("list level bridge ocean yellow noon"), "LEVELEGDIRBNAECOWOLLEYNOON", "حالة 5")
