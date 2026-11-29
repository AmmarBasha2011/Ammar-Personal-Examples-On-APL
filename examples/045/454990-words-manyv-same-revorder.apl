# مثال 454990 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة كما هي، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter manyv, map same, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454990-words-manyv-same-revorder.apl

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
تأكد_يساوي(ف("the orange"), ["orange"], "حالة 2")
تأكد_يساوي(ف("list noon window level kayak forest"), ["forest", "kayak", "level", "window", "noon"], "حالة 3")
تأكد_يساوي(ف("over level quick fox garden"), ["garden", "quick", "level", "over"], "حالة 4")
تأكد_يساوي(ف("winter orange brown purple window light planet eye lazy"), ["eye", "planet", "window", "purple", "orange", "winter"], "حالة 5")
