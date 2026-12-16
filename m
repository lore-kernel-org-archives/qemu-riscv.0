Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14AB0606A31D
	for <qemu-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 00:40:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cT+oeTX0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fcxZUPTC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xdd3w-0004KS-46; Tue, 15 Dec 2026 19:40:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xdd3p-0004Aq-4x
 for qemu-riscv@nongnu.org; Tue, 15 Dec 2026 19:40:02 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xdd3l-00040N-FA
 for qemu-riscv@nongnu.org; Tue, 15 Dec 2026 19:39:59 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFLGgfV1982848
 for <qemu-riscv@nongnu.org>; Wed, 16 Dec 2026 00:39:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=vhoGbxtG6rL
 KP88gBjjgt27zARPnld/VljoaZat5zB4=; b=cT+oeTX0devreElMCIPy0L8rQPW
 kOrp2qHYmJ7mlPNlxBB+rNQ1j+m0hAnhJ32AeUnXX/bfr6cFgj9EvVDwZOTVuWdA
 784OXKHePXFTfqLo+SkbEofujCXC+nKYboh8DoHfpOt1f3qzRLBT6oyLKKmlUXp1
 9KF4koDDa8xhfpKRuudHeyYPbLJCT69ct5HjartcKYYQIdYmhxzLNMVeODJhqA2r
 vXrZd659IwNh6LRWB3Z2NXoPuqO041bdx1JbubZOWudkgBmOdzd2G2vcqcIfoOoO
 BBfdeHkFukdv+J0qnIt3SIgbtfvXX+tSg3edr0OjknKwkEMizdzNoWLYpng==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0cgvk-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Wed, 16 Dec 2026 00:39:56 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-55bb7f70b06so26817731cf.0
 for <qemu-riscv@nongnu.org>; Tue, 15 Dec 2026 16:39:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797381595; x=1797986395; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vhoGbxtG6rLKP88gBjjgt27zARPnld/VljoaZat5zB4=;
 b=fcxZUPTCsui9rmI5qG1EHjCSrE6EBF8CXxNwvwrqs1nC+/iviXyL8YysJV+Er1Kh7k
 7nOwjjTqc2Gm+mT3N46L2SFY+s4We5DwY4L02alE+CBeNbCH9wRoKD2nNPUwe361sElG
 pxbJZNwZETAvC3YITSBdCVWJeiPgQwbS7hTsRWE9XQCmX3/ZLMfW1U2WiRCAKdADHev9
 ebJMDHjaQszzMKij8ovpjv1Go/8zuOCDcf3p/AdyS5vcwzRAw6sQstvH8pWpPdJTU8Pp
 i5y5QbXIUkFFEB9KXBRv6UGrdflllwJahakfrPEdEbRG//2yYHRuq3DzGDYi7+LOsxxe
 YqPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797381595; x=1797986395;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=vhoGbxtG6rLKP88gBjjgt27zARPnld/VljoaZat5zB4=;
 b=Cjpq/eGjIcvp4JlYCZmwz6AQ3vSb60briAiAnwaAEulrjCTvJcF28uuZ/UgCDJGUUb
 kTOa8MKWRxgZrKGsfqtV/tnG5GrN1orhE4RRZBrgcwhIowwZzY47UjVn6IYcXgJSSEti
 lDrAlyBNzUtVgYu6MN9DhOLZSilx2dgT1RMmfmLppO5rqF16P97kZf80EgGr+JKRvyxI
 tOxxKIYz69fBU4N/g0t9B8QGvsP6PG8r9KvtrLCy9zTgUoQxGnM7s6f5JXk0PCExhAKM
 v91z6JTx+pRaJYoGvddb2tPomICdDPWCzHqaXOhjGRkR8oMfaM3oKx8eHSFOfvEn4llb
 hv1g==
X-Gm-Message-State: AB4q+uGUdjTxVfHspM7nlUKFupqjJiJ8C4HDNL+wN7/MKT22k0BZ7TfR
 lG1NuewFfHWiFfYOK/AJmN34OFuCDnI77XAzV+FH8HBNBmo0XmHuxo14/S7YGHfUKnY9/KZAdM/
 j65HC4pGowhg+MHBXrUnm1P/sgqGr/xv/vkOYRiX8tJIf9OHMAEOCpH3pcQ==
X-Gm-Gg: AZFdTZdRnhSDYjGEni0k7V28ITMCrhzgLVTQ9lwKLTu9C3fi1oQTQXp6b35897M0Agn
 nHNDF50mVLsH0umRZcfjtmAeKQJh4IpjrBDzpByaLK/N1xQGZBpMJVA3fxVi+I74V3iN2TSlgA3
 ooFUKfyPBHRekQrNx/mQSLmRy0fwcyUM/R4GDOyzj5MXTXIKRhPIrBxI05AD6AoWzM4boicPPTc
 Wuc/pRHfi4FjHXd8rWn7lb4BwE/Z7m/qQi3Mea8UogNTst2eZfhoKA7iPXNckqNJ+z8mVyuJdFn
 Cezf7SdpSBFAYlIjSf6LFG5pZBRdza3cQiv1U1LJS0KA/lRIpuGmxn3+fR3xRSqkWYqJCSuKgUF
 JR7dzJC54lTAkZrhkYjSv/7A1w/J+30XyQB6FONa1II3XriAjXUjK2VulIdr95iV683XC5voI67
 649+r12AkZ5532jG/A2THFao+hl7YPXSACQnaw5dn5UQ==
X-Received: by 2002:a05:622a:4c05:b0:560:3be7:b50a with SMTP id
 d75a77b69052e-5603fdfffe5mr6888421cf.28.1797381595066; 
 Tue, 15 Dec 2026 16:39:55 -0800 (PST)
