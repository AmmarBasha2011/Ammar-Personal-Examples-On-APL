# مثال 191850 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق التحويل لكبير، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter manyv, map upper, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191850-words-manyv-upper-first.apl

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
      r.أضف(w.علوي())
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("star purple data"), "PURPLE", "حالة 2")
تأكد_يساوي(ف("data the river star"), "DATA", "حالة 3")
تأكد_يساوي(ف("forest garden rocket level winter data"), "FOREST", "حالة 4")
تأكد_يساوي(ف("the stone purple the stone stone pencil yellow"), "STONE", "حالة 5")
