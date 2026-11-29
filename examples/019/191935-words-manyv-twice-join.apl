# مثال 191935 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق تكرار الكلمة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter manyv, map twice, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191935-words-manyv-twice-join.apl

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
      r.أضف(w + w)
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("tree orange brown"), "treetree orangeorange", "حالة 2")
تأكد_يساوي(ف("tent data garden market item the"), "datadata gardengarden marketmarket itemitem", "حالة 3")
تأكد_يساوي(ف("tent tree pencil jumps kayak bridge night noon"), "treetree pencilpencil kayakkayak bridgebridge noonnoon", "حالة 4")
تأكد_يساوي(ف("noon over list lazy orange yellow"), "noonnoon overover orangeorange yellowyellow", "حالة 5")
