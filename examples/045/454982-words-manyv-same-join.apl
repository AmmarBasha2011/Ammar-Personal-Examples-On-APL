# مثال 454982 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة كما هي، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter manyv, map same, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454982-words-manyv-same-join.apl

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
      r.أضف(w)
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("data garden"), "data garden", "حالة 2")
تأكد_يساوي(ف("quick code rocket apple night"), "quick code rocket apple", "حالة 3")
تأكد_يساوي(ف("garden stone purple the planet level lazy"), "garden stone purple planet level", "حالة 4")
تأكد_يساوي(ف("radar level code radar planet data light lazy the"), "radar level code radar planet data", "حالة 5")
