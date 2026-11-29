# مثال 980996 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق أول حرفين، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter late, map two, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980996-words-late-two-revorder.apl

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
      r.أضف(w[:2])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("over purple"), ["pu", "ov"], "حالة 2")
تأكد_يساوي(ف("yellow forest river kayak apple orange"), ["or", "ri", "ye"], "حالة 3")
تأكد_يساوي(ف("light pencil loop cloud rocket forest"), ["ro", "pe"], "حالة 4")
تأكد_يساوي(ف("market over bridge eye tent the ocean winter"), ["wi", "oc", "th", "te", "ov", "ma"], "حالة 5")
