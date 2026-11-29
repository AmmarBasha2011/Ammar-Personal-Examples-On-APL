# مثال 980290 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق عكس الكلمة، ونطلع أقصر عنصر (نسخة بقيم مختلفة)
# words filter uniq, map rev, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980290-words-uniq-rev-shortest.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w[::-1])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("quick over"), "revo", "حالة 2")
تأكد_يساوي(ف("garden tree window loop orange yellow"), "nedrag", "حالة 3")
تأكد_يساوي(ف("brown kayak yellow cloud tent item"), "meti", "حالة 4")
تأكد_يساوي(ف("level star moon jumps night jumps item bridge"), "rats", "حالة 5")
