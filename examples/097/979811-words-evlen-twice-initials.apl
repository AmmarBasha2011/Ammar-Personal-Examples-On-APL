# مثال 979811 — جملة: ناخد الكلمات طولها زوجي، نطبّق تكرار الكلمة، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter evlen, map twice, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979811-words-evlen-twice-initials.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(w + w)
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("apple"), "", "حالة 2")
تأكد_يساوي(ف("loop orange kayak forest cloud dog"), "lof", "حالة 3")
تأكد_يساوي(ف("tree rocket list the list rocket tree planet"), "trllrtp", "حالة 4")
تأكد_يساوي(ف("moon brown loop brown level quick purple night"), "mlp", "حالة 5")
