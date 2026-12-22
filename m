Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DF91606A31A
	for <qemu-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 01:24:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=E14+7Bku
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xfocF-0005zn-6i; Mon, 21 Dec 2026 20:24:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <portias@tenstorrent.com>)
 id 1xfobo-0005Qr-NC
 for qemu-riscv@nongnu.org; Mon, 21 Dec 2026 20:24:09 -0500
Received: from mail-pj1-x1033.google.com ([2607:f8b0:4864:20::1033])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <portias@tenstorrent.com>)
 id 1xfobk-0000iB-7p
 for qemu-riscv@nongnu.org; Mon, 21 Dec 2026 20:24:05 -0500
Received: by mail-pj1-x1033.google.com with SMTP id
 98e67ed59e1d1-3bbaf7b53d5so6420a91.0
 for <qemu-riscv@nongnu.org>; Mon, 21 Dec 2026 17:24:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797902643; x=1798507443; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MT7subC93Bpgb4sOYv7o0ke/lMQwbR0SFOMvQBs9Ews=;
 b=E14+7BkuXeE9nZRkuQ3qQ/fZWos8/83mMC/HyJvuwaepd5D2TliioQDCTgalWv2JUh
 nnMoKw+byUOb+CZkkillRDdvcJiD7KGjBqmsJCO6EjwjZK9nXggEtbadJQtTgFh+FD1S
 4A2HfOGQNfj7D24mUGHr8dhHpcA56z2avPAkRoccYIzYXF4W0nQd//JvO4F30PYq3eOD
 d/GWQS9dIcNbI/6QC1lCR/Iu6nkleHwRMBfUq+i1ZSyBw7Ex+0BrGHOctRYonmvPXlrA
 QzfJFfGfpnOrz4ZDrvbZ0ztxvNv2etWjkkumv1K4TDCx+XXRO/JuxVArqfL/799kx0EL
 1tLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797902643; x=1798507443;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=MT7subC93Bpgb4sOYv7o0ke/lMQwbR0SFOMvQBs9Ews=;
 b=bcOrh1nuCmd/ZTRWARnQ+AjBSTi9MnHONqRaezaYJBCbbNrThEhH+7QDV/CyIk72Og
 2VoT05eGy/U6gTUdn+jicV08HUCHwYe6WfT9FtWs2hlBcxILukjPuVm3DUKjGyJzpEY2
 RMI3ZUfWjI2XPIeMEE3Ua38nM9XioElS+v/qwaz17hWM9jFrwoTwlPfiUaq4zWz2qPYf
 KsnTY8u/569I9YwYZx5A0JmBHn+6fzlubbcfSjRZW3hNL5IiRsTLQgfViC+DOPK3ruQw
 aDTW8t9pzHH70uRehNHi6OuaVnD7BbQjWoEkBlYjSxnqynQ2dsUDRMGryzSH+A2zTaGj
 6CAQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEC5JBX0FxXZ+hUGOt6uvVioTCY2tKD+93TTBXdXXC6U7S+fnLWiKukzEEVa/08Ei/QTCFvN2x2PoiX@nongnu.org
X-Gm-Message-State: AB4q+uG+FYhUJFk0Jk6ryHkVxIETyyUblAKY1k4REvi5q4ENcPfln4VF
 +K/aesPHoBcSolqCmFx0kHzFoi3U8OHau//YeH7uW9zLjKypWBoO/Ki/x1tVfgtHSjA=
