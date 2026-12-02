Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 601EB606A31A
	for <qemu-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 09:22:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b8bdOYqb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYgVu-0002k8-1E; Wed, 02 Dec 2026 04:20:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYgVT-00025D-1b
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 04:20:10 -0500
Received: from mail-pj1-x1033.google.com ([2607:f8b0:4864:20::1033])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYgVM-0007UT-KI
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 04:20:03 -0500
Received: by mail-pj1-x1033.google.com with SMTP id
 98e67ed59e1d1-3b59eb092f9so1331153a91.1
 for <qemu-riscv@nongnu.org>; Wed, 02 Dec 2026 01:19:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796203197; x=1796807997; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cqoqpk1rSMK/Wvly2k+9nYx8EbGom7N4e1rP4V3HhWE=;
 b=b8bdOYqboprc77NxDGWrKYLfKCg3n7xvdkweJjnBOdGebtGN4g01ue2gc3S+loh67e
 85M6Ozw3+oXKuUd32BvQSI4VJNDa8qcgJ4Z3j00vKSKsBe+m4L/Miw0IV3WNGmW/d5f+
 ZEU3q11xdv2FRBull7/U4ysW7Ektjl5FPS/uWLAu4YMSs9ULPOBY+IGRkoZxT5J1mhuS
 YI9FkeLntliojFpGgCST170MrUmzqRgQmb3xdQIhEaHmXz2OKHBVi7LNXMzeWo0nzCBt
 3oOwZJUuMpf2npfaVNBjMQv3k0NsB63kJHZZTiMyRcyN0OVjrTu5SCA/qM/rgLIOfFG8
 Na/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796203197; x=1796807997;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=cqoqpk1rSMK/Wvly2k+9nYx8EbGom7N4e1rP4V3HhWE=;
 b=De8IhfA7JbKPtQS+RKi0bBpNmtFOFX074E5PqLBcTSGcL5E+UqNWQbMsEPhOBcigAY
 u7c2s8JFdhY3HQFBlYB/4wtTilfiqDTN04cOwV/1F8LJEShDyYO0zuPu7Dl0p0fKb6pc
 idhdaZ6WBARY94RyEnL3Knj3seYjoKveGwo2rD8YItFL3rL/e1TOyO50Glhd1VGPKVdc
 RltCmmU4nFd2Hflt/LwcvAQR33VWAyzrzvVK3N9rKRnssluLZN+pTCd2JDOJh01TrmVD
 9Uc5N3IHyB4P97B0ZXUYiqcxF+MvIGA0GUJT/LdVKR89rmGjxRR1UuGKKyCoFg6wCepR
 vJAw==
X-Forwarded-Encrypted: i=1;
 AL+hErE3F2CiEteS3lkCW36NvTvUf7K3qFnsTZ/QUVsnX5RFV3uZsuiTOYWMxh9lEMO5eeftbwI85kkCWmUG@nongnu.org
X-Gm-Message-State: APuU4Z+OuXCmvX+vCZ1ueyHiZ+bS7U9i2C0I7NpYQKVEbdAm06O4WVRd
 CF0wcks9twodKRUkDcZCMiRdL7fbRaMTnF/43+L5uhQ3rRgOfG9FmV8K
X-Gm-Gg: AZFdTZdLcU0/AwKgJz/zYYDhMFOMXAJ21ufmGHQuZvBs1KGyXX4FQaaUeWkf8XN8SKP
 +MKEU5EaVlaVs66IyRCI3CwR5wCLyUx4sdmEgusLFqK3RvzWl1KNGU7g8cxbY5reuwKM5LkeKpb
 SfWfsDv7N48oDSV9YdJ4qXuncL1ZzbOWKySWGjaWcfXI7NE3tqjQmswH07gFP8Ww2NG+0VDw0UQ
 VXRTBA6jqzF5N0eIWkBy2a/boDGEgh7Q5dpuhYfpn/xBp2liYf9th+kPCyb4hvt1dkQTGb20ER7
 PEBCJpcz+crhRJHQx1+JnMtaqS5oYknaMxxGXdgr85mYMGjseFJsQV2gTC0YVzLFn2MMSOMOQs4
 7nVcH/GmAg9x712iv9i4TX4rRFdMjIJSBCpPQUifx+zxcAa2Kh+5lqtHHT2bCinzlS6zA0TFrGP
 d959MCC+rM+Xp1lhYxUiDIRO0/zqEzCcGtOdFdQ4KYymnQ1YGB/qi9IzMyIzEqsFG7GP6TGKPXn
 0mlSsqnnQkqAEnuvFl0KcYpjj+YOUA+1i7jMmneJg2nhlzNAfFZgcr/xpG/R0Y9SOnag4/xFicG
 BT6IIF9Zw6Bi0buEi1MYJFFWHaFyq8Y/Oi6WghJt9I9HViXw7V7On4f2AFlRb/bvZc0i7kqmCeA
 BhaxMfpiTsKHTQXcXN8YS/Eb45V9uvx/9F4VJnvVLFuZ3aJy2M9nI
