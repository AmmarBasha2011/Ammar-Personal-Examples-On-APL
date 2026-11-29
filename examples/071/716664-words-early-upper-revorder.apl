# مثال 716664 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق التحويل لكبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter early, map upper, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716664-words-early-upper-revorder.apl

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
تأكد_يساوي(ف("eye"), ["EYE"], "حالة 2")
تأكد_يساوي(ف("pencil jumps eye garden quick river"), ["GARDEN", "EYE", "JUMPS"], "حالة 3")
تأكد_يساوي(ف("lazy silver code cloud code"), ["CODE", "CLOUD", "CODE", "LAZY"], "حالة 4")
تأكد_يساوي(ف("kayak rocket pencil planet bridge winter"), ["BRIDGE", "KAYAK"], "حالة 5")
