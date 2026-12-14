Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAABB606A339
	for <qemu-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 16:30:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gWJTr5kB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CUo+8+e6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xd8vn-0003Jo-7z; Mon, 14 Dec 2026 11:29:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xd8vk-0003Hw-K5
 for qemu-riscv@nongnu.org; Mon, 14 Dec 2026 11:29:40 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xd8vi-0006Jd-QG
 for qemu-riscv@nongnu.org; Mon, 14 Dec 2026 11:29:40 -0500
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEGBSU63451221
 for <qemu-riscv@nongnu.org>; Mon, 14 Dec 2026 16:29:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=5o5+8pS4GBX
 j8rVLcHTU6d5IpCksVQQQHRNU5lD+2R8=; b=gWJTr5kBFv3lMfnZUTg1Aa7Vx//
 bng9VjMaoaiTxRKaaGU24eK/YRPVPy+xhjzyf9ROiPo4S/fT5ZOB/0Cn0h3PP/PU
 vFfD2jVZW1AjOLZdrzXIRdV46bVuFIBznQC4Hb26YOyH5SgnfOXTj5FRjJ+mhjS3
 V3C11zmfvcLD7PBRhRjZNck15GZX5Q9vRz8d6mX+W93Y114IvP4qtBKKloK/srFV
 WpN2p8R85NHPHj7osksifPLJ6lSV8yaQSL2DXUaaE5367md4XmF2Il8wRmf+55xF
 WsLNZ2ppDJ9ZVqa2omLblsdjpgSuHfvNtngOxGV8fxRA3J1Lzr8XJZBDaaA==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjgtfgxxk-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Mon, 14 Dec 2026 16:29:37 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id
 6a1803df08f44-921d44e2cebso47363946d6.2
 for <qemu-riscv@nongnu.org>; Mon, 14 Dec 2026 08:29:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797265777; x=1797870577; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5o5+8pS4GBXj8rVLcHTU6d5IpCksVQQQHRNU5lD+2R8=;
 b=CUo+8+e6i0BVrS/itQYj6QCRv3+47rZaoEUjAAq1wBkSaWiayNHdDhUjkTHOntZQH/
 wLBRooNWaca0dEdWeLSCX23tIrWl3uBumpHvHSgh+RgfupVXaBM79xnPB+9WNY1qYlU6
 C+VXeeaM+ZtHI2mx/0gA9bo0C0LWhp69J1C2O+kcZR4BCTU81c+L8U08122+yn1hZwDv
 yGqhfzy6LGQ+oxB5jlDWLUPv4pyBYbEYd/xr1mYqz/LEyuP/wVx0GeLNe+pfDqUgEp4k
 TvDl/ekH7TsB5A1evP/96yh1ISv+0tVM78utWVVQQo1NA0o8F8WZswjkMhaub9ZnN6iL
 m34Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797265777; x=1797870577;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=5o5+8pS4GBXj8rVLcHTU6d5IpCksVQQQHRNU5lD+2R8=;
 b=ZOIU80W1ArHya8m2aa3ZPJC7Q2ip84CEWOw8YYIcVrFomPysCnBGvhUFSIsGHBxt6F
 p0v7TwRwTC9CYRLsK5JRX4X0uN+QSCQPuZ28JaliBop+4+cElocEYsu02ev1Gl8e4TIG
 0zxbu0IKndYpEP53tvc0nmCBhTyAh+xCnMTRofLAM4uvaoJQcWM4ymzDwskjZ6QW0Sce
 wDmOFR8aBIK23KOsACMxt4ZnMEv+fLPinwWRxBmBLmkY3X7mKfBpoxkWrXUbKPlm6S3C
 5Cbze+Lff8l4+GTToL274Z4wkLEZ90EzrxqcTLK4fB0vQP/QzR585zBhk+IWT3z5g/0R
 5kUA==
X-Gm-Message-State: APuU4Z/0fskSK5lDI+jvkp4weyVzCoAknn8dMF8O7R3gPlAxwfc1gXpv
 wscsV+qfrHtHjI8fhdJKw5RiFblvZL2SpfvhH4kaG7hpOzNhlISDXrN4nWhoEgjfNTcWZDwByqH
 4dMLXWn48KV122hmyrGdGbr5fTp8a4DncxSIBYm2FyE4zr8Z4mFoRImaI3b6oJj2JaA==
