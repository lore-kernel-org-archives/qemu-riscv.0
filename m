Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DC6D606A326
	for <qemu-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 00:40:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dgcEqfi8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VnIek/o7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xdd3w-0004Lc-PI; Tue, 15 Dec 2026 19:40:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xdd3k-000495-NX
 for qemu-riscv@nongnu.org; Tue, 15 Dec 2026 19:39:58 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xdd3f-0003dL-VI
 for qemu-riscv@nongnu.org; Tue, 15 Dec 2026 19:39:54 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BG0EVqk1968157
 for <qemu-riscv@nongnu.org>; Wed, 16 Dec 2026 00:39:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=Mf7KEHut2CA
 2QyFsxKpDjezH0jucSE+MjLagLMBtBGc=; b=dgcEqfi8MjB96b5TtsT9Gl7y7xX
 5rUdj5pFPiy/VZzNnx9eUdD7Xl1Ld0STAsC5RygG85Evd6eYVrY8kzHkKpKtMYfB
 e9kUEDviOLWcrfQfuVj8w8bu4JfHJK/9mARvZbmaBFM9jnjiBKHJM48ROfYDOkTt
 L+6cpicchPTuswhzIig2UFLGd71Pr4VcRskHGge++sXFo9cc2xU3ZuZzxskHCG1R
 UaZe65I+/EDvpL9kqQmTC1JlmqtlWqiBrPn5DbA4BoXcTGXaO453+jouhHODCg97
 E+1O5xjnrJl3FZkCKupe3XLTYsvAL8jMeKdwkejse8CPKlfo9PqZ7N1XxSQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7r2bw-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Wed, 16 Dec 2026 00:39:50 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-536720195ebso26572571cf.1
 for <qemu-riscv@nongnu.org>; Tue, 15 Dec 2026 16:39:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797381590; x=1797986390; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Mf7KEHut2CA2QyFsxKpDjezH0jucSE+MjLagLMBtBGc=;
 b=VnIek/o7Y1njvjII8rhFW7TwdZK+CmkBfgrkKkV0SqW8JXmquOj0HJinbJ0YdOUH7g
 4k02Gxxl9POtz+odLN/yOcIytUnKz4cW5iaVqggyJXC+NPltqy7OeFnJkwiPiAqbTwJ3
 ukZztvcjYlUdllkKQbldPSDekvKMyxP8Gzq/Ncckh/wPJhTyn+rB0eeOqoq88bwB4L6q
 pnUw3HigbL4dBYPn2EmuWDUgHFyZE2jh9i6Zip3SVpXXoAz53NJydibuJGkbvbDCWOU8
 hyAAbeQnePW3ZOAZkVk1d/u2bDK74O06wlqA1nTEXBM43evUKyOsqUTfHu5t0ttNeOJK
 npAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797381590; x=1797986390;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Mf7KEHut2CA2QyFsxKpDjezH0jucSE+MjLagLMBtBGc=;
 b=WGi/0Y5LbHneTTc6qUWPiC56do0unfos8/fVVLw97AnLGrG5ETHIkf4qC6qexn9Kln
 ZLs/trhnPHdLLMXQBBp7waBvNKLqxnOkg7Zbna0Rbt59ve4LLRXQFF/o2r6dHqGkH7Ia
 ulOIYAdKj1w1IE7mIe1nlorCu6c+7imIQvTyI4mPjVgvdetZ3nND8FWIj+j5HNcH2WkE
 489Kw3AzBxHoWHVjPlwSU3yaA5LlgS1CbE9j8Y0lB05h/wl1UaS36T8xtgYyQoqMPEzE
 pyOtASgxTQuvrhWjYvVCr/+8p29NfjgmZejpLpiYIJKa/Jfw+XV9HelpwIPxGpNkyb6B
 DSew==
X-Gm-Message-State: AB4q+uGlsS4e/N3SNnjBYCzg6CQ+kqpAyB5jbAP1IITfY6CY4AAyxKKj
 cl5Y5OxlsUoQpnVH0dQMr2YCP97V9KTMdr0yrs1lOvswYM/ktcuLdJ924zbVUC9EaJE8E7PM9je
 RjMP3sM6bQjWz+rSxYKRwlJJwtQyqO8/mAnp5hmwSsWgz3VOhDFxn0S1fMw==
