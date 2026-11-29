# مثال 716139 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق أول حرفين، ونطلع العدد (نسخة بقيم مختلفة)
# words filter vstart, map two, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716139-words-vstart-two-count.apl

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
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("data"), 0, "حالة 2")
تأكد_يساوي(ف("over bridge radar winter code apple"), 2, "حالة 3")
تأكد_يساوي(ف("item summer stone light silver level garden light"), 1, "حالة 4")
تأكد_يساوي(ف("dog item light garden radar dog summer"), 1, "حالة 5")
