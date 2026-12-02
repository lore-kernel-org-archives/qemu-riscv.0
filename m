Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E85B9606A327
	for <qemu-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 09:22:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HS3E8oEO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYgWB-0003f6-4Y; Wed, 02 Dec 2026 04:20:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYgVb-0002HR-1I
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 04:20:18 -0500
Received: from mail-pj1-x102a.google.com ([2607:f8b0:4864:20::102a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYgVS-0007tw-N5
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 04:20:11 -0500
Received: by mail-pj1-x102a.google.com with SMTP id
 98e67ed59e1d1-3b487f44ee0so6016414a91.0
 for <qemu-riscv@nongnu.org>; Wed, 02 Dec 2026 01:20:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796203203; x=1796808003; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0YduJsuPwq3i2G6Nn4A+nCchQ8VtmAji4cSlggWBdwI=;
 b=HS3E8oEOX2h3jIzdoMNP0KJO9aC2ZArSC8esjhnBImCptmaesZI9k0FF2BppD2Zb4G
 t7ft3i/FwT1S+E/Ppun7ReWT+wGknvLjEr+/CicM04WBJzBVoHUOeTWeFLo7GPxwu2SI
 TFL4S0aqb6FUPXx5wozJTFAzHkND0UWgeI0lPl//4hnIzh6/8JkeNDuawKAcf9Uk1CBb
 /XFsOCR/gNjUSZ8uTgOyH7qLduQFF9I40PkgsDWWVqZ0SjtNIBIbgTwhiYnbn/r391Gm
 5xq1N4QGkZL4SuuBhAdQtvRMZS7BjpzLvAHDTtVFY+DxTxiJBOWU1JyI/kKHIEGjKbLn
 NvCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796203203; x=1796808003;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0YduJsuPwq3i2G6Nn4A+nCchQ8VtmAji4cSlggWBdwI=;
 b=HYbVggbFweBqTD6Uz5lnD/EuH8px9R4kjNE2H+3wmC6ikOYaLG5mg2hI2+U2SdN6BC
 k5lgkhwUjQpOB4sdvY/0jDH41IdraXXam64qjUx90f0iuz6tKMajCrYWI2rw96JW56gr
 D8MyWmWvSIFwwkdhgv8lU6aXjgizq4TGOyUFf2zLnK5erhAtos1CgUoarIAdFkqsReu/
 anylAcviIEUU3Yy/DfapY/+JPeB059s3Tn+aB+gTypZ+LIN8z2JJ5QDuVtz75vaeekwu
 Kp6Rk0IHg07Fq5Cu6AywzK43diz74MopyxiYKE1k/WMyi8Z3pE+eqOdAlqXwLcvcKVOn
 ivmQ==
X-Forwarded-Encrypted: i=1;
 AL+hErH9OX/erHsg28ap65WmW7LzTwOoWnZu2VLAHmBiRCcviA8dpq3RoNHVCOwyhAKH8foH62cs7IgnwUem@nongnu.org
X-Gm-Message-State: APuU4Z8OVPAY+oayA6sTplFL1hF4FV4hz5jgsKFmYcGo4ZqeOAPX7R8w
 C4yg2zGQl3I1+7QcddoHdDN+RI5Rjm7w/yU9WgE6LCL+Sjf89j6DpyiL
X-Gm-Gg: AZFdTZf3j45MY//wA6hAm0yR6zf3c37NJfaO9IIhLWC4Itoc+rS7vH5zYBch7VOcf+j
 eEF1IsTsIxVswJ1fhPhPWEzKkKAVwn8rYO/TciRGnlWyLmfc3eW7HXUMIrWDQMOpI9PeHNcS9fG
 XH87vt6Gdvag/fDAzYuuBjzXeQOc4IDYwgeseFTnJ4fnkmHeRkomNiCCAZX2BtHpiapkEJqg8Kw
 NGzUdaO3MXwAnHsKLDJr7LgI5dP86te4wE5RnM7B7QyhXwUXfpFv7dg/dgWNPxGS6vw/pWgzfxk
 j3qRDKTd2IPtsBpRGzUAwaPHBfULcNRQryrBQopNNjCtuGR9bTI7Jbmi3oeRYAABL45e10GtjlG
 N4gzNyYc45wkeWpsNUkV1TDBsV48W0vUci3BGzUN7oHzlP0TfnYEKMXgLoYS57Q/U5RxVPbkNmk
 BYVslv8aQmeZC1FWoy6QLffHdvXSyu3SnwmHbW/vgsdYOiCyMGAYeDNMmSYvmDtRB/Pj1rX6dQI
 bkv+cuxatpT1gHTvaYuXFjB8eYH93ghNGj5CKlluEkwfV9DxpVo9GR18zKRS7xogkAOZF/rWuk1
 1ljgpuI711AWsEAaPsCni0mHVUpdF63TWNYXmtyj2ziJln7IPFO4vU8G+iIeZzHbcqZHtpxSZzI
 gBFs6GWE9iQzeBIgBsOycYrlT/87afKM=
X-Received: by 2002:a17:90b:5109:b0:3b1:82fb:7e03 with SMTP id
 98e67ed59e1d1-3b41c9b25a2mr42959130a91.11.1796203202633; 
 Wed, 02 Dec 2026 01:20:02 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5b59f520bsm2560807a91.15.2026.12.02.01.20.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:20:01 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 09:19:57 +0000
Subject: [PATCH 06/11] hw/ssi/pnv_spi: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-ssi-resettable-v1-6-87fe635d023e@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::102a;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102a.google.com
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
pnv_spi_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/ssi/pnv_spi.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/hw/ssi/pnv_spi.c b/hw/ssi/pnv_spi.c
index f3add8c..380741f 100644
--- a/hw/ssi/pnv_spi.c
+++ b/hw/ssi/pnv_spi.c
@@ -1010,9 +1010,9 @@ static void operation_sequencer(PnvSpi *s)
  * The SPIC engine reset does not have any affect on the attached devices.
  * Reset handling of any attached devices is beyond the scope of the engine.
  */
-static void do_reset(DeviceState *dev)
+static void pnv_spi_reset_hold(Object *obj, ResetType type)
 {
-    PnvSpi *s = PNV_SPI(dev);
+    PnvSpi *s = PNV_SPI(obj);
     DeviceState *ssi_dev;
 
     trace_pnv_spi_reset();
@@ -1240,9 +1240,11 @@ static void pnv_spi_class_init(ObjectClass *klass, const void *data)
     xscomc->dt_xscom = pnv_spi_dt_xscom;
 
     dc->desc = "PowerNV SPI";
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
+
     dc->realize = pnv_spi_realize;
     dc->unrealize = pnv_spi_unrealize;
-    device_class_set_legacy_reset(dc, do_reset);
+    rc->phases.hold = pnv_spi_reset_hold;
     dc->vmsd = &pnv_spi_vmstate;
     device_class_set_props(dc, pnv_spi_properties);
 }

-- 
2.53.0


