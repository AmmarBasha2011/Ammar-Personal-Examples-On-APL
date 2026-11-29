# مثال 191247 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق آخر حرف، ونطلع العدد (نسخة بقيم مختلفة)
# words filter exact, map last, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191247-words-exact-last-count.apl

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
    لو طول(w) == 5:
      r.أضف(w[-1])
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("the light"), 1, "حالة 2")
تأكد_يساوي(ف("planet market purple jumps"), 1, "حالة 3")
تأكد_يساوي(ف("pencil radar jumps orange rocket brown jumps noon"), 4, "حالة 4")
تأكد_يساوي(ف("brown silver pencil rocket forest tent forest tent item"), 1, "حالة 5")
