# مثال 979823 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة بدون أول حرف، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter evlen, map tail, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979823-words-evlen-tail-first.apl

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
      r.أضف(w[1:])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("orange item"), "range", "حالة 2")
تأكد_يساوي(ف("market quick night loop lazy orange"), "arket", "حالة 3")
تأكد_يساوي(ف("market cloud eye forest level stone moon kayak"), "arket", "حالة 4")
تأكد_يساوي(ف("noon rocket yellow lazy window eye yellow over"), "oon", "حالة 5")
