# مثال 190911 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرفين، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter hasa, map two, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190911-words-hasa-two-cat.apl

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
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("apple"), "ap", "حالة 2")
تأكد_يساوي(ف("star brown river market kayak planet"), "stmakapl", "حالة 3")
تأكد_يساوي(ف("code planet over tent kayak star"), "plkast", "حالة 4")
تأكد_يساوي(ف("data quick dog market list eye quick moon dog"), "dama", "حالة 5")
