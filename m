Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E0F8606A31D
	for <qemu-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 14:33:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bowPOFfX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HDtkNNRr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xdq4j-0005Oj-49; Wed, 16 Dec 2026 09:33:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xdq4U-0005O5-FK
 for qemu-riscv@nongnu.org; Wed, 16 Dec 2026 09:33:39 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xdq4R-0001gJ-OY
 for qemu-riscv@nongnu.org; Wed, 16 Dec 2026 09:33:33 -0500
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGBcHYF900897
 for <qemu-riscv@nongnu.org>; Wed, 16 Dec 2026 14:33:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=qcppdkim1; bh=LuXMY+NvFnEW4QMnRfZmcCvB+/EfxqNV0bb
 49pOAjY0=; b=bowPOFfXS+K2iGb4C++887Gs8g+dwIvfnad29YKvjElNCeUuZ4Y
 GU+MpH50sMgCHtKqc3AX7WjXdB5d4ddMxww87P4u268N4bGXqhZ7rKeUrBB1tjiE
 4hi2LEMX/oNxQUDNxSPbTs/RDDmIyyKXY4eq2hixBSfqdKCFLYbadmqgSky8UDPI
 RGqrG/zhIZm1x0LR+zDc5xFZXEzD0pA+e8iOh16NvsjzxMCA0pVgYJIYBUJCqIjF
 DR5iNzW7hpLVGnlNy8+B0Snop8qIFI9T4ZTvDukg3EZJnV5nWsH62OcWN9dr+cXw
 LqviEA1XzGUM/1bhoUjtPiLreBJny2g900w==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1t9bg-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Wed, 16 Dec 2026 14:33:29 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id
 6a1803df08f44-9212d968d19so37376606d6.3
 for <qemu-riscv@nongnu.org>; Wed, 16 Dec 2026 06:33:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797431609; x=1798036409; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=LuXMY+NvFnEW4QMnRfZmcCvB+/EfxqNV0bb49pOAjY0=;
 b=HDtkNNRrnM2gs1nijPXHnRdxVPxaFfBMcavntCKKJGqxL/rIgw97IUDC3za9DLnP3R
 PghxQC26N1bXqOIscRlTmfAAnmaR9R0bPmS04wezjUcRwkLlmMVqwIf1iUiuYDm/OlQz
 od9/HSnJ+OQ722IuODmEvYsbhWyR8cqhzU3olbzRIo9FxXRSLlL9XYcp/1bO66HldeKi
 J8nAgojeZUy9pY3wLv1CrE1mpG1IFQdMKQKLmXoobNyUO/12dax2Ztf98/BWwQyntHdj
 J621/OfZmBWcDI0sdV46BoujebLzslxndWVWye7psNbYt2atDFABuubyWdTDARxIMZMI
 b00w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797431609; x=1798036409;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LuXMY+NvFnEW4QMnRfZmcCvB+/EfxqNV0bb49pOAjY0=;
 b=AFlbnFkUWc//0bmUYJrmd2WRunA5reW1jVG77NGH+PaWi1JsT4DpA1Tcxvb4LkN/XP
 JdSdrgXXPVq4Abj2HzXxIzbFbe+oKyp/GlRFPa4h/RCNcwfEr2dMYyBxRhJQuE25dXgK
 R2Xh9VvaRcrT75H2oaUigiVOpWG1D9ZtgPH5I8GvfoFPOIpiyH0VsDstWBi8PWreVYNH
 iUDQMplEISAh4LRVEn6Lk348NsOa/rscBGR7LfjtbY5QY8VlixHZPyWtNT3/A209YLKE
 HSooGnNOXiLGIDqyikuKoHEL+5WcKEbhtUnhuIJaRL4tIBvTCYmfI3q1PON+HQDNP8zw
 t3gg==
X-Gm-Message-State: AB4q+uEzqlIee1NflxCnFGneHnFxcaR0eXf5ykkoz0i9+m2wuwAu8PiW
 7puPpMFTirCl3uXvZQWYf4EX1mQmiaIKlDPRGVuCuFAE8eYauKSAlNtspJ7xbvibbNe2PpexG2s
 qS+TpQnbF6j5KGCDzsr9u0KusSyHdiPD3oHZocJlIH193hKhRYcb/NIw00w==
