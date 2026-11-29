# مثال 716288 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق تكرار الكلمة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter vend, map twice, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716288-words-vend-twice-join.apl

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
      r.أضف(w + w)
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("dog light apple"), "appleapple", "حالة 2")
تأكد_يساوي(ف("radar code radar banana lazy tent"), "codecode bananabanana", "حالة 3")
تأكد_يساوي(ف("orange rocket data the market item lazy bridge"), "orangeorange datadata thethe bridgebridge", "حالة 4")
تأكد_يساوي(ف("level jumps night loop orange winter"), "orangeorange", "حالة 5")
