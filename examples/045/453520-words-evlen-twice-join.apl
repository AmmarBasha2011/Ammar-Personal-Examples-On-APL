# مثال 453520 — جملة: ناخد الكلمات طولها زوجي، نطبّق تكرار الكلمة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter evlen, map twice, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453520-words-evlen-twice-join.apl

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
تأكد_يساوي(ف("list noon kayak"), "listlist noonnoon", "حالة 2")
تأكد_يساوي(ف("summer brown window moon light"), "summersummer windowwindow moonmoon", "حالة 3")
تأكد_يساوي(ف("window pencil forest ocean window"), "windowwindow pencilpencil forestforest windowwindow", "حالة 4")
تأكد_يساوي(ف("winter brown river bridge over fox"), "winterwinter bridgebridge overover", "حالة 5")
