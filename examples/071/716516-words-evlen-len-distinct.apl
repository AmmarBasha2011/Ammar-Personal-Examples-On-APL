# مثال 716516 — جملة: ناخد الكلمات طولها زوجي، نطبّق طول الكلمة كنص، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter evlen, map len, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716516-words-evlen-len-distinct.apl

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
تأكد_يساوي(ف("window stone code"), 2, "حالة 2")
تأكد_يساوي(ف("ocean jumps rocket eye winter bridge"), 1, "حالة 3")
تأكد_يساوي(ف("the stone pencil yellow ocean"), 1, "حالة 4")
تأكد_يساوي(ف("star banana brown winter noon level stone"), 2, "حالة 5")
