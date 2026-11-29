# مثال 980156 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرفين، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter hasa, map two, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980156-words-hasa-two-cat.apl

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
تأكد_يساوي(ف("stone eye moon"), "", "حالة 2")
تأكد_يساوي(ف("lazy data jumps lazy tree fox"), "ladala", "حالة 3")
تأكد_يساوي(ف("kayak dog market jumps silver brown"), "kama", "حالة 4")
تأكد_يساوي(ف("orange window apple market tent kayak summer"), "orapmaka", "حالة 5")
