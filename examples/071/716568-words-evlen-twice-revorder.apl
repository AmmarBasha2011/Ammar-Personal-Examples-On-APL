# مثال 716568 — جملة: ناخد الكلمات طولها زوجي، نطبّق تكرار الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter evlen, map twice, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716568-words-evlen-twice-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("moon item jumps"), ["itemitem", "moonmoon"], "حالة 2")
تأكد_يساوي(ف("night brown star moon"), ["moonmoon", "starstar"], "حالة 3")
تأكد_يساوي(ف("brown summer radar kayak pencil tree"), ["treetree", "pencilpencil", "summersummer"], "حالة 4")
تأكد_يساوي(ف("over radar loop noon level item"), ["itemitem", "noonnoon", "looploop", "overover"], "حالة 5")
