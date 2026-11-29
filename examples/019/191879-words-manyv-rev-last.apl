# مثال 191879 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق عكس الكلمة، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter manyv, map rev, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191879-words-manyv-rev-last.apl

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
      r.أضف(w[::-1])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("forest apple code"), "edoc", "حالة 2")
تأكد_يساوي(ف("eye cloud tree rocket star planet"), "tenalp", "حالة 3")
تأكد_يساوي(ف("level summer dog apple over"), "revo", "حالة 4")
تأكد_يساوي(ف("lazy orange market data level silver star river code"), "edoc", "حالة 5")
