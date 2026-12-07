Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C67F606A31D
	for <qemu-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 16:35:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S0R4Cp8a;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dYEi4peu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xabgL-0006mX-F3; Mon, 07 Dec 2026 11:35:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xabgJ-0006iB-2E
 for qemu-riscv@nongnu.org; Mon, 07 Dec 2026 11:35:15 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xabgD-0008Rq-5m
 for qemu-riscv@nongnu.org; Mon, 07 Dec 2026 11:35:11 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7GVW8w3645636
 for <qemu-riscv@nongnu.org>; Mon, 7 Dec 2026 16:35:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=qcppdkim1; bh=h96IHUrhhUQzOxYx+CmZr5t0DhAHsiVQJrh
 kMYnpqig=; b=S0R4Cp8aUw5vUjUK+FVl/Jr3qQy/6O5KZc2PokaG6eeWzAUlPhe
 +8uj7h34khbxdcFxAiAGMDQb2qB1TOw4zqcdIzzyClld5CvjC4Bko6PYadx1TQZM
 ezLgHyoJn8pg9ZG16Eb+v9zxBNmG65lMuosDbC1A5/W/XAk2dERfh7HOw6aYyyjO
 pFxLpiVumIQ/vBIpVUZIWFbgtfHaR0dB5VzRIoUuFNwdFoBVP9N3E1/+RPFEjZVf
 QT6z3vDftaAO1McIcoHuZIX/B7FYiNttxmdgq1S1xAwU6jtmAwoWg5NaKgkF76y4
 2ceJpBSbjGFz+5Ss+CTUecuMHtoqFC4nOpA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduf41anw-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Mon, 07 Dec 2026 16:35:05 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3b42c3dba96so5306549a91.1
 for <qemu-riscv@nongnu.org>; Mon, 07 Dec 2026 08:35:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796661304; x=1797266104; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=h96IHUrhhUQzOxYx+CmZr5t0DhAHsiVQJrhkMYnpqig=;
 b=dYEi4peuauH83ykPgMvESJawTVryltSo23yM/oj86uVsuv1mmGDf6CEIqn2bnpwSyp
 QKvedCK32hJS+S1fvGhhHsuXqqFlRDhUHSHr77Ya7Sgrvhyf9x8nygcCxRegpoVHuDh4
 DI8/tPYJpYDU10dFlOgVr3eCeABd9+538kvU6oyMrVb7ahiTutkqjiCjMItTW0axk+71
 8djbeF8zsrn5Uyg6MaAm+x5ChR2t2FUu60a2yZfbGG+2pWLlgmLhwF4K3sUK25y0ndGq
 pNTv2UR3VOtR8xiIsxTfA7NgQgS+4sdOuE8zFKfn29Vu+DM8z/pGdxgR+fvuWIKdIIQW
 5eiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796661304; x=1797266104;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=h96IHUrhhUQzOxYx+CmZr5t0DhAHsiVQJrhkMYnpqig=;
 b=2JXpf5c+I+t6gmLuz63mPcgtubseUndyqNHqyyQ82aydqEDmWdrKT6bUbgTfkcofcp
 yfBEO2T8qB5fSoaT2ozIOwkYXEW6C1dTyrqY1/2GoG7ABBvuDQddmTUpZ6sMZmrzFo/S
 96iELFqOxy9Tv8/eYe48W30rhf43nUUt6PvPdfU8i6cO8BAid7Tquyerlq06bit2Ol33
 R4MDWl18SrnUlPIum7h6CBVNQqTBVzYs+N+cd3/hjQ5aV+bu9NVcmbE0PbKjewFjACvY
 S3F7r1BcbZpD+ATNG1/TGNKTgSK/zFAFqUh+jMFdwNOeHe+6oLxYXj7arSKTxGru7JBY
 jKaQ==
X-Forwarded-Encrypted: i=1;
 AL+hErH9RanBsmBeZ+44xjl1OGgwIa2fpAmyTHbhpsyaTTCRxP/kjjsm7wX8mihqZUDuBLsmBZD/kQam4EEO@nongnu.org
X-Gm-Message-State: AB4q+uG6BPHbMNRC+tBnVGiEVXQmcUAxNbd+kItqbMDPO79gLkLBP7Sl
 I3/vUTOSzu0fAANEQI3iWKQ7Q23fQZXYH2HAb1S0yCXsxfytZSv0sD32Lm0R6u3/aGDKAZGvsRR
 l07Fva8qor8Pfs8JxXmSFrtUX5TXZzMlJjYvIIDtRy7qdmnX+wMfukgsOHg==
