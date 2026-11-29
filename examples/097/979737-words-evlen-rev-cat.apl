# مثال 979737 — جملة: ناخد الكلمات طولها زوجي، نطبّق عكس الكلمة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter evlen, map rev, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979737-words-evlen-rev-cat.apl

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
      r.أضف(w[::-1])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("moon"), "noom", "حالة 2")
تأكد_يساوي(ف("tent light noon dog"), "tnetnoon", "حالة 3")
تأكد_يساوي(ف("bridge item rocket night ocean orange"), "egdirbmetitekcoregnaro", "حالة 4")
تأكد_يساوي(ف("dog eye planet purple ocean item light"), "tenalpelprupmeti", "حالة 5")
