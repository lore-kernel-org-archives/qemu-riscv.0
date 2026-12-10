Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE8F2606A31A
	for <qemu-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 00:02:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gmvel39J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ewPKgwsL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xbRbc-0007v0-H9; Wed, 09 Dec 2026 19:01:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xbRbY-0007sQ-ND
 for qemu-riscv@nongnu.org; Wed, 09 Dec 2026 19:01:48 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xbRbW-0004Xa-Q2
 for qemu-riscv@nongnu.org; Wed, 09 Dec 2026 19:01:48 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9JEVJ11658572
 for <qemu-riscv@nongnu.org>; Thu, 10 Dec 2026 00:01:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=XTBsyoRR47d
 ++OeeiC/Dz4/HoUnaZk3qnozML+wC0t0=; b=gmvel39JSNJBUWDrur4+UMWbNJt
 kwKvJ2tDm1vSFJYIRkphkODnDl63do2QK6if77aMzSm1hRO1i2hV0Wjscc2+ahiQ
 aNS2kYcxU5Ami6hN7nOy36DK5L3a+imdNsy5nPyBoSWKbhzgNo8Tchtm6jGfoKqd
 4ou3vSHUn3kghlYPSnlRZHFWVFG3Geh+TmzKqjEWxYKYZP4QNGRISIgz356O/aXH
 tSLNVSsMct1YG/yBtwAxaoaQkaP6EdP281m80rGNxAh3H3LkeWRDFgZsryjbY/Om
 udt4qepc0QQweSlTy3zGaEfZMJ5gb4Y8GuDG45FLSxYf0Hr3U/ZgqRjM7Ww==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8xvabcp-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Thu, 10 Dec 2026 00:01:45 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-923b512be02so20203346d6.3
 for <qemu-riscv@nongnu.org>; Wed, 09 Dec 2026 16:01:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796860905; x=1797465705; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XTBsyoRR47d++OeeiC/Dz4/HoUnaZk3qnozML+wC0t0=;
 b=ewPKgwsLjVBeobajHAkcgPFCUXp4H4TY8bc9RFw40hKv2zzlliMgzJREMgA7y2du+P
 SR7qJJ1Nu/J7YkunWsWVi06Bqjs+phyXdR1MlXE3l/6K4yMRwqoPmEZ3bAHrEIRp2RhD
 83zCLWeS1+8NUxEt//nr/TyozQSc+7Jelqnwkc1djxcPIEh7RfFEUqNEYi67NTNhbKt6
 goC9L5MkDixyvf/v0Ydcfj3Hz+QxT/IgjmPQv1jvZmtafVj53ez77u9NMsg3vLuQrE2B
 LlK358DzwLcRrWWswAlAvOx9NF1GaYTWJgBjuh2peCm3J8XpU6gWsBboERYTPqznsngN
 IZUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796860905; x=1797465705;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=XTBsyoRR47d++OeeiC/Dz4/HoUnaZk3qnozML+wC0t0=;
 b=r33MM+CetnND5Rmd1mVrXj8P+jie2emmo/nAlPkrRPLMVCUiWOaoiiBgexnXVXn0bF
 Q8abB2M9+RH9j6ECJdpzyFyjG3+WhOctsh0RiBRLu1h8YwRA0QQbtQ4DfzfukPWqyA0O
 a9zC/w4h3BjNPiDXyC22CZFh6p/S3bpfnuKwN9+QmArkKIHjkkO1Id5vJMPqcsZsNKuS
 Gl2j2M6AXjzakLnMb27t4f8yI6LzMjJsjDIVXB89QkibKeJZp25pkujPYljRk0mUPMnv
 aDB+9liquGO+syQ23lwpr4RtT/X/ufiuv3ymL+UOPft4gXVN+9e63nL7LR9/64Ur/2E8
 Fo3w==
X-Gm-Message-State: AB4q+uGn/5k70TvpKGtS4jh36P7j97Blw1s/Hi3RLxX3e+10WgXHq+Cb
 tdqFy3YIGHul07IMr5LnJM69wawmef/DDRgGJeymhV6ywNExvaxdJVkQfu03a8Tn7R3siQ3RwK2
 2oUypO1xPgegci5wYS5VQHpxKpOKkVB3uLb7SS7TDxzFHihr1AdJe7+jLsFEvKOrUxA==
