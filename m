Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7003A606A32A
	for <qemu-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 08:35:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cc/U7/L6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYfmo-0003jI-63; Wed, 02 Dec 2026 03:33:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYflg-0002fM-NA
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 03:32:54 -0500
Received: from mail-pg1-x52a.google.com ([2607:f8b0:4864:20::52a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYflM-00021m-C8
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 03:32:31 -0500
Received: by mail-pg1-x52a.google.com with SMTP id
 41be03b00d2f7-cdac6d19ddaso5365153a12.2
 for <qemu-riscv@nongnu.org>; Wed, 02 Dec 2026 00:32:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796200347; x=1796805147; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uWco65YTNfcCFjzeCO6QhuwjGYUEXYU9OjOowMP1ObQ=;
 b=cc/U7/L6wmODn+j2oLqf0nPMS1wxQAJjw28SZGnUDubKqpQShQb1JRZVTnQXkzsTC5
 jWVWpwYg//iDLDL+hd8WugzMmfBnNivLLOs1GuuHrkNtzQ0+NZuyIuR4EG8fA1uD9S9G
 zSK6dTdhWRtVThnhPyN1dNJgs1NPYNBTTdvAkLWaXz70H8YDndhUbyFjxBinYo6DF17L
 OwqHVcaS1kUNk3M4Db5ltDQdeN5WZjvuESR1gQTc1ktI0UDZ1TD4V+XetJUl4Wu0hWP6
 KCYbXJ0XC2WvBJ/RZlRaS6/K6/aeEy+Hy+PpvPy2+pzcRoi6V3Z5WCGj4FkEDu/+PjA/
 XDGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796200347; x=1796805147;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=uWco65YTNfcCFjzeCO6QhuwjGYUEXYU9OjOowMP1ObQ=;
 b=1WO3y5Q1I4lclHnNgd8zMVYQTKsDHgFtHV2FyFu+wfAybQ/ToyVRqPxyuaL64nCExm
 gLaXeUTcLYFQmxeQn0cn0tuM9gdQ+M3NiuNPhDQUHoRzr1Yo2yPuzEdU85z7Sk9jFnUc
 ZTgiHMcrop9SXrrhzFhq0bnfIKpQOhZxt542xh9NBvrkLMMVJmaHsvm9p1KgsW9h0K87
 YRRvM3RST88FIDnw4pdwZ4qYf45TEp6B17G8fb5+0+6HxId8nNfnERyE6v/HbKwPJxXu
 PEWbxW5kAFkvRujoBGQQbA8pySQX9YvLAAt12h5D3/KZeMHN98JMFTPgnLGvcMGs3CFE
 zzmQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHd3XA/nFOZtdc8XnPKghqFDXAi9OO1udLIK4e3e0gshs/cK55ms/XVI5j/aAuWPy/s7Md9XKsy6ZJE@nongnu.org
X-Gm-Message-State: APuU4Z/ZtRfkSr+MOGyyZaeI3ODDK2F9/ZjZtzUE7ixk8oUzMVn5AoMB
 FMnPNOC4/ZvRDRiKEuGE1pg2m1L77gndr3OMeIiWcSnM4EvRL+1jHRaG
X-Gm-Gg: AZFdTZc9E9tVzwnsuMEbKwmr4cffAsugEpqVGUcCM99fW1tDw4MSQjutx24gs1UEsOA
 2M9D4QYP/cWzmQoh41l3qtiX8DCKReNiFY+V0zmPeO4h1kjYgMLihAdqh5VGxvwpG66DoT3LnUi
 NLiR4FF6Ke7q5Sxr9BqY64iKTHtieMHxzKtZma/cv4xlh8DOBYiC1sIQk8Zpa304w8A+39K/tZV
 EAZAvv1IXqreQCo/rjfp28WjaQo4ogYaJsIrg9TmXi/HU1AFDMvWyxcHLt4ncBAR0eCXjKzz0d3
 FV5YFw55NKh7XR8xdq5miyKlqFe/dRYsFKL5HVoxPTM0vjYxzfRK8s44z5EtVho4mA8220vJjkk
 UegG5Bjt7LTk8Kz8oynceEBO8u2b6CmxkHJ+fntGum+7zK6x8jepHGgSdC2GcSYz/VDuaAV15Zb
 fjoeaBQF6gblWyWQPZUGLMwFQvdq9CZEU1buCkt0Z2T0tuZS4GV62cqlHCASWLxU4vmBebZ9zCJ
 xBJ7bCcM34kAu7CAIUtLUSXk+q6X1GICmog8sfqMV5thPhlH7DHn7sBiuFvElfYgPMEXdDKXkAf
 3vvCe0ovCp8/bw3OKrv6LCA4RvRXujOz+WsD554WGHBfRlaAIKmt8ec+WQulUUmUEe0Am+WLLoO
 UXApA84DLF8qkcQPvTSJjNpI01QWB7+M=
X-Received: by 2002:a17:90b:3d92:b0:3ac:83c1:2c0 with SMTP id
 98e67ed59e1d1-3b41c9b2de6mr36191633a91.64.1796200346749; 
 Wed, 02 Dec 2026 00:32:26 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b405d63728sm68560561a91.8.2026.12.02.00.32.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 00:32:26 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 08:32:19 +0000
Subject: [PATCH 11/12] hw/gpio/pcf8574: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-gpio-resettable-v1-11-9dfff1d55b1f@gmail.com>
References: <20261202-gpio-resettable-v1-0-9dfff1d55b1f@gmail.com>
In-Reply-To: <20261202-gpio-resettable-v1-0-9dfff1d55b1f@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Alistair Francis <alistair@alistair23.me>, 
 Bernhard Beschow <shentey@gmail.com>, qemu-ppc@nongnu.org, 
 Joel Stanley <joel@jms.id.au>, Glenn Miles <milesg@linux.ibm.com>, 
 Alistair Francis <Alistair.Francis@wdc.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, qemu-riscv@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::52a;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x52a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
pcf8574_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/gpio/pcf8574.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/gpio/pcf8574.c b/hw/gpio/pcf8574.c
index f871f1e..ee1798b 100644
--- a/hw/gpio/pcf8574.c
+++ b/hw/gpio/pcf8574.c
@@ -47,9 +47,9 @@ struct PCF8574State {
     qemu_irq intrq;      /* External irq request */
 };
 
-static void pcf8574_reset(DeviceState *dev)
+static void pcf8574_reset_hold(Object *obj, ResetType type)
 {
-    PCF8574State *s = PCF8574(dev);
+    PCF8574State *s = PCF8574(obj);
     s->lastrq = MAKE_64BIT_MASK(0, PORTS_COUNT);
     s->input  = MAKE_64BIT_MASK(0, PORTS_COUNT);
     s->output = MAKE_64BIT_MASK(0, PORTS_COUNT);
@@ -142,11 +142,12 @@ static void pcf8574_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass   *dc = DEVICE_CLASS(klass);
     I2CSlaveClass *k  = I2C_SLAVE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     k->recv     = pcf8574_rx;
     k->send     = pcf8574_tx;
     dc->realize = pcf8574_realize;
-    device_class_set_legacy_reset(dc, pcf8574_reset);
+    rc->phases.hold = pcf8574_reset_hold;
     dc->vmsd    = &vmstate_pcf8574;
 }
 

-- 
2.53.0


