Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAF0B606A322
	for <qemu-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 17:35:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LOpo0uDO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cf6Vxjk+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xZAiZ-0008MM-Kp; Thu, 03 Dec 2026 12:35:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sunilvl@oss.qualcomm.com>)
 id 1xZAhT-0007xd-GM
 for qemu-riscv@nongnu.org; Thu, 03 Dec 2026 12:34:32 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sunilvl@oss.qualcomm.com>)
 id 1xZAhR-0006NX-K4
 for qemu-riscv@nongnu.org; Thu, 03 Dec 2026 12:34:31 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3FmJXl165205
 for <qemu-riscv@nongnu.org>; Thu, 3 Dec 2026 17:34:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=LOyJC6a1Ht0
 j0y3at5ldGsllOlWHNgwjLeMrSdXtt+A=; b=LOpo0uDO1RnQZKqKZVKNuZ5eo9U
 dTWnddlOcALPGMAzQIwOKCg9TDVnAygDUOp2Pd/0reNDDgLgSAQOWmCHVphu5+pc
 auD9JBbprhnfLMSR7LK2Q1omAIfJU68EvdDEc+ZePczqyR2HFzNAivsfrRIfCADc
 +zg08CZlrzBGIoOCArVrLxMQcWYsnK+5aFEEJ6+hha2m8gd8LVrygWTUJsoXX4tc
 oG5H2idzg/J1zBhS3C6Qj6+GlXk3KwGziFUJv6TyaTtVLrCCTAgogC2mK9IDkNfy
 6P6kH3gA1n/qs885GWnrwb4YpeII5HIFafYfYl2ubTuoy6kJJrWVerFfKqw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb4c9akhr-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Thu, 03 Dec 2026 17:34:28 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-38355b03cb8so13801844eec.0
 for <qemu-riscv@nongnu.org>; Thu, 03 Dec 2026 09:34:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796319267; x=1796924067; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LOyJC6a1Ht0j0y3at5ldGsllOlWHNgwjLeMrSdXtt+A=;
 b=cf6Vxjk+eLOzNyZM3Y148r8c+eJsgC0MSH2GSUpw7/v9W2XDH6d2irZdcLd9XyEWl0
 rdXD6E77dTgCqZ45PavwEmahQwjtCUorFUxhWUqYD+/6Ry49iM/vBiTWkhTczcx28wP2
 tU8NwdfwLhCUSfTHPc8WdzjqP0XBiyvXj520QtKMYqAwTl0ybs+bAmlFJeN8008mqtZm
 83hTPTkvjsvNJ4c1NxkE9iXe62/5MLkxgVyETcQlkAtqzmmr43b+3UB2bw8pbfF+RNrr
 Ag9oUyBl4cWyUAYZbQBbuSwWo1Sp4DD9ibjQ/PR9owJD/UZh4cLd2MGXWl0JRe9bMS/p
 c4gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796319267; x=1796924067;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=LOyJC6a1Ht0j0y3at5ldGsllOlWHNgwjLeMrSdXtt+A=;
 b=vUAJM3O87IFDpkDRsbwi1u09H8PUicPabIqh0WAkmn3C56Kd9uvqSEW0cs5IGi0qsq
 H9+QY8bHTCP/mOaQCz7HagoMqFz4GryLIR3/IVB50JKSJ/CP++YnWG4xhOpwb9RGRYFe
 ph0wVkUBZn3EpOhwWaKavAMyxY0vmIdfefQJq8etb4Ydi0PwJ0oPMsYPb0P88xOM9BKM
 F3v9QxdW/rjbRCG7Ol12S2HTNqDpap3U0nGM3YBZOh81gQdxDlfe81hoo/vPPpRLW9bC
 /TPfTy7GgsXc9Tq6HgGmguz7v1+y9bh6NuI4ZFRtciw2OqJMOFWtb1RozW/POc976TAo
 /FuQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFuJPGGaSDR6KQQRhQSi6hXIhMGOHYUJLa8wZKg4vHS0AgJwRlFBz4Whv4TfpXMMqbjZZHZR6dwuaGb@nongnu.org
X-Gm-Message-State: APuU4Z/fB99bP3nHDzxFT2EZZzK5iViNZjH4d2aRCIq7H0Zm5OoFvuIA
 4H0neTY06tZZxyykKDmstuGXsrbnf2g3k0H7mW8itxzWc6xBFs3mPTy5Yz2sv55N5ZS1Ajm/E99
 pZkNBVCtfDHftj2b/ARsFAgdBvEgbGFvuraInt7KK6J46YlJL7AgPSId9IQ==
X-Gm-Gg: AZFdTZeKqEX84Loq+XR4X8TAw50EzGWmgfHBhoZYlUH+krgWeeG0j+tWbd6U187aS1S
 LWXiXT+uQCjqog6HYUMrd1cgm4+mdZpCy3Y3tLoVqJuDQsK1uqVpwFhNT3QZeu/Dr0XkCTaGu0W
 zlxg73t2q+Jn+j6qlmQ81vaSud1ODB9uzoU+0TngCEJjpt1XIhFiu1FWyFp6RU4XwBvk+VF8xqn
 KqP4ok5DrbpjdMwOG/XHb7cgfiDHh7Q+M40hI7yGhUrMvTb47/5EzkjFrP8aWD59bOQSbqHH6fq
 yEJSjXcIfFfWYuOBpwnOEGizQ5eJaP9dYgAv9MSm6DOKH/wd8sfDiVxPjwADkLlXAo7N/hzV5zw
 B3PUEBjtUAyIiTsUEo9cpa9sR3e+S4OAz7u2WJaDX1tHDpAmBtrgYY6zGr7e2KlX/SOc6mVCw+1
 w2A9a24iCnQsCsFC3HVZeIsVin6omdN3PPN0AdFMRBYYkeJfgZQOifxT8JALtD
