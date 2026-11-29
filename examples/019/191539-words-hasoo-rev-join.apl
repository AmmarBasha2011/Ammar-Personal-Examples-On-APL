# مثال 191539 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق عكس الكلمة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter hasoo, map rev, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191539-words-hasoo-rev-join.apl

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
      r.أضف(w[::-1])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("yellow rocket garden"), "wolley", "حالة 2")
تأكد_يساوي(ف("noon quick night star"), "noon", "حالة 3")
تأكد_يساوي(ف("quick eye garden banana planet jumps"), "", "حالة 4")
تأكد_يساوي(ف("item tree the market quick winter planet bridge"), "eert", "حالة 5")
