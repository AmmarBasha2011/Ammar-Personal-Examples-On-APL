# مثال 191493 — جملة: ناخد الكلمات غير the، نطبّق الكلمة كما هي، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter nothe, map same, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191493-words-nothe-same-join.apl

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
    لو w != "the":
      r.أضف(w)
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("tree"), "tree", "حالة 2")
تأكد_يساوي(ف("apple night level tree level fox"), "apple night level tree level fox", "حالة 3")
تأكد_يساوي(ف("tent dog eye over over star kayak garden"), "tent dog eye over over star kayak garden", "حالة 4")
تأكد_يساوي(ف("light purple kayak tent winter kayak loop eye banana"), "light purple kayak tent winter kayak loop eye banana", "حالة 5")
