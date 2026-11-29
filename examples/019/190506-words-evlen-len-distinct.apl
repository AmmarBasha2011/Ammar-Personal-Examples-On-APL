# مثال 190506 — جملة: ناخد الكلمات طولها زوجي، نطبّق طول الكلمة كنص، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter evlen, map len, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190506-words-evlen-len-distinct.apl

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
      r.أضف(str(طول(w)))
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("item level radar"), 1, "حالة 2")
تأكد_يساوي(ف("winter apple garden winter"), 1, "حالة 3")
تأكد_يساوي(ف("apple jumps stone level noon item dog"), 1, "حالة 4")
تأكد_يساوي(ف("apple summer code stone ocean silver window"), 2, "حالة 5")