X-Gm-Gg: AZFdTZf2q4mn0c0VU90XFxf3hu7vZLZQCvwKhQ7HRtJDryISxjkUIfPi3h0XXauw7kZ
 MUVOQmwq4w5oJ4h4u4jp2LtlQH6CDpgkVWF7Mx85LXvNJ/ecdGCzhlsnIPQ13eFTVWZpjSoCRXo
 YYbBJURbQyQ9XoFVXpU3tFBJu3NslFOp15l+vtLPhmdkMd0dmXhTpkq54pdksmG+ttkcIF7n58U
 I9/TVn3HuqtIJrR0TrsduPqgXAtVQPwFRWO1U4nKI818qL3Q+8BXUashpObnYU2l4/UXozfSWNl
 e9MEehCCL8YPGNVXmX6dVQnkjEm/MtIjd0r2/DyLCC7Ke0iGnTfR75rewQ8gJT1AQvVwYn4IDPr
 vJZyA/7eV0iCBH5iJ6tGj1ib/gMQjLRaBBSh7M7BGRO8expfJEdG+tYfUmepBusJz0z+G6Ks8My
 HyL5hv2gR2OcY3WegI2iE0iV8Cc7TmFTN8xbs2AzxVXo6FKwMSjaHEXTuTESTpK38Ety/3udgwk
 x9xgVO1s0B8jLWhTJ11XdDm9kKIG3epCCRJlNuLqKqhmMjzZ/2TgWANJQS/sQpLdHPqWF9mA9hG
 KrdHbcxcB0vlNCiP2I/NX1ie3LHJpAu+tVgu1HRPa9hCRbmH3ySiRLlefBZf4ysJpKPr3vtY4Nl
 folXo7PRD7BstJZGu1U5+NC5Is6YRTA0k
X-Received: by 2002:a17:90b:2681:b0:3ac:73c7:9c07 with SMTP id
 98e67ed59e1d1-3bbbae4e2a8mr752539a91.0.1797902642929; 
 Mon, 21 Dec 2026 17:24:02 -0800 (PST)
Received: from tt-p14-portias.tail89d63.ts.net ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98db32f32sm9301746a91.2.2026.12.21.17.23.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 17:24:02 -0800 (PST)
From: Portia Stephens <portias@oss.tenstorrent.com>
To: qemu-devel@nongnu.org
Cc: Portia Stephens <portias@oss.tenstorrent.com>,
 Hanna Reitz <hreitz@redhat.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 qemu-riscv@nongnu.org, Alistair Francis <alistair@alistair23.me>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Chao Liu <chao.liu@processmission.com>, Joel Stanley <joel@jms.id.au>,
 Michael Ellerman <mpe@kernel.org>, qemu-block@nongnu.org,
 Kevin Wolf <kwolf@redhat.com>, Palmer Dabbelt <palmer@dabbelt.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Nicholas Piggin <npiggin@gmail.com>,
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PATCH 7/9] hw/riscv/atlantis: Add boot mode machine property
Date: Tue, 22 Dec 2026 11:22:59 +1000
Message-ID: <20261222012301.201324-8-portias@oss.tenstorrent.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222012301.201324-1-portias@oss.tenstorrent.com>
References: <20261222012301.201324-1-portias@oss.tenstorrent.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1033;
 envelope-from=portias@tenstorrent.com; helo=mail-pj1-x1033.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-riscv@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: <qemu-riscv.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-riscv>
List-Post: <mailto:qemu-riscv@nongnu.org>
List-Help: <mailto:qemu-riscv-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-riscv>,
 <mailto:qemu-riscv-request@nongnu.org?subject=subscribe>
Sender: qemu-riscv-bounces+qemu-riscv=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Atlantis has 3 GPIOs, BOOT_SEL0-2, which determine the boot media the
bootrom loads the next stage firmware from; Ymodem over UART, SD, NOR.
The boot mode field holds the value of the BOOT_SEL[2:0] pins, sampled
at external reset. The PRCM has a boot-mode property to set the boot-mode
field but the machine never sets it.

BOOT_SEL[1:0] selects the boot media
    b'00 -> Ymodem UART, b'01 -> NOR, b'10 -> SD, b'11 -> invalid

BOOT_SEL2 is not currently used.

Add a machine property, boot-mode, which allows setting the boot mode
register based on human-readable command line arguments; 'sd',
'uart', 'nor', 'invalid'. The default boot-mode is NOR, the only
supported mode in QEMU. BOOT_SEL2 is always set to 0.

