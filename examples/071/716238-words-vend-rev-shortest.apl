# مثال 716238 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق عكس الكلمة، ونطلع أقصر عنصر (نسخة بقيم مختلفة)
# words filter vend, map rev, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716238-words-vend-rev-shortest.apl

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
      r.أضف(w[::-1])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("list market fox"), "", "حالة 2")
تأكد_يساوي(ف("noon orange forest radar planet apple"), "elppa", "حالة 3")
تأكد_يساوي(ف("banana star bridge light list item"), "ananab", "حالة 4")
تأكد_يساوي(ف("fox loop the loop orange eye window noon"), "eht", "حالة 5")