X-Received: by 2002:a05:693c:80db:b0:387:474a:c46c with SMTP id
 5a478bee46e88-387474affe9mr1627606eec.12.1796319267279; 
 Thu, 03 Dec 2026 09:34:27 -0800 (PST)
X-Received: by 2002:a05:693c:80db:b0:387:474a:c46c with SMTP id
 5a478bee46e88-387474affe9mr1627587eec.12.1796319266734; 
 Thu, 03 Dec 2026 09:34:26 -0800 (PST)
Received: from hu-sunilvl-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-385666e99fdsm149394369eec.5.2026.12.03.09.34.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 09:34:26 -0800 (PST)
From: Sunil V L <sunilvl@oss.qualcomm.com>
To: qemu-devel@nongnu.org, qemu-riscv@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>,
 "Michael S . Tsirkin" <mst@redhat.com>,
 Igor Mammedov <imammedo@redhat.com>, Ani Sinha <anisinha@redhat.com>,
 Drew Fustini <fustini@kernel.org>,
 Anup Patel <anup.patel@oss.qualcomm.com>,
 Prajwal N <prajwal.n@oss.qualcomm.com>,
 Shankar C <shankar.c@oss.qualcomm.com>,
 Sunil V L <sunilvl@oss.qualcomm.com>
Subject: [PATCH v3 2/6] target/riscv/cpu: Add cache descriptors to CPU
 definitions
Date: Thu,  3 Dec 2026 23:03:54 +0530
Message-ID: <20261203173358.992632-4-sunilvl@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203173358.992632-1-sunilvl@oss.qualcomm.com>
References: <20261203173358.992632-1-sunilvl@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=HOVWhYtv c=1 sm=1 tr=0 ts=6b11a824 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=LoRjYpO7tswkl5FzSYQA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: FJDRwA6OMbihSmqPwSm3sjVfPekOaOWr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2OSBTYWx0ZWRfX320fsdzYBH+/
 EPpG89BozOyDverwfhwtH0FGxEqrvi9O8iLH0L0WacomD9yYfaotqeSmhFfA6I4x/mIq5lX5jsf
 +Jj1r/2vbTSGZm2EjmectCTZ4QoKdy6Y6u9nX7qVTOHMgZfqzS/3oNY0n6emmyUlXYe2egurc5M
 QKD2e6crW4NZ0RlQNdgqcJ36h6ek53xJ2sv8Iv4Q7f/pk9luP2FeDOcYUWNb+c6H4fJZCBXWROS
 666rgrGQcsoqzB+E89u5c6GUbhlUy991KXsEi0lPTHeTJzctPLheprGJUfpYwsTcoZ17Ees0vIt
 g5TkfQJr86V3ucJId+VdfwueCmYoPmp6zoS3DLgQsXkuJd+t1uTMxKa3rTqmbFYkV3R4GtUTQFR
 2Pf7Zvbr8BbhOiSEEOPsrMHxlpYGFI7oQlUQYFmczXHId6vwDOg1tr+6CxhCOrI9VWYWu/8t1xP
 rl9jRfu5o1n/zV740ew==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2OSBTYWx0ZWRfXw3/PpsE2go+U
 VgfdbUQchC/ICyuMY4V8B2TL8sEVJXQaZmA68CPezmguzkU1XKfhxy4JNT51Lt3WEW55HLnhNv3
 eJWAYrqfIjFb8tt5BrzpMwDM81C4GpM=
X-Proofpoint-GUID: FJDRwA6OMbihSmqPwSm3sjVfPekOaOWr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 adultscore=0 bulkscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030069
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=sunilvl@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Allow each RISC-V CPU type to describe its cache hierarchy and
geometry.

The virt machine or any other machine types can this information when
building the ACPI PPTT.

Signed-off-by: Sunil V L <sunilvl@oss.qualcomm.com>
---
 target/riscv/cpu.c | 5 +++++
 target/riscv/cpu.h | 2 ++
 2 files changed, 7 insertions(+)

diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
index 3b64fab0d760..176eeba67206 100644
--- a/target/riscv/cpu.c
+++ b/target/riscv/cpu.c
@@ -3291,6 +3291,11 @@ static void riscv_cpu_class_base_init(ObjectClass *c, const void *data)
         }
         mcc->def->misa_ext |= def->misa_ext;
 
+        if (def->cache_desc) {
+            mcc->def->cache_desc = def->cache_desc;
+            mcc->def->num_cache_desc = def->num_cache_desc;
+        }
+
         riscv_cpu_cfg_merge(&mcc->def->cfg, &def->cfg);
 
 #if defined(CONFIG_TCG) && !defined(CONFIG_USER_ONLY)
diff --git a/target/riscv/cpu.h b/target/riscv/cpu.h
index d0e2a6584d90..7a9e738ccfa2 100644
--- a/target/riscv/cpu.h
+++ b/target/riscv/cpu.h
@@ -616,6 +616,8 @@ typedef struct RISCVCPUDef {
 #endif
     /* This is just a setter for env->num_triggers.  */
     uint32_t num_triggers;
+    const CPUCoreCaches *cache_desc;
+    unsigned int num_cache_desc;
 } RISCVCPUDef;
 
 /**
-- 
2.43.0


