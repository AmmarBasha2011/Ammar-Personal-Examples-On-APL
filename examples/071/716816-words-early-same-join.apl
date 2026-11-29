# مثال 716816 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة كما هي، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter early, map same, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716816-words-early-same-join.apl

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
      r.أضف(w)
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("bridge"), "bridge", "حالة 2")
تأكد_يساوي(ف("garden forest jumps fox apple banana"), "garden forest jumps fox apple banana", "حالة 3")
تأكد_يساوي(ف("kayak kayak pencil summer rocket"), "kayak kayak", "حالة 4")
تأكد_يساوي(ف("fox tent cloud item fox window"), "fox cloud item fox", "حالة 5")
