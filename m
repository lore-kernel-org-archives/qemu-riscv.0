Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF65F606A31D
	for <qemu-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 22:50:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BPZ/tbN3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B2DRG6wI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xeKI0-0000rB-Pa; Thu, 17 Dec 2026 17:49:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xeIQA-000117-Kz
 for qemu-riscv@nongnu.org; Thu, 17 Dec 2026 15:50:03 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xeIQ5-0000Gx-F1
 for qemu-riscv@nongnu.org; Thu, 17 Dec 2026 15:49:50 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BHJaV6Q218841
 for <qemu-riscv@nongnu.org>; Thu, 17 Dec 2026 20:49:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=qcppdkim1; bh=zBUBhF15Eam1Mes6B4N2lh45mDbIu/v3/O3
 yUfCayq4=; b=BPZ/tbN3NpTN+Ys3JfQFJugV6QgHQuHiIX3oB0a9cR4lKjgbSO8
 lVw/JgP+st/AKv9BFO4lDxacq2l8lpwnRogGdfNcj5GkJ5YSdrUS8Bhgjxx26Vop
 LDksI3XVIpC29MDKBedoidLXuop299pxDSG6v6IsHh9ZmmOsaGjo8A2USKGVpOpD
 QfdL2VGTTL7tjq/rMPndcsw8ayY7oHtVYRrjc0abKJU6AHs42vTyysS+A60hyUzm
 fSzo+3LOeYi8uq0Th1kvnjvAcvTu8gNUXSqcDJRTSk1PbaUq2Q3k1EpwXdliSHjk
 Qj+oxOuBZ+5nVDkuBL9+6EYenv7xSN37NBA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0yke27-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Thu, 17 Dec 2026 20:49:06 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-55db3f05536so20102961cf.3
 for <qemu-riscv@nongnu.org>; Thu, 17 Dec 2026 12:49:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797540545; x=1798145345; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=zBUBhF15Eam1Mes6B4N2lh45mDbIu/v3/O3yUfCayq4=;
 b=B2DRG6wIggql8lIVXvztw08qS2myZuGwc9z64TLPqHV3fmWndxHsA1uu2J9KuAA4M1
 PtrFk2TPCMDV6TD/NusKd/n77OlHpkYagK+GhrNCyK2UWJ/Ysxdng9LLvbHwJTUw6j94
 3/rGg1qy/xS3nvl5sZlgLHeJsMuusUvP2B+cXJGbc0GUhD7dBZLs/XogV3627E6Wa86B
 QH414l6PD+3OZBI4QS0mSQVF+ogoC+wE1LLGCqpTupqX2TM9CLGnH0/SX/izAOps2Tci
 wyWKu/UiTiTs8WyfH9tbjFO6z7LTefHLwJ/r8EPq+sC+3V/qeIW3NZX9ujKKbCX4YWEs
 axPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797540545; x=1798145345;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zBUBhF15Eam1Mes6B4N2lh45mDbIu/v3/O3yUfCayq4=;
 b=F18mQDCJWdiPfE2LoPwMgJFCnsPAiWU1Cl/Dl1x8KYUPcwFMJoELCdR0Um/Do45QsH
 bKdv1/GtmJP2vqjqdoUWOqhGR+Z7BnfNVnxLfVaW39dzBd/hf5jmpstwLiWyEptHpnfi
 gx4IPsdN9YfEnCU0PPg1DC2pbg/ghxlybzvShyvCzzljDvpFcgZDVkcaGoS1fDiQA2Cu
 ZWiX8VQlR9ito2ReMgB/GC6Ha/Ls3nM7WMnYTbTQzZ0kPG76ehTaxPGSz7onHnaEwUPe
 S/Xips/+2qwZnEKUKxzukxu2v7wQQUP+xJ2ONZO9JfraXTdtir09huaDrNXdV0m/gpn/
 /7pA==
X-Gm-Message-State: AB4q+uGPPz4JMz170G2/WV47Cz+fSqVFPsL9gMcERkpyqPjX1al8exdT
 KpwZ4EIf2K8JR6dEMaJn2DU7m25kfxC/MMqCRehMli0oD2AKArRmmyZmOUijzO3agi1Or1s6JAi
 hHVgo0bdqPQKyyF8Z6qns9EuQ28l/d4fSFavcxNAZmniR1gZnEezl1Tt5tg==
X-Gm-Gg: AZFdTZeIqZWsKoJArUHKg52+n9275aQB7pmcblahgInRdeT0NS9/cfMAFOnsi5ycqfs
 AI3XEEclMXVHIsaW3btNOawFiDiRmxVmMKGb9fR3550AMghr1+nk0DEf04thOQya8gF95HzFXTB
 o8jOrB4nGakXSXLawBnyqEuuiEzJoLVHWYoeK0ilnAfsKOWlhkJUp+CAeMQ0r70Rn1ale/91HGB
 XDiqt/MUNQomeugSzMqeue1u1aMQVY+UjyipyyP9xKN7pCT2P/08emDagStceBKy/jxu/hJ8cq0
 oHJpJWx2TkBStBXvPd5YabY4HlsgAiWswBXAxVseNYCHD4JNY3YH06NWDFjS0dN5NwQ7hnZQJe9
 9yPgwEq6Q4HHU0XrsbqrmGByZo43hNgruYigI9pYyFfPE/A3659lmU3zYVC6nsT/hr3uyiaZEpS
 rvabQQ4aP8vuQBtT4mDZgmMEZoj7NJpjsYbYtMzhSPttuGXjkfnR16