X-Gm-Gg: AZFdTZf9XRW/FCd4WOoFMROb40a7KctmIq8N0pdHFM+LQUo0Yl8zXdrpZkXxNL5AMUw
 7XgH4BdhB152NIYrq/STJLmluqgeisVd5zCzgzvZeuYX+rKQHowOjr1RlfiyDjmcXpgILJv3Z6x
 TgJzJXc4IdTRI0TYPVJLetqDhIy+XgIoFy5KlG9ioxwS/UoXbwjXFT6Ikevq95oFFpNY81Xwrs6
 G/3MMhWWdeb2lTIu87NIYuQHS5a2eQe3SVReK5e/Rqd6dtB86DyZETazP61vLMYmGfPd5emHmYP
 h8mGIvyrt5B6I8DAuT+ntmq4kaZ9m8LthCjHWZg4q7hC7w2xsjorYU7bvjT0Qci2iC3mj1JMUs3
 PW9fgqeDei46M7Nw5L6skjFAVrgc3RcDjcJGDkZucHAOeThNzSbuPV3OYW/RMg8jHWoJ0SNO5VV
 gZyxPkrYXW3yItztncQiGRR/4/DZh6Co1KqxLFTFQ3Jw==
X-Received: by 2002:a05:620a:4004:b0:949:6e15:e1d3 with SMTP id
 af79cd13be357-94b0013d2c6mr1277159985a.3.1797265776779; 
 Mon, 14 Dec 2026 08:29:36 -0800 (PST)
X-Received: by 2002:a05:620a:4004:b0:949:6e15:e1d3 with SMTP id
 af79cd13be357-94b0013d2c6mr1277156185a.3.1797265776267; 
 Mon, 14 Dec 2026 08:29:36 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94c229b3a5csm439303785a.6.2026.12.14.08.29.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 08:29:35 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH v2 03/11] target/riscv/pmp.c: move pmpaddr read masking to
 pmpaddr_csr_read()
Date: Mon, 14 Dec 2026 13:29:15 -0300
Message-ID: <20261214162923.3653-4-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214162923.3653-1-daniel.barboza@oss.qualcomm.com>
References: <20261214162923.3653-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 4pb5-emUdCwhlm3dRdH1CSaNzvTp8i6e
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfX73V7khc2o+Vy
 EI8e7HKf82tZaxLwszv/8gq19oiBW0WrwUgwaJgbR/L6ZhaHaQSQY05Fg981Ft7GQR4BJjNvAp7
 yEGmm5CC21X48J5O9BdXZMg6YUPf3xssX3Xo+XLGatMbqhQOU8bksrzAVMxCp24i95/RGzjxNfg
 JINcXpP8DR1qkLT6UiYvfO6brZRf0WBlHTTxZQEedlj+ySUJqYc7a7PC1we6FVUUZsBJydf6kF3
 Y/xU8R0aLqhVefr1JuGVe1rbd98MrboaZRm/lrVMywC/rIFdij3xysshqEMddRP9KvwFvM5aFqf
 KjzWlKKlIBuMCHE2DlN7iEoCvV7SBmmHuqSNK99QlYrKRmKFXYSPSafY2ODrKRI0sJqQr5mu7wp
 yIkemUkdgMZHa6SPug7Vfb+U34gJSJImdy7fuDs1ZCuaGNQzblio7PG8IJeM9OKatSXlqHs3iCO
 jvFH2zCm1LnxyaC39iw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfX1ge3DKNxiuYq
 eer3lctumbheHshyvThqjNL7gKqM8h84ExOYHXgMQw+U7z3iBce8jNLQYgZ8SW6A4/0nHn6wRoJ
 gN2Npt+rdmacSJ19Jgt6WRZE6K/2HY4=
