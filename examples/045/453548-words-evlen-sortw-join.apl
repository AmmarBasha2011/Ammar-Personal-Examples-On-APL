# مثال 453548 — جملة: ناخد الكلمات طولها زوجي، نطبّق حروف الكلمة مرتبة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter evlen, map sortw, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453548-words-evlen-sortw-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("radar bridge list"), "bdegir ilst", "حالة 2")
تأكد_يساوي(ف("radar banana kayak fox loop"), "aaabnn loop", "حالة 3")
تأكد_يساوي(ف("forest window fox fox over radar jumps silver"), "eforst dinoww eorv eilrsv", "حالة 4")
تأكد_يساوي(ف("kayak banana bridge jumps brown list winter ocean"), "aaabnn bdegir ilst einrtw", "حالة 5")
