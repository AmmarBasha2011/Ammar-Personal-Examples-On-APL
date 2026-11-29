# مثال 716656 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق التحويل لكبير، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter early, map upper, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716656-words-early-upper-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("jumps stone pencil"), "JUMPS", "حالة 2")
تأكد_يساوي(ف("kayak rocket the dog"), "KAYAK DOG", "حالة 3")
تأكد_يساوي(ف("kayak level code purple moon"), "KAYAK LEVEL CODE", "حالة 4")
تأكد_يساوي(ف("garden light apple fox market list apple radar tent"), "GARDEN LIGHT APPLE FOX LIST APPLE", "حالة 5")