X-Received: by 2002:a05:622a:4c05:b0:560:3be7:b50a with SMTP id
 d75a77b69052e-5603fdfffe5mr6888121cf.28.1797381594618; 
 Tue, 15 Dec 2026 16:39:54 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5603e09dffdsm7151491cf.14.2026.12.15.16.39.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 16:39:54 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH v3 05/11] target/riscv: remove fault_pte_addr from
 get_physical_address()
Date: Tue, 15 Dec 2026 21:39:28 -0300
Message-ID: <20261216003935.8783-6-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216003935.8783-1-daniel.barboza@oss.qualcomm.com>
References: <20261216003935.8783-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfXzQISAFvzo6vk
 sZd11bQJgbkZJ/jT0ssfheqKR9fZQr2zQmlNiWWhfzoVjjWzB8q83WoV/Y2oUiu1PerH3SKc32m
 RxUt3lkMegn6tt9+v39L8wVK2/rYPgC41tYI5wGTs00IuTpZxP8OTKDp1hx3/ZP+0BhCmdoFn3O
 N8XiBkoF9VXsZRfs+f7f+UD6ZDEcR4HvKuJ80q+2pHZo2xAoCuUvJxWfy6xb91rIHN5bAY55rZW
 LXgEzhuiUviRSRlLBDBbvUt8KfIfg05uMYOEFc3HIJoRv2Vcp1MjQDOw/KTBfZohtHxrrt1tUOu
 3YL5M2epNU2jV5EGhBRCbx4NtmuYrgtWvnszfelU/3yNaBxbNs0FwBY/+iBhURCrXT08MrzEAZl
 hUpvB3ITlOL8sZNPyLTZppeNAi6/5Z0FqbRE1K0DpbaufOa+nxMtavoIWvawwyaMIRrmZ2zG9ZE
 m4dp7YUK9yMw+usBpaw==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b21dddc cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=JF9118EUAAAA:8 a=FRSEYCzRAAAA:8 a=SRrdq9N9AAAA:8 a=EN1iUlGgzw2Tkfjygz4A:9
 a=uxP6HrT_eTzRwkO_Te1X:22 a=xVlTc564ipvMDusKsbsT:22 a=H4N_Y-AU75W7NKDNhZlT:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX6GOxyc9yz+ju
 a2mPJWSTkou+D+xn9cD3DKGhwUSyNoV2LicSSkidhRqwHZTMVpiJErJbq66KEXht+QnBPmSnNZf
 M4BQbGxYpNnQB+3OGDhkwYTwZomboYM=
X-Proofpoint-ORIG-GUID: h8ksx4FJGwiNNs3NNC6Iz7qhuGdoMQ97
X-Proofpoint-GUID: h8ksx4FJGwiNNs3NNC6Iz7qhuGdoMQ97
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
Reviewed-by: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
---
 target/riscv/tcg/cpu_helper.c | 26 +++++++++-----------------
 1 file changed, 9 insertions(+), 17 deletions(-)

diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
index 8a7f30ab2c..23496f5517 100644
--- a/target/riscv/tcg/cpu_helper.c
+++ b/target/riscv/tcg/cpu_helper.c
@@ -1083,9 +1083,6 @@ static bool check_svukte_addr(CPURISCVState *env, vaddr addr)
  * @physical: This will be set to the calculated physical address
  * @prot: The returned protection attributes
  * @addr: The virtual address or guest physical address to be translated
- * @fault_pte_addr: If not NULL, this will be set to fault pte address
- *                  when a error occurs on pte address translation.
- *                  This will already be shifted to match htval.
  * @access_type: The type of MMU access
  * @mmu_idx: Indicates current privilege level
  * @first_stage: Are we in first stage translation?
@@ -1095,7 +1092,6 @@ static bool check_svukte_addr(CPURISCVState *env, vaddr addr)
  */
 static int get_physical_address(CPURISCVState *env, hwaddr *physical,
                                 int *ret_prot, vaddr addr,
-                                hwaddr *fault_pte_addr,
                                 int access_type, int mmu_idx,
                                 bool first_stage, bool two_stage,
                                 bool is_debug, bool is_probe)
@@ -1254,14 +1250,12 @@ static int get_physical_address(CPURISCVState *env, hwaddr *physical,
 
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
 
@@ -1539,13 +1533,11 @@ static int get_physical_address(CPURISCVState *env, hwaddr *physical,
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
@@ -1670,13 +1662,13 @@ bool riscv_cpu_translate_for_debug(CPUState *cs, vaddr addr,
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
@@ -1795,7 +1787,7 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
     if (two_stage_lookup) {
         /* Two stage lookup */
         ret = get_physical_address(env, &pa, &prot, address,
-                                   &env->guest_phys_fault_addr, access_type,
+                                   access_type,
                                    mmu_idx, true, true, false, probe);
         /*
          * A G-stage exception may be triggered during two state lookup.
@@ -1816,7 +1808,7 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
             /* Second stage lookup */
             im_address = pa;
 
-            ret = get_physical_address(env, &pa, &prot2, im_address, NULL,
+            ret = get_physical_address(env, &pa, &prot2, im_address,
                                        access_type, MMUIdx_U, false, true,
                                        false, probe);
 
@@ -1854,7 +1846,7 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
         }
     } else {
         /* Single stage lookup */
-        ret = get_physical_address(env, &pa, &prot, address, NULL,
+        ret = get_physical_address(env, &pa, &prot, address,
                                    access_type, mmu_idx, true, false, false,
                                    probe);
 
-- 
2.43.0


