# مثال 190305 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق حروف الكلمة مرتبة، ونطلع العدد (نسخة بقيم مختلفة)
# words filter vend, map sortw, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190305-words-vend-sortw-count.apl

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
    لو w[-1] في "aeiou":
      r.أضف("".ضم(sorted(w)))
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("item summer ocean"), 0, "حالة 2")
تأكد_يساوي(ف("rocket radar jumps data loop forest"), 1, "حالة 3")
تأكد_يساوي(ف("garden noon pencil dog garden over pencil night"), 0, "حالة 4")
تأكد_يساوي(ف("noon tent rocket stone summer over the list"), 2, "حالة 5")
