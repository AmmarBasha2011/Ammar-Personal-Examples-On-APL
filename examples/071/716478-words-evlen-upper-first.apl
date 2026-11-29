# مثال 716478 — جملة: ناخد الكلمات طولها زوجي، نطبّق التحويل لكبير، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter evlen, map upper, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716478-words-evlen-upper-first.apl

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
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("tree radar bridge"), "TREE", "حالة 2")
تأكد_يساوي(ف("tent market stone winter pencil orange"), "TENT", "حالة 3")
تأكد_يساوي(ف("purple ocean winter stone bridge silver forest tree"), "PURPLE", "حالة 4")
تأكد_يساوي(ف("item moon night light data kayak eye radar river"), "ITEM", "حالة 5")
