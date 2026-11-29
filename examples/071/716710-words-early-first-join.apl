# مثال 716710 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق أول حرف، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter early, map first, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716710-words-early-first-join.apl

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
      r.أضف(w[0])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("rocket"), "", "حالة 2")
تأكد_يساوي(ف("noon cloud jumps purple"), "c j", "حالة 3")
تأكد_يساوي(ف("stone ocean garden silver cloud tree jumps banana"), "g c j b", "حالة 4")
تأكد_يساوي(ف("quick banana yellow item kayak window cloud"), "b i k c", "حالة 5")
