# مثال 190559 — جملة: ناخد الكلمات طولها زوجي، نطبّق تكرار الكلمة، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter evlen, map twice, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190559-words-evlen-twice-last.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("winter market"), "marketmarket", "حالة 2")
تأكد_يساوي(ف("star eye window kayak jumps"), "windowwindow", "حالة 3")
تأكد_يساوي(ف("pencil bridge river forest night tent stone"), "tenttent", "حالة 4")
تأكد_يساوي(ف("winter market list night pencil yellow level the purple"), "purplepurple", "حالة 5")
