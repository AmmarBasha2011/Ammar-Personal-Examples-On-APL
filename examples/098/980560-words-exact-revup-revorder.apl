# مثال 980560 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق العكس بحروف كبيرة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter exact, map revup, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980560-words-exact-revup-revorder.apl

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
    لو طول(w) == 6:
      r.أضف(w[::-1].علوي())
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("fox list"), [], "حالة 2")
تأكد_يساوي(ف("bridge over banana over river quick"), ["ANANAB", "EGDIRB"], "حالة 3")
تأكد_يساوي(ف("river orange eye cloud star cloud over list"), ["EGNARO"], "حالة 4")
تأكد_يساوي(ف("radar over brown night tree radar cloud eye orange"), ["EGNARO"], "حالة 5")
