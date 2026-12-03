Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37B24606A322
	for <qemu-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 17:36:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I6e0MVGa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CcUr9K5M
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xZAic-0008Tg-Lj; Thu, 03 Dec 2026 12:35:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sunilvl@oss.qualcomm.com>)
 id 1xZAhM-0007xG-3w
 for qemu-riscv@nongnu.org; Thu, 03 Dec 2026 12:34:32 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sunilvl@oss.qualcomm.com>)
 id 1xZAhI-0005LO-Gs
 for qemu-riscv@nongnu.org; Thu, 03 Dec 2026 12:34:21 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3FmNGX1101151
 for <qemu-riscv@nongnu.org>; Thu, 3 Dec 2026 17:34:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=N40UF6r8WKq
 VcAJc1yQiSK6Sq4OBnOLu1s0Aa00Ubnc=; b=I6e0MVGa/Na67VpoP7S5JQRQIrK
 OHAjHrtnN92Vh8KUxDAAvz+LTG//SZeT689ccuUqn2C89SOLzIZGboKVg1tCE4ML
 r7X94eqaWQnvHgGcsJEiO7HcsYcpadtgbdkv+li91Aq+zDxDRt9tmbrnC4C488qN
 BH9JIzxQ8/6WQ4adQH9/TLZjRf0BpG+hsp6NOYzU54hdXaqdOzBXnTF8ZV0tHSjV
 4AP2B7rkDgnmJQHY61Woh376CUB3lZ3FTMCsl9FsZKkNZdCoeDVugc8kHQ5Vgcze
 6YqZodt3zxPgl7Ae8cnreJuB45e975IqiMJNagtmDC7ehTCAtf3gFffnrdg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb2sqk08k-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Thu, 03 Dec 2026 17:34:15 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-386c3309469so13077758eec.0
 for <qemu-riscv@nongnu.org>; Thu, 03 Dec 2026 09:34:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796319255; x=1796924055; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=N40UF6r8WKqVcAJc1yQiSK6Sq4OBnOLu1s0Aa00Ubnc=;
 b=CcUr9K5MvdF9DxmU+S9Y08Q9ijZGH1LEf0UEXCkapW/X7eGTfbDFoEb3tKC2YhHhs/
 JcIkdlo0iC5o5DngQ06lymp4KGz5P5uxKeAkJRM2nm+LbCFLVHJ+wdCorNV6o8am9osN
 /8AiULoHC9tU76IYtLFmB0lUSeEidpCU4W0LSKn01cyQzZUwsa1eMihTJ/9ifcY1gWTY
 psBcl94Jpqc+5N85GsNj2UKL5OKdzAiPtoeXra414OW5vbnWTjPJM3xMn4GjynBnp421
 RNCDA9pzPscQ1ndFUippsGvI/WkBbR5aaCImp8KjGR119dokiKW/mJd2y5NiIKzjcbAk
 8EIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796319255; x=1796924055;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=N40UF6r8WKqVcAJc1yQiSK6Sq4OBnOLu1s0Aa00Ubnc=;
 b=FVUhZwDC8hAMtzAYvDYeDOEaJFkA8QG4+IGY8MGPqmb5K1q9kTZLFgkAM/SO7SntPK
 cztsCeP6d7GHqSy8rBeTAHOWdswxYPjXHFfmgkVcJV/WtE0vzv8uvsdksac8ZKrBHFu0
 QDVFKNgjdpKtatD7/uNrcmlnI4tVgtzJd/CtUyc7Pqz8D3/RR0+YTlxVafUwLvtEM23e
 AQz6Jvv5FwLd3WeZlmHKdi1fwH9OfcuTD9ljy5oMrCTDjGBuO7FdZEo1x55OCMZQYLyB
 kjZxqd9p9WvMkiMVX2/GQ+kqpm5jocVobuNtxX6e+ysU9ACcX1WLzATR3cUq9DhVRaKi
 f3Hw==
X-Forwarded-Encrypted: i=1;
 AL+hErFtX25v96ZH0SLXXbdK1dU2/nOB/6eTyE5EdCFUcvwYkINwzgDhu5ixBvwiFTrNyD1de3Zj5tK/iaSP@nongnu.org
X-Gm-Message-State: APuU4Z9wuou6U8k6I00Bc8u4K7XzgWy3SkZ9bHweaImL03as+jzCJRpl
 +hgNtZU7QDvt01tTk1preQBxJ1gGfDSXg5J9mlsrhDjAklt4mu8dYOW09vRCAkVOkHuw14PE6c5
 hfWiWGkxWgMFAR++DlrrmtgdsH3k8hCzkCjKNuW+FKq4KOR64SSM8VHb2pQ==
X-Gm-Gg: AZFdTZdz+AhxkjbBzRnHcaermd61INwbK2kJrgLbP5RBSGKYBL29npida7S7V0deP4S
 zFTMPwsWjtazye9wWFjJ3GgRL+Jq8XRa3OSx/NHN0XpEPI7gYRoFJC+7YlNAQYIKWSmiioC/UnO
 OhUywI2Kqa0EiDbJbNdyIM8dgGSQZ6pz6kd2Hbe3DrpOpcKfBcpxGPjUBw+lkLlX+ug1OpAtDXo
 IVscQimblk+snG/95SoA5IFrcA8lcGoEfU06zTEtD4uNBcv5g3LPqLygYL4JYQ1OYPcWsoH/b7k
 jCiAraAa7ho13VyvrchZ/4BHDh/2tVmfez0E7VoOEjIIXfF8vrys3rcD/j36Q/Z1WokBtxF9jYR
 dyQW2+lGUFWk5+9eRXTZRnRou4MFvw582j4JSjpEYzoUafulU1v230WfpoiOnxAMHCoQP+JpTk/
 0TOAvqAo9FhcfH5J1f38fVy2KRYFUEmSxIY9A5kxKOEtfztSAuWEk12FiHOH/2
