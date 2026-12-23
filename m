Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B105606A31A
	for <qemu-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 09:40:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XBF2b4hn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vc7IwkMk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xgIo4-0002YO-Fe; Wed, 23 Dec 2026 04:38:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgIo2-0002Wi-5s
 for qemu-riscv@nongnu.org; Wed, 23 Dec 2026 04:38:46 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgIo0-0001EF-BW
 for qemu-riscv@nongnu.org; Wed, 23 Dec 2026 04:38:45 -0500
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BN92o7E1792570
 for <qemu-riscv@nongnu.org>; Wed, 23 Dec 2026 09:38:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=WQSRLXn2k4u
 fsRj/ptSoruwExih/xWpO4SFS/ZogiHQ=; b=XBF2b4hnLQBbKEWKvD6WdB2mTXa
 67sDi7AcSYAyu2DzObNx/pQ+rjU+z9y8FIsRyqLYsXm+OVtr5X2RFQGZVqYaRZgu
 SM/LjEce2JA4BQ3aGdQ5LpgIQ/gaWzIQDWUwiM4JvP4D8M7iSbSbE063JvD/levP
 +JQ6wIsihO1xbl3apOSN/ZwC1qy6NU49V+aoXrGpGAROv0n2qRNt3y1xBYqaKYfE
 QFrh8de5RF1LhHU3+DEBN++z2wUXF4Quj1vPbkx6HrDYx8asGGcUZtB3Vk+SStUu
 F9Xp3m7FnIb8btI9WwZXYA0OhWyjbuHEpF0VglnROSjNkZ7S82TXIPyuGBA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbax84ab-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Wed, 23 Dec 2026 09:38:43 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-9525571f5ccso398695785a.3
 for <qemu-riscv@nongnu.org>; Wed, 23 Dec 2026 01:38:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798018723; x=1798623523; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WQSRLXn2k4ufsRj/ptSoruwExih/xWpO4SFS/ZogiHQ=;
 b=Vc7IwkMkwOhbyfH2HXli2n4fDnn7Op6oYZOXZP17ANwNMclLWJgI5mvpl/z/M5sShb
 qoYmpuGVAp4yuMMipt2peUOIGuXwrKI1C5mMkDLWyZ1oeuz2fKfyC5z9l2cvnZAYoq5M
 gWogHidkCq5/AnyhofTBIWX1cmsqi7UpZLv9bpvoNHMDdyG30pCdPv8WxkwWmiN6UjRx
 ezA79jB1f85R3hOPS3++9Ip8B1kihf8SDHAvf47wykRcLEYaCMe8Q2VRR+GxEhjnEFat
 ANQ8EdG9RnTJjcgrk/CCPZuXjdq7ui+CNi+UEk8omb4BNeFJhd0mShlvsKL721F1a2A1
 oWZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798018723; x=1798623523;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=WQSRLXn2k4ufsRj/ptSoruwExih/xWpO4SFS/ZogiHQ=;
 b=R5eaUktgh5jFUg2CrJ84mK6XZaxDUPdfkODFLm67elknUjgm5sIW0Z9bjdDNG5QZbw
 L/21n0ik9Eu7pg5UoQhWrHX2F0nmbcM1Yb6TjvMP5ok1b8J5dHPUr7WR91xcVQoKP7cm
 Bi2n2RN+DaqUJKY+jwJIVf81Ctcr/Q47GW0jeyTqqtpzCSlWOxFxJ6sfbBYAZskWrWXm
 5IfGmyM3rKmFX+tIp/k5wqt5EjG3lvHiLEkWnZZrZPeF0o/Q1E/HrotI1nRwcTSjzEAy
 Ihy7qeNTXAcyJUy7qUTdsy/Gr7vY5I+Z4jBt1D9Hfs4ehszvmAqZxCCVvOVI6KKVJ/ci
 UJ7Q==
X-Gm-Message-State: AB4q+uFjtV6k+mvvtIEG6SHPx2HYkNQL0VP93cC4l6lH2RyaupSGCrqb
 GxqSVwquGUaNKvQjuj7EHkRo3rMyC/U/aa2NV5bznJXjk4A/+5vpyZDjyOf4kci4J3VqQZ/Yz9Q
 QArHVIPtwQfE0bvLDTiqKnWd3YvvRdUB2S8HgBkgj9dn+r4wp92c8kiJ31Q==
