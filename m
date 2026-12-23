Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30573606A334
	for <qemu-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 09:40:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jmyMgHuH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JV+FeXLB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xgInt-0002OD-EI; Wed, 23 Dec 2026 04:38:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgInr-0002NO-Q5
 for qemu-riscv@nongnu.org; Wed, 23 Dec 2026 04:38:35 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgInq-0001CN-1V
 for qemu-riscv@nongnu.org; Wed, 23 Dec 2026 04:38:35 -0500
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BN92tBj1792644
 for <qemu-riscv@nongnu.org>; Wed, 23 Dec 2026 09:38:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=Ly4ZQLzTDqK
 ewao04YBoYYyvsS0zLR/TUKK1+DcvQ60=; b=jmyMgHuHgOYNiLY+F5eohWohfgd
 MRkRv8L36aR4V5FdswZdRcMY5x0sQILGFeFGMP3JFhV4Pw5Kcv4UQZkPElzCuBKZ
 NfGxL6koHe5eqemUmHO5hgKMfnbcL7HqtzTfzfQxgDV23I+8TahWutPLWQYsHjZ/
 Z4MHVYwIp/srWWYCQCjVfiNf9eYkfKm+Ihoc/yD0eDZH4S8fDMHIjGZCoa2l/tix
 UwamO/7u/1Bpj3lkSKPUD+ZD+MOxq0j3/CPmz7Qt9+NqzU1AQUoL5IheiPw8DBxG
 54de70Fp3Y/G15Xk+5LxD+TzKntRTCUbpqy00nI5jhIJs60iSe9UqtO0XNQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbax847f-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Wed, 23 Dec 2026 09:38:32 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-953c4593a2dso79220685a.0
 for <qemu-riscv@nongnu.org>; Wed, 23 Dec 2026 01:38:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798018712; x=1798623512; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Ly4ZQLzTDqKewao04YBoYYyvsS0zLR/TUKK1+DcvQ60=;
 b=JV+FeXLB+CUf31Qda9o0DxL6I55ngV+1noyLaNdJXIPN9iIJaaoWSxW3lsXUc5felt
 KSsiP5CZL9C8R0pC0UfXP0oc6x7nkIH7y38NBasF0n9XFOnw0Hg1nvGQz3PFnGKWHjwy
 85xgEvaqOIP5P5riGyGEnF/bd1qeKqQfCxJ7oitZwgD+vQOtOndEJDm4St1eqLL+BKus
 X+RJI6TI0olmW1mUUfRT7sEfZ5UVh4SVSqp/OdLVtn2Vr1qdIJAKVf5aah389pfuCLRk
 HrSk06DsAu/3dFzxwrz1A0OOybVqSfYrJ52Kr9hFSo967Qz8dXd48bPz572O95KcC0u7
 +Wcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798018712; x=1798623512;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Ly4ZQLzTDqKewao04YBoYYyvsS0zLR/TUKK1+DcvQ60=;
 b=Xon11lTy8pObxVSH33UyTNo3kCYqDUk0BHzTHiZo5iuAm2zxTzlbhherYPtY8uHpS6
 AjdDDYeW4T/TRX12VJ+ATRIlH0WrauNyNbxImF2AYXgMWdbUWvV7QDDL6+WHjqCYM7Kd
 gCdcM6Au9LcBs9jYe1tinYLNwfYqf3kEJtQa25jyznZ+Sggibpw/TjxSd4ocySoyydQ3
 D2u0G9lXczvaaIG4AgikiDvjL/vkQbKMZIxuRn7jEbP0q/pYUw4bml+xjh8FI6yEUCPp
 MK2RFaUcxneudilLszKfvVfSsDJ4xjw9EgaeZ3Rm8L18JBzHi09d3/8mWIrAaMmV62Rv
 oKMA==
X-Gm-Message-State: AB4q+uG2dl7kgoYn7ADO//fE5V4O2vYBInFuUdZfTLhm/zLZWywRBr/U
 TJxSd2qcZDvk4cuyDXz5mIk/IkSB3KjihiK0oW83qXSkRIL5dhpfIwM+zq3ZlSv2ZcGKNFwBOgL
 FVmjd589WWRnJWijHNrj4CvnDvYJU/ZvscnD0cPzb0bmZmeO4vV+aw6iOhw==
X-Gm-Gg: AZFdTZd11DyaQsxaDarOlV3WIAQzsR+fF3+wteKr8lpHzGjHiGG5OAGD7TNxxWHP0nR
 8uZeA0F1MWopBAPQgpYno4kRDgaBMMTNbBd5cOE24QLTFLjooqaCvoNIdKYun9l9j/WmSrr7qSM
 MEM3uukbdO030Tiz86/cO0mqALOCKJF9I7afPDPYkvF7YizvJSc7igyY9EDH3ufkR/eDaY/U9pH
 CpV0SgYvmrqjxto408cNTelNK4+SzSeNlMyKatEE5wVh46foJjs5v32ORc/IwqKGgO0i8ojvwtH
 mCEaIeWurdMuThdUAuDUtCyFzuwYi6P5gxjskI1Jj60sxDsrdK0I17T4kJLXBGzdSOyt0LlEfEg
 E2lh8sp4tYcxSfeXYAK178VTmkKAuihVTdEjqxyT6+/i1S+dkk4s4P8/f8b84n/QAHshI1ibutV
 k9U/SYG9D+2PP1qOLu/QQ=
