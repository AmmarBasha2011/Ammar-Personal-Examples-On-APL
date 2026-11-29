# مثال 190486 — جملة: ناخد الكلمات طولها زوجي، نطبّق عكس الكلمة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter evlen, map rev, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190486-words-evlen-rev-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("lazy"), "yzal", "حالة 2")
تأكد_يساوي(ف("rocket cloud winter stone moon"), "tekcor retniw noom", "حالة 3")
تأكد_يساوي(ف("cloud loop brown banana bridge star light pencil"), "pool ananab egdirb rats licnep", "حالة 4")
تأكد_يساوي(ف("item radar ocean river rocket banana loop apple list"), "meti tekcor ananab pool tsil", "حالة 5")
