# مثال 191922 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق أول حرفين، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter manyv, map two, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191922-words-manyv-two-join.apl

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
      r.أضف(w[:2])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("garden summer"), "ga su", "حالة 2")
تأكد_يساوي(ف("river dog window code level"), "ri wi co le", "حالة 3")
تأكد_يساوي(ف("dog the forest light forest garden"), "fo fo ga", "حالة 4")
تأكد_يساوي(ف("list orange item yellow winter fox bridge stone orange"), "or it ye wi br st or", "حالة 5")
