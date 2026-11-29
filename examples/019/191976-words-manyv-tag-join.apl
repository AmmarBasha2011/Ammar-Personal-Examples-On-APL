# مثال 191976 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق أول حرف مع الطول، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter manyv, map tag, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191976-words-manyv-tag-join.apl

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
      r.أضف(w[0] + str(طول(w)))
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("orange ocean eye"), "o6 o5 e3", "حالة 2")
تأكد_يساوي(ف("light cloud rocket window"), "c5 r6 w6", "حالة 3")
تأكد_يساوي(ف("banana jumps radar ocean winter"), "b6 r5 o5 w6", "حالة 4")
تأكد_يساوي(ف("lazy river pencil level orange summer apple data purple"), "r5 p6 l5 o6 s6 a5 d4 p6", "حالة 5")