X-Received: by 2002:a05:622a:5a15:b0:55e:afcc:1385 with SMTP id
 d75a77b69052e-5605d08a598mr41571cf.68.1797540545035; 
 Thu, 17 Dec 2026 12:49:05 -0800 (PST)
X-Received: by 2002:a05:622a:5a15:b0:55e:afcc:1385 with SMTP id
 d75a77b69052e-5605d08a598mr41111cf.68.1797540544447; 
 Thu, 17 Dec 2026 12:49:04 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5603e0b170dsm53356281cf.18.2026.12.17.12.49.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 12:49:03 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 hongzhibo@bytedance.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Subject: [PATCH v2 0/2] riscv: Add support for Zibi extension
Date: Thu, 17 Dec 2026 17:48:52 -0300
Message-ID: <20261217204855.14749-1-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b244ac2 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=968KyxNXAAAA:8 a=A7M5xiyCW2TPSH8ZavAA:9 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA4MiBTYWx0ZWRfX9lUWYj18KDzO
 iqAPN6/NTmLS8mAyS8sZtjM4P3lUVuVtCaArXNyPecJU5XN3cwsv8MrBqMdpcMk5yWPXkn8haeX
 G8wDWoRRKtJhbG5HcoUiK9OJq3Nzyko=
X-Proofpoint-ORIG-GUID: cRfY_Mpdsv-B48SXzzmentViP6athkhC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA4MiBTYWx0ZWRfXxVELmQIDdIte
 FESsE1lYG1Z4RP+n/n1XK7BgdbDmuqF3f68i4175sDKebUWCxAQ0poT0A4PWe0TMvMURDc5Y2ru
 bML15CyY4kS31L0Ap74T9fmzW+ov/VvdevS677RUy8dhSKzGBpbmfzSzt1Y4PDsqRk+8LW/hr7a
 OT6C/kj1gDu0QHUgR9oOvrvfvHU+IPUj3exKcY5wa93R+TTy/HB/EWiXXr1CCA30/ZIQRQrLS71
 A2KH8w6vUYzIY7d9ysqpfWhfVm3UBS1p4tEc0LpeSTVtDtlzFBL0Ii4ImmKD5TjEv9cZuhXhhJt
 W2I4s3e4vKujZ0RWRnh5tUV9TdIY31sXbEYNlbY0/ILX6GDcsZWX9lQv7eMQxJyZ9xMDXwIVl/8
 cu9yYo3m3P/+wue7Yr6rhu5K1MNKOD8VjTuBL9SfaRBwWf9OO3aP1sUnjjdUWZAfnUc9QpO4LTj
 +pDko+IvPu1IbcbPidQ==
X-Proofpoint-GUID: cRfY_Mpdsv-B48SXzzmentViP6athkhC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170082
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

This a v2 of the Zibi support, sent back in February 2026 by Zhibo Hong.
I've rebased it, fixed based on review comments and added a couple of
TCG tests.

Patches based on alistair/riscv-to-apply.next.

Changes from v1:
- patch 1:
  - removed unused "!function=ex_rvc_register" definition
  - change 'cimm' calculation to "extract32(inst, 20, 5)"
  - fixed "No newline at end of file" error in target/riscv/insn32.decode
  - added Copyright header in target/riscv/tcg/insn_trans/trans_rvzibi.c.inc
  - added CTR and riscv_cpu_allow_16bit_insn() handling in gen_immediate_branch()
- patch 2 (new): add TCG tests
- v1 link: https://lore.kernel.org/qemu-devel/20260203082144.2183253-1-hongzhibo@bytedance.com/

Daniel Henrique Barboza (1):
  tests/tcg/riscv64: add zibi extension tests

Zhibo Hong (1):
  target/riscv/tcg: Add support for Zibi extension

 disas/riscv-op.c.inc                          |  2 +
 disas/riscv.c                                 | 13 +++
 disas/riscv.h                                 |  2 +
 target/riscv/cpu.c                            |  1 +
 target/riscv/cpu_cfg_fields.h.inc             |  1 +
 target/riscv/insn32.decode                    |  8 ++
 .../riscv/tcg/insn_trans/trans_rvzibi.c.inc   | 86 +++++++++++++++++++
 target/riscv/tcg/translate.c                  |  6 ++
 tests/tcg/riscv64/system/meson.build          |  5 ++
 tests/tcg/riscv64/test-zibi.S                 | 61 +++++++++++++
 10 files changed, 185 insertions(+)
 create mode 100644 target/riscv/tcg/insn_trans/trans_rvzibi.c.inc
 create mode 100644 tests/tcg/riscv64/test-zibi.S

-- 
2.43.0


