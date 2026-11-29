# مثال 189854 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق عكس الكلمة، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter long, map rev, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/018/189854-words-long-rev-chars.apl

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
    لو طول(w) > 5:
      r.أضف(w[::-1])
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("market purple"), 12, "حالة 2")
تأكد_يساوي(ف("silver summer stone tent kayak yellow"), 18, "حالة 3")
تأكد_يساوي(ف("tent summer stone kayak dog window level cloud"), 12, "حالة 4")
تأكد_يساوي(ف("forest loop purple over moon moon jumps night"), 12, "حالة 5")