X-Gm-Gg: AZFdTZdbzTjildKz73XEn8YU7tjvsmP7/60mAFny0IXpFNFuWT8Ug8gqD2/ijm/AIC8
 RudaLZzw1PNoDJf6YapcOY4oN7CfrDJeX8GYTp+G787/MGN3AfrtDjpxaqS7TuwngNZ/EIZMy/x
 drQKrnYam25xGr2jxvmscBxO4MwPi3W1Su3D3cXvhMHwHwncaoYZXaNgyv3wUGqtHKcABey1AUu
 COaWvjV3objoa3DGMsquAG4uM6s9yf7CTy2mL/mP5Z9DStpCGT6yky5UPuqhK24c89UfetyYDZW
 xUmFsiexNwn6ytk78m3xEK0UJXGBOwHnKuR3J+LdEGIDZNAWmZknimfvK8TXJLUkjCYmcX405Qr
 MNjj9/J2qVdg7/wcidziHr24+Wews6/1xSXLd3td1WVfe9yExnCkByzcAUit5fGrtzKbAIDjTby
 RHr4o7262+y1zZfZiwTtA=
X-Received: by 2002:a05:620a:690d:b0:954:1230:ead3 with SMTP id
 af79cd13be357-9562a7bddf4mr892844585a.27.1798018722500; 
 Wed, 23 Dec 2026 01:38:42 -0800 (PST)
X-Received: by 2002:a05:620a:690d:b0:954:1230:ead3 with SMTP id
 af79cd13be357-9562a7bddf4mr892841885a.27.1798018722047; 
 Wed, 23 Dec 2026 01:38:42 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com ([191.8.109.223])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-951dc34bdb9sm1005054985a.6.2026.12.23.01.38.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 01:38:41 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH 05/12] target/riscv/tcg: add csrind_xiselect_check() helper
Date: Wed, 23 Dec 2026 06:38:16 -0300
Message-ID: <20261223093824.55556-6-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223093824.55556-1-daniel.barboza@oss.qualcomm.com>
References: <20261223093824.55556-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: wUqPwvCs97EwaZvqsdxfZzk59F3qVWli
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfXyL2udLL9i3vI
 ieqYc5fjmmdyt0BaXtrHpaRV1/e0PcZ6lk2d92BO6XGeWLCcj3hmKo2c1hGkwK5ZTc7h+nMZAHd
 15ffGvcxvos1cc3ErtcaczvRQTpm5ok=
X-Authority-Analysis: v=2.4 cv=Q+NHcI2a c=1 sm=1 tr=0 ts=6b2b96a3 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=qIIKOz99e4yQwZhHQXdaRw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=F6LnTIq8vlvPT4MLK8YA:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: wUqPwvCs97EwaZvqsdxfZzk59F3qVWli
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfX9XBQYEX6DnPt
 dPGz8QTN/JQJS6ij5oKW50RvdzRK+dR/dDeSb1Ghz0Yru3/m7Vu65l8YCFDm+ll3AUOYCSkV1OY
 Dp20y8lkMqzRknqm7dD6TpY5Sj5pGFrG46ly40VwDpEnaWKLbNQUrO3PZKfg2CBl/2rAMuV/oJT
 e2QDalpBaBcQWFA07gyIfFMdTGHAZY8lC/v+XE4aBnwUNkA6pFyGGcs7efwGZaYX9UvB5ezDPk3
 rkF0A77WDiZRiusbKTP/nRQjoDoB/OqtLdu8IFHGU4Z1ZeniDRhHGFp6/7r8NhO0hiKIEUAwVsz
 yiR05pvDq2U/IgeZQzeaVOlLRwxJEOpwH76pJB0SQlyfKNkR6ZHcNzzvT2q9uKA7AA3CSrBQtKU
 az9VDCvZ5LB66cURjj7Hp3KuBjB7c455io0ZDtZ/o5CjSc8b7b4k9O3GcFW8G619qGGV4yfbH4n
 qliQ952uADuPpO8H0lQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 adultscore=0
 priorityscore=1501 phishscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230036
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

There's a growing code duplication between csrind_smode/csrind_hmode
predicates due to new xiselect checks.

Add a helper to centralize the new added logic in a single spot.

Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
---
 target/riscv/tcg/csr.c | 91 ++++++++++++++++++++++--------------------
 1 file changed, 47 insertions(+), 44 deletions(-)

diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
index 3672cb237d..e4f35a81fb 100644
--- a/target/riscv/tcg/csr.c
+++ b/target/riscv/tcg/csr.c
@@ -435,8 +435,38 @@ static bool csrind_or_aia_extensions_present(CPURISCVState *env)
 static bool xiselect_cd_range(uint16_t isel);
 static bool xiselect_ctr_range(int csrno, uint16_t isel);
 
