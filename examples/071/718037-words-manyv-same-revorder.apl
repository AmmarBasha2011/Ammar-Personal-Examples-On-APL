# مثال 718037 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة كما هي، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter manyv, map same, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/718037-words-manyv-same-revorder.apl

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
تأكد_يساوي(ف("item tent winter"), ["winter", "item"], "حالة 2")
تأكد_يساوي(ف("bridge winter kayak forest kayak forest"), ["forest", "kayak", "forest", "kayak", "winter", "bridge"], "حالة 3")
تأكد_يساوي(ف("orange tent winter winter orange stone dog"), ["stone", "orange", "winter", "winter", "orange"], "حالة 4")
تأكد_يساوي(ف("winter the orange garden eye yellow data radar"), ["radar", "data", "yellow", "eye", "garden", "orange", "winter"], "حالة 5")
