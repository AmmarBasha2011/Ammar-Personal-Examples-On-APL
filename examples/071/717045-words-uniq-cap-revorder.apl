# مثال 717045 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الحرف الأول كبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter uniq, map cap, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717045-words-uniq-cap-revorder.apl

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
تأكد_يساوي(ف("purple cloud"), ["Cloud"], "حالة 2")
تأكد_يساوي(ف("window bridge cloud brown noon"), ["Brown", "Cloud", "Bridge"], "حالة 3")
تأكد_يساوي(ف("kayak yellow star list item"), ["Item", "List", "Star"], "حالة 4")
تأكد_يساوي(ف("garden code silver star window kayak orange silver item"), ["Item", "Silver", "Orange", "Star", "Silver", "Code", "Garden"], "حالة 5")
