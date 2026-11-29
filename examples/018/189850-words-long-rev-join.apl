# مثال 189850 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق عكس الكلمة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter long, map rev, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/018/189850-words-long-rev-join.apl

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
    لو طول(w) > 4:
      r.أضف(w[::-1])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("ocean kayak fox"), "naeco kayak", "حالة 2")
تأكد_يساوي(ف("radar silver pencil bridge"), "radar revlis licnep egdirb", "حالة 3")
تأكد_يساوي(ف("forest over over river level apple noon"), "tserof revir level elppa", "حالة 4")
تأكد_يساوي(ف("radar quick forest radar item lazy tent banana code"), "radar kciuq tserof radar ananab", "حالة 5")