X-Received: by 2002:a17:90b:4a4f:b0:3a0:cca0:4a8c with SMTP id
 98e67ed59e1d1-3b41c8e0c68mr27414834a91.7.1796203197407; 
 Wed, 02 Dec 2026 01:19:57 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5b59f520bsm2560807a91.15.2026.12.02.01.19.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:19:56 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 09:19:53 +0000
Subject: [PATCH 02/11] hw/ssi/ibex_spi_host: Convert to Resettable
 interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-ssi-resettable-v1-2-87fe635d023e@gmail.com>
References: <20261202-ssi-resettable-v1-0-87fe635d023e@gmail.com>
In-Reply-To: <20261202-ssi-resettable-v1-0-87fe635d023e@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Alistair Francis <alistair@alistair23.me>, qemu-arm@nongnu.org, 
 Alistair Francis <Alistair.Francis@wdc.com>, qemu-riscv@nongnu.org, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, 
 Subbaraya Sundeep <sundeep.lkml@gmail.com>, 
 Nicholas Piggin <npiggin@gmail.com>, Aditya Gupta <adityag@linux.ibm.com>, 
 Glenn Miles <milesg@linux.ibm.com>, 
 Harsh Prateek Bora <harshpb@linux.ibm.com>, qemu-ppc@nongnu.org, 
 Palmer Dabbelt <palmer@dabbelt.com>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Francisco Iglesias <francisco.iglesias@amd.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1033;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1033.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
ibex_spi_host_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/ssi/ibex_spi_host.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/hw/ssi/ibex_spi_host.c b/hw/ssi/ibex_spi_host.c
index 1e574c3..e84ea65 100644
--- a/hw/ssi/ibex_spi_host.c
+++ b/hw/ssi/ibex_spi_host.c
@@ -127,9 +127,9 @@ static void ibex_spi_txfifo_reset(IbexSPIHostState *s)
     s->regs[IBEX_SPI_HOST_STATUS] = data;
 }
 
-static void ibex_spi_host_reset(DeviceState *dev)
+static void ibex_spi_host_reset_hold(Object *obj, ResetType type)
 {
-    IbexSPIHostState *s = IBEX_SPI_HOST(dev);
+    IbexSPIHostState *s = IBEX_SPI_HOST(obj);
     trace_ibex_spi_host_reset("Resetting Ibex SPI");
 
     /* SPI Host Register Reset */
@@ -380,7 +380,7 @@ static void ibex_spi_host_write(void *opaque, hwaddr addr,
         s->regs[addr] = val32;
 
         if (val32 & R_CONTROL_SW_RST_MASK)  {
-            ibex_spi_host_reset((DeviceState *)s);
+            device_cold_reset(DEVICE(s));
             /* Clear active if any */
             s->regs[IBEX_SPI_HOST_STATUS] &=  ~R_STATUS_ACTIVE_MASK;
         }
@@ -625,8 +625,10 @@ static void ibex_spi_host_init(Object *obj)
 static void ibex_spi_host_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
+
     dc->realize = ibex_spi_host_realize;
-    device_class_set_legacy_reset(dc, ibex_spi_host_reset);
+    rc->phases.hold = ibex_spi_host_reset_hold;
     dc->vmsd = &vmstate_ibex;
     device_class_set_props(dc, ibex_spi_properties);
 }

-- 
2.53.0


