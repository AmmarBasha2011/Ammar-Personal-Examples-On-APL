# مثال 718043 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة بين نجمتين، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter manyv, map stars, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/718043-words-manyv-stars-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("dog eye planet"), "*eye* *planet*", "حالة 2")
تأكد_يساوي(ف("data cloud lazy bridge"), "*data* *cloud* *bridge*", "حالة 3")
تأكد_يساوي(ف("bridge dog data pencil noon silver"), "*bridge* *data* *pencil* *noon* *silver*", "حالة 4")
تأكد_يساوي(ف("tent dog silver market winter pencil lazy star light"), "*silver* *market* *winter* *pencil*", "حالة 5")
