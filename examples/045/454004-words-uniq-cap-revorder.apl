# مثال 454004 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الحرف الأول كبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter uniq, map cap, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454004-words-uniq-cap-revorder.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w[0].علوي() + w[1:])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("star tree winter"), ["Winter", "Star"], "حالة 2")
تأكد_يساوي(ف("tent river orange tree star"), ["Star", "Orange"], "حالة 3")
تأكد_يساوي(ف("orange pencil fox radar tent brown winter"), ["Winter", "Brown", "Fox", "Pencil", "Orange"], "حالة 4")
تأكد_يساوي(ف("bridge silver light tree garden river"), ["Garden", "Light", "Silver", "Bridge"], "حالة 5")
