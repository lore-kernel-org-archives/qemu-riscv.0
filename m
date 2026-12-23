Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA2B6606A334
	for <qemu-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 09:40:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hrlL67XS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WLw2muGd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xgIoV-0002so-FT; Wed, 23 Dec 2026 04:39:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgIoT-0002nG-3z
 for qemu-riscv@nongnu.org; Wed, 23 Dec 2026 04:39:13 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgIoR-0001Ho-Hi
 for qemu-riscv@nongnu.org; Wed, 23 Dec 2026 04:39:12 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BN7pRGD1020734
 for <qemu-riscv@nongnu.org>; Wed, 23 Dec 2026 09:39:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=60Ed1r5u3Q2
 KDgJFoHJHvpKa3fecnLDSIqq1yH7g9Dg=; b=hrlL67XSJikUcvkLtCsIxfAFZGh
 WczlkiL3nmx9JZC4L2mHApyIIz5XTGKLvKm5/66Ul8jb8pFgP/5tozg33sV/MmB2
 CEt1x58CZKTl3fOiILGrwOR2QUXY5NxA4FpvYx2tT/fbMFA6BcutLDODuP/O4Ucb
 qdJMMY8y6ahEKbiKDyH+D5UZhN85usDXKvQEQKTmU6/QgQDmgScpoT4HqY/fbVCF
 /2oOoAxK9zxrz259i6lghRka1hDOZEFOKD7Q9ymv/2ZG6QrSja03bHjHnFDs827e
 /5kFGd5Sv5dekS/878K7sknOm/k/uZJZ14Hege4a/WNXRE60D0E0oEqmZag==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr8q1rqcy-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Wed, 23 Dec 2026 09:39:00 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-9545d18b186so446163985a.2
 for <qemu-riscv@nongnu.org>; Wed, 23 Dec 2026 01:39:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798018740; x=1798623540; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=60Ed1r5u3Q2KDgJFoHJHvpKa3fecnLDSIqq1yH7g9Dg=;
 b=WLw2muGdnYQiOYYzAznuV7BtFJcunwbmJNA/lB99FRPpPc1LH3JP/RvxvHX/EnB7cT
 OtyZuNVcfMngHjCp6+8riKArTjBR2Eo2DLuBJhCOgBT7b/q8nr8ehVAYjIMFAXc3E7vJ
 g8HxpHTFDKiusAR48LTqMeUy60fCsbcKVgiY1+7Y6eQYsAGQv62FRHIdWmHWc5xIoUD+
 uzbvMgmQflylQs9HBObjgb5ldiKV6biNbdGiW0Ogo4PzmQE93VsvtbO19yOscJ+HKjIt
 FgFnJB7g3P/N2uKYPV8HUnq+LzH2ayijd6S3pH/nGtTcqpI9Z9Fr/qLhCIRkoLl3ZQkT
 Mx8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798018740; x=1798623540;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=60Ed1r5u3Q2KDgJFoHJHvpKa3fecnLDSIqq1yH7g9Dg=;
 b=EjarH61lS4Gxv6fGOQp3etMhhM4BFFgjO/RN91RW2FUlmbQcU3wq1A8vNwYSV/OuFK
 Z3wwHMVJWpOYMSG5K82BFQcOwS5aoVieqVnWocrd2qhiG6ahTtGKI4WrM5htP/DyjUhF
 xQQSaw89BD2Dpyvz5Yf/Z5Fd05b6cm4xVp739e/rE1OOXBwHl95PsMbjPoWAYKlukyAh
 BlZemwD+6yGVUsJFrLSkDXA4YzL0XbhIrunTsQt8801SiKFYwriA5mihIyVE4IA1hRC1
 F5cg4ngsd6A4EX7Bn4kHtv1ri6zgzehCwNuTEmWJd03s22tvyyOtT6yoOnWUSfX3uUJC
 owRQ==
X-Gm-Message-State: AB4q+uF1adeYoZoQq9FTx5TXzN26RJ6ZSR9RCdWRq37+nllgVUDfbq4K
 WSDWSD1P2I5WJEekhBRCE4lxF70V7AhIw5IW6cN9qtOvk5iokIUkpecHZ9DMw5xhmmGqyVNq/c0
 l79akcx3wMFQrFfWtrjHVjc57C3DLsKEjhREZQTg77AQ9quTp87Dl9D8Kcw==
X-Gm-Gg: AZFdTZc12XYqsYdmU6ZYjl11A4a3d/4PycPba/HGG4cyPuCzdP1bSNaIBhYlIsHMU5T
 koEOOMnC0IBucjX3cdW7UniFhe6SIy1WJyOxwHrOpnDI913Qt4kaYb1ipzcbUgVvME86+itjTbo
 0dvUxHJkG3rcyub2fA1yI7B2+yPJmY5A8LKmKj6CKKgsB+xg+xdIsDqy5wn8RywRrS0cTdC1phE
 8juRRTuQvHlya9m/YnC1ZsOBjAERS+xvx8s3MNRHdp3I9cA9MHdgaH7MG/2F0QvXujsCBZjQrVA
 HW99BV5755fB4dnvyluQoltUtM5EZ2ok3tY6rn5pdOXsMEfv0bQigdHYaye8gIGiQo6yVuOiv9z
 lm3kFdN7H3wEIfod989fawipMbU8lmVL/RYPTHQOmIfi2GvdSydadXFeInB6CYnXi+TlwJ3Hi0e
 sDeBOC4uDL+kCvf8G15jE=
