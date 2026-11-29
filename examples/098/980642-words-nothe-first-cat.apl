# مثال 980642 — جملة: ناخد الكلمات غير the، نطبّق أول حرف، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter nothe, map first, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980642-words-nothe-first-cat.apl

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
      r.أضف(w[0])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("moon ocean"), "mo", "حالة 2")
تأكد_يساوي(ف("lazy level ocean bridge level"), "llobl", "حالة 3")
تأكد_يساوي(ف("data brown data banana orange fox market"), "dbdbofm", "حالة 4")
تأكد_يساوي(ف("code brown summer kayak night dog loop bridge"), "cbskndlb", "حالة 5")
