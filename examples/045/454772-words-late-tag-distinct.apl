# مثال 454772 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق أول حرف مع الطول، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter late, map tag, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454772-words-late-tag-distinct.apl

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
      r.أضف(w[0] + str(طول(w)))
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("pencil data river"), 2, "حالة 2")
تأكد_يساوي(ف("radar loop code winter river market"), 3, "حالة 3")
تأكد_يساوي(ف("yellow yellow banana planet moon planet over"), 4, "حالة 4")
تأكد_يساوي(ف("planet forest brown over kayak loop banana"), 2, "حالة 5")
