Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE0D5606A331
	for <qemu-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 16:31:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LDXThdGM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dN3eCtN/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xd8vr-0003M2-IM; Mon, 14 Dec 2026 11:29:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xd8vq-0003L9-7t
 for qemu-riscv@nongnu.org; Mon, 14 Dec 2026 11:29:46 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xd8vo-0006KS-2m
 for qemu-riscv@nongnu.org; Mon, 14 Dec 2026 11:29:45 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEGB0HT2254129
 for <qemu-riscv@nongnu.org>; Mon, 14 Dec 2026 16:29:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=uo+NDl2p2np
 k4wa38FNrjp0A1NVg8TLuISdUnqbwMLY=; b=LDXThdGMGM5XyHQX4gsZAX/bUhu
 h5R1/HNRGt//0VU6XCMbzIYPGhO8ViutuvPUefK4/Xgx+mphOHGcKwWYrOnIEMOF
 Vgjf3bA2hlgqozeRw6HASkeOCoHkDFWs5qSIMwJprzemowV5w+dVSyPg3OcCmART
 FaXe54ZFPbzxyy8mnZk9n9hDcU2ULI0apNNQxDlJPVFYLA5oOnNaKMSgNnIu6YuE
 vIflUFmI0rrMaXc/W66XdcHnXHwb18tSqDcsYmPEHbtlaKAfacS1Jhnv45QUPFla
 eJ6nC/x+w0c681+SJhLwqIaQecP46Hvn6rz7ppvuKAtgdZuKbOggL08WFiA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje989hvb-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Mon, 14 Dec 2026 16:29:42 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-94b08031759so367770885a.3
 for <qemu-riscv@nongnu.org>; Mon, 14 Dec 2026 08:29:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797265782; x=1797870582; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uo+NDl2p2npk4wa38FNrjp0A1NVg8TLuISdUnqbwMLY=;
 b=dN3eCtN/dQJdAMgFD+Bk8+wgeAC9mdblikMxF7z9HmUOF50PB7x5etTmCGdWE5yaNA
 F+bRkzp1GHrGqXByPrxGBpRZxliGvJmW2CyGNa7GAqaWkeHowNAlz5ZfPDbuHhD/5r/n
 NGwFVjU1Y8sGHdkmiB8Fn9gDd+xatca4QoKs/AeQZLAn9LKW8ZBcpWLTXTI5zMIuOZwd
 La0WlwaEeQmY5ZJmtRLH/aVKFqMV1kzNJsJzriAcuKUCh1CFpODDe7la4vs8sfJpX1cg
 OHYDj98wkWPeL/xr6TFfzFlPsT5sxlgqt9oSfPQJSAiyRI8q7XnEf/dlRXeeN6/79tSL
 JyVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797265782; x=1797870582;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=uo+NDl2p2npk4wa38FNrjp0A1NVg8TLuISdUnqbwMLY=;
 b=PckeFOJvJ494D+giny7nib8p9wHpPxL/SBsI5cYNSQR8c1QH2ECxrF2uyx7cLet6DZ
 E0wP6oFTnRBuiU0NUot1+BWElPNeOR9hKSqX4bWFwtz1rpjccuSQlpHvvH+G6ABdId1t
 gLia1R26E0UNuw7RNkVTC80A8YKDhjvBxnmDUKwDnEBCYrVEXwoFhOy4kNWREZ0RAoIS
 gu/4Z+Tq+xuk/emWCMDdP4eN1eGw7NVJlNg0R8w8xjEtOH1JaPyiU1c2/VJEQJXezyR1
 jKnTYD7ROEqKrjpwZ3BL3cgfQcQ8Cjzu/pfanQPoDHFqd01PTZFVhpZ4h8RI8c3EAy+G
 2mGA==
X-Gm-Message-State: APuU4Z9MBwdpJkozNjLz4spgcEPhAxUuzUpyorkZK/9Ei/xFtNIKnMxv
 YjyBQpENDOpkkcMjeH4HZTiYNb99kGfWNsDyb9gg9sd1TdYBIhYHw2JDJ9a8NC8+J+3429fKPZX
 XlaJwAbGY4TddYz2sqQkTcoFIdnl7h5togTWQakbhKkWiJClR4cxa8vCUzTTFKtAkvg==
