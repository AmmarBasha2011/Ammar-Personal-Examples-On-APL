# مثال 454987 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter manyv, map same, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454987-words-manyv-same-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("pencil"), ["pencil"], "حالة 2")
تأكد_يساوي(ف("planet purple stone banana"), ["banana", "planet", "purple", "stone"], "حالة 3")
تأكد_يساوي(ف("winter forest silver moon stone market stone"), ["forest", "market", "moon", "silver", "stone", "stone", "winter"], "حالة 4")
تأكد_يساوي(ف("planet garden summer lazy stone tree"), ["garden", "planet", "stone", "summer", "tree"], "حالة 5")
