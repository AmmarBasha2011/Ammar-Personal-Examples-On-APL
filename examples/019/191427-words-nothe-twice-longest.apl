# مثال 191427 — جملة: ناخد الكلمات غير the، نطبّق تكرار الكلمة، ونطلع أطول عنصر (نسخة بقيم مختلفة)
# words filter nothe, map twice, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191427-words-nothe-twice-longest.apl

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
    لو w != "the":
      r.أضف(w + w)
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("pencil stone"), "pencilpencil", "حالة 2")
تأكد_يساوي(ف("item star banana jumps window yellow"), "bananabanana", "حالة 3")
تأكد_يساوي(ف("silver quick summer moon river yellow rocket"), "silversilver", "حالة 4")
تأكد_يساوي(ف("eye item apple eye yellow tree the tent"), "yellowyellow", "حالة 5")