X-Received: by 2002:a05:620a:3915:b0:949:6d95:f63d with SMTP id
 af79cd13be357-9562b5548a3mr870911685a.25.1798018711958; 
 Wed, 23 Dec 2026 01:38:31 -0800 (PST)
X-Received: by 2002:a05:620a:3915:b0:949:6d95:f63d with SMTP id
 af79cd13be357-9562b5548a3mr870908185a.25.1798018711437; 
 Wed, 23 Dec 2026 01:38:31 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com ([191.8.109.223])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-951dc34bdb9sm1005054985a.6.2026.12.23.01.38.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 01:38:30 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH 01/12] target/riscv: fix mcyclecfg/minstretcfg read masks
Date: Wed, 23 Dec 2026 06:38:12 -0300
Message-ID: <20261223093824.55556-2-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223093824.55556-1-daniel.barboza@oss.qualcomm.com>
References: <20261223093824.55556-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: ug4oL1ISaaoKnuyxyGJj59PsxdCd7T8u
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfX+Kh1ITk8FaF2
 EaGO0R2pQpw/dtohCip+mDEHyZvczyIOO/GHt1XOPpC8yFSN7An+6GT9AiPGiEIKmp03Syeeqxo
 E0KMdCJ6Br/a4PjNZnRp5jo0L2FvAQ4=
X-Authority-Analysis: v=2.4 cv=Q+NHcI2a c=1 sm=1 tr=0 ts=6b2b9698 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=qIIKOz99e4yQwZhHQXdaRw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=p0WdMEafAAAA:8
 a=EUspDBNiAAAA:8 a=46kp7vDmQXCs8OqrIn4A:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: ug4oL1ISaaoKnuyxyGJj59PsxdCd7T8u
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfX372Yl+jREBl/
 LKWJZyIS9p6H54ZRIimZvg5y4ZMYfQFjQzQHVGbS8es2Ogjf9o48uyfQvX/Hfa1Jh64pPBCQ+7B
 WrBORAa0zPa8RZK53rCgI7iiDfmRXdM21kLuIc0u9Dggg+1mE3nYWxK+LwXWTHZItn+Uf01BqTM
 Oz9vX3VSBxK4eLwYf/P9CEa9rAm9Y1gm1hYxY5wQkfTPReFVAYa8OeZe4J0x2R20slo6Vi+dEik
 2npYpA2LfYrEn2W5c03nyFruKXNeSD37q98vpy/EuPHUYMYy7IqERHimQ9Ib+waglruvskmG0I5
 TU1jM1uJe0MQTVy+DUqF+xXHg1FnkZWrOt9Fl9P8IYR3AiBzfJs0nyxLBXfoVHZWoF8LZihTtkF
 p33BoxHUfFWCK/ICfEFCmgVuhS/YnocayseJAI8yXcdxaeyYCztNiAKPO0c+FU3Fkr7lT6lF+1i
 00gs6KKau0w+ocxJYBA==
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

We have a typo in the read path of rmw_cd_ctr_cfg() and we're not
filtering ~MHPMEVENT_BIT_MINH from mcyclecfg/minstretcfg.

In the rv32 callback, rmw_cd_ctr_cfgh(), we're not using the read mask
to filter out bit 30 (MINH) for mycyclecfgh/minstretcfgh.

Fixes: 6247dc2ef70b ("target/riscv: Add counter delegation/configuration support")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4832
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
---
 target/riscv/tcg/csr.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
index 734b384209..9cf0caea73 100644
--- a/target/riscv/tcg/csr.c
+++ b/target/riscv/tcg/csr.c
@@ -1597,7 +1597,7 @@ static int rmw_cd_ctr_cfg(CPURISCVState *env, int cfg_index, target_ulong *val,
             wr_mask &= ~MCYCLECFG_BIT_MINH;
             env->mcyclecfg = (new_val & wr_mask) | (env->mcyclecfg & ~wr_mask);
         } else {
-            *val = env->mcyclecfg &= ~MHPMEVENT_BIT_MINH;
+            *val = env->mcyclecfg & ~MHPMEVENT_BIT_MINH;
         }
         break;
     case 2:             /* INSTRETCFG */
@@ -1606,7 +1606,7 @@ static int rmw_cd_ctr_cfg(CPURISCVState *env, int cfg_index, target_ulong *val,
             env->minstretcfg = (new_val & wr_mask) |
                                (env->minstretcfg & ~wr_mask);
         } else {
-            *val = env->minstretcfg &= ~MHPMEVENT_BIT_MINH;
+            *val = env->minstretcfg & ~MHPMEVENT_BIT_MINH;
         }
         break;
     default:
@@ -1632,7 +1632,7 @@ static int rmw_cd_ctr_cfgh(CPURISCVState *env, int cfg_index, target_ulong *val,
             cfgh = (new_val & wr_mask) | (cfgh & ~wr_mask);
             env->mcyclecfg = deposit64(env->mcyclecfg, 32, 32, cfgh);
         } else {
-            *val = cfgh;
+            *val = cfgh & ~MCYCLECFGH_BIT_MINH;
         }
         break;
     case 2:          /* INSTRETCFGH */
@@ -1642,7 +1642,7 @@ static int rmw_cd_ctr_cfgh(CPURISCVState *env, int cfg_index, target_ulong *val,
             cfgh = (new_val & wr_mask) | (cfgh & ~wr_mask);
             env->minstretcfg = deposit64(env->minstretcfg, 32, 32, cfgh);
         } else {
-            *val = cfgh;
+            *val = cfgh & ~MINSTRETCFGH_BIT_MINH;
         }
         break;
     default:
-- 
2.43.0


