Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECB51606A31A
	for <qemu-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 09:40:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XzTDS2xG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kvm2nKqM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xgIo8-0002au-3d; Wed, 23 Dec 2026 04:38:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgIo6-0002Zy-Nv
 for qemu-riscv@nongnu.org; Wed, 23 Dec 2026 04:38:50 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgIo4-0001FG-Qm
 for qemu-riscv@nongnu.org; Wed, 23 Dec 2026 04:38:50 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BN7pBZw2160337
 for <qemu-riscv@nongnu.org>; Wed, 23 Dec 2026 09:38:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=gLCg6JBshOj
 +VAab1ty4dy9AenUIoMwEIdCKbs/Lt+Q=; b=XzTDS2xG2M1PFxwNNOmUSnyTh2y
 FCUNH7XxEO44oD+i7VzSEq4jNWQmIu8kdOykcLPdrXjBc4H6Fr88WwdT6Wyu5ROc
 eiDYoVZqU0fXaA7D1FfeCAFlQxJMnGW1Yv31zdFRYRDQcpZgTZAsp4qxmzPXo/5r
 xyyGycn45nqjnOQoiLtCySUDyPJzrZ2Kaay9o46Ehfw89yesgXELQZvVQDlowSTe
 e6BrIGA3+TRph04wqQxJ1hhwfxmLdNo4/4v0jhoKe0vARQItVHZ3wh57AWZOo+JO
 W2Xn+7UXMSoJZVixLPmZXXqfw+EetK8romMGuim7E0yvvjf1eOuCcxJfnHw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr9st8fp8-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Wed, 23 Dec 2026 09:38:47 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-9525571f5ccso398705185a.3
 for <qemu-riscv@nongnu.org>; Wed, 23 Dec 2026 01:38:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798018727; x=1798623527; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gLCg6JBshOj+VAab1ty4dy9AenUIoMwEIdCKbs/Lt+Q=;
 b=kvm2nKqM6282WbSTeuxsSdmnTGKV7NFfAvwtqGdMTQIpVkWsF3dwLsVuUFm+Zf/7g0
 20PYUjDahcgYZ6pJUsWn8CqjKL4tbEr8bPd1urY/YZtbA7zKrVlUBkjmJF8rNhQk6L2D
 ZRf7AdfuE7D13WtZgWdRbssG/OuEZN/McWYyzFmlomD+dBwwth+oMMEvul2+ZkYKIYWq
 WsKeYk6M6mvmmWxzRwd59fSXBYyzwO90h2feTz6KjVO2P54+wIVSJHNjIxi7ECVdlzMs
 isF7J182wD69UHjwZP4sxa5EZ5VcsPZanMmpgzEHZB7rBPWZaXEra+AuW7palYvIZcd6
 LyCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798018727; x=1798623527;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=gLCg6JBshOj+VAab1ty4dy9AenUIoMwEIdCKbs/Lt+Q=;
 b=sdm0Zz5hxyKI2UnrgYCanu9X56rxDDra7LYtSy0f0TGCSN8I/XqM+dZEzU+TkHQEhP
 bjb9B9TmXKY41AGXug3zNoMZ9Qrh/Pme8tjLGWUcy+GL5K7hHWZ2WhroZBvYj+gk3sXR
 HMU9IiPhGaoEpgEmBb4rjKWgFtb+BuqoBIg04D4Z+Mn0zk7T9B2sAubBCLKSeR/2FhCU
 J4ZWbEGXGx5dqVpSMwHhkpnKM6c7w0WNiFkCM6L+yzy9XofgccY/S3kfdOObIBJaoVo0
 qM43Z2SET3MRqlgj7Ru5CRIN3LFfph1A6JCH9+gkvNc7hVZA8BB3/pwIr+nU3b+19OL5
 KFFA==
X-Gm-Message-State: AB4q+uFNbkQ0VHHVYZ+9UBJ6/DL2gnmJmIpGpzFXeDPnOJuGc21jpwKh
 Hu9Re51sBNLLw7RLXXY88PfN7eAASVtQf1lh/WrgF5+3MGaG52PFnD72ElTGYw4ActnmVAy8L5f
 zCc6rQD619A75LaGbZr2oFnWjAJqKmJPNwxJ/8/vrBni1RORO4/gHA+jEQw==
X-Gm-Gg: AZFdTZfUy1mKoDeEaqIJyJphXC4pWRKOxbMLCJ6u2RHCzGHWlNJpoth5hxHAVZuJ3jF
 IYMayBsxKr6JZgKrrDwGCEbEq5AcNrUYrKhIY1l5lJxK1xYptjUTFWkzMZGrsTQhdr81V2AC4l2
 W1Iu2+CV2/2ePd+9vMHKGUtYBrwhlL3YyuULBs9f+n0AitA1QShlkfOPWPyjPSwZnauJAKbs8lm
 3VZYgD5yvBj1AONwM5QjyuGCynkmO2SB3oEAMfvUoqdAshhFmVPdutBzPidPw8DXIrnTAgJoWsV
 ONTtSI6kKRHgtjkM3Y2+JARhDPSI/yvbvxUibgEMrFuJhEsc7cxs4yJkBErLEnVk9kP53UuCROT
 3bubBQ/UFhGm2G03Z80+WPKRF/KCZb/9q40lU+2GEqcjnpB4naSftIXcPWy0NK3JxCnUmR4m3Bq
 LjB3ftpGbAzW73XF1E518=
