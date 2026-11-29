# مثال 190450 — جملة: ناخد الكلمات المتماثلة، نطبّق الكلمة بين نجمتين، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter pal, map stars, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190450-words-pal-stars-join.apl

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
    لو w == w[::-1]:
      r.أضف("*" + w + "*")
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("river light star"), "", "حالة 2")
تأكد_يساوي(ف("quick window light window window radar"), "*radar*", "حالة 3")
تأكد_يساوي(ف("night radar pencil dog level stone"), "*radar* *level*", "حالة 4")
تأكد_يساوي(ف("level market level market eye lazy"), "*level* *level* *eye*", "حالة 5")
