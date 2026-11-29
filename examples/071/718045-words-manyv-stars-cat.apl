# مثال 718045 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة بين نجمتين، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter manyv, map stars, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/718045-words-manyv-stars-cat.apl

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
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("loop fox"), "*loop*", "حالة 2")
تأكد_يساوي(ف("level pencil planet eye"), "*level**pencil**planet**eye*", "حالة 3")
تأكد_يساوي(ف("quick apple tree garden night night"), "*quick**apple**tree**garden*", "حالة 4")
تأكد_يساوي(ف("star garden banana pencil lazy garden fox market tree"), "*garden**banana**pencil**garden**market**tree*", "حالة 5")
