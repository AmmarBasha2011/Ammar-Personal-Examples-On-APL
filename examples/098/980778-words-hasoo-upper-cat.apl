# مثال 980778 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق التحويل لكبير، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter hasoo, map upper, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980778-words-hasoo-upper-cat.apl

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
    لو any([w[i] == w[i + 1] لكل i في range(طول(w) - 1)]):
      r.أضف(w.علوي())
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("garden item"), "", "حالة 2")
تأكد_يساوي(ف("data quick orange star silver"), "", "حالة 3")
تأكد_يساوي(ف("tent tree yellow brown garden silver summer dog"), "TREEYELLOWSUMMER", "حالة 4")
تأكد_يساوي(ف("jumps level tree winter summer ocean light radar"), "TREESUMMER", "حالة 5")
