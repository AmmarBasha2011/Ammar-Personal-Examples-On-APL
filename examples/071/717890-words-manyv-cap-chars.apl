# مثال 717890 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الحرف الأول كبير، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter manyv, map cap, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717890-words-manyv-cap-chars.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("forest apple tree"), 15, "حالة 2")
تأكد_يساوي(ف("moon radar tent summer radar night"), 20, "حالة 3")
تأكد_يساوي(ف("market cloud ocean over garden stone tent silver"), 37, "حالة 4")
تأكد_يساوي(ف("light loop banana list light market garden"), 22, "حالة 5")