X-Gm-Gg: AZFdTZfHz3YJO23aLQOcuLK9ridlw+5VfV4rt6XNHOf8ZWgq69pe7weVKj/4xiV2Ryc
 +Nc+Pi5tcg1Yc6ZKMn0Lf/VlKyQOOXXarU+ro6vc+oM17ewMhFVavm/B0C4e8Esxqc+0nT6nsJ9
 yt6WX+RTmcPQjv8iRGFFhhOP0ddrAV19obgQ/pOJYrXwmAN+Nul6DhQs4wWgrHuvTVGyaMNny4U
 dCY1O11/AqoykGVozTUwBSrPwzxVuYsVTjPnj9Tdh6PTjmSVJPThfQ9S3ykgTf+zkKYRq2p3Pge
 w1YAq4tqcE3zTUwwFciIAZqOSTTEGdQAYG1Bqy0vx4kdTa/CINOYXJJMnl8v6ZFvSrhq8IkUdDz
 YMHsiv95PZhMu2ie+g6GoVSeyuIM3FHEhcVwwaJ7mMBjQgj192Eqba9Z7wMzBi1giu/5yF1QKsN
 f/Rk6WX7Sqe5w=
X-Received: by 2002:a05:6214:2481:b0:921:dbb3:b363 with SMTP id
 6a1803df08f44-923c36f98a5mr70557756d6.22.1796860904984; 
 Wed, 09 Dec 2026 16:01:44 -0800 (PST)
X-Received: by 2002:a05:6214:2481:b0:921:dbb3:b363 with SMTP id
 6a1803df08f44-923c36f98a5mr70550686d6.22.1796860898305; 
 Wed, 09 Dec 2026 16:01:38 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com ([152.250.131.216])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-923c3027d55sm29238246d6.5.2026.12.09.16.01.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 16:01:37 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH 05/12] target/riscv: remove fault_pte_addr from
 get_physical_address()
Date: Wed,  9 Dec 2026 21:01:11 -0300
Message-ID: <20261210000118.1212-6-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210000118.1212-1-daniel.barboza@oss.qualcomm.com>
References: <20261210000118.1212-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA5MSBTYWx0ZWRfX1WEXsSZa4DHx
 7J4/KmFvG+pD3LmqKX0XTUtajkpe9mM70cBGcd7KCJUDcnCFWdkhFCxM2dh0k6aL0ikvfXBtWdE
 55mkD6ohW2z2hh9yN85U6tzF8RgdWbg=
X-Proofpoint-ORIG-GUID: RhfS9HUwpsrrMnThb738coIt857EvAM8
X-Authority-Analysis: v=2.4 cv=Is6L47/g c=1 sm=1 tr=0 ts=6b19ebe9 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=wX2dV7Am6Ph+F2OxIKrMVQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=EN1iUlGgzw2Tkfjygz4A:9 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-GUID: RhfS9HUwpsrrMnThb738coIt857EvAM8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA5MSBTYWx0ZWRfX/HsaFNykI1Tw
 Ne7HAEBcfRpWAWHwF5fctcwrX0OLnuTrlFNwaXrvsc6HDqH7jI/SdssReQgJSwFXB3S2pyH1Cl8
 K9xs3zdiCM9d0p/eUbEwRWPrepfswEIxcW5zSu8G7wzYkZxUi1ve2bQa4+9ic82uRqcMNSgSCUI
 XdZZsZssEdV8JcU2QlpIHpP990B+dN7E4FFd02fkeHQB6PTud6udTyKk8IRuw8tlznK6yzogSAJ
 PuGNL2kapJY5DvbGjYYSNw9TvBqt5WDHooorKKktBTm4VZXPLU4mqQyVkAnWQj+Bu31MeSAb2nz
 7AUJswDpKfC9gknUjjg+qu+SRLk0TwR/1oo9Pq1UKE2s/Eimr40XY/ebqsbwuAWkfmZqKMCDch0
 wOxvkisr/ueOZiUoOb4HmcAWpBbXAWIuSJY2PKAfIVvZKyMNfWtY9ybCGn5CwUcM7xBF96ar/zc
 4KAdnKJcNCPdCT976sg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090091
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The fault_pte_addr is a parameter used exclusively to write
env->guest_phys_fault_addr, a field that is used to write mtval2/htval
during guest pague faults.  There's no other use for it.

Remove it. get_physical_address() now uses env->guest_phys_fault_addr
directly.  This simplification makes it clearer to see when and how
guest_phys_fault_addr is set.

Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
---
 target/riscv/tcg/cpu_helper.c | 26 +++++++++-----------------
 1 file changed, 9 insertions(+), 17 deletions(-)

diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
index 33d6b41ceb..0689bb731e 100644
--- a/target/riscv/tcg/cpu_helper.c
+++ b/target/riscv/tcg/cpu_helper.c
@@ -1081,9 +1081,6 @@ static bool check_svukte_addr(CPURISCVState *env, vaddr addr)
  * @physical: This will be set to the calculated physical address
  * @prot: The returned protection attributes
  * @addr: The virtual address or guest physical address to be translated
- * @fault_pte_addr: If not NULL, this will be set to fault pte address
- *                  when a error occurs on pte address translation.
- *                  This will already be shifted to match htval.
  * @access_type: The type of MMU access
  * @mmu_idx: Indicates current privilege level
  * @first_stage: Are we in first stage translation?
@@ -1093,7 +1090,6 @@ static bool check_svukte_addr(CPURISCVState *env, vaddr addr)
  */
 static int get_physical_address(CPURISCVState *env, hwaddr *physical,
                                 int *ret_prot, vaddr addr,
-                                hwaddr *fault_pte_addr,
                                 int access_type, int mmu_idx,
                                 bool first_stage, bool two_stage,
                                 bool is_debug, bool is_probe)
@@ -1252,14 +1248,12 @@ static int get_physical_address(CPURISCVState *env, hwaddr *physical,
 
             /* Do the second stage translation on the base PTE address. */
             int vbase_ret = get_physical_address(env, &vbase, &vbase_prot,
-                                                 base, NULL, MMU_DATA_LOAD,
+                                                 base, MMU_DATA_LOAD,
                                                  MMUIdx_U, false, true,
                                                  is_debug, false);
 
             if (vbase_ret != TRANSLATE_SUCCESS) {
-                if (fault_pte_addr) {
-                    *fault_pte_addr = (base + idx * ptesize) >> 2;
-                }
+                env->guest_phys_fault_addr = (base + idx * ptesize) >> 2;
                 return TRANSLATE_G_STAGE_FAIL;
             }
 
@@ -1537,13 +1531,11 @@ static int get_physical_address(CPURISCVState *env, hwaddr *physical,
             int gpa_prot;
             hwaddr gpa_paddr;
             int gpa_ret = get_physical_address(env, &gpa_paddr, &gpa_prot,
-                                               pte_gpa, NULL, MMU_DATA_STORE,
+                                               pte_gpa, MMU_DATA_STORE,
                                                MMUIdx_U, false, true,
                                                is_debug, false);
             if (gpa_ret != TRANSLATE_SUCCESS) {
-                if (fault_pte_addr) {
-                    *fault_pte_addr = pte_gpa >> 2;
-                }
+                env->guest_phys_fault_addr = pte_gpa >> 2;
                 return TRANSLATE_G_STAGE_FAIL;
             }
         }
@@ -1668,13 +1660,13 @@ bool riscv_cpu_translate_for_debug(CPUState *cs, vaddr addr,
     int prot;
     int mmu_idx = riscv_env_mmu_index(&cpu->env, false);
 
-    if (get_physical_address(env, &phys_addr, &prot, addr, NULL, 0, mmu_idx,
+    if (get_physical_address(env, &phys_addr, &prot, addr, 0, mmu_idx,
                              true, env->virt_enabled, true, false)) {
         return false;
     }
 
     if (env->virt_enabled) {
-        if (get_physical_address(env, &phys_addr, &prot, phys_addr, NULL,
+        if (get_physical_address(env, &phys_addr, &prot, phys_addr,
                                  0, MMUIdx_U, false, true, true, false)) {
             return false;
         }
@@ -1793,7 +1785,7 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
     if (two_stage_lookup) {
         /* Two stage lookup */
         ret = get_physical_address(env, &pa, &prot, address,
-                                   &env->guest_phys_fault_addr, access_type,
+                                   access_type,
                                    mmu_idx, true, true, false, probe);
         /*
          * A G-stage exception may be triggered during two state lookup.
@@ -1814,7 +1806,7 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
             /* Second stage lookup */
             im_address = pa;
 
-            ret = get_physical_address(env, &pa, &prot2, im_address, NULL,
+            ret = get_physical_address(env, &pa, &prot2, im_address,
                                        access_type, MMUIdx_U, false, true,
                                        false, probe);
 
@@ -1852,7 +1844,7 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
         }
     } else {
         /* Single stage lookup */
-        ret = get_physical_address(env, &pa, &prot, address, NULL,
+        ret = get_physical_address(env, &pa, &prot, address,
                                    access_type, mmu_idx, true, false, false,
                                    probe);
 
-- 
2.43.0


