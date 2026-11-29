# مثال 979614 — جملة: ناخد الكلمات المتماثلة، نطبّق التحويل لكبير، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter pal, map upper, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979614-words-pal-upper-last.apl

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
    لو w == w[::-1]:
      r.أضف(w.علوي())
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("forest window silver"), "", "حالة 2")
تأكد_يساوي(ف("code summer night stone data tree"), "", "حالة 3")
تأكد_يساوي(ف("star dog purple tent river pencil list noon"), "NOON", "حالة 4")
تأكد_يساوي(ف("radar purple loop over quick winter purple"), "RADAR", "حالة 5")
