# مثال 717769 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق أول حرفين، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter late, map two, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717769-words-late-two-last.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("rocket banana"), "ro", "حالة 2")
تأكد_يساوي(ف("market dog over over summer data"), "su", "حالة 3")
تأكد_يساوي(ف("market pencil garden purple winter the code garden"), "th", "حالة 4")
تأكد_يساوي(ف("window tree over loop planet silver summer rocket"), "ro", "حالة 5")
