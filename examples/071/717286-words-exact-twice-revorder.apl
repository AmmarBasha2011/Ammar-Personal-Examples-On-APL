# مثال 717286 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق تكرار الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter exact, map twice, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717286-words-exact-twice-revorder.apl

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
    لو طول(w) == 4:
      r.أضف(w + w)
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tree star"), ["starstar", "treetree"], "حالة 2")
تأكد_يساوي(ف("window lazy river river data quick"), ["datadata", "lazylazy"], "حالة 3")
تأكد_يساوي(ف("window eye star garden dog"), ["starstar"], "حالة 4")
تأكد_يساوي(ف("banana level loop ocean tent dog jumps quick cloud"), ["tenttent", "looploop"], "حالة 5")