X-Authority-Analysis: v=2.4 cv=e+GT2qp/ c=1 sm=1 tr=0 ts=6b201971 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=JF9118EUAAAA:8 a=rMXdXC52fa4Zn43GwjsA:9 a=iYH6xdkBrDN1Jqds4HTS:22
 a=xVlTc564ipvMDusKsbsT:22
X-Proofpoint-ORIG-GUID: 4pb5-emUdCwhlm3dRdH1CSaNzvTp8i6e
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140065
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 53cc9747ed7c added the masking of the WARL zero bits 63:54 in
csr.c:read_pmpaddr().

This works, but it works better if we move it to pmpaddr_csr_read().
We'll avoid doing masking for read values that are being ignored and
throwing GUEST_ERROR, something we can't figure out easily in csr.c, and
we'll clean up csr.c a bit by throwing PMP bits in the pmp.c file.

While we're at it, add a macro for the rv64 pmpaddr valid bits.  Next
patch will use it as well.

Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/cpu_bits.h |  2 ++
 target/riscv/tcg/csr.c  | 17 -----------------
 target/riscv/tcg/pmp.c  | 16 ++++++++++++++++
 3 files changed, 18 insertions(+), 17 deletions(-)

diff --git a/target/riscv/cpu_bits.h b/target/riscv/cpu_bits.h
index cdb6ebe032..e063eb0ddf 100644
--- a/target/riscv/cpu_bits.h
+++ b/target/riscv/cpu_bits.h
@@ -449,6 +449,8 @@
 #define CSR_PMPADDR62       0x3ee
 #define CSR_PMPADDR63       0x3ef
 
+#define PMPADDR_RV64_RWMASK    MAKE_64BIT_MASK(0, 54);
+
 /* RNMI */
 #define CSR_MNSCRATCH       0x740
 #define CSR_MNEPC           0x741
diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
index 20eab5dc33..b62f063126 100644
--- a/target/riscv/tcg/csr.c
+++ b/target/riscv/tcg/csr.c
@@ -5826,23 +5826,6 @@ static RISCVException read_pmpaddr(CPURISCVState *env, int csrno,
                                    target_ulong *val)
 {
     *val = pmpaddr_csr_read(env, csrno - CSR_PMPADDR0);
-
-    /*
-     * For RV64, bits 54-63 of the address registers
-     * PMPAADDR(0-63) is a WARL zero field (priv spec,
-     * section "Physical Memory Protection CSRs").
-     *
-     * We'll have to add an annoying TARGET_RISCV64 gate
-     * here to avoid complaints about masking bits 0-53
-     * of a potential 32 bit target_ulong '*var'.
-     */
-#ifdef TARGET_RISCV64
-    if (env->misa_mxl == MXL_RV64
-        && csrno >= CSR_PMPADDR0 && csrno <= CSR_PMPADDR63) {
-        target_ulong read_mask = MAKE_64BIT_MASK(0, 54);
-        *val &= read_mask;
-    }
-#endif
     return RISCV_EXCP_NONE;
 }
 
diff --git a/target/riscv/tcg/pmp.c b/target/riscv/tcg/pmp.c
index 5ea52d55a8..cdcdea64d8 100644
--- a/target/riscv/tcg/pmp.c
+++ b/target/riscv/tcg/pmp.c
@@ -673,6 +673,22 @@ target_ulong pmpaddr_csr_read(CPURISCVState *env, uint32_t addr_index)
         default:
             break;
         }
+
+        /*
+         * For RV64, bits 54-63 of the address registers
+         * PMPAADDR(0-63) is a WARL zero field (priv spec,
+         * section "Physical Memory Protection CSRs").
+         *
+         * We'll have to add an annoying TARGET_RISCV64 gate
+         * here to avoid complaints about masking bits 0-53
+         * of a potential 32 bit target_ulong '*var'.
+         */
+#ifdef TARGET_RISCV64
+        if (env->misa_mxl == MXL_RV64) {
+            val &= PMPADDR_RV64_RWMASK;
+        }
+#endif
+
         trace_pmpaddr_csr_read(env->mhartid, addr_index, val);
     } else {
         qemu_log_mask(LOG_GUEST_ERROR,
-- 
2.43.0