X-Received: by 2002:a05:620a:290d:b0:94c:9b36:73db with SMTP id
 af79cd13be357-9562a7bdda8mr903845885a.29.1798018739742; 
 Wed, 23 Dec 2026 01:38:59 -0800 (PST)
X-Received: by 2002:a05:620a:290d:b0:94c:9b36:73db with SMTP id
 af79cd13be357-9562a7bdda8mr903844085a.29.1798018739354; 
 Wed, 23 Dec 2026 01:38:59 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com ([191.8.109.223])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-951dc34bdb9sm1005054985a.6.2026.12.23.01.38.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 01:38:58 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH 12/12] target/riscv/tcg/op_helper.c: fix wfi VU-mode +
 mstatus.TW exception
Date: Wed, 23 Dec 2026 06:38:23 -0300
Message-ID: <20261223093824.55556-13-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223093824.55556-1-daniel.barboza@oss.qualcomm.com>
References: <20261223093824.55556-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: knpw_Bt0VJbVBfNwprtI3QUAg4_X86e9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfXzfA//GyxsHgR
 8cgYS68hUl6CSDG1UmPGCIsK2WHugeAQ3J4/TJc2ZG0XI8nueE5jHlxPdtbFgCo6HqLDiDWQAz+
 q3qthXx8lfHKODEK76OFDt45233OHBg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfX9phVvxT2Nxac
 6bSXf+GU8mqGEjlO8AjHU/TfAWXbb9PsL1nEQylJbxlGF3ovcjqzWC7My90UAOJQuFnu7Ymw1vT
 sqAE8jDHfMDgSSegCN1SHhsakkW8KbbPo0/klYnyCMecI1tBafdnOLXkjQdmvhZuN7DSd4uMYLh
 6PfVSpccEQGzvEvPIu2P7QTqwb+dRCZhppNqwHgz7FUZH++rvNECUrdAKE7bBGUFnoKd+105Anz
 9FVD8Z/RG8qYIAdLj9qApefbzrNpRavesxZnyojaiuocVUsLsudLH0yAQppIl+OCmH0PeK5BrEC
 LxbYciKQIXMXMmBj1cXp77KOPbE6Wm21snxVF0RhcfOYQOyjF5oIYqkheOIc6fFSxmFmobDkmhx
 pdjl44qsvEufOXhk1uMSzueA0by655+6j9TwrtkfPqNZDN5cnc4yeFekcWYNO4uotynB9E8l7pd
 W5NRAHa240vGNRuYDxA==
X-Authority-Analysis: v=2.4 cv=eZ6o7LEH c=1 sm=1 tr=0 ts=6b2b96b4 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=qIIKOz99e4yQwZhHQXdaRw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=p0WdMEafAAAA:8
 a=EUspDBNiAAAA:8 a=1A4QO_dvqMaPahx-eVIA:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: knpw_Bt0VJbVBfNwprtI3QUAg4_X86e9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 priorityscore=1501
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230036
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is a case where the spec requires an illegal insn, not a virtual
illegal insn exception.

Resolves: gitlab.com/qemu-project/qemu/-/work_items/4612
Fixes: 719f0f603c22 ("target/riscv: fix wfi exception behavior")
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
---
 target/riscv/tcg/op_helper.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/target/riscv/tcg/op_helper.c b/target/riscv/tcg/op_helper.c
index e9c0207e46..b7bf025713 100644
--- a/target/riscv/tcg/op_helper.c
+++ b/target/riscv/tcg/op_helper.c
@@ -647,9 +647,15 @@ void HELPER(wfi)(CPURISCVState *env)
     bool rvs = riscv_has_ext(env, RVS);
     bool prv_u = env->priv == PRV_U;
     bool prv_s = env->priv == PRV_S;
+    bool mstatus_tw = get_field(env->mstatus, MSTATUS_TW);
 
-    if (((prv_s || (!rvs && prv_u)) && get_field(env->mstatus, MSTATUS_TW)) ||
-        (rvs && prv_u && !env->virt_enabled)) {
+    if (((prv_s || (!rvs && prv_u)) && mstatus_tw)
+        || (rvs && prv_u && !env->virt_enabled)
+        /*
+         * VU-mode with mstatus_tw set throws illegal_insn
+         * instead of virtual_illegal_insn.
+         */
+        || (env->virt_enabled && prv_u && mstatus_tw)) {
         riscv_raise_exception(env, RISCV_EXCP_ILLEGAL_INST, GETPC());
     } else if (env->virt_enabled &&
                (prv_u || (prv_s && get_field(env->hstatus, HSTATUS_VTW)))) {
-- 
2.43.0


