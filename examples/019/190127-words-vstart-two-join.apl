# مثال 190127 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق أول حرفين، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter vstart, map two, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190127-words-vstart-two-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("summer noon lazy"), "", "حالة 2")
تأكد_يساوي(ف("noon market brown ocean dog bridge"), "oc", "حالة 3")
تأكد_يساوي(ف("night tent window silver eye night banana rocket"), "ey", "حالة 4")
تأكد_يساوي(ف("planet data dog over night light tree river forest"), "ov", "حالة 5")
