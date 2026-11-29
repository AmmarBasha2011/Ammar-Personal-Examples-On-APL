# مثال 191133 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق حروف الكلمة مرتبة، ونطلع أطول عنصر (نسخة بقيم مختلفة)
# words filter uniq, map sortw, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191133-words-uniq-sortw-longest.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف("".ضم(sorted(w)))
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("fox river market"), "aekmrt", "حالة 2")
تأكد_يساوي(ف("ocean winter cloud winter stone pencil"), "einrtw", "حالة 3")
تأكد_يساوي(ف("garden tree silver kayak eye radar fox"), "adegnr", "حالة 4")
تأكد_يساوي(ف("level jumps fox yellow jumps forest cloud silver noon"), "eforst", "حالة 5")