Signed-off-by: Portia Stephens <portias@oss.tenstorrent.com>
---
 hw/riscv/tt_atlantis.c         | 41 ++++++++++++++++++++++++++++++++++
 include/hw/riscv/tt_atlantis.h |  1 +
 2 files changed, 42 insertions(+)

diff --git a/hw/riscv/tt_atlantis.c b/hw/riscv/tt_atlantis.c
index 588cf766b8..faf0dd7550 100644
--- a/hw/riscv/tt_atlantis.c
+++ b/hw/riscv/tt_atlantis.c
@@ -1110,6 +1110,9 @@ static void tt_atlantis_machine_init(MachineState *machine)
                             num_asc_harts,
                             &error_abort);
 
+    qdev_prop_set_uint8(DEVICE(&s->prcm[TT_ATLANTIS_PRCM_DOMAIN_RCPU]),
+                        "boot-mode", ams->boot_mode);
+
     object_property_set_link(OBJECT(s), "dram", OBJECT(machine->ram),
                              &error_abort);
     object_property_set_bool(OBJECT(&ams->soc), "has-rcpu", ams->has_rcpu,
@@ -1146,6 +1149,38 @@ static void tt_atlantis_machine_set_rcpu(Object *obj, bool value, Error **errp)
     s->has_rcpu = value;
 }
 
+/*
+ * Valid options for the boot mode property. The index of each string in the
+ * array is the boot mode value. The values are:
+ * b'00 -> UART, b'01 -> NOR, b'10 -> SD, b'11 -> invalid
+ */
+static const char * const tt_atlantis_boot_modes[] = {
+    "uart", "nor", "sd", "invalid",
+};
+
+static char *tt_atlantis_get_boot_mode(Object *obj, Error **errp)
+{
+    TTAtlantisState *s = TT_ATLANTIS_MACHINE(obj);
+
+    return g_strdup(tt_atlantis_boot_modes[s->boot_mode]);
+}
+
+static void tt_atlantis_set_boot_mode(Object *obj, const char *value,
+                                      Error **errp)
+{
+    TTAtlantisState *s = TT_ATLANTIS_MACHINE(obj);
+
+    for (int i = 0; i < ARRAY_SIZE(tt_atlantis_boot_modes); i++) {
+        if (!g_ascii_strcasecmp(value, tt_atlantis_boot_modes[i])) {
+            s->boot_mode = i;
+            return;
+        }
+    }
+
+    error_setg(errp, "boot-mode '%s' is not one of sd, nor, uart or invalid",
+               value);
+}
+
 static void tt_atlantis_machine_class_init(ObjectClass *oc, const void *data)
 {
     MachineClass *mc = MACHINE_CLASS(oc);
@@ -1172,6 +1207,12 @@ static void tt_atlantis_machine_class_init(ObjectClass *oc, const void *data)
     object_class_property_set_description(oc, "x-rcpu",
                                           "Set to enable/disable modeling the RCPU.");
     object_property_set_default_bool(prop, false);
+    prop = object_class_property_add_str(oc, "boot-mode",
+                                         tt_atlantis_get_boot_mode,
+                                         tt_atlantis_set_boot_mode);
+    object_property_set_default_str(prop, "nor");
+    object_class_property_set_description(oc, "boot-mode",
+         "Atlantis boot mode (NOR, SD, UART, or invalid)");
 }
 
 static const TypeInfo tt_atlantis_types[] = {
diff --git a/include/hw/riscv/tt_atlantis.h b/include/hw/riscv/tt_atlantis.h
index c69d479cee..96792583eb 100644
--- a/include/hw/riscv/tt_atlantis.h
+++ b/include/hw/riscv/tt_atlantis.h
@@ -98,6 +98,7 @@ struct TTAtlantisState {
     TTAtlantisSoCState soc;
 
     bool has_rcpu;              /* Enable RCPU */
+    uint8_t boot_mode;          /* RCPU_BOOT_MODE boot mode field value */
 };
 
 enum {
-- 
2.43.0


