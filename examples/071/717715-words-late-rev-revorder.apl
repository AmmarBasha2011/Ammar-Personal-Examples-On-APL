# مثال 717715 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق عكس الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter late, map rev, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717715-words-late-rev-revorder.apl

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
    لو w[0] >= "m":
      r.أضف(w[::-1])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("jumps"), [], "حالة 2")
تأكد_يساوي(ف("stone noon cloud noon"), ["noon", "noon", "enots"], "حالة 3")
تأكد_يساوي(ف("tent summer tent window forest radar"), ["radar", "wodniw", "tnet", "remmus", "tnet"], "حالة 4")
تأكد_يساوي(ف("loop item light bridge stone purple garden"), ["elprup", "enots"], "حالة 5")
