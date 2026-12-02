require("firecast.lua");
local __o_rrpgObjs = require("rrpgObjs.lua");
require("rrpgGUI.lua");
require("rrpgDialogs.lua");
require("rrpgLFM.lua");
require("ndb.lua");
require("locale.lua");
local __o_Utils = require("utils.lua");

local function constructNew_HarryFicha()
    local obj = GUI.fromHandle(_obj_newObject("form"));
    local self = obj;
    local sheet = nil;

    rawset(obj, "_oldSetNodeObjectFunction", obj.setNodeObject);

    function obj:setNodeObject(nodeObject)
        sheet = nodeObject;
        self.sheet = nodeObject;
        self:_oldSetNodeObjectFunction(nodeObject);
    end;

    function obj:setNodeDatabase(nodeObject)
        self:setNodeObject(nodeObject);
    end;

    _gui_assignInitialParentForForm(obj.handle);
    obj:beginUpdate();
    obj:setFormType("sheetTemplate");
    obj:setDataType("HarryPlugin");
    obj:setHeight(550);
    obj:setWidth(1080);
    obj:setTitle("Ficha Harry Potter Nova!");
    obj:setName("HarryFicha");

    obj.dataLink1 = GUI.fromHandle(_obj_newObject("dataLink"));
    obj.dataLink1:setParent(obj);
    obj.dataLink1:setFields({'AGI','DES', 'FOR','LUT','VIG','INTE','PRE','SAB','ACR_Grad','ACR_Out','ATL_Grad',
          'ATL_Out','COR_Grad','COR_Out','ENG_Grad', 'ENG_Out','FUR_Grad','FUR_Out','PRE_Grad','PRE_Out','VEI_Grad','VEI_Out',
          'CON_Grad','CON_Out','INT_Grad','INT_Out','INTU_Grad','INTU_Out','INV_Grad','INV_Out','PERC_Grad','PERC_Out','PERS_Grad','PERS_Out',
          'TRA_Grad','TRA_Out','ATU_Grad','ATU_Out','C_ADI_Grad','C_ADI_Out','C_AZA_Grad','C_AZA_Out','C_CON_Grad','C_CON_Out',
          'C_CRI_Grad','C_CRI_Out','C_ENC_Grad','C_ENC_Out','C_FEI_Grad','C_FEI_Out','C_HER_Grad','C_HER_Out','C_MAL_Grad','C_MAL_Out','C_POC_Grad','C_POC_Out',
          'C_RUN_Grad','C_RUN_Out','C_TRA_Grad','C_TRA_Out', 'INI_Grad', 'INI_Out', 'APA_Grad','APA_Out', 'FORT_Grad', 'FORT_Out',
          'REF_Grad', 'REF_Out', 'RES_Grad', 'RES_Out', 'VON_Grad', 'VON_Out', 'ANTE_QUAD_OUT', 'APAN_QUAD_OUT', 'ATRA_QUAD_OUT', 'DRI_QUAD_OUT', 'GOL_QUAD_OUT',
          'FALTA_QUAD_OUT', 'PASS_QUAD_OUT', 'REBA_QUAD_OUT', 'ROU_QUAD_OUT' , 'VEL_QUAD_OUT', 'DEFE_QUAD_GRAD' , 'DEFE_QUAD_OUT' });
    obj.dataLink1:setName("dataLink1");

    obj.tabControl1 = GUI.fromHandle(_obj_newObject("tabControl"));
    obj.tabControl1:setParent(obj);
    obj.tabControl1:setAlign("client");
    obj.tabControl1:setName("tabControl1");

    obj.tab1 = GUI.fromHandle(_obj_newObject("tab"));
    obj.tab1:setParent(obj.tabControl1);
    obj.tab1:setTitle("Jogador");
    obj.tab1:setName("tab1");

    obj.scrollBox1 = GUI.fromHandle(_obj_newObject("scrollBox"));
    obj.scrollBox1:setParent(obj.tab1);
    obj.scrollBox1:setAlign("client");
    obj.scrollBox1:setName("scrollBox1");

    obj.form1 = GUI.fromHandle(_obj_newObject("form"));
    obj.form1:setParent(obj.scrollBox1);
    obj.form1:setName("form1");

    obj.rectangle1 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle1:setParent(obj.scrollBox1);
    obj.rectangle1:setLeft(20);
    obj.rectangle1:setTop(20);
    obj.rectangle1:setWidth(200);
    obj.rectangle1:setHeight(200);
    obj.rectangle1:setName("rectangle1");

    obj.image1 = GUI.fromHandle(_obj_newObject("image"));
    obj.image1:setParent(obj.scrollBox1);
    obj.image1:setField("imagemDoPersonagem");
    obj.image1:setEditable(true);
    obj.image1:setStyle("autoFit");
    obj.image1:setLeft(20);
    obj.image1:setTop(20);
    obj.image1:setWidth(200);
    obj.image1:setHeight(200);
    obj.image1:setName("image1");

    obj.layout1 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout1:setParent(obj.scrollBox1);
    obj.layout1:setLeft(20);
    obj.layout1:setTop(20);
    obj.layout1:setWidth(1300);
    obj.layout1:setHeight(1000);
    obj.layout1:setName("layout1");

    obj.rectangle2 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle2:setParent(obj.layout1);
    obj.rectangle2:setLeft(220);
    obj.rectangle2:setTop(0);
    obj.rectangle2:setWidth(700);
    obj.rectangle2:setHeight(155);
    obj.rectangle2:setColor("black");
    obj.rectangle2:setName("rectangle2");

    obj.label1 = GUI.fromHandle(_obj_newObject("label"));
    obj.label1:setParent(obj.rectangle2);
    obj.label1:setLeft(5);
    obj.label1:setTop(5);
    obj.label1:setText("Nome Jogador");
    obj.label1:setWidth(90);
    obj.label1:setHeight(25);
    obj.label1:setName("label1");

    obj.label4 = GUI.fromHandle(_obj_newObject("label"));
    obj.label4:setParent(obj.rectangle2);
    obj.label4:setLeft(5);
    obj.label4:setTop(35);
    obj.label4:setText("Nome Personagem");
    obj.label4:setWidth(110);
    obj.label4:setHeight(25);
    obj.label4:setName("label4");

    obj.label5 = GUI.fromHandle(_obj_newObject("label"));
    obj.label5:setParent(obj.rectangle2);
    obj.label5:setLeft(5);
    obj.label5:setTop(65);
    obj.label5:setText("Casa");
    obj.label5:setWidth(90);
    obj.label5:setHeight(25);
    obj.label5:setName("label5");

    obj.label6 = GUI.fromHandle(_obj_newObject("label"));
    obj.label6:setParent(obj.rectangle2);
    obj.label6:setLeft(5);
    obj.label6:setTop(95);
    obj.label6:setText("Continente");
    obj.label6:setWidth(90);
    obj.label6:setHeight(25);
    obj.label6:setName("label6");

    obj.label7 = GUI.fromHandle(_obj_newObject("label"));
    obj.label7:setParent(obj.rectangle2);
    obj.label7:setLeft(5);
    obj.label7:setTop(125);
    obj.label7:setText("Classe");
    obj.label7:setWidth(90);
    obj.label7:setHeight(25);
    obj.label7:setName("label7");

    obj.label8 = GUI.fromHandle(_obj_newObject("label"));
    obj.label8:setParent(obj.rectangle2);
    obj.label8:setLeft(130);
    obj.label8:setTop(125);
    obj.label8:setText("Level");
    obj.label8:setWidth(90);
    obj.label8:setHeight(25);
    obj.label8:setName("label8");

    obj.label9 = GUI.fromHandle(_obj_newObject("label"));
    obj.label9:setParent(obj.rectangle2);
    obj.label9:setLeft(222);
    obj.label9:setTop(125);
    obj.label9:setText("XP");
    obj.label9:setWidth(90);
    obj.label9:setHeight(25);
    obj.label9:setName("label9");

    obj.edit1 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit1:setParent(obj.rectangle2);
    obj.edit1:setField("nomeJogador");
    obj.edit1:setLeft(100);
    obj.edit1:setTop(5);
    obj.edit1:setWidth(245);
    obj.edit1:setHeight(25);
    obj.edit1:setName("edit1");

    obj.edit2 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit2:setParent(obj.rectangle2);
    obj.edit2:setField("nomePersonagem");
    obj.edit2:setLeft(120);
    obj.edit2:setTop(35);
    obj.edit2:setWidth(225);
    obj.edit2:setHeight(25);
    obj.edit2:setName("edit2");

    obj.edit3 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit3:setParent(obj.rectangle2);
    obj.edit3:setField("casa");
    obj.edit3:setLeft(52);
    obj.edit3:setTop(65);
    obj.edit3:setWidth(293);
    obj.edit3:setHeight(25);
    obj.edit3:setName("edit3");

    obj.edit4 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit4:setParent(obj.rectangle2);
    obj.edit4:setField("continente");
    obj.edit4:setLeft(75);
    obj.edit4:setTop(95);
    obj.edit4:setWidth(270);
    obj.edit4:setHeight(25);
    obj.edit4:setName("edit4");

    obj.edit5 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit5:setParent(obj.rectangle2);
    obj.edit5:setField("classe");
    obj.edit5:setLeft(45);
    obj.edit5:setTop(125);
    obj.edit5:setWidth(80);
    obj.edit5:setHeight(25);
    obj.edit5:setName("edit5");

    obj.edit6 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit6:setParent(obj.rectangle2);
    obj.edit6:setField("level");
    obj.edit6:setLeft(165);
    obj.edit6:setTop(125);
    obj.edit6:setWidth(50);
    obj.edit6:setHeight(25);
    obj.edit6:setName("edit6");

    obj.edit7 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit7:setParent(obj.rectangle2);
    obj.edit7:setField("xp");
    obj.edit7:setLeft(245);
    obj.edit7:setTop(125);
    obj.edit7:setWidth(100);
    obj.edit7:setHeight(25);
    obj.edit7:setName("edit7");

    obj.rectangle3 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle3:setParent(obj.rectangle2);
    obj.rectangle3:setLeft(355);
    obj.rectangle3:setTop(0);
    obj.rectangle3:setWidth(80);
    obj.rectangle3:setHeight(155);
    obj.rectangle3:setColor("black");
    obj.rectangle3:setName("rectangle3");

    obj.rectangle4 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle4:setParent(obj.rectangle3);
    obj.rectangle4:setHeight(35);
    obj.rectangle4:setAlign("top");
    obj.rectangle4:setMargins({top=3});
    obj.rectangle4:setColor("#0000FF4D");
    obj.rectangle4:setName("rectangle4");

    obj.checkBox1 = GUI.fromHandle(_obj_newObject("checkBox"));
    obj.checkBox1:setParent(obj.rectangle4);
    obj.checkBox1:setAlign("left");
    obj.checkBox1:setWidth(20);
    obj.checkBox1:setText("Caixa de marcacao");
    obj.checkBox1:setField("Fadigado");
    obj.checkBox1:setName("checkBox1");

    obj.Fadigado = GUI.fromHandle(_obj_newObject("label"));
    obj.Fadigado:setParent(obj.rectangle4);
    obj.Fadigado:setName("Fadigado");
    obj.Fadigado:setAlign("left");
    obj.Fadigado:setWidth(80);
    obj.Fadigado:setText("Fatigado");

    obj.rectangle5 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle5:setParent(obj.rectangle3);
    obj.rectangle5:setHeight(35);
    obj.rectangle5:setAlign("top");
    obj.rectangle5:setMargins({top=3});
    obj.rectangle5:setColor("#0000FF4D");
    obj.rectangle5:setName("rectangle5");

    obj.checkBox2 = GUI.fromHandle(_obj_newObject("checkBox"));
    obj.checkBox2:setParent(obj.rectangle5);
    obj.checkBox2:setAlign("left");
    obj.checkBox2:setWidth(20);
    obj.checkBox2:setText("Caixa de marcacao");
    obj.checkBox2:setField("Exausto");
    obj.checkBox2:setName("checkBox2");

    obj.Exausto = GUI.fromHandle(_obj_newObject("label"));
    obj.Exausto:setParent(obj.rectangle5);
    obj.Exausto:setName("Exausto");
    obj.Exausto:setAlign("left");
    obj.Exausto:setWidth(80);
    obj.Exausto:setText("Exausto");

    obj.rectangle6 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle6:setParent(obj.rectangle3);
    obj.rectangle6:setHeight(35);
    obj.rectangle6:setAlign("top");
    obj.rectangle6:setMargins({top=3});
    obj.rectangle6:setColor("#00FF004D");
    obj.rectangle6:setName("rectangle6");

    obj.checkBox3 = GUI.fromHandle(_obj_newObject("checkBox"));
    obj.checkBox3:setParent(obj.rectangle6);
    obj.checkBox3:setAlign("left");
    obj.checkBox3:setWidth(20);
    obj.checkBox3:setText("Caixa de marcacao");
    obj.checkBox3:setField("Frustrado");
    obj.checkBox3:setName("checkBox3");

    obj.Frustrado = GUI.fromHandle(_obj_newObject("label"));
    obj.Frustrado:setParent(obj.rectangle6);
    obj.Frustrado:setName("Frustrado");
    obj.Frustrado:setAlign("left");
    obj.Frustrado:setWidth(80);
    obj.Frustrado:setText("Frustrado");

    obj.rectangle7 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle7:setParent(obj.rectangle3);
    obj.rectangle7:setHeight(35);
    obj.rectangle7:setAlign("top");
    obj.rectangle7:setMargins({top=3});
    obj.rectangle7:setColor("#00FF004D");
    obj.rectangle7:setName("rectangle7");

    obj.checkBox4 = GUI.fromHandle(_obj_newObject("checkBox"));
    obj.checkBox4:setParent(obj.rectangle7);
    obj.checkBox4:setAlign("left");
    obj.checkBox4:setWidth(20);
    obj.checkBox4:setText("Caixa de marcacao");
    obj.checkBox4:setField("Tiltado");
    obj.checkBox4:setName("checkBox4");

    obj.Tiltado = GUI.fromHandle(_obj_newObject("label"));
    obj.Tiltado:setParent(obj.rectangle7);
    obj.Tiltado:setName("Tiltado");
    obj.Tiltado:setAlign("left");
    obj.Tiltado:setWidth(80);
    obj.Tiltado:setText("Tiltado");

    obj.rectangle8 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle8:setParent(obj.rectangle2);
    obj.rectangle8:setLeft(450);
    obj.rectangle8:setTop(0);
    obj.rectangle8:setWidth(80);
    obj.rectangle8:setHeight(155);
    obj.rectangle8:setMargins({top=3});
    obj.rectangle8:setColor("yellow");
    obj.rectangle8:setName("rectangle8");

    obj.label10 = GUI.fromHandle(_obj_newObject("label"));
    obj.label10:setParent(obj.rectangle8);
    obj.label10:setField("pontosAtributos");
    obj.label10:setFontColor("black");
    obj.label10:setAlign("top");
    obj.label10:setHeight(35);
    obj.label10:setName("label10");

    obj.label11 = GUI.fromHandle(_obj_newObject("label"));
    obj.label11:setParent(obj.rectangle8);
    obj.label11:setField("pontosPericias");
    obj.label11:setAlign("top");
    obj.label11:setFontColor("black");
    obj.label11:setHeight(35);
    obj.label11:setName("label11");

    obj.label12 = GUI.fromHandle(_obj_newObject("label"));
    obj.label12:setParent(obj.rectangle8);
    obj.label12:setField("pontosDefesas");
    obj.label12:setAlign("top");
    obj.label12:setFontColor("black");
    obj.label12:setHeight(35);
    obj.label12:setName("label12");

    obj.label13 = GUI.fromHandle(_obj_newObject("label"));
    obj.label13:setParent(obj.rectangle8);
    obj.label13:setField("pontosFeiticos");
    obj.label13:setAlign("top");
    obj.label13:setFontColor("black");
    obj.label13:setHeight(35);
    obj.label13:setName("label13");

    obj.rectangle9 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle9:setParent(obj.rectangle2);
    obj.rectangle9:setLeft(590);
    obj.rectangle9:setTop(0);
    obj.rectangle9:setWidth(80);
    obj.rectangle9:setHeight(155);
    obj.rectangle9:setColor("black");
    obj.rectangle9:setName("rectangle9");

    obj.layout2 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout2:setParent(obj.rectangle9);
    obj.layout2:setAlign("left");
    obj.layout2:setWidth(100);
    obj.layout2:setName("layout2");

    obj.label14 = GUI.fromHandle(_obj_newObject("label"));
    obj.label14:setParent(obj.layout2);
    obj.label14:setAlign("top");
    obj.label14:setHeight(35);
    obj.label14:setMargins({top=5});
    obj.label14:setField("update");
    obj.label14:setName("label14");

    obj.version = GUI.fromHandle(_obj_newObject("label"));
    obj.version:setParent(obj.layout2);
    obj.version:setName("version");
    obj.version:setAlign("top");
    obj.version:setHeight(35);
    obj.version:setMargins({top=5});
    obj.version:setText("Harry 4.0.4");

    obj.layout3 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout3:setParent(obj.layout1);
    obj.layout3:setLeft(0);
    obj.layout3:setTop(220);
    obj.layout3:setWidth(200);
    obj.layout3:setHeight(500);
    obj.layout3:setName("layout3");

    obj.rectangle10 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle10:setParent(obj.layout3);
    obj.rectangle10:setAlign("top");
    obj.rectangle10:setHeight(40);
    obj.rectangle10:setColor("#1F2328");
    obj.rectangle10:setName("rectangle10");

    obj.label15 = GUI.fromHandle(_obj_newObject("label"));
    obj.label15:setParent(obj.rectangle10);
    obj.label15:setMargins({left=5});
    obj.label15:setHorzTextAlign("center");
    obj.label15:setAlign("left");
    obj.label15:setWidth(100);
    obj.label15:setText("CORPO");
    obj.label15:setName("label15");

    obj.label16 = GUI.fromHandle(_obj_newObject("label"));
    obj.label16:setParent(obj.rectangle10);
    obj.label16:setMargins({left=5});
    obj.label16:setHorzTextAlign("center");
    obj.label16:setAlign("left");
    obj.label16:setWidth(40);
    obj.label16:setText("MOD");
    obj.label16:setName("label16");

    obj.label17 = GUI.fromHandle(_obj_newObject("label"));
    obj.label17:setParent(obj.rectangle10);
    obj.label17:setMargins({left=5});
    obj.label17:setHorzTextAlign("center");
    obj.label17:setAlign("left");
    obj.label17:setWidth(40);
    obj.label17:setText("ALT");
    obj.label17:setHitTest(true);
    obj.label17:setHint("Alternativa: substitui o MOD na rolagem do atributo. Deixe em branco para usar o MOD; zero também substitui.");
    obj.label17:setName("label17");

    obj.rectangle11 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle11:setParent(obj.layout3);
    obj.rectangle11:setPadding({top=3,bottom=5});
    obj.rectangle11:setAlign("top");
    obj.rectangle11:setHeight(35);
    obj.rectangle11:setColor("black");
    obj.rectangle11:setName("rectangle11");

    obj.AGILIDADE = GUI.fromHandle(_obj_newObject("label"));
    obj.AGILIDADE:setParent(obj.rectangle11);
    obj.AGILIDADE:setMargins({left=5});
    obj.AGILIDADE:setAlign("left");
    obj.AGILIDADE:setHorzTextAlign("center");
    obj.AGILIDADE:setWidth(100);
    obj.AGILIDADE:setText("AGILIDADE");
    obj.AGILIDADE:setName("AGILIDADE");

    obj.edit8 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit8:setParent(obj.rectangle11);
    obj.edit8:setMargins({left=5});
    obj.edit8:setAlign("left");
    obj.edit8:setHorzTextAlign("center");
    obj.edit8:setWidth(40);
    obj.edit8:setField("AGI");
    obj.edit8:setName("edit8");

    obj.edit9 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit9:setParent(obj.rectangle11);
    obj.edit9:setMargins({left=5});
    obj.edit9:setAlign("left");
    obj.edit9:setHorzTextAlign("center");
    obj.edit9:setWidth(40);
    obj.edit9:setField("AGI_OUT");
    obj.edit9:setHint("Alternativa: substitui o MOD na rolagem do atributo. Deixe em branco para usar o MOD; zero também substitui.");
    obj.edit9:setName("edit9");

    obj.rectangle12 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle12:setParent(obj.layout3);
    obj.rectangle12:setPadding({top=3,bottom=5});
    obj.rectangle12:setAlign("top");
    obj.rectangle12:setHeight(35);
    obj.rectangle12:setColor("black");
    obj.rectangle12:setName("rectangle12");

    obj.DESTREZA = GUI.fromHandle(_obj_newObject("label"));
    obj.DESTREZA:setParent(obj.rectangle12);
    obj.DESTREZA:setMargins({left=5});
    obj.DESTREZA:setAlign("left");
    obj.DESTREZA:setHorzTextAlign("center");
    obj.DESTREZA:setWidth(100);
    obj.DESTREZA:setText("DESTREZA");
    obj.DESTREZA:setName("DESTREZA");

    obj.edit10 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit10:setParent(obj.rectangle12);
    obj.edit10:setMargins({left=5});
    obj.edit10:setAlign("left");
    obj.edit10:setHorzTextAlign("center");
    obj.edit10:setWidth(40);
    obj.edit10:setField("DES");
    obj.edit10:setName("edit10");

    obj.edit11 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit11:setParent(obj.rectangle12);
    obj.edit11:setMargins({left=5});
    obj.edit11:setAlign("left");
    obj.edit11:setHorzTextAlign("center");
    obj.edit11:setWidth(40);
    obj.edit11:setField("DES_OUT");
    obj.edit11:setHint("Alternativa: substitui o MOD na rolagem do atributo. Deixe em branco para usar o MOD; zero também substitui.");
    obj.edit11:setName("edit11");

    obj.rectangle13 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle13:setParent(obj.layout3);
    obj.rectangle13:setPadding({top=3,bottom=5});
    obj.rectangle13:setAlign("top");
    obj.rectangle13:setHeight(35);
    obj.rectangle13:setColor("black");
    obj.rectangle13:setName("rectangle13");

    obj.FORCA = GUI.fromHandle(_obj_newObject("label"));
    obj.FORCA:setParent(obj.rectangle13);
    obj.FORCA:setMargins({left=5});
    obj.FORCA:setAlign("left");
    obj.FORCA:setHorzTextAlign("center");
    obj.FORCA:setWidth(100);
    obj.FORCA:setText("FORÇA");
    obj.FORCA:setName("FORCA");

    obj.edit12 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit12:setParent(obj.rectangle13);
    obj.edit12:setMargins({left=5});
    obj.edit12:setAlign("left");
    obj.edit12:setHorzTextAlign("center");
    obj.edit12:setWidth(40);
    obj.edit12:setField("FOR");
    obj.edit12:setName("edit12");

    obj.edit13 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit13:setParent(obj.rectangle13);
    obj.edit13:setMargins({left=5});
    obj.edit13:setAlign("left");
    obj.edit13:setHorzTextAlign("center");
    obj.edit13:setWidth(40);
    obj.edit13:setField("FOR_OUT");
    obj.edit13:setHint("Alternativa: substitui o MOD na rolagem do atributo. Deixe em branco para usar o MOD; zero também substitui.");
    obj.edit13:setName("edit13");

    obj.rectangle14 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle14:setParent(obj.layout3);
    obj.rectangle14:setPadding({top=3,bottom=5});
    obj.rectangle14:setAlign("top");
    obj.rectangle14:setHeight(35);
    obj.rectangle14:setColor("black");
    obj.rectangle14:setName("rectangle14");

    obj.LUTA = GUI.fromHandle(_obj_newObject("label"));
    obj.LUTA:setParent(obj.rectangle14);
    obj.LUTA:setMargins({left=5});
    obj.LUTA:setAlign("left");
    obj.LUTA:setHorzTextAlign("center");
    obj.LUTA:setWidth(100);
    obj.LUTA:setText("LUTA");
    obj.LUTA:setName("LUTA");

    obj.edit14 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit14:setParent(obj.rectangle14);
    obj.edit14:setMargins({left=5});
    obj.edit14:setAlign("left");
    obj.edit14:setHorzTextAlign("center");
    obj.edit14:setWidth(40);
    obj.edit14:setField("LUT");
    obj.edit14:setName("edit14");

    obj.edit15 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit15:setParent(obj.rectangle14);
    obj.edit15:setMargins({left=5});
    obj.edit15:setAlign("left");
    obj.edit15:setHorzTextAlign("center");
    obj.edit15:setWidth(40);
    obj.edit15:setField("LUT_OUT");
    obj.edit15:setHint("Alternativa: substitui o MOD na rolagem do atributo. Deixe em branco para usar o MOD; zero também substitui.");
    obj.edit15:setName("edit15");

    obj.rectangle15 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle15:setParent(obj.layout3);
    obj.rectangle15:setPadding({top=3,bottom=5});
    obj.rectangle15:setAlign("top");
    obj.rectangle15:setHeight(35);
    obj.rectangle15:setColor("black");
    obj.rectangle15:setName("rectangle15");

    obj.VIGOR = GUI.fromHandle(_obj_newObject("label"));
    obj.VIGOR:setParent(obj.rectangle15);
    obj.VIGOR:setMargins({left=5});
    obj.VIGOR:setAlign("left");
    obj.VIGOR:setHorzTextAlign("center");
    obj.VIGOR:setWidth(100);
    obj.VIGOR:setText("VIGOR");
    obj.VIGOR:setName("VIGOR");

    obj.edit16 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit16:setParent(obj.rectangle15);
    obj.edit16:setMargins({left=5});
    obj.edit16:setAlign("left");
    obj.edit16:setHorzTextAlign("center");
    obj.edit16:setWidth(40);
    obj.edit16:setField("VIG");
    obj.edit16:setName("edit16");

    obj.edit17 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit17:setParent(obj.rectangle15);
    obj.edit17:setMargins({left=5});
    obj.edit17:setAlign("left");
    obj.edit17:setHorzTextAlign("center");
    obj.edit17:setWidth(40);
    obj.edit17:setField("VIG_OUT");
    obj.edit17:setHint("Alternativa: substitui o MOD na rolagem do atributo. Deixe em branco para usar o MOD; zero também substitui.");
    obj.edit17:setName("edit17");

    obj.rectangle16 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle16:setParent(obj.layout3);
    obj.rectangle16:setAlign("top");
    obj.rectangle16:setMargins({top=15});
    obj.rectangle16:setHeight(40);
    obj.rectangle16:setColor("#1F2328");
    obj.rectangle16:setName("rectangle16");

    obj.label18 = GUI.fromHandle(_obj_newObject("label"));
    obj.label18:setParent(obj.rectangle16);
    obj.label18:setMargins({left=5});
    obj.label18:setHorzTextAlign("center");
    obj.label18:setAlign("left");
    obj.label18:setWidth(100);
    obj.label18:setText("MENTE");
    obj.label18:setName("label18");

    obj.label19 = GUI.fromHandle(_obj_newObject("label"));
    obj.label19:setParent(obj.rectangle16);
    obj.label19:setMargins({left=5});
    obj.label19:setHorzTextAlign("center");
    obj.label19:setAlign("left");
    obj.label19:setWidth(40);
    obj.label19:setText("MOD");
    obj.label19:setName("label19");

    obj.label20 = GUI.fromHandle(_obj_newObject("label"));
    obj.label20:setParent(obj.rectangle16);
    obj.label20:setMargins({left=5});
    obj.label20:setHorzTextAlign("center");
    obj.label20:setAlign("left");
    obj.label20:setWidth(40);
    obj.label20:setText("ALT");
    obj.label20:setHitTest(true);
    obj.label20:setHint("Alternativa: substitui o MOD na rolagem do atributo. Deixe em branco para usar o MOD; zero também substitui.");
    obj.label20:setName("label20");

    obj.rectangle17 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle17:setParent(obj.layout3);
    obj.rectangle17:setPadding({top=3,bottom=5});
    obj.rectangle17:setAlign("top");
    obj.rectangle17:setHeight(35);
    obj.rectangle17:setColor("black");
    obj.rectangle17:setName("rectangle17");

    obj.INTELIGENCIA = GUI.fromHandle(_obj_newObject("label"));
    obj.INTELIGENCIA:setParent(obj.rectangle17);
    obj.INTELIGENCIA:setMargins({left=5});
    obj.INTELIGENCIA:setAlign("left");
    obj.INTELIGENCIA:setHorzTextAlign("center");
    obj.INTELIGENCIA:setWidth(100);
    obj.INTELIGENCIA:setText("INTELIGÊNCIA");
    obj.INTELIGENCIA:setName("INTELIGENCIA");

    obj.edit18 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit18:setParent(obj.rectangle17);
    obj.edit18:setMargins({left=5});
    obj.edit18:setAlign("left");
    obj.edit18:setHorzTextAlign("center");
    obj.edit18:setWidth(40);
    obj.edit18:setField("INTE");
    obj.edit18:setName("edit18");

    obj.edit19 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit19:setParent(obj.rectangle17);
    obj.edit19:setMargins({left=5});
    obj.edit19:setAlign("left");
    obj.edit19:setHorzTextAlign("center");
    obj.edit19:setWidth(40);
    obj.edit19:setField("INTE_OUT");
    obj.edit19:setHint("Alternativa: substitui o MOD na rolagem do atributo. Deixe em branco para usar o MOD; zero também substitui.");
    obj.edit19:setName("edit19");

    obj.rectangle18 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle18:setParent(obj.layout3);
    obj.rectangle18:setPadding({top=3,bottom=5});
    obj.rectangle18:setAlign("top");
    obj.rectangle18:setHeight(35);
    obj.rectangle18:setColor("black");
    obj.rectangle18:setName("rectangle18");

    obj.PRESENCA = GUI.fromHandle(_obj_newObject("label"));
    obj.PRESENCA:setParent(obj.rectangle18);
    obj.PRESENCA:setMargins({left=5});
    obj.PRESENCA:setAlign("left");
    obj.PRESENCA:setHorzTextAlign("center");
    obj.PRESENCA:setWidth(100);
    obj.PRESENCA:setText("PRESENÇA");
    obj.PRESENCA:setName("PRESENCA");

    obj.edit20 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit20:setParent(obj.rectangle18);
    obj.edit20:setMargins({left=5});
    obj.edit20:setAlign("left");
    obj.edit20:setHorzTextAlign("center");
    obj.edit20:setWidth(40);
    obj.edit20:setField("PRE");
    obj.edit20:setName("edit20");

    obj.edit21 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit21:setParent(obj.rectangle18);
    obj.edit21:setMargins({left=5});
    obj.edit21:setAlign("left");
    obj.edit21:setHorzTextAlign("center");
    obj.edit21:setWidth(40);
    obj.edit21:setField("PRES_OUT");
    obj.edit21:setHint("Alternativa: substitui o MOD na rolagem do atributo. Deixe em branco para usar o MOD; zero também substitui.");
    obj.edit21:setName("edit21");

    obj.rectangle19 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle19:setParent(obj.layout3);
    obj.rectangle19:setPadding({top=3,bottom=5});
    obj.rectangle19:setAlign("top");
    obj.rectangle19:setHeight(35);
    obj.rectangle19:setColor("black");
    obj.rectangle19:setName("rectangle19");

    obj.SABEDORIA = GUI.fromHandle(_obj_newObject("label"));
    obj.SABEDORIA:setParent(obj.rectangle19);
    obj.SABEDORIA:setMargins({left=5});
    obj.SABEDORIA:setAlign("left");
    obj.SABEDORIA:setHorzTextAlign("center");
    obj.SABEDORIA:setWidth(100);
    obj.SABEDORIA:setText("SABEDORIA");
    obj.SABEDORIA:setName("SABEDORIA");

    obj.edit22 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit22:setParent(obj.rectangle19);
    obj.edit22:setMargins({left=5});
    obj.edit22:setAlign("left");
    obj.edit22:setHorzTextAlign("center");
    obj.edit22:setWidth(40);
    obj.edit22:setField("SAB");
    obj.edit22:setName("edit22");

    obj.edit23 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit23:setParent(obj.rectangle19);
    obj.edit23:setMargins({left=5});
    obj.edit23:setAlign("left");
    obj.edit23:setHorzTextAlign("center");
    obj.edit23:setWidth(40);
    obj.edit23:setField("SAB_OUT");
    obj.edit23:setHint("Alternativa: substitui o MOD na rolagem do atributo. Deixe em branco para usar o MOD; zero também substitui.");
    obj.edit23:setName("edit23");

    obj.layout4 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout4:setParent(obj.scrollBox1);
    obj.layout4:setLeft(240);
    obj.layout4:setTop(200);
    obj.layout4:setWidth(1300);
    obj.layout4:setHeight(600);
    obj.layout4:setName("layout4");

    obj.layout5 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout5:setParent(obj.layout4);
    obj.layout5:setAlign("top");
    obj.layout5:setHeight(700);
    obj.layout5:setName("layout5");

    obj.tabControl2 = GUI.fromHandle(_obj_newObject("tabControl"));
    obj.tabControl2:setParent(obj.layout5);
    obj.tabControl2:setAlign("left");
    obj.tabControl2:setWidth(350);
    obj.tabControl2:setName("tabControl2");

    obj.tab2 = GUI.fromHandle(_obj_newObject("tab"));
    obj.tab2:setParent(obj.tabControl2);
    obj.tab2:setTitle("Corpo");
    obj.tab2:setName("tab2");

    obj.layout6 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout6:setParent(obj.tab2);
    obj.layout6:setHeight(400);
    obj.layout6:setAlign("top");
    obj.layout6:setMargins({left=35});
    obj.layout6:setName("layout6");

    obj.label21 = GUI.fromHandle(_obj_newObject("label"));
    obj.label21:setParent(obj.layout6);
    obj.label21:setAlign("top");
    obj.label21:setHeight(50);
    obj.label21:setText("Corpo");
    obj.label21:setHorzTextAlign("center");
    obj.label21:setFontSize(20);
    obj.label21:setName("label21");

    obj.layout7 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout7:setParent(obj.layout6);
    obj.layout7:setHeight(30);
    obj.layout7:setAlign("top");
    obj.layout7:setMargins({top=3});
    obj.layout7:setName("layout7");

    obj.label22 = GUI.fromHandle(_obj_newObject("label"));
    obj.label22:setParent(obj.layout7);
    obj.label22:setText("Pericias");
    obj.label22:setTop(5);
    obj.label22:setHorzTextAlign("center");
    obj.label22:setAlign("left");
    obj.label22:setName("label22");

    obj.label23 = GUI.fromHandle(_obj_newObject("label"));
    obj.label23:setParent(obj.layout7);
    obj.label23:setText("Atr");
    obj.label23:setAlign("left");
    obj.label23:setMargins({left = 5});
    obj.label23:setWidth(30);
    obj.label23:setHorzTextAlign("center");
    obj.label23:setName("label23");

    obj.label24 = GUI.fromHandle(_obj_newObject("label"));
    obj.label24:setParent(obj.layout7);
    obj.label24:setText("Grad");
    obj.label24:setAlign("left");
    obj.label24:setMargins({left = 5});
    obj.label24:setWidth(30);
    obj.label24:setHorzTextAlign("center");
    obj.label24:setName("label24");

    obj.label25 = GUI.fromHandle(_obj_newObject("label"));
    obj.label25:setParent(obj.layout7);
    obj.label25:setText("Out");
    obj.label25:setAlign("left");
    obj.label25:setMargins({left = 5});
    obj.label25:setWidth(30);
    obj.label25:setHorzTextAlign("center");
    obj.label25:setName("label25");

    obj.label26 = GUI.fromHandle(_obj_newObject("label"));
    obj.label26:setParent(obj.layout7);
    obj.label26:setText("Total");
    obj.label26:setAlign("left");
    obj.label26:setMargins({left = 5});
    obj.label26:setWidth(30);
    obj.label26:setHorzTextAlign("center");
    obj.label26:setName("label26");

    obj.layout8 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout8:setParent(obj.layout6);
    obj.layout8:setHeight(30);
    obj.layout8:setAlign("top");
    obj.layout8:setMargins({top=3});
    obj.layout8:setName("layout8");

    obj.rectangle20 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle20:setParent(obj.layout8);
    obj.rectangle20:setColor("black");
    obj.rectangle20:setAlign("left");
    obj.rectangle20:setWidth(120);
    obj.rectangle20:setName("rectangle20");

    obj.Acrobacia = GUI.fromHandle(_obj_newObject("label"));
    obj.Acrobacia:setParent(obj.rectangle20);
    obj.Acrobacia:setName("Acrobacia");
    obj.Acrobacia:setText("Acrobacia");
    obj.Acrobacia:setTop(5);
    obj.Acrobacia:setHorzTextAlign("center");

    obj.edit24 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit24:setParent(obj.layout8);
    obj.edit24:setField("AGI");
    obj.edit24:setAlign("left");
    obj.edit24:setMargins({left = 5});
    obj.edit24:setWidth(30);
    obj.edit24:setHorzTextAlign("center");
    obj.edit24:setReadOnly(true);
    obj.edit24:setName("edit24");

    obj.edit25 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit25:setParent(obj.layout8);
    obj.edit25:setField("ACR_Grad");
    obj.edit25:setAlign("left");
    obj.edit25:setMargins({left = 5});
    obj.edit25:setWidth(30);
    obj.edit25:setHorzTextAlign("center");
    obj.edit25:setName("edit25");

    obj.edit26 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit26:setParent(obj.layout8);
    obj.edit26:setField("ACR_Out");
    obj.edit26:setAlign("left");
    obj.edit26:setMargins({left = 5});
    obj.edit26:setWidth(30);
    obj.edit26:setHorzTextAlign("center");
    obj.edit26:setName("edit26");

    obj.label27 = GUI.fromHandle(_obj_newObject("label"));
    obj.label27:setParent(obj.layout8);
    obj.label27:setField("ACR_Total");
    obj.label27:setAlign("left");
    obj.label27:setMargins({left = 5});
    obj.label27:setWidth(30);
    obj.label27:setHorzTextAlign("center");
    obj.label27:setName("label27");

    obj.layout9 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout9:setParent(obj.layout6);
    obj.layout9:setHeight(30);
    obj.layout9:setAlign("top");
    obj.layout9:setMargins({top=3});
    obj.layout9:setName("layout9");

    obj.rectangle21 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle21:setParent(obj.layout9);
    obj.rectangle21:setColor("black");
    obj.rectangle21:setAlign("left");
    obj.rectangle21:setWidth(120);
    obj.rectangle21:setName("rectangle21");

    obj.Atletismo = GUI.fromHandle(_obj_newObject("label"));
    obj.Atletismo:setParent(obj.rectangle21);
    obj.Atletismo:setName("Atletismo");
    obj.Atletismo:setText("Atletismo");
    obj.Atletismo:setTop(5);
    obj.Atletismo:setHorzTextAlign("center");

    obj.edit27 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit27:setParent(obj.layout9);
    obj.edit27:setField("FOR");
    obj.edit27:setAlign("left");
    obj.edit27:setMargins({left = 5});
    obj.edit27:setWidth(30);
    obj.edit27:setHorzTextAlign("center");
    obj.edit27:setReadOnly(true);
    obj.edit27:setName("edit27");

    obj.edit28 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit28:setParent(obj.layout9);
    obj.edit28:setField("ATL_Grad");
    obj.edit28:setAlign("left");
    obj.edit28:setMargins({left = 5});
    obj.edit28:setWidth(30);
    obj.edit28:setHorzTextAlign("center");
    obj.edit28:setName("edit28");

    obj.edit29 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit29:setParent(obj.layout9);
    obj.edit29:setField("ATL_Out");
    obj.edit29:setAlign("left");
    obj.edit29:setMargins({left = 5});
    obj.edit29:setWidth(30);
    obj.edit29:setHorzTextAlign("center");
    obj.edit29:setName("edit29");

    obj.label28 = GUI.fromHandle(_obj_newObject("label"));
    obj.label28:setParent(obj.layout9);
    obj.label28:setField("ATL_Total");
    obj.label28:setAlign("left");
    obj.label28:setMargins({left = 5});
    obj.label28:setWidth(30);
    obj.label28:setHorzTextAlign("center");
    obj.label28:setName("label28");

    obj.layout10 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout10:setParent(obj.layout6);
    obj.layout10:setHeight(30);
    obj.layout10:setAlign("top");
    obj.layout10:setMargins({top=3});
    obj.layout10:setName("layout10");

    obj.rectangle22 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle22:setParent(obj.layout10);
    obj.rectangle22:setColor("black");
    obj.rectangle22:setAlign("left");
    obj.rectangle22:setWidth(120);
    obj.rectangle22:setName("rectangle22");

    obj.CorpoACorpo = GUI.fromHandle(_obj_newObject("label"));
    obj.CorpoACorpo:setParent(obj.rectangle22);
    obj.CorpoACorpo:setName("CorpoACorpo");
    obj.CorpoACorpo:setText("Corpo-a-Corpo");
    obj.CorpoACorpo:setTop(5);
    obj.CorpoACorpo:setHorzTextAlign("center");

    obj.edit30 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit30:setParent(obj.layout10);
    obj.edit30:setField("LUT");
    obj.edit30:setAlign("left");
    obj.edit30:setMargins({left = 5});
    obj.edit30:setWidth(30);
    obj.edit30:setHorzTextAlign("center");
    obj.edit30:setReadOnly(true);
    obj.edit30:setName("edit30");

    obj.edit31 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit31:setParent(obj.layout10);
    obj.edit31:setField("COR_Grad");
    obj.edit31:setAlign("left");
    obj.edit31:setMargins({left = 5});
    obj.edit31:setWidth(30);
    obj.edit31:setHorzTextAlign("center");
    obj.edit31:setName("edit31");

    obj.edit32 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit32:setParent(obj.layout10);
    obj.edit32:setField("COR_Out");
    obj.edit32:setAlign("left");
    obj.edit32:setMargins({left = 5});
    obj.edit32:setWidth(30);
    obj.edit32:setHorzTextAlign("center");
    obj.edit32:setName("edit32");

    obj.label29 = GUI.fromHandle(_obj_newObject("label"));
    obj.label29:setParent(obj.layout10);
    obj.label29:setField("COR_Total");
    obj.label29:setAlign("left");
    obj.label29:setMargins({left = 5});
    obj.label29:setWidth(30);
    obj.label29:setHorzTextAlign("center");
    obj.label29:setName("label29");

    obj.layout11 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout11:setParent(obj.layout6);
    obj.layout11:setHeight(30);
    obj.layout11:setAlign("top");
    obj.layout11:setMargins({top=3});
    obj.layout11:setName("layout11");

    obj.rectangle23 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle23:setParent(obj.layout11);
    obj.rectangle23:setColor("black");
    obj.rectangle23:setAlign("left");
    obj.rectangle23:setWidth(120);
    obj.rectangle23:setName("rectangle23");

    obj.Furtividade = GUI.fromHandle(_obj_newObject("label"));
    obj.Furtividade:setParent(obj.rectangle23);
    obj.Furtividade:setName("Furtividade");
    obj.Furtividade:setText("Furtividade");
    obj.Furtividade:setTop(5);
    obj.Furtividade:setHorzTextAlign("center");

    obj.edit33 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit33:setParent(obj.layout11);
    obj.edit33:setField("AGI");
    obj.edit33:setAlign("left");
    obj.edit33:setMargins({left = 5});
    obj.edit33:setWidth(30);
    obj.edit33:setHorzTextAlign("center");
    obj.edit33:setReadOnly(true);
    obj.edit33:setName("edit33");

    obj.edit34 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit34:setParent(obj.layout11);
    obj.edit34:setField("FUR_Grad");
    obj.edit34:setAlign("left");
    obj.edit34:setMargins({left = 5});
    obj.edit34:setWidth(30);
    obj.edit34:setHorzTextAlign("center");
    obj.edit34:setName("edit34");

    obj.edit35 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit35:setParent(obj.layout11);
    obj.edit35:setField("FUR_Out");
    obj.edit35:setAlign("left");
    obj.edit35:setMargins({left = 5});
    obj.edit35:setWidth(30);
    obj.edit35:setHorzTextAlign("center");
    obj.edit35:setName("edit35");

    obj.label30 = GUI.fromHandle(_obj_newObject("label"));
    obj.label30:setParent(obj.layout11);
    obj.label30:setField("FUR_Total");
    obj.label30:setAlign("left");
    obj.label30:setMargins({left = 5});
    obj.label30:setWidth(30);
    obj.label30:setHorzTextAlign("center");
    obj.label30:setName("label30");

    obj.layout12 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout12:setParent(obj.layout6);
    obj.layout12:setHeight(30);
    obj.layout12:setAlign("top");
    obj.layout12:setMargins({top=3});
    obj.layout12:setName("layout12");

    obj.rectangle24 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle24:setParent(obj.layout12);
    obj.rectangle24:setColor("black");
    obj.rectangle24:setAlign("left");
    obj.rectangle24:setWidth(120);
    obj.rectangle24:setName("rectangle24");

    obj.Prestidigitacao = GUI.fromHandle(_obj_newObject("label"));
    obj.Prestidigitacao:setParent(obj.rectangle24);
    obj.Prestidigitacao:setName("Prestidigitacao");
    obj.Prestidigitacao:setText("Prestidigitação");
    obj.Prestidigitacao:setTop(5);
    obj.Prestidigitacao:setHorzTextAlign("center");

    obj.edit36 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit36:setParent(obj.layout12);
    obj.edit36:setField("DES");
    obj.edit36:setAlign("left");
    obj.edit36:setMargins({left = 5});
    obj.edit36:setWidth(30);
    obj.edit36:setHorzTextAlign("center");
    obj.edit36:setReadOnly(true);
    obj.edit36:setName("edit36");

    obj.edit37 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit37:setParent(obj.layout12);
    obj.edit37:setField("PRE_Grad");
    obj.edit37:setAlign("left");
    obj.edit37:setMargins({left = 5});
    obj.edit37:setWidth(30);
    obj.edit37:setHorzTextAlign("center");
    obj.edit37:setName("edit37");

    obj.edit38 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit38:setParent(obj.layout12);
    obj.edit38:setField("PRE_Out");
    obj.edit38:setAlign("left");
    obj.edit38:setMargins({left = 5});
    obj.edit38:setWidth(30);
    obj.edit38:setHorzTextAlign("center");
    obj.edit38:setName("edit38");

    obj.label31 = GUI.fromHandle(_obj_newObject("label"));
    obj.label31:setParent(obj.layout12);
    obj.label31:setField("PRE_Total");
    obj.label31:setAlign("left");
    obj.label31:setMargins({left = 5});
    obj.label31:setWidth(30);
    obj.label31:setHorzTextAlign("center");
    obj.label31:setName("label31");

    obj.layout13 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout13:setParent(obj.layout6);
    obj.layout13:setHeight(30);
    obj.layout13:setAlign("top");
    obj.layout13:setMargins({top=3});
    obj.layout13:setName("layout13");

    obj.rectangle25 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle25:setParent(obj.layout13);
    obj.rectangle25:setColor("black");
    obj.rectangle25:setAlign("left");
    obj.rectangle25:setWidth(120);
    obj.rectangle25:setName("rectangle25");

    obj.VeiculosMagicos = GUI.fromHandle(_obj_newObject("label"));
    obj.VeiculosMagicos:setParent(obj.rectangle25);
    obj.VeiculosMagicos:setName("VeiculosMagicos");
    obj.VeiculosMagicos:setText("Veiculos Mágicos");
    obj.VeiculosMagicos:setTop(5);
    obj.VeiculosMagicos:setHorzTextAlign("center");

    obj.edit39 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit39:setParent(obj.layout13);
    obj.edit39:setField("AGI");
    obj.edit39:setAlign("left");
    obj.edit39:setMargins({left = 5});
    obj.edit39:setWidth(30);
    obj.edit39:setHorzTextAlign("center");
    obj.edit39:setReadOnly(true);
    obj.edit39:setName("edit39");

    obj.edit40 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit40:setParent(obj.layout13);
    obj.edit40:setField("VEI_Grad");
    obj.edit40:setAlign("left");
    obj.edit40:setMargins({left = 5});
    obj.edit40:setWidth(30);
    obj.edit40:setHorzTextAlign("center");
    obj.edit40:setName("edit40");

    obj.edit41 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit41:setParent(obj.layout13);
    obj.edit41:setField("VEI_Out");
    obj.edit41:setAlign("left");
    obj.edit41:setMargins({left = 5});
    obj.edit41:setWidth(30);
    obj.edit41:setHorzTextAlign("center");
    obj.edit41:setName("edit41");

    obj.label32 = GUI.fromHandle(_obj_newObject("label"));
    obj.label32:setParent(obj.layout13);
    obj.label32:setField("VEI_Total");
    obj.label32:setAlign("left");
    obj.label32:setMargins({left = 5});
    obj.label32:setWidth(30);
    obj.label32:setHorzTextAlign("center");
    obj.label32:setName("label32");

    obj.tab3 = GUI.fromHandle(_obj_newObject("tab"));
    obj.tab3:setParent(obj.tabControl2);
    obj.tab3:setTitle("Mente");
    obj.tab3:setWidth(134);
    obj.tab3:setName("tab3");

    obj.layout14 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout14:setParent(obj.tab3);
    obj.layout14:setHeight(500);
    obj.layout14:setMargins({left=35});
    obj.layout14:setAlign("top");
    obj.layout14:setName("layout14");

    obj.label33 = GUI.fromHandle(_obj_newObject("label"));
    obj.label33:setParent(obj.layout14);
    obj.label33:setAlign("top");
    obj.label33:setHeight(50);
    obj.label33:setText("Mente");
    obj.label33:setHorzTextAlign("center");
    obj.label33:setFontSize(20);
    obj.label33:setName("label33");

    obj.layout15 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout15:setParent(obj.layout14);
    obj.layout15:setHeight(30);
    obj.layout15:setAlign("top");
    obj.layout15:setMargins({top=3});
    obj.layout15:setName("layout15");

    obj.label34 = GUI.fromHandle(_obj_newObject("label"));
    obj.label34:setParent(obj.layout15);
    obj.label34:setText("Pericias");
    obj.label34:setTop(5);
    obj.label34:setHorzTextAlign("center");
    obj.label34:setAlign("left");
    obj.label34:setName("label34");

    obj.label35 = GUI.fromHandle(_obj_newObject("label"));
    obj.label35:setParent(obj.layout15);
    obj.label35:setText("Atr");
    obj.label35:setAlign("left");
    obj.label35:setMargins({left = 5});
    obj.label35:setWidth(30);
    obj.label35:setHorzTextAlign("center");
    obj.label35:setName("label35");

    obj.label36 = GUI.fromHandle(_obj_newObject("label"));
    obj.label36:setParent(obj.layout15);
    obj.label36:setText("Grad");
    obj.label36:setAlign("left");
    obj.label36:setMargins({left = 5});
    obj.label36:setWidth(30);
    obj.label36:setHorzTextAlign("center");
    obj.label36:setName("label36");

    obj.label37 = GUI.fromHandle(_obj_newObject("label"));
    obj.label37:setParent(obj.layout15);
    obj.label37:setText("Out");
    obj.label37:setAlign("left");
    obj.label37:setMargins({left = 5});
    obj.label37:setWidth(30);
    obj.label37:setHorzTextAlign("center");
    obj.label37:setName("label37");

    obj.label38 = GUI.fromHandle(_obj_newObject("label"));
    obj.label38:setParent(obj.layout15);
    obj.label38:setText("Total");
    obj.label38:setAlign("left");
    obj.label38:setMargins({left = 5});
    obj.label38:setWidth(30);
    obj.label38:setHorzTextAlign("center");
    obj.label38:setName("label38");

    obj.layout16 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout16:setParent(obj.layout14);
    obj.layout16:setHeight(30);
    obj.layout16:setAlign("top");
    obj.layout16:setMargins({top=3});
    obj.layout16:setName("layout16");

    obj.rectangle26 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle26:setParent(obj.layout16);
    obj.rectangle26:setColor("black");
    obj.rectangle26:setAlign("left");
    obj.rectangle26:setWidth(120);
    obj.rectangle26:setName("rectangle26");

    obj.Concentracao = GUI.fromHandle(_obj_newObject("label"));
    obj.Concentracao:setParent(obj.rectangle26);
    obj.Concentracao:setName("Concentracao");
    obj.Concentracao:setText("Concentração");
    obj.Concentracao:setTop(5);
    obj.Concentracao:setHorzTextAlign("center");

    obj.edit42 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit42:setParent(obj.layout16);
    obj.edit42:setField("SAB");
    obj.edit42:setAlign("left");
    obj.edit42:setMargins({left = 5});
    obj.edit42:setWidth(30);
    obj.edit42:setHorzTextAlign("center");
    obj.edit42:setReadOnly(true);
    obj.edit42:setName("edit42");

    obj.edit43 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit43:setParent(obj.layout16);
    obj.edit43:setField("CON_Grad");
    obj.edit43:setAlign("left");
    obj.edit43:setMargins({left = 5});
    obj.edit43:setWidth(30);
    obj.edit43:setHorzTextAlign("center");
    obj.edit43:setName("edit43");

    obj.edit44 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit44:setParent(obj.layout16);
    obj.edit44:setField("CON_Out");
    obj.edit44:setAlign("left");
    obj.edit44:setMargins({left = 5});
    obj.edit44:setWidth(30);
    obj.edit44:setHorzTextAlign("center");
    obj.edit44:setName("edit44");

    obj.label39 = GUI.fromHandle(_obj_newObject("label"));
    obj.label39:setParent(obj.layout16);
    obj.label39:setField("CON_Total");
    obj.label39:setAlign("left");
    obj.label39:setMargins({left = 5});
    obj.label39:setWidth(30);
    obj.label39:setHorzTextAlign("center");
    obj.label39:setName("label39");

    obj.layout17 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout17:setParent(obj.layout14);
    obj.layout17:setHeight(30);
    obj.layout17:setAlign("top");
    obj.layout17:setMargins({top=3});
    obj.layout17:setName("layout17");

    obj.rectangle27 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle27:setParent(obj.layout17);
    obj.rectangle27:setColor("black");
    obj.rectangle27:setAlign("left");
    obj.rectangle27:setWidth(120);
    obj.rectangle27:setName("rectangle27");

    obj.Enganacao = GUI.fromHandle(_obj_newObject("label"));
    obj.Enganacao:setParent(obj.rectangle27);
    obj.Enganacao:setName("Enganacao");
    obj.Enganacao:setText("Enganação");
    obj.Enganacao:setTop(5);
    obj.Enganacao:setHorzTextAlign("center");

    obj.edit45 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit45:setParent(obj.layout17);
    obj.edit45:setField("PRE");
    obj.edit45:setAlign("left");
    obj.edit45:setMargins({left = 5});
    obj.edit45:setWidth(30);
    obj.edit45:setHorzTextAlign("center");
    obj.edit45:setReadOnly(true);
    obj.edit45:setName("edit45");

    obj.edit46 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit46:setParent(obj.layout17);
    obj.edit46:setField("ENG_Grad");
    obj.edit46:setAlign("left");
    obj.edit46:setMargins({left = 5});
    obj.edit46:setWidth(30);
    obj.edit46:setHorzTextAlign("center");
    obj.edit46:setName("edit46");

    obj.edit47 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit47:setParent(obj.layout17);
    obj.edit47:setField("ENG_Out");
    obj.edit47:setAlign("left");
    obj.edit47:setMargins({left = 5});
    obj.edit47:setWidth(30);
    obj.edit47:setHorzTextAlign("center");
    obj.edit47:setName("edit47");

    obj.label40 = GUI.fromHandle(_obj_newObject("label"));
    obj.label40:setParent(obj.layout17);
    obj.label40:setField("ENG_Total");
    obj.label40:setAlign("left");
    obj.label40:setMargins({left = 5});
    obj.label40:setWidth(30);
    obj.label40:setHorzTextAlign("center");
    obj.label40:setName("label40");

    obj.layout18 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout18:setParent(obj.layout14);
    obj.layout18:setHeight(30);
    obj.layout18:setAlign("top");
    obj.layout18:setMargins({top=3});
    obj.layout18:setName("layout18");

    obj.rectangle28 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle28:setParent(obj.layout18);
    obj.rectangle28:setColor("black");
    obj.rectangle28:setAlign("left");
    obj.rectangle28:setWidth(120);
    obj.rectangle28:setName("rectangle28");

    obj.Intimidacao = GUI.fromHandle(_obj_newObject("label"));
    obj.Intimidacao:setParent(obj.rectangle28);
    obj.Intimidacao:setName("Intimidacao");
    obj.Intimidacao:setText("Intimidação");
    obj.Intimidacao:setTop(5);
    obj.Intimidacao:setHorzTextAlign("center");

    obj.edit48 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit48:setParent(obj.layout18);
    obj.edit48:setField("PRE");
    obj.edit48:setAlign("left");
    obj.edit48:setMargins({left = 5});
    obj.edit48:setWidth(30);
    obj.edit48:setHorzTextAlign("center");
    obj.edit48:setReadOnly(true);
    obj.edit48:setName("edit48");

    obj.edit49 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit49:setParent(obj.layout18);
    obj.edit49:setField("INT_Grad");
    obj.edit49:setAlign("left");
    obj.edit49:setMargins({left = 5});
    obj.edit49:setWidth(30);
    obj.edit49:setHorzTextAlign("center");
    obj.edit49:setName("edit49");

    obj.edit50 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit50:setParent(obj.layout18);
    obj.edit50:setField("INT_Out");
    obj.edit50:setAlign("left");
    obj.edit50:setMargins({left = 5});
    obj.edit50:setWidth(30);
    obj.edit50:setHorzTextAlign("center");
    obj.edit50:setName("edit50");

    obj.label41 = GUI.fromHandle(_obj_newObject("label"));
    obj.label41:setParent(obj.layout18);
    obj.label41:setField("INT_Total");
    obj.label41:setAlign("left");
    obj.label41:setMargins({left = 5});
    obj.label41:setWidth(30);
    obj.label41:setHorzTextAlign("center");
    obj.label41:setName("label41");

    obj.layout19 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout19:setParent(obj.layout14);
    obj.layout19:setHeight(30);
    obj.layout19:setAlign("top");
    obj.layout19:setMargins({top=3});
    obj.layout19:setName("layout19");

    obj.rectangle29 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle29:setParent(obj.layout19);
    obj.rectangle29:setColor("black");
    obj.rectangle29:setAlign("left");
    obj.rectangle29:setWidth(120);
    obj.rectangle29:setName("rectangle29");

    obj.Intuicao = GUI.fromHandle(_obj_newObject("label"));
    obj.Intuicao:setParent(obj.rectangle29);
    obj.Intuicao:setName("Intuicao");
    obj.Intuicao:setText("Intuição");
    obj.Intuicao:setTop(5);
    obj.Intuicao:setHorzTextAlign("center");

    obj.edit51 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit51:setParent(obj.layout19);
    obj.edit51:setField("SAB");
    obj.edit51:setAlign("left");
    obj.edit51:setMargins({left = 5});
    obj.edit51:setWidth(30);
    obj.edit51:setHorzTextAlign("center");
    obj.edit51:setReadOnly(true);
    obj.edit51:setName("edit51");

    obj.edit52 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit52:setParent(obj.layout19);
    obj.edit52:setField("INTU_Grad");
    obj.edit52:setAlign("left");
    obj.edit52:setMargins({left = 5});
    obj.edit52:setWidth(30);
    obj.edit52:setHorzTextAlign("center");
    obj.edit52:setName("edit52");

    obj.edit53 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit53:setParent(obj.layout19);
    obj.edit53:setField("INTU_Out");
    obj.edit53:setAlign("left");
    obj.edit53:setMargins({left = 5});
    obj.edit53:setWidth(30);
    obj.edit53:setHorzTextAlign("center");
    obj.edit53:setName("edit53");

    obj.label42 = GUI.fromHandle(_obj_newObject("label"));
    obj.label42:setParent(obj.layout19);
    obj.label42:setField("INTU_Total");
    obj.label42:setAlign("left");
    obj.label42:setMargins({left = 5});
    obj.label42:setWidth(30);
    obj.label42:setHorzTextAlign("center");
    obj.label42:setName("label42");

    obj.layout20 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout20:setParent(obj.layout14);
    obj.layout20:setHeight(30);
    obj.layout20:setAlign("top");
    obj.layout20:setMargins({top=3});
    obj.layout20:setName("layout20");

    obj.rectangle30 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle30:setParent(obj.layout20);
    obj.rectangle30:setColor("black");
    obj.rectangle30:setAlign("left");
    obj.rectangle30:setWidth(120);
    obj.rectangle30:setName("rectangle30");

    obj.Investigacao = GUI.fromHandle(_obj_newObject("label"));
    obj.Investigacao:setParent(obj.rectangle30);
    obj.Investigacao:setName("Investigacao");
    obj.Investigacao:setText("Investigação");
    obj.Investigacao:setTop(5);
    obj.Investigacao:setHorzTextAlign("center");

    obj.edit54 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit54:setParent(obj.layout20);
    obj.edit54:setField("INTE");
    obj.edit54:setAlign("left");
    obj.edit54:setMargins({left = 5});
    obj.edit54:setWidth(30);
    obj.edit54:setHorzTextAlign("center");
    obj.edit54:setReadOnly(true);
    obj.edit54:setName("edit54");

    obj.edit55 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit55:setParent(obj.layout20);
    obj.edit55:setField("INV_Grad");
    obj.edit55:setAlign("left");
    obj.edit55:setMargins({left = 5});
    obj.edit55:setWidth(30);
    obj.edit55:setHorzTextAlign("center");
    obj.edit55:setName("edit55");

    obj.edit56 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit56:setParent(obj.layout20);
    obj.edit56:setField("INV_Out");
    obj.edit56:setAlign("left");
    obj.edit56:setMargins({left = 5});
    obj.edit56:setWidth(30);
    obj.edit56:setHorzTextAlign("center");
    obj.edit56:setName("edit56");

    obj.label43 = GUI.fromHandle(_obj_newObject("label"));
    obj.label43:setParent(obj.layout20);
    obj.label43:setField("INV_Total");
    obj.label43:setAlign("left");
    obj.label43:setMargins({left = 5});
    obj.label43:setWidth(30);
    obj.label43:setHorzTextAlign("center");
    obj.label43:setName("label43");

    obj.layout21 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout21:setParent(obj.layout14);
    obj.layout21:setHeight(30);
    obj.layout21:setAlign("top");
    obj.layout21:setMargins({top=3});
    obj.layout21:setName("layout21");

    obj.rectangle31 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle31:setParent(obj.layout21);
    obj.rectangle31:setColor("black");
    obj.rectangle31:setAlign("left");
    obj.rectangle31:setWidth(120);
    obj.rectangle31:setName("rectangle31");

    obj.Percepcao = GUI.fromHandle(_obj_newObject("label"));
    obj.Percepcao:setParent(obj.rectangle31);
    obj.Percepcao:setName("Percepcao");
    obj.Percepcao:setText("Percepção");
    obj.Percepcao:setTop(5);
    obj.Percepcao:setHorzTextAlign("center");

    obj.edit57 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit57:setParent(obj.layout21);
    obj.edit57:setField("SAB");
    obj.edit57:setAlign("left");
    obj.edit57:setMargins({left = 5});
    obj.edit57:setWidth(30);
    obj.edit57:setHorzTextAlign("center");
    obj.edit57:setReadOnly(true);
    obj.edit57:setName("edit57");

    obj.edit58 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit58:setParent(obj.layout21);
    obj.edit58:setField("PERC_Grad");
    obj.edit58:setAlign("left");
    obj.edit58:setMargins({left = 5});
    obj.edit58:setWidth(30);
    obj.edit58:setHorzTextAlign("center");
    obj.edit58:setName("edit58");

    obj.edit59 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit59:setParent(obj.layout21);
    obj.edit59:setField("PERC_Out");
    obj.edit59:setAlign("left");
    obj.edit59:setMargins({left = 5});
    obj.edit59:setWidth(30);
    obj.edit59:setHorzTextAlign("center");
    obj.edit59:setName("edit59");

    obj.label44 = GUI.fromHandle(_obj_newObject("label"));
    obj.label44:setParent(obj.layout21);
    obj.label44:setField("PERC_Total");
    obj.label44:setAlign("left");
    obj.label44:setMargins({left = 5});
    obj.label44:setWidth(30);
    obj.label44:setHorzTextAlign("center");
    obj.label44:setName("label44");

    obj.layout22 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout22:setParent(obj.layout14);
    obj.layout22:setHeight(30);
    obj.layout22:setAlign("top");
    obj.layout22:setMargins({top=3});
    obj.layout22:setName("layout22");

    obj.rectangle32 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle32:setParent(obj.layout22);
    obj.rectangle32:setColor("black");
    obj.rectangle32:setAlign("left");
    obj.rectangle32:setWidth(120);
    obj.rectangle32:setName("rectangle32");

    obj.Persuacao = GUI.fromHandle(_obj_newObject("label"));
    obj.Persuacao:setParent(obj.rectangle32);
    obj.Persuacao:setName("Persuacao");
    obj.Persuacao:setText("Persuasão");
    obj.Persuacao:setTop(5);
    obj.Persuacao:setHorzTextAlign("center");

    obj.edit60 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit60:setParent(obj.layout22);
    obj.edit60:setField("PRE");
    obj.edit60:setAlign("left");
    obj.edit60:setMargins({left = 5});
    obj.edit60:setWidth(30);
    obj.edit60:setHorzTextAlign("center");
    obj.edit60:setReadOnly(true);
    obj.edit60:setName("edit60");

    obj.edit61 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit61:setParent(obj.layout22);
    obj.edit61:setField("PERS_Grad");
    obj.edit61:setAlign("left");
    obj.edit61:setMargins({left = 5});
    obj.edit61:setWidth(30);
    obj.edit61:setHorzTextAlign("center");
    obj.edit61:setName("edit61");

    obj.edit62 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit62:setParent(obj.layout22);
    obj.edit62:setField("PERS_Out");
    obj.edit62:setAlign("left");
    obj.edit62:setMargins({left = 5});
    obj.edit62:setWidth(30);
    obj.edit62:setHorzTextAlign("center");
    obj.edit62:setName("edit62");

    obj.label45 = GUI.fromHandle(_obj_newObject("label"));
    obj.label45:setParent(obj.layout22);
    obj.label45:setField("PERS_Total");
    obj.label45:setAlign("left");
    obj.label45:setMargins({left = 5});
    obj.label45:setWidth(30);
    obj.label45:setHorzTextAlign("center");
    obj.label45:setName("label45");

    obj.layout23 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout23:setParent(obj.layout14);
    obj.layout23:setHeight(30);
    obj.layout23:setAlign("top");
    obj.layout23:setMargins({top=3});
    obj.layout23:setName("layout23");

    obj.rectangle33 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle33:setParent(obj.layout23);
    obj.rectangle33:setColor("black");
    obj.rectangle33:setAlign("left");
    obj.rectangle33:setWidth(120);
    obj.rectangle33:setName("rectangle33");

    obj.Tratamento = GUI.fromHandle(_obj_newObject("label"));
    obj.Tratamento:setParent(obj.rectangle33);
    obj.Tratamento:setName("Tratamento");
    obj.Tratamento:setText("Tratamento");
    obj.Tratamento:setTop(5);
    obj.Tratamento:setHorzTextAlign("center");

    obj.edit63 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit63:setParent(obj.layout23);
    obj.edit63:setField("INTE");
    obj.edit63:setAlign("left");
    obj.edit63:setMargins({left = 5});
    obj.edit63:setWidth(30);
    obj.edit63:setHorzTextAlign("center");
    obj.edit63:setReadOnly(true);
    obj.edit63:setName("edit63");

    obj.edit64 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit64:setParent(obj.layout23);
    obj.edit64:setField("TRA_Grad");
    obj.edit64:setAlign("left");
    obj.edit64:setMargins({left = 5});
    obj.edit64:setWidth(30);
    obj.edit64:setHorzTextAlign("center");
    obj.edit64:setName("edit64");

    obj.edit65 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit65:setParent(obj.layout23);
    obj.edit65:setField("TRA_Out");
    obj.edit65:setAlign("left");
    obj.edit65:setMargins({left = 5});
    obj.edit65:setWidth(30);
    obj.edit65:setHorzTextAlign("center");
    obj.edit65:setName("edit65");

    obj.label46 = GUI.fromHandle(_obj_newObject("label"));
    obj.label46:setParent(obj.layout23);
    obj.label46:setField("TRA_Total");
    obj.label46:setAlign("left");
    obj.label46:setMargins({left = 5});
    obj.label46:setWidth(30);
    obj.label46:setHorzTextAlign("center");
    obj.label46:setName("label46");

    obj.tab4 = GUI.fromHandle(_obj_newObject("tab"));
    obj.tab4:setParent(obj.tabControl2);
    obj.tab4:setTitle("Conhecimentos");
    obj.tab4:setName("tab4");

    obj.layout24 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout24:setParent(obj.tab4);
    obj.layout24:setHeight(600);
    obj.layout24:setMargins({left=35});
    obj.layout24:setAlign("top");
    obj.layout24:setName("layout24");

    obj.label47 = GUI.fromHandle(_obj_newObject("label"));
    obj.label47:setParent(obj.layout24);
    obj.label47:setAlign("top");
    obj.label47:setHeight(50);
    obj.label47:setText("Conhecimentos");
    obj.label47:setHorzTextAlign("center");
    obj.label47:setFontSize(20);
    obj.label47:setName("label47");

    obj.layout25 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout25:setParent(obj.layout24);
    obj.layout25:setHeight(30);
    obj.layout25:setAlign("top");
    obj.layout25:setMargins({top=3});
    obj.layout25:setName("layout25");

    obj.label48 = GUI.fromHandle(_obj_newObject("label"));
    obj.label48:setParent(obj.layout25);
    obj.label48:setText("Pericias");
    obj.label48:setTop(5);
    obj.label48:setHorzTextAlign("center");
    obj.label48:setAlign("left");
    obj.label48:setName("label48");

    obj.label49 = GUI.fromHandle(_obj_newObject("label"));
    obj.label49:setParent(obj.layout25);
    obj.label49:setText("Atr");
    obj.label49:setAlign("left");
    obj.label49:setMargins({left = 5});
    obj.label49:setWidth(30);
    obj.label49:setHorzTextAlign("center");
    obj.label49:setName("label49");

    obj.label50 = GUI.fromHandle(_obj_newObject("label"));
    obj.label50:setParent(obj.layout25);
    obj.label50:setText("Grad");
    obj.label50:setAlign("left");
    obj.label50:setMargins({left = 5});
    obj.label50:setWidth(30);
    obj.label50:setHorzTextAlign("center");
    obj.label50:setName("label50");

    obj.label51 = GUI.fromHandle(_obj_newObject("label"));
    obj.label51:setParent(obj.layout25);
    obj.label51:setText("Out");
    obj.label51:setAlign("left");
    obj.label51:setMargins({left = 5});
    obj.label51:setWidth(30);
    obj.label51:setHorzTextAlign("center");
    obj.label51:setName("label51");

    obj.label52 = GUI.fromHandle(_obj_newObject("label"));
    obj.label52:setParent(obj.layout25);
    obj.label52:setText("Total");
    obj.label52:setAlign("left");
    obj.label52:setMargins({left = 5});
    obj.label52:setWidth(30);
    obj.label52:setHorzTextAlign("center");
    obj.label52:setName("label52");

    obj.layout26 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout26:setParent(obj.layout24);
    obj.layout26:setHeight(30);
    obj.layout26:setAlign("top");
    obj.layout26:setMargins({top=3});
    obj.layout26:setName("layout26");

    obj.rectangle34 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle34:setParent(obj.layout26);
    obj.rectangle34:setColor("black");
    obj.rectangle34:setAlign("left");
    obj.rectangle34:setWidth(120);
    obj.rectangle34:setName("rectangle34");

    obj.Atualidades = GUI.fromHandle(_obj_newObject("label"));
    obj.Atualidades:setParent(obj.rectangle34);
    obj.Atualidades:setName("Atualidades");
    obj.Atualidades:setText("Atualidades");
    obj.Atualidades:setTop(5);
    obj.Atualidades:setHorzTextAlign("center");

    obj.edit66 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit66:setParent(obj.layout26);
    obj.edit66:setField("INTE");
    obj.edit66:setAlign("left");
    obj.edit66:setMargins({left = 5});
    obj.edit66:setWidth(30);
    obj.edit66:setHorzTextAlign("center");
    obj.edit66:setReadOnly(true);
    obj.edit66:setName("edit66");

    obj.edit67 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit67:setParent(obj.layout26);
    obj.edit67:setField("ATU_Grad");
    obj.edit67:setAlign("left");
    obj.edit67:setMargins({left = 5});
    obj.edit67:setWidth(30);
    obj.edit67:setHorzTextAlign("center");
    obj.edit67:setName("edit67");

    obj.edit68 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit68:setParent(obj.layout26);
    obj.edit68:setField("ATU_Out");
    obj.edit68:setAlign("left");
    obj.edit68:setMargins({left = 5});
    obj.edit68:setWidth(30);
    obj.edit68:setHorzTextAlign("center");
    obj.edit68:setName("edit68");

    obj.label53 = GUI.fromHandle(_obj_newObject("label"));
    obj.label53:setParent(obj.layout26);
    obj.label53:setField("ATU_Total");
    obj.label53:setAlign("left");
    obj.label53:setMargins({left = 5});
    obj.label53:setWidth(30);
    obj.label53:setHorzTextAlign("center");
    obj.label53:setName("label53");

    obj.layout27 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout27:setParent(obj.layout24);
    obj.layout27:setHeight(30);
    obj.layout27:setAlign("top");
    obj.layout27:setMargins({top=3});
    obj.layout27:setName("layout27");

    obj.rectangle35 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle35:setParent(obj.layout27);
    obj.rectangle35:setColor("black");
    obj.rectangle35:setAlign("left");
    obj.rectangle35:setWidth(120);
    obj.rectangle35:setName("rectangle35");

    obj.Adivinhacao = GUI.fromHandle(_obj_newObject("label"));
    obj.Adivinhacao:setParent(obj.rectangle35);
    obj.Adivinhacao:setName("Adivinhacao");
    obj.Adivinhacao:setText("Adivinhação");
    obj.Adivinhacao:setTop(5);
    obj.Adivinhacao:setHorzTextAlign("center");

    obj.edit69 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit69:setParent(obj.layout27);
    obj.edit69:setField("INTE");
    obj.edit69:setAlign("left");
    obj.edit69:setMargins({left = 5});
    obj.edit69:setWidth(30);
    obj.edit69:setHorzTextAlign("center");
    obj.edit69:setReadOnly(true);
    obj.edit69:setName("edit69");

    obj.edit70 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit70:setParent(obj.layout27);
    obj.edit70:setField("C_ADI_Grad");
    obj.edit70:setAlign("left");
    obj.edit70:setMargins({left = 5});
    obj.edit70:setWidth(30);
    obj.edit70:setHorzTextAlign("center");
    obj.edit70:setName("edit70");

    obj.edit71 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit71:setParent(obj.layout27);
    obj.edit71:setField("C_ADI_Out");
    obj.edit71:setAlign("left");
    obj.edit71:setMargins({left = 5});
    obj.edit71:setWidth(30);
    obj.edit71:setHorzTextAlign("center");
    obj.edit71:setName("edit71");

    obj.label54 = GUI.fromHandle(_obj_newObject("label"));
    obj.label54:setParent(obj.layout27);
    obj.label54:setField("C_ADI_Total");
    obj.label54:setAlign("left");
    obj.label54:setMargins({left = 5});
    obj.label54:setWidth(30);
    obj.label54:setHorzTextAlign("center");
    obj.label54:setName("label54");

    obj.layout28 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout28:setParent(obj.layout24);
    obj.layout28:setHeight(30);
    obj.layout28:setAlign("top");
    obj.layout28:setMargins({top=3});
    obj.layout28:setName("layout28");

    obj.rectangle36 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle36:setParent(obj.layout28);
    obj.rectangle36:setColor("black");
    obj.rectangle36:setAlign("left");
    obj.rectangle36:setWidth(120);
    obj.rectangle36:setName("rectangle36");

    obj.Azaracao = GUI.fromHandle(_obj_newObject("label"));
    obj.Azaracao:setParent(obj.rectangle36);
    obj.Azaracao:setName("Azaracao");
    obj.Azaracao:setText("Azaração");
    obj.Azaracao:setTop(5);
    obj.Azaracao:setHorzTextAlign("center");

    obj.edit72 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit72:setParent(obj.layout28);
    obj.edit72:setField("INTE");
    obj.edit72:setAlign("left");
    obj.edit72:setMargins({left = 5});
    obj.edit72:setWidth(30);
    obj.edit72:setHorzTextAlign("center");
    obj.edit72:setReadOnly(true);
    obj.edit72:setName("edit72");

    obj.edit73 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit73:setParent(obj.layout28);
    obj.edit73:setField("C_AZA_Grad");
    obj.edit73:setAlign("left");
    obj.edit73:setMargins({left = 5});
    obj.edit73:setWidth(30);
    obj.edit73:setHorzTextAlign("center");
    obj.edit73:setName("edit73");

    obj.edit74 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit74:setParent(obj.layout28);
    obj.edit74:setField("C_AZA_Out");
    obj.edit74:setAlign("left");
    obj.edit74:setMargins({left = 5});
    obj.edit74:setWidth(30);
    obj.edit74:setHorzTextAlign("center");
    obj.edit74:setName("edit74");

    obj.label55 = GUI.fromHandle(_obj_newObject("label"));
    obj.label55:setParent(obj.layout28);
    obj.label55:setField("C_AZA_Total");
    obj.label55:setAlign("left");
    obj.label55:setMargins({left = 5});
    obj.label55:setWidth(30);
    obj.label55:setHorzTextAlign("center");
    obj.label55:setName("label55");

    obj.layout29 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout29:setParent(obj.layout24);
    obj.layout29:setHeight(30);
    obj.layout29:setAlign("top");
    obj.layout29:setMargins({top=3});
    obj.layout29:setName("layout29");

    obj.rectangle37 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle37:setParent(obj.layout29);
    obj.rectangle37:setColor("black");
    obj.rectangle37:setAlign("left");
    obj.rectangle37:setWidth(120);
    obj.rectangle37:setName("rectangle37");

    obj.ContraFeitico = GUI.fromHandle(_obj_newObject("label"));
    obj.ContraFeitico:setParent(obj.rectangle37);
    obj.ContraFeitico:setName("ContraFeitico");
    obj.ContraFeitico:setText("Contra-Feitiço");
    obj.ContraFeitico:setTop(5);
    obj.ContraFeitico:setHorzTextAlign("center");

    obj.edit75 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit75:setParent(obj.layout29);
    obj.edit75:setField("INTE");
    obj.edit75:setAlign("left");
    obj.edit75:setMargins({left = 5});
    obj.edit75:setWidth(30);
    obj.edit75:setHorzTextAlign("center");
    obj.edit75:setReadOnly(true);
    obj.edit75:setName("edit75");

    obj.edit76 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit76:setParent(obj.layout29);
    obj.edit76:setField("C_CON_Grad");
    obj.edit76:setAlign("left");
    obj.edit76:setMargins({left = 5});
    obj.edit76:setWidth(30);
    obj.edit76:setHorzTextAlign("center");
    obj.edit76:setName("edit76");

    obj.edit77 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit77:setParent(obj.layout29);
    obj.edit77:setField("C_CON_Out");
    obj.edit77:setAlign("left");
    obj.edit77:setMargins({left = 5});
    obj.edit77:setWidth(30);
    obj.edit77:setHorzTextAlign("center");
    obj.edit77:setName("edit77");

    obj.label56 = GUI.fromHandle(_obj_newObject("label"));
    obj.label56:setParent(obj.layout29);
    obj.label56:setField("C_CON_Total");
    obj.label56:setAlign("left");
    obj.label56:setMargins({left = 5});
    obj.label56:setWidth(30);
    obj.label56:setHorzTextAlign("center");
    obj.label56:setName("label56");

    obj.layout30 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout30:setParent(obj.layout24);
    obj.layout30:setHeight(30);
    obj.layout30:setAlign("top");
    obj.layout30:setMargins({top=3});
    obj.layout30:setName("layout30");

    obj.rectangle38 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle38:setParent(obj.layout30);
    obj.rectangle38:setColor("black");
    obj.rectangle38:setAlign("left");
    obj.rectangle38:setWidth(120);
    obj.rectangle38:setName("rectangle38");

    obj.CriaturasMagicas = GUI.fromHandle(_obj_newObject("label"));
    obj.CriaturasMagicas:setParent(obj.rectangle38);
    obj.CriaturasMagicas:setName("CriaturasMagicas");
    obj.CriaturasMagicas:setText("Criaturas Mágicas");
    obj.CriaturasMagicas:setTop(5);
    obj.CriaturasMagicas:setHorzTextAlign("center");

    obj.edit78 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit78:setParent(obj.layout30);
    obj.edit78:setField("INTE");
    obj.edit78:setAlign("left");
    obj.edit78:setMargins({left = 5});
    obj.edit78:setWidth(30);
    obj.edit78:setHorzTextAlign("center");
    obj.edit78:setReadOnly(true);
    obj.edit78:setName("edit78");

    obj.edit79 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit79:setParent(obj.layout30);
    obj.edit79:setField("C_CRI_Grad");
    obj.edit79:setAlign("left");
    obj.edit79:setMargins({left = 5});
    obj.edit79:setWidth(30);
    obj.edit79:setHorzTextAlign("center");
    obj.edit79:setName("edit79");

    obj.edit80 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit80:setParent(obj.layout30);
    obj.edit80:setField("C_CRI_Out");
    obj.edit80:setAlign("left");
    obj.edit80:setMargins({left = 5});
    obj.edit80:setWidth(30);
    obj.edit80:setHorzTextAlign("center");
    obj.edit80:setName("edit80");

    obj.label57 = GUI.fromHandle(_obj_newObject("label"));
    obj.label57:setParent(obj.layout30);
    obj.label57:setField("C_CRI_Total");
    obj.label57:setAlign("left");
    obj.label57:setMargins({left = 5});
    obj.label57:setWidth(30);
    obj.label57:setHorzTextAlign("center");
    obj.label57:setName("label57");

    obj.layout31 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout31:setParent(obj.layout24);
    obj.layout31:setHeight(30);
    obj.layout31:setAlign("top");
    obj.layout31:setMargins({top=3});
    obj.layout31:setName("layout31");

    obj.rectangle39 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle39:setParent(obj.layout31);
    obj.rectangle39:setColor("black");
    obj.rectangle39:setAlign("left");
    obj.rectangle39:setWidth(120);
    obj.rectangle39:setName("rectangle39");

    obj.Encantamentos = GUI.fromHandle(_obj_newObject("label"));
    obj.Encantamentos:setParent(obj.rectangle39);
    obj.Encantamentos:setName("Encantamentos");
    obj.Encantamentos:setText("Encantamentos");
    obj.Encantamentos:setTop(5);
    obj.Encantamentos:setHorzTextAlign("center");

    obj.edit81 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit81:setParent(obj.layout31);
    obj.edit81:setField("INTE");
    obj.edit81:setAlign("left");
    obj.edit81:setMargins({left = 5});
    obj.edit81:setWidth(30);
    obj.edit81:setHorzTextAlign("center");
    obj.edit81:setReadOnly(true);
    obj.edit81:setName("edit81");

    obj.edit82 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit82:setParent(obj.layout31);
    obj.edit82:setField("C_ENC_Grad");
    obj.edit82:setAlign("left");
    obj.edit82:setMargins({left = 5});
    obj.edit82:setWidth(30);
    obj.edit82:setHorzTextAlign("center");
    obj.edit82:setName("edit82");

    obj.edit83 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit83:setParent(obj.layout31);
    obj.edit83:setField("C_ENC_Out");
    obj.edit83:setAlign("left");
    obj.edit83:setMargins({left = 5});
    obj.edit83:setWidth(30);
    obj.edit83:setHorzTextAlign("center");
    obj.edit83:setName("edit83");

    obj.label58 = GUI.fromHandle(_obj_newObject("label"));
    obj.label58:setParent(obj.layout31);
    obj.label58:setField("C_ENC_Total");
    obj.label58:setAlign("left");
    obj.label58:setMargins({left = 5});
    obj.label58:setWidth(30);
    obj.label58:setHorzTextAlign("center");
    obj.label58:setName("label58");

    obj.layout32 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout32:setParent(obj.layout24);
    obj.layout32:setHeight(30);
    obj.layout32:setAlign("top");
    obj.layout32:setMargins({top=3});
    obj.layout32:setName("layout32");

    obj.rectangle40 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle40:setParent(obj.layout32);
    obj.rectangle40:setColor("black");
    obj.rectangle40:setAlign("left");
    obj.rectangle40:setWidth(120);
    obj.rectangle40:setName("rectangle40");

    obj.Feiticos = GUI.fromHandle(_obj_newObject("label"));
    obj.Feiticos:setParent(obj.rectangle40);
    obj.Feiticos:setName("Feiticos");
    obj.Feiticos:setText("Feitiços");
    obj.Feiticos:setTop(5);
    obj.Feiticos:setHorzTextAlign("center");

    obj.edit84 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit84:setParent(obj.layout32);
    obj.edit84:setField("INTE");
    obj.edit84:setAlign("left");
    obj.edit84:setMargins({left = 5});
    obj.edit84:setWidth(30);
    obj.edit84:setHorzTextAlign("center");
    obj.edit84:setReadOnly(true);
    obj.edit84:setName("edit84");

    obj.edit85 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit85:setParent(obj.layout32);
    obj.edit85:setField("C_FEI_Grad");
    obj.edit85:setAlign("left");
    obj.edit85:setMargins({left = 5});
    obj.edit85:setWidth(30);
    obj.edit85:setHorzTextAlign("center");
    obj.edit85:setName("edit85");

    obj.edit86 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit86:setParent(obj.layout32);
    obj.edit86:setField("C_FEI_Out");
    obj.edit86:setAlign("left");
    obj.edit86:setMargins({left = 5});
    obj.edit86:setWidth(30);
    obj.edit86:setHorzTextAlign("center");
    obj.edit86:setName("edit86");

    obj.label59 = GUI.fromHandle(_obj_newObject("label"));
    obj.label59:setParent(obj.layout32);
    obj.label59:setField("C_FEI_Total");
    obj.label59:setAlign("left");
    obj.label59:setMargins({left = 5});
    obj.label59:setWidth(30);
    obj.label59:setHorzTextAlign("center");
    obj.label59:setName("label59");

    obj.layout33 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout33:setParent(obj.layout24);
    obj.layout33:setHeight(30);
    obj.layout33:setAlign("top");
    obj.layout33:setMargins({top=3});
    obj.layout33:setName("layout33");

    obj.rectangle41 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle41:setParent(obj.layout33);
    obj.rectangle41:setColor("black");
    obj.rectangle41:setAlign("left");
    obj.rectangle41:setWidth(120);
    obj.rectangle41:setName("rectangle41");

    obj.Herbologia = GUI.fromHandle(_obj_newObject("label"));
    obj.Herbologia:setParent(obj.rectangle41);
    obj.Herbologia:setName("Herbologia");
    obj.Herbologia:setText("Herbologia");
    obj.Herbologia:setTop(5);
    obj.Herbologia:setHorzTextAlign("center");

    obj.edit87 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit87:setParent(obj.layout33);
    obj.edit87:setField("INTE");
    obj.edit87:setAlign("left");
    obj.edit87:setMargins({left = 5});
    obj.edit87:setWidth(30);
    obj.edit87:setHorzTextAlign("center");
    obj.edit87:setReadOnly(true);
    obj.edit87:setName("edit87");

    obj.edit88 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit88:setParent(obj.layout33);
    obj.edit88:setField("C_HER_Grad");
    obj.edit88:setAlign("left");
    obj.edit88:setMargins({left = 5});
    obj.edit88:setWidth(30);
    obj.edit88:setHorzTextAlign("center");
    obj.edit88:setName("edit88");

    obj.edit89 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit89:setParent(obj.layout33);
    obj.edit89:setField("C_HER_Out");
    obj.edit89:setAlign("left");
    obj.edit89:setMargins({left = 5});
    obj.edit89:setWidth(30);
    obj.edit89:setHorzTextAlign("center");
    obj.edit89:setName("edit89");

    obj.label60 = GUI.fromHandle(_obj_newObject("label"));
    obj.label60:setParent(obj.layout33);
    obj.label60:setField("C_HER_Total");
    obj.label60:setAlign("left");
    obj.label60:setMargins({left = 5});
    obj.label60:setWidth(30);
    obj.label60:setHorzTextAlign("center");
    obj.label60:setName("label60");

    obj.layout34 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout34:setParent(obj.layout24);
    obj.layout34:setHeight(30);
    obj.layout34:setAlign("top");
    obj.layout34:setMargins({top=3});
    obj.layout34:setName("layout34");

    obj.rectangle42 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle42:setParent(obj.layout34);
    obj.rectangle42:setColor("black");
    obj.rectangle42:setAlign("left");
    obj.rectangle42:setWidth(120);
    obj.rectangle42:setName("rectangle42");

    obj.DCAT = GUI.fromHandle(_obj_newObject("label"));
    obj.DCAT:setParent(obj.rectangle42);
    obj.DCAT:setName("DCAT");
    obj.DCAT:setText("Maldições (DCAT)");
    obj.DCAT:setTop(5);
    obj.DCAT:setHorzTextAlign("center");

    obj.edit90 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit90:setParent(obj.layout34);
    obj.edit90:setField("INTE");
    obj.edit90:setAlign("left");
    obj.edit90:setMargins({left = 5});
    obj.edit90:setWidth(30);
    obj.edit90:setHorzTextAlign("center");
    obj.edit90:setReadOnly(true);
    obj.edit90:setName("edit90");

    obj.edit91 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit91:setParent(obj.layout34);
    obj.edit91:setField("C_MAL_Grad");
    obj.edit91:setAlign("left");
    obj.edit91:setMargins({left = 5});
    obj.edit91:setWidth(30);
    obj.edit91:setHorzTextAlign("center");
    obj.edit91:setName("edit91");

    obj.edit92 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit92:setParent(obj.layout34);
    obj.edit92:setField("C_MAL_Out");
    obj.edit92:setAlign("left");
    obj.edit92:setMargins({left = 5});
    obj.edit92:setWidth(30);
    obj.edit92:setHorzTextAlign("center");
    obj.edit92:setName("edit92");

    obj.label61 = GUI.fromHandle(_obj_newObject("label"));
    obj.label61:setParent(obj.layout34);
    obj.label61:setField("C_MAL_Total");
    obj.label61:setAlign("left");
    obj.label61:setMargins({left = 5});
    obj.label61:setWidth(30);
    obj.label61:setHorzTextAlign("center");
    obj.label61:setName("label61");

    obj.layout35 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout35:setParent(obj.layout24);
    obj.layout35:setHeight(30);
    obj.layout35:setAlign("top");
    obj.layout35:setMargins({top=3});
    obj.layout35:setName("layout35");

    obj.rectangle43 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle43:setParent(obj.layout35);
    obj.rectangle43:setColor("black");
    obj.rectangle43:setAlign("left");
    obj.rectangle43:setWidth(120);
    obj.rectangle43:setName("rectangle43");

    obj.Pocoes = GUI.fromHandle(_obj_newObject("label"));
    obj.Pocoes:setParent(obj.rectangle43);
    obj.Pocoes:setName("Pocoes");
    obj.Pocoes:setText("Poções");
    obj.Pocoes:setTop(5);
    obj.Pocoes:setHorzTextAlign("center");

    obj.edit93 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit93:setParent(obj.layout35);
    obj.edit93:setField("INTE");
    obj.edit93:setAlign("left");
    obj.edit93:setMargins({left = 5});
    obj.edit93:setWidth(30);
    obj.edit93:setHorzTextAlign("center");
    obj.edit93:setReadOnly(true);
    obj.edit93:setName("edit93");

    obj.edit94 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit94:setParent(obj.layout35);
    obj.edit94:setField("C_POC_Grad");
    obj.edit94:setAlign("left");
    obj.edit94:setMargins({left = 5});
    obj.edit94:setWidth(30);
    obj.edit94:setHorzTextAlign("center");
    obj.edit94:setName("edit94");

    obj.edit95 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit95:setParent(obj.layout35);
    obj.edit95:setField("C_POC_Out");
    obj.edit95:setAlign("left");
    obj.edit95:setMargins({left = 5});
    obj.edit95:setWidth(30);
    obj.edit95:setHorzTextAlign("center");
    obj.edit95:setName("edit95");

    obj.label62 = GUI.fromHandle(_obj_newObject("label"));
    obj.label62:setParent(obj.layout35);
    obj.label62:setField("C_POC_Total");
    obj.label62:setAlign("left");
    obj.label62:setMargins({left = 5});
    obj.label62:setWidth(30);
    obj.label62:setHorzTextAlign("center");
    obj.label62:setName("label62");

    obj.layout36 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout36:setParent(obj.layout24);
    obj.layout36:setHeight(30);
    obj.layout36:setAlign("top");
    obj.layout36:setMargins({top=3});
    obj.layout36:setName("layout36");

    obj.rectangle44 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle44:setParent(obj.layout36);
    obj.rectangle44:setColor("black");
    obj.rectangle44:setAlign("left");
    obj.rectangle44:setWidth(120);
    obj.rectangle44:setName("rectangle44");

    obj.Runas = GUI.fromHandle(_obj_newObject("label"));
    obj.Runas:setParent(obj.rectangle44);
    obj.Runas:setName("Runas");
    obj.Runas:setText("Runas");
    obj.Runas:setTop(5);
    obj.Runas:setHorzTextAlign("center");

    obj.edit96 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit96:setParent(obj.layout36);
    obj.edit96:setField("INTE");
    obj.edit96:setAlign("left");
    obj.edit96:setMargins({left = 5});
    obj.edit96:setWidth(30);
    obj.edit96:setHorzTextAlign("center");
    obj.edit96:setReadOnly(true);
    obj.edit96:setName("edit96");

    obj.edit97 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit97:setParent(obj.layout36);
    obj.edit97:setField("C_RUN_Grad");
    obj.edit97:setAlign("left");
    obj.edit97:setMargins({left = 5});
    obj.edit97:setWidth(30);
    obj.edit97:setHorzTextAlign("center");
    obj.edit97:setName("edit97");

    obj.edit98 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit98:setParent(obj.layout36);
    obj.edit98:setField("C_RUN_Out");
    obj.edit98:setAlign("left");
    obj.edit98:setMargins({left = 5});
    obj.edit98:setWidth(30);
    obj.edit98:setHorzTextAlign("center");
    obj.edit98:setName("edit98");

    obj.label63 = GUI.fromHandle(_obj_newObject("label"));
    obj.label63:setParent(obj.layout36);
    obj.label63:setField("C_RUN_Total");
    obj.label63:setAlign("left");
    obj.label63:setMargins({left = 5});
    obj.label63:setWidth(30);
    obj.label63:setHorzTextAlign("center");
    obj.label63:setName("label63");

    obj.layout37 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout37:setParent(obj.layout24);
    obj.layout37:setHeight(30);
    obj.layout37:setAlign("top");
    obj.layout37:setMargins({top=3});
    obj.layout37:setName("layout37");

    obj.rectangle45 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle45:setParent(obj.layout37);
    obj.rectangle45:setColor("black");
    obj.rectangle45:setAlign("left");
    obj.rectangle45:setWidth(120);
    obj.rectangle45:setName("rectangle45");

    obj.Transmutacao = GUI.fromHandle(_obj_newObject("label"));
    obj.Transmutacao:setParent(obj.rectangle45);
    obj.Transmutacao:setName("Transmutacao");
    obj.Transmutacao:setText("Transmutação");
    obj.Transmutacao:setTop(5);
    obj.Transmutacao:setHorzTextAlign("center");

    obj.edit99 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit99:setParent(obj.layout37);
    obj.edit99:setField("INTE");
    obj.edit99:setAlign("left");
    obj.edit99:setMargins({left = 5});
    obj.edit99:setWidth(30);
    obj.edit99:setHorzTextAlign("center");
    obj.edit99:setReadOnly(true);
    obj.edit99:setName("edit99");

    obj.edit100 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit100:setParent(obj.layout37);
    obj.edit100:setField("C_TRA_Grad");
    obj.edit100:setAlign("left");
    obj.edit100:setMargins({left = 5});
    obj.edit100:setWidth(30);
    obj.edit100:setHorzTextAlign("center");
    obj.edit100:setName("edit100");

    obj.edit101 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit101:setParent(obj.layout37);
    obj.edit101:setField("C_TRA_Out");
    obj.edit101:setAlign("left");
    obj.edit101:setMargins({left = 5});
    obj.edit101:setWidth(30);
    obj.edit101:setHorzTextAlign("center");
    obj.edit101:setName("edit101");

    obj.label64 = GUI.fromHandle(_obj_newObject("label"));
    obj.label64:setParent(obj.layout37);
    obj.label64:setField("C_TRA_Total");
    obj.label64:setAlign("left");
    obj.label64:setMargins({left = 5});
    obj.label64:setWidth(30);
    obj.label64:setHorzTextAlign("center");
    obj.label64:setName("label64");

    obj.tab5 = GUI.fromHandle(_obj_newObject("tab"));
    obj.tab5:setParent(obj.tabControl2);
    obj.tab5:setTitle("Outros");
    obj.tab5:setName("tab5");

    obj.layout38 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout38:setParent(obj.tab5);
    obj.layout38:setHeight(400);
    obj.layout38:setAlign("top");
    obj.layout38:setPadding({left=10, right=10});
    obj.layout38:setName("layout38");

    obj.label65 = GUI.fromHandle(_obj_newObject("label"));
    obj.label65:setParent(obj.layout38);
    obj.label65:setAlign("top");
    obj.label65:setHeight(50);
    obj.label65:setText("Outros");
    obj.label65:setHorzTextAlign("center");
    obj.label65:setFontSize(20);
    obj.label65:setName("label65");

    obj.button1 = GUI.fromHandle(_obj_newObject("button"));
    obj.button1:setParent(obj.layout38);
    obj.button1:setAlign("top");
    obj.button1:setHeight(25);
    obj.button1:setText("Nova Pericia");
    obj.button1:setWidth(80);
    obj.button1:setName("button1");

    obj.layout39 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout39:setParent(obj.layout38);
    obj.layout39:setHeight(30);
    obj.layout39:setAlign("top");
    obj.layout39:setMargins({top=3, left=35});
    obj.layout39:setName("layout39");

    obj.label66 = GUI.fromHandle(_obj_newObject("label"));
    obj.label66:setParent(obj.layout39);
    obj.label66:setText("Pericias");
    obj.label66:setTop(5);
    obj.label66:setHorzTextAlign("center");
    obj.label66:setAlign("left");
    obj.label66:setName("label66");

    obj.label67 = GUI.fromHandle(_obj_newObject("label"));
    obj.label67:setParent(obj.layout39);
    obj.label67:setText("Atr");
    obj.label67:setAlign("left");
    obj.label67:setMargins({left = 5});
    obj.label67:setWidth(30);
    obj.label67:setHorzTextAlign("center");
    obj.label67:setName("label67");

    obj.label68 = GUI.fromHandle(_obj_newObject("label"));
    obj.label68:setParent(obj.layout39);
    obj.label68:setText("Grad");
    obj.label68:setAlign("left");
    obj.label68:setMargins({left = 5});
    obj.label68:setWidth(30);
    obj.label68:setHorzTextAlign("center");
    obj.label68:setName("label68");

    obj.label69 = GUI.fromHandle(_obj_newObject("label"));
    obj.label69:setParent(obj.layout39);
    obj.label69:setText("Out");
    obj.label69:setAlign("left");
    obj.label69:setMargins({left = 5});
    obj.label69:setWidth(30);
    obj.label69:setHorzTextAlign("center");
    obj.label69:setName("label69");

    obj.label70 = GUI.fromHandle(_obj_newObject("label"));
    obj.label70:setParent(obj.layout39);
    obj.label70:setText("Total");
    obj.label70:setAlign("left");
    obj.label70:setMargins({left = 5});
    obj.label70:setWidth(30);
    obj.label70:setHorzTextAlign("center");
    obj.label70:setName("label70");

    obj.outrasPericias_record = GUI.fromHandle(_obj_newObject("recordList"));
    obj.outrasPericias_record:setParent(obj.layout38);
    obj.outrasPericias_record:setName("outrasPericias_record");
    obj.outrasPericias_record:setField("outrasPericias");
    obj.outrasPericias_record:setTemplateForm("outrasPericias");
    obj.outrasPericias_record:setAlign("top");
    obj.outrasPericias_record:setAutoHeight(true);

    obj.tabControl3 = GUI.fromHandle(_obj_newObject("tabControl"));
    obj.tabControl3:setParent(obj.layout5);
    obj.tabControl3:setAlign("left");
    obj.tabControl3:setWidth(300);
    obj.tabControl3:setName("tabControl3");

    obj.tab6 = GUI.fromHandle(_obj_newObject("tab"));
    obj.tab6:setParent(obj.tabControl3);
    obj.tab6:setTitle("Defesas");
    obj.tab6:setWidth(220);
    obj.tab6:setName("tab6");


    function testeResistenciaDanoDialog(ficha)
    ficha = ficha or sheet
    local nodeRoot = NDB.getRoot(ficha)

    if nodeRoot.ferimentos == nil then
        nodeRoot.ferimentos = 0
    end

    local base = tonumber(ficha.RES_Total)

    if not base then
        showMessage("RES_Total ausente na ficha.")
        return
    end

    local popup = GUI.newPopupForm()
    popup.width = 430
    popup.height = 220
    popup.placement = "center"
    popup.drawContainer = true
    popup.cancelable = true
    popup.onCancelRequest = function()
        popup:close()
    end

    local root = GUI.newLayout()
    root.parent = popup
    root.align = "client"
    root.margins = {
        left = 12,
        right = 12,
        top = 12,
        bottom = 12
    }

    local title = GUI.newLabel()
    title.parent = root
    title.align = "top"
    title.height = 30
    title.text = "Teste de Resistência"
    title.horzTextAlign = "center"
    title.fontSize = 20

    local row = GUI.newLayout()
    row.parent = root
    row.align = "top"
    row.height = 65

    local edits = {}

    local function addField(label, value, color, usarFerimentos, readOnly)
        local box = GUI.newLayout()
        box.parent = row
        box.align = "left"
        box.width = 130
        box.margins = {
            right = 6
        }

        local l = GUI.newLabel()
        l.parent = box
        l.align = "top"
        l.height = 22
        l.text = label
        l.horzTextAlign = "center"

        local fieldBox = GUI.newRectangle()
        fieldBox.parent = box
        fieldBox.align = "client"
        fieldBox.color = "#333333"
        fieldBox.strokeColor = color
        fieldBox.strokeSize = 2

        local e = GUI.newEdit()
        e.parent = fieldBox
        e.align = "client"
        e.horzTextAlign = "center"
        e.vertTextAlign = "center"
        e.transparent = true
        e.readOnly = readOnly == true
        e.text = tostring(value or 0)

        if usarFerimentos then
            e.onChange = function()
                local valor = tonumber(e.text) or 0

                if valor < 0 then
                    valor = 0
                    e.text = "0"
                end

                nodeRoot.ferimentos = valor
            end
        end

        edits[#edits + 1] = e
    end

    addField(
        "Resistência",
        base,
        "#2ecc71",
        false,
        true
    )

    addField(
        "Dano",
        0,
        "#e74c3c",
        false
    )

    addField(
        "Ferimentos",
        tonumber(nodeRoot.ferimentos) or 0,
        "#8B0000",
        true
    )

    local result = GUI.newLabel()
    result.parent = root
    result.align = "top"
    result.height = 25
    result.horzTextAlign = "center"

    local buttons = GUI.newLayout()
    buttons.parent = root
    buttons.align = "bottom"
    buttons.height = 34

    local roll = GUI.newButton()
    roll.parent = buttons
    roll.align = "right"
    roll.width = 100
    roll.text = "Rolar"

    roll.onClick = function()
        local r = tonumber(edits[1].text)
        local o = tonumber(edits[2].text) or 0
        local f = tonumber(nodeRoot.ferimentos) or 0

        if f < 0 then
            f = 0
            nodeRoot.ferimentos = 0
        end

        if not r then
            showMessage("Valor inválido.")
            return
        end

        local total = r - o - f

        result.text = string.format(
            "Resistência %d - Dano %d - Ferimentos %d = %d",
            r,
            o,
            f,
            total
        )

        local mesa = rrpg.getMesaDe(ficha)

        if not mesa or not mesa.chat then
            showMessage("Chat indisponível.")
            return
        end

        popup:close()

        local chat = mesa.chat

        chat:rolarDados(
            rrpg.interpretarRolagem(
                "1d20" ..
                (total >= 0 and "+" or "") ..
                total
            ),
            "Teste de Resistência - CD 15",
            function(rolado)
                local d = tonumber(
                    rolado and (
                        rolado.resultado or
                        rolado.somatoria or
                        rolado.total
                    )
                ) or 0

                local m = d - 15

                local g =
                    m >= 0
                    and math.min(
                        4,
                        math.floor(m / 5) + 1
                    )
                    or math.min(
                        4,
                        math.floor((-m) / 5) + 1
                    )

                if m >= 0 then
                    chat:enviarMensagem(
                        "O personagem ignorou o dano."
                    )
                elseif g == 1 then
                    chat:enviarMensagem(
                        "O personagem recebeu um ferimento."
                    )
                elseif g == 2 then
                    chat:enviarMensagem(
                        "O personagem recebeu um ferimento e foi Atordoado."
                    )
                elseif g == 3 then
                    chat:enviarMensagem(
                        "O personagem recebeu um ferimento, foi Atordoado e está Abatido."
                    )
                else
                    chat:enviarMensagem(
                        "O personagem caiu inconsciente."
                    )
                end

                chat:enviarMensagem(
                    string.format(
                        "Resultado: %d | Margem: %d | Graus: %d",
                        d,
                        m,
                        g
                    )
                )
            end
        )
    end

    popup:show()
end

        function testeResistenciaEfeitoDialog(ficha)
        ficha = ficha or sheet
        
        local function getSaveValor(tipo)
        if not tipo then return nil end
        local t = tostring(tipo):gsub("^%s+",""):gsub("%s+$","")

        if t == "Fortitude" then
            return tonumber(ficha and ficha.FORT_Total)
        elseif t == "Reflexos" then
            return tonumber(ficha and ficha.REF_Total)
        elseif t == "Vontade" then
            return tonumber(ficha and ficha.VON_Total)
        end

        return nil
        end


        Dialogs.choose("Tipo de Efeito", {"Fortitude", "Reflexos", "Vontade"}, function(selected, selectedIndex, tipo)
            if not tipo then
            showMessage("Operação cancelada.")
            return
            end

            local save = getSaveValor(tipo)
            if not save then
            showMessage("Valor de " .. tipo .. " ausente na ficha.")
            return
            end

            Dialogs.inputQuery("Efeito", "Informe o MOD do efeito:", "0",
            function(txt)
                local mod = tonumber(txt)
                if not mod then
                showMessage("Valor inválido. Digite um número.")
                return
                end

                local cd = 10 + mod
                local mesa = rrpg.getMesaDe(ficha)
                if not mesa or not mesa.chat then
                showMessage("Chat indisponível.")
                return
                end
                local chat = mesa.chat

                local titulo = string.format((ficha.nomePersonagem and ficha.nomePersonagem .. " - " or "") ..  "Teste de Efeito (%s)  [§K2]CD %d[§K7] | SAVE %d", tipo, cd, save)
                local condicoes = require("condicoes.lua")
                local tipoCondicao = tipo == "Vontade" and "mental" or "fisico"
                local modificadorCondicao = condicoes.penalidade(ficha, tipoCondicao)
                if modificadorCondicao ~= 0 then
                    titulo = titulo .. " | Mod. " .. tipoCondicao .. " " .. modificadorCondicao
                end
                local rolagem = rrpg.interpretarRolagem(
                    "1d20" .. condicoes.termo(save) .. condicoes.termo(modificadorCondicao)
                )

                chat:rolarDados(rolagem, titulo, function(rolado)
                -- extrai total compatível com diferentes versões
                local total = nil
                if rolado and rolado.resultado then total = tonumber(rolado.resultado) end
                if not total and rolado and rolado.somatoria then total = tonumber(rolado.somatoria) end
                if not total and rolado and rolado.total then total = tonumber(rolado.total) end
                total = total or 0

                local margem = total - cd
                local function estagiosDe5(m)
                    if m >= 0 then
                    return math.min(4, math.floor(m / 5) + 1), "sucesso"
                    else
                    return math.min(4, math.floor((-m) / 5) + 1), "falha"
                    end
                end

                local estagios, tipoRes = estagiosDe5(margem)
                local detalhe = string.format("Resultado: %d | Margem: %s | Estágios: %d (%s)",
                                                total,
                                                margem >= 0 and ("+" .. margem) or tostring(margem),
                                                estagios, tipoRes)

                if tipoRes == "sucesso" then
                    if estagios >= 4 then
                    chat:enviarMensagem("[§K1]O personagem Ignorou o Efeito.")
                    else
                    chat:enviarMensagem(string.format("[§K1]Sucesso em %d Estágio(s). Efeito reduzido.", estagios))
                    end
                    chat:enviarMensagem(detalhe)
                    return
                end

                -- falhas graduais
                if estagios == 1 then
                    chat:enviarMensagem("[§K1]Falha em 1 Estágio. Efeito parcial.")
                elseif estagios == 2 then
                    chat:enviarMensagem("[§K1]Falha em 2 Estágios. Efeito agravado.")
                elseif estagios == 3 then
                    chat:enviarMensagem("[§K1]Falha em 3 Estágios. Efeito severo.")
                else -- 4
                    chat:enviarMensagem("[§K1]Falha em 4 Estágios. Efeito extremo.")
                end

                chat:enviarMensagem(detalhe)
                end)
            end,
            function() showMessage("Operação cancelada.") end
            )
        end)
        end


    


    obj.layout40 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout40:setParent(obj.tab6);
    obj.layout40:setHeight(300);
    obj.layout40:setMargins({left=20});
    obj.layout40:setAlign("top");
    obj.layout40:setName("layout40");

    obj.label71 = GUI.fromHandle(_obj_newObject("label"));
    obj.label71:setParent(obj.layout40);
    obj.label71:setAlign("top");
    obj.label71:setHeight(50);
    obj.label71:setText("Defesas");
    obj.label71:setHorzTextAlign("center");
    obj.label71:setFontSize(20);
    obj.label71:setName("label71");

    obj.layout41 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout41:setParent(obj.layout40);
    obj.layout41:setHeight(30);
    obj.layout41:setAlign("top");
    obj.layout41:setMargins({top=3});
    obj.layout41:setName("layout41");

    obj.label72 = GUI.fromHandle(_obj_newObject("label"));
    obj.label72:setParent(obj.layout41);
    obj.label72:setText("Pericias");
    obj.label72:setTop(5);
    obj.label72:setHorzTextAlign("center");
    obj.label72:setAlign("left");
    obj.label72:setName("label72");

    obj.label73 = GUI.fromHandle(_obj_newObject("label"));
    obj.label73:setParent(obj.layout41);
    obj.label73:setText("Atr");
    obj.label73:setAlign("left");
    obj.label73:setMargins({left = 5});
    obj.label73:setWidth(30);
    obj.label73:setHorzTextAlign("center");
    obj.label73:setName("label73");

    obj.label74 = GUI.fromHandle(_obj_newObject("label"));
    obj.label74:setParent(obj.layout41);
    obj.label74:setText("Grad");
    obj.label74:setAlign("left");
    obj.label74:setMargins({left = 5});
    obj.label74:setWidth(30);
    obj.label74:setHorzTextAlign("center");
    obj.label74:setName("label74");

    obj.label75 = GUI.fromHandle(_obj_newObject("label"));
    obj.label75:setParent(obj.layout41);
    obj.label75:setText("Out");
    obj.label75:setAlign("left");
    obj.label75:setMargins({left = 5});
    obj.label75:setWidth(30);
    obj.label75:setHorzTextAlign("center");
    obj.label75:setName("label75");

    obj.label76 = GUI.fromHandle(_obj_newObject("label"));
    obj.label76:setParent(obj.layout41);
    obj.label76:setText("Total");
    obj.label76:setAlign("left");
    obj.label76:setMargins({left = 5});
    obj.label76:setWidth(30);
    obj.label76:setHorzTextAlign("center");
    obj.label76:setName("label76");

    obj.layout42 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout42:setParent(obj.layout40);
    obj.layout42:setHeight(30);
    obj.layout42:setAlign("top");
    obj.layout42:setMargins({top=3});
    obj.layout42:setName("layout42");

    obj.rectangle46 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle46:setParent(obj.layout42);
    obj.rectangle46:setColor("black");
    obj.rectangle46:setAlign("left");
    obj.rectangle46:setWidth(120);
    obj.rectangle46:setName("rectangle46");

    obj.Iniciativa = GUI.fromHandle(_obj_newObject("label"));
    obj.Iniciativa:setParent(obj.rectangle46);
    obj.Iniciativa:setName("Iniciativa");
    obj.Iniciativa:setText("Iniciativa");
    obj.Iniciativa:setTop(5);
    obj.Iniciativa:setHorzTextAlign("center");

    obj.edit102 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit102:setParent(obj.layout42);
    obj.edit102:setField("AGI");
    obj.edit102:setAlign("left");
    obj.edit102:setMargins({left = 5});
    obj.edit102:setWidth(30);
    obj.edit102:setHorzTextAlign("center");
    obj.edit102:setReadOnly(true);
    obj.edit102:setName("edit102");

    obj.edit103 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit103:setParent(obj.layout42);
    obj.edit103:setField("INI_Grad");
    obj.edit103:setAlign("left");
    obj.edit103:setMargins({left = 5});
    obj.edit103:setWidth(30);
    obj.edit103:setHorzTextAlign("center");
    obj.edit103:setName("edit103");

    obj.edit104 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit104:setParent(obj.layout42);
    obj.edit104:setField("INI_Out");
    obj.edit104:setAlign("left");
    obj.edit104:setMargins({left = 5});
    obj.edit104:setWidth(30);
    obj.edit104:setHorzTextAlign("center");
    obj.edit104:setName("edit104");

    obj.label77 = GUI.fromHandle(_obj_newObject("label"));
    obj.label77:setParent(obj.layout42);
    obj.label77:setField("INI_Total");
    obj.label77:setAlign("left");
    obj.label77:setMargins({left = 5});
    obj.label77:setWidth(30);
    obj.label77:setHorzTextAlign("center");
    obj.label77:setName("label77");

    obj.layout43 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout43:setParent(obj.layout40);
    obj.layout43:setHeight(30);
    obj.layout43:setAlign("top");
    obj.layout43:setMargins({top=3});
    obj.layout43:setName("layout43");

    obj.rectangle47 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle47:setParent(obj.layout43);
    obj.rectangle47:setColor("black");
    obj.rectangle47:setAlign("left");
    obj.rectangle47:setWidth(120);
    obj.rectangle47:setName("rectangle47");

    obj.Aparar = GUI.fromHandle(_obj_newObject("label"));
    obj.Aparar:setParent(obj.rectangle47);
    obj.Aparar:setName("Aparar");
    obj.Aparar:setText("Aparar");
    obj.Aparar:setTop(5);
    obj.Aparar:setHorzTextAlign("center");

    obj.edit105 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit105:setParent(obj.layout43);
    obj.edit105:setField("LUT");
    obj.edit105:setAlign("left");
    obj.edit105:setMargins({left = 5});
    obj.edit105:setWidth(30);
    obj.edit105:setHorzTextAlign("center");
    obj.edit105:setReadOnly(true);
    obj.edit105:setName("edit105");

    obj.edit106 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit106:setParent(obj.layout43);
    obj.edit106:setField("APA_Grad");
    obj.edit106:setAlign("left");
    obj.edit106:setMargins({left = 5});
    obj.edit106:setWidth(30);
    obj.edit106:setHorzTextAlign("center");
    obj.edit106:setName("edit106");

    obj.edit107 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit107:setParent(obj.layout43);
    obj.edit107:setField("APA_Out");
    obj.edit107:setAlign("left");
    obj.edit107:setMargins({left = 5});
    obj.edit107:setWidth(30);
    obj.edit107:setHorzTextAlign("center");
    obj.edit107:setName("edit107");

    obj.label78 = GUI.fromHandle(_obj_newObject("label"));
    obj.label78:setParent(obj.layout43);
    obj.label78:setField("APA_Total");
    obj.label78:setAlign("left");
    obj.label78:setMargins({left = 5});
    obj.label78:setWidth(30);
    obj.label78:setHorzTextAlign("center");
    obj.label78:setName("label78");

    obj.layout44 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout44:setParent(obj.layout40);
    obj.layout44:setHeight(30);
    obj.layout44:setAlign("top");
    obj.layout44:setMargins({top=3});
    obj.layout44:setName("layout44");

    obj.rectangle48 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle48:setParent(obj.layout44);
    obj.rectangle48:setColor("black");
    obj.rectangle48:setAlign("left");
    obj.rectangle48:setWidth(120);
    obj.rectangle48:setName("rectangle48");

    obj.Fortitude = GUI.fromHandle(_obj_newObject("label"));
    obj.Fortitude:setParent(obj.rectangle48);
    obj.Fortitude:setName("Fortitude");
    obj.Fortitude:setText("Fortitude");
    obj.Fortitude:setTop(5);
    obj.Fortitude:setHorzTextAlign("center");

    obj.edit108 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit108:setParent(obj.layout44);
    obj.edit108:setField("VIG");
    obj.edit108:setAlign("left");
    obj.edit108:setMargins({left = 5});
    obj.edit108:setWidth(30);
    obj.edit108:setHorzTextAlign("center");
    obj.edit108:setReadOnly(true);
    obj.edit108:setName("edit108");

    obj.edit109 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit109:setParent(obj.layout44);
    obj.edit109:setField("FORT_Grad");
    obj.edit109:setAlign("left");
    obj.edit109:setMargins({left = 5});
    obj.edit109:setWidth(30);
    obj.edit109:setHorzTextAlign("center");
    obj.edit109:setName("edit109");

    obj.edit110 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit110:setParent(obj.layout44);
    obj.edit110:setField("FORT_Out");
    obj.edit110:setAlign("left");
    obj.edit110:setMargins({left = 5});
    obj.edit110:setWidth(30);
    obj.edit110:setHorzTextAlign("center");
    obj.edit110:setName("edit110");

    obj.label79 = GUI.fromHandle(_obj_newObject("label"));
    obj.label79:setParent(obj.layout44);
    obj.label79:setField("FORT_Total");
    obj.label79:setAlign("left");
    obj.label79:setMargins({left = 5});
    obj.label79:setWidth(30);
    obj.label79:setHorzTextAlign("center");
    obj.label79:setName("label79");

    obj.layout45 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout45:setParent(obj.layout40);
    obj.layout45:setHeight(30);
    obj.layout45:setAlign("top");
    obj.layout45:setMargins({top=3});
    obj.layout45:setName("layout45");

    obj.rectangle49 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle49:setParent(obj.layout45);
    obj.rectangle49:setColor("black");
    obj.rectangle49:setAlign("left");
    obj.rectangle49:setWidth(120);
    obj.rectangle49:setName("rectangle49");

    obj.Reflexo = GUI.fromHandle(_obj_newObject("label"));
    obj.Reflexo:setParent(obj.rectangle49);
    obj.Reflexo:setName("Reflexo");
    obj.Reflexo:setText("Reflexo");
    obj.Reflexo:setTop(5);
    obj.Reflexo:setHorzTextAlign("center");

    obj.edit111 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit111:setParent(obj.layout45);
    obj.edit111:setField("AGI");
    obj.edit111:setAlign("left");
    obj.edit111:setMargins({left = 5});
    obj.edit111:setWidth(30);
    obj.edit111:setHorzTextAlign("center");
    obj.edit111:setReadOnly(true);
    obj.edit111:setName("edit111");

    obj.edit112 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit112:setParent(obj.layout45);
    obj.edit112:setField("REF_Grad");
    obj.edit112:setAlign("left");
    obj.edit112:setMargins({left = 5});
    obj.edit112:setWidth(30);
    obj.edit112:setHorzTextAlign("center");
    obj.edit112:setName("edit112");

    obj.edit113 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit113:setParent(obj.layout45);
    obj.edit113:setField("REF_Out");
    obj.edit113:setAlign("left");
    obj.edit113:setMargins({left = 5});
    obj.edit113:setWidth(30);
    obj.edit113:setHorzTextAlign("center");
    obj.edit113:setName("edit113");

    obj.label80 = GUI.fromHandle(_obj_newObject("label"));
    obj.label80:setParent(obj.layout45);
    obj.label80:setField("REF_Total");
    obj.label80:setAlign("left");
    obj.label80:setMargins({left = 5});
    obj.label80:setWidth(30);
    obj.label80:setHorzTextAlign("center");
    obj.label80:setName("label80");

    obj.layout46 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout46:setParent(obj.layout40);
    obj.layout46:setHeight(30);
    obj.layout46:setAlign("top");
    obj.layout46:setMargins({top=3});
    obj.layout46:setName("layout46");

    obj.rectangle50 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle50:setParent(obj.layout46);
    obj.rectangle50:setColor("black");
    obj.rectangle50:setAlign("left");
    obj.rectangle50:setWidth(120);
    obj.rectangle50:setName("rectangle50");

    obj.Resistencia = GUI.fromHandle(_obj_newObject("label"));
    obj.Resistencia:setParent(obj.rectangle50);
    obj.Resistencia:setName("Resistencia");
    obj.Resistencia:setText("Resistencia");
    obj.Resistencia:setTop(5);
    obj.Resistencia:setHorzTextAlign("center");

    obj.edit114 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit114:setParent(obj.layout46);
    obj.edit114:setField("VIG");
    obj.edit114:setAlign("left");
    obj.edit114:setMargins({left = 5});
    obj.edit114:setWidth(30);
    obj.edit114:setHorzTextAlign("center");
    obj.edit114:setReadOnly(true);
    obj.edit114:setName("edit114");

    obj.edit115 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit115:setParent(obj.layout46);
    obj.edit115:setField("RES_Grad");
    obj.edit115:setAlign("left");
    obj.edit115:setMargins({left = 5});
    obj.edit115:setWidth(30);
    obj.edit115:setHorzTextAlign("center");
    obj.edit115:setName("edit115");

    obj.edit116 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit116:setParent(obj.layout46);
    obj.edit116:setField("RES_Out");
    obj.edit116:setAlign("left");
    obj.edit116:setMargins({left = 5});
    obj.edit116:setWidth(30);
    obj.edit116:setHorzTextAlign("center");
    obj.edit116:setName("edit116");

    obj.label81 = GUI.fromHandle(_obj_newObject("label"));
    obj.label81:setParent(obj.layout46);
    obj.label81:setField("RES_Total");
    obj.label81:setAlign("left");
    obj.label81:setMargins({left = 5});
    obj.label81:setWidth(30);
    obj.label81:setHorzTextAlign("center");
    obj.label81:setName("label81");

    obj.layout47 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout47:setParent(obj.layout40);
    obj.layout47:setHeight(30);
    obj.layout47:setAlign("top");
    obj.layout47:setMargins({top=3});
    obj.layout47:setName("layout47");

    obj.rectangle51 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle51:setParent(obj.layout47);
    obj.rectangle51:setColor("black");
    obj.rectangle51:setAlign("left");
    obj.rectangle51:setWidth(120);
    obj.rectangle51:setName("rectangle51");

    obj.Vontade = GUI.fromHandle(_obj_newObject("label"));
    obj.Vontade:setParent(obj.rectangle51);
    obj.Vontade:setName("Vontade");
    obj.Vontade:setText("Vontade");
    obj.Vontade:setTop(5);
    obj.Vontade:setHorzTextAlign("center");

    obj.edit117 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit117:setParent(obj.layout47);
    obj.edit117:setField("SAB");
    obj.edit117:setAlign("left");
    obj.edit117:setMargins({left = 5});
    obj.edit117:setWidth(30);
    obj.edit117:setHorzTextAlign("center");
    obj.edit117:setReadOnly(true);
    obj.edit117:setName("edit117");

    obj.edit118 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit118:setParent(obj.layout47);
    obj.edit118:setField("VON_Grad");
    obj.edit118:setAlign("left");
    obj.edit118:setMargins({left = 5});
    obj.edit118:setWidth(30);
    obj.edit118:setHorzTextAlign("center");
    obj.edit118:setName("edit118");

    obj.edit119 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit119:setParent(obj.layout47);
    obj.edit119:setField("VON_Out");
    obj.edit119:setAlign("left");
    obj.edit119:setMargins({left = 5});
    obj.edit119:setWidth(30);
    obj.edit119:setHorzTextAlign("center");
    obj.edit119:setName("edit119");

    obj.label82 = GUI.fromHandle(_obj_newObject("label"));
    obj.label82:setParent(obj.layout47);
    obj.label82:setField("VON_Total");
    obj.label82:setAlign("left");
    obj.label82:setMargins({left = 5});
    obj.label82:setWidth(30);
    obj.label82:setHorzTextAlign("center");
    obj.label82:setName("label82");

    obj.button2 = GUI.fromHandle(_obj_newObject("button"));
    obj.button2:setParent(obj.tab6);
    obj.button2:setAlign("top");
    obj.button2:setHeight(30);
    obj.button2:setText("Teste de Resistencia a Dano");
    obj.button2:setMargins({left=20, right=20});
    obj.button2:setName("button2");

    obj.button3 = GUI.fromHandle(_obj_newObject("button"));
    obj.button3:setParent(obj.tab6);
    obj.button3:setAlign("top");
    obj.button3:setHeight(30);
    obj.button3:setText("Teste de Efeito");
    obj.button3:setMargins({left=20, right=20, top=5});
    obj.button3:setName("button3");

    obj.tab7 = GUI.fromHandle(_obj_newObject("tab"));
    obj.tab7:setParent(obj.tabControl3);
    obj.tab7:setTitle("Treinos e Tarefas");
    obj.tab7:setWidth(220);
    obj.tab7:setName("tab7");

    obj.layout48 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout48:setParent(obj.tab7);
    obj.layout48:setHeight(120);
    obj.layout48:setAlign("top");
    obj.layout48:setMargins({left=5, top=5});
    obj.layout48:setName("layout48");

    obj.label83 = GUI.fromHandle(_obj_newObject("label"));
    obj.label83:setParent(obj.layout48);
    obj.label83:setAlign("top");
    obj.label83:setHeight(25);
    obj.label83:setText("Penalidades de treino e estudo");
    obj.label83:setName("label83");

    obj.layout49 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout49:setParent(obj.layout48);
    obj.layout49:setAlign("top");
    obj.layout49:setHeight(65);
    obj.layout49:setName("layout49");

    obj.layout50 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout50:setParent(obj.layout49);
    obj.layout50:setAlign("left");
    obj.layout50:setWidth(120);
    obj.layout50:setMargins({left=10});
    obj.layout50:setName("layout50");

    obj.rectangle52 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle52:setParent(obj.layout50);
    obj.rectangle52:setAlign("top");
    obj.rectangle52:setHeight(25);
    obj.rectangle52:setColor("#6B8E23");
    obj.rectangle52:setName("rectangle52");

    obj.label84 = GUI.fromHandle(_obj_newObject("label"));
    obj.label84:setParent(obj.rectangle52);
    obj.label84:setAlign("client");
    obj.label84:setText("Físico");
    obj.label84:setHorzTextAlign("center");
    obj.label84:setName("label84");

    obj.edit120 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit120:setParent(obj.layout50);
    obj.edit120:setAlign("top");
    obj.edit120:setHeight(30);
    obj.edit120:setField("fisico");
    obj.edit120:setType("float");
    obj.edit120:setMin(0);
    obj.edit120:setHorzTextAlign("center");
    obj.edit120:setHint("Penalidade exclusiva de treinos e práticas físicas. Não altera as outras rolagens da ficha.");
    obj.edit120:setName("edit120");

    obj.dataLink2 = GUI.fromHandle(_obj_newObject("dataLink"));
    obj.dataLink2:setParent(obj.layout50);
    obj.dataLink2:setField("fisico");
    obj.dataLink2:setName("dataLink2");

    obj.layout51 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout51:setParent(obj.layout49);
    obj.layout51:setAlign("left");
    obj.layout51:setWidth(120);
    obj.layout51:setMargins({left=10});
    obj.layout51:setName("layout51");

    obj.rectangle53 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle53:setParent(obj.layout51);
    obj.rectangle53:setAlign("top");
    obj.rectangle53:setHeight(25);
    obj.rectangle53:setColor("#6B8E23");
    obj.rectangle53:setName("rectangle53");

    obj.label85 = GUI.fromHandle(_obj_newObject("label"));
    obj.label85:setParent(obj.rectangle53);
    obj.label85:setAlign("client");
    obj.label85:setText("Mental");
    obj.label85:setHorzTextAlign("center");
    obj.label85:setName("label85");

    obj.edit121 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit121:setParent(obj.layout51);
    obj.edit121:setAlign("top");
    obj.edit121:setHeight(30);
    obj.edit121:setField("mental");
    obj.edit121:setType("float");
    obj.edit121:setMin(0);
    obj.edit121:setHorzTextAlign("center");
    obj.edit121:setHint("Penalidade exclusiva de estudos e treinos mentais. Não altera as outras rolagens da ficha.");
    obj.edit121:setName("edit121");

    obj.dataLink3 = GUI.fromHandle(_obj_newObject("dataLink"));
    obj.dataLink3:setParent(obj.layout51);
    obj.dataLink3:setField("mental");
    obj.dataLink3:setName("dataLink3");

    obj.label86 = GUI.fromHandle(_obj_newObject("label"));
    obj.label86:setParent(obj.layout48);
    obj.label86:setAlign("top");
    obj.label86:setHeight(25);
    obj.label86:setText("Só para treinos e estudos.");
    obj.label86:setName("label86");

    obj.layout52 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout52:setParent(obj.tab7);
    obj.layout52:setHeight(50);
    obj.layout52:setAlign("top");
    obj.layout52:setName("layout52");

    obj.button4 = GUI.fromHandle(_obj_newObject("button"));
    obj.button4:setParent(obj.layout52);
    obj.button4:setText("Treinar");
    obj.button4:setAlign("top");
    obj.button4:setHeight(30);
    obj.button4:setMargins({left = 5, top = 15, right = 5});
    obj.button4:setHorzTextAlign("center");
    obj.button4:setName("button4");

    obj.scrollBox2 = GUI.fromHandle(_obj_newObject("scrollBox"));
    obj.scrollBox2:setParent(obj.tab7);
    obj.scrollBox2:setAlign("client");
    obj.scrollBox2:setName("scrollBox2");

    obj.button5 = GUI.fromHandle(_obj_newObject("button"));
    obj.button5:setParent(obj.scrollBox2);
    obj.button5:setLeft(20);
    obj.button5:setTop(20);
    obj.button5:setHeight(25);
    obj.button5:setText("Nova Tarefa");
    obj.button5:setWidth(80);
    obj.button5:setName("button5");

    obj.kekzin = GUI.fromHandle(_obj_newObject("recordList"));
    obj.kekzin:setParent(obj.scrollBox2);
    obj.kekzin:setName("kekzin");
    obj.kekzin:setField("tarefasRecordList");
    obj.kekzin:setTemplateForm("frmItemDeMagia");
    obj.kekzin:setLeft(0);
    obj.kekzin:setTop(60);
    obj.kekzin:setWidth(300);
    obj.kekzin:setAutoHeight(true);

    obj.tab8 = GUI.fromHandle(_obj_newObject("tab"));
    obj.tab8:setParent(obj.tabControl3);
    obj.tab8:setTitle("Quadribol");
    obj.tab8:setWidth(220);
    obj.tab8:setName("tab8");

    obj.layout53 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout53:setParent(obj.tab8);
    obj.layout53:setHeight(600);
    obj.layout53:setMargins({left=20});
    obj.layout53:setAlign("top");
    obj.layout53:setName("layout53");

    obj.label87 = GUI.fromHandle(_obj_newObject("label"));
    obj.label87:setParent(obj.layout53);
    obj.label87:setAlign("top");
    obj.label87:setHeight(50);
    obj.label87:setText("QUADRIBOL");
    obj.label87:setHorzTextAlign("center");
    obj.label87:setName("label87");

    obj.layout54 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout54:setParent(obj.layout53);
    obj.layout54:setHeight(30);
    obj.layout54:setAlign("top");
    obj.layout54:setName("layout54");

    obj.rectangle54 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle54:setParent(obj.layout54);
    obj.rectangle54:setColor("black");
    obj.rectangle54:setAlign("left");
    obj.rectangle54:setWidth(90);
    obj.rectangle54:setName("rectangle54");

    obj.label88 = GUI.fromHandle(_obj_newObject("label"));
    obj.label88:setParent(obj.rectangle54);
    obj.label88:setText("Golear");
    obj.label88:setWidth(90);
    obj.label88:setTop(5);
    obj.label88:setHorzTextAlign("center");
    obj.label88:setName("label88");

    obj.edit122 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit122:setParent(obj.layout54);
    obj.edit122:setField("GOL_MOD");
    obj.edit122:setAlign("left");
    obj.edit122:setMargins({left = 5});
    obj.edit122:setWidth(30);
    obj.edit122:setHorzTextAlign("center");
    obj.edit122:setReadOnly(true);
    obj.edit122:setName("edit122");

    obj.rectangle55 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle55:setParent(obj.layout54);
    obj.rectangle55:setColor("black");
    obj.rectangle55:setAlign("left");
    obj.rectangle55:setWidth(90);
    obj.rectangle55:setMargins({left = 10});
    obj.rectangle55:setName("rectangle55");

    obj.label89 = GUI.fromHandle(_obj_newObject("label"));
    obj.label89:setParent(obj.rectangle55);
    obj.label89:setText("Passe");
    obj.label89:setWidth(90);
    obj.label89:setTop(5);
    obj.label89:setHorzTextAlign("center");
    obj.label89:setName("label89");

    obj.edit123 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit123:setParent(obj.layout54);
    obj.edit123:setField("PAS_MOD");
    obj.edit123:setAlign("left");
    obj.edit123:setMargins({left = 5});
    obj.edit123:setWidth(30);
    obj.edit123:setHorzTextAlign("center");
    obj.edit123:setReadOnly(true);
    obj.edit123:setName("edit123");

    obj.layout55 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout55:setParent(obj.layout53);
    obj.layout55:setHeight(30);
    obj.layout55:setAlign("top");
    obj.layout55:setMargins({top=5});
    obj.layout55:setName("layout55");

    obj.rectangle56 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle56:setParent(obj.layout55);
    obj.rectangle56:setColor("black");
    obj.rectangle56:setAlign("left");
    obj.rectangle56:setWidth(90);
    obj.rectangle56:setName("rectangle56");

    obj.label90 = GUI.fromHandle(_obj_newObject("label"));
    obj.label90:setParent(obj.rectangle56);
    obj.label90:setText("Rebater");
    obj.label90:setWidth(90);
    obj.label90:setTop(5);
    obj.label90:setHorzTextAlign("center");
    obj.label90:setName("label90");

    obj.edit124 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit124:setParent(obj.layout55);
    obj.edit124:setField("REB_MOD");
    obj.edit124:setAlign("left");
    obj.edit124:setMargins({left = 5});
    obj.edit124:setWidth(30);
    obj.edit124:setHorzTextAlign("center");
    obj.edit124:setReadOnly(true);
    obj.edit124:setName("edit124");

    obj.rectangle57 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle57:setParent(obj.layout55);
    obj.rectangle57:setColor("black");
    obj.rectangle57:setAlign("left");
    obj.rectangle57:setWidth(90);
    obj.rectangle57:setMargins({left = 10});
    obj.rectangle57:setName("rectangle57");

    obj.label91 = GUI.fromHandle(_obj_newObject("label"));
    obj.label91:setParent(obj.rectangle57);
    obj.label91:setText("Velocidade");
    obj.label91:setWidth(90);
    obj.label91:setTop(5);
    obj.label91:setHorzTextAlign("center");
    obj.label91:setName("label91");

    obj.edit125 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit125:setParent(obj.layout55);
    obj.edit125:setField("VEL_MOD");
    obj.edit125:setAlign("left");
    obj.edit125:setMargins({left = 5});
    obj.edit125:setWidth(30);
    obj.edit125:setHorzTextAlign("center");
    obj.edit125:setReadOnly(true);
    obj.edit125:setName("edit125");

    obj.layout56 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout56:setParent(obj.layout53);
    obj.layout56:setHeight(30);
    obj.layout56:setAlign("top");
    obj.layout56:setMargins({top=3});
    obj.layout56:setName("layout56");

    obj.label92 = GUI.fromHandle(_obj_newObject("label"));
    obj.label92:setParent(obj.layout56);
    obj.label92:setText("Pericias");
    obj.label92:setTop(5);
    obj.label92:setHorzTextAlign("center");
    obj.label92:setAlign("left");
    obj.label92:setName("label92");

    obj.label93 = GUI.fromHandle(_obj_newObject("label"));
    obj.label93:setParent(obj.layout56);
    obj.label93:setText("Atr");
    obj.label93:setAlign("left");
    obj.label93:setMargins({left = 5});
    obj.label93:setWidth(30);
    obj.label93:setHorzTextAlign("center");
    obj.label93:setName("label93");

    obj.label94 = GUI.fromHandle(_obj_newObject("label"));
    obj.label94:setParent(obj.layout56);
    obj.label94:setText("Grad");
    obj.label94:setAlign("left");
    obj.label94:setMargins({left = 5});
    obj.label94:setWidth(30);
    obj.label94:setHorzTextAlign("center");
    obj.label94:setName("label94");

    obj.label95 = GUI.fromHandle(_obj_newObject("label"));
    obj.label95:setParent(obj.layout56);
    obj.label95:setText("Out");
    obj.label95:setAlign("left");
    obj.label95:setMargins({left = 5});
    obj.label95:setWidth(30);
    obj.label95:setHorzTextAlign("center");
    obj.label95:setName("label95");

    obj.label96 = GUI.fromHandle(_obj_newObject("label"));
    obj.label96:setParent(obj.layout56);
    obj.label96:setText("Total");
    obj.label96:setAlign("left");
    obj.label96:setMargins({left = 5});
    obj.label96:setWidth(30);
    obj.label96:setHorzTextAlign("center");
    obj.label96:setName("label96");

    obj.layout57 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout57:setParent(obj.layout53);
    obj.layout57:setHeight(30);
    obj.layout57:setAlign("top");
    obj.layout57:setMargins({top=3});
    obj.layout57:setName("layout57");

    obj.rectangle58 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle58:setParent(obj.layout57);
    obj.rectangle58:setColor("black");
    obj.rectangle58:setAlign("left");
    obj.rectangle58:setWidth(120);
    obj.rectangle58:setName("rectangle58");

    obj.ANTE_QUAD = GUI.fromHandle(_obj_newObject("label"));
    obj.ANTE_QUAD:setParent(obj.rectangle58);
    obj.ANTE_QUAD:setName("ANTE_QUAD");
    obj.ANTE_QUAD:setText("Antecipar");
    obj.ANTE_QUAD:setTop(5);
    obj.ANTE_QUAD:setHorzTextAlign("center");

    obj.edit126 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit126:setParent(obj.layout57);
    obj.edit126:setField("SAB");
    obj.edit126:setAlign("left");
    obj.edit126:setMargins({left = 5});
    obj.edit126:setWidth(30);
    obj.edit126:setHorzTextAlign("center");
    obj.edit126:setReadOnly(true);
    obj.edit126:setName("edit126");

    obj.edit127 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit127:setParent(obj.layout57);
    obj.edit127:setField("VEI_Grad");
    obj.edit127:setAlign("left");
    obj.edit127:setMargins({left = 5});
    obj.edit127:setWidth(30);
    obj.edit127:setHorzTextAlign("center");
    obj.edit127:setReadOnly(true);
    obj.edit127:setName("edit127");

    obj.edit128 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit128:setParent(obj.layout57);
    obj.edit128:setField("ANTE_QUAD_OUT");
    obj.edit128:setAlign("left");
    obj.edit128:setMargins({left = 5});
    obj.edit128:setWidth(30);
    obj.edit128:setHorzTextAlign("center");
    obj.edit128:setName("edit128");

    obj.label97 = GUI.fromHandle(_obj_newObject("label"));
    obj.label97:setParent(obj.layout57);
    obj.label97:setField("ANTE_QUAD_TOTAL");
    obj.label97:setAlign("left");
    obj.label97:setMargins({left = 5});
    obj.label97:setWidth(30);
    obj.label97:setHorzTextAlign("center");
    obj.label97:setName("label97");

    obj.layout58 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout58:setParent(obj.layout53);
    obj.layout58:setHeight(30);
    obj.layout58:setAlign("top");
    obj.layout58:setMargins({top=3});
    obj.layout58:setName("layout58");

    obj.rectangle59 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle59:setParent(obj.layout58);
    obj.rectangle59:setColor("black");
    obj.rectangle59:setAlign("left");
    obj.rectangle59:setWidth(120);
    obj.rectangle59:setName("rectangle59");

    obj.APAN_QUAD = GUI.fromHandle(_obj_newObject("label"));
    obj.APAN_QUAD:setParent(obj.rectangle59);
    obj.APAN_QUAD:setName("APAN_QUAD");
    obj.APAN_QUAD:setText("Apanhar Pomo");
    obj.APAN_QUAD:setTop(5);
    obj.APAN_QUAD:setHorzTextAlign("center");

    obj.edit129 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit129:setParent(obj.layout58);
    obj.edit129:setField("DES");
    obj.edit129:setAlign("left");
    obj.edit129:setMargins({left = 5});
    obj.edit129:setWidth(30);
    obj.edit129:setHorzTextAlign("center");
    obj.edit129:setReadOnly(true);
    obj.edit129:setName("edit129");

    obj.edit130 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit130:setParent(obj.layout58);
    obj.edit130:setField("VEI_Grad");
    obj.edit130:setAlign("left");
    obj.edit130:setMargins({left = 5});
    obj.edit130:setWidth(30);
    obj.edit130:setHorzTextAlign("center");
    obj.edit130:setReadOnly(true);
    obj.edit130:setName("edit130");

    obj.edit131 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit131:setParent(obj.layout58);
    obj.edit131:setField("APAN_QUAD_OUT");
    obj.edit131:setAlign("left");
    obj.edit131:setMargins({left = 5});
    obj.edit131:setWidth(30);
    obj.edit131:setHorzTextAlign("center");
    obj.edit131:setName("edit131");

    obj.label98 = GUI.fromHandle(_obj_newObject("label"));
    obj.label98:setParent(obj.layout58);
    obj.label98:setField("APAN_QUAD_TOTAL");
    obj.label98:setAlign("left");
    obj.label98:setMargins({left = 5});
    obj.label98:setWidth(30);
    obj.label98:setHorzTextAlign("center");
    obj.label98:setName("label98");

    obj.layout59 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout59:setParent(obj.layout53);
    obj.layout59:setHeight(30);
    obj.layout59:setAlign("top");
    obj.layout59:setMargins({top=3});
    obj.layout59:setName("layout59");

    obj.rectangle60 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle60:setParent(obj.layout59);
    obj.rectangle60:setColor("black");
    obj.rectangle60:setAlign("left");
    obj.rectangle60:setWidth(120);
    obj.rectangle60:setName("rectangle60");

    obj.ATRA_QUAD = GUI.fromHandle(_obj_newObject("label"));
    obj.ATRA_QUAD:setParent(obj.rectangle60);
    obj.ATRA_QUAD:setName("ATRA_QUAD");
    obj.ATRA_QUAD:setText("Atrapalhar");
    obj.ATRA_QUAD:setTop(5);
    obj.ATRA_QUAD:setHorzTextAlign("center");

    obj.edit132 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit132:setParent(obj.layout59);
    obj.edit132:setField("INTE");
    obj.edit132:setAlign("left");
    obj.edit132:setMargins({left = 5});
    obj.edit132:setWidth(30);
    obj.edit132:setHorzTextAlign("center");
    obj.edit132:setReadOnly(true);
    obj.edit132:setName("edit132");

    obj.edit133 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit133:setParent(obj.layout59);
    obj.edit133:setField("VEI_Grad");
    obj.edit133:setAlign("left");
    obj.edit133:setMargins({left = 5});
    obj.edit133:setWidth(30);
    obj.edit133:setHorzTextAlign("center");
    obj.edit133:setReadOnly(true);
    obj.edit133:setName("edit133");

    obj.edit134 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit134:setParent(obj.layout59);
    obj.edit134:setField("ATRA_QUAD_OUT");
    obj.edit134:setAlign("left");
    obj.edit134:setMargins({left = 5});
    obj.edit134:setWidth(30);
    obj.edit134:setHorzTextAlign("center");
    obj.edit134:setName("edit134");

    obj.label99 = GUI.fromHandle(_obj_newObject("label"));
    obj.label99:setParent(obj.layout59);
    obj.label99:setField("ATRA_QUAD_TOTAL");
    obj.label99:setAlign("left");
    obj.label99:setMargins({left = 5});
    obj.label99:setWidth(30);
    obj.label99:setHorzTextAlign("center");
    obj.label99:setName("label99");

    obj.layout60 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout60:setParent(obj.layout53);
    obj.layout60:setHeight(30);
    obj.layout60:setAlign("top");
    obj.layout60:setMargins({top=3});
    obj.layout60:setName("layout60");

    obj.rectangle61 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle61:setParent(obj.layout60);
    obj.rectangle61:setColor("black");
    obj.rectangle61:setAlign("left");
    obj.rectangle61:setWidth(120);
    obj.rectangle61:setName("rectangle61");

    obj.DEFE_QUAD = GUI.fromHandle(_obj_newObject("label"));
    obj.DEFE_QUAD:setParent(obj.rectangle61);
    obj.DEFE_QUAD:setName("DEFE_QUAD");
    obj.DEFE_QUAD:setText("Defender");
    obj.DEFE_QUAD:setTop(5);
    obj.DEFE_QUAD:setHorzTextAlign("center");

    obj.edit135 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit135:setParent(obj.layout60);
    obj.edit135:setField("AGI");
    obj.edit135:setAlign("left");
    obj.edit135:setMargins({left = 5});
    obj.edit135:setWidth(30);
    obj.edit135:setHorzTextAlign("center");
    obj.edit135:setReadOnly(true);
    obj.edit135:setName("edit135");

    obj.edit136 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit136:setParent(obj.layout60);
    obj.edit136:setField("VEI_Grad");
    obj.edit136:setAlign("left");
    obj.edit136:setMargins({left = 5});
    obj.edit136:setWidth(30);
    obj.edit136:setHorzTextAlign("center");
    obj.edit136:setReadOnly(true);
    obj.edit136:setName("edit136");

    obj.edit137 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit137:setParent(obj.layout60);
    obj.edit137:setField("DEFE_QUAD_OUT");
    obj.edit137:setAlign("left");
    obj.edit137:setMargins({left = 5});
    obj.edit137:setWidth(30);
    obj.edit137:setHorzTextAlign("center");
    obj.edit137:setName("edit137");

    obj.label100 = GUI.fromHandle(_obj_newObject("label"));
    obj.label100:setParent(obj.layout60);
    obj.label100:setField("DEFE_QUAD_TOTAL");
    obj.label100:setAlign("left");
    obj.label100:setMargins({left = 5});
    obj.label100:setWidth(30);
    obj.label100:setHorzTextAlign("center");
    obj.label100:setName("label100");

    obj.layout61 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout61:setParent(obj.layout53);
    obj.layout61:setHeight(30);
    obj.layout61:setAlign("top");
    obj.layout61:setMargins({top=3});
    obj.layout61:setName("layout61");

    obj.rectangle62 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle62:setParent(obj.layout61);
    obj.rectangle62:setColor("black");
    obj.rectangle62:setAlign("left");
    obj.rectangle62:setWidth(120);
    obj.rectangle62:setName("rectangle62");

    obj.DRI_QUAD = GUI.fromHandle(_obj_newObject("label"));
    obj.DRI_QUAD:setParent(obj.rectangle62);
    obj.DRI_QUAD:setName("DRI_QUAD");
    obj.DRI_QUAD:setText("Driblar");
    obj.DRI_QUAD:setTop(5);
    obj.DRI_QUAD:setHorzTextAlign("center");

    obj.edit138 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit138:setParent(obj.layout61);
    obj.edit138:setField("AGI");
    obj.edit138:setAlign("left");
    obj.edit138:setMargins({left = 5});
    obj.edit138:setWidth(30);
    obj.edit138:setHorzTextAlign("center");
    obj.edit138:setReadOnly(true);
    obj.edit138:setName("edit138");

    obj.edit139 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit139:setParent(obj.layout61);
    obj.edit139:setField("VEI_Grad");
    obj.edit139:setAlign("left");
    obj.edit139:setMargins({left = 5});
    obj.edit139:setWidth(30);
    obj.edit139:setHorzTextAlign("center");
    obj.edit139:setReadOnly(true);
    obj.edit139:setName("edit139");

    obj.edit140 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit140:setParent(obj.layout61);
    obj.edit140:setField("DRI_QUAD_OUT");
    obj.edit140:setAlign("left");
    obj.edit140:setMargins({left = 5});
    obj.edit140:setWidth(30);
    obj.edit140:setHorzTextAlign("center");
    obj.edit140:setName("edit140");

    obj.label101 = GUI.fromHandle(_obj_newObject("label"));
    obj.label101:setParent(obj.layout61);
    obj.label101:setField("DRI_QUAD_TOTAL");
    obj.label101:setAlign("left");
    obj.label101:setMargins({left = 5});
    obj.label101:setWidth(30);
    obj.label101:setHorzTextAlign("center");
    obj.label101:setName("label101");

    obj.layout62 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout62:setParent(obj.layout53);
    obj.layout62:setHeight(30);
    obj.layout62:setAlign("top");
    obj.layout62:setMargins({top=3});
    obj.layout62:setName("layout62");

    obj.rectangle63 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle63:setParent(obj.layout62);
    obj.rectangle63:setColor("black");
    obj.rectangle63:setAlign("left");
    obj.rectangle63:setWidth(120);
    obj.rectangle63:setName("rectangle63");

    obj.GOL_QUAD = GUI.fromHandle(_obj_newObject("label"));
    obj.GOL_QUAD:setParent(obj.rectangle63);
    obj.GOL_QUAD:setName("GOL_QUAD");
    obj.GOL_QUAD:setText("Golear");
    obj.GOL_QUAD:setTop(5);
    obj.GOL_QUAD:setHorzTextAlign("center");

    obj.edit141 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit141:setParent(obj.layout62);
    obj.edit141:setField("FOR");
    obj.edit141:setAlign("left");
    obj.edit141:setMargins({left = 5});
    obj.edit141:setWidth(30);
    obj.edit141:setHorzTextAlign("center");
    obj.edit141:setReadOnly(true);
    obj.edit141:setName("edit141");

    obj.edit142 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit142:setParent(obj.layout62);
    obj.edit142:setField("VEI_Grad");
    obj.edit142:setAlign("left");
    obj.edit142:setMargins({left = 5});
    obj.edit142:setWidth(30);
    obj.edit142:setHorzTextAlign("center");
    obj.edit142:setReadOnly(true);
    obj.edit142:setName("edit142");

    obj.edit143 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit143:setParent(obj.layout62);
    obj.edit143:setField("GOL_QUAD_OUT");
    obj.edit143:setAlign("left");
    obj.edit143:setMargins({left = 5});
    obj.edit143:setWidth(30);
    obj.edit143:setHorzTextAlign("center");
    obj.edit143:setName("edit143");

    obj.label102 = GUI.fromHandle(_obj_newObject("label"));
    obj.label102:setParent(obj.layout62);
    obj.label102:setField("GOL_QUAD_TOTAL");
    obj.label102:setAlign("left");
    obj.label102:setMargins({left = 5});
    obj.label102:setWidth(30);
    obj.label102:setHorzTextAlign("center");
    obj.label102:setName("label102");

    obj.layout63 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout63:setParent(obj.layout53);
    obj.layout63:setHeight(30);
    obj.layout63:setAlign("top");
    obj.layout63:setMargins({top=3});
    obj.layout63:setName("layout63");

    obj.rectangle64 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle64:setParent(obj.layout63);
    obj.rectangle64:setColor("black");
    obj.rectangle64:setAlign("left");
    obj.rectangle64:setWidth(120);
    obj.rectangle64:setName("rectangle64");

    obj.FALTA_QUAD = GUI.fromHandle(_obj_newObject("label"));
    obj.FALTA_QUAD:setParent(obj.rectangle64);
    obj.FALTA_QUAD:setName("FALTA_QUAD");
    obj.FALTA_QUAD:setText("Marcar Falta");
    obj.FALTA_QUAD:setTop(5);
    obj.FALTA_QUAD:setHorzTextAlign("center");

    obj.edit144 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit144:setParent(obj.layout63);
    obj.edit144:setField("PRE");
    obj.edit144:setAlign("left");
    obj.edit144:setMargins({left = 5});
    obj.edit144:setWidth(30);
    obj.edit144:setHorzTextAlign("center");
    obj.edit144:setReadOnly(true);
    obj.edit144:setName("edit144");

    obj.edit145 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit145:setParent(obj.layout63);
    obj.edit145:setField("VEI_Grad");
    obj.edit145:setAlign("left");
    obj.edit145:setMargins({left = 5});
    obj.edit145:setWidth(30);
    obj.edit145:setHorzTextAlign("center");
    obj.edit145:setReadOnly(true);
    obj.edit145:setName("edit145");

    obj.edit146 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit146:setParent(obj.layout63);
    obj.edit146:setField("FALTA_QUAD_OUT");
    obj.edit146:setAlign("left");
    obj.edit146:setMargins({left = 5});
    obj.edit146:setWidth(30);
    obj.edit146:setHorzTextAlign("center");
    obj.edit146:setName("edit146");

    obj.label103 = GUI.fromHandle(_obj_newObject("label"));
    obj.label103:setParent(obj.layout63);
    obj.label103:setField("FALTA_QUAD_TOTAL");
    obj.label103:setAlign("left");
    obj.label103:setMargins({left = 5});
    obj.label103:setWidth(30);
    obj.label103:setHorzTextAlign("center");
    obj.label103:setName("label103");

    obj.layout64 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout64:setParent(obj.layout53);
    obj.layout64:setHeight(30);
    obj.layout64:setAlign("top");
    obj.layout64:setMargins({top=3});
    obj.layout64:setName("layout64");

    obj.rectangle65 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle65:setParent(obj.layout64);
    obj.rectangle65:setColor("black");
    obj.rectangle65:setAlign("left");
    obj.rectangle65:setWidth(120);
    obj.rectangle65:setName("rectangle65");

    obj.PASS_QUAD = GUI.fromHandle(_obj_newObject("label"));
    obj.PASS_QUAD:setParent(obj.rectangle65);
    obj.PASS_QUAD:setName("PASS_QUAD");
    obj.PASS_QUAD:setText("Passar a Bola");
    obj.PASS_QUAD:setTop(5);
    obj.PASS_QUAD:setHorzTextAlign("center");

    obj.edit147 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit147:setParent(obj.layout64);
    obj.edit147:setField("FOR");
    obj.edit147:setAlign("left");
    obj.edit147:setMargins({left = 5});
    obj.edit147:setWidth(30);
    obj.edit147:setHorzTextAlign("center");
    obj.edit147:setReadOnly(true);
    obj.edit147:setName("edit147");

    obj.edit148 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit148:setParent(obj.layout64);
    obj.edit148:setField("VEI_Grad");
    obj.edit148:setAlign("left");
    obj.edit148:setMargins({left = 5});
    obj.edit148:setWidth(30);
    obj.edit148:setHorzTextAlign("center");
    obj.edit148:setReadOnly(true);
    obj.edit148:setName("edit148");

    obj.edit149 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit149:setParent(obj.layout64);
    obj.edit149:setField("PASS_QUAD_OUT");
    obj.edit149:setAlign("left");
    obj.edit149:setMargins({left = 5});
    obj.edit149:setWidth(30);
    obj.edit149:setHorzTextAlign("center");
    obj.edit149:setName("edit149");

    obj.label104 = GUI.fromHandle(_obj_newObject("label"));
    obj.label104:setParent(obj.layout64);
    obj.label104:setField("PASS_QUAD_TOTAL");
    obj.label104:setAlign("left");
    obj.label104:setMargins({left = 5});
    obj.label104:setWidth(30);
    obj.label104:setHorzTextAlign("center");
    obj.label104:setName("label104");

    obj.layout65 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout65:setParent(obj.layout53);
    obj.layout65:setHeight(30);
    obj.layout65:setAlign("top");
    obj.layout65:setMargins({top=3});
    obj.layout65:setName("layout65");

    obj.rectangle66 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle66:setParent(obj.layout65);
    obj.rectangle66:setColor("black");
    obj.rectangle66:setAlign("left");
    obj.rectangle66:setWidth(120);
    obj.rectangle66:setName("rectangle66");

    obj.REBA_QUAD = GUI.fromHandle(_obj_newObject("label"));
    obj.REBA_QUAD:setParent(obj.rectangle66);
    obj.REBA_QUAD:setName("REBA_QUAD");
    obj.REBA_QUAD:setText("Rebater Balasso");
    obj.REBA_QUAD:setTop(5);
    obj.REBA_QUAD:setHorzTextAlign("center");

    obj.edit150 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit150:setParent(obj.layout65);
    obj.edit150:setField("FOR");
    obj.edit150:setAlign("left");
    obj.edit150:setMargins({left = 5});
    obj.edit150:setWidth(30);
    obj.edit150:setHorzTextAlign("center");
    obj.edit150:setReadOnly(true);
    obj.edit150:setName("edit150");

    obj.edit151 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit151:setParent(obj.layout65);
    obj.edit151:setField("VEI_Grad");
    obj.edit151:setAlign("left");
    obj.edit151:setMargins({left = 5});
    obj.edit151:setWidth(30);
    obj.edit151:setHorzTextAlign("center");
    obj.edit151:setReadOnly(true);
    obj.edit151:setName("edit151");

    obj.edit152 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit152:setParent(obj.layout65);
    obj.edit152:setField("REBA_QUAD_OUT");
    obj.edit152:setAlign("left");
    obj.edit152:setMargins({left = 5});
    obj.edit152:setWidth(30);
    obj.edit152:setHorzTextAlign("center");
    obj.edit152:setName("edit152");

    obj.label105 = GUI.fromHandle(_obj_newObject("label"));
    obj.label105:setParent(obj.layout65);
    obj.label105:setField("REBA_QUAD_TOTAL");
    obj.label105:setAlign("left");
    obj.label105:setMargins({left = 5});
    obj.label105:setWidth(30);
    obj.label105:setHorzTextAlign("center");
    obj.label105:setName("label105");

    obj.layout66 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout66:setParent(obj.layout53);
    obj.layout66:setHeight(30);
    obj.layout66:setAlign("top");
    obj.layout66:setMargins({top=3});
    obj.layout66:setName("layout66");

    obj.rectangle67 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle67:setParent(obj.layout66);
    obj.rectangle67:setColor("black");
    obj.rectangle67:setAlign("left");
    obj.rectangle67:setWidth(120);
    obj.rectangle67:setName("rectangle67");

    obj.ROU_QUAD = GUI.fromHandle(_obj_newObject("label"));
    obj.ROU_QUAD:setParent(obj.rectangle67);
    obj.ROU_QUAD:setName("ROU_QUAD");
    obj.ROU_QUAD:setText("Roubar a bola");
    obj.ROU_QUAD:setTop(5);
    obj.ROU_QUAD:setHorzTextAlign("center");

    obj.edit153 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit153:setParent(obj.layout66);
    obj.edit153:setField("LUT");
    obj.edit153:setAlign("left");
    obj.edit153:setMargins({left = 5});
    obj.edit153:setWidth(30);
    obj.edit153:setHorzTextAlign("center");
    obj.edit153:setReadOnly(true);
    obj.edit153:setName("edit153");

    obj.edit154 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit154:setParent(obj.layout66);
    obj.edit154:setField("VEI_Grad");
    obj.edit154:setAlign("left");
    obj.edit154:setMargins({left = 5});
    obj.edit154:setWidth(30);
    obj.edit154:setHorzTextAlign("center");
    obj.edit154:setReadOnly(true);
    obj.edit154:setName("edit154");

    obj.edit155 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit155:setParent(obj.layout66);
    obj.edit155:setField("ROU_QUAD_OUT");
    obj.edit155:setAlign("left");
    obj.edit155:setMargins({left = 5});
    obj.edit155:setWidth(30);
    obj.edit155:setHorzTextAlign("center");
    obj.edit155:setName("edit155");

    obj.label106 = GUI.fromHandle(_obj_newObject("label"));
    obj.label106:setParent(obj.layout66);
    obj.label106:setField("ROU_QUAD_TOTAL");
    obj.label106:setAlign("left");
    obj.label106:setMargins({left = 5});
    obj.label106:setWidth(30);
    obj.label106:setHorzTextAlign("center");
    obj.label106:setName("label106");

    obj.layout67 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout67:setParent(obj.layout53);
    obj.layout67:setHeight(30);
    obj.layout67:setAlign("top");
    obj.layout67:setMargins({top=3});
    obj.layout67:setName("layout67");

    obj.rectangle68 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle68:setParent(obj.layout67);
    obj.rectangle68:setColor("black");
    obj.rectangle68:setAlign("left");
    obj.rectangle68:setWidth(120);
    obj.rectangle68:setName("rectangle68");

    obj.VEL_QUAD = GUI.fromHandle(_obj_newObject("label"));
    obj.VEL_QUAD:setParent(obj.rectangle68);
    obj.VEL_QUAD:setName("VEL_QUAD");
    obj.VEL_QUAD:setText("Velocidade");
    obj.VEL_QUAD:setTop(5);
    obj.VEL_QUAD:setHorzTextAlign("center");

    obj.edit156 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit156:setParent(obj.layout67);
    obj.edit156:setField("AGI");
    obj.edit156:setAlign("left");
    obj.edit156:setMargins({left = 5});
    obj.edit156:setWidth(30);
    obj.edit156:setHorzTextAlign("center");
    obj.edit156:setReadOnly(true);
    obj.edit156:setName("edit156");

    obj.edit157 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit157:setParent(obj.layout67);
    obj.edit157:setField("VEI_Grad");
    obj.edit157:setAlign("left");
    obj.edit157:setMargins({left = 5});
    obj.edit157:setWidth(30);
    obj.edit157:setHorzTextAlign("center");
    obj.edit157:setReadOnly(true);
    obj.edit157:setName("edit157");

    obj.edit158 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit158:setParent(obj.layout67);
    obj.edit158:setField("VEL_QUAD_OUT");
    obj.edit158:setAlign("left");
    obj.edit158:setMargins({left = 5});
    obj.edit158:setWidth(30);
    obj.edit158:setHorzTextAlign("center");
    obj.edit158:setName("edit158");

    obj.label107 = GUI.fromHandle(_obj_newObject("label"));
    obj.label107:setParent(obj.layout67);
    obj.label107:setField("VEL_QUAD_TOTAL");
    obj.label107:setAlign("left");
    obj.label107:setMargins({left = 5});
    obj.label107:setWidth(30);
    obj.label107:setHorzTextAlign("center");
    obj.label107:setName("label107");

    obj.tab9 = GUI.fromHandle(_obj_newObject("tab"));
    obj.tab9:setParent(obj.tabControl1);
    obj.tab9:setTitle("Feitiços");
    obj.tab9:setName("tab9");

    obj.scrollBox3 = GUI.fromHandle(_obj_newObject("scrollBox"));
    obj.scrollBox3:setParent(obj.tab9);
    obj.scrollBox3:setAlign("client");
    obj.scrollBox3:setName("scrollBox3");

    obj.image2 = GUI.fromHandle(_obj_newObject("image"));
    obj.image2:setParent(obj.scrollBox3);
    obj.image2:setStyle("autoFit");
    obj.image2:setTop(0);
    obj.image2:setWidth(1300);
    obj.image2:setHeight(800);
    obj.image2:setSRC("/imagens/wizard.jpg");
    obj.image2:setName("image2");

    obj.layout68 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout68:setParent(obj.scrollBox3);
    obj.layout68:setAlign("top");
    obj.layout68:setHeight(175);
    obj.layout68:setPadding({top=5, left=5});
    obj.layout68:setName("layout68");

    obj.layout69 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout69:setParent(obj.layout68);
    obj.layout69:setAlign("top");
    obj.layout69:setHeight(70);
    obj.layout69:setMargins({top=10, left=0});
    obj.layout69:setName("layout69");

    obj.layout70 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout70:setParent(obj.layout69);
    obj.layout70:setAlign("left");
    obj.layout70:setMargins({left=20});
    obj.layout70:setWidth(120);
    obj.layout70:setHeight(70);
    obj.layout70:setName("layout70");

    obj.rectangle69 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle69:setParent(obj.layout70);
    obj.rectangle69:setTop(5);
    obj.rectangle69:setLeft(10);
    obj.rectangle69:setColor("#C59E01");
    obj.rectangle69:setWidth(90);
    obj.rectangle69:setHeight(25);
    obj.rectangle69:setName("rectangle69");

    obj.label108 = GUI.fromHandle(_obj_newObject("label"));
    obj.label108:setParent(obj.rectangle69);
    obj.label108:setAlign("client");
    obj.label108:setText("Destreza");
    obj.label108:setHorzTextAlign("center");
    obj.label108:setName("label108");

    obj.edit159 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit159:setParent(obj.layout70);
    obj.edit159:setTop(30);
    obj.edit159:setWidth(120);
    obj.edit159:setField("DES");
    obj.edit159:setReadOnly(true);
    obj.edit159:setHorzTextAlign("center");
    obj.edit159:setType("number");
    obj.edit159:setMin(0);
    obj.edit159:setName("edit159");

    obj.layout71 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout71:setParent(obj.layout69);
    obj.layout71:setAlign("left");
    obj.layout71:setMargins({left=20});
    obj.layout71:setWidth(120);
    obj.layout71:setHeight(70);
    obj.layout71:setName("layout71");

    obj.rectangle70 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle70:setParent(obj.layout71);
    obj.rectangle70:setTop(5);
    obj.rectangle70:setLeft(10);
    obj.rectangle70:setColor("DarkSlateBlue");
    obj.rectangle70:setWidth(90);
    obj.rectangle70:setHeight(25);
    obj.rectangle70:setName("rectangle70");

    obj.label109 = GUI.fromHandle(_obj_newObject("label"));
    obj.label109:setParent(obj.rectangle70);
    obj.label109:setAlign("client");
    obj.label109:setText("Adivinhação");
    obj.label109:setHorzTextAlign("center");
    obj.label109:setName("label109");

    obj.edit160 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit160:setParent(obj.layout71);
    obj.edit160:setTop(30);
    obj.edit160:setWidth(120);
    obj.edit160:setField("C_ADI_Total");
    obj.edit160:setReadOnly(true);
    obj.edit160:setHorzTextAlign("center");
    obj.edit160:setType("number");
    obj.edit160:setMin(0);
    obj.edit160:setName("edit160");

    obj.layout72 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout72:setParent(obj.layout69);
    obj.layout72:setAlign("left");
    obj.layout72:setMargins({left=20});
    obj.layout72:setWidth(120);
    obj.layout72:setHeight(70);
    obj.layout72:setName("layout72");

    obj.rectangle71 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle71:setParent(obj.layout72);
    obj.rectangle71:setTop(5);
    obj.rectangle71:setLeft(10);
    obj.rectangle71:setColor("DarkSlateBlue");
    obj.rectangle71:setWidth(90);
    obj.rectangle71:setHeight(25);
    obj.rectangle71:setName("rectangle71");

    obj.label110 = GUI.fromHandle(_obj_newObject("label"));
    obj.label110:setParent(obj.rectangle71);
    obj.label110:setAlign("client");
    obj.label110:setText("Azaração");
    obj.label110:setHorzTextAlign("center");
    obj.label110:setName("label110");

    obj.edit161 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit161:setParent(obj.layout72);
    obj.edit161:setTop(30);
    obj.edit161:setWidth(120);
    obj.edit161:setField("C_AZA_Total");
    obj.edit161:setReadOnly(true);
    obj.edit161:setHorzTextAlign("center");
    obj.edit161:setType("number");
    obj.edit161:setMin(0);
    obj.edit161:setName("edit161");

    obj.layout73 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout73:setParent(obj.layout69);
    obj.layout73:setAlign("left");
    obj.layout73:setMargins({left=20});
    obj.layout73:setWidth(120);
    obj.layout73:setHeight(70);
    obj.layout73:setName("layout73");

    obj.rectangle72 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle72:setParent(obj.layout73);
    obj.rectangle72:setTop(5);
    obj.rectangle72:setLeft(10);
    obj.rectangle72:setColor("DarkSlateBlue");
    obj.rectangle72:setWidth(90);
    obj.rectangle72:setHeight(25);
    obj.rectangle72:setName("rectangle72");

    obj.label111 = GUI.fromHandle(_obj_newObject("label"));
    obj.label111:setParent(obj.rectangle72);
    obj.label111:setAlign("client");
    obj.label111:setText("Contra-Feitiço");
    obj.label111:setHorzTextAlign("center");
    obj.label111:setName("label111");

    obj.edit162 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit162:setParent(obj.layout73);
    obj.edit162:setTop(30);
    obj.edit162:setWidth(120);
    obj.edit162:setField("C_CON_Total");
    obj.edit162:setReadOnly(true);
    obj.edit162:setHorzTextAlign("center");
    obj.edit162:setType("number");
    obj.edit162:setMin(0);
    obj.edit162:setName("edit162");

    obj.layout74 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout74:setParent(obj.layout69);
    obj.layout74:setAlign("left");
    obj.layout74:setMargins({left=20});
    obj.layout74:setWidth(120);
    obj.layout74:setHeight(70);
    obj.layout74:setName("layout74");

    obj.rectangle73 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle73:setParent(obj.layout74);
    obj.rectangle73:setTop(5);
    obj.rectangle73:setLeft(10);
    obj.rectangle73:setColor("DarkSlateBlue");
    obj.rectangle73:setWidth(90);
    obj.rectangle73:setHeight(25);
    obj.rectangle73:setName("rectangle73");

    obj.label112 = GUI.fromHandle(_obj_newObject("label"));
    obj.label112:setParent(obj.rectangle73);
    obj.label112:setAlign("client");
    obj.label112:setText("Encantamento");
    obj.label112:setHorzTextAlign("center");
    obj.label112:setName("label112");

    obj.edit163 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit163:setParent(obj.layout74);
    obj.edit163:setTop(30);
    obj.edit163:setWidth(120);
    obj.edit163:setField("C_ENC_Total");
    obj.edit163:setReadOnly(true);
    obj.edit163:setHorzTextAlign("center");
    obj.edit163:setType("number");
    obj.edit163:setMin(0);
    obj.edit163:setName("edit163");

    obj.layout75 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout75:setParent(obj.layout69);
    obj.layout75:setAlign("left");
    obj.layout75:setMargins({left=20});
    obj.layout75:setWidth(120);
    obj.layout75:setHeight(70);
    obj.layout75:setName("layout75");

    obj.rectangle74 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle74:setParent(obj.layout75);
    obj.rectangle74:setTop(5);
    obj.rectangle74:setLeft(10);
    obj.rectangle74:setColor("DarkSlateBlue");
    obj.rectangle74:setWidth(90);
    obj.rectangle74:setHeight(25);
    obj.rectangle74:setName("rectangle74");

    obj.label113 = GUI.fromHandle(_obj_newObject("label"));
    obj.label113:setParent(obj.rectangle74);
    obj.label113:setAlign("client");
    obj.label113:setText("Feitiço");
    obj.label113:setHorzTextAlign("center");
    obj.label113:setName("label113");

    obj.edit164 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit164:setParent(obj.layout75);
    obj.edit164:setTop(30);
    obj.edit164:setWidth(120);
    obj.edit164:setField("C_FEI_Total");
    obj.edit164:setReadOnly(true);
    obj.edit164:setHorzTextAlign("center");
    obj.edit164:setType("number");
    obj.edit164:setMin(0);
    obj.edit164:setName("edit164");

    obj.layout76 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout76:setParent(obj.layout69);
    obj.layout76:setAlign("left");
    obj.layout76:setMargins({left=20});
    obj.layout76:setWidth(120);
    obj.layout76:setHeight(70);
    obj.layout76:setName("layout76");

    obj.rectangle75 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle75:setParent(obj.layout76);
    obj.rectangle75:setTop(5);
    obj.rectangle75:setLeft(10);
    obj.rectangle75:setColor("DarkSlateBlue");
    obj.rectangle75:setWidth(90);
    obj.rectangle75:setHeight(25);
    obj.rectangle75:setName("rectangle75");

    obj.label114 = GUI.fromHandle(_obj_newObject("label"));
    obj.label114:setParent(obj.rectangle75);
    obj.label114:setAlign("client");
    obj.label114:setText("Transmutação");
    obj.label114:setHorzTextAlign("center");
    obj.label114:setName("label114");

    obj.edit165 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit165:setParent(obj.layout76);
    obj.edit165:setTop(30);
    obj.edit165:setWidth(120);
    obj.edit165:setField("C_TRA_Total");
    obj.edit165:setReadOnly(true);
    obj.edit165:setHorzTextAlign("center");
    obj.edit165:setType("number");
    obj.edit165:setMin(0);
    obj.edit165:setName("edit165");

    obj.layout77 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout77:setParent(obj.layout69);
    obj.layout77:setAlign("left");
    obj.layout77:setMargins({left=20});
    obj.layout77:setWidth(120);
    obj.layout77:setHeight(70);
    obj.layout77:setName("layout77");

    obj.rectangle76 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle76:setParent(obj.layout77);
    obj.rectangle76:setTop(5);
    obj.rectangle76:setLeft(10);
    obj.rectangle76:setColor("DarkSlateBlue");
    obj.rectangle76:setWidth(90);
    obj.rectangle76:setHeight(25);
    obj.rectangle76:setName("rectangle76");

    obj.label115 = GUI.fromHandle(_obj_newObject("label"));
    obj.label115:setParent(obj.rectangle76);
    obj.label115:setAlign("client");
    obj.label115:setText("Arte das Trevas");
    obj.label115:setHorzTextAlign("center");
    obj.label115:setName("label115");

    obj.edit166 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit166:setParent(obj.layout77);
    obj.edit166:setTop(30);
    obj.edit166:setWidth(120);
    obj.edit166:setField("C_MAL_Total");
    obj.edit166:setReadOnly(true);
    obj.edit166:setHorzTextAlign("center");
    obj.edit166:setType("number");
    obj.edit166:setMin(0);
    obj.edit166:setName("edit166");

    obj.linhaDefesasFeitico = GUI.fromHandle(_obj_newObject("layout"));
    obj.linhaDefesasFeitico:setParent(obj.layout68);
    obj.linhaDefesasFeitico:setName("linhaDefesasFeitico");
    obj.linhaDefesasFeitico:setAlign("top");
    obj.linhaDefesasFeitico:setHeight(70);
    obj.linhaDefesasFeitico:setMargins({top=5, left=0});

    obj.layout78 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout78:setParent(obj.linhaDefesasFeitico);
    obj.layout78:setAlign("left");
    obj.layout78:setMargins({left=5});
    obj.layout78:setWidth(120);
    obj.layout78:setHeight(70);
    obj.layout78:setName("layout78");

    obj.rectangle77 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle77:setParent(obj.layout78);
    obj.rectangle77:setTop(5);
    obj.rectangle77:setLeft(10);
    obj.rectangle77:setColor("DarkSlateBlue");
    obj.rectangle77:setWidth(100);
    obj.rectangle77:setHeight(25);
    obj.rectangle77:setName("rectangle77");

    obj.FeiticoIniciativa = GUI.fromHandle(_obj_newObject("label"));
    obj.FeiticoIniciativa:setParent(obj.rectangle77);
    obj.FeiticoIniciativa:setName("FeiticoIniciativa");
    obj.FeiticoIniciativa:setAlign("client");
    obj.FeiticoIniciativa:setText("Iniciativa");
    obj.FeiticoIniciativa:setHorzTextAlign("center");

    obj.rectangle78 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle78:setParent(obj.layout78);
    obj.rectangle78:setTop(30);
    obj.rectangle78:setLeft(10);
    obj.rectangle78:setColor("#333333");
    obj.rectangle78:setWidth(100);
    obj.rectangle78:setHeight(25);
    obj.rectangle78:setName("rectangle78");

    obj.label116 = GUI.fromHandle(_obj_newObject("label"));
    obj.label116:setParent(obj.rectangle78);
    obj.label116:setField("INI_Total");
    obj.label116:setAlign("client");
    obj.label116:setHorzTextAlign("center");
    obj.label116:setVertTextAlign("center");
    obj.label116:setName("label116");

    obj.layout79 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout79:setParent(obj.linhaDefesasFeitico);
    obj.layout79:setAlign("left");
    obj.layout79:setMargins({left=5});
    obj.layout79:setWidth(120);
    obj.layout79:setHeight(70);
    obj.layout79:setName("layout79");

    obj.rectangle79 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle79:setParent(obj.layout79);
    obj.rectangle79:setTop(5);
    obj.rectangle79:setLeft(10);
    obj.rectangle79:setColor("DarkSlateBlue");
    obj.rectangle79:setWidth(100);
    obj.rectangle79:setHeight(25);
    obj.rectangle79:setName("rectangle79");

    obj.FeiticoAparar = GUI.fromHandle(_obj_newObject("label"));
    obj.FeiticoAparar:setParent(obj.rectangle79);
    obj.FeiticoAparar:setName("FeiticoAparar");
    obj.FeiticoAparar:setAlign("client");
    obj.FeiticoAparar:setText("Aparar");
    obj.FeiticoAparar:setHorzTextAlign("center");

    obj.rectangle80 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle80:setParent(obj.layout79);
    obj.rectangle80:setTop(30);
    obj.rectangle80:setLeft(10);
    obj.rectangle80:setColor("#333333");
    obj.rectangle80:setWidth(100);
    obj.rectangle80:setHeight(25);
    obj.rectangle80:setName("rectangle80");

    obj.label117 = GUI.fromHandle(_obj_newObject("label"));
    obj.label117:setParent(obj.rectangle80);
    obj.label117:setField("APA_Total");
    obj.label117:setAlign("client");
    obj.label117:setHorzTextAlign("center");
    obj.label117:setVertTextAlign("center");
    obj.label117:setName("label117");

    obj.layout80 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout80:setParent(obj.linhaDefesasFeitico);
    obj.layout80:setAlign("left");
    obj.layout80:setMargins({left=5});
    obj.layout80:setWidth(120);
    obj.layout80:setHeight(70);
    obj.layout80:setName("layout80");

    obj.rectangle81 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle81:setParent(obj.layout80);
    obj.rectangle81:setTop(5);
    obj.rectangle81:setLeft(10);
    obj.rectangle81:setColor("DarkSlateBlue");
    obj.rectangle81:setWidth(100);
    obj.rectangle81:setHeight(25);
    obj.rectangle81:setName("rectangle81");

    obj.FeiticoFortitude = GUI.fromHandle(_obj_newObject("label"));
    obj.FeiticoFortitude:setParent(obj.rectangle81);
    obj.FeiticoFortitude:setName("FeiticoFortitude");
    obj.FeiticoFortitude:setAlign("client");
    obj.FeiticoFortitude:setText("Fortitude");
    obj.FeiticoFortitude:setHorzTextAlign("center");

    obj.rectangle82 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle82:setParent(obj.layout80);
    obj.rectangle82:setTop(30);
    obj.rectangle82:setLeft(10);
    obj.rectangle82:setColor("#333333");
    obj.rectangle82:setWidth(100);
    obj.rectangle82:setHeight(25);
    obj.rectangle82:setName("rectangle82");

    obj.label118 = GUI.fromHandle(_obj_newObject("label"));
    obj.label118:setParent(obj.rectangle82);
    obj.label118:setField("FORT_Total");
    obj.label118:setAlign("client");
    obj.label118:setHorzTextAlign("center");
    obj.label118:setVertTextAlign("center");
    obj.label118:setName("label118");

    obj.layout81 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout81:setParent(obj.linhaDefesasFeitico);
    obj.layout81:setAlign("left");
    obj.layout81:setMargins({left=5});
    obj.layout81:setWidth(120);
    obj.layout81:setHeight(70);
    obj.layout81:setName("layout81");

    obj.rectangle83 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle83:setParent(obj.layout81);
    obj.rectangle83:setTop(5);
    obj.rectangle83:setLeft(10);
    obj.rectangle83:setColor("DarkSlateBlue");
    obj.rectangle83:setWidth(100);
    obj.rectangle83:setHeight(25);
    obj.rectangle83:setName("rectangle83");

    obj.FeiticoReflexo = GUI.fromHandle(_obj_newObject("label"));
    obj.FeiticoReflexo:setParent(obj.rectangle83);
    obj.FeiticoReflexo:setName("FeiticoReflexo");
    obj.FeiticoReflexo:setAlign("client");
    obj.FeiticoReflexo:setText("Reflexo");
    obj.FeiticoReflexo:setHorzTextAlign("center");

    obj.rectangle84 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle84:setParent(obj.layout81);
    obj.rectangle84:setTop(30);
    obj.rectangle84:setLeft(10);
    obj.rectangle84:setColor("#333333");
    obj.rectangle84:setWidth(100);
    obj.rectangle84:setHeight(25);
    obj.rectangle84:setName("rectangle84");

    obj.label119 = GUI.fromHandle(_obj_newObject("label"));
    obj.label119:setParent(obj.rectangle84);
    obj.label119:setField("REF_Total");
    obj.label119:setAlign("client");
    obj.label119:setHorzTextAlign("center");
    obj.label119:setVertTextAlign("center");
    obj.label119:setName("label119");

    obj.layout82 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout82:setParent(obj.linhaDefesasFeitico);
    obj.layout82:setAlign("left");
    obj.layout82:setMargins({left=5});
    obj.layout82:setWidth(120);
    obj.layout82:setHeight(70);
    obj.layout82:setName("layout82");

    obj.rectangle85 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle85:setParent(obj.layout82);
    obj.rectangle85:setTop(5);
    obj.rectangle85:setLeft(10);
    obj.rectangle85:setColor("DarkSlateBlue");
    obj.rectangle85:setWidth(100);
    obj.rectangle85:setHeight(25);
    obj.rectangle85:setName("rectangle85");

    obj.FeiticoResistencia = GUI.fromHandle(_obj_newObject("label"));
    obj.FeiticoResistencia:setParent(obj.rectangle85);
    obj.FeiticoResistencia:setName("FeiticoResistencia");
    obj.FeiticoResistencia:setAlign("client");
    obj.FeiticoResistencia:setText("Resistência");
    obj.FeiticoResistencia:setHorzTextAlign("center");

    obj.rectangle86 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle86:setParent(obj.layout82);
    obj.rectangle86:setTop(30);
    obj.rectangle86:setLeft(10);
    obj.rectangle86:setColor("#333333");
    obj.rectangle86:setWidth(100);
    obj.rectangle86:setHeight(25);
    obj.rectangle86:setName("rectangle86");

    obj.label120 = GUI.fromHandle(_obj_newObject("label"));
    obj.label120:setParent(obj.rectangle86);
    obj.label120:setField("RES_Total");
    obj.label120:setAlign("client");
    obj.label120:setHorzTextAlign("center");
    obj.label120:setVertTextAlign("center");
    obj.label120:setName("label120");

    obj.layout83 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout83:setParent(obj.linhaDefesasFeitico);
    obj.layout83:setAlign("left");
    obj.layout83:setMargins({left=5});
    obj.layout83:setWidth(120);
    obj.layout83:setHeight(70);
    obj.layout83:setName("layout83");

    obj.rectangle87 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle87:setParent(obj.layout83);
    obj.rectangle87:setTop(5);
    obj.rectangle87:setLeft(10);
    obj.rectangle87:setColor("DarkSlateBlue");
    obj.rectangle87:setWidth(100);
    obj.rectangle87:setHeight(25);
    obj.rectangle87:setName("rectangle87");

    obj.FeiticoVontade = GUI.fromHandle(_obj_newObject("label"));
    obj.FeiticoVontade:setParent(obj.rectangle87);
    obj.FeiticoVontade:setName("FeiticoVontade");
    obj.FeiticoVontade:setAlign("client");
    obj.FeiticoVontade:setText("Vontade");
    obj.FeiticoVontade:setHorzTextAlign("center");

    obj.rectangle88 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle88:setParent(obj.layout83);
    obj.rectangle88:setTop(30);
    obj.rectangle88:setLeft(10);
    obj.rectangle88:setColor("#333333");
    obj.rectangle88:setWidth(100);
    obj.rectangle88:setHeight(25);
    obj.rectangle88:setName("rectangle88");

    obj.label121 = GUI.fromHandle(_obj_newObject("label"));
    obj.label121:setParent(obj.rectangle88);
    obj.label121:setField("VON_Total");
    obj.label121:setAlign("client");
    obj.label121:setHorzTextAlign("center");
    obj.label121:setVertTextAlign("center");
    obj.label121:setName("label121");

    obj.layout84 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout84:setParent(obj.linhaDefesasFeitico);
    obj.layout84:setAlign("left");
    obj.layout84:setMargins({left=5});
    obj.layout84:setWidth(120);
    obj.layout84:setHeight(70);
    obj.layout84:setName("layout84");

    obj.rectangle89 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle89:setParent(obj.layout84);
    obj.rectangle89:setTop(5);
    obj.rectangle89:setLeft(10);
    obj.rectangle89:setColor("#5B0B0B");
    obj.rectangle89:setStrokeColor("#8B0000");
    obj.rectangle89:setStrokeSize(2);
    obj.rectangle89:setWidth(100);
    obj.rectangle89:setHeight(25);
    obj.rectangle89:setName("rectangle89");

    obj.label122 = GUI.fromHandle(_obj_newObject("label"));
    obj.label122:setParent(obj.rectangle89);
    obj.label122:setAlign("client");
    obj.label122:setText("Ferimentos");
    obj.label122:setHorzTextAlign("center");
    obj.label122:setName("label122");

    obj.rectangle90 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle90:setParent(obj.layout84);
    obj.rectangle90:setTop(30);
    obj.rectangle90:setLeft(10);
    obj.rectangle90:setColor("#333333");
    obj.rectangle90:setStrokeColor("#8B0000");
    obj.rectangle90:setStrokeSize(2);
    obj.rectangle90:setWidth(100);
    obj.rectangle90:setHeight(25);
    obj.rectangle90:setName("rectangle90");

    obj.edit167 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit167:setParent(obj.rectangle90);
    obj.edit167:setAlign("client");
    obj.edit167:setField("ferimentos");
    obj.edit167:setHorzTextAlign("center");
    obj.edit167:setVertTextAlign("center");
    obj.edit167:setType("number");
    obj.edit167:setMin(0);
    obj.edit167:setName("edit167");

    obj.botaoTesteDano = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.botaoTesteDano:setParent(obj.linhaDefesasFeitico);
    obj.botaoTesteDano:setName("botaoTesteDano");
    obj.botaoTesteDano:setAlign("left");
    obj.botaoTesteDano:setWidth(185);
    obj.botaoTesteDano:setHeight(45);
    obj.botaoTesteDano:setMargins({left=5, top=10});
    obj.botaoTesteDano:setColor("#333333");
    obj.botaoTesteDano:setStrokeColor("#555555");
    obj.botaoTesteDano:setStrokeSize(1);

    obj.label123 = GUI.fromHandle(_obj_newObject("label"));
    obj.label123:setParent(obj.botaoTesteDano);
    obj.label123:setAlign("client");
    obj.label123:setText("Teste de Resistência a Dano");
    obj.label123:setHorzTextAlign("center");
    obj.label123:setVertTextAlign("center");
    obj.label123:setWordWrap(true);
    obj.label123:setName("label123");

    obj.botaoTesteEfeito = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.botaoTesteEfeito:setParent(obj.linhaDefesasFeitico);
    obj.botaoTesteEfeito:setName("botaoTesteEfeito");
    obj.botaoTesteEfeito:setAlign("left");
    obj.botaoTesteEfeito:setWidth(140);
    obj.botaoTesteEfeito:setHeight(45);
    obj.botaoTesteEfeito:setMargins({left=5, top=10});
    obj.botaoTesteEfeito:setColor("#333333");
    obj.botaoTesteEfeito:setStrokeColor("#555555");
    obj.botaoTesteEfeito:setStrokeSize(1);

    obj.label124 = GUI.fromHandle(_obj_newObject("label"));
    obj.label124:setParent(obj.botaoTesteEfeito);
    obj.label124:setAlign("client");
    obj.label124:setText("Teste de Efeito");
    obj.label124:setHorzTextAlign("center");
    obj.label124:setVertTextAlign("center");
    obj.label124:setWordWrap(true);
    obj.label124:setName("label124");

    obj.aqui = GUI.fromHandle(_obj_newObject("layout"));
    obj.aqui:setParent(obj.scrollBox3);
    obj.aqui:setName("aqui");
    obj.aqui:setAlign("top");
    obj.aqui:setHeight(850);
    obj.aqui:setPadding({top=5, left=5});

    obj.layout85 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout85:setParent(obj.aqui);
    obj.layout85:setLeft(20);
    obj.layout85:setTop(15);
    obj.layout85:setWidth(600);
    obj.layout85:setHeight(35);
    obj.layout85:setName("layout85");

    obj.button6 = GUI.fromHandle(_obj_newObject("button"));
    obj.button6:setParent(obj.layout85);
    obj.button6:setAlign("left");
    obj.button6:setMargins({left=20});
    obj.button6:setHeight(25);
    obj.button6:setText("Novo Feitiço");
    obj.button6:setWidth(100);
    obj.button6:setName("button6");

    obj.button7 = GUI.fromHandle(_obj_newObject("button"));
    obj.button7:setParent(obj.layout85);
    obj.button7:setAlign("left");
    obj.button7:setHeight(25);
    obj.button7:setText("Ordenar");
    obj.button7:setWidth(100);
    obj.button7:setMargins({left=20});
    obj.button7:setName("button7");

    obj.button8 = GUI.fromHandle(_obj_newObject("button"));
    obj.button8:setParent(obj.layout85);
    obj.button8:setAlign("left");
    obj.button8:setText("Atualizar Feitiços");
    obj.button8:setWidth(120);
    obj.button8:setMargins({left=20});
    obj.button8:setName("button8");

    obj.painelFeiticos = GUI.fromHandle(_obj_newObject("layout"));
    obj.painelFeiticos:setParent(obj.aqui);
    obj.painelFeiticos:setName("painelFeiticos");
    obj.painelFeiticos:setLeft(20);
    obj.painelFeiticos:setTop(60);
    obj.painelFeiticos:setHeight(700);
    obj.painelFeiticos:setWidth(1200);

    obj.rectangle91 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle91:setParent(obj.painelFeiticos);
    obj.rectangle91:setColor("#444444");
    obj.rectangle91:setWidth(200);
    obj.rectangle91:setAlign("left");
    obj.rectangle91:setStrokeColor("#333333");
    obj.rectangle91:setStrokeSize(2);
    obj.rectangle91:setName("rectangle91");

    obj.rclMagias = GUI.fromHandle(_obj_newObject("recordList"));
    obj.rclMagias:setParent(obj.rectangle91);
    obj.rclMagias:setName("rclMagias");
    obj.rclMagias:setField("magias");
    obj.rclMagias:setItemHeight(45);
    obj.rclMagias:setTemplateForm("feiticos");
    obj.rclMagias:setAlign("left");
    obj.rclMagias:setWidth(200);
    obj.rclMagias:setVisible(true);
    obj.rclMagias:setAutoHeight(false);
    obj.rclMagias:setSelectable(true);

    obj.boxDetalhesDoItem = GUI.fromHandle(_obj_newObject("dataScopeBox"));
    obj.boxDetalhesDoItem:setParent(obj.painelFeiticos);
    obj.boxDetalhesDoItem:setName("boxDetalhesDoItem");
    obj.boxDetalhesDoItem:setVisible(false);
    obj.boxDetalhesDoItem:setAlign("left");
    obj.boxDetalhesDoItem:setWidth(1000);
    obj.boxDetalhesDoItem:setMargins({left=4, right=4});

    obj.rectangle = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle:setParent(obj.boxDetalhesDoItem);
    obj.rectangle:setName("rectangle");
    obj.rectangle:setColor("darkGrey");
    obj.rectangle:setOpacity(0.35);
    obj.rectangle:setWidth(1020);
    obj.rectangle:setHeight(210);

    obj.cabecalhoFeitico = GUI.fromHandle(_obj_newObject("layout"));
    obj.cabecalhoFeitico:setParent(obj.boxDetalhesDoItem);
    obj.cabecalhoFeitico:setName("cabecalhoFeitico");
    obj.cabecalhoFeitico:setAlign("top");
    obj.cabecalhoFeitico:setHeight(210);

    obj.layout86 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout86:setParent(obj.cabecalhoFeitico);
    obj.layout86:setAlign("left");
    obj.layout86:setMargins({left=10});
    obj.layout86:setWidth(180);
    obj.layout86:setName("layout86");

    obj.rectangle92 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle92:setParent(obj.layout86);
    obj.rectangle92:setAlign("top");
    obj.rectangle92:setColor("DarkSlateBlue");
    obj.rectangle92:setMargins({left=60,right=60,top=5});
    obj.rectangle92:setHeight(20);
    obj.rectangle92:setName("rectangle92");

    obj.label125 = GUI.fromHandle(_obj_newObject("label"));
    obj.label125:setParent(obj.rectangle92);
    obj.label125:setAlign("client");
    obj.label125:setText("Nome");
    obj.label125:setHorzTextAlign("center");
    obj.label125:setName("label125");

    obj.nome = GUI.fromHandle(_obj_newObject("edit"));
    obj.nome:setParent(obj.layout86);
    obj.nome:setName("nome");
    lfm_setPropAsString(obj.nome, "fontStyle", "bold italic");
    obj.nome:setFontSize(15);
    obj.nome:setHorzTextAlign("center");
    obj.nome:setHeight(27);
    obj.nome:setAlign("top");
    obj.nome:setField("nome");
    obj.nome:setHitTest(true);

    obj.rectangle93 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle93:setParent(obj.layout86);
    obj.rectangle93:setAlign("top");
    obj.rectangle93:setColor("DarkSlateBlue");
    obj.rectangle93:setMargins({left=60,right=60,top=5});
    obj.rectangle93:setHeight(20);
    obj.rectangle93:setName("rectangle93");

    obj.label126 = GUI.fromHandle(_obj_newObject("label"));
    obj.label126:setParent(obj.rectangle93);
    obj.label126:setAlign("client");
    obj.label126:setText("Escola");
    obj.label126:setHorzTextAlign("center");
    obj.label126:setName("label126");

    obj.escola = GUI.fromHandle(_obj_newObject("edit"));
    obj.escola:setParent(obj.layout86);
    obj.escola:setName("escola");
    obj.escola:setHorzTextAlign("center");
    obj.escola:setHeight(27);
    lfm_setPropAsString(obj.escola, "fontStyle", "bold italic");
    obj.escola:setAlign("top");
    obj.escola:setReadOnly(true);
    obj.escola:setField("escola");

    obj.rectangle94 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle94:setParent(obj.layout86);
    obj.rectangle94:setAlign("top");
    obj.rectangle94:setColor("DarkSlateBlue");
    obj.rectangle94:setMargins({left=60,right=60,top=5});
    obj.rectangle94:setHeight(20);
    obj.rectangle94:setName("rectangle94");

    obj.label127 = GUI.fromHandle(_obj_newObject("label"));
    obj.label127:setParent(obj.rectangle94);
    obj.label127:setAlign("client");
    obj.label127:setText("Ação");
    obj.label127:setHorzTextAlign("center");
    obj.label127:setName("label127");

    obj.tipo = GUI.fromHandle(_obj_newObject("edit"));
    obj.tipo:setParent(obj.layout86);
    obj.tipo:setName("tipo");
    obj.tipo:setHorzTextAlign("center");
    obj.tipo:setHeight(27);
    lfm_setPropAsString(obj.tipo, "fontStyle", "bold italic");
    obj.tipo:setAlign("top");
    obj.tipo:setReadOnly(true);
    obj.tipo:setField("tipo");

    obj.layout87 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout87:setParent(obj.cabecalhoFeitico);
    obj.layout87:setAlign("left");
    obj.layout87:setWidth(530);
    obj.layout87:setName("layout87");

    obj.layout88 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout88:setParent(obj.layout87);
    obj.layout88:setAlign("top");
    obj.layout88:setHeight(55);
    obj.layout88:setName("layout88");

    obj.layout89 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout89:setParent(obj.layout88);
    obj.layout89:setAlign("left");
    obj.layout89:setMargins({left=10});
    obj.layout89:setWidth(160);
    obj.layout89:setName("layout89");

    obj.rectangle95 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle95:setParent(obj.layout89);
    obj.rectangle95:setTop(7);
    obj.rectangle95:setLeft(27);
    obj.rectangle95:setColor("DarkSlateBlue");
    obj.rectangle95:setWidth(80);
    obj.rectangle95:setHeight(20);
    obj.rectangle95:setName("rectangle95");

    obj.label128 = GUI.fromHandle(_obj_newObject("label"));
    obj.label128:setParent(obj.rectangle95);
    obj.label128:setAlign("left");
    obj.label128:setWidth(50);
    obj.label128:setMargins({left=4});
    obj.label128:setText("Grad");
    obj.label128:setHorzTextAlign("center");
    obj.label128:setFontColor("white");
    obj.label128:setName("label128");

    obj.GradGradBadge = GUI.fromHandle(_obj_newObject("edit"));
    obj.GradGradBadge:setParent(obj.rectangle95);
    obj.GradGradBadge:setName("GradGradBadge");
    obj.GradGradBadge:setAlign("right");
    obj.GradGradBadge:setWidth(25);
    obj.GradGradBadge:setMargins({right=4,top=1,bottom=1});
    obj.GradGradBadge:setText("0");
    obj.GradGradBadge:setHorzTextAlign("center");
    obj.GradGradBadge:setTransparent(true);
    obj.GradGradBadge:setFontSize(13);
    obj.GradGradBadge:setFontColor("green");
    lfm_setPropAsString(obj.GradGradBadge, "fontStyle", "bold");
    obj.GradGradBadge:setReadOnly(true);

    obj.layout90 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout90:setParent(obj.layout89);
    obj.layout90:setTop(27);
    obj.layout90:setWidth(160);
    obj.layout90:setHeight(25);
    obj.layout90:setName("layout90");

    obj.edit168 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit168:setParent(obj.layout90);
    obj.edit168:setTop(0);
    obj.edit168:setWidth(160);
    obj.edit168:setHeight(25);
    obj.edit168:setField("Grad_name");
    obj.edit168:setHorzTextAlign("center");
    obj.edit168:setName("edit168");

    obj.edit169 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit169:setParent(obj.layout90);
    obj.edit169:setTop(0);
    obj.edit169:setWidth(160);
    obj.edit169:setHeight(25);
    obj.edit169:setField("Grad_array");
    obj.edit169:setHorzTextAlign("center");
    obj.edit169:setName("edit169");

    obj.edit170 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit170:setParent(obj.layout90);
    obj.edit170:setTop(0);
    obj.edit170:setWidth(160);
    obj.edit170:setHeight(25);
    obj.edit170:setField("Grad_grad");
    obj.edit170:setHorzTextAlign("center");
    obj.edit170:setName("edit170");

    obj.dataLink4 = GUI.fromHandle(_obj_newObject("dataLink"));
    obj.dataLink4:setParent(obj.layout90);
    obj.dataLink4:setField("Grad_grad");
    obj.dataLink4:setName("dataLink4");

    obj.Grad = GUI.fromHandle(_obj_newObject("edit"));
    obj.Grad:setParent(obj.layout90);
    obj.Grad:setName("Grad");
    obj.Grad:setTop(0);
    obj.Grad:setWidth(160);
    obj.Grad:setHeight(25);
    obj.Grad:setField("Grad");
    obj.Grad:setHorzTextAlign("center");
    obj.Grad:setHitTest(true);
    obj.Grad:setHint("");

    obj.button9 = GUI.fromHandle(_obj_newObject("button"));
    obj.button9:setParent(obj.layout90);
    obj.button9:setText("-");
    obj.button9:setAlign("left");
    obj.button9:setWidth(20);
    obj.button9:setName("button9");

    obj.button10 = GUI.fromHandle(_obj_newObject("button"));
    obj.button10:setParent(obj.layout90);
    obj.button10:setText("+");
    obj.button10:setAlign("right");
    obj.button10:setWidth(20);
    obj.button10:setName("button10");

    obj.layout91 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout91:setParent(obj.layout88);
    obj.layout91:setAlign("left");
    obj.layout91:setMargins({left=10});
    obj.layout91:setWidth(160);
    obj.layout91:setName("layout91");

    obj.rectangle96 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle96:setParent(obj.layout91);
    obj.rectangle96:setTop(7);
    obj.rectangle96:setLeft(27);
    obj.rectangle96:setColor("DarkSlateBlue");
    obj.rectangle96:setWidth(80);
    obj.rectangle96:setHeight(20);
    obj.rectangle96:setName("rectangle96");

    obj.label129 = GUI.fromHandle(_obj_newObject("label"));
    obj.label129:setParent(obj.rectangle96);
    obj.label129:setAlign("left");
    obj.label129:setWidth(50);
    obj.label129:setMargins({left=4});
    obj.label129:setText("CD");
    obj.label129:setHorzTextAlign("center");
    obj.label129:setFontColor("white");
    obj.label129:setName("label129");

    obj.CDGradBadge = GUI.fromHandle(_obj_newObject("edit"));
    obj.CDGradBadge:setParent(obj.rectangle96);
    obj.CDGradBadge:setName("CDGradBadge");
    obj.CDGradBadge:setAlign("right");
    obj.CDGradBadge:setWidth(25);
    obj.CDGradBadge:setMargins({right=4,top=1,bottom=1});
    obj.CDGradBadge:setText("0");
    obj.CDGradBadge:setHorzTextAlign("center");
    obj.CDGradBadge:setTransparent(true);
    obj.CDGradBadge:setFontSize(13);
    obj.CDGradBadge:setFontColor("green");
    lfm_setPropAsString(obj.CDGradBadge, "fontStyle", "bold");
    obj.CDGradBadge:setReadOnly(true);

    obj.layout92 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout92:setParent(obj.layout91);
    obj.layout92:setTop(27);
    obj.layout92:setWidth(160);
    obj.layout92:setHeight(25);
    obj.layout92:setName("layout92");

    obj.edit171 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit171:setParent(obj.layout92);
    obj.edit171:setTop(0);
    obj.edit171:setWidth(160);
    obj.edit171:setHeight(25);
    obj.edit171:setField("CD_name");
    obj.edit171:setHorzTextAlign("center");
    obj.edit171:setName("edit171");

    obj.edit172 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit172:setParent(obj.layout92);
    obj.edit172:setTop(0);
    obj.edit172:setWidth(160);
    obj.edit172:setHeight(25);
    obj.edit172:setField("CD_array");
    obj.edit172:setHorzTextAlign("center");
    obj.edit172:setName("edit172");

    obj.edit173 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit173:setParent(obj.layout92);
    obj.edit173:setTop(0);
    obj.edit173:setWidth(160);
    obj.edit173:setHeight(25);
    obj.edit173:setField("CD_grad");
    obj.edit173:setHorzTextAlign("center");
    obj.edit173:setName("edit173");

    obj.dataLink5 = GUI.fromHandle(_obj_newObject("dataLink"));
    obj.dataLink5:setParent(obj.layout92);
    obj.dataLink5:setField("CD_grad");
    obj.dataLink5:setName("dataLink5");

    obj.CD = GUI.fromHandle(_obj_newObject("edit"));
    obj.CD:setParent(obj.layout92);
    obj.CD:setName("CD");
    obj.CD:setTop(0);
    obj.CD:setWidth(160);
    obj.CD:setHeight(25);
    obj.CD:setField("CD");
    obj.CD:setHorzTextAlign("center");
    obj.CD:setHitTest(true);
    obj.CD:setHint("");

    obj.button11 = GUI.fromHandle(_obj_newObject("button"));
    obj.button11:setParent(obj.layout92);
    obj.button11:setText("-");
    obj.button11:setAlign("left");
    obj.button11:setWidth(20);
    obj.button11:setName("button11");

    obj.button12 = GUI.fromHandle(_obj_newObject("button"));
    obj.button12:setParent(obj.layout92);
    obj.button12:setText("+");
    obj.button12:setAlign("right");
    obj.button12:setWidth(20);
    obj.button12:setName("button12");

    obj.layout93 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout93:setParent(obj.layout88);
    obj.layout93:setAlign("left");
    obj.layout93:setMargins({left=10});
    obj.layout93:setWidth(160);
    obj.layout93:setName("layout93");

    obj.rectangle97 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle97:setParent(obj.layout93);
    obj.rectangle97:setTop(7);
    obj.rectangle97:setLeft(27);
    obj.rectangle97:setColor("DarkSlateBlue");
    obj.rectangle97:setWidth(80);
    obj.rectangle97:setHeight(20);
    obj.rectangle97:setName("rectangle97");

    obj.label130 = GUI.fromHandle(_obj_newObject("label"));
    obj.label130:setParent(obj.rectangle97);
    obj.label130:setAlign("client");
    obj.label130:setText("Efeito");
    obj.label130:setHorzTextAlign("center");
    obj.label130:setFontColor("white");
    obj.label130:setName("label130");

    obj.edit174 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit174:setParent(obj.layout93);
    obj.edit174:setTop(27);
    obj.edit174:setWidth(160);
    obj.edit174:setHeight(25);
    obj.edit174:setField("Efeito");
    obj.edit174:setHorzTextAlign("center");
    obj.edit174:setName("edit174");

    obj.layout94 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout94:setParent(obj.layout87);
    obj.layout94:setAlign("top");
    obj.layout94:setHeight(55);
    obj.layout94:setName("layout94");

    obj.layout95 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout95:setParent(obj.layout94);
    obj.layout95:setAlign("left");
    obj.layout95:setMargins({left=10});
    obj.layout95:setWidth(160);
    obj.layout95:setName("layout95");

    obj.rectangle98 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle98:setParent(obj.layout95);
    obj.rectangle98:setTop(7);
    obj.rectangle98:setLeft(27);
    obj.rectangle98:setColor("DarkSlateBlue");
    obj.rectangle98:setWidth(80);
    obj.rectangle98:setHeight(20);
    obj.rectangle98:setName("rectangle98");

    obj.label131 = GUI.fromHandle(_obj_newObject("label"));
    obj.label131:setParent(obj.rectangle98);
    obj.label131:setAlign("left");
    obj.label131:setWidth(50);
    obj.label131:setMargins({left=4});
    obj.label131:setText("Poder");
    obj.label131:setHorzTextAlign("center");
    obj.label131:setFontColor("white");
    obj.label131:setName("label131");

    obj.PoderGradBadge = GUI.fromHandle(_obj_newObject("edit"));
    obj.PoderGradBadge:setParent(obj.rectangle98);
    obj.PoderGradBadge:setName("PoderGradBadge");
    obj.PoderGradBadge:setAlign("right");
    obj.PoderGradBadge:setWidth(25);
    obj.PoderGradBadge:setMargins({right=4,top=1,bottom=1});
    obj.PoderGradBadge:setText("0");
    obj.PoderGradBadge:setHorzTextAlign("center");
    obj.PoderGradBadge:setTransparent(true);
    obj.PoderGradBadge:setFontSize(13);
    obj.PoderGradBadge:setFontColor("green");
    lfm_setPropAsString(obj.PoderGradBadge, "fontStyle", "bold");
    obj.PoderGradBadge:setReadOnly(true);

    obj.layout96 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout96:setParent(obj.layout95);
    obj.layout96:setTop(27);
    obj.layout96:setWidth(160);
    obj.layout96:setHeight(25);
    obj.layout96:setName("layout96");

    obj.edit175 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit175:setParent(obj.layout96);
    obj.edit175:setTop(0);
    obj.edit175:setWidth(160);
    obj.edit175:setHeight(25);
    obj.edit175:setField("Poder_name");
    obj.edit175:setHorzTextAlign("center");
    obj.edit175:setName("edit175");

    obj.edit176 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit176:setParent(obj.layout96);
    obj.edit176:setTop(0);
    obj.edit176:setWidth(160);
    obj.edit176:setHeight(25);
    obj.edit176:setField("Poder_array");
    obj.edit176:setHorzTextAlign("center");
    obj.edit176:setName("edit176");

    obj.edit177 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit177:setParent(obj.layout96);
    obj.edit177:setTop(0);
    obj.edit177:setWidth(160);
    obj.edit177:setHeight(25);
    obj.edit177:setField("Poder_grad");
    obj.edit177:setHorzTextAlign("center");
    obj.edit177:setName("edit177");

    obj.dataLink6 = GUI.fromHandle(_obj_newObject("dataLink"));
    obj.dataLink6:setParent(obj.layout96);
    obj.dataLink6:setField("Poder_grad");
    obj.dataLink6:setName("dataLink6");

    obj.Poder = GUI.fromHandle(_obj_newObject("edit"));
    obj.Poder:setParent(obj.layout96);
    obj.Poder:setName("Poder");
    obj.Poder:setTop(0);
    obj.Poder:setWidth(160);
    obj.Poder:setHeight(25);
    obj.Poder:setField("Poder");
    obj.Poder:setHorzTextAlign("center");
    obj.Poder:setHitTest(true);
    obj.Poder:setHint("");

    obj.button13 = GUI.fromHandle(_obj_newObject("button"));
    obj.button13:setParent(obj.layout96);
    obj.button13:setText("-");
    obj.button13:setAlign("left");
    obj.button13:setWidth(20);
    obj.button13:setName("button13");

    obj.button14 = GUI.fromHandle(_obj_newObject("button"));
    obj.button14:setParent(obj.layout96);
    obj.button14:setText("+");
    obj.button14:setAlign("right");
    obj.button14:setWidth(20);
    obj.button14:setName("button14");

    obj.layout97 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout97:setParent(obj.layout94);
    obj.layout97:setAlign("left");
    obj.layout97:setMargins({left=10});
    obj.layout97:setWidth(160);
    obj.layout97:setName("layout97");

    obj.rectangle99 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle99:setParent(obj.layout97);
    obj.rectangle99:setTop(7);
    obj.rectangle99:setLeft(27);
    obj.rectangle99:setColor("DarkSlateBlue");
    obj.rectangle99:setWidth(80);
    obj.rectangle99:setHeight(20);
    obj.rectangle99:setName("rectangle99");

    obj.label132 = GUI.fromHandle(_obj_newObject("label"));
    obj.label132:setParent(obj.rectangle99);
    obj.label132:setAlign("left");
    obj.label132:setWidth(50);
    obj.label132:setMargins({left=4});
    obj.label132:setText("Dano");
    obj.label132:setHorzTextAlign("center");
    obj.label132:setFontColor("white");
    obj.label132:setName("label132");

    obj.DanoGradBadge = GUI.fromHandle(_obj_newObject("edit"));
    obj.DanoGradBadge:setParent(obj.rectangle99);
    obj.DanoGradBadge:setName("DanoGradBadge");
    obj.DanoGradBadge:setAlign("right");
    obj.DanoGradBadge:setWidth(25);
    obj.DanoGradBadge:setMargins({right=4,top=1,bottom=1});
    obj.DanoGradBadge:setText("0");
    obj.DanoGradBadge:setHorzTextAlign("center");
    obj.DanoGradBadge:setTransparent(true);
    obj.DanoGradBadge:setFontSize(13);
    obj.DanoGradBadge:setFontColor("green");
    lfm_setPropAsString(obj.DanoGradBadge, "fontStyle", "bold");
    obj.DanoGradBadge:setReadOnly(true);

    obj.layout98 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout98:setParent(obj.layout97);
    obj.layout98:setTop(27);
    obj.layout98:setWidth(160);
    obj.layout98:setHeight(25);
    obj.layout98:setName("layout98");

    obj.edit178 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit178:setParent(obj.layout98);
    obj.edit178:setTop(0);
    obj.edit178:setWidth(160);
    obj.edit178:setHeight(25);
    obj.edit178:setField("Dano_name");
    obj.edit178:setHorzTextAlign("center");
    obj.edit178:setName("edit178");

    obj.edit179 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit179:setParent(obj.layout98);
    obj.edit179:setTop(0);
    obj.edit179:setWidth(160);
    obj.edit179:setHeight(25);
    obj.edit179:setField("Dano_array");
    obj.edit179:setHorzTextAlign("center");
    obj.edit179:setName("edit179");

    obj.edit180 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit180:setParent(obj.layout98);
    obj.edit180:setTop(0);
    obj.edit180:setWidth(160);
    obj.edit180:setHeight(25);
    obj.edit180:setField("Dano_grad");
    obj.edit180:setHorzTextAlign("center");
    obj.edit180:setName("edit180");

    obj.dataLink7 = GUI.fromHandle(_obj_newObject("dataLink"));
    obj.dataLink7:setParent(obj.layout98);
    obj.dataLink7:setField("Dano_grad");
    obj.dataLink7:setName("dataLink7");

    obj.Dano = GUI.fromHandle(_obj_newObject("edit"));
    obj.Dano:setParent(obj.layout98);
    obj.Dano:setName("Dano");
    obj.Dano:setTop(0);
    obj.Dano:setWidth(160);
    obj.Dano:setHeight(25);
    obj.Dano:setField("Dano");
    obj.Dano:setHorzTextAlign("center");
    obj.Dano:setHitTest(true);
    obj.Dano:setHint("");

    obj.button15 = GUI.fromHandle(_obj_newObject("button"));
    obj.button15:setParent(obj.layout98);
    obj.button15:setText("-");
    obj.button15:setAlign("left");
    obj.button15:setWidth(20);
    obj.button15:setName("button15");

    obj.button16 = GUI.fromHandle(_obj_newObject("button"));
    obj.button16:setParent(obj.layout98);
    obj.button16:setText("+");
    obj.button16:setAlign("right");
    obj.button16:setWidth(20);
    obj.button16:setName("button16");

    obj.layout99 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout99:setParent(obj.layout94);
    obj.layout99:setAlign("left");
    obj.layout99:setMargins({left=10});
    obj.layout99:setWidth(160);
    obj.layout99:setName("layout99");

    obj.rectangle100 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle100:setParent(obj.layout99);
    obj.rectangle100:setTop(7);
    obj.rectangle100:setLeft(27);
    obj.rectangle100:setColor("DarkSlateBlue");
    obj.rectangle100:setWidth(80);
    obj.rectangle100:setHeight(20);
    obj.rectangle100:setName("rectangle100");

    obj.label133 = GUI.fromHandle(_obj_newObject("label"));
    obj.label133:setParent(obj.rectangle100);
    obj.label133:setAlign("client");
    obj.label133:setText("Bônus");
    obj.label133:setHorzTextAlign("center");
    obj.label133:setFontColor("white");
    obj.label133:setName("label133");

    obj.edit181 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit181:setParent(obj.layout99);
    obj.edit181:setTop(27);
    obj.edit181:setWidth(160);
    obj.edit181:setHeight(25);
    obj.edit181:setField("Bonus");
    obj.edit181:setHorzTextAlign("center");
    obj.edit181:setName("edit181");

    obj.layout100 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout100:setParent(obj.layout87);
    obj.layout100:setAlign("top");
    obj.layout100:setHeight(55);
    obj.layout100:setName("layout100");

    obj.layout101 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout101:setParent(obj.layout100);
    obj.layout101:setAlign("left");
    obj.layout101:setMargins({left=10});
    obj.layout101:setWidth(160);
    obj.layout101:setName("layout101");

    obj.rectangle101 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle101:setParent(obj.layout101);
    obj.rectangle101:setTop(7);
    obj.rectangle101:setLeft(27);
    obj.rectangle101:setColor("DarkSlateBlue");
    obj.rectangle101:setWidth(80);
    obj.rectangle101:setHeight(20);
    obj.rectangle101:setName("rectangle101");

    obj.label134 = GUI.fromHandle(_obj_newObject("label"));
    obj.label134:setParent(obj.rectangle101);
    obj.label134:setAlign("left");
    obj.label134:setWidth(50);
    obj.label134:setMargins({left=4});
    obj.label134:setText("Range");
    obj.label134:setHorzTextAlign("center");
    obj.label134:setFontColor("white");
    obj.label134:setName("label134");

    obj.RangeGradBadge = GUI.fromHandle(_obj_newObject("edit"));
    obj.RangeGradBadge:setParent(obj.rectangle101);
    obj.RangeGradBadge:setName("RangeGradBadge");
    obj.RangeGradBadge:setAlign("right");
    obj.RangeGradBadge:setWidth(25);
    obj.RangeGradBadge:setMargins({right=4,top=1,bottom=1});
    obj.RangeGradBadge:setText("0");
    obj.RangeGradBadge:setHorzTextAlign("center");
    obj.RangeGradBadge:setTransparent(true);
    obj.RangeGradBadge:setFontSize(13);
    obj.RangeGradBadge:setFontColor("green");
    lfm_setPropAsString(obj.RangeGradBadge, "fontStyle", "bold");
    obj.RangeGradBadge:setReadOnly(true);

    obj.layout102 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout102:setParent(obj.layout101);
    obj.layout102:setTop(27);
    obj.layout102:setWidth(160);
    obj.layout102:setHeight(25);
    obj.layout102:setName("layout102");

    obj.edit182 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit182:setParent(obj.layout102);
    obj.edit182:setTop(0);
    obj.edit182:setWidth(160);
    obj.edit182:setHeight(25);
    obj.edit182:setField("Range_name");
    obj.edit182:setHorzTextAlign("center");
    obj.edit182:setName("edit182");

    obj.edit183 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit183:setParent(obj.layout102);
    obj.edit183:setTop(0);
    obj.edit183:setWidth(160);
    obj.edit183:setHeight(25);
    obj.edit183:setField("Range_array");
    obj.edit183:setHorzTextAlign("center");
    obj.edit183:setName("edit183");

    obj.edit184 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit184:setParent(obj.layout102);
    obj.edit184:setTop(0);
    obj.edit184:setWidth(160);
    obj.edit184:setHeight(25);
    obj.edit184:setField("Range_grad");
    obj.edit184:setHorzTextAlign("center");
    obj.edit184:setName("edit184");

    obj.dataLink8 = GUI.fromHandle(_obj_newObject("dataLink"));
    obj.dataLink8:setParent(obj.layout102);
    obj.dataLink8:setField("Range_grad");
    obj.dataLink8:setName("dataLink8");

    obj.Range = GUI.fromHandle(_obj_newObject("edit"));
    obj.Range:setParent(obj.layout102);
    obj.Range:setName("Range");
    obj.Range:setTop(0);
    obj.Range:setWidth(160);
    obj.Range:setHeight(25);
    obj.Range:setField("Range");
    obj.Range:setHorzTextAlign("center");
    obj.Range:setHitTest(true);
    obj.Range:setHint("");

    obj.button17 = GUI.fromHandle(_obj_newObject("button"));
    obj.button17:setParent(obj.layout102);
    obj.button17:setText("-");
    obj.button17:setAlign("left");
    obj.button17:setWidth(20);
    obj.button17:setName("button17");

    obj.button18 = GUI.fromHandle(_obj_newObject("button"));
    obj.button18:setParent(obj.layout102);
    obj.button18:setText("+");
    obj.button18:setAlign("right");
    obj.button18:setWidth(20);
    obj.button18:setName("button18");

    obj.layout103 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout103:setParent(obj.layout100);
    obj.layout103:setAlign("left");
    obj.layout103:setMargins({left=10});
    obj.layout103:setWidth(160);
    obj.layout103:setName("layout103");

    obj.rectangle102 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle102:setParent(obj.layout103);
    obj.rectangle102:setTop(7);
    obj.rectangle102:setLeft(27);
    obj.rectangle102:setColor("DarkSlateBlue");
    obj.rectangle102:setWidth(80);
    obj.rectangle102:setHeight(20);
    obj.rectangle102:setName("rectangle102");

    obj.label135 = GUI.fromHandle(_obj_newObject("label"));
    obj.label135:setParent(obj.rectangle102);
    obj.label135:setAlign("left");
    obj.label135:setWidth(50);
    obj.label135:setMargins({left=4});
    obj.label135:setText("Area");
    obj.label135:setHorzTextAlign("center");
    obj.label135:setFontColor("white");
    obj.label135:setName("label135");

    obj.AreaGradBadge = GUI.fromHandle(_obj_newObject("edit"));
    obj.AreaGradBadge:setParent(obj.rectangle102);
    obj.AreaGradBadge:setName("AreaGradBadge");
    obj.AreaGradBadge:setAlign("right");
    obj.AreaGradBadge:setWidth(25);
    obj.AreaGradBadge:setMargins({right=4,top=1,bottom=1});
    obj.AreaGradBadge:setText("0");
    obj.AreaGradBadge:setHorzTextAlign("center");
    obj.AreaGradBadge:setTransparent(true);
    obj.AreaGradBadge:setFontSize(13);
    obj.AreaGradBadge:setFontColor("green");
    lfm_setPropAsString(obj.AreaGradBadge, "fontStyle", "bold");
    obj.AreaGradBadge:setReadOnly(true);

    obj.layout104 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout104:setParent(obj.layout103);
    obj.layout104:setTop(27);
    obj.layout104:setWidth(160);
    obj.layout104:setHeight(25);
    obj.layout104:setName("layout104");

    obj.edit185 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit185:setParent(obj.layout104);
    obj.edit185:setTop(0);
    obj.edit185:setWidth(160);
    obj.edit185:setHeight(25);
    obj.edit185:setField("Area_name");
    obj.edit185:setHorzTextAlign("center");
    obj.edit185:setName("edit185");

    obj.edit186 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit186:setParent(obj.layout104);
    obj.edit186:setTop(0);
    obj.edit186:setWidth(160);
    obj.edit186:setHeight(25);
    obj.edit186:setField("Area_array");
    obj.edit186:setHorzTextAlign("center");
    obj.edit186:setName("edit186");

    obj.edit187 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit187:setParent(obj.layout104);
    obj.edit187:setTop(0);
    obj.edit187:setWidth(160);
    obj.edit187:setHeight(25);
    obj.edit187:setField("Area_grad");
    obj.edit187:setHorzTextAlign("center");
    obj.edit187:setName("edit187");

    obj.dataLink9 = GUI.fromHandle(_obj_newObject("dataLink"));
    obj.dataLink9:setParent(obj.layout104);
    obj.dataLink9:setField("Area_grad");
    obj.dataLink9:setName("dataLink9");

    obj.Area = GUI.fromHandle(_obj_newObject("edit"));
    obj.Area:setParent(obj.layout104);
    obj.Area:setName("Area");
    obj.Area:setTop(0);
    obj.Area:setWidth(160);
    obj.Area:setHeight(25);
    obj.Area:setField("Area");
    obj.Area:setHorzTextAlign("center");
    obj.Area:setHitTest(true);
    obj.Area:setHint("");

    obj.button19 = GUI.fromHandle(_obj_newObject("button"));
    obj.button19:setParent(obj.layout104);
    obj.button19:setText("-");
    obj.button19:setAlign("left");
    obj.button19:setWidth(20);
    obj.button19:setName("button19");

    obj.button20 = GUI.fromHandle(_obj_newObject("button"));
    obj.button20:setParent(obj.layout104);
    obj.button20:setText("+");
    obj.button20:setAlign("right");
    obj.button20:setWidth(20);
    obj.button20:setName("button20");

    obj.layout105 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout105:setParent(obj.layout100);
    obj.layout105:setAlign("left");
    obj.layout105:setMargins({left=10});
    obj.layout105:setWidth(160);
    obj.layout105:setName("layout105");

    obj.rectangle103 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle103:setParent(obj.layout105);
    obj.rectangle103:setTop(7);
    obj.rectangle103:setLeft(27);
    obj.rectangle103:setColor("DarkSlateBlue");
    obj.rectangle103:setWidth(80);
    obj.rectangle103:setHeight(20);
    obj.rectangle103:setName("rectangle103");

    obj.label136 = GUI.fromHandle(_obj_newObject("label"));
    obj.label136:setParent(obj.rectangle103);
    obj.label136:setAlign("left");
    obj.label136:setWidth(50);
    obj.label136:setMargins({left=4});
    obj.label136:setText("Duração");
    obj.label136:setHorzTextAlign("center");
    obj.label136:setFontColor("white");
    obj.label136:setName("label136");

    obj.DuracaoGradBadge = GUI.fromHandle(_obj_newObject("edit"));
    obj.DuracaoGradBadge:setParent(obj.rectangle103);
    obj.DuracaoGradBadge:setName("DuracaoGradBadge");
    obj.DuracaoGradBadge:setAlign("right");
    obj.DuracaoGradBadge:setWidth(25);
    obj.DuracaoGradBadge:setMargins({right=4,top=1,bottom=1});
    obj.DuracaoGradBadge:setText("0");
    obj.DuracaoGradBadge:setHorzTextAlign("center");
    obj.DuracaoGradBadge:setTransparent(true);
    obj.DuracaoGradBadge:setFontSize(13);
    obj.DuracaoGradBadge:setFontColor("green");
    lfm_setPropAsString(obj.DuracaoGradBadge, "fontStyle", "bold");
    obj.DuracaoGradBadge:setReadOnly(true);

    obj.layout106 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout106:setParent(obj.layout105);
    obj.layout106:setTop(27);
    obj.layout106:setWidth(160);
    obj.layout106:setHeight(25);
    obj.layout106:setName("layout106");

    obj.edit188 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit188:setParent(obj.layout106);
    obj.edit188:setTop(0);
    obj.edit188:setWidth(160);
    obj.edit188:setHeight(25);
    obj.edit188:setField("Duracao_name");
    obj.edit188:setHorzTextAlign("center");
    obj.edit188:setName("edit188");

    obj.edit189 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit189:setParent(obj.layout106);
    obj.edit189:setTop(0);
    obj.edit189:setWidth(160);
    obj.edit189:setHeight(25);
    obj.edit189:setField("Duracao_array");
    obj.edit189:setHorzTextAlign("center");
    obj.edit189:setName("edit189");

    obj.edit190 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit190:setParent(obj.layout106);
    obj.edit190:setTop(0);
    obj.edit190:setWidth(160);
    obj.edit190:setHeight(25);
    obj.edit190:setField("Duracao_grad");
    obj.edit190:setHorzTextAlign("center");
    obj.edit190:setName("edit190");

    obj.dataLink10 = GUI.fromHandle(_obj_newObject("dataLink"));
    obj.dataLink10:setParent(obj.layout106);
    obj.dataLink10:setField("Duracao_grad");
    obj.dataLink10:setName("dataLink10");

    obj.Duracao = GUI.fromHandle(_obj_newObject("edit"));
    obj.Duracao:setParent(obj.layout106);
    obj.Duracao:setName("Duracao");
    obj.Duracao:setTop(0);
    obj.Duracao:setWidth(160);
    obj.Duracao:setHeight(25);
    obj.Duracao:setField("Duracao");
    obj.Duracao:setHorzTextAlign("center");
    obj.Duracao:setHitTest(true);
    obj.Duracao:setHint("");

    obj.button21 = GUI.fromHandle(_obj_newObject("button"));
    obj.button21:setParent(obj.layout106);
    obj.button21:setText("-");
    obj.button21:setAlign("left");
    obj.button21:setWidth(20);
    obj.button21:setName("button21");

    obj.button22 = GUI.fromHandle(_obj_newObject("button"));
    obj.button22:setParent(obj.layout106);
    obj.button22:setText("+");
    obj.button22:setAlign("right");
    obj.button22:setWidth(20);
    obj.button22:setName("button22");

    obj.layout107 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout107:setParent(obj.cabecalhoFeitico);
    obj.layout107:setWidth(50);
    obj.layout107:setAlign("left");
    obj.layout107:setName("layout107");

    obj.rectangle104 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle104:setParent(obj.layout107);
    obj.rectangle104:setTop(55);
    obj.rectangle104:setLeft(5);
    obj.rectangle104:setColor("purple");
    obj.rectangle104:setWidth(40);
    obj.rectangle104:setHeight(20);
    obj.rectangle104:setName("rectangle104");

    obj.label137 = GUI.fromHandle(_obj_newObject("label"));
    obj.label137:setParent(obj.rectangle104);
    obj.label137:setAlign("client");
    obj.label137:setText("Order");
    obj.label137:setHorzTextAlign("center");
    obj.label137:setName("label137");

    obj.edit191 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit191:setParent(obj.layout107);
    obj.edit191:setTop(75);
    obj.edit191:setLeft(5);
    obj.edit191:setWidth(40);
    obj.edit191:setHeight(25);
    obj.edit191:setField("Order");
    obj.edit191:setHorzTextAlign("center");
    obj.edit191:setHint("Quanto menor mais acima na lista!");
    obj.edit191:setName("edit191");

    obj.layout108 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout108:setParent(obj.cabecalhoFeitico);
    obj.layout108:setWidth(100);
    obj.layout108:setAlign("left");
    obj.layout108:setName("layout108");

    obj.button23 = GUI.fromHandle(_obj_newObject("button"));
    obj.button23:setParent(obj.layout108);
    obj.button23:setAlign("top");
    obj.button23:setText("Rolar");
    obj.button23:setHeight(35);
    obj.button23:setMargins({bottom=5});
    obj.button23:setName("button23");

    obj.button24 = GUI.fromHandle(_obj_newObject("button"));
    obj.button24:setParent(obj.layout108);
    obj.button24:setAlign("top");
    obj.button24:setText("Talentos");
    obj.button24:setHeight(35);
    obj.button24:setMargins({bottom=5});
    obj.button24:setName("button24");

    obj.button25 = GUI.fromHandle(_obj_newObject("button"));
    obj.button25:setParent(obj.layout108);
    obj.button25:setAlign("top");
    obj.button25:setText("Importar");
    obj.button25:setHeight(35);
    obj.button25:setMargins({bottom=5});
    obj.button25:setName("button25");

    obj.button26 = GUI.fromHandle(_obj_newObject("button"));
    obj.button26:setParent(obj.layout108);
    obj.button26:setAlign("top");
    obj.button26:setText("Apagar");
    obj.button26:setHeight(35);
    obj.button26:setMargins({bottom=5});
    obj.button26:setName("button26");

    obj.button27 = GUI.fromHandle(_obj_newObject("button"));
    obj.button27:setParent(obj.layout108);
    obj.button27:setAlign("top");
    obj.button27:setText("Comparar");
    obj.button27:setHeight(35);
    obj.button27:setName("button27");

    obj.resumoTalentos = GUI.fromHandle(_obj_newObject("label"));
    obj.resumoTalentos:setParent(obj.boxDetalhesDoItem);
    obj.resumoTalentos:setName("resumoTalentos");
    obj.resumoTalentos:setAlign("top");
    obj.resumoTalentos:setHeight(40);
    obj.resumoTalentos:setFontSize(12);
    obj.resumoTalentos:setFontColor("#B8860B");
    obj.resumoTalentos:setWordWrap(true);

    obj.dataLink11 = GUI.fromHandle(_obj_newObject("dataLink"));
    obj.dataLink11:setParent(obj.boxDetalhesDoItem);
    obj.dataLink11:setFields({'talentoMaestria','talentoMaestriaSuperior','talentoMenteCalma','talentoSilencioso','talentoCritico','talentoAtaquePoderoso','talentoFeiticoPoderoso','Dano','Poder','nome'});
    obj.dataLink11:setName("dataLink11");

    obj.paineisTextoFeitico = GUI.fromHandle(_obj_newObject("layout"));
    obj.paineisTextoFeitico:setParent(obj.boxDetalhesDoItem);
    obj.paineisTextoFeitico:setName("paineisTextoFeitico");
    obj.paineisTextoFeitico:setAlign("top");
    obj.paineisTextoFeitico:setHeight(360);

    obj.colunaDescricao = GUI.fromHandle(_obj_newObject("layout"));
    obj.colunaDescricao:setParent(obj.paineisTextoFeitico);
    obj.colunaDescricao:setName("colunaDescricao");
    obj.colunaDescricao:setAlign("left");
    obj.colunaDescricao:setWidth(300);
    obj.colunaDescricao:setMargins({right=5});

    obj.rectangle105 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle105:setParent(obj.colunaDescricao);
    obj.rectangle105:setAlign("top");
    obj.rectangle105:setColor("DarkSlateBlue");
    obj.rectangle105:setHeight(25);
    obj.rectangle105:setName("rectangle105");

    obj.button28 = GUI.fromHandle(_obj_newObject("button"));
    obj.button28:setParent(obj.rectangle105);
    obj.button28:setAlign("right");
    obj.button28:setWidth(55);
    obj.button28:setText("Enviar");
    obj.button28:setHint("Envia somente a descrição completa.");
    obj.button28:setName("button28");

    obj.label138 = GUI.fromHandle(_obj_newObject("label"));
    obj.label138:setParent(obj.rectangle105);
    obj.label138:setAlign("client");
    obj.label138:setText("Descrição");
    obj.label138:setHorzTextAlign("center");
    obj.label138:setName("label138");

    obj.rectangle106 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle106:setParent(obj.colunaDescricao);
    obj.rectangle106:setAlign("client");
    obj.rectangle106:setColor("#333333");
    obj.rectangle106:setMargins({top=5});
    obj.rectangle106:setName("rectangle106");

    obj.descricaoFeitico = GUI.fromHandle(_obj_newObject("textEditor"));
    obj.descricaoFeitico:setParent(obj.rectangle106);
    obj.descricaoFeitico:setName("descricaoFeitico");
    obj.descricaoFeitico:setAlign("client");
    obj.descricaoFeitico:setField("Desc");
    obj.descricaoFeitico:setReadOnly(true);
    obj.descricaoFeitico:setWordWrap(true);
    obj.descricaoFeitico:setTransparent(true);
    obj.descricaoFeitico:setMargins({left=5,right=5,top=5,bottom=5});

    obj.colunaEfeito = GUI.fromHandle(_obj_newObject("layout"));
    obj.colunaEfeito:setParent(obj.paineisTextoFeitico);
    obj.colunaEfeito:setName("colunaEfeito");
    obj.colunaEfeito:setAlign("left");
    obj.colunaEfeito:setWidth(300);
    obj.colunaEfeito:setMargins({right=5});

    obj.rectangle107 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle107:setParent(obj.colunaEfeito);
    obj.rectangle107:setAlign("top");
    obj.rectangle107:setColor("DarkSlateBlue");
    obj.rectangle107:setHeight(25);
    obj.rectangle107:setName("rectangle107");

    obj.button29 = GUI.fromHandle(_obj_newObject("button"));
    obj.button29:setParent(obj.rectangle107);
    obj.button29:setAlign("right");
    obj.button29:setWidth(55);
    obj.button29:setText("Enviar");
    obj.button29:setHint("Envia somente o efeito.");
    obj.button29:setName("button29");

    obj.label139 = GUI.fromHandle(_obj_newObject("label"));
    obj.label139:setParent(obj.rectangle107);
    obj.label139:setAlign("client");
    obj.label139:setText("Efeito");
    obj.label139:setHorzTextAlign("center");
    obj.label139:setName("label139");

    obj.rectangle108 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle108:setParent(obj.colunaEfeito);
    obj.rectangle108:setAlign("client");
    obj.rectangle108:setColor("#333333");
    obj.rectangle108:setMargins({top=5});
    obj.rectangle108:setName("rectangle108");

    obj.efeitoFeitico = GUI.fromHandle(_obj_newObject("textEditor"));
    obj.efeitoFeitico:setParent(obj.rectangle108);
    obj.efeitoFeitico:setName("efeitoFeitico");
    obj.efeitoFeitico:setAlign("client");
    obj.efeitoFeitico:setField("Efeito");
    obj.efeitoFeitico:setReadOnly(true);
    obj.efeitoFeitico:setWordWrap(true);
    obj.efeitoFeitico:setTransparent(true);
    obj.efeitoFeitico:setMargins({left=5,right=5,top=5,bottom=5});

    obj.colunaTestesBonus = GUI.fromHandle(_obj_newObject("layout"));
    obj.colunaTestesBonus:setParent(obj.paineisTextoFeitico);
    obj.colunaTestesBonus:setName("colunaTestesBonus");
    obj.colunaTestesBonus:setAlign("left");
    obj.colunaTestesBonus:setWidth(300);
    obj.colunaTestesBonus:setMargins({right=5});

    obj.painelTestesFeitico = GUI.fromHandle(_obj_newObject("layout"));
    obj.painelTestesFeitico:setParent(obj.colunaTestesBonus);
    obj.painelTestesFeitico:setName("painelTestesFeitico");
    obj.painelTestesFeitico:setAlign("top");
    obj.painelTestesFeitico:setHeight(175);

    obj.rectangle109 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle109:setParent(obj.painelTestesFeitico);
    obj.rectangle109:setAlign("top");
    obj.rectangle109:setColor("DarkSlateBlue");
    obj.rectangle109:setHeight(25);
    obj.rectangle109:setName("rectangle109");

    obj.button30 = GUI.fromHandle(_obj_newObject("button"));
    obj.button30:setParent(obj.rectangle109);
    obj.button30:setAlign("right");
    obj.button30:setWidth(55);
    obj.button30:setText("Enviar");
    obj.button30:setHint("Envia somente os testes.");
    obj.button30:setName("button30");

    obj.label140 = GUI.fromHandle(_obj_newObject("label"));
    obj.label140:setParent(obj.rectangle109);
    obj.label140:setAlign("client");
    obj.label140:setText("Testes");
    obj.label140:setHorzTextAlign("center");
    obj.label140:setName("label140");

    obj.rectangle110 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle110:setParent(obj.painelTestesFeitico);
    obj.rectangle110:setAlign("client");
    obj.rectangle110:setColor("#333333");
    obj.rectangle110:setMargins({top=5});
    obj.rectangle110:setName("rectangle110");

    obj.testesFeitico = GUI.fromHandle(_obj_newObject("textEditor"));
    obj.testesFeitico:setParent(obj.rectangle110);
    obj.testesFeitico:setName("testesFeitico");
    obj.testesFeitico:setAlign("client");
    obj.testesFeitico:setField("defesa");
    obj.testesFeitico:setReadOnly(true);
    obj.testesFeitico:setWordWrap(true);
    obj.testesFeitico:setTransparent(true);
    obj.testesFeitico:setMargins({left=5,right=5,top=5,bottom=5});

    obj.painelBonusFeitico = GUI.fromHandle(_obj_newObject("layout"));
    obj.painelBonusFeitico:setParent(obj.colunaTestesBonus);
    obj.painelBonusFeitico:setName("painelBonusFeitico");
    obj.painelBonusFeitico:setAlign("client");
    obj.painelBonusFeitico:setMargins({top=10});

    obj.rectangle111 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle111:setParent(obj.painelBonusFeitico);
    obj.rectangle111:setAlign("top");
    obj.rectangle111:setColor("DarkSlateBlue");
    obj.rectangle111:setHeight(25);
    obj.rectangle111:setName("rectangle111");

    obj.button31 = GUI.fromHandle(_obj_newObject("button"));
    obj.button31:setParent(obj.rectangle111);
    obj.button31:setAlign("right");
    obj.button31:setWidth(55);
    obj.button31:setText("Enviar");
    obj.button31:setHint("Envia somente os bônus.");
    obj.button31:setName("button31");

    obj.label141 = GUI.fromHandle(_obj_newObject("label"));
    obj.label141:setParent(obj.rectangle111);
    obj.label141:setAlign("client");
    obj.label141:setText("Bônus");
    obj.label141:setHorzTextAlign("center");
    obj.label141:setName("label141");

    obj.rectangle112 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle112:setParent(obj.painelBonusFeitico);
    obj.rectangle112:setAlign("client");
    obj.rectangle112:setColor("#333333");
    obj.rectangle112:setMargins({top=5});
    obj.rectangle112:setName("rectangle112");

    obj.bonusFeitico = GUI.fromHandle(_obj_newObject("textEditor"));
    obj.bonusFeitico:setParent(obj.rectangle112);
    obj.bonusFeitico:setName("bonusFeitico");
    obj.bonusFeitico:setAlign("client");
    obj.bonusFeitico:setField("Bonus");
    obj.bonusFeitico:setReadOnly(true);
    obj.bonusFeitico:setWordWrap(true);
    obj.bonusFeitico:setTransparent(true);
    obj.bonusFeitico:setMargins({left=5,right=5,top=5,bottom=5});

    obj.popUp = GUI.fromHandle(_obj_newObject("popup"));
    obj.popUp:setParent(obj.scrollBox3);
    obj.popUp:setName("popUp");
    obj.popUp:setLeft(50);
    obj.popUp:setTop(50);
    obj.popUp:setWidth(600);
    obj.popUp:setHeight(420);
    obj.popUp:setBackOpacity(0.5);

    obj.layout109 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout109:setParent(obj.popUp);
    obj.layout109:setAlign("left");
    obj.layout109:setWidth(200);
    obj.layout109:setName("layout109");

    obj.layout110 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout110:setParent(obj.layout109);
    obj.layout110:setAlign("top");
    obj.layout110:setHeight(30);
    obj.layout110:setName("layout110");

    obj.label142 = GUI.fromHandle(_obj_newObject("label"));
    obj.label142:setParent(obj.layout110);
    obj.label142:setAlign("left");
    obj.label142:setWidth(100);
    obj.label142:setText("");
    obj.label142:setHorzTextAlign("center");
    obj.label142:setName("label142");

    obj.label143 = GUI.fromHandle(_obj_newObject("label"));
    obj.label143:setParent(obj.layout110);
    obj.label143:setAlign("left");
    obj.label143:setWidth(100);
    obj.label143:setText("Original");
    obj.label143:setHorzTextAlign("center");
    obj.label143:setName("label143");

    obj.layout111 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout111:setParent(obj.layout109);
    obj.layout111:setAlign("top");
    obj.layout111:setHeight(400);
    obj.layout111:setName("layout111");

    obj.rectangle113 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle113:setParent(obj.layout111);
    obj.rectangle113:setAlign("left");
    obj.rectangle113:setWidth(100);
    obj.rectangle113:setColor("black");
    obj.rectangle113:setName("rectangle113");

    obj.edit192 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit192:setParent(obj.rectangle113);
    obj.edit192:setTransparent(true);
    obj.edit192:setMargins({top=5,bottom=5});
    obj.edit192:setAlign("top");
    obj.edit192:setText("GRAD");
    obj.edit192:setHorzTextAlign("center");
    obj.edit192:setName("edit192");

    obj.edit193 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit193:setParent(obj.rectangle113);
    obj.edit193:setTransparent(true);
    obj.edit193:setMargins({bottom=5});
    obj.edit193:setAlign("top");
    obj.edit193:setText("CD");
    obj.edit193:setHorzTextAlign("center");
    obj.edit193:setName("edit193");

    obj.edit194 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit194:setParent(obj.rectangle113);
    obj.edit194:setTransparent(true);
    obj.edit194:setMargins({bottom=5});
    obj.edit194:setAlign("top");
    obj.edit194:setText("PODER");
    obj.edit194:setHorzTextAlign("center");
    obj.edit194:setName("edit194");

    obj.edit195 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit195:setParent(obj.rectangle113);
    obj.edit195:setTransparent(true);
    obj.edit195:setMargins({bottom=5});
    obj.edit195:setAlign("top");
    obj.edit195:setText("DANO");
    obj.edit195:setHorzTextAlign("center");
    obj.edit195:setName("edit195");

    obj.edit196 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit196:setParent(obj.rectangle113);
    obj.edit196:setTransparent(true);
    obj.edit196:setMargins({bottom=5});
    obj.edit196:setAlign("top");
    obj.edit196:setText("RANGE");
    obj.edit196:setHorzTextAlign("center");
    obj.edit196:setName("edit196");

    obj.edit197 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit197:setParent(obj.rectangle113);
    obj.edit197:setTransparent(true);
    obj.edit197:setMargins({bottom=5});
    obj.edit197:setAlign("top");
    obj.edit197:setText("AREA");
    obj.edit197:setHorzTextAlign("center");
    obj.edit197:setName("edit197");

    obj.edit198 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit198:setParent(obj.rectangle113);
    obj.edit198:setTransparent(true);
    obj.edit198:setMargins({bottom=5});
    obj.edit198:setAlign("top");
    obj.edit198:setText("DURAÇÃO");
    obj.edit198:setHorzTextAlign("center");
    obj.edit198:setName("edit198");

    obj.rectangle114 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle114:setParent(obj.layout111);
    obj.rectangle114:setAlign("left");
    obj.rectangle114:setWidth(100);
    obj.rectangle114:setColor("black");
    obj.rectangle114:setName("rectangle114");

    obj.edit199 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit199:setParent(obj.rectangle114);
    obj.edit199:setMargins({top=5,bottom=5});
    obj.edit199:setAlign("top");
    obj.edit199:setField("Grad2");
    obj.edit199:setHorzTextAlign("center");
    obj.edit199:setName("edit199");

    obj.edit200 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit200:setParent(obj.rectangle114);
    obj.edit200:setMargins({bottom=5});
    obj.edit200:setAlign("top");
    obj.edit200:setField("CD2");
    obj.edit200:setHorzTextAlign("center");
    obj.edit200:setName("edit200");

    obj.edit201 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit201:setParent(obj.rectangle114);
    obj.edit201:setMargins({bottom=5});
    obj.edit201:setAlign("top");
    obj.edit201:setField("Poder2");
    obj.edit201:setHorzTextAlign("center");
    obj.edit201:setName("edit201");

    obj.edit202 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit202:setParent(obj.rectangle114);
    obj.edit202:setMargins({bottom=5});
    obj.edit202:setAlign("top");
    obj.edit202:setField("Dano2");
    obj.edit202:setHorzTextAlign("center");
    obj.edit202:setName("edit202");

    obj.edit203 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit203:setParent(obj.rectangle114);
    obj.edit203:setMargins({bottom=5});
    obj.edit203:setAlign("top");
    obj.edit203:setField("Range2");
    obj.edit203:setHorzTextAlign("center");
    obj.edit203:setName("edit203");

    obj.edit204 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit204:setParent(obj.rectangle114);
    obj.edit204:setMargins({bottom=5});
    obj.edit204:setAlign("top");
    obj.edit204:setField("Area2");
    obj.edit204:setHorzTextAlign("center");
    obj.edit204:setName("edit204");

    obj.edit205 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit205:setParent(obj.rectangle114);
    obj.edit205:setMargins({bottom=5});
    obj.edit205:setAlign("top");
    obj.edit205:setField("Duracao2");
    obj.edit205:setHorzTextAlign("center");
    obj.edit205:setName("edit205");

    obj.layout112 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout112:setParent(obj.popUp);
    obj.layout112:setAlign("left");
    obj.layout112:setWidth(100);
    obj.layout112:setName("layout112");

    obj.label144 = GUI.fromHandle(_obj_newObject("label"));
    obj.label144:setParent(obj.layout112);
    obj.label144:setAlign("top");
    obj.label144:setHeight(30);
    obj.label144:setText("Atual");
    obj.label144:setHorzTextAlign("center");
    obj.label144:setName("label144");

    obj.layout113 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout113:setParent(obj.layout112);
    obj.layout113:setAlign("top");
    obj.layout113:setHeight(360);
    obj.layout113:setName("layout113");

    obj.rectangle115 = GUI.fromHandle(_obj_newObject("rectangle"));
    obj.rectangle115:setParent(obj.layout113);
    obj.rectangle115:setAlign("left");
    obj.rectangle115:setWidth(100);
    obj.rectangle115:setColor("black");
    obj.rectangle115:setName("rectangle115");

    obj.edit206 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit206:setParent(obj.rectangle115);
    obj.edit206:setMargins({top=5,bottom=5});
    obj.edit206:setAlign("top");
    obj.edit206:setField("Grad");
    obj.edit206:setHorzTextAlign("center");
    obj.edit206:setName("edit206");

    obj.edit207 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit207:setParent(obj.rectangle115);
    obj.edit207:setMargins({bottom=5});
    obj.edit207:setAlign("top");
    obj.edit207:setField("CD");
    obj.edit207:setHorzTextAlign("center");
    obj.edit207:setName("edit207");

    obj.edit208 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit208:setParent(obj.rectangle115);
    obj.edit208:setMargins({bottom=5});
    obj.edit208:setAlign("top");
    obj.edit208:setField("Poder");
    obj.edit208:setHorzTextAlign("center");
    obj.edit208:setName("edit208");

    obj.edit209 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit209:setParent(obj.rectangle115);
    obj.edit209:setMargins({bottom=5});
    obj.edit209:setAlign("top");
    obj.edit209:setField("Dano");
    obj.edit209:setHorzTextAlign("center");
    obj.edit209:setName("edit209");

    obj.edit210 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit210:setParent(obj.rectangle115);
    obj.edit210:setMargins({bottom=5});
    obj.edit210:setAlign("top");
    obj.edit210:setField("Range");
    obj.edit210:setHorzTextAlign("center");
    obj.edit210:setName("edit210");

    obj.edit211 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit211:setParent(obj.rectangle115);
    obj.edit211:setMargins({bottom=5});
    obj.edit211:setAlign("top");
    obj.edit211:setField("Area");
    obj.edit211:setHorzTextAlign("center");
    obj.edit211:setName("edit211");

    obj.edit212 = GUI.fromHandle(_obj_newObject("edit"));
    obj.edit212:setParent(obj.rectangle115);
    obj.edit212:setMargins({bottom=5});
    obj.edit212:setAlign("top");
    obj.edit212:setField("Duracao");
    obj.edit212:setHorzTextAlign("center");
    obj.edit212:setName("edit212");

    obj.layout114 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout114:setParent(obj.popUp);
    obj.layout114:setAlign("left");
    obj.layout114:setWidth(280);
    obj.layout114:setMargins({left=10});
    obj.layout114:setName("layout114");

    obj.label145 = GUI.fromHandle(_obj_newObject("label"));
    obj.label145:setParent(obj.layout114);
    obj.label145:setAlign("top");
    obj.label145:setHeight(30);
    obj.label145:setText("Descrição");
    obj.label145:setHorzTextAlign("center");
    obj.label145:setName("label145");

    obj.label146 = GUI.fromHandle(_obj_newObject("label"));
    obj.label146:setParent(obj.layout114);
    obj.label146:setAlign("top");
    obj.label146:setHeight(70);
    obj.label146:setMargins({top=10});
    obj.label146:setAutoSize(true);
    obj.label146:setField("Desc");
    obj.label146:setHorzTextAlign("center");
    obj.label146:setName("label146");

    obj.label147 = GUI.fromHandle(_obj_newObject("label"));
    obj.label147:setParent(obj.layout114);
    obj.label147:setAlign("top");
    obj.label147:setHeight(50);
    obj.label147:setText("Efeito");
    obj.label147:setHorzTextAlign("center");
    obj.label147:setName("label147");

    obj.label148 = GUI.fromHandle(_obj_newObject("label"));
    obj.label148:setParent(obj.layout114);
    obj.label148:setAlign("top");
    obj.label148:setHeight(70);
    obj.label148:setMargins({top=10});
    obj.label148:setAutoSize(true);
    obj.label148:setField("Efeito");
    obj.label148:setHorzTextAlign("center");
    obj.label148:setName("label148");

    obj.label149 = GUI.fromHandle(_obj_newObject("label"));
    obj.label149:setParent(obj.layout114);
    obj.label149:setAlign("top");
    obj.label149:setHeight(30);
    obj.label149:setText("Bonus");
    obj.label149:setHorzTextAlign("center");
    obj.label149:setName("label149");

    obj.label150 = GUI.fromHandle(_obj_newObject("label"));
    obj.label150:setParent(obj.layout114);
    obj.label150:setAlign("top");
    obj.label150:setHeight(70);
    obj.label150:setMargins({top=10});
    obj.label150:setAutoSize(true);
    obj.label150:setField("Bonus");
    obj.label150:setHorzTextAlign("center");
    obj.label150:setName("label150");

    obj.layout115 = GUI.fromHandle(_obj_newObject("layout"));
    obj.layout115:setParent(obj.popUp);
    obj.layout115:setAlign("bottom");
    obj.layout115:setMargins({top=10});
    obj.layout115:setName("layout115");

    obj.button32 = GUI.fromHandle(_obj_newObject("button"));
    obj.button32:setParent(obj.layout115);
    obj.button32:setAlign("top");
    obj.button32:setText("Fechar");
    obj.button32:setName("button32");

    obj.button33 = GUI.fromHandle(_obj_newObject("button"));
    obj.button33:setParent(obj.layout115);
    obj.button33:setAlign("top");
    obj.button33:setText("Enviar Resumo");
    obj.button33:setHint("Envia atributos, testes e bônus. Os textos completos podem ser enviados pelos seus próprios painéis.");
    obj.button33:setName("button33");

    obj.tab10 = GUI.fromHandle(_obj_newObject("tab"));
    obj.tab10:setParent(obj.tabControl1);
    obj.tab10:setTitle("Anotações");
    obj.tab10:setName("tab10");

    obj.scrollBox4 = GUI.fromHandle(_obj_newObject("scrollBox"));
    obj.scrollBox4:setParent(obj.tab10);
    obj.scrollBox4:setAlign("client");
    obj.scrollBox4:setName("scrollBox4");

    obj.abasAnotacoes = GUI.fromHandle(_obj_newObject("tabControl"));
    obj.abasAnotacoes:setParent(obj.scrollBox4);
    obj.abasAnotacoes:setName("abasAnotacoes");
    obj.abasAnotacoes:setAlign("client");

    obj.abaAnotacao1 = GUI.fromHandle(_obj_newObject("tab"));
    obj.abaAnotacao1:setParent(obj.abasAnotacoes);
    obj.abaAnotacao1:setName("abaAnotacao1");
    obj.abaAnotacao1:setTitle("Primeira Aba");

    obj.richEdit1 = GUI.fromHandle(_obj_newObject("richEdit"));
    obj.richEdit1:setParent(obj.abaAnotacao1);
    obj.richEdit1:setAlign("client");
    obj.richEdit1.backgroundColor = "black";
    obj.richEdit1.defaultFontColor = "white";
    obj.richEdit1:setField("txt1");
    obj.richEdit1:setName("richEdit1");

    obj.abaAnotacao2 = GUI.fromHandle(_obj_newObject("tab"));
    obj.abaAnotacao2:setParent(obj.abasAnotacoes);
    obj.abaAnotacao2:setName("abaAnotacao2");
    obj.abaAnotacao2:setTitle("Segunda Aba");

    obj.richEdit2 = GUI.fromHandle(_obj_newObject("richEdit"));
    obj.richEdit2:setParent(obj.abaAnotacao2);
    obj.richEdit2:setAlign("client");
    obj.richEdit2.backgroundColor = "black";
    obj.richEdit2.defaultFontColor = "white";
    obj.richEdit2:setField("txt2");
    obj.richEdit2:setName("richEdit2");

    obj.abaAnotacao3 = GUI.fromHandle(_obj_newObject("tab"));
    obj.abaAnotacao3:setParent(obj.abasAnotacoes);
    obj.abaAnotacao3:setName("abaAnotacao3");
    obj.abaAnotacao3:setTitle("Terceira Aba");

    obj.richEdit3 = GUI.fromHandle(_obj_newObject("richEdit"));
    obj.richEdit3:setParent(obj.abaAnotacao3);
    obj.richEdit3:setAlign("client");
    obj.richEdit3.backgroundColor = "black";
    obj.richEdit3.defaultFontColor = "white";
    obj.richEdit3:setField("txt3");
    obj.richEdit3:setName("richEdit3");

    obj.abaAnotacao4 = GUI.fromHandle(_obj_newObject("tab"));
    obj.abaAnotacao4:setParent(obj.abasAnotacoes);
    obj.abaAnotacao4:setName("abaAnotacao4");
    obj.abaAnotacao4:setTitle("Quarta Aba");

    obj.richEdit4 = GUI.fromHandle(_obj_newObject("richEdit"));
    obj.richEdit4:setParent(obj.abaAnotacao4);
    obj.richEdit4:setAlign("client");
    obj.richEdit4.backgroundColor = "black";
    obj.richEdit4.defaultFontColor = "white";
    obj.richEdit4:setField("txt4");
    obj.richEdit4:setName("richEdit4");

    obj.abaAnotacao5 = GUI.fromHandle(_obj_newObject("tab"));
    obj.abaAnotacao5:setParent(obj.abasAnotacoes);
    obj.abaAnotacao5:setName("abaAnotacao5");
    obj.abaAnotacao5:setTitle("Quinta Aba");

    obj.richEdit5 = GUI.fromHandle(_obj_newObject("richEdit"));
    obj.richEdit5:setParent(obj.abaAnotacao5);
    obj.richEdit5:setAlign("client");
    obj.richEdit5.backgroundColor = "black";
    obj.richEdit5.defaultFontColor = "white";
    obj.richEdit5:setField("txt5");
    obj.richEdit5:setName("richEdit5");

    obj.abaAnotacao6 = GUI.fromHandle(_obj_newObject("tab"));
    obj.abaAnotacao6:setParent(obj.abasAnotacoes);
    obj.abaAnotacao6:setName("abaAnotacao6");
    obj.abaAnotacao6:setTitle("Sexta Aba");

    obj.richEdit6 = GUI.fromHandle(_obj_newObject("richEdit"));
    obj.richEdit6:setParent(obj.abaAnotacao6);
    obj.richEdit6:setAlign("client");
    obj.richEdit6.backgroundColor = "black";
    obj.richEdit6.defaultFontColor = "white";
    obj.richEdit6:setField("txt6");
    obj.richEdit6:setName("richEdit6");

    obj.abaAnotacao7 = GUI.fromHandle(_obj_newObject("tab"));
    obj.abaAnotacao7:setParent(obj.abasAnotacoes);
    obj.abaAnotacao7:setName("abaAnotacao7");
    obj.abaAnotacao7:setTitle("Setima Aba");

    obj.richEdit7 = GUI.fromHandle(_obj_newObject("richEdit"));
    obj.richEdit7:setParent(obj.abaAnotacao7);
    obj.richEdit7:setAlign("client");
    obj.richEdit7.backgroundColor = "black";
    obj.richEdit7.defaultFontColor = "white";
    obj.richEdit7:setField("txt7");
    obj.richEdit7:setName("richEdit7");

    obj.abaAnotacao8 = GUI.fromHandle(_obj_newObject("tab"));
    obj.abaAnotacao8:setParent(obj.abasAnotacoes);
    obj.abaAnotacao8:setName("abaAnotacao8");
    obj.abaAnotacao8:setTitle("Oitava Aba");

    obj.richEdit8 = GUI.fromHandle(_obj_newObject("richEdit"));
    obj.richEdit8:setParent(obj.abaAnotacao8);
    obj.richEdit8:setAlign("client");
    obj.richEdit8.backgroundColor = "black";
    obj.richEdit8.defaultFontColor = "white";
    obj.richEdit8:setField("txt8");
    obj.richEdit8:setName("richEdit8");

    obj._e_event0 = obj:addEventListener("onNodeReady",
        function ()
            require("harry_script.lua").onNodeReady(sheet)
        end);

    obj._e_event1 = obj.dataLink1:addEventListener("onChange",
        function (field, oldValue, newValue)
            require("harry_script.lua").onSheetChange(sheet)
        end);

    obj._e_event2 = obj.checkBox1:addEventListener("onChange",
        function ()
            require("templates_script.lua").checkConditionChanged(self, sheet, "Fadigado")
        end);

    obj._e_event3 = obj.checkBox2:addEventListener("onChange",
        function ()
            require("templates_script.lua").checkConditionChanged(self, sheet, "Exausto")
        end);

    obj._e_event4 = obj.checkBox3:addEventListener("onChange",
        function ()
            require("templates_script.lua").checkConditionChanged(self, sheet, "Frustrado")
        end);

    obj._e_event5 = obj.checkBox4:addEventListener("onChange",
        function ()
            require("templates_script.lua").checkConditionChanged(self, sheet, "Tiltado")
        end);

    obj._e_event6 = obj.rectangle11:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollAtributo(self, sheet, "AGILIDADE", "AGI", "AGI_OUT")
        end);

    obj._e_event7 = obj.rectangle12:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollAtributo(self, sheet, "DESTREZA", "DES", "DES_OUT")
        end);

    obj._e_event8 = obj.rectangle13:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollAtributo(self, sheet, "FORCA", "FOR", "FOR_OUT")
        end);

    obj._e_event9 = obj.rectangle14:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollAtributo(self, sheet, "LUTA", "LUT", "LUT_OUT")
        end);

    obj._e_event10 = obj.rectangle15:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollAtributo(self, sheet, "VIGOR", "VIG", "VIG_OUT")
        end);

    obj._e_event11 = obj.rectangle17:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollAtributo(self, sheet, "INTELIGENCIA", "INTE", "INTE_OUT")
        end);

    obj._e_event12 = obj.rectangle18:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollAtributo(self, sheet, "PRESENCA", "PRE", "PRES_OUT")
        end);

    obj._e_event13 = obj.rectangle19:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollAtributo(self, sheet, "SABEDORIA", "SAB", "SAB_OUT")
        end);

    obj._e_event14 = obj.rectangle20:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollLabelComEdit(self, sheet, "Acrobacia", "ACR_Total")
        end);

    obj._e_event15 = obj.rectangle21:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollLabelComEdit(self, sheet, "Atletismo", "ATL_Total")
        end);

    obj._e_event16 = obj.rectangle22:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollLabelComEdit(self, sheet, "CorpoACorpo", "COR_Total")
        end);

    obj._e_event17 = obj.rectangle23:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollLabelComEdit(self, sheet, "Furtividade", "FUR_Total")
        end);

    obj._e_event18 = obj.rectangle24:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollLabelComEdit(self, sheet, "Prestidigitacao", "PRE_Total")
        end);

    obj._e_event19 = obj.rectangle25:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollLabelComEdit(self, sheet, "VeiculosMagicos", "VEI_Total")
        end);

    obj._e_event20 = obj.rectangle26:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollLabelComEdit(self, sheet, "Concentracao", "CON_Total")
        end);

    obj._e_event21 = obj.rectangle27:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollLabelComEdit(self, sheet, "Enganacao", "ENG_Total")
        end);

    obj._e_event22 = obj.rectangle28:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollLabelComEdit(self, sheet, "Intimidacao", "INT_Total")
        end);

    obj._e_event23 = obj.rectangle29:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollLabelComEdit(self, sheet, "Intuicao", "INTU_Total")
        end);

    obj._e_event24 = obj.rectangle30:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollLabelComEdit(self, sheet, "Investigacao", "INV_Total")
        end);

    obj._e_event25 = obj.rectangle31:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollLabelComEdit(self, sheet, "Percepcao", "PERC_Total")
        end);

    obj._e_event26 = obj.rectangle32:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollLabelComEdit(self, sheet, "Persuacao", "PERS_Total")
        end);

    obj._e_event27 = obj.rectangle33:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollLabelComEdit(self, sheet, "Tratamento", "TRA_Total")
        end);

    obj._e_event28 = obj.rectangle34:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollLabelComEdit(self, sheet, "Atualidades", "ATU_Total")
        end);

    obj._e_event29 = obj.rectangle35:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollLabelComEdit(self, sheet, "Adivinhacao", "C_ADI_Total")
        end);

    obj._e_event30 = obj.rectangle36:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollLabelComEdit(self, sheet, "Azaracao", "C_AZA_Total")
        end);

    obj._e_event31 = obj.rectangle37:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollLabelComEdit(self, sheet, "ContraFeitico", "C_CON_Total")
        end);

    obj._e_event32 = obj.rectangle38:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollLabelComEdit(self, sheet, "CriaturasMagicas", "C_CRI_Total")
        end);

    obj._e_event33 = obj.rectangle39:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollLabelComEdit(self, sheet, "Encantamentos", "C_ENC_Total")
        end);

    obj._e_event34 = obj.rectangle40:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollLabelComEdit(self, sheet, "Feiticos", "C_FEI_Total")
        end);

    obj._e_event35 = obj.rectangle41:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollLabelComEdit(self, sheet, "Herbologia", "C_HER_Total")
        end);

    obj._e_event36 = obj.rectangle42:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollLabelComEdit(self, sheet, "DCAT", "C_MAL_Total")
        end);

    obj._e_event37 = obj.rectangle43:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollLabelComEdit(self, sheet, "Pocoes", "C_POC_Total")
        end);

    obj._e_event38 = obj.rectangle44:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollLabelComEdit(self, sheet, "Runas", "C_RUN_Total")
        end);

    obj._e_event39 = obj.rectangle45:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollLabelComEdit(self, sheet, "Transmutacao", "C_TRA_Total")
        end);

    obj._e_event40 = obj.button1:addEventListener("onClick",
        function (event)
            self.outrasPericias_record:append();
        end);

    obj._e_event41 = obj.rectangle46:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollLabelComEdit(self, sheet, "Iniciativa", "INI_Total")
        end);

    obj._e_event42 = obj.rectangle47:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollLabelComEdit(self, sheet, "Aparar", "APA_Total")
        end);

    obj._e_event43 = obj.rectangle48:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollLabelComEdit(self, sheet, "Fortitude", "FORT_Total")
        end);

    obj._e_event44 = obj.rectangle49:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollLabelComEdit(self, sheet, "Reflexo", "REF_Total")
        end);

    obj._e_event45 = obj.rectangle50:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollLabelComEdit(self, sheet, "Resistencia", "RES_Total")
        end);

    obj._e_event46 = obj.rectangle51:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollLabelComEdit(self, sheet, "Vontade", "VON_Total")
        end);

    obj._e_event47 = obj.button2:addEventListener("onClick",
        function (event)
            testeResistenciaDanoDialog(sheet)
        end);

    obj._e_event48 = obj.button3:addEventListener("onClick",
        function (event)
            testeResistenciaEfeitoDialog(sheet)
        end);

    obj._e_event49 = obj.dataLink2:addEventListener("onChange",
        function (field, oldValue, newValue)
            require("tarefas_script.lua").trainingModifierChanged(sheet, "fisico", oldValue, newValue)
        end);

    obj._e_event50 = obj.dataLink3:addEventListener("onChange",
        function (field, oldValue, newValue)
            require("tarefas_script.lua").trainingModifierChanged(sheet, "mental", oldValue, newValue)
        end);

    obj._e_event51 = obj.button4:addEventListener("onClick",
        function (event)
            require("tarefas_script.lua").treinar(sheet)
        end);

    obj._e_event52 = obj.button5:addEventListener("onClick",
        function (event)
            self.kekzin:append();
        end);

    obj._e_event53 = obj.rectangle58:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollQuadribol(self, sheet, "ANTE_QUAD", "ANTE_QUAD_TOTAL")
        end);

    obj._e_event54 = obj.rectangle59:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollQuadribol(self, sheet, "APAN_QUAD", "APAN_QUAD_TOTAL")
        end);

    obj._e_event55 = obj.rectangle60:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollQuadribol(self, sheet, "ATRA_QUAD", "ATRA_QUAD_TOTAL")
        end);

    obj._e_event56 = obj.rectangle61:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollQuadribol(self, sheet, "DEFE_QUAD", "DEFE_QUAD_TOTAL")
        end);

    obj._e_event57 = obj.rectangle62:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollQuadribol(self, sheet, "DRI_QUAD", "DRI_QUAD_TOTAL")
        end);

    obj._e_event58 = obj.rectangle63:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollQuadribol(self, sheet, "GOL_QUAD", "GOL_QUAD_TOTAL")
        end);

    obj._e_event59 = obj.rectangle64:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollQuadribol(self, sheet, "FALTA_QUAD", "FALTA_QUAD_TOTAL")
        end);

    obj._e_event60 = obj.rectangle65:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollQuadribol(self, sheet, "PASS_QUAD", "PASS_QUAD_TOTAL")
        end);

    obj._e_event61 = obj.rectangle66:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollQuadribol(self, sheet, "REBA_QUAD", "REBA_QUAD_TOTAL")
        end);

    obj._e_event62 = obj.rectangle67:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollQuadribol(self, sheet, "ROU_QUAD", "ROU_QUAD_TOTAL")
        end);

    obj._e_event63 = obj.rectangle68:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollQuadribol(self, sheet, "VEL_QUAD", "VEL_QUAD_TOTAL")
        end);

    obj._e_event64 = obj.edit159:addEventListener("onUserChange",
        function ()
        end);

    obj._e_event65 = obj.edit160:addEventListener("onUserChange",
        function ()
        end);

    obj._e_event66 = obj.edit161:addEventListener("onUserChange",
        function ()
        end);

    obj._e_event67 = obj.edit162:addEventListener("onUserChange",
        function ()
        end);

    obj._e_event68 = obj.edit163:addEventListener("onUserChange",
        function ()
        end);

    obj._e_event69 = obj.edit164:addEventListener("onUserChange",
        function ()
        end);

    obj._e_event70 = obj.edit165:addEventListener("onUserChange",
        function ()
        end);

    obj._e_event71 = obj.edit166:addEventListener("onUserChange",
        function ()
        end);

    obj._e_event72 = obj.rectangle77:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollLabelComEdit(self, sheet, "FeiticoIniciativa", "INI_Total")
        end);

    obj._e_event73 = obj.rectangle79:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollLabelComEdit(self, sheet, "FeiticoAparar", "APA_Total")
        end);

    obj._e_event74 = obj.rectangle81:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollLabelComEdit(self, sheet, "FeiticoFortitude", "FORT_Total")
        end);

    obj._e_event75 = obj.rectangle83:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollLabelComEdit(self, sheet, "FeiticoReflexo", "REF_Total")
        end);

    obj._e_event76 = obj.rectangle85:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollLabelComEdit(self, sheet, "FeiticoResistencia", "RES_Total")
        end);

    obj._e_event77 = obj.rectangle87:addEventListener("onClick",
        function (event)
            require("templates_script.lua").rollLabelComEdit(self, sheet, "FeiticoVontade", "VON_Total")
        end);

    obj._e_event78 = obj.botaoTesteDano:addEventListener("onClick",
        function (event)
            testeResistenciaDanoDialog(sheet)
        end);

    obj._e_event79 = obj.botaoTesteEfeito:addEventListener("onClick",
        function (event)
            testeResistenciaEfeitoDialog(sheet)
        end);

    obj._e_event80 = obj.button6:addEventListener("onClick",
        function (event)
            require("feitico_script.lua").adicionarFeitico(self)
        end);

    obj._e_event81 = obj.button7:addEventListener("onClick",
        function (event)
            self.rclMagias:sort();
        end);

    obj._e_event82 = obj.button8:addEventListener("onClick",
        function (event)
            require("feitico_script.lua").atualizarFeiticos(self, sheet)
        end);

    obj._e_event83 = obj.rclMagias:addEventListener("onSelect",
        function ()
            local node = self.rclMagias.selectedNode;
            
                          if node == nil then
                            return
                          end
                          
                          self.boxDetalhesDoItem.node = node; 
                          self.boxDetalhesDoItem.visible = (node ~= nil);
            
                          if node.CD_grad then
            
                            local graduacoes = tonumber((node.CD_grad - 1) + (node.Poder_grad - 1 ) +
                            (node.Dano_grad - 1) + (node.Range_grad - 1) + (node.Area_grad - 1) +
                            (node.Duracao_grad - 1)) 
            
                            if node.Grad == tonumber(graduacoes) then
                                          self.rectangle.color = "gray"
                              elseif node.Grad > tonumber(graduacoes) then
                                  self.rectangle.color = "green"
                              elseif node.Grad < tonumber(graduacoes) then
                                  self.rectangle.color = "red"
                              end
            
                          end
        end);

    obj._e_event84 = obj.rclMagias:addEventListener("onCompare",
        function (nodeA, nodeB)
            if (tonumber(nodeA.Order) or 0) < (tonumber(nodeB.Order) or 0) then
                                             return -1;
                                       elseif (tonumber(nodeA.Order) or 0) > (tonumber(nodeB.Order) or 0) then
                                             return 1;
                                       else   
                                             return Utils.compareStringPtBr(nodeA.nome, nodeB.nome);
                                       end;
        end);

    obj._e_event85 = obj.rclMagias:addEventListener("onEndEnumeration",
        function ()
            if self.rclMagias.selectedNode == nil and sheet ~= nil then
                          local nodes = ndb.getChildNodes(sheet.magias);
            
                          if #nodes > 0 then
                          self.rclMagias.selectedNode = nodes[1];
                          end;
                          end;
        end);

    obj._e_event86 = obj.escola:addEventListener("onChange",
        function ()
            local dataScope = self.boxDetalhesDoItem.node
            
                              if dataScope then
                              if dataScope.escola == "Contra-Feitiço" then
                              self.escola.fontColor = "#EABFCB"
                              elseif dataScope.escola == "Encantamento" then
                              self.escola.fontColor = "#2BD9FE"
                              elseif dataScope.escola == "Feitiço" then
                              self.escola.fontColor = "#7765E3"
                              elseif dataScope.escola == "Azaração" then
                              self.escola.fontColor = "#A1683A"
                              elseif dataScope.escola == "Transmutação" then
                              self.escola.fontColor = "#E4572E"
                              elseif dataScope.escola == "Maldição" then
                              self.escola.fontColor = "#32936F"
                              elseif dataScope.escola == "Adivinhação" then
                              self.escola.fontColor = "#BCCCE0"
                              end
                              end
        end);

    obj._e_event87 = obj.tipo:addEventListener("onChange",
        function ()
            local dataScope = self.boxDetalhesDoItem.node
            
                              if dataScope then
                              if dataScope.tipo == "Ataque" then
                              self.tipo.fontColor = "#FF0022"
                              elseif dataScope.tipo == "Ataque Base" then
                              self.tipo.fontColor = "#F22"
                              elseif dataScope.tipo == "Defesa" then
                              self.tipo.fontColor = "#53FF45"
                              elseif dataScope.tipo == "Cast" then
                              self.tipo.fontColor = "#E8C547"
                              end
                              end
        end);

    obj._e_event88 = obj.edit170:addEventListener("onChange",
        function ()
            require("templates_script.lua").updateGradBadge(self, sheet, "Grad", newValue)
        end);

    obj._e_event89 = obj.dataLink4:addEventListener("onChange",
        function (field, oldValue, newValue)
            require("templates_script.lua").updateGradBadge(self, sheet, "Grad", newValue)
        end);

    obj._e_event90 = obj.Grad:addEventListener("onMouseEnter",
        function ()
            require("templates_script.lua").updateFieldHint(self, sheet, "Grad")
        end);

    obj._e_event91 = obj.button9:addEventListener("onClick",
        function (event)
            require("templates_script.lua").changeSpellLevel(self, sheet, "Grad", -1)
        end);

    obj._e_event92 = obj.button10:addEventListener("onClick",
        function (event)
            require("templates_script.lua").changeSpellLevel(self, sheet, "Grad", 1)
        end);

    obj._e_event93 = obj.edit173:addEventListener("onChange",
        function ()
            require("templates_script.lua").updateGradBadge(self, sheet, "CD", newValue)
        end);

    obj._e_event94 = obj.dataLink5:addEventListener("onChange",
        function (field, oldValue, newValue)
            require("templates_script.lua").updateGradBadge(self, sheet, "CD", newValue)
        end);

    obj._e_event95 = obj.CD:addEventListener("onMouseEnter",
        function ()
            require("templates_script.lua").updateFieldHint(self, sheet, "CD")
        end);

    obj._e_event96 = obj.button11:addEventListener("onClick",
        function (event)
            require("templates_script.lua").changeSpellLevel(self, sheet, "CD", -1)
        end);

    obj._e_event97 = obj.button12:addEventListener("onClick",
        function (event)
            require("templates_script.lua").changeSpellLevel(self, sheet, "CD", 1)
        end);

    obj._e_event98 = obj.edit177:addEventListener("onChange",
        function ()
            require("templates_script.lua").updateGradBadge(self, sheet, "Poder", newValue)
        end);

    obj._e_event99 = obj.dataLink6:addEventListener("onChange",
        function (field, oldValue, newValue)
            require("templates_script.lua").updateGradBadge(self, sheet, "Poder", newValue)
        end);

    obj._e_event100 = obj.Poder:addEventListener("onMouseEnter",
        function ()
            require("templates_script.lua").updateFieldHint(self, sheet, "Poder")
        end);

    obj._e_event101 = obj.button13:addEventListener("onClick",
        function (event)
            require("templates_script.lua").changeSpellLevel(self, sheet, "Poder", -1)
        end);

    obj._e_event102 = obj.button14:addEventListener("onClick",
        function (event)
            require("templates_script.lua").changeSpellLevel(self, sheet, "Poder", 1)
        end);

    obj._e_event103 = obj.edit180:addEventListener("onChange",
        function ()
            require("templates_script.lua").updateGradBadge(self, sheet, "Dano", newValue)
        end);

    obj._e_event104 = obj.dataLink7:addEventListener("onChange",
        function (field, oldValue, newValue)
            require("templates_script.lua").updateGradBadge(self, sheet, "Dano", newValue)
        end);

    obj._e_event105 = obj.Dano:addEventListener("onMouseEnter",
        function ()
            require("templates_script.lua").updateFieldHint(self, sheet, "Dano")
        end);

    obj._e_event106 = obj.button15:addEventListener("onClick",
        function (event)
            require("templates_script.lua").changeSpellLevel(self, sheet, "Dano", -1)
        end);

    obj._e_event107 = obj.button16:addEventListener("onClick",
        function (event)
            require("templates_script.lua").changeSpellLevel(self, sheet, "Dano", 1)
        end);

    obj._e_event108 = obj.edit184:addEventListener("onChange",
        function ()
            require("templates_script.lua").updateGradBadge(self, sheet, "Range", newValue)
        end);

    obj._e_event109 = obj.dataLink8:addEventListener("onChange",
        function (field, oldValue, newValue)
            require("templates_script.lua").updateGradBadge(self, sheet, "Range", newValue)
        end);

    obj._e_event110 = obj.Range:addEventListener("onMouseEnter",
        function ()
            require("templates_script.lua").updateFieldHint(self, sheet, "Range")
        end);

    obj._e_event111 = obj.button17:addEventListener("onClick",
        function (event)
            require("templates_script.lua").changeSpellLevel(self, sheet, "Range", -1)
        end);

    obj._e_event112 = obj.button18:addEventListener("onClick",
        function (event)
            require("templates_script.lua").changeSpellLevel(self, sheet, "Range", 1)
        end);

    obj._e_event113 = obj.edit187:addEventListener("onChange",
        function ()
            require("templates_script.lua").updateGradBadge(self, sheet, "Area", newValue)
        end);

    obj._e_event114 = obj.dataLink9:addEventListener("onChange",
        function (field, oldValue, newValue)
            require("templates_script.lua").updateGradBadge(self, sheet, "Area", newValue)
        end);

    obj._e_event115 = obj.Area:addEventListener("onMouseEnter",
        function ()
            require("templates_script.lua").updateFieldHint(self, sheet, "Area")
        end);

    obj._e_event116 = obj.button19:addEventListener("onClick",
        function (event)
            require("templates_script.lua").changeSpellLevel(self, sheet, "Area", -1)
        end);

    obj._e_event117 = obj.button20:addEventListener("onClick",
        function (event)
            require("templates_script.lua").changeSpellLevel(self, sheet, "Area", 1)
        end);

    obj._e_event118 = obj.edit190:addEventListener("onChange",
        function ()
            require("templates_script.lua").updateGradBadge(self, sheet, "Duracao", newValue)
        end);

    obj._e_event119 = obj.dataLink10:addEventListener("onChange",
        function (field, oldValue, newValue)
            require("templates_script.lua").updateGradBadge(self, sheet, "Duracao", newValue)
        end);

    obj._e_event120 = obj.Duracao:addEventListener("onMouseEnter",
        function ()
            require("templates_script.lua").updateFieldHint(self, sheet, "Duracao")
        end);

    obj._e_event121 = obj.button21:addEventListener("onClick",
        function (event)
            require("templates_script.lua").changeSpellLevel(self, sheet, "Duracao", -1)
        end);

    obj._e_event122 = obj.button22:addEventListener("onClick",
        function (event)
            require("templates_script.lua").changeSpellLevel(self, sheet, "Duracao", 1)
        end);

    obj._e_event123 = obj.button23:addEventListener("onClick",
        function (event)
            require("feitico_script.lua").abrirPopupFeitico(self, sheet)
        end);

    obj._e_event124 = obj.button24:addEventListener("onClick",
        function (event)
            require("feitico_script.lua").abrirTalentos(self, sheet)
        end);

    obj._e_event125 = obj.button25:addEventListener("onClick",
        function (event)
            require("feitico_script.lua").ListaDeFeitico(self, sheet)
        end);

    obj._e_event126 = obj.button26:addEventListener("onClick",
        function (event)
            require("feitico_script.lua").Aceitar(self)
        end);

    obj._e_event127 = obj.button27:addEventListener("onClick",
        function (event)
            require("feitico_script.lua").abrirPopUp(self, sheet)
        end);

    obj._e_event128 = obj.dataLink11:addEventListener("onChange",
        function (field, oldValue, newValue)
            require("feitico_script.lua").atualizarResumoTalentos(self, sheet)
        end);

    obj._e_event129 = obj.button28:addEventListener("onClick",
        function (event)
            require("feitico_script.lua").enviarCampoNaMesa(self, sheet, "Desc")
        end);

    obj._e_event130 = obj.button29:addEventListener("onClick",
        function (event)
            require("feitico_script.lua").enviarCampoNaMesa(self, sheet, "Efeito")
        end);

    obj._e_event131 = obj.button30:addEventListener("onClick",
        function (event)
            require("feitico_script.lua").enviarCampoNaMesa(self, sheet, "defesa")
        end);

    obj._e_event132 = obj.button31:addEventListener("onClick",
        function (event)
            require("feitico_script.lua").enviarCampoNaMesa(self, sheet, "Bonus")
        end);

    obj._e_event133 = obj.button32:addEventListener("onClick",
        function (event)
            self.popUp.visible = false
        end);

    obj._e_event134 = obj.button33:addEventListener("onClick",
        function (event)
            require("feitico_script.lua").enviarFeiticoNaMesa(self, sheet)
        end);

    obj._e_event135 = obj.abaAnotacao1:addEventListener("onMenu",
        function (x, y, event)
            require("anotacoes_script.lua").renomearAba(self, sheet, "tituloAnotacao1")
        end);

    obj._e_event136 = obj.abaAnotacao2:addEventListener("onMenu",
        function (x, y, event)
            require("anotacoes_script.lua").renomearAba(self, sheet, "tituloAnotacao2")
        end);

    obj._e_event137 = obj.abaAnotacao3:addEventListener("onMenu",
        function (x, y, event)
            require("anotacoes_script.lua").renomearAba(self, sheet, "tituloAnotacao3")
        end);

    obj._e_event138 = obj.abaAnotacao4:addEventListener("onMenu",
        function (x, y, event)
            require("anotacoes_script.lua").renomearAba(self, sheet, "tituloAnotacao4")
        end);

    obj._e_event139 = obj.abaAnotacao5:addEventListener("onMenu",
        function (x, y, event)
            require("anotacoes_script.lua").renomearAba(self, sheet, "tituloAnotacao5")
        end);

    obj._e_event140 = obj.abaAnotacao6:addEventListener("onMenu",
        function (x, y, event)
            require("anotacoes_script.lua").renomearAba(self, sheet, "tituloAnotacao6")
        end);

    obj._e_event141 = obj.abaAnotacao7:addEventListener("onMenu",
        function (x, y, event)
            require("anotacoes_script.lua").renomearAba(self, sheet, "tituloAnotacao7")
        end);

    obj._e_event142 = obj.abaAnotacao8:addEventListener("onMenu",
        function (x, y, event)
            require("anotacoes_script.lua").renomearAba(self, sheet, "tituloAnotacao8")
        end);

    function obj:_releaseEvents()
        __o_rrpgObjs.removeEventListenerById(self._e_event142);
        __o_rrpgObjs.removeEventListenerById(self._e_event141);
        __o_rrpgObjs.removeEventListenerById(self._e_event140);
        __o_rrpgObjs.removeEventListenerById(self._e_event139);
        __o_rrpgObjs.removeEventListenerById(self._e_event138);
        __o_rrpgObjs.removeEventListenerById(self._e_event137);
        __o_rrpgObjs.removeEventListenerById(self._e_event136);
        __o_rrpgObjs.removeEventListenerById(self._e_event135);
        __o_rrpgObjs.removeEventListenerById(self._e_event134);
        __o_rrpgObjs.removeEventListenerById(self._e_event133);
        __o_rrpgObjs.removeEventListenerById(self._e_event132);
        __o_rrpgObjs.removeEventListenerById(self._e_event131);
        __o_rrpgObjs.removeEventListenerById(self._e_event130);
        __o_rrpgObjs.removeEventListenerById(self._e_event129);
        __o_rrpgObjs.removeEventListenerById(self._e_event128);
        __o_rrpgObjs.removeEventListenerById(self._e_event127);
        __o_rrpgObjs.removeEventListenerById(self._e_event126);
        __o_rrpgObjs.removeEventListenerById(self._e_event125);
        __o_rrpgObjs.removeEventListenerById(self._e_event124);
        __o_rrpgObjs.removeEventListenerById(self._e_event123);
        __o_rrpgObjs.removeEventListenerById(self._e_event122);
        __o_rrpgObjs.removeEventListenerById(self._e_event121);
        __o_rrpgObjs.removeEventListenerById(self._e_event120);
        __o_rrpgObjs.removeEventListenerById(self._e_event119);
        __o_rrpgObjs.removeEventListenerById(self._e_event118);
        __o_rrpgObjs.removeEventListenerById(self._e_event117);
        __o_rrpgObjs.removeEventListenerById(self._e_event116);
        __o_rrpgObjs.removeEventListenerById(self._e_event115);
        __o_rrpgObjs.removeEventListenerById(self._e_event114);
        __o_rrpgObjs.removeEventListenerById(self._e_event113);
        __o_rrpgObjs.removeEventListenerById(self._e_event112);
        __o_rrpgObjs.removeEventListenerById(self._e_event111);
        __o_rrpgObjs.removeEventListenerById(self._e_event110);
        __o_rrpgObjs.removeEventListenerById(self._e_event109);
        __o_rrpgObjs.removeEventListenerById(self._e_event108);
        __o_rrpgObjs.removeEventListenerById(self._e_event107);
        __o_rrpgObjs.removeEventListenerById(self._e_event106);
        __o_rrpgObjs.removeEventListenerById(self._e_event105);
        __o_rrpgObjs.removeEventListenerById(self._e_event104);
        __o_rrpgObjs.removeEventListenerById(self._e_event103);
        __o_rrpgObjs.removeEventListenerById(self._e_event102);
        __o_rrpgObjs.removeEventListenerById(self._e_event101);
        __o_rrpgObjs.removeEventListenerById(self._e_event100);
        __o_rrpgObjs.removeEventListenerById(self._e_event99);
        __o_rrpgObjs.removeEventListenerById(self._e_event98);
        __o_rrpgObjs.removeEventListenerById(self._e_event97);
        __o_rrpgObjs.removeEventListenerById(self._e_event96);
        __o_rrpgObjs.removeEventListenerById(self._e_event95);
        __o_rrpgObjs.removeEventListenerById(self._e_event94);
        __o_rrpgObjs.removeEventListenerById(self._e_event93);
        __o_rrpgObjs.removeEventListenerById(self._e_event92);
        __o_rrpgObjs.removeEventListenerById(self._e_event91);
        __o_rrpgObjs.removeEventListenerById(self._e_event90);
        __o_rrpgObjs.removeEventListenerById(self._e_event89);
        __o_rrpgObjs.removeEventListenerById(self._e_event88);
        __o_rrpgObjs.removeEventListenerById(self._e_event87);
        __o_rrpgObjs.removeEventListenerById(self._e_event86);
        __o_rrpgObjs.removeEventListenerById(self._e_event85);
        __o_rrpgObjs.removeEventListenerById(self._e_event84);
        __o_rrpgObjs.removeEventListenerById(self._e_event83);
        __o_rrpgObjs.removeEventListenerById(self._e_event82);
        __o_rrpgObjs.removeEventListenerById(self._e_event81);
        __o_rrpgObjs.removeEventListenerById(self._e_event80);
        __o_rrpgObjs.removeEventListenerById(self._e_event79);
        __o_rrpgObjs.removeEventListenerById(self._e_event78);
        __o_rrpgObjs.removeEventListenerById(self._e_event77);
        __o_rrpgObjs.removeEventListenerById(self._e_event76);
        __o_rrpgObjs.removeEventListenerById(self._e_event75);
        __o_rrpgObjs.removeEventListenerById(self._e_event74);
        __o_rrpgObjs.removeEventListenerById(self._e_event73);
        __o_rrpgObjs.removeEventListenerById(self._e_event72);
        __o_rrpgObjs.removeEventListenerById(self._e_event71);
        __o_rrpgObjs.removeEventListenerById(self._e_event70);
        __o_rrpgObjs.removeEventListenerById(self._e_event69);
        __o_rrpgObjs.removeEventListenerById(self._e_event68);
        __o_rrpgObjs.removeEventListenerById(self._e_event67);
        __o_rrpgObjs.removeEventListenerById(self._e_event66);
        __o_rrpgObjs.removeEventListenerById(self._e_event65);
        __o_rrpgObjs.removeEventListenerById(self._e_event64);
        __o_rrpgObjs.removeEventListenerById(self._e_event63);
        __o_rrpgObjs.removeEventListenerById(self._e_event62);
        __o_rrpgObjs.removeEventListenerById(self._e_event61);
        __o_rrpgObjs.removeEventListenerById(self._e_event60);
        __o_rrpgObjs.removeEventListenerById(self._e_event59);
        __o_rrpgObjs.removeEventListenerById(self._e_event58);
        __o_rrpgObjs.removeEventListenerById(self._e_event57);
        __o_rrpgObjs.removeEventListenerById(self._e_event56);
        __o_rrpgObjs.removeEventListenerById(self._e_event55);
        __o_rrpgObjs.removeEventListenerById(self._e_event54);
        __o_rrpgObjs.removeEventListenerById(self._e_event53);
        __o_rrpgObjs.removeEventListenerById(self._e_event52);
        __o_rrpgObjs.removeEventListenerById(self._e_event51);
        __o_rrpgObjs.removeEventListenerById(self._e_event50);
        __o_rrpgObjs.removeEventListenerById(self._e_event49);
        __o_rrpgObjs.removeEventListenerById(self._e_event48);
        __o_rrpgObjs.removeEventListenerById(self._e_event47);
        __o_rrpgObjs.removeEventListenerById(self._e_event46);
        __o_rrpgObjs.removeEventListenerById(self._e_event45);
        __o_rrpgObjs.removeEventListenerById(self._e_event44);
        __o_rrpgObjs.removeEventListenerById(self._e_event43);
        __o_rrpgObjs.removeEventListenerById(self._e_event42);
        __o_rrpgObjs.removeEventListenerById(self._e_event41);
        __o_rrpgObjs.removeEventListenerById(self._e_event40);
        __o_rrpgObjs.removeEventListenerById(self._e_event39);
        __o_rrpgObjs.removeEventListenerById(self._e_event38);
        __o_rrpgObjs.removeEventListenerById(self._e_event37);
        __o_rrpgObjs.removeEventListenerById(self._e_event36);
        __o_rrpgObjs.removeEventListenerById(self._e_event35);
        __o_rrpgObjs.removeEventListenerById(self._e_event34);
        __o_rrpgObjs.removeEventListenerById(self._e_event33);
        __o_rrpgObjs.removeEventListenerById(self._e_event32);
        __o_rrpgObjs.removeEventListenerById(self._e_event31);
        __o_rrpgObjs.removeEventListenerById(self._e_event30);
        __o_rrpgObjs.removeEventListenerById(self._e_event29);
        __o_rrpgObjs.removeEventListenerById(self._e_event28);
        __o_rrpgObjs.removeEventListenerById(self._e_event27);
        __o_rrpgObjs.removeEventListenerById(self._e_event26);
        __o_rrpgObjs.removeEventListenerById(self._e_event25);
        __o_rrpgObjs.removeEventListenerById(self._e_event24);
        __o_rrpgObjs.removeEventListenerById(self._e_event23);
        __o_rrpgObjs.removeEventListenerById(self._e_event22);
        __o_rrpgObjs.removeEventListenerById(self._e_event21);
        __o_rrpgObjs.removeEventListenerById(self._e_event20);
        __o_rrpgObjs.removeEventListenerById(self._e_event19);
        __o_rrpgObjs.removeEventListenerById(self._e_event18);
        __o_rrpgObjs.removeEventListenerById(self._e_event17);
        __o_rrpgObjs.removeEventListenerById(self._e_event16);
        __o_rrpgObjs.removeEventListenerById(self._e_event15);
        __o_rrpgObjs.removeEventListenerById(self._e_event14);
        __o_rrpgObjs.removeEventListenerById(self._e_event13);
        __o_rrpgObjs.removeEventListenerById(self._e_event12);
        __o_rrpgObjs.removeEventListenerById(self._e_event11);
        __o_rrpgObjs.removeEventListenerById(self._e_event10);
        __o_rrpgObjs.removeEventListenerById(self._e_event9);
        __o_rrpgObjs.removeEventListenerById(self._e_event8);
        __o_rrpgObjs.removeEventListenerById(self._e_event7);
        __o_rrpgObjs.removeEventListenerById(self._e_event6);
        __o_rrpgObjs.removeEventListenerById(self._e_event5);
        __o_rrpgObjs.removeEventListenerById(self._e_event4);
        __o_rrpgObjs.removeEventListenerById(self._e_event3);
        __o_rrpgObjs.removeEventListenerById(self._e_event2);
        __o_rrpgObjs.removeEventListenerById(self._e_event1);
        __o_rrpgObjs.removeEventListenerById(self._e_event0);
    end;

    obj._oldLFMDestroy = obj.destroy;

    function obj:destroy() 
        self:_releaseEvents();

        if (self.handle ~= 0) and (self.setNodeDatabase ~= nil) then
          self:setNodeDatabase(nil);
        end;

        if self.edit77 ~= nil then self.edit77:destroy(); self.edit77 = nil; end;
        if self.edit47 ~= nil then self.edit47:destroy(); self.edit47 = nil; end;
        if self.edit200 ~= nil then self.edit200:destroy(); self.edit200 = nil; end;
        if self.edit119 ~= nil then self.edit119:destroy(); self.edit119 = nil; end;
        if self.label112 ~= nil then self.label112:destroy(); self.label112 = nil; end;
        if self.ROU_QUAD ~= nil then self.ROU_QUAD:destroy(); self.ROU_QUAD = nil; end;
        if self.edit95 ~= nil then self.edit95:destroy(); self.edit95 = nil; end;
        if self.rectangle71 ~= nil then self.rectangle71:destroy(); self.rectangle71 = nil; end;
        if self.edit163 ~= nil then self.edit163:destroy(); self.edit163 = nil; end;
        if self.edit153 ~= nil then self.edit153:destroy(); self.edit153 = nil; end;
        if self.rectangle82 ~= nil then self.rectangle82:destroy(); self.rectangle82 = nil; end;
        if self.layout70 ~= nil then self.layout70:destroy(); self.layout70 = nil; end;
        if self.SABEDORIA ~= nil then self.SABEDORIA:destroy(); self.SABEDORIA = nil; end;
        if self.rectangle90 ~= nil then self.rectangle90:destroy(); self.rectangle90 = nil; end;
        if self.edit49 ~= nil then self.edit49:destroy(); self.edit49 = nil; end;
        if self.Intuicao ~= nil then self.Intuicao:destroy(); self.Intuicao = nil; end;
        if self.rectangle37 ~= nil then self.rectangle37:destroy(); self.rectangle37 = nil; end;
        if self.Enganacao ~= nil then self.Enganacao:destroy(); self.Enganacao = nil; end;
        if self.label67 ~= nil then self.label67:destroy(); self.label67 = nil; end;
        if self.label118 ~= nil then self.label118:destroy(); self.label118 = nil; end;
        if self.checkBox1 ~= nil then self.checkBox1:destroy(); self.checkBox1 = nil; end;
        if self.APAN_QUAD ~= nil then self.APAN_QUAD:destroy(); self.APAN_QUAD = nil; end;
        if self.Concentracao ~= nil then self.Concentracao:destroy(); self.Concentracao = nil; end;
        if self.edit176 ~= nil then self.edit176:destroy(); self.edit176 = nil; end;
        if self.layout59 ~= nil then self.layout59:destroy(); self.layout59 = nil; end;
        if self.label69 ~= nil then self.label69:destroy(); self.label69 = nil; end;
        if self.edit60 ~= nil then self.edit60:destroy(); self.edit60 = nil; end;
        if self.dataLink5 ~= nil then self.dataLink5:destroy(); self.dataLink5 = nil; end;
        if self.rectangle106 ~= nil then self.rectangle106:destroy(); self.rectangle106 = nil; end;
        if self.rectangle110 ~= nil then self.rectangle110:destroy(); self.rectangle110 = nil; end;
        if self.label39 ~= nil then self.label39:destroy(); self.label39 = nil; end;
        if self.Furtividade ~= nil then self.Furtividade:destroy(); self.Furtividade = nil; end;
        if self.layout57 ~= nil then self.layout57:destroy(); self.layout57 = nil; end;
        if self.layout67 ~= nil then self.layout67:destroy(); self.layout67 = nil; end;
        if self.edit6 ~= nil then self.edit6:destroy(); self.edit6 = nil; end;
        if self.edit107 ~= nil then self.edit107:destroy(); self.edit107 = nil; end;
        if self.button3 ~= nil then self.button3:destroy(); self.button3 = nil; end;
        if self.image1 ~= nil then self.image1:destroy(); self.image1 = nil; end;
        if self.label40 ~= nil then self.label40:destroy(); self.label40 = nil; end;
        if self.rectangle63 ~= nil then self.rectangle63:destroy(); self.rectangle63 = nil; end;
        if self.button18 ~= nil then self.button18:destroy(); self.button18 = nil; end;
        if self.label33 ~= nil then self.label33:destroy(); self.label33 = nil; end;
        if self.layout15 ~= nil then self.layout15:destroy(); self.layout15 = nil; end;
        if self.linhaDefesasFeitico ~= nil then self.linhaDefesasFeitico:destroy(); self.linhaDefesasFeitico = nil; end;
        if self.DuracaoGradBadge ~= nil then self.DuracaoGradBadge:destroy(); self.DuracaoGradBadge = nil; end;
        if self.layout2 ~= nil then self.layout2:destroy(); self.layout2 = nil; end;
        if self.layout42 ~= nil then self.layout42:destroy(); self.layout42 = nil; end;
        if self.edit120 ~= nil then self.edit120:destroy(); self.edit120 = nil; end;
        if self.edit198 ~= nil then self.edit198:destroy(); self.edit198 = nil; end;
        if self.button16 ~= nil then self.button16:destroy(); self.button16 = nil; end;
        if self.button24 ~= nil then self.button24:destroy(); self.button24 = nil; end;
        if self.richEdit1 ~= nil then self.richEdit1:destroy(); self.richEdit1 = nil; end;
        if self.label127 ~= nil then self.label127:destroy(); self.label127 = nil; end;
        if self.label81 ~= nil then self.label81:destroy(); self.label81 = nil; end;
        if self.layout48 ~= nil then self.layout48:destroy(); self.layout48 = nil; end;
        if self.rectangle8 ~= nil then self.rectangle8:destroy(); self.rectangle8 = nil; end;
        if self.edit15 ~= nil then self.edit15:destroy(); self.edit15 = nil; end;
        if self.edit184 ~= nil then self.edit184:destroy(); self.edit184 = nil; end;
        if self.paineisTextoFeitico ~= nil then self.paineisTextoFeitico:destroy(); self.paineisTextoFeitico = nil; end;
        if self.edit192 ~= nil then self.edit192:destroy(); self.edit192 = nil; end;
        if self.edit149 ~= nil then self.edit149:destroy(); self.edit149 = nil; end;
        if self.layout88 ~= nil then self.layout88:destroy(); self.layout88 = nil; end;
        if self.layout96 ~= nil then self.layout96:destroy(); self.layout96 = nil; end;
        if self.label28 ~= nil then self.label28:destroy(); self.label28 = nil; end;
        if self.edit57 ~= nil then self.edit57:destroy(); self.edit57 = nil; end;
        if self.Fortitude ~= nil then self.Fortitude:destroy(); self.Fortitude = nil; end;
        if self.label100 ~= nil then self.label100:destroy(); self.label100 = nil; end;
        if self.label132 ~= nil then self.label132:destroy(); self.label132 = nil; end;
        if self.scrollBox1 ~= nil then self.scrollBox1:destroy(); self.scrollBox1 = nil; end;
        if self.rectangle2 ~= nil then self.rectangle2:destroy(); self.rectangle2 = nil; end;
        if self.label50 ~= nil then self.label50:destroy(); self.label50 = nil; end;
        if self.rectangle55 ~= nil then self.rectangle55:destroy(); self.rectangle55 = nil; end;
        if self.layout23 ~= nil then self.layout23:destroy(); self.layout23 = nil; end;
        if self.edit143 ~= nil then self.edit143:destroy(); self.edit143 = nil; end;
        if self.label146 ~= nil then self.label146:destroy(); self.label146 = nil; end;
        if self.layout104 ~= nil then self.layout104:destroy(); self.layout104 = nil; end;
        if self.rectangle27 ~= nil then self.rectangle27:destroy(); self.rectangle27 = nil; end;
        if self.rectangle17 ~= nil then self.rectangle17:destroy(); self.rectangle17 = nil; end;
        if self.label77 ~= nil then self.label77:destroy(); self.label77 = nil; end;
        if self.edit78 ~= nil then self.edit78:destroy(); self.edit78 = nil; end;
        if self.edit203 ~= nil then self.edit203:destroy(); self.edit203 = nil; end;
        if self.edit114 ~= nil then self.edit114:destroy(); self.edit114 = nil; end;
        if self.edit92 ~= nil then self.edit92:destroy(); self.edit92 = nil; end;
        if self.Atletismo ~= nil then self.Atletismo:destroy(); self.Atletismo = nil; end;
        if self.botaoTesteDano ~= nil then self.botaoTesteDano:destroy(); self.botaoTesteDano = nil; end;
        if self.edit164 ~= nil then self.edit164:destroy(); self.edit164 = nil; end;
        if self.edit156 ~= nil then self.edit156:destroy(); self.edit156 = nil; end;
        if self.rectangle19 ~= nil then self.rectangle19:destroy(); self.rectangle19 = nil; end;
        if self.label97 ~= nil then self.label97:destroy(); self.label97 = nil; end;
        if self.rectangle87 ~= nil then self.rectangle87:destroy(); self.rectangle87 = nil; end;
        if self.rectangle97 ~= nil then self.rectangle97:destroy(); self.rectangle97 = nil; end;
        if self.checkBox2 ~= nil then self.checkBox2:destroy(); self.checkBox2 = nil; end;
        if self.edit158 ~= nil then self.edit158:destroy(); self.edit158 = nil; end;
        if self.edit25 ~= nil then self.edit25:destroy(); self.edit25 = nil; end;
        if self.layout77 ~= nil then self.layout77:destroy(); self.layout77 = nil; end;
        if self.rectangle89 ~= nil then self.rectangle89:destroy(); self.rectangle89 = nil; end;
        if self.rectangle30 ~= nil then self.rectangle30:destroy(); self.rectangle30 = nil; end;
        if self.edit63 ~= nil then self.edit63:destroy(); self.edit63 = nil; end;
        if self.layout31 ~= nil then self.layout31:destroy(); self.layout31 = nil; end;
        if self.rectangle105 ~= nil then self.rectangle105:destroy(); self.rectangle105 = nil; end;
        if self.rectangle115 ~= nil then self.rectangle115:destroy(); self.rectangle115 = nil; end;
        if self.tab9 ~= nil then self.tab9:destroy(); self.tab9 = nil; end;
        if self.Iniciativa ~= nil then self.Iniciativa:destroy(); self.Iniciativa = nil; end;
        if self.layout50 ~= nil then self.layout50:destroy(); self.layout50 = nil; end;
        if self.edit5 ~= nil then self.edit5:destroy(); self.edit5 = nil; end;
        if self.edit104 ~= nil then self.edit104:destroy(); self.edit104 = nil; end;
        if self.edit69 ~= nil then self.edit69:destroy(); self.edit69 = nil; end;
        if self.dataLink2 ~= nil then self.dataLink2:destroy(); self.dataLink2 = nil; end;
        if self.layout62 ~= nil then self.layout62:destroy(); self.layout62 = nil; end;
        if self.image2 ~= nil then self.image2:destroy(); self.image2 = nil; end;
        if self.label43 ~= nil then self.label43:destroy(); self.label43 = nil; end;
        if self.tab7 ~= nil then self.tab7:destroy(); self.tab7 = nil; end;
        if self.label30 ~= nil then self.label30:destroy(); self.label30 = nil; end;
        if self.layout16 ~= nil then self.layout16:destroy(); self.layout16 = nil; end;
        if self.PASS_QUAD ~= nil then self.PASS_QUAD:destroy(); self.PASS_QUAD = nil; end;
        if self.edit39 ~= nil then self.edit39:destroy(); self.edit39 = nil; end;
        if self.button4 ~= nil then self.button4:destroy(); self.button4 = nil; end;
        if self.layout5 ~= nil then self.layout5:destroy(); self.layout5 = nil; end;
        if self.label49 ~= nil then self.label49:destroy(); self.label49 = nil; end;
        if self.edit18 ~= nil then self.edit18:destroy(); self.edit18 = nil; end;
        if self.button13 ~= nil then self.button13:destroy(); self.button13 = nil; end;
        if self.button23 ~= nil then self.button23:destroy(); self.button23 = nil; end;
        if self.edit37 ~= nil then self.edit37:destroy(); self.edit37 = nil; end;
        if self.label19 ~= nil then self.label19:destroy(); self.label19 = nil; end;
        if self.label124 ~= nil then self.label124:destroy(); self.label124 = nil; end;
        if self.rectangle ~= nil then self.rectangle:destroy(); self.rectangle = nil; end;
        if self.label5 ~= nil then self.label5:destroy(); self.label5 = nil; end;
        if self.PoderGradBadge ~= nil then self.PoderGradBadge:destroy(); self.PoderGradBadge = nil; end;
        if self.rectangle45 ~= nil then self.rectangle45:destroy(); self.rectangle45 = nil; end;
        if self.edit191 ~= nil then self.edit191:destroy(); self.edit191 = nil; end;
        if self.edit181 ~= nil then self.edit181:destroy(); self.edit181 = nil; end;
        if self.edit12 ~= nil then self.edit12:destroy(); self.edit12 = nil; end;
        if self.edit87 ~= nil then self.edit87:destroy(); self.edit87 = nil; end;
        if self.richEdit6 ~= nil then self.richEdit6:destroy(); self.richEdit6 = nil; end;
        if self.abaAnotacao3 ~= nil then self.abaAnotacao3:destroy(); self.abaAnotacao3 = nil; end;
        if self.label17 ~= nil then self.label17:destroy(); self.label17 = nil; end;
        if self.label27 ~= nil then self.label27:destroy(); self.label27 = nil; end;
        if self.edit54 ~= nil then self.edit54:destroy(); self.edit54 = nil; end;
        if self.VIGOR ~= nil then self.VIGOR:destroy(); self.VIGOR = nil; end;
        if self.label131 ~= nil then self.label131:destroy(); self.label131 = nil; end;
        if self.scrollBox4 ~= nil then self.scrollBox4:destroy(); self.scrollBox4 = nil; end;
        if self.rectangle7 ~= nil then self.rectangle7:destroy(); self.rectangle7 = nil; end;
        if self.label55 ~= nil then self.label55:destroy(); self.label55 = nil; end;
        if self.rectangle50 ~= nil then self.rectangle50:destroy(); self.rectangle50 = nil; end;
        if self.layout26 ~= nil then self.layout26:destroy(); self.layout26 = nil; end;
        if self.CorpoACorpo ~= nil then self.CorpoACorpo:destroy(); self.CorpoACorpo = nil; end;
        if self.edit136 ~= nil then self.edit136:destroy(); self.edit136 = nil; end;
        if self.edit140 ~= nil then self.edit140:destroy(); self.edit140 = nil; end;
        if self.layout81 ~= nil then self.layout81:destroy(); self.layout81 = nil; end;
        if self.layout91 ~= nil then self.layout91:destroy(); self.layout91 = nil; end;
        if self.Poder ~= nil then self.Poder:destroy(); self.Poder = nil; end;
        if self.Duracao ~= nil then self.Duracao:destroy(); self.Duracao = nil; end;
        if self.layout109 ~= nil then self.layout109:destroy(); self.layout109 = nil; end;
        if self.rectangle28 ~= nil then self.rectangle28:destroy(); self.rectangle28 = nil; end;
        if self.label74 ~= nil then self.label74:destroy(); self.label74 = nil; end;
        if self.edit113 ~= nil then self.edit113:destroy(); self.edit113 = nil; end;
        if self.layout28 ~= nil then self.layout28:destroy(); self.layout28 = nil; end;
        if self.label141 ~= nil then self.label141:destroy(); self.label141 = nil; end;
        if self.FeiticoVontade ~= nil then self.FeiticoVontade:destroy(); self.FeiticoVontade = nil; end;
        if self.Vontade ~= nil then self.Vontade:destroy(); self.Vontade = nil; end;
        if self.edit169 ~= nil then self.edit169:destroy(); self.edit169 = nil; end;
        if self.edit155 ~= nil then self.edit155:destroy(); self.edit155 = nil; end;
        if self.rectangle84 ~= nil then self.rectangle84:destroy(); self.rectangle84 = nil; end;
        if self.label90 ~= nil then self.label90:destroy(); self.label90 = nil; end;
        if self.GradGradBadge ~= nil then self.GradGradBadge:destroy(); self.GradGradBadge = nil; end;
        if self.edit73 ~= nil then self.edit73:destroy(); self.edit73 = nil; end;
        if self.edit43 ~= nil then self.edit43:destroy(); self.edit43 = nil; end;
        if self.edit204 ~= nil then self.edit204:destroy(); self.edit204 = nil; end;
        if self.Encantamentos ~= nil then self.Encantamentos:destroy(); self.Encantamentos = nil; end;
        if self.label116 ~= nil then self.label116:destroy(); self.label116 = nil; end;
        if self.edit99 ~= nil then self.edit99:destroy(); self.edit99 = nil; end;
        if self.rectangle75 ~= nil then self.rectangle75:destroy(); self.rectangle75 = nil; end;
        if self.Tratamento ~= nil then self.Tratamento:destroy(); self.Tratamento = nil; end;
        if self.edit20 ~= nil then self.edit20:destroy(); self.edit20 = nil; end;
        if self.layout74 ~= nil then self.layout74:destroy(); self.layout74 = nil; end;
        if self.layout112 ~= nil then self.layout112:destroy(); self.layout112 = nil; end;
        if self.Herbologia ~= nil then self.Herbologia:destroy(); self.Herbologia = nil; end;
        if self.rectangle33 ~= nil then self.rectangle33:destroy(); self.rectangle33 = nil; end;
        if self.label63 ~= nil then self.label63:destroy(); self.label63 = nil; end;
        if self.edit66 ~= nil then self.edit66:destroy(); self.edit66 = nil; end;
        if self.layout36 ~= nil then self.layout36:destroy(); self.layout36 = nil; end;
        if self.Area ~= nil then self.Area:destroy(); self.Area = nil; end;
        if self.rectangle108 ~= nil then self.rectangle108:destroy(); self.rectangle108 = nil; end;
        if self.edit172 ~= nil then self.edit172:destroy(); self.edit172 = nil; end;
        if self.rectangle39 ~= nil then self.rectangle39:destroy(); self.rectangle39 = nil; end;
        if self.layout61 ~= nil then self.layout61:destroy(); self.layout61 = nil; end;
        if self.edit101 ~= nil then self.edit101:destroy(); self.edit101 = nil; end;
        if self.button9 ~= nil then self.button9:destroy(); self.button9 = nil; end;
        if self.button33 ~= nil then self.button33:destroy(); self.button33 = nil; end;
        if self.dataLink1 ~= nil then self.dataLink1:destroy(); self.dataLink1 = nil; end;
        if self.rectangle102 ~= nil then self.rectangle102:destroy(); self.rectangle102 = nil; end;
        if self.label46 ~= nil then self.label46:destroy(); self.label46 = nil; end;
        if self.rectangle69 ~= nil then self.rectangle69:destroy(); self.rectangle69 = nil; end;
        if self.FeiticoAparar ~= nil then self.FeiticoAparar:destroy(); self.FeiticoAparar = nil; end;
        if self.FeiticoIniciativa ~= nil then self.FeiticoIniciativa:destroy(); self.FeiticoIniciativa = nil; end;
        if self.ContraFeitico ~= nil then self.ContraFeitico:destroy(); self.ContraFeitico = nil; end;
        if self.edit178 ~= nil then self.edit178:destroy(); self.edit178 = nil; end;
        if self.button7 ~= nil then self.button7:destroy(); self.button7 = nil; end;
        if self.layout8 ~= nil then self.layout8:destroy(); self.layout8 = nil; end;
        if self.rectangle48 ~= nil then self.rectangle48:destroy(); self.rectangle48 = nil; end;
        if self.painelFeiticos ~= nil then self.painelFeiticos:destroy(); self.painelFeiticos = nil; end;
        if self.rectangle67 ~= nil then self.rectangle67:destroy(); self.rectangle67 = nil; end;
        if self.layout11 ~= nil then self.layout11:destroy(); self.layout11 = nil; end;
        if self.label37 ~= nil then self.label37:destroy(); self.label37 = nil; end;
        if self.edit88 ~= nil then self.edit88:destroy(); self.edit88 = nil; end;
        if self.edit30 ~= nil then self.edit30:destroy(); self.edit30 = nil; end;
        if self.label121 ~= nil then self.label121:destroy(); self.label121 = nil; end;
        if self.colunaEfeito ~= nil then self.colunaEfeito:destroy(); self.colunaEfeito = nil; end;
        if self.rectangle42 ~= nil then self.rectangle42:destroy(); self.rectangle42 = nil; end;
        if self.layout46 ~= nil then self.layout46:destroy(); self.layout46 = nil; end;
        if self.edit124 ~= nil then self.edit124:destroy(); self.edit124 = nil; end;
        if self.button28 ~= nil then self.button28:destroy(); self.button28 = nil; end;
        if self.edit82 ~= nil then self.edit82:destroy(); self.edit82 = nil; end;
        if self.richEdit5 ~= nil then self.richEdit5:destroy(); self.richEdit5 = nil; end;
        if self.abaAnotacao6 ~= nil then self.abaAnotacao6:destroy(); self.abaAnotacao6 = nil; end;
        if self.label10 ~= nil then self.label10:destroy(); self.label10 = nil; end;
        if self.label22 ~= nil then self.label22:destroy(); self.label22 = nil; end;
        if self.edit59 ~= nil then self.edit59:destroy(); self.edit59 = nil; end;
        if self.Runas ~= nil then self.Runas:destroy(); self.Runas = nil; end;
        if self.Resistencia ~= nil then self.Resistencia:destroy(); self.Resistencia = nil; end;
        if self.label85 ~= nil then self.label85:destroy(); self.label85 = nil; end;
        if self.edit196 ~= nil then self.edit196:destroy(); self.edit196 = nil; end;
        if self.rectangle4 ~= nil then self.rectangle4:destroy(); self.rectangle4 = nil; end;
        if self.label56 ~= nil then self.label56:destroy(); self.label56 = nil; end;
        if self.edit188 ~= nil then self.edit188:destroy(); self.edit188 = nil; end;
        if self.layout25 ~= nil then self.layout25:destroy(); self.layout25 = nil; end;
        if self.edit145 ~= nil then self.edit145:destroy(); self.edit145 = nil; end;
        if self.edit131 ~= nil then self.edit131:destroy(); self.edit131 = nil; end;
        if self.layout84 ~= nil then self.layout84:destroy(); self.layout84 = nil; end;
        if self.layout92 ~= nil then self.layout92:destroy(); self.layout92 = nil; end;
        if self.edit53 ~= nil then self.edit53:destroy(); self.edit53 = nil; end;
        if self.label79 ~= nil then self.label79:destroy(); self.label79 = nil; end;
        if self.ATRA_QUAD ~= nil then self.ATRA_QUAD:destroy(); self.ATRA_QUAD = nil; end;
        if self.label104 ~= nil then self.label104:destroy(); self.label104 = nil; end;
        if self.label136 ~= nil then self.label136:destroy(); self.label136 = nil; end;
        if self.edit209 ~= nil then self.edit209:destroy(); self.edit209 = nil; end;
        if self.popUp ~= nil then self.popUp:destroy(); self.popUp = nil; end;
        if self.rectangle59 ~= nil then self.rectangle59:destroy(); self.rectangle59 = nil; end;
        if self.label142 ~= nil then self.label142:destroy(); self.label142 = nil; end;
        if self.dataLink11 ~= nil then self.dataLink11:destroy(); self.dataLink11 = nil; end;
        if self.layout98 ~= nil then self.layout98:destroy(); self.layout98 = nil; end;
        if self.layout100 ~= nil then self.layout100:destroy(); self.layout100 = nil; end;
        if self.rectangle99 ~= nil then self.rectangle99:destroy(); self.rectangle99 = nil; end;
        if self.rectangle23 ~= nil then self.rectangle23:destroy(); self.rectangle23 = nil; end;
        if self.rectangle13 ~= nil then self.rectangle13:destroy(); self.rectangle13 = nil; end;
        if self.label73 ~= nil then self.label73:destroy(); self.label73 = nil; end;
        if self.edit74 ~= nil then self.edit74:destroy(); self.edit74 = nil; end;
        if self.edit46 ~= nil then self.edit46:destroy(); self.edit46 = nil; end;
        if self.edit207 ~= nil then self.edit207:destroy(); self.edit207 = nil; end;
        if self.edit118 ~= nil then self.edit118:destroy(); self.edit118 = nil; end;
        if self.label111 ~= nil then self.label111:destroy(); self.label111 = nil; end;
        if self.edit96 ~= nil then self.edit96:destroy(); self.edit96 = nil; end;
        if self.rectangle70 ~= nil then self.rectangle70:destroy(); self.rectangle70 = nil; end;
        if self.edit160 ~= nil then self.edit160:destroy(); self.edit160 = nil; end;
        if self.DCAT ~= nil then self.DCAT:destroy(); self.DCAT = nil; end;
        if self.edit23 ~= nil then self.edit23:destroy(); self.edit23 = nil; end;
        if self.edit152 ~= nil then self.edit152:destroy(); self.edit152 = nil; end;
        if self.layout71 ~= nil then self.layout71:destroy(); self.layout71 = nil; end;
        if self.rectangle83 ~= nil then self.rectangle83:destroy(); self.rectangle83 = nil; end;
        if self.rectangle93 ~= nil then self.rectangle93:destroy(); self.rectangle93 = nil; end;
        if self.edit48 ~= nil then self.edit48:destroy(); self.edit48 = nil; end;
        if self.layout115 ~= nil then self.layout115:destroy(); self.layout115 = nil; end;
        if self.rectangle36 ~= nil then self.rectangle36:destroy(); self.rectangle36 = nil; end;
        if self.label66 ~= nil then self.label66:destroy(); self.label66 = nil; end;
        if self.edit29 ~= nil then self.edit29:destroy(); self.edit29 = nil; end;
        if self.tab10 ~= nil then self.tab10:destroy(); self.tab10 = nil; end;
        if self.FORCA ~= nil then self.FORCA:destroy(); self.FORCA = nil; end;
        if self.edit175 ~= nil then self.edit175:destroy(); self.edit175 = nil; end;
        if self.label68 ~= nil then self.label68:destroy(); self.label68 = nil; end;
        if self.button30 ~= nil then self.button30:destroy(); self.button30 = nil; end;
        if self.dataLink4 ~= nil then self.dataLink4:destroy(); self.dataLink4 = nil; end;
        if self.rectangle101 ~= nil then self.rectangle101:destroy(); self.rectangle101 = nil; end;
        if self.rectangle111 ~= nil then self.rectangle111:destroy(); self.rectangle111 = nil; end;
        if self.layout54 ~= nil then self.layout54:destroy(); self.layout54 = nil; end;
        if self.layout66 ~= nil then self.layout66:destroy(); self.layout66 = nil; end;
        if self.button2 ~= nil then self.button2:destroy(); self.button2 = nil; end;
        if self.cabecalhoFeitico ~= nil then self.cabecalhoFeitico:destroy(); self.cabecalhoFeitico = nil; end;
        if self.aqui ~= nil then self.aqui:destroy(); self.aqui = nil; end;
        if self.rectangle60 ~= nil then self.rectangle60:destroy(); self.rectangle60 = nil; end;
        if self.button19 ~= nil then self.button19:destroy(); self.button19 = nil; end;
        if self.layout12 ~= nil then self.layout12:destroy(); self.layout12 = nil; end;
        if self.label34 ~= nil then self.label34:destroy(); self.label34 = nil; end;
        if self.layout1 ~= nil then self.layout1:destroy(); self.layout1 = nil; end;
        if self.layout41 ~= nil then self.layout41:destroy(); self.layout41 = nil; end;
        if self.edit121 ~= nil then self.edit121:destroy(); self.edit121 = nil; end;
        if self.button17 ~= nil then self.button17:destroy(); self.button17 = nil; end;
        if self.button27 ~= nil then self.button27:destroy(); self.button27 = nil; end;
        if self.edit81 ~= nil then self.edit81:destroy(); self.edit81 = nil; end;
        if self.label21 ~= nil then self.label21:destroy(); self.label21 = nil; end;
        if self.label80 ~= nil then self.label80:destroy(); self.label80 = nil; end;
        if self.edit195 ~= nil then self.edit195:destroy(); self.edit195 = nil; end;
        if self.rectangle9 ~= nil then self.rectangle9:destroy(); self.rectangle9 = nil; end;
        if self.edit16 ~= nil then self.edit16:destroy(); self.edit16 = nil; end;
        if self.edit185 ~= nil then self.edit185:destroy(); self.edit185 = nil; end;
        if self.descricaoFeitico ~= nil then self.descricaoFeitico:destroy(); self.descricaoFeitico = nil; end;
        if self.layout87 ~= nil then self.layout87:destroy(); self.layout87 = nil; end;
        if self.layout97 ~= nil then self.layout97:destroy(); self.layout97 = nil; end;
        if self.edit50 ~= nil then self.edit50:destroy(); self.edit50 = nil; end;
        if self.label101 ~= nil then self.label101:destroy(); self.label101 = nil; end;
        if self.label135 ~= nil then self.label135:destroy(); self.label135 = nil; end;
        if self.rectangle3 ~= nil then self.rectangle3:destroy(); self.rectangle3 = nil; end;
        if self.Persuacao ~= nil then self.Persuacao:destroy(); self.Persuacao = nil; end;
        if self.label51 ~= nil then self.label51:destroy(); self.label51 = nil; end;
        if self.rectangle54 ~= nil then self.rectangle54:destroy(); self.rectangle54 = nil; end;
        if self.layout22 ~= nil then self.layout22:destroy(); self.layout22 = nil; end;
        if self.outrasPericias_record ~= nil then self.outrasPericias_record:destroy(); self.outrasPericias_record = nil; end;
        if self.label147 ~= nil then self.label147:destroy(); self.label147 = nil; end;
        if self.layout105 ~= nil then self.layout105:destroy(); self.layout105 = nil; end;
        if self.RangeGradBadge ~= nil then self.RangeGradBadge:destroy(); self.RangeGradBadge = nil; end;
        if self.rectangle24 ~= nil then self.rectangle24:destroy(); self.rectangle24 = nil; end;
        if self.rectangle16 ~= nil then self.rectangle16:destroy(); self.rectangle16 = nil; end;
        if self.label70 ~= nil then self.label70:destroy(); self.label70 = nil; end;
        if self.edit79 ~= nil then self.edit79:destroy(); self.edit79 = nil; end;
        if self.edit45 ~= nil then self.edit45:destroy(); self.edit45 = nil; end;
        if self.edit202 ~= nil then self.edit202:destroy(); self.edit202 = nil; end;
        if self.edit210 ~= nil then self.edit210:destroy(); self.edit210 = nil; end;
        if self.edit117 ~= nil then self.edit117:destroy(); self.edit117 = nil; end;
        if self.Percepcao ~= nil then self.Percepcao:destroy(); self.Percepcao = nil; end;
        if self.edit93 ~= nil then self.edit93:destroy(); self.edit93 = nil; end;
        if self.rectangle73 ~= nil then self.rectangle73:destroy(); self.rectangle73 = nil; end;
        if self.edit165 ~= nil then self.edit165:destroy(); self.edit165 = nil; end;
        if self.edit151 ~= nil then self.edit151:destroy(); self.edit151 = nil; end;
        if self.rectangle18 ~= nil then self.rectangle18:destroy(); self.rectangle18 = nil; end;
        if self.label94 ~= nil then self.label94:destroy(); self.label94 = nil; end;
        if self.rectangle80 ~= nil then self.rectangle80:destroy(); self.rectangle80 = nil; end;
        if self.rectangle96 ~= nil then self.rectangle96:destroy(); self.rectangle96 = nil; end;
        if self.painelBonusFeitico ~= nil then self.painelBonusFeitico:destroy(); self.painelBonusFeitico = nil; end;
        if self.label65 ~= nil then self.label65:destroy(); self.label65 = nil; end;
        if self.layout38 ~= nil then self.layout38:destroy(); self.layout38 = nil; end;
        if self.checkBox3 ~= nil then self.checkBox3:destroy(); self.checkBox3 = nil; end;
        if self.tabControl3 ~= nil then self.tabControl3:destroy(); self.tabControl3 = nil; end;
        if self.rectangle79 ~= nil then self.rectangle79:destroy(); self.rectangle79 = nil; end;
        if self.escola ~= nil then self.escola:destroy(); self.escola = nil; end;
        if self.edit24 ~= nil then self.edit24:destroy(); self.edit24 = nil; end;
        if self.Fadigado ~= nil then self.Fadigado:destroy(); self.Fadigado = nil; end;
        if self.edit62 ~= nil then self.edit62:destroy(); self.edit62 = nil; end;
        if self.layout32 ~= nil then self.layout32:destroy(); self.layout32 = nil; end;
        if self.rectangle104 ~= nil then self.rectangle104:destroy(); self.rectangle104 = nil; end;
        if self.layout51 ~= nil then self.layout51:destroy(); self.layout51 = nil; end;
        if self.layout65 ~= nil then self.layout65:destroy(); self.layout65 = nil; end;
        if self.edit4 ~= nil then self.edit4:destroy(); self.edit4 = nil; end;
        if self.edit105 ~= nil then self.edit105:destroy(); self.edit105 = nil; end;
        if self.edit68 ~= nil then self.edit68:destroy(); self.edit68 = nil; end;
        if self.label42 ~= nil then self.label42:destroy(); self.label42 = nil; end;
        if self.tab4 ~= nil then self.tab4:destroy(); self.tab4 = nil; end;
        if self.label31 ~= nil then self.label31:destroy(); self.label31 = nil; end;
        if self.layout17 ~= nil then self.layout17:destroy(); self.layout17 = nil; end;
        if self.AreaGradBadge ~= nil then self.AreaGradBadge:destroy(); self.AreaGradBadge = nil; end;
        if self.layout4 ~= nil then self.layout4:destroy(); self.layout4 = nil; end;
        if self.label48 ~= nil then self.label48:destroy(); self.label48 = nil; end;
        if self.edit122 ~= nil then self.edit122:destroy(); self.edit122 = nil; end;
        if self.edit19 ~= nil then self.edit19:destroy(); self.edit19 = nil; end;
        if self.button10 ~= nil then self.button10:destroy(); self.button10 = nil; end;
        if self.button22 ~= nil then self.button22:destroy(); self.button22 = nil; end;
        if self.edit34 ~= nil then self.edit34:destroy(); self.edit34 = nil; end;
        if self.DanoGradBadge ~= nil then self.DanoGradBadge:destroy(); self.DanoGradBadge = nil; end;
        if self.label125 ~= nil then self.label125:destroy(); self.label125 = nil; end;
        if self.label4 ~= nil then self.label4:destroy(); self.label4 = nil; end;
        if self.label83 ~= nil then self.label83:destroy(); self.label83 = nil; end;
        if self.rectangle46 ~= nil then self.rectangle46:destroy(); self.rectangle46 = nil; end;
        if self.edit190 ~= nil then self.edit190:destroy(); self.edit190 = nil; end;
        if self.edit182 ~= nil then self.edit182:destroy(); self.edit182 = nil; end;
        if self.edit13 ~= nil then self.edit13:destroy(); self.edit13 = nil; end;
        if self.edit86 ~= nil then self.edit86:destroy(); self.edit86 = nil; end;
        if self.abaAnotacao2 ~= nil then self.abaAnotacao2:destroy(); self.abaAnotacao2 = nil; end;
        if self.label14 ~= nil then self.label14:destroy(); self.label14 = nil; end;
        if self.label26 ~= nil then self.label26:destroy(); self.label26 = nil; end;
        if self.edit55 ~= nil then self.edit55:destroy(); self.edit55 = nil; end;
        if self.CriaturasMagicas ~= nil then self.CriaturasMagicas:destroy(); self.CriaturasMagicas = nil; end;
        if self.PRESENCA ~= nil then self.PRESENCA:destroy(); self.PRESENCA = nil; end;
        if self.label102 ~= nil then self.label102:destroy(); self.label102 = nil; end;
        if self.label130 ~= nil then self.label130:destroy(); self.label130 = nil; end;
        if self.label52 ~= nil then self.label52:destroy(); self.label52 = nil; end;
        if self.rectangle53 ~= nil then self.rectangle53:destroy(); self.rectangle53 = nil; end;
        if self.layout21 ~= nil then self.layout21:destroy(); self.layout21 = nil; end;
        if self.edit141 ~= nil then self.edit141:destroy(); self.edit141 = nil; end;
        if self.edit135 ~= nil then self.edit135:destroy(); self.edit135 = nil; end;
        if self.layout80 ~= nil then self.layout80:destroy(); self.layout80 = nil; end;
        if self.layout106 ~= nil then self.layout106:destroy(); self.layout106 = nil; end;
        if self.label148 ~= nil then self.label148:destroy(); self.label148 = nil; end;
        if self.abaAnotacao8 ~= nil then self.abaAnotacao8:destroy(); self.abaAnotacao8 = nil; end;
        if self.rectangle29 ~= nil then self.rectangle29:destroy(); self.rectangle29 = nil; end;
        if self.rectangle15 ~= nil then self.rectangle15:destroy(); self.rectangle15 = nil; end;
        if self.label75 ~= nil then self.label75:destroy(); self.label75 = nil; end;
        if self.edit112 ~= nil then self.edit112:destroy(); self.edit112 = nil; end;
        if self.edit90 ~= nil then self.edit90:destroy(); self.edit90 = nil; end;
        if self.CD ~= nil then self.CD:destroy(); self.CD = nil; end;
        if self.kekzin ~= nil then self.kekzin:destroy(); self.kekzin = nil; end;
        if self.edit166 ~= nil then self.edit166:destroy(); self.edit166 = nil; end;
        if self.edit154 ~= nil then self.edit154:destroy(); self.edit154 = nil; end;
        if self.rectangle85 ~= nil then self.rectangle85:destroy(); self.rectangle85 = nil; end;
        if self.label91 ~= nil then self.label91:destroy(); self.label91 = nil; end;
        if self.rectangle95 ~= nil then self.rectangle95:destroy(); self.rectangle95 = nil; end;
        if self.edit70 ~= nil then self.edit70:destroy(); self.edit70 = nil; end;
        if self.edit42 ~= nil then self.edit42:destroy(); self.edit42 = nil; end;
        if self.label115 ~= nil then self.label115:destroy(); self.label115 = nil; end;
        if self.checkBox4 ~= nil then self.checkBox4:destroy(); self.checkBox4 = nil; end;
        if self.rectangle74 ~= nil then self.rectangle74:destroy(); self.rectangle74 = nil; end;
        if self.edit27 ~= nil then self.edit27:destroy(); self.edit27 = nil; end;
        if self.layout75 ~= nil then self.layout75:destroy(); self.layout75 = nil; end;
        if self.Atualidades ~= nil then self.Atualidades:destroy(); self.Atualidades = nil; end;
        if self.layout111 ~= nil then self.layout111:destroy(); self.layout111 = nil; end;
        if self.rectangle32 ~= nil then self.rectangle32:destroy(); self.rectangle32 = nil; end;
        if self.label62 ~= nil then self.label62:destroy(); self.label62 = nil; end;
        if self.edit9 ~= nil then self.edit9:destroy(); self.edit9 = nil; end;
        if self.edit108 ~= nil then self.edit108:destroy(); self.edit108 = nil; end;
        if self.edit65 ~= nil then self.edit65:destroy(); self.edit65 = nil; end;
        if self.layout37 ~= nil then self.layout37:destroy(); self.layout37 = nil; end;
        if self.VeiculosMagicos ~= nil then self.VeiculosMagicos:destroy(); self.VeiculosMagicos = nil; end;
        if self.efeitoFeitico ~= nil then self.efeitoFeitico:destroy(); self.efeitoFeitico = nil; end;
        if self.DEFE_QUAD ~= nil then self.DEFE_QUAD:destroy(); self.DEFE_QUAD = nil; end;
        if self.ANTE_QUAD ~= nil then self.ANTE_QUAD:destroy(); self.ANTE_QUAD = nil; end;
        if self.edit171 ~= nil then self.edit171:destroy(); self.edit171 = nil; end;
        if self.rectangle38 ~= nil then self.rectangle38:destroy(); self.rectangle38 = nil; end;
        if self.layout52 ~= nil then self.layout52:destroy(); self.layout52 = nil; end;
        if self.layout60 ~= nil then self.layout60:destroy(); self.layout60 = nil; end;
        if self.edit3 ~= nil then self.edit3:destroy(); self.edit3 = nil; end;
        if self.edit102 ~= nil then self.edit102:destroy(); self.edit102 = nil; end;
        if self.button8 ~= nil then self.button8:destroy(); self.button8 = nil; end;
        if self.label45 ~= nil then self.label45:destroy(); self.label45 = nil; end;
        if self.tab1 ~= nil then self.tab1:destroy(); self.tab1 = nil; end;
        if self.layout18 ~= nil then self.layout18:destroy(); self.layout18 = nil; end;
        if self.label128 ~= nil then self.label128:destroy(); self.label128 = nil; end;
        if self.label9 ~= nil then self.label9:destroy(); self.label9 = nil; end;
        if self.button6 ~= nil then self.button6:destroy(); self.button6 = nil; end;
        if self.layout7 ~= nil then self.layout7:destroy(); self.layout7 = nil; end;
        if self.rectangle49 ~= nil then self.rectangle49:destroy(); self.rectangle49 = nil; end;
        if self.rectangle64 ~= nil then self.rectangle64:destroy(); self.rectangle64 = nil; end;
        if self.button21 ~= nil then self.button21:destroy(); self.button21 = nil; end;
        if self.edit31 ~= nil then self.edit31:destroy(); self.edit31 = nil; end;
        if self.label122 ~= nil then self.label122:destroy(); self.label122 = nil; end;
        if self.Frustrado ~= nil then self.Frustrado:destroy(); self.Frustrado = nil; end;
        if self.label7 ~= nil then self.label7:destroy(); self.label7 = nil; end;
        if self.rectangle43 ~= nil then self.rectangle43:destroy(); self.rectangle43 = nil; end;
        if self.layout45 ~= nil then self.layout45:destroy(); self.layout45 = nil; end;
        if self.edit125 ~= nil then self.edit125:destroy(); self.edit125 = nil; end;
        if self.edit10 ~= nil then self.edit10:destroy(); self.edit10 = nil; end;
        if self.tipo ~= nil then self.tipo:destroy(); self.tipo = nil; end;
        if self.edit85 ~= nil then self.edit85:destroy(); self.edit85 = nil; end;
        if self.richEdit4 ~= nil then self.richEdit4:destroy(); self.richEdit4 = nil; end;
        if self.abaAnotacao5 ~= nil then self.abaAnotacao5:destroy(); self.abaAnotacao5 = nil; end;
        if self.label11 ~= nil then self.label11:destroy(); self.label11 = nil; end;
        if self.label25 ~= nil then self.label25:destroy(); self.label25 = nil; end;
        if self.label84 ~= nil then self.label84:destroy(); self.label84 = nil; end;
        if self.rectangle5 ~= nil then self.rectangle5:destroy(); self.rectangle5 = nil; end;
        if self.label57 ~= nil then self.label57:destroy(); self.label57 = nil; end;
        if self.edit189 ~= nil then self.edit189:destroy(); self.edit189 = nil; end;
        if self.layout24 ~= nil then self.layout24:destroy(); self.layout24 = nil; end;
        if self.edit146 ~= nil then self.edit146:destroy(); self.edit146 = nil; end;
        if self.edit130 ~= nil then self.edit130:destroy(); self.edit130 = nil; end;
        if self.layout83 ~= nil then self.layout83:destroy(); self.layout83 = nil; end;
        if self.layout93 ~= nil then self.layout93:destroy(); self.layout93 = nil; end;
        if self.FeiticoReflexo ~= nil then self.FeiticoReflexo:destroy(); self.FeiticoReflexo = nil; end;
        if self.label105 ~= nil then self.label105:destroy(); self.label105 = nil; end;
        if self.label139 ~= nil then self.label139:destroy(); self.label139 = nil; end;
        if self.edit208 ~= nil then self.edit208:destroy(); self.edit208 = nil; end;
        if self.version ~= nil then self.version:destroy(); self.version = nil; end;
        if self.edit111 ~= nil then self.edit111:destroy(); self.edit111 = nil; end;
        if self.rectangle58 ~= nil then self.rectangle58:destroy(); self.rectangle58 = nil; end;
        if self.colunaDescricao ~= nil then self.colunaDescricao:destroy(); self.colunaDescricao = nil; end;
        if self.label143 ~= nil then self.label143:destroy(); self.label143 = nil; end;
        if self.layout99 ~= nil then self.layout99:destroy(); self.layout99 = nil; end;
        if self.layout101 ~= nil then self.layout101:destroy(); self.layout101 = nil; end;
        if self.rectangle98 ~= nil then self.rectangle98:destroy(); self.rectangle98 = nil; end;
        if self.rectangle20 ~= nil then self.rectangle20:destroy(); self.rectangle20 = nil; end;
        if self.rectangle12 ~= nil then self.rectangle12:destroy(); self.rectangle12 = nil; end;
        if self.label92 ~= nil then self.label92:destroy(); self.label92 = nil; end;
        if self.layout78 ~= nil then self.layout78:destroy(); self.layout78 = nil; end;
        if self.edit75 ~= nil then self.edit75:destroy(); self.edit75 = nil; end;
        if self.edit41 ~= nil then self.edit41:destroy(); self.edit41 = nil; end;
        if self.edit206 ~= nil then self.edit206:destroy(); self.edit206 = nil; end;
        if self.label110 ~= nil then self.label110:destroy(); self.label110 = nil; end;
        if self.Adivinhacao ~= nil then self.Adivinhacao:destroy(); self.Adivinhacao = nil; end;
        if self.edit97 ~= nil then self.edit97:destroy(); self.edit97 = nil; end;
        if self.rectangle77 ~= nil then self.rectangle77:destroy(); self.rectangle77 = nil; end;
        if self.REBA_QUAD ~= nil then self.REBA_QUAD:destroy(); self.REBA_QUAD = nil; end;
        if self.edit161 ~= nil then self.edit161:destroy(); self.edit161 = nil; end;
        if self.edit22 ~= nil then self.edit22:destroy(); self.edit22 = nil; end;
        if self.label98 ~= nil then self.label98:destroy(); self.label98 = nil; end;
        if self.layout72 ~= nil then self.layout72:destroy(); self.layout72 = nil; end;
        if self.rectangle92 ~= nil then self.rectangle92:destroy(); self.rectangle92 = nil; end;
        if self.layout114 ~= nil then self.layout114:destroy(); self.layout114 = nil; end;
        if self.rectangle35 ~= nil then self.rectangle35:destroy(); self.rectangle35 = nil; end;
        if self.label61 ~= nil then self.label61:destroy(); self.label61 = nil; end;
        if self.layout34 ~= nil then self.layout34:destroy(); self.layout34 = nil; end;
        if self.edit28 ~= nil then self.edit28:destroy(); self.edit28 = nil; end;
        if self.edit174 ~= nil then self.edit174:destroy(); self.edit174 = nil; end;
        if self.button31 ~= nil then self.button31:destroy(); self.button31 = nil; end;
        if self.form1 ~= nil then self.form1:destroy(); self.form1 = nil; end;
        if self.dataLink7 ~= nil then self.dataLink7:destroy(); self.dataLink7 = nil; end;
        if self.Grad ~= nil then self.Grad:destroy(); self.Grad = nil; end;
        if self.rectangle100 ~= nil then self.rectangle100:destroy(); self.rectangle100 = nil; end;
        if self.rectangle112 ~= nil then self.rectangle112:destroy(); self.rectangle112 = nil; end;
        if self.tab2 ~= nil then self.tab2:destroy(); self.tab2 = nil; end;
        if self.AGILIDADE ~= nil then self.AGILIDADE:destroy(); self.AGILIDADE = nil; end;
        if self.layout55 ~= nil then self.layout55:destroy(); self.layout55 = nil; end;
        if self.layout69 ~= nil then self.layout69:destroy(); self.layout69 = nil; end;
        if self.button1 ~= nil then self.button1:destroy(); self.button1 = nil; end;
        if self.dataLink9 ~= nil then self.dataLink9:destroy(); self.dataLink9 = nil; end;
        if self.edit128 ~= nil then self.edit128:destroy(); self.edit128 = nil; end;
        if self.rectangle61 ~= nil then self.rectangle61:destroy(); self.rectangle61 = nil; end;
        if self.layout13 ~= nil then self.layout13:destroy(); self.layout13 = nil; end;
        if self.label35 ~= nil then self.label35:destroy(); self.label35 = nil; end;
        if self.edit32 ~= nil then self.edit32:destroy(); self.edit32 = nil; end;
        if self.label89 ~= nil then self.label89:destroy(); self.label89 = nil; end;
        if self.rectangle40 ~= nil then self.rectangle40:destroy(); self.rectangle40 = nil; end;
        if self.layout40 ~= nil then self.layout40:destroy(); self.layout40 = nil; end;
        if self.edit126 ~= nil then self.edit126:destroy(); self.edit126 = nil; end;
        if self.button14 ~= nil then self.button14:destroy(); self.button14 = nil; end;
        if self.button26 ~= nil then self.button26:destroy(); self.button26 = nil; end;
        if self.edit80 ~= nil then self.edit80:destroy(); self.edit80 = nil; end;
        if self.Acrobacia ~= nil then self.Acrobacia:destroy(); self.Acrobacia = nil; end;
        if self.richEdit3 ~= nil then self.richEdit3:destroy(); self.richEdit3 = nil; end;
        if self.label12 ~= nil then self.label12:destroy(); self.label12 = nil; end;
        if self.label20 ~= nil then self.label20:destroy(); self.label20 = nil; end;
        if self.label87 ~= nil then self.label87:destroy(); self.label87 = nil; end;
        if self.label108 ~= nil then self.label108:destroy(); self.label108 = nil; end;
        if self.edit194 ~= nil then self.edit194:destroy(); self.edit194 = nil; end;
        if self.label58 ~= nil then self.label58:destroy(); self.label58 = nil; end;
        if self.edit17 ~= nil then self.edit17:destroy(); self.edit17 = nil; end;
        if self.edit186 ~= nil then self.edit186:destroy(); self.edit186 = nil; end;
        if self.abasAnotacoes ~= nil then self.abasAnotacoes:destroy(); self.abasAnotacoes = nil; end;
        if self.edit133 ~= nil then self.edit133:destroy(); self.edit133 = nil; end;
        if self.layout86 ~= nil then self.layout86:destroy(); self.layout86 = nil; end;
        if self.layout94 ~= nil then self.layout94:destroy(); self.layout94 = nil; end;
        if self.edit51 ~= nil then self.edit51:destroy(); self.edit51 = nil; end;
        if self.botaoTesteEfeito ~= nil then self.botaoTesteEfeito:destroy(); self.botaoTesteEfeito = nil; end;
        if self.LUTA ~= nil then self.LUTA:destroy(); self.LUTA = nil; end;
        if self.label106 ~= nil then self.label106:destroy(); self.label106 = nil; end;
        if self.label134 ~= nil then self.label134:destroy(); self.label134 = nil; end;
        if self.scrollBox3 ~= nil then self.scrollBox3:destroy(); self.scrollBox3 = nil; end;
        if self.Tiltado ~= nil then self.Tiltado:destroy(); self.Tiltado = nil; end;
        if self.Investigacao ~= nil then self.Investigacao:destroy(); self.Investigacao = nil; end;
        if self.rectangle57 ~= nil then self.rectangle57:destroy(); self.rectangle57 = nil; end;
        if self.edit139 ~= nil then self.edit139:destroy(); self.edit139 = nil; end;
        if self.label144 ~= nil then self.label144:destroy(); self.label144 = nil; end;
        if self.VEL_QUAD ~= nil then self.VEL_QUAD:destroy(); self.VEL_QUAD = nil; end;
        if self.layout102 ~= nil then self.layout102:destroy(); self.layout102 = nil; end;
        if self.rectangle25 ~= nil then self.rectangle25:destroy(); self.rectangle25 = nil; end;
        if self.rectangle11 ~= nil then self.rectangle11:destroy(); self.rectangle11 = nil; end;
        if self.label71 ~= nil then self.label71:destroy(); self.label71 = nil; end;
        if self.edit76 ~= nil then self.edit76:destroy(); self.edit76 = nil; end;
        if self.edit44 ~= nil then self.edit44:destroy(); self.edit44 = nil; end;
        if self.edit201 ~= nil then self.edit201:destroy(); self.edit201 = nil; end;
        if self.edit211 ~= nil then self.edit211:destroy(); self.edit211 = nil; end;
        if self.edit116 ~= nil then self.edit116:destroy(); self.edit116 = nil; end;
        if self.label113 ~= nil then self.label113:destroy(); self.label113 = nil; end;
        if self.Dano ~= nil then self.Dano:destroy(); self.Dano = nil; end;
        if self.edit94 ~= nil then self.edit94:destroy(); self.edit94 = nil; end;
        if self.rectangle72 ~= nil then self.rectangle72:destroy(); self.rectangle72 = nil; end;
        if self.edit162 ~= nil then self.edit162:destroy(); self.edit162 = nil; end;
        if self.edit150 ~= nil then self.edit150:destroy(); self.edit150 = nil; end;
        if self.rectangle81 ~= nil then self.rectangle81:destroy(); self.rectangle81 = nil; end;
        if self.label95 ~= nil then self.label95:destroy(); self.label95 = nil; end;
        if self.rectangle91 ~= nil then self.rectangle91:destroy(); self.rectangle91 = nil; end;
        if self.label64 ~= nil then self.label64:destroy(); self.label64 = nil; end;
        if self.label119 ~= nil then self.label119:destroy(); self.label119 = nil; end;
        if self.layout39 ~= nil then self.layout39:destroy(); self.layout39 = nil; end;
        if self.tabControl2 ~= nil then self.tabControl2:destroy(); self.tabControl2 = nil; end;
        if self.rectangle78 ~= nil then self.rectangle78:destroy(); self.rectangle78 = nil; end;
        if self.edit177 ~= nil then self.edit177:destroy(); self.edit177 = nil; end;
        if self.Azaracao ~= nil then self.Azaracao:destroy(); self.Azaracao = nil; end;
        if self.layout58 ~= nil then self.layout58:destroy(); self.layout58 = nil; end;
        if self.edit61 ~= nil then self.edit61:destroy(); self.edit61 = nil; end;
        if self.layout33 ~= nil then self.layout33:destroy(); self.layout33 = nil; end;
        if self.rectangle107 ~= nil then self.rectangle107:destroy(); self.rectangle107 = nil; end;
        if self.label38 ~= nil then self.label38:destroy(); self.label38 = nil; end;
        if self.layout56 ~= nil then self.layout56:destroy(); self.layout56 = nil; end;
        if self.layout64 ~= nil then self.layout64:destroy(); self.layout64 = nil; end;
        if self.edit7 ~= nil then self.edit7:destroy(); self.edit7 = nil; end;
        if self.edit106 ~= nil then self.edit106:destroy(); self.edit106 = nil; end;
        if self.label41 ~= nil then self.label41:destroy(); self.label41 = nil; end;
        if self.tab5 ~= nil then self.tab5:destroy(); self.tab5 = nil; end;
        if self.rectangle62 ~= nil then self.rectangle62:destroy(); self.rectangle62 = nil; end;
        if self.label32 ~= nil then self.label32:destroy(); self.label32 = nil; end;
        if self.layout14 ~= nil then self.layout14:destroy(); self.layout14 = nil; end;
        if self.layout3 ~= nil then self.layout3:destroy(); self.layout3 = nil; end;
        if self.layout43 ~= nil then self.layout43:destroy(); self.layout43 = nil; end;
        if self.edit123 ~= nil then self.edit123:destroy(); self.edit123 = nil; end;
        if self.edit199 ~= nil then self.edit199:destroy(); self.edit199 = nil; end;
        if self.button11 ~= nil then self.button11:destroy(); self.button11 = nil; end;
        if self.button25 ~= nil then self.button25:destroy(); self.button25 = nil; end;
        if self.edit35 ~= nil then self.edit35:destroy(); self.edit35 = nil; end;
        if self.label126 ~= nil then self.label126:destroy(); self.label126 = nil; end;
        if self.label82 ~= nil then self.label82:destroy(); self.label82 = nil; end;
        if self.rectangle47 ~= nil then self.rectangle47:destroy(); self.rectangle47 = nil; end;
        if self.layout49 ~= nil then self.layout49:destroy(); self.layout49 = nil; end;
        if self.edit183 ~= nil then self.edit183:destroy(); self.edit183 = nil; end;
        if self.edit14 ~= nil then self.edit14:destroy(); self.edit14 = nil; end;
        if self.edit193 ~= nil then self.edit193:destroy(); self.edit193 = nil; end;
        if self.richEdit8 ~= nil then self.richEdit8:destroy(); self.richEdit8 = nil; end;
        if self.colunaTestesBonus ~= nil then self.colunaTestesBonus:destroy(); self.colunaTestesBonus = nil; end;
        if self.edit148 ~= nil then self.edit148:destroy(); self.edit148 = nil; end;
        if self.layout89 ~= nil then self.layout89:destroy(); self.layout89 = nil; end;
        if self.label15 ~= nil then self.label15:destroy(); self.label15 = nil; end;
        if self.label29 ~= nil then self.label29:destroy(); self.label29 = nil; end;
        if self.abaAnotacao1 ~= nil then self.abaAnotacao1:destroy(); self.abaAnotacao1 = nil; end;
        if self.edit56 ~= nil then self.edit56:destroy(); self.edit56 = nil; end;
        if self.label103 ~= nil then self.label103:destroy(); self.label103 = nil; end;
        if self.label133 ~= nil then self.label133:destroy(); self.label133 = nil; end;
        if self.rectangle1 ~= nil then self.rectangle1:destroy(); self.rectangle1 = nil; end;
        if self.label53 ~= nil then self.label53:destroy(); self.label53 = nil; end;
        if self.rectangle52 ~= nil then self.rectangle52:destroy(); self.rectangle52 = nil; end;
        if self.layout20 ~= nil then self.layout20:destroy(); self.layout20 = nil; end;
        if self.edit142 ~= nil then self.edit142:destroy(); self.edit142 = nil; end;
        if self.edit134 ~= nil then self.edit134:destroy(); self.edit134 = nil; end;
        if self.label149 ~= nil then self.label149:destroy(); self.label149 = nil; end;
        if self.layout107 ~= nil then self.layout107:destroy(); self.layout107 = nil; end;
        if self.DESTREZA ~= nil then self.DESTREZA:destroy(); self.DESTREZA = nil; end;
        if self.rectangle26 ~= nil then self.rectangle26:destroy(); self.rectangle26 = nil; end;
        if self.rectangle14 ~= nil then self.rectangle14:destroy(); self.rectangle14 = nil; end;
        if self.label76 ~= nil then self.label76:destroy(); self.label76 = nil; end;
        if self.edit212 ~= nil then self.edit212:destroy(); self.edit212 = nil; end;
        if self.edit115 ~= nil then self.edit115:destroy(); self.edit115 = nil; end;
        if self.edit91 ~= nil then self.edit91:destroy(); self.edit91 = nil; end;
        if self.FeiticoResistencia ~= nil then self.FeiticoResistencia:destroy(); self.FeiticoResistencia = nil; end;
        if self.edit167 ~= nil then self.edit167:destroy(); self.edit167 = nil; end;
        if self.edit157 ~= nil then self.edit157:destroy(); self.edit157 = nil; end;
        if self.rectangle86 ~= nil then self.rectangle86:destroy(); self.rectangle86 = nil; end;
        if self.label96 ~= nil then self.label96:destroy(); self.label96 = nil; end;
        if self.rectangle94 ~= nil then self.rectangle94:destroy(); self.rectangle94 = nil; end;
        if self.edit71 ~= nil then self.edit71:destroy(); self.edit71 = nil; end;
        if self.Range ~= nil then self.Range:destroy(); self.Range = nil; end;
        if self.label114 ~= nil then self.label114:destroy(); self.label114 = nil; end;
        if self.FeiticoFortitude ~= nil then self.FeiticoFortitude:destroy(); self.FeiticoFortitude = nil; end;
        if self.tabControl1 ~= nil then self.tabControl1:destroy(); self.tabControl1 = nil; end;
        if self.edit159 ~= nil then self.edit159:destroy(); self.edit159 = nil; end;
        if self.edit26 ~= nil then self.edit26:destroy(); self.edit26 = nil; end;
        if self.layout76 ~= nil then self.layout76:destroy(); self.layout76 = nil; end;
        if self.rectangle88 ~= nil then self.rectangle88:destroy(); self.rectangle88 = nil; end;
        if self.testesFeitico ~= nil then self.testesFeitico:destroy(); self.testesFeitico = nil; end;
        if self.layout110 ~= nil then self.layout110:destroy(); self.layout110 = nil; end;
        if self.rectangle31 ~= nil then self.rectangle31:destroy(); self.rectangle31 = nil; end;
        if self.edit8 ~= nil then self.edit8:destroy(); self.edit8 = nil; end;
        if self.INTELIGENCIA ~= nil then self.INTELIGENCIA:destroy(); self.INTELIGENCIA = nil; end;
        if self.edit64 ~= nil then self.edit64:destroy(); self.edit64 = nil; end;
        if self.layout30 ~= nil then self.layout30:destroy(); self.layout30 = nil; end;
        if self.edit109 ~= nil then self.edit109:destroy(); self.edit109 = nil; end;
        if self.rectangle114 ~= nil then self.rectangle114:destroy(); self.rectangle114 = nil; end;
        if self.tab8 ~= nil then self.tab8:destroy(); self.tab8 = nil; end;
        if self.resumoTalentos ~= nil then self.resumoTalentos:destroy(); self.resumoTalentos = nil; end;
        if self.edit170 ~= nil then self.edit170:destroy(); self.edit170 = nil; end;
        if self.layout53 ~= nil then self.layout53:destroy(); self.layout53 = nil; end;
        if self.layout63 ~= nil then self.layout63:destroy(); self.layout63 = nil; end;
        if self.edit2 ~= nil then self.edit2:destroy(); self.edit2 = nil; end;
        if self.edit103 ~= nil then self.edit103:destroy(); self.edit103 = nil; end;
        if self.Feiticos ~= nil then self.Feiticos:destroy(); self.Feiticos = nil; end;
        if self.dataLink3 ~= nil then self.dataLink3:destroy(); self.dataLink3 = nil; end;
        if self.label44 ~= nil then self.label44:destroy(); self.label44 = nil; end;
        if self.tab6 ~= nil then self.tab6:destroy(); self.tab6 = nil; end;
        if self.layout19 ~= nil then self.layout19:destroy(); self.layout19 = nil; end;
        if self.edit38 ~= nil then self.edit38:destroy(); self.edit38 = nil; end;
        if self.label129 ~= nil then self.label129:destroy(); self.label129 = nil; end;
        if self.label8 ~= nil then self.label8:destroy(); self.label8 = nil; end;
        if self.button5 ~= nil then self.button5:destroy(); self.button5 = nil; end;
        if self.layout6 ~= nil then self.layout6:destroy(); self.layout6 = nil; end;
        if self.rectangle65 ~= nil then self.rectangle65:destroy(); self.rectangle65 = nil; end;
        if self.button12 ~= nil then self.button12:destroy(); self.button12 = nil; end;
        if self.button20 ~= nil then self.button20:destroy(); self.button20 = nil; end;
        if self.Intimidacao ~= nil then self.Intimidacao:destroy(); self.Intimidacao = nil; end;
        if self.edit36 ~= nil then self.edit36:destroy(); self.edit36 = nil; end;
        if self.label150 ~= nil then self.label150:destroy(); self.label150 = nil; end;
        if self.label18 ~= nil then self.label18:destroy(); self.label18 = nil; end;
        if self.label123 ~= nil then self.label123:destroy(); self.label123 = nil; end;
        if self.label6 ~= nil then self.label6:destroy(); self.label6 = nil; end;
        if self.rectangle44 ~= nil then self.rectangle44:destroy(); self.rectangle44 = nil; end;
        if self.layout44 ~= nil then self.layout44:destroy(); self.layout44 = nil; end;
        if self.CDGradBadge ~= nil then self.CDGradBadge:destroy(); self.CDGradBadge = nil; end;
        if self.edit11 ~= nil then self.edit11:destroy(); self.edit11 = nil; end;
        if self.edit180 ~= nil then self.edit180:destroy(); self.edit180 = nil; end;
        if self.bonusFeitico ~= nil then self.bonusFeitico:destroy(); self.bonusFeitico = nil; end;
        if self.edit84 ~= nil then self.edit84:destroy(); self.edit84 = nil; end;
        if self.richEdit7 ~= nil then self.richEdit7:destroy(); self.richEdit7 = nil; end;
        if self.rclMagias ~= nil then self.rclMagias:destroy(); self.rclMagias = nil; end;
        if self.abaAnotacao4 ~= nil then self.abaAnotacao4:destroy(); self.abaAnotacao4 = nil; end;
        if self.label16 ~= nil then self.label16:destroy(); self.label16 = nil; end;
        if self.label24 ~= nil then self.label24:destroy(); self.label24 = nil; end;
        if self.Prestidigitacao ~= nil then self.Prestidigitacao:destroy(); self.Prestidigitacao = nil; end;
        if self.Transmutacao ~= nil then self.Transmutacao:destroy(); self.Transmutacao = nil; end;
        if self.rectangle6 ~= nil then self.rectangle6:destroy(); self.rectangle6 = nil; end;
        if self.label54 ~= nil then self.label54:destroy(); self.label54 = nil; end;
        if self.Exausto ~= nil then self.Exausto:destroy(); self.Exausto = nil; end;
        if self.FALTA_QUAD ~= nil then self.FALTA_QUAD:destroy(); self.FALTA_QUAD = nil; end;
        if self.rectangle51 ~= nil then self.rectangle51:destroy(); self.rectangle51 = nil; end;
        if self.layout27 ~= nil then self.layout27:destroy(); self.layout27 = nil; end;
        if self.Reflexo ~= nil then self.Reflexo:destroy(); self.Reflexo = nil; end;
        if self.edit137 ~= nil then self.edit137:destroy(); self.edit137 = nil; end;
        if self.edit147 ~= nil then self.edit147:destroy(); self.edit147 = nil; end;
        if self.layout82 ~= nil then self.layout82:destroy(); self.layout82 = nil; end;
        if self.layout90 ~= nil then self.layout90:destroy(); self.layout90 = nil; end;
        if self.layout108 ~= nil then self.layout108:destroy(); self.layout108 = nil; end;
        if self.label138 ~= nil then self.label138:destroy(); self.label138 = nil; end;
        if self.edit110 ~= nil then self.edit110:destroy(); self.edit110 = nil; end;
        if self.layout29 ~= nil then self.layout29:destroy(); self.layout29 = nil; end;
        if self.label140 ~= nil then self.label140:destroy(); self.label140 = nil; end;
        if self.edit168 ~= nil then self.edit168:destroy(); self.edit168 = nil; end;
        if self.rectangle21 ~= nil then self.rectangle21:destroy(); self.rectangle21 = nil; end;
        if self.label93 ~= nil then self.label93:destroy(); self.label93 = nil; end;
        if self.layout79 ~= nil then self.layout79:destroy(); self.layout79 = nil; end;
        if self.edit72 ~= nil then self.edit72:destroy(); self.edit72 = nil; end;
        if self.edit40 ~= nil then self.edit40:destroy(); self.edit40 = nil; end;
        if self.edit205 ~= nil then self.edit205:destroy(); self.edit205 = nil; end;
        if self.Aparar ~= nil then self.Aparar:destroy(); self.Aparar = nil; end;
        if self.label117 ~= nil then self.label117:destroy(); self.label117 = nil; end;
        if self.edit98 ~= nil then self.edit98:destroy(); self.edit98 = nil; end;
        if self.rectangle76 ~= nil then self.rectangle76:destroy(); self.rectangle76 = nil; end;
        if self.edit21 ~= nil then self.edit21:destroy(); self.edit21 = nil; end;
        if self.label99 ~= nil then self.label99:destroy(); self.label99 = nil; end;
        if self.layout73 ~= nil then self.layout73:destroy(); self.layout73 = nil; end;
        if self.layout113 ~= nil then self.layout113:destroy(); self.layout113 = nil; end;
        if self.rectangle34 ~= nil then self.rectangle34:destroy(); self.rectangle34 = nil; end;
        if self.label60 ~= nil then self.label60:destroy(); self.label60 = nil; end;
        if self.edit67 ~= nil then self.edit67:destroy(); self.edit67 = nil; end;
        if self.layout35 ~= nil then self.layout35:destroy(); self.layout35 = nil; end;
        if self.rectangle109 ~= nil then self.rectangle109:destroy(); self.rectangle109 = nil; end;
        if self.edit173 ~= nil then self.edit173:destroy(); self.edit173 = nil; end;
        if self.edit1 ~= nil then self.edit1:destroy(); self.edit1 = nil; end;
        if self.edit100 ~= nil then self.edit100:destroy(); self.edit100 = nil; end;
        if self.button32 ~= nil then self.button32:destroy(); self.button32 = nil; end;
        if self.dataLink6 ~= nil then self.dataLink6:destroy(); self.dataLink6 = nil; end;
        if self.rectangle103 ~= nil then self.rectangle103:destroy(); self.rectangle103 = nil; end;
        if self.rectangle113 ~= nil then self.rectangle113:destroy(); self.rectangle113 = nil; end;
        if self.label47 ~= nil then self.label47:destroy(); self.label47 = nil; end;
        if self.tab3 ~= nil then self.tab3:destroy(); self.tab3 = nil; end;
        if self.rectangle68 ~= nil then self.rectangle68:destroy(); self.rectangle68 = nil; end;
        if self.painelTestesFeitico ~= nil then self.painelTestesFeitico:destroy(); self.painelTestesFeitico = nil; end;
        if self.DRI_QUAD ~= nil then self.DRI_QUAD:destroy(); self.DRI_QUAD = nil; end;
        if self.edit179 ~= nil then self.edit179:destroy(); self.edit179 = nil; end;
        if self.layout68 ~= nil then self.layout68:destroy(); self.layout68 = nil; end;
        if self.dataLink8 ~= nil then self.dataLink8:destroy(); self.dataLink8 = nil; end;
        if self.layout9 ~= nil then self.layout9:destroy(); self.layout9 = nil; end;
        if self.boxDetalhesDoItem ~= nil then self.boxDetalhesDoItem:destroy(); self.boxDetalhesDoItem = nil; end;
        if self.edit129 ~= nil then self.edit129:destroy(); self.edit129 = nil; end;
        if self.rectangle66 ~= nil then self.rectangle66:destroy(); self.rectangle66 = nil; end;
        if self.layout10 ~= nil then self.layout10:destroy(); self.layout10 = nil; end;
        if self.label36 ~= nil then self.label36:destroy(); self.label36 = nil; end;
        if self.edit89 ~= nil then self.edit89:destroy(); self.edit89 = nil; end;
        if self.edit33 ~= nil then self.edit33:destroy(); self.edit33 = nil; end;
        if self.label120 ~= nil then self.label120:destroy(); self.label120 = nil; end;
        if self.label1 ~= nil then self.label1:destroy(); self.label1 = nil; end;
        if self.label88 ~= nil then self.label88:destroy(); self.label88 = nil; end;
        if self.nome ~= nil then self.nome:destroy(); self.nome = nil; end;
        if self.rectangle41 ~= nil then self.rectangle41:destroy(); self.rectangle41 = nil; end;
        if self.layout47 ~= nil then self.layout47:destroy(); self.layout47 = nil; end;
        if self.edit127 ~= nil then self.edit127:destroy(); self.edit127 = nil; end;
        if self.button15 ~= nil then self.button15:destroy(); self.button15 = nil; end;
        if self.button29 ~= nil then self.button29:destroy(); self.button29 = nil; end;
        if self.edit83 ~= nil then self.edit83:destroy(); self.edit83 = nil; end;
        if self.richEdit2 ~= nil then self.richEdit2:destroy(); self.richEdit2 = nil; end;
        if self.abaAnotacao7 ~= nil then self.abaAnotacao7:destroy(); self.abaAnotacao7 = nil; end;
        if self.label13 ~= nil then self.label13:destroy(); self.label13 = nil; end;
        if self.label23 ~= nil then self.label23:destroy(); self.label23 = nil; end;
        if self.edit58 ~= nil then self.edit58:destroy(); self.edit58 = nil; end;
        if self.label86 ~= nil then self.label86:destroy(); self.label86 = nil; end;
        if self.label109 ~= nil then self.label109:destroy(); self.label109 = nil; end;
        if self.edit197 ~= nil then self.edit197:destroy(); self.edit197 = nil; end;
        if self.label59 ~= nil then self.label59:destroy(); self.label59 = nil; end;
        if self.edit187 ~= nil then self.edit187:destroy(); self.edit187 = nil; end;
        if self.Pocoes ~= nil then self.Pocoes:destroy(); self.Pocoes = nil; end;
        if self.edit132 ~= nil then self.edit132:destroy(); self.edit132 = nil; end;
        if self.edit144 ~= nil then self.edit144:destroy(); self.edit144 = nil; end;
        if self.layout85 ~= nil then self.layout85:destroy(); self.layout85 = nil; end;
        if self.layout95 ~= nil then self.layout95:destroy(); self.layout95 = nil; end;
        if self.edit52 ~= nil then self.edit52:destroy(); self.edit52 = nil; end;
        if self.label78 ~= nil then self.label78:destroy(); self.label78 = nil; end;
        if self.label107 ~= nil then self.label107:destroy(); self.label107 = nil; end;
        if self.label137 ~= nil then self.label137:destroy(); self.label137 = nil; end;
        if self.scrollBox2 ~= nil then self.scrollBox2:destroy(); self.scrollBox2 = nil; end;
        if self.rectangle56 ~= nil then self.rectangle56:destroy(); self.rectangle56 = nil; end;
        if self.edit138 ~= nil then self.edit138:destroy(); self.edit138 = nil; end;
        if self.dataLink10 ~= nil then self.dataLink10:destroy(); self.dataLink10 = nil; end;
        if self.layout103 ~= nil then self.layout103:destroy(); self.layout103 = nil; end;
        if self.label145 ~= nil then self.label145:destroy(); self.label145 = nil; end;
        if self.GOL_QUAD ~= nil then self.GOL_QUAD:destroy(); self.GOL_QUAD = nil; end;
        if self.rectangle22 ~= nil then self.rectangle22:destroy(); self.rectangle22 = nil; end;
        if self.rectangle10 ~= nil then self.rectangle10:destroy(); self.rectangle10 = nil; end;
        if self.label72 ~= nil then self.label72:destroy(); self.label72 = nil; end;
        self:_oldLFMDestroy();
    end;

    obj:endUpdate();

    return obj;
end;

function newHarryFicha()
    local retObj = nil;
    __o_rrpgObjs.beginObjectsLoading();

    __o_Utils.tryFinally(
      function()
        retObj = constructNew_HarryFicha();
      end,
      function()
        __o_rrpgObjs.endObjectsLoading();
      end);

    assert(retObj ~= nil);
    return retObj;
end;

local _HarryFicha = {
    newEditor = newHarryFicha, 
    new = newHarryFicha, 
    name = "HarryFicha", 
    dataType = "HarryPlugin", 
    formType = "sheetTemplate", 
    formComponentName = "form", 
    cacheMode = "none", 
    title = "Ficha Harry Potter Nova!", 
    description=""};

HarryFicha = _HarryFicha;
Firecast.registrarForm(_HarryFicha);
Firecast.registrarDataType(_HarryFicha);

return _HarryFicha;
