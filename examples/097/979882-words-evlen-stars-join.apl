# مثال 979882 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة بين نجمتين، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter evlen, map stars, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979882-words-evlen-stars-join.apl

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
    لو طول(w) % 2 == 0:
      r.أضف("*" + w + "*")
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("summer cloud"), "*summer*", "حالة 2")
تأكد_يساوي(ف("banana purple window night"), "*banana* *purple* *window*", "حالة 3")
تأكد_يساوي(ف("rocket purple quick banana quick market"), "*rocket* *purple* *banana* *market*", "حالة 4")
تأكد_يساوي(ف("bridge winter data quick brown moon"), "*bridge* *winter* *data* *moon*", "حالة 5")
