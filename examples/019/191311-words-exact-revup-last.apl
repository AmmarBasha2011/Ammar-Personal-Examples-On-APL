# مثال 191311 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق العكس بحروف كبيرة، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter exact, map revup, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191311-words-exact-revup-last.apl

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
      r.أضف(w[::-1].علوي())
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("code banana garden"), "EDOC", "حالة 2")
تأكد_يساوي(ف("the purple ocean moon"), "NOOM", "حالة 3")
تأكد_يساوي(ف("tent brown level purple summer"), "TNET", "حالة 4")
تأكد_يساوي(ف("forest window bridge brown ocean orange bridge lazy garden"), "YZAL", "حالة 5")
