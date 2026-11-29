# مثال 716143 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق أول حرفين، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter vstart, map two, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716143-words-vstart-two-distinct.apl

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
    لو w[0] في "aeiou":
      r.أضف(w[:2])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("planet"), 0, "حالة 2")
تأكد_يساوي(ف("item level silver item pencil"), 1, "حالة 3")
تأكد_يساوي(ف("code over ocean pencil noon banana level loop"), 2, "حالة 4")
تأكد_يساوي(ف("star data light rocket orange loop radar rocket jumps"), 1, "حالة 5")
