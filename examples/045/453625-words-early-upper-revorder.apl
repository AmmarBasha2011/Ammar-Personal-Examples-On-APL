# مثال 453625 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق التحويل لكبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter early, map upper, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453625-words-early-upper-revorder.apl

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
    لو w[0] < "m":
      r.أضف(w.علوي())
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("night tent fox"), ["FOX"], "حالة 2")
تأكد_يساوي(ف("noon jumps code list orange"), ["LIST", "CODE", "JUMPS"], "حالة 3")
تأكد_يساوي(ف("jumps apple ocean apple night"), ["APPLE", "APPLE", "JUMPS"], "حالة 4")
تأكد_يساوي(ف("river jumps bridge rocket bridge data"), ["DATA", "BRIDGE", "BRIDGE", "JUMPS"], "حالة 5")