X-Gm-Gg: AZFdTZdDrSOE7b1C6jOxBknkSzzq/dlg47MGUaAGxOudSnEd7Uyf3jQb6Z2ls6jrJKN
 fToeNyRdox5B2jU9O1ylQJOJSgRy2DQWRs4e0K5erhiU/bxcUgZvVfpzCJR8HtGgr7Z6334U9MY
 rmNW6h2ZKS88M6ZrE4zWkQP7HUUzBnAKKGuRwZauR3dPvhL35hX1zFVK8Q17o4AqjNFAzuQh1rI
 jOn1XjnZ+EAi4JMaMe+1OVGmXX/A5UTXn0AUgaC7ZHTR4DnPaZoWI6WollmpS9wnf0mc2H88/qN
 x+R6bDWxJS2KuAplf6D+kMD0rt4N/NjH423DP2XwVh7R2Sh0A5w4EDlJwODx1JZPvCiNTenoX3o
 x3Kcry10ZNbJ5AmvYJlr4MFuG/nnmjRpEu2IYlElpEQLWIbGAyyM4xbr7FEecFjwHNvjYszsrvu
 1h958dGlRRp7wmMyn9Cu//ekgX+JkRUUwR6s/vhjLhD+5IBgI927Gk
X-Received: by 2002:a05:6214:61cd:10b0:921:e0c2:7d51 with SMTP id
 6a1803df08f44-924368538a5mr37505836d6.56.1797431609257; 
 Wed, 16 Dec 2026 06:33:29 -0800 (PST)
X-Received: by 2002:a05:6214:61cd:10b0:921:e0c2:7d51 with SMTP id
 6a1803df08f44-924368538a5mr37505226d6.56.1797431608640; 
 Wed, 16 Dec 2026 06:33:28 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-924358467bbsm19665916d6.39.2026.12.16.06.33.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 06:33:28 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH] target/riscv: fix sstatus r/w mask
Date: Wed, 16 Dec 2026 11:33:23 -0300
Message-ID: <20261216143323.11367-1-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX4KluER4r/eOo
 dVT9ldM+nPS71zFwPqZgDYGY7bZvy/GvZOn6sNe0+Fvg+frlWqmXCuy8adDVcvSMUcGFx15Y/e5
 PwmeUD9PeA36nP2u0jZpK2Zsw96+FqP8WMmHHmSKK219lDxDfrqDWyt3rn2ReSmrBnlXIJO7zMr
 t1q7HwzlJLEQdbo8le5vNt6OzWuenBY8Q1SFonDMQrnLlvwoVwxjaLC9YVsCHb66UBpodSpv9sF
 WrqX5LuKmRZTqAB4yWXquukmmPr6EnQnpuJdqIsrHyszNYSY0giqjDbAz5+G9BZIcxm/YBqlrwI
 aTm1KLj5oXzOIDPedSb8lSdxfcTb4492Kee7WPYjYZ/StHKGMt0yYqptUq1dmTzL2UdzvQmoAQq
 aV3g+61JCB0wNORGuhFFxtZnzIyhOvVwxcdvqAOtoApQtfbITdn3dVejw5361Qom3Lry/zZHOI9
 ykog+xmxYchoIcwTwpg==
X-Proofpoint-ORIG-GUID: FVx-T3RScQYWMLcnY3JJI2txGj7jh1Il
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX8GD9ZTERCTv+
 kDmpcVhz8O4ElzeFl2TcH90w9biv3U4/wA0O/6/MWVEudpSQAaPxwtQAefH6lou0O2kSJHEveTz
 fcIJxUN1GWpwpC1jErf8unFC0zDh4JA=
X-Proofpoint-GUID: FVx-T3RScQYWMLcnY3JJI2txGj7jh1Il
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b22a13a cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=FNUSB4Eeh7WINj67UZQA:9 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160057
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

sstatus r/w mask is using a deprecated layout.  Starting in priv ver
1.12:

- Bit 0 (STATUS_UIE) is now WPRI;
- Bit 4 (SSTATUS_UPIE) is now WPRI;
- Bit 6 (STATUS_UBE) was introduced.