X-Gm-Gg: AZFdTZdFl06n1HTPEfho7vuLDmKvQQ7PKpX51FcpYa5T/TfVM16ZqZd3lAmHOnwJALj
 4UW226fTqlpRyfO9+5cgn2ILAErwZBRUcQZXWVBRXE36iWN8ULNbPrN6uvw10oxYcGqDZ7kniDt
 tcerBPeTgmzltFmSeCmCNzX5Q3k+utmlcYK150UTyES6ZXdRwJVtrN8BRkbfGwgrBmUlC7I7ho+
 9+OnE/aN40h967KVaBwy8SbkQorq98KS2LfJ0aP+XzOyolBNHOVKWTVbK3q/1k3RqMXWizaFNe+
 QKr7GDL1gplAEz97eCyZsIWqFInJygGujm3Gxjn5wsslRaI7f+yKW55qLiUfeewRPOV0bV2I3Yn
 pPktuSCFBazPiAxIFfrS3iQeMtBcMsNNDbtGipj+KyyepjdZ7jynskJZn0p/K8P5GJvfFhr1YJh
 VIeRrqQJMA7CvfALNAO+66ciZ0VbvPXAZXXsrWl3QUpA==
X-Received: by 2002:a05:622a:8595:b0:560:2109:8a70 with SMTP id
 d75a77b69052e-5603dc7a1ddmr18925991cf.24.1797381589865; 
 Tue, 15 Dec 2026 16:39:49 -0800 (PST)
X-Received: by 2002:a05:622a:8595:b0:560:2109:8a70 with SMTP id
 d75a77b69052e-5603dc7a1ddmr18925701cf.24.1797381589354; 
 Tue, 15 Dec 2026 16:39:49 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5603e09dffdsm7151491cf.14.2026.12.15.16.39.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 16:39:48 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH v3 03/11] target/riscv/pmp.c: move pmpaddr read masking to
 pmpaddr_csr_read()
Date: Tue, 15 Dec 2026 21:39:26 -0300
Message-ID: <20261216003935.8783-4-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216003935.8783-1-daniel.barboza@oss.qualcomm.com>
References: <20261216003935.8783-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfXz747H3OnJ3k2
 dw64pXDFWlLF2l1X5hIUa6JsA4R7svSxvAbdZcs2QJExEHDKOF1s4HRW5lm2Pyy+TAqjup+A6tX
 xU0rtM2Wq73fuy6ObZKWQ2OPJzF8uJR31dnIJfbSULEutUYL3Fse3NKRQXsAzOHZtpxo5rjueHV
 wE3zLE82CBOwxM/Cf0MEovQvpifmb5Sy0JF81lQ6f+5Qh5MIW4mxi1mznghQ7T+uZ+lnGiX9VFq
 eC5zddfsP8DdVBmxeemQdy5Bdi+bJzfX7ns2shgA/+cmPw437YXLnAnSgZEv1Crbk7SaYzJTXa9
 fRobiow9b8OHn5C0w0sz7mt0ctr/eTVrOMkp9IVYfFBbSl9pkpT4eVOQWYcMqmKqCJt5Eux4GRS
 4V9IM+3L8CZPKoPbMAFkc0Mh2FibST+0LEyu9Mn7CR90nMW3pZKl264boxoW0eMy1smjV4x9ScB
 SbKRMhZHz2BsCB0sl2Q==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b21ddd6 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=JF9118EUAAAA:8 a=rMXdXC52fa4Zn43GwjsA:9 a=dawVfQjAaf238kedN5IG:22
 a=xVlTc564ipvMDusKsbsT:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX/wLbvdzh//lh
 oqAnr6n4nwjLb2SOKyQQFjhiUitsENWWVPUG5BZlTdNQqfmcy2Z/6spKQTE4UbQ22Zj5CcKe3Cx
 GDiS3IJqSLvjuEKgEIoDMon8dRIajvo=
X-Proofpoint-ORIG-GUID: ODKCL6EnNcIpzAcq0Gm8bo06UGVR4AgM
X-Proofpoint-GUID: ODKCL6EnNcIpzAcq0Gm8bo06UGVR4AgM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001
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
index 59abd43027..2de091d820 100644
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


