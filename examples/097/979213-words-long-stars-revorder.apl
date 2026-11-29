# مثال 979213 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق الكلمة بين نجمتين، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter long, map stars, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979213-words-long-stars-revorder.apl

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
    لو طول(w) > 4:
      r.أضف("*" + w + "*")
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("market"), ["*market*"], "حالة 2")
تأكد_يساوي(ف("apple apple star bridge"), ["*bridge*", "*apple*", "*apple*"], "حالة 3")
تأكد_يساوي(ف("planet jumps pencil code summer night code noon"), ["*night*", "*summer*", "*pencil*", "*jumps*", "*planet*"], "حالة 4")
تأكد_يساوي(ف("jumps loop silver radar data dog silver tent data"), ["*silver*", "*radar*", "*silver*", "*jumps*"], "حالة 5")
