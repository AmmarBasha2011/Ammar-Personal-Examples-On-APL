# مثال 191411 — جملة: ناخد الكلمات غير the، نطبّق أول حرفين، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter nothe, map two, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191411-words-nothe-two-join.apl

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
    لو w != "the":
      r.أضف(w[:2])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("light noon"), "li no", "حالة 2")
تأكد_يساوي(ف("eye item dog the ocean"), "ey it do oc", "حالة 3")
تأكد_يساوي(ف("lazy banana ocean light code river orange rocket"), "la ba oc li co ri or ro", "حالة 4")
تأكد_يساوي(ف("moon yellow tree moon forest brown kayak kayak garden"), "mo ye tr mo fo br ka ka ga", "حالة 5")
