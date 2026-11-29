# مثال 979959 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق أول حرف، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter early, map first, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979959-words-early-first-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("data moon"), ["d"], "حالة 2")
تأكد_يساوي(ف("pencil quick apple lazy kayak noon"), ["k", "l", "a"], "حالة 3")
تأكد_يساوي(ف("pencil data night over window list fox dog"), ["d", "f", "l", "d"], "حالة 4")
تأكد_يساوي(ف("silver market cloud radar item tree pencil light"), ["l", "i", "c"], "حالة 5")
