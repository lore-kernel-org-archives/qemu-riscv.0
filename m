Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01F9A606A31A
	for <qemu-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 00:02:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oWcVflBB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZuS/JYqQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xbRbw-00081h-Jx; Wed, 09 Dec 2026 19:02:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xbRbq-0007zN-Kv
 for qemu-riscv@nongnu.org; Wed, 09 Dec 2026 19:02:08 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xbRbm-000572-8N
 for qemu-riscv@nongnu.org; Wed, 09 Dec 2026 19:02:04 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9NFgpg1062959
 for <qemu-riscv@nongnu.org>; Thu, 10 Dec 2026 00:01:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=ruQu1hcrqpD
 MYMqVYtVe+KPlcNyQC8XTlIfGjNiGlBI=; b=oWcVflBBP8YfsEd4ZfQcxRavWc4
 q7xYSlw5HTs0ohWl4hlvBSkSEfa84oXSZMsw5zOoCDi6kyZ6bRJwaUUaCAaLeb6r
 xX6RLst1mV93qLbLQSeHipyLj435q6yxjpZ9sJmsdnY9N4ZR3qiaCEDqFBHKYSVf
 mgf23xn36mGDEcWXDDFaHd/BXij32pBsIw1BqJ+8q5ktb7g6fSGU5LUql6ZJDW19
 UGaLqhf0NhoM+AFKnWmaLmsH4ZgnArYvpk3nXCIYqGXjL9abh6f0n1GCcDMqw8ez
 pseArnuWggZA8Z0EtQfMKkChC4QWLzWsA1Jz61Rxp5PPZw+JSZHsnbw3LTw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqu7pp-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Thu, 10 Dec 2026 00:01:51 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-94a37bdbae0so238444785a.0
 for <qemu-riscv@nongnu.org>; Wed, 09 Dec 2026 16:01:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796860911; x=1797465711; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ruQu1hcrqpDMYMqVYtVe+KPlcNyQC8XTlIfGjNiGlBI=;
 b=ZuS/JYqQt/B3+e5szreZv7UkQ/AkGmaunKZjbhx24aUeOJUbkhV5JJ6CjakwQb+t//
 LzrxjfkQfLaY769Ol3kHxRLfVDufiQIEw339qq0dvqL7IB87HgrFXV+TcDs96wQI6jW4
 Aa9wwJcU74lcuRLl8TMhjNo3coU8dF5sqLYNnljgltIaqWASKnPv3t42oYApp+6N0omF
 2IdZj0CQiWmZicSZMGJseQSnTAdBHH4xuEH1wz9WD7e3mjOE5yhByArdcYjW6QsHUapC
 M5Eo8bC5M1sgJuXKE7c3pW+KPs3lRT9vKGZTGaSlnNJmI3J9NDCFujiEEQ1UU1HBM7bd
 9SfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796860911; x=1797465711;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ruQu1hcrqpDMYMqVYtVe+KPlcNyQC8XTlIfGjNiGlBI=;
 b=W+c47JtJuVvgl2Z5mh9fD+nQMoXcgbmsn6e8KqCLN6/UGknTXiJVfv1HZvQqSGwnIQ
 2XJRJDG+GcwOXBiOFkNKFX9/uZpNKL5bw1i/DOY8Wdd882zyoL8wXknf1KLZr6qcXtzD
 hfqm/W4C1V0rMbfqvy/2sCQMBoqoBxUpgKrqyr8AQUS18FxaK5EpZCDLoaGbn7oTc7mE
 SzR5xffTQlkHCtoXzBqE2taZQ8kvK+Ey98QNNuowv86XFRwXWuUyHjWe1vSm2/M7Jf9n
 /KV4b883ihX/0EcWeZzmINUNyxEka8t7BZWny5npzdfMr94eCkcM4415N+E94FapYJeu
 +Ulg==
X-Gm-Message-State: APuU4Z/FfY9V29DUtIyMMhbEb4IEIl+YBb50DKtrvidCMgDt3b9oo9+v
 DL0TRiNuVV5Vg7GMbPA5g3Tfjdz3KsUS9RjOG4TbRQfIn4GTj0VkRkb4noilxcNPgCZMhiz2dDv
 q2vaOMGixPS6qXWGzN1bcflwnweV6KAdYBP6vuqKm2rIdoTtWQkGyyhcJnRj618qMZw==