X-Received: by 2002:a05:620a:414f:b0:94c:978e:6776 with SMTP id
 af79cd13be357-9562c003ffcmr856544585a.77.1798018727204; 
 Wed, 23 Dec 2026 01:38:47 -0800 (PST)
X-Received: by 2002:a05:620a:414f:b0:94c:978e:6776 with SMTP id
 af79cd13be357-9562c003ffcmr856542285a.77.1798018726800; 
 Wed, 23 Dec 2026 01:38:46 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com ([191.8.109.223])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-951dc34bdb9sm1005054985a.6.2026.12.23.01.38.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 01:38:46 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH 07/12] target/riscv: remove mstateen0.P1P13 from rv64 write
 mask
Date: Wed, 23 Dec 2026 06:38:18 -0300
Message-ID: <20261223093824.55556-8-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223093824.55556-1-daniel.barboza@oss.qualcomm.com>
References: <20261223093824.55556-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfXydBsUyHZbOiM
 l4XKY75HmMGUMyAAZN7U2n0CsR/+3N/2suaHjve5cZBKzLp++jatg42VWGerk4omsZFI/nF+R4C
 KgXjNMRn0Z2Eg2bRY34gE4pdVt9I6XM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfXyoGnmAcBY/g9
 gIonSgsrKKCnr7YX87FhKoF+D9h0gdC7bI3/PQ58nEGmrSGg1++t/imPPUkCA+uOG8cA7k7t3jV
 YGs0uP2e2LnWwds/O+BjZ0rHG/lSfoHC2QAr46CQEbSFe9VsoaTK/tntaEdvQlOYd5UHyeElexp
 K0l3oRsYotU/wvbmZkXOXADH4kQxSdsAVnFrxHk+sIuPwQUmg//0iJQX9AxdOCNMg9LsBd+HBEF
 F3QGaguV8LIwyWy3Hw7Gbjh415mCvaMqFn7cUxKXgsbrjn4I+CQWkwdp+XFHFt6XEw8NiRAG3YP
 WGTu174dWtfgn9q2CwAqKfsOr7RMBRS+3Fm2FvA5Aj1rxLZ90iQ1V0Xmj1+itD6E4HFZsfA9ZF8
 qkYLIazM3RtdRi13nq0LSc7ig4OcpSRqGTNGW9XjHchOeVDWN1hzvKQPwS/kmMMUxx2AoteqEbE
 8i0A5/gaWKBYSZ7zLnA==
X-Authority-Analysis: v=2.4 cv=Tv1zFzXh c=1 sm=1 tr=0 ts=6b2b96a7 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=qIIKOz99e4yQwZhHQXdaRw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=p0WdMEafAAAA:8
 a=EUspDBNiAAAA:8 a=6K7xJKWNKd2ZCgWhSCIA:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: 0zCgbpzEaedxljsi9EsnMW9jrRLs1HRG
X-Proofpoint-GUID: 0zCgbpzEaedxljsi9EsnMW9jrRLs1HRG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 impostorscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 phishscore=0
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Priv spec says:

"The P1P13 bit in mstateen0 controls access to the hedelegh introduced
by Privileged Specification Version 1.13."

And

"When XLEN=32, hedelegh is a 32-bit read/write register that aliases
bits 63:32 of hedeleg. Register hedelegh does not exist when XLEN=64."

I.e. bit mstateen0.P1P13 is read only zero for rv64.  And, for rv32, it
it writable if priv_spec_1.13 and on RVH being present (without RVH we
don't have hedelegh).

Fixes: 7750e1065635 ("target/riscv: Add 'P1P13' bit in SMSTATEEN0")
Fixes: bd97e076606a ("target/riscv: fix RV32 stateen CSR handling")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4495
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
---
 target/riscv/tcg/csr.c | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
index e4f35a81fb..e1043bfa20 100644
--- a/target/riscv/tcg/csr.c
+++ b/target/riscv/tcg/csr.c
@@ -3889,10 +3889,6 @@ static RISCVException write_mstateen0(CPURISCVState *env, int csrno,
     }
 
     if (riscv_cpu_mxl(env) == MXL_RV64) {
-        if (env->priv_ver >= PRIV_VERSION_1_13_0) {
-            wr_mask |= SMSTATEEN0_P1P13;
-        }
-
         if (riscv_cpu_cfg(env)->ext_smaia ||
             riscv_cpu_cfg(env)->ext_smcsrind) {
             wr_mask |= SMSTATEEN0_SVSLCT;
@@ -3948,7 +3944,7 @@ static RISCVException write_mstateen0h(CPURISCVState *env, int csrno,
 {
     uint64_t wr_mask = SMSTATEEN_STATEEN | SMSTATEEN0_HSENVCFG;
 
-    if (env->priv_ver >= PRIV_VERSION_1_13_0) {
+    if (riscv_has_ext(env, RVH) && env->priv_ver >= PRIV_VERSION_1_13_0) {
         wr_mask |= SMSTATEEN0_P1P13;
     }
 
-- 
2.43.0


