# مثال 981280 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة بين نجمتين، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter manyv, map stars, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981280-words-manyv-stars-revorder.apl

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
تأكد_يساوي(ف("purple banana"), ["*banana*", "*purple*"], "حالة 2")
تأكد_يساوي(ف("loop star over over apple moon"), ["*moon*", "*apple*", "*over*", "*over*", "*loop*"], "حالة 3")
تأكد_يساوي(ف("data night apple river planet night loop orange"), ["*orange*", "*loop*", "*planet*", "*river*", "*apple*", "*data*"], "حالة 4")
تأكد_يساوي(ف("dog moon stone market list tent radar winter brown"), ["*winter*", "*radar*", "*market*", "*stone*", "*moon*"], "حالة 5")