X-Gm-Gg: AZFdTZc8B6LIAFE5rAAZ6sipL1eB9GXuJFETxvpkECnInkC+x+9xTaqzP8dS4CsWyyp
 TSZSZRKF+fnwir1vDw31n5CmjyKtI67yO7t2hEPCyypQiuPa5vSmPqiPA7Ri/Y9TN6H2gVJc3HI
 /pRFJjAnWZsx8323rttBMv/RjiGMtvSe+qIXSfY6JrNkN1+4HMCmX5AZF1OPSgsQ1tVIzVgXhTA
 gxDURg8LsPwWSS/yA619eqn8MxS+7vMRTsaMxv/aqWJjlF89jtCti/4e7lad9MigbRVeVecAIhG
 hoA3yVEUW2CA/JGBHDgCnpx3aqfj+EfJBm9aG3Lm9Z+hMvulIDRVWUbOL22QCfRgs4rLNgP8Jov
 p++viO5nixj5ldenkWMWdjFlz5agjzKbdOCrVauzJB4X6OKqLkxRWcWZcy3VA8JE6iL4FKOV+96
 Hwnc/EFz8INwo=
X-Received: by 2002:a05:620a:a98f:20b0:94a:ce9d:c050 with SMTP id
 af79cd13be357-94ace9dc4a8mr310218285a.36.1796860910524; 
 Wed, 09 Dec 2026 16:01:50 -0800 (PST)
X-Received: by 2002:a05:620a:a98f:20b0:94a:ce9d:c050 with SMTP id
 af79cd13be357-94ace9dc4a8mr310213985a.36.1796860909910; 
 Wed, 09 Dec 2026 16:01:49 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com ([152.250.131.216])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-923c3027d55sm29238246d6.5.2026.12.09.16.01.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 16:01:49 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH 07/12] target/riscv: clear first_stage_error flag in second
 stage start
Date: Wed,  9 Dec 2026 21:01:13 -0300
Message-ID: <20261210000118.1212-8-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210000118.1212-1-daniel.barboza@oss.qualcomm.com>
References: <20261210000118.1212-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b19ebef cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=wX2dV7Am6Ph+F2OxIKrMVQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=BBMmvZHO-MrYnzq4vTAA:9 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA5MSBTYWx0ZWRfX0BclWKD2QWYL
 hYWWY76RJkIFChuHUb1mWXfxk5TGar7rFjZYVF5/ytZnoKZ0rm3O3jzEnExvQVl115nUwbDQ8nB
 QqrfxgnmEfMauDEx4uKCuGDaTbzjDWg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA5MSBTYWx0ZWRfX4RQI5Av4VxHM
 iC9t01/MkyFWgdVNFLRadnePUpjaVaPW7xztOUhwvRy6ZNKIDUMsxC3pe49nu5hGsoe1SksccRg
 RsVE72kYbK7RMALWPvTQga3svjWf+g4oAHvkxmUUXDXyZDk2YboGfs9pPbkASlh8YNvVapk3GyA
 Lum7T+3MSAZaD/tXjwAcMW3i8D1ua4mnKv3wlcG6HzH3Dq1sW80Yh5LNrcrn3cfvJLE6NYQ9iBR
 HhVMy300tmjvILQoyMfkTdTQ0F0yy/ItEaN495Rj9cXAB0yz1aqcrxxYOnIWbeSUBrLP/2XHTsG
 dcDXhHeZ45V42z8XV/Dd6e+HQO1KT1iHBl4yjOF1SDOz3/257/yUklx+zQDGV9/pAKOIynUIKJc
 juFp86Z+IdHUo9k07eMZFwWMiU9e7WA0s8fHHABotKlInuADl+ZtUfyAUsc2xmJ7MFhVyvHCxP7
 pvwaqv+l++2/brvMXGg==
X-Proofpoint-ORIG-GUID: dgmgNFV4sySugPzEH7Y9bP7kQiA3FJGd
X-Proofpoint-GUID: dgmgNFV4sySugPzEH7Y9bP7kQiA3FJGd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090091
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

We can set first_stage_error to 'false' as soon as we reach second stage
translation.  Any fault that happens after this point is no longer a
first stage error.

This removes the 'else' clause for TRANSLATE_SUCCESS making the code a
little cleaner.

Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
---
 target/riscv/tcg/cpu_helper.c | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
index 7676132ddc..1d03e105bc 100644
--- a/target/riscv/tcg/cpu_helper.c
+++ b/target/riscv/tcg/cpu_helper.c
@@ -1804,6 +1804,7 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
 
         if (ret == TRANSLATE_SUCCESS) {
             /* Second stage lookup */
+            first_stage_error = false;
             im_address = pa;
 
             ret = get_physical_address(env, &pa, &prot2, im_address,
@@ -1829,12 +1830,6 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
                               __func__, pa, ret, prot_pmp, tlb_size);
 
                 prot &= prot_pmp;
-            } else {
-                /*
-                 * Guest physical address translation failed, this is a HS
-                 * level exception
-                 */
-                first_stage_error = false;
             }
         }
     } else {
-- 
2.43.0


