Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8211606A333
	for <qemu-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 09:39:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gFrXvRS3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ed37nEHz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xgIoF-0002eG-Vo; Wed, 23 Dec 2026 04:39:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgIoF-0002dn-4j
 for qemu-riscv@nongnu.org; Wed, 23 Dec 2026 04:38:59 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgIoD-0001H7-2F
 for qemu-riscv@nongnu.org; Wed, 23 Dec 2026 04:38:58 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BN7ox4J4111495
 for <qemu-riscv@nongnu.org>; Wed, 23 Dec 2026 09:38:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=4QJ/3zPgFd3
 XlCZguuJAcm+0aCnLf5F5PT1klFxHQ/k=; b=gFrXvRS3ORB/qDTIMKTM3hIWPOz
 YnXSAnuKtaYRFhRuyVpnhHJJNE3YWbD4au5yRqilG6VAP6jjSbXtk5l4T0In1Kyg
 BeJYaEWtH47qUlG/FpYeTpvwp2oApJLdkBEJL85+O0pccAcEZJ/sACwX2gDBNU8Y
 QAkkzuVC3CTBI5+94T1yGLQDnf11sFHm6fVkqq81Re77/ynpsObg5/VWjssLOFjT
 GVOxXhm8jW0imfTRqyUYCPzAlibGZxat5pnVFyT58CZgoSxP0kjgQivC4n57S3vT
 uREv5s+A99Fu31Y4Y5kPyIoAsCQM1pMHw3GTbp94HiYk77aqvyZ4os65QJg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqtmqur79-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Wed, 23 Dec 2026 09:38:55 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-9538d0fc59aso347079985a.1
 for <qemu-riscv@nongnu.org>; Wed, 23 Dec 2026 01:38:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798018735; x=1798623535; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4QJ/3zPgFd3XlCZguuJAcm+0aCnLf5F5PT1klFxHQ/k=;
 b=Ed37nEHz+XIVkIjOxvEpheqLidCY49+hpojfdqVny46mzp5N34nTpm9kaZmAWAKFNw
 edPlRIuxdT39e4UDWoNATgc6qIXqHUEKH3sCugzhGT8goleiedztsJrvHeNSz1825zLf
 nQFphfupWaCAszKgvuk3uqjG6blj+O2hWuiH81nqMJuk71biJTl2lRQzYTulIETEfIYS
 ttZ4qTsq4Qt0FbrjIZ1ucHcnPWQjUNhMpOywbAJZ+EvQINLtKQh34Z3JTSBQIPSDStyx
 NeSIxsJ6jsOX0yBprroi/U9W6bbPvXOgQEueBGeesvBNNwJyHBOAJzARI8Y/NITFp490
 8JZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798018735; x=1798623535;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=4QJ/3zPgFd3XlCZguuJAcm+0aCnLf5F5PT1klFxHQ/k=;
 b=G+zQ+bsXGcU2mivAI54sFeakU81L2jOuOMg0r5LlGtay8PyxYG/dbP0XMXZIEU1yCf
 GA1ctBj/nzWPl8IXJp9NkvRA8lzF33WBVEmnYJzpt+Q6TKkbQTHXAEE1ATXj3+JxyEZq
 VGucenhACfr8pv0iCyx0ZzXY8YqarfswRDq7Tf2A6SSuogkJf2lq4qgpl7U1SkCrvWjn
 TK2ZRZG6bnyftuzqVJ7ZFiK5gTzJqZbHaYLnlN72tVtxjx+9rjEfzdV7Cg6ujXNvBvRp
 CJyixE0sD8fD/qDMB4GYYGDAcVUYl6UCr8a37T78UQn5O9K2FPEZ683fWtzOIpGI9Ymd
 0P3A==
X-Gm-Message-State: AB4q+uHvPOUfvD5lJ4kD9X9LIQpJauilp/HhdBSslqFQjVD41dMxYmKD
 3tlDXzNKWtWsHWn6umKm6X3xffGKnx7h6LqPInmXs2KhVs9WCmNncVCfieEWxo0mEQrVO8ZMh9U
 uWjPN9Fl+eaaJlNKpbnTFCptpGRB1wf3MgZ/3QcL4kSSsysf00xNABit7HQ==
X-Gm-Gg: AZFdTZfqcXGi06o30lHHhplVuTYqVLKrDqVtTRiTXHtVVyzhfsokXFQ30CNrxsIE5ZL
 INn0BS8u2I2HMj05zt6TUzbmBgGVOTqKBz1JRforih5n9U/aZbOcQWIAQOsvbjdsPyAbItYhYtb
 PyAbmPQal4niCbhhliTD6qlQ+OepYdnDwd/qyjmxsBvTXcU3tcoQNVK1ehqhG/axjlWXN0La26G
 uZohZ8HDkFS9KkDQ3Q8CjRabRsR7MO6fO3no9qeI5dG8DiObXRExXJ7WfGPiiX3xOtsP2jHoJwo
 nSFuwW76Sfgqy8IIh/htT6q1a9JbmI13RjOZopWVxJD3YHZGc4vxfxrwaDgbPYgUIxejvzhPTxR
 GX5tydiDP2NBWIZ1/9BJ8vNmel1w5Fgjio6y03lrwKF1IZl/S6nvkw+vculOOhZKZCMiVUXRXfd
 JcDw943O1FVRTJGfYOMjk=