Since we support priv versions 1.10 and 1.11 we can't get rid of
sstatus_v1_10_mask.  Add a helper that fetches the right mask based on
the current running priv version.

Found while working in a vsstatus bug fix.

Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
---

I was going to send this patch along with other Gitlab fixes.  Figured
it was simple enough to send it standalone.

 target/riscv/cpu_bits.h |  1 +
 target/riscv/tcg/csr.c  | 21 ++++++++++++++++++---
 2 files changed, 19 insertions(+), 3 deletions(-)

diff --git a/target/riscv/cpu_bits.h b/target/riscv/cpu_bits.h
index 1c3b500888..cd2d51da84 100644
--- a/target/riscv/cpu_bits.h
+++ b/target/riscv/cpu_bits.h
@@ -699,6 +699,7 @@ typedef enum {
 #define SSTATUS_MXR         0x00080000
 #define SSTATUS_SPELP       MSTATUS_SPELP   /* zicfilp */
 #define SSTATUS_SDT         MSTATUS_SDT
+#define SSTATUS_UBE         BIT(6) /* Added in priv-1.12 */
 
 #define SSTATUS64_UXL       0x0000000300000000ULL
 
diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
index 50fcba83d1..06b53bd5eb 100644
--- a/target/riscv/tcg/csr.c
+++ b/target/riscv/tcg/csr.c
@@ -1933,6 +1933,10 @@ static const target_ulong sstatus_v1_10_mask = SSTATUS_SIE | SSTATUS_SPIE |
     SSTATUS_UIE | SSTATUS_UPIE | SSTATUS_SPP | SSTATUS_FS | SSTATUS_XS |
     SSTATUS_SUM | SSTATUS_MXR | SSTATUS_VS;
 
+static const target_ulong sstatus_mask = SSTATUS_SIE | SSTATUS_SPIE |
+    SSTATUS_UBE | SSTATUS_SPP | SSTATUS_VS | SSTATUS_FS | SSTATUS_XS |
+    SSTATUS_SUM | SSTATUS_MXR;
+
 /*
  * Spec allows for bits 13:63 to be either read-only or writable.
  * So far we have interrupt LCOFIP in that region which is writable.
@@ -1972,6 +1976,15 @@ typedef enum {
     AIA_SSAIA,
 } AIAExt;
 
+static target_ulong riscv_sstatus_rw_mask(CPURISCVState *env)
+{
+    if (env->priv_ver <= PRIV_VERSION_1_11_0) {
+        return sstatus_v1_10_mask;
+    }
+
+    return sstatus_mask;
+}
+
 /*
  * This function can be extended later to configure mask for standard local
  * interrupt bits 14 and 15, once those get defined in the Priv Spec.
@@ -4378,8 +4391,9 @@ static RISCVException rmw_mviph(CPURISCVState *env, int csrno,
 static RISCVException read_sstatus_i128(CPURISCVState *env, int csrno,
                                         Int128 *val)
 {
-    uint64_t mask = sstatus_v1_10_mask;
+    uint64_t mask = riscv_sstatus_rw_mask(env);
     uint64_t sstatus;
+
     if (env->xl != MXL_RV32 || env->debugger) {
         mask |= SSTATUS64_UXL;
     }
@@ -4398,7 +4412,8 @@ static RISCVException read_sstatus_i128(CPURISCVState *env, int csrno,
 static RISCVException read_sstatus(CPURISCVState *env, int csrno,
                                    target_ulong *val)
 {
-    target_ulong mask = (sstatus_v1_10_mask);
+    target_ulong mask = riscv_sstatus_rw_mask(env);
+
     if (env->xl != MXL_RV32 || env->debugger) {
         mask |= SSTATUS64_UXL;
     }
@@ -4417,7 +4432,7 @@ static RISCVException read_sstatus(CPURISCVState *env, int csrno,
 static RISCVException write_sstatus(CPURISCVState *env, int csrno,
                                     target_ulong val, uintptr_t ra)
 {
-    target_ulong mask = (sstatus_v1_10_mask);
+    target_ulong mask = riscv_sstatus_rw_mask(env);
 
     if (env->xl != MXL_RV32 || env->debugger) {
         if ((val & SSTATUS64_UXL) != 0) {
-- 
2.43.0


