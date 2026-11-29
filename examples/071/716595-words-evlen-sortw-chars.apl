# مثال 716595 — جملة: ناخد الكلمات طولها زوجي، نطبّق حروف الكلمة مرتبة، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter evlen, map sortw, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716595-words-evlen-sortw-chars.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("river brown"), 0, "حالة 2")
تأكد_يساوي(ف("window the tree the over light"), 14, "حالة 3")
تأكد_يساوي(ف("purple purple data summer level purple"), 28, "حالة 4")
تأكد_يساوي(ف("market planet kayak dog brown ocean garden jumps"), 18, "حالة 5")
