# مثال 453079 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق أول حرفين، ونطلع العدد (نسخة بقيم مختلفة)
# words filter vstart, map two, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453079-words-vstart-two-count.apl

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
تأكد_يساوي(ف("summer market"), 0, "حالة 2")
تأكد_يساوي(ف("eye forest window list data"), 1, "حالة 3")
تأكد_يساوي(ف("eye item purple orange jumps"), 3, "حالة 4")
تأكد_يساوي(ف("light level kayak banana window quick pencil pencil"), 0, "حالة 5")
