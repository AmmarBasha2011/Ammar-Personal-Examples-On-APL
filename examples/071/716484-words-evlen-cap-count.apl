# مثال 716484 — جملة: ناخد الكلمات طولها زوجي، نطبّق الحرف الأول كبير، ونطلع العدد (نسخة بقيم مختلفة)
# words filter evlen, map cap, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716484-words-evlen-cap-count.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("river loop"), 1, "حالة 2")
تأكد_يساوي(ف("river stone banana over light silver"), 3, "حالة 3")
تأكد_يساوي(ف("brown window brown quick ocean cloud winter"), 2, "حالة 4")
تأكد_يساوي(ف("kayak ocean market silver yellow apple window planet"), 5, "حالة 5")
