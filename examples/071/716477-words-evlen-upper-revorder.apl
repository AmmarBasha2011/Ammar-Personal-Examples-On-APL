# مثال 716477 — جملة: ناخد الكلمات طولها زوجي، نطبّق التحويل لكبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter evlen, map upper, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716477-words-evlen-upper-revorder.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(w.علوي())
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("dog"), [], "حالة 2")
تأكد_يساوي(ف("window stone window data"), ["DATA", "WINDOW", "WINDOW"], "حالة 3")
تأكد_يساوي(ف("ocean cloud lazy lazy item stone"), ["ITEM", "LAZY", "LAZY"], "حالة 4")
تأكد_يساوي(ف("banana ocean eye river silver code stone"), ["CODE", "SILVER", "BANANA"], "حالة 5")
