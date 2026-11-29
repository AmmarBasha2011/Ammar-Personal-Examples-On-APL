# مثال 192017 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة بين نجمتين، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter manyv, map stars, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/192017-words-manyv-stars-join.apl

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
      r.أضف("*" + w + "*")
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("orange"), "*orange*", "حالة 2")
تأكد_يساوي(ف("bridge cloud orange the"), "*bridge* *cloud* *orange*", "حالة 3")
تأكد_يساوي(ف("night ocean apple silver list"), "*ocean* *apple* *silver*", "حالة 4")
تأكد_يساوي(ف("rocket summer level lazy window bridge list bridge"), "*rocket* *summer* *level* *window* *bridge* *bridge*", "حالة 5")
