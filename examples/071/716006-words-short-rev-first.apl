# مثال 716006 — جملة: ناخد الكلمات الكلمات الأقصر من 4 حروف، نطبّق عكس الكلمة، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter short, map rev, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716006-words-short-rev-first.apl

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
    لو طول(w) < 4:
      r.أضف(w[::-1])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("garden"), "", "حالة 2")
تأكد_يساوي(ف("quick purple purple item forest moon"), "", "حالة 3")
تأكد_يساوي(ف("silver cloud winter market stone noon orange eye"), "eye", "حالة 4")
تأكد_يساوي(ف("pencil market banana winter list fox yellow moon"), "xof", "حالة 5")
