# مثال 716555 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرفين، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter evlen, map two, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716555-words-evlen-two-revorder.apl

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
      r.أضف(w[:2])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("kayak tent brown"), ["te"], "حالة 2")
تأكد_يساوي(ف("planet stone list noon"), ["no", "li", "pl"], "حالة 3")
تأكد_يساوي(ف("night light data list brown quick quick"), ["li", "da"], "حالة 4")
تأكد_يساوي(ف("cloud purple stone summer loop loop window"), ["wi", "lo", "lo", "su", "pu"], "حالة 5")
