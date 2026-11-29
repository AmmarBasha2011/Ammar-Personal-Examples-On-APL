# مثال 718051 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة بين نجمتين، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter manyv, map stars, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/718051-words-manyv-stars-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("light apple"), ["*apple*"], "حالة 2")
تأكد_يساوي(ف("ocean star noon bridge forest jumps"), ["*forest*", "*bridge*", "*noon*", "*ocean*"], "حالة 3")
تأكد_يساوي(ف("level night data loop cloud apple planet rocket"), ["*rocket*", "*planet*", "*apple*", "*cloud*", "*loop*", "*data*", "*level*"], "حالة 4")
تأكد_يساوي(ف("jumps night river market tent data kayak code list"), ["*code*", "*kayak*", "*data*", "*market*", "*river*"], "حالة 5")
