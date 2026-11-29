# مثال 190549 — جملة: ناخد الكلمات طولها زوجي، نطبّق تكرار الكلمة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter evlen, map twice, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190549-words-evlen-twice-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("moon silver stone"), "moonmoon silversilver", "حالة 2")
تأكد_يساوي(ف("code lazy pencil radar cloud star"), "codecode lazylazy pencilpencil starstar", "حالة 3")
تأكد_يساوي(ف("loop data noon rocket cloud rocket apple star"), "looploop datadata noonnoon rocketrocket rocketrocket starstar", "حالة 4")
تأكد_يساوي(ف("garden window quick kayak radar tent tree"), "gardengarden windowwindow tenttent treetree", "حالة 5")
