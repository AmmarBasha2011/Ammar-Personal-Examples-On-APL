# مثال 453483 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرف، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter evlen, map first, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453483-words-evlen-first-cat.apl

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
      r.أضف(w[0])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("loop river over"), "lo", "حالة 2")
تأكد_يساوي(ف("quick over radar code"), "oc", "حالة 3")
تأكد_يساوي(ف("river night ocean summer brown moon forest"), "smf", "حالة 4")
تأكد_يساوي(ف("window jumps pencil loop market tent forest apple"), "wplmtf", "حالة 5")