X-Gm-Gg: AZFdTZc+RJBDQUuS0vCraqseJDjtiay678ELlS6GKkt+weGY4y8BB/2nmqkCR8k/2uN
 r4kwLkz2v8Xf+gceILgov04iF5n5+kQurdG8Nv/tG8Q2WCJtSKUSg5eET/hGXVxzlvoiR5NFANs
 gMVXo8NorkamM8kLXBjVBDIvUiyelNBKxGMc+H79MsCfYOEjf0CElJSgL5tUwm3z8O3KRF1Fnoz
 drcyhBDJmG5M+vJRV60U3oBhRIJRDnsfnLLVxEV+3RkOKuYFBT8iSJ7mFYVUaUpobNKv0PS/GCt
 vUw136V31fd0I07HShBriiJegxegJMutQI0/aMNClSNzbYLdSP2VEDoLZkp2oY5/DXdXkkGtfoN
 2EvsX6KYlCOCG8is74vuh1RNeCTg3F4kslAHzSoqWA1qnzFHKp9I1paXwhSqwYJeqPTmCWX+6GQ
 1zJ24mQY69s/Oi6W5nuSZ9Us7wX4lCs5plkX94KzGklg==
X-Received: by 2002:a05:620a:2a08:b0:94c:998a:1214 with SMTP id
 af79cd13be357-94c998a1452mr486861585a.75.1797265781626; 
 Mon, 14 Dec 2026 08:29:41 -0800 (PST)
X-Received: by 2002:a05:620a:2a08:b0:94c:998a:1214 with SMTP id
 af79cd13be357-94c998a1452mr486857885a.75.1797265781181; 
 Mon, 14 Dec 2026 08:29:41 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94c229b3a5csm439303785a.6.2026.12.14.08.29.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 08:29:40 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH v2 05/11] target/riscv: remove fault_pte_addr from
 get_physical_address()
Date: Mon, 14 Dec 2026 13:29:17 -0300
Message-ID: <20261214162923.3653-6-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214162923.3653-1-daniel.barboza@oss.qualcomm.com>
References: <20261214162923.3653-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b201976 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=JF9118EUAAAA:8 a=FRSEYCzRAAAA:8 a=SRrdq9N9AAAA:8 a=EN1iUlGgzw2Tkfjygz4A:9
 a=PEH46H7Ffwr30OY-TuGO:22 a=xVlTc564ipvMDusKsbsT:22 a=H4N_Y-AU75W7NKDNhZlT:22
X-Proofpoint-GUID: 0k8IWvfRrqNOFu0PviB9_uG7K8DDj_QO
X-Proofpoint-ORIG-GUID: 0k8IWvfRrqNOFu0PviB9_uG7K8DDj_QO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfXyUT9TF1Gjjm8
 ic9zS1/RNdgDCV/VjfPEZbngcuUyVrpPrO29OfeqJMMDXYln9S2cDMSM9Umqj3PNLBe1hRUEJt7
 6QWF8l4TL77NuVybH7Kv9QSzjI1RzRA20lZ0NZKTGF0b+nzqIpl2AtsbNmTYGDM2zyp8vldT8He
 q7xPhMzpjrpu8RKlvALODQ0B+kzGVXIOG9LtI5kK3jMSA9m+jFqgLJrVJKbn6pHgFCMXIY8yjLj
 WtzIZHd5b/4lmy7V5tL5MBscTB/FwRrM9XHwTYilyW5CItYismF6WW91n8GPQFOTAaW/SFGHo8Z
 lhYeOkIk1sj4SlkF5dgIH8B2vyGUmT9s9esP0S3DPG1tD0TfL0C686N21+uTXboNUSTi5KD8ILX
 k/UFkLSOf3L9scQbXJQlS1Ukm2S3WQXX1luBcCR0mRDNydDb7Y6zO86sazOuw71Rq1bqRmnU8yZ
 ix9ACMpvZG4zqil+Pvg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfX0PztI7TAgcmM
 xwxOSs4gEzbtrIMDwz2md2lM4sySgc0maAFDh0tphzX3KsrEv0ISGa2ATBR7YsBMYWoq3wbK031
 ap0e9iChUTqwd5VLgKx7J9zSFcDLChA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140065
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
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


