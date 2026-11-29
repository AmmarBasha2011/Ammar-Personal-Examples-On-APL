# مثال 716472 — جملة: ناخد الكلمات طولها زوجي، نطبّق التحويل لكبير، ونطلع أطول عنصر (نسخة بقيم مختلفة)
# words filter evlen, map upper, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716472-words-evlen-upper-longest.apl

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
      r.أضف(w.علوي())
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("brown yellow dog"), "YELLOW", "حالة 2")
تأكد_يساوي(ف("night jumps yellow ocean rocket"), "YELLOW", "حالة 3")
تأكد_يساوي(ف("ocean item fox over silver pencil quick"), "SILVER", "حالة 4")
تأكد_يساوي(ف("tent cloud ocean kayak bridge market"), "BRIDGE", "حالة 5")