X-Gm-Gg: AZFdTZdF6Kv74gqSrLWK8aWzrwKk3x+BjLXJCt9lmV6RLm/gILwGqgXGAqbYONFRuFJ
 XTlZuXxP80NtOim9Zvlp9lB3Cjl09DWR55J2Abrv1MwcKIhGcVSeB35qRorVVzQ01TjNzzeDm3h
 qV2EDLf2ri7tRxol0GDd4J0UaijIyO8H0IW6UkqrHOe+6gs3IEB4TuIC7FvBXeLdLdEQ7m8tSd0
 hu/WV0GidjbHJQW8EGmpkxj71DanhaXkUkRTymlFZkMdlZ/kgXNLN7ooC8blzM8QjeTfiZzkop/
 VqlLDpR24XMkklb9njr9e3+Et2buf0bGKxxBq2rtFf1cPHEoHiuVUFxPgqbS0Lh6Zh0nsXzPQCU
 mV9FFiPEdpD5rSuyhXuRohFE9Jz8hNN1IGydkFpLUvAL6RWJA+yF/nmjPq9C/SEvcbSitQnAEXc
 iDFMZjD55V64mGNkPyUI6c6X+U6YrXUaK3mYYJ
X-Received: by 2002:a17:90b:224e:b0:3ac:6fcf:91d2 with SMTP id
 98e67ed59e1d1-3b5e063ee1amr10595842a91.19.1796661304449; 
 Mon, 07 Dec 2026 08:35:04 -0800 (PST)
X-Received: by 2002:a17:90b:224e:b0:3ac:6fcf:91d2 with SMTP id
 98e67ed59e1d1-3b5e063ee1amr10595826a91.19.1796661303976; 
 Mon, 07 Dec 2026 08:35:03 -0800 (PST)
Received: from pc.taild8403c.ts.net (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b84bdc7fd9sm2521a91.12.2026.12.07.08.35.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 08:35:03 -0800 (PST)
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Weiwei Li <liwei1518@gmail.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: [PATCH] tests/tcg/riscv64: use rva23u64 cpu for some tests
Date: Mon,  7 Dec 2026 09:34:59 -0700
Message-ID: <20261207163459.2142275-1-pierrick.bouvier@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: NyRvhqbocWIhUsJanIV3ifZVDNzLFYBW
X-Proofpoint-GUID: NyRvhqbocWIhUsJanIV3ifZVDNzLFYBW
X-Authority-Analysis: v=2.4 cv=dJszC+Zb c=1 sm=1 tr=0 ts=6b16e039 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=p0WdMEafAAAA:8
 a=EUspDBNiAAAA:8 a=gwETH62DH7IIq0ieRusA:9 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1NSBTYWx0ZWRfX5PIJDc7myL+M
 FcQFJFuAFbsR+MqKEKHKynPhOzEwBqs6y6yTuS6EOQyB9hLeWFuhmrazo8k0aJdpsqeV2P8ZZiB
 Vm+F4fd3En7OFAqwugv9i06354mt9UY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1NSBTYWx0ZWRfX3DLmNumIj8bY
 0k8tvA56/9Uotdbwp7NX/PeqttcODOpXug8DJVQ3e0GBs6FTJixDahxMJ7A74dBxrbCbLCFrMh5
 z47CDL+8AC9Ze92ufoKd6iv5iXGuWW7cwnO74UTHL+bgnEQLW9VYIT1b7peLc9eTxSRG4NiO+aq
 AQ0dQNehOEDB9X8JXbyLTBQS6Suhfp6ku54MQBKLodFgzqRVfMwupJ+iccG6LfTgbyB8DI0QrhX
 uzkMaRZynkCXVYRdzf0Vexww7Cwh+cPMmGRD10H5hcrE9m/vW0nJ5sIeuX56gLXWoKqFfolWPfm
 0mddci4KCjWRJq4P4MbsKgJOccnfflaZYyVU2qlT6wEOJKMyVSnRPzx3gqvTWNKLSkmtbFq/Van
 mkj/o1a1CXAPecPQfByMReLbb46RZHH5+ndrLYLe/unRdlW6smrLj7CaDCSFB4NSgXFqyTvgJel
 wyxxHltGv0zLS4l9e9Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0 spamscore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070055
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0a-0031df01.pphosted.com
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
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Recent riscv64 toolchains, like gcc 15.2 from Ubuntu 26.04 or Debian
testing, ship a libc targeting RVA23. Tests statically linked against
it are killed by SIGILL when they run on a plain rv64 cpu, which lacks
some of the RVA23 extensions.

Use the rva23u64 cpu instead.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4473
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4474
Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
---
 tests/tcg/riscv64/meson.build | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/tests/tcg/riscv64/meson.build b/tests/tcg/riscv64/meson.build
index 0766f4e3ff0..68157aceec5 100644
--- a/tests/tcg/riscv64/meson.build
+++ b/tests/tcg/riscv64/meson.build
@@ -7,11 +7,11 @@ tests += tcg_tests['multiarch-linux-user']['tests']
 
 tests += {
   'noexec.c': {},
-  'test-aes.c': {'qemu_args': ['-cpu', 'rv64,zk=on']},
+  'test-aes.c': {'qemu_args': ['-cpu', 'rva23u64,zk=on']},
   'test-div.c': {},
   'test-fcvtmod.c': {
     'cflags': ['-march=rv64imafdc'],
-    'qemu_args': ['-cpu', 'rv64,d=true,zfa=true'],
+    'qemu_args': ['-cpu', 'rva23u64'],
   },
   'test-noc.S': {
     'cflags': ['-nostdlib'],
-- 
2.53.0


