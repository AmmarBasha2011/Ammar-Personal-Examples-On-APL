# مثال 190487 — جملة: ناخد الكلمات طولها زوجي، نطبّق عكس الكلمة، ونطلع العدد (نسخة بقيم مختلفة)
# words filter evlen, map rev, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190487-words-evlen-rev-count.apl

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
      r.أضف(w[::-1])
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("fox"), 0, "حالة 2")
تأكد_يساوي(ف("moon pencil bridge summer summer light"), 5, "حالة 3")
تأكد_يساوي(ف("noon silver winter star eye code apple"), 5, "حالة 4")
تأكد_يساوي(ف("ocean pencil quick cloud level light tree forest stone"), 3, "حالة 5")