+/*
+ * Helper to avoid code duplication between csrind_smode and csrind_hmode.
+ * It checks xiselect ranges and its specific restrictions.
+ *
+ * 'isel' is either siselect or vsiselect.  It's easier to let callers
+ * handle it.
+ */
+static RISCVException csrind_xiselect_check(CPURISCVState *env, int csrno,
+                                            target_ulong isel)
+{
+    /*
+     * menvcfg.CDE = 0 makes the counter range unimplemented, so a
+     * vsireg* access selecting it is an illegal instruction.
+     */
+    if (xiselect_cd_range(isel) && !get_field(env->menvcfg, MENVCFG_CDE)) {
+        return RISCV_EXCP_ILLEGAL_INST;
+    }
+
+    if (xiselect_ctr_range(csrno, isel)) {
+        RISCVException ret = smstateen_acc_ok(env, 0, SMSTATEEN0_CTR);
+        if (ret != RISCV_EXCP_NONE) {
+            return ret;
+        }
+    }
+
+    return RISCV_EXCP_NONE;
+}
+
+
 static RISCVException csrind_smode(CPURISCVState *env, int csrno)
 {
+    RISCVException ret;
     target_ulong isel;
 
     if (!csrind_extensions_present(env)) {
@@ -445,15 +475,10 @@ static RISCVException csrind_smode(CPURISCVState *env, int csrno)
 
     /* In VS-mode a sireg* access is redirected to vsireg* via vsiselect */
     isel = env->virt_enabled ? env->vsiselect : env->siselect;
-    if (xiselect_cd_range(isel) && !get_field(env->menvcfg, MENVCFG_CDE)) {
-        return RISCV_EXCP_ILLEGAL_INST;
-    }
 
-    if (xiselect_ctr_range(csrno, isel)) {
-        RISCVException ret = smstateen_acc_ok(env, 0, SMSTATEEN0_CTR);
-        if (ret != RISCV_EXCP_NONE) {
-            return ret;
-        }
+    ret = csrind_xiselect_check(env, csrno, isel);
+    if (ret != RISCV_EXCP_NONE) {
+        return ret;
     }
 
     return smode(env, csrno);
@@ -469,18 +494,14 @@ static RISCVException csrind_or_aia_smode(CPURISCVState *env, int csrno)
 
     /* siselect is shared with this predicate: only sireg is affected. */
     if (csrno == CSR_SIREG) {
+        RISCVException ret;
+
         /* In VS-mode a sireg access is redirected to vsireg via vsiselect */
         isel = env->virt_enabled ? env->vsiselect : env->siselect;
-        if (xiselect_cd_range(isel) &&
-            !get_field(env->menvcfg, MENVCFG_CDE)) {
-            return RISCV_EXCP_ILLEGAL_INST;
-        }
 
-        if (xiselect_ctr_range(csrno, isel)) {
-            RISCVException ret = smstateen_acc_ok(env, 0, SMSTATEEN0_CTR);
-            if (ret != RISCV_EXCP_NONE) {
-                return ret;
-            }
+        ret = csrind_xiselect_check(env, csrno, isel);
+        if (ret != RISCV_EXCP_NONE) {
+            return ret;
         }
     }
 
@@ -508,24 +529,15 @@ static RISCVException hmode32(CPURISCVState *env, int csrno)
 
 static RISCVException csrind_hmode(CPURISCVState *env, int csrno)
 {
-    if (!csrind_extensions_present(env)) {
-        return RISCV_EXCP_ILLEGAL_INST;
-    }
+    RISCVException ret;
 
-    /*
-     * menvcfg.CDE = 0 makes the counter range unimplemented, so a
-     * vsireg* access selecting it is an illegal instruction.
-     */
-    if (xiselect_cd_range(env->vsiselect) &&
-        !get_field(env->menvcfg, MENVCFG_CDE)) {
+    if (!csrind_extensions_present(env)) {
         return RISCV_EXCP_ILLEGAL_INST;
     }
 
-    if (xiselect_ctr_range(csrno, env->vsiselect)) {
-        RISCVException ret = smstateen_acc_ok(env, 0, SMSTATEEN0_CTR);
-        if (ret != RISCV_EXCP_NONE) {
-            return ret;
-        }
+    ret = csrind_xiselect_check(env, csrno, env->vsiselect);
+    if (ret != RISCV_EXCP_NONE) {
+        return ret;
     }
 
     return hmode(env, csrno);
@@ -538,20 +550,11 @@ static RISCVException csrind_or_aia_hmode(CPURISCVState *env, int csrno)
     }
 
     if (csrno == CSR_VSIREG) {
-        /*
-         * With menvcfg.CDE = 0 the counter range is unimplemented, so the
-         * access is an illegal instruction regardless of privilege mode.
-         */
-        if (xiselect_cd_range(env->vsiselect)
-            && !get_field(env->menvcfg, MENVCFG_CDE)) {
-            return RISCV_EXCP_ILLEGAL_INST;
-        }
+        RISCVException ret;
 
-        if (xiselect_ctr_range(csrno, env->vsiselect)) {
-            RISCVException ret = smstateen_acc_ok(env, 0, SMSTATEEN0_CTR);
-            if (ret != RISCV_EXCP_NONE) {
-                return ret;
-            }
+        ret = csrind_xiselect_check(env, csrno, env->vsiselect);
+        if (ret != RISCV_EXCP_NONE) {
+            return ret;
         }
     }
 
-- 
2.43.0


