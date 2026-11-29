# مثال 717457 — جملة: ناخد الكلمات غير the، نطبّق تكرار الكلمة، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter nothe, map twice, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717457-words-nothe-twice-first.apl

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
      r.أضف(w + w)
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("window summer"), "windowwindow", "حالة 2")
تأكد_يساوي(ف("banana brown code radar"), "bananabanana", "حالة 3")
تأكد_يساوي(ف("window eye kayak river banana quick star summer"), "windowwindow", "حالة 4")
تأكد_يساوي(ف("night cloud bridge jumps night tree"), "nightnight", "حالة 5")
