# مثال 190915 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرفين، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter hasa, map two, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190915-words-hasa-two-chars.apl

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
      r.أضف(w[:2])
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("quick loop"), 0, "حالة 2")
تأكد_يساوي(ف("radar yellow silver jumps summer light"), 2, "حالة 3")
تأكد_يساوي(ف("cloud quick brown quick eye banana fox light"), 2, "حالة 4")
تأكد_يساوي(ف("orange orange forest fox list apple kayak kayak"), 10, "حالة 5")
