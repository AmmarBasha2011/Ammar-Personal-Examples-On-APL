# مثال 190414 — جملة: ناخد الكلمات المتماثلة، نطبّق الكلمة بدون أول حرف، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter pal, map tail, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190414-words-pal-tail-join.apl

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
    لو w == w[::-1]:
      r.أضف(w[1:])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("noon"), "oon", "حالة 2")
تأكد_يساوي(ف("data star market data dog"), "", "حالة 3")
تأكد_يساوي(ف("bridge stone cloud night ocean code radar level"), "adar evel", "حالة 4")
تأكد_يساوي(ف("list over item forest planet eye fox river window"), "ye", "حالة 5")
