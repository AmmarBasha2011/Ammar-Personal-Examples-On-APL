# مثال 716380 — جملة: ناخد الكلمات المتماثلة، نطبّق التحويل لكبير، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter pal, map upper, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716380-words-pal-upper-distinct.apl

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
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("noon noon pencil"), 1, "حالة 2")
تأكد_يساوي(ف("tent river quick cloud"), 0, "حالة 3")
تأكد_يساوي(ف("market jumps star over code kayak"), 1, "حالة 4")
تأكد_يساوي(ف("summer orange market jumps banana noon level silver"), 2, "حالة 5")
