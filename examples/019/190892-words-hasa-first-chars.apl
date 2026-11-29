# مثال 190892 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرف، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter hasa, map first, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190892-words-hasa-first-chars.apl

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
    لو "a" في w:
      r.أضف(w[0])
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("garden"), 1, "حالة 2")
تأكد_يساوي(ف("fox silver jumps eye level garden"), 1, "حالة 3")
تأكد_يساوي(ف("jumps pencil market night river lazy eye pencil"), 2, "حالة 4")
تأكد_يساوي(ف("jumps forest orange over tent kayak forest yellow orange"), 3, "حالة 5")
