# مثال 981077 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة كما هي، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter late, map same, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981077-words-late-same-revorder.apl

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
    لو w[0] >= "m":
      r.أضف(w)
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("winter kayak"), ["winter"], "حالة 2")
تأكد_يساوي(ف("summer tent silver kayak"), ["silver", "tent", "summer"], "حالة 3")
تأكد_يساوي(ف("radar eye fox apple loop over purple cloud"), ["purple", "over", "radar"], "حالة 4")
تأكد_يساوي(ف("list radar list bridge apple orange bridge moon"), ["moon", "orange", "radar"], "حالة 5")
