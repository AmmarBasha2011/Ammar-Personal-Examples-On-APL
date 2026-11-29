# مثال 191841 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق التحويل لكبير، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter manyv, map upper, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191841-words-manyv-upper-join.apl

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
    لو طول([c لكل c في w لو c في "aeiou"]) > 1:
      r.أضف(w.علوي())
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("river"), "RIVER", "حالة 2")
تأكد_يساوي(ف("data list ocean summer banana"), "DATA OCEAN SUMMER BANANA", "حالة 3")
تأكد_يساوي(ف("quick over list moon quick brown"), "QUICK OVER MOON QUICK", "حالة 4")
تأكد_يساوي(ف("winter lazy over fox planet level cloud noon"), "WINTER OVER PLANET LEVEL CLOUD NOON", "حالة 5")
