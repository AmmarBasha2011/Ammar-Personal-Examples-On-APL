# مثال 716378 — جملة: ناخد الكلمات المتماثلة، نطبّق التحويل لكبير، ونطلع أطول عنصر (نسخة بقيم مختلفة)
# words filter pal, map upper, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716378-words-pal-upper-longest.apl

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
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("tree ocean"), "", "حالة 2")
تأكد_يساوي(ف("market kayak over stone"), "KAYAK", "حالة 3")
تأكد_يساوي(ف("list tree fox river ocean purple data dog"), "", "حالة 4")
تأكد_يساوي(ف("quick tent star banana winter cloud noon level radar"), "LEVEL", "حالة 5")