X-Received: by 2002:a05:620a:2587:b0:949:7fc8:c71a with SMTP id
 af79cd13be357-9562784234cmr845822285a.3.1798018734653; 
 Wed, 23 Dec 2026 01:38:54 -0800 (PST)
X-Received: by 2002:a05:620a:2587:b0:949:7fc8:c71a with SMTP id
 af79cd13be357-9562784234cmr845819085a.3.1798018734189; 
 Wed, 23 Dec 2026 01:38:54 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com ([191.8.109.223])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-951dc34bdb9sm1005054985a.6.2026.12.23.01.38.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 01:38:53 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH 10/12] target/riscv: fix bit shuffling in rmw_vsip64()
Date: Wed, 23 Dec 2026 06:38:21 -0300
Message-ID: <20261223093824.55556-11-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223093824.55556-1-daniel.barboza@oss.qualcomm.com>
References: <20261223093824.55556-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 1FPHDWMerMuLa-55ov03StxJHmkYfQRp
X-Authority-Analysis: v=2.4 cv=S+NMU4sP c=1 sm=1 tr=0 ts=6b2b96af cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=qIIKOz99e4yQwZhHQXdaRw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=p0WdMEafAAAA:8
 a=EUspDBNiAAAA:8 a=UYWrfUHtn_bZGgKpvOMA:9 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: 1FPHDWMerMuLa-55ov03StxJHmkYfQRp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfX95pS1dDZ+9DL
 SB3yeA/yVNiIveMvjpKWsZEhtG/agcljTgYCzU5jKcwSfNn/IHNx4i6uniSpShPnuqkntwZQ7lC
 jdHeBIuuUTOM7U2ZgLbcaOVaoTISEos=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfXyunPOvIStSeP
 JskDJBxYlvFE5NbuwW4JVHDGXf66x0BbddicQ+jks5FHIQDyQZuWVCAQyr9IHRAVX9pa8PJB1l6
 IOliJ/1D+6G04LHcha2p1t6WLtsB8YexMQB67UgIKEq9gfAi9SitQrE6ngxYAyi66V+6zISiqPZ
 ZBeGcceJOsWmlBtULbNeMGPJLdmAZCHVHQdEiM4rmAbot4F9G2D7VHgx7TQbZP+OanDngr3IY/N
 AYa9cbitNHB4yGt6aJ0QB4WoCknrK3eZfnfQKjZdZ2b2YIBzGSXybQ6wXBo1prpFwe4fNv0viK6
 /SiF9PYuGz/xtVG/5NBbfIMnbcN1RnR2AQ42/JofYJGGr9Y95mZ02ww0HWyKEzBSxOQqpz1ZQTC
 459vmtteh04PLH3qJi89Gr9vPDWShIMejmSqOpDJxzz1kAm5jX0nI05TQ/nEmaTFcasLj0EZ2eV
 cTNNM6EvwlhlkBVnBcg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230036
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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

Bits 2, 6 and 10 (a.k.a VS_MODE_INTERRUPTS) are not read/writable in
vsip.  Bits 1, 5 and 9 are, thus we do a dance with 'vsbits': a rshift,
clearing it and then doing an IOR with 'vsbits' lshifted.

This works, as long as we remember to to clear from 'new_val' and
'wr_mask' not only the writable values but also the non-writable.
Otherwise bits 2, 6 and 10 will end up spilling into hvip.

Fixes:  40336d5b1d4c ("target/riscv: Add HS-mode virtual interrupt and IRQ filtering support.")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4590
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
---
 target/riscv/tcg/csr.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
index ba81199a9c..39014963f5 100644
--- a/target/riscv/tcg/csr.c
+++ b/target/riscv/tcg/csr.c
@@ -4723,10 +4723,10 @@ static RISCVException rmw_vsip64(CPURISCVState *env, int csrno,
 
     /* Bring VS-level bits to correct position */
     vsbits = new_val & (VS_MODE_INTERRUPTS >> 1);
-    new_val &= ~(VS_MODE_INTERRUPTS >> 1);
+    new_val &= ~(VS_MODE_INTERRUPTS | VS_MODE_INTERRUPTS >> 1);
     new_val |= vsbits << 1;
     vsbits = wr_mask & (VS_MODE_INTERRUPTS >> 1);
-    wr_mask &= ~(VS_MODE_INTERRUPTS >> 1);
+    wr_mask &= ~(VS_MODE_INTERRUPTS | VS_MODE_INTERRUPTS >> 1);
     wr_mask |= vsbits << 1;
 
     ret = rmw_hvip64(env, csrno, &rval, new_val,
-- 
2.43.0