X-Received: by 2002:a05:7300:6703:b0:387:4409:ac6 with SMTP id
 5a478bee46e88-38744090d28mr2868601eec.35.1796319255065; 
 Thu, 03 Dec 2026 09:34:15 -0800 (PST)
X-Received: by 2002:a05:7300:6703:b0:387:4409:ac6 with SMTP id
 5a478bee46e88-38744090d28mr2868578eec.35.1796319254566; 
 Thu, 03 Dec 2026 09:34:14 -0800 (PST)
Received: from hu-sunilvl-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-385666e99fdsm149394369eec.5.2026.12.03.09.34.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 09:34:14 -0800 (PST)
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
Subject: [PATCH] target/riscv/cpu: Add default cache for generic cpu
Date: Thu,  3 Dec 2026 23:03:52 +0530
Message-ID: <20261203173358.992632-2-sunilvl@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203173358.992632-1-sunilvl@oss.qualcomm.com>
References: <20261203173358.992632-1-sunilvl@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2OSBTYWx0ZWRfX/LqkXcE/sHIB
 ljPpV/CPEM75I/8m73YVBPnEKE824g/ajZAZ1HEVmfd2SWVdPTXgi8rmEcUmuNzU5TdEARWcBwG
 NOhoHXbIh4Ex576PaN0N3euOVY3GoocBf3HUmhJ+4rUQNDDmlSNfUBueRFp7wanrP6HvH63rmPA
 O+Por+/VLp+2279uedsLmJw1dgTvNMpWThc8xPw29FRUrib2Ev+AGf1zte5qD19bbkzmVfyOrIE
 kGBeSL5yQkYe39wKq+knEv9lOGLoYp/dNI8Dn6U5R33McnFJR3Qy655HODKCg5W1hld+TfkYmeE
 XopNjUCBzeIyPrST4n5nvJuxWKKh1GbkJTWZvNU6FwrIzV9Zspz657xBivsPjtqWHd+3Ax0QgCk
 Az6o7Pf9mq6TVZNrIN0/j8Olh4/Sw7WRB/cqjrQsEcyLzwwehD+D/ZMiHJ+ETqsHsXzrgV3pGS/
 /U5swPUovGxtmgKdb4Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2OSBTYWx0ZWRfX9n9XX/arm+oK
 1ydi4BDSMXECunGhyLPW8mYzrYaLHoUNOw7M1kgJ3oKB7kq59/Z4EYf8E1My0+OOTlgmsQz61zP
 S0DZUUMNMhUYEPg/WbtNl9Sj4csAXjI=
X-Proofpoint-GUID: NZyRYwYaWjpyot1BZgXh1KtjQGcuDMXg
X-Authority-Analysis: v=2.4 cv=B4IsQ+tM c=1 sm=1 tr=0 ts=6b11a817 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=Qa2xugQeYRvmgjwBDBoA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: NZyRYwYaWjpyot1BZgXh1KtjQGcuDMXg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030069
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=sunilvl@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: Sunil V L <sunilvl@oss.qualcomm.com>
---
 target/riscv/cpu.c | 42 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
index 176eeba67206..b60344606abf 100644
--- a/target/riscv/cpu.c
+++ b/target/riscv/cpu.c
@@ -18,6 +18,7 @@
  */
 
 #include "qemu/osdep.h"
+#include "qemu/units.h"
 #include "qemu/cutils.h"
 #include "qemu/qemu-print.h"
 #include "qemu/ctype.h"
@@ -3451,6 +3452,45 @@ static void riscv_cpu_instance_finalize(Object *obj)
     g_clear_pointer(&cpu->multi_ext_user_opts, g_hash_table_destroy);
 }
 
+static const CPUCoreCaches riscv_generic_caches[] = {
+    {
+        .type = DATA_CACHE,
+        .sets = 256,
+        .size = 64 * KiB,
+        .level = 1,
+        .linesize = 64,
+        .attributes = 0x0,
+        .associativity = 4,
+    },
+    {
+        .type = INSTRUCTION_CACHE,
+        .sets = 256,
+        .size = 64 * KiB,
+        .level = 1,
+        .linesize = 64,
+        .attributes = 0x0,
+        .associativity = 4,
+    },
+    {
+        .type = UNIFIED_CACHE,
+        .sets = 4096,
+        .size = 2048 * KiB,
+        .level = 2,
+        .linesize = 64,
+        .attributes = 0x0,
+        .associativity = 8,
+    },
+    {
+        .type = UNIFIED_CACHE,
+        .sets = 8192,
+        .size = 4096 * KiB,
+        .level = 3,
+        .linesize = 64,
+        .attributes = 0x0,
+        .associativity = 8,
+    },
+};
+
 static const TypeInfo riscv_cpu_type_infos[] = {
     {
         .name = TYPE_RISCV_CPU,
@@ -3466,6 +3506,8 @@ static const TypeInfo riscv_cpu_type_infos[] = {
     },
 
     DEFINE_ABSTRACT_RISCV_CPU(TYPE_RISCV_DYNAMIC_CPU, TYPE_RISCV_CPU,
+        .cache_desc = riscv_generic_caches,
+        .num_cache_desc = ARRAY_SIZE(riscv_generic_caches),
         .cfg.mmu = true,
         .cfg.pmp = true,
         .priv_spec = PRIV_VERSION_LATEST,
-- 
2.43.0


