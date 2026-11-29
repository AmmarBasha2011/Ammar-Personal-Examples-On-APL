# مثال 980621 — جملة: ناخد الكلمات غير the، نطبّق عكس الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter nothe, map rev, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980621-words-nothe-rev-revorder.apl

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
      r.أضف(w[::-1])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("loop noon"), ["noon", "pool"], "حالة 2")
تأكد_يساوي(ف("tree list list radar over tent"), ["tnet", "revo", "radar", "tsil", "tsil", "eert"], "حالة 3")
تأكد_يساوي(ف("jumps orange winter stone eye"), ["eye", "enots", "retniw", "egnaro", "spmuj"], "حالة 4")
تأكد_يساوي(ف("apple bridge planet the brown star lazy forest planet"), ["tenalp", "tserof", "yzal", "rats", "nworb", "tenalp", "egdirb", "elppa"], "حالة 5")
