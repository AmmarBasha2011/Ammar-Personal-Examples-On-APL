# مثال 192011 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة كما هي، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter manyv, map same, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/192011-words-manyv-same-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("purple"), ["purple"], "حالة 2")
تأكد_يساوي(ف("silver window garden over banana"), ["banana", "over", "garden", "window", "silver"], "حالة 3")
تأكد_يساوي(ف("window planet moon light item stone star"), ["stone", "item", "moon", "planet", "window"], "حالة 4")
تأكد_يساوي(ف("item moon brown tent night loop forest star the"), ["forest", "loop", "moon", "item"], "حالة 5")
