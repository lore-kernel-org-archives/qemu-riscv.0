Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 969A3606A689
	for <qemu-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 16:29:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kdsUTW+7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DowaqFfP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xd8vf-0003EG-NT; Mon, 14 Dec 2026 11:29:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xd8ve-0003Dh-23
 for qemu-riscv@nongnu.org; Mon, 14 Dec 2026 11:29:34 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xd8vc-0006IA-0Z
 for qemu-riscv@nongnu.org; Mon, 14 Dec 2026 11:29:33 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEGB9PS396926
 for <qemu-riscv@nongnu.org>; Mon, 14 Dec 2026 16:29:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=qcppdkim1; bh=jdswC4W+n3FGmFqIFUuw84Vk9NDuPLXMJp/
 yJSVg7zQ=; b=kdsUTW+7SUhAAHtLvAXe5NHtqmyPZ36Ia5m9jiYIlpk9wHFySsa
 /De0ob8pCI5vPrRJnosOreiKwFMDMioFFS04HQampOtm7g6y6H81oq9qprVoxh3H
 VGUSYqHVWX14IznUodKzk4pEuuE2DquY0S1WZNHB4ToRn9v19Rk9hTjxuEFBLsR9
 zn89HoLVmCMM+XrMvOY71yagsiZXGSDHTJeSpt/XcgRQkN5xOWS6jQdZVAFbk7D6
 R6T6CFaqskcZFNfQbfLi/0BcEknQ+Vhxc3NHP/sP22esnqFHaF7qMhlBDFZsc+KE
 QXvWxMa4pNHGxNZZP9sjCysOyYgFCfoEv7w==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegchexc-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Mon, 14 Dec 2026 16:29:30 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-94b075c37beso383893585a.1
 for <qemu-riscv@nongnu.org>; Mon, 14 Dec 2026 08:29:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797265769; x=1797870569; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=jdswC4W+n3FGmFqIFUuw84Vk9NDuPLXMJp/yJSVg7zQ=;
 b=DowaqFfPTa9axdy2UCra3WBSfyEhCwuOm4rK5o0lKSWeZ/E4kN66Hp6cUqRmo4Pfdm
 q66xLUAD552gbzLnJUKk3HobEr+28ioBCAu2ph2Vr9LJ6H4eD8JmC/31U31ubC6wps9e
 OHThknCJVXGgW7epvktdJDN1IE4WOO6gEhdrehTzcCSwimzrw1yW4zsRx5iDFYGu0qjX
 SnfEvNwvFlRwxpZ2EXO6crL99W24Px9/R/DWO5BL9q+Wk1hLEZDYUFBtvl7hdg+MbV/N
 cW5fZEap80uIISQQM4uJO20IHe0BbP3mQr08mkrUUFwPFXYUDMXjaT9wauv7C+PJQYRA
 D3cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797265769; x=1797870569;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jdswC4W+n3FGmFqIFUuw84Vk9NDuPLXMJp/yJSVg7zQ=;
 b=GYo1w1JwEL2KIDA/c0E09XTb42O4UthDM62dXSGcALBBwRn0SIkUUMPdq9GRbTDFdB
 e19RBihqpkIQcF3qQWk+AbeyfgMjwPQ1e5ng2MMZ8JtFWFO76e00oRFBImbO+NwXUwPw
 FkZ2h/v390ruCHTnvu1zlXOKpT8BOEvNKEvl7uc4VN/KqRjgC2+kq1+qsOfVqGJnqQql
 hcsfwN3VzuZQ6rJq1yqMI8xyPOH/2h0GAc4k6QmPZMu7cav0jtQhPtBRzdgd3+GyrUCA
 i3JK3lCQHnZT+ltGeLcU5wE74vd+wvN/tEOYQgJrL1JLzk92w4QiQUUAitQYdNnIcHeT
 GUsg==
X-Gm-Message-State: APuU4Z/v45ItgfFK1W7e3ublhHUlQMAOnmxFrisBrCvDJdbu/X2cjHO2
 r5vNTfD/unxsvi19uqDZglRZu//gLS7SoZQLqzy6ykRMSQ/Ai6L1H7DS5XGz5Vl++3mmR+32l4J
 tT7CoLjSq+527b5XPvKEjAdOjZKuoyI0nm5SeZpLHLGpm1OW1pB87pW/TjQ==
X-Gm-Gg: AZFdTZes2rFdjV7HQm+OMi6Tlfa0IlAt2RSpznNvqvt6mnn+wyRFm4NAzrhJ5U2XkCI
 AqHVVgTm4lCw1sUBfEZCwwBMqCqa0P63+gWeXeqWdk7kFBm8Qf40g2QWLtQ7hUqXOSla3FSLB3W
 SJczvwo/XjPg/ZUWRErPunsowgVChSgflD99/9w0KhfjrYJTWdy7Z2HFxvp+DRVGAQtlU9qMtlU
 OBzhKJK4RcHFGvQhJwftDIE7jemCxQ1RYO/weMmMMiK3Bex7dXbuykm3cjqCB5HpJ9iWfxSREuV
 tEbpfq/zEPU3JYaEAL9DZqTlC/i1SQVCdzKgHk2os4afURRiS8UIX3BZewZw4BCTooonZgl8dCc
 t/nwlTgfdWbDBeg9LbOyihm5Su7twKQlR5DeC1IU7vDQ/gVLUiDH+FmYja15X0bYujKmtJ5FeP7
 v+hNaf4fZi0zPFZgrPScro55OoJlNszZwM+Z1p4H+hfA==
X-Received: by 2002:a05:620a:3945:b0:949:743e:9149 with SMTP id
 af79cd13be357-94afdcbd1bemr1483284285a.6.1797265769102; 
 Mon, 14 Dec 2026 08:29:29 -0800 (PST)
X-Received: by 2002:a05:620a:3945:b0:949:743e:9149 with SMTP id
 af79cd13be357-94afdcbd1bemr1483277585a.6.1797265768398; 
 Mon, 14 Dec 2026 08:29:28 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94c229b3a5csm439303785a.6.2026.12.14.08.29.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 08:29:27 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Subject: [PATCH v2 00/11] target/riscv: Gitlab fixes super pack 2.0
Date: Mon, 14 Dec 2026 13:29:12 -0300
Message-ID: <20261214162923.3653-1-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 0Lr9ug38KeqBhs-bc_jeaRoTgR3OTU2L
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfX0XRaLynu2D+k
 Y1f9q1tA/uuw2p++Z8Rp1xf59+DPdxvB/nmpbi9QH1AdB966RLTJoNk266VhlNegxyf2/SsPx/F
 Ntv5NPpCYih+N9p9AIT8QsTAwc/qLa6Zsh1kLN4KvZopkjibHOWxji1am1HDSeUc5t8k99Q63oZ
 oqR/yTy+7sPtsYgdNP/LzgRpLIhy/Afoeg9RPCzD8x8aug5noBXTVlOhar2Xn/YltF8L/fWsZ67
 ms7epCw4Y5+Q+Bj8YpKE0F9MepgAjJUSWJbUKQRSKcvTAYovg2HvIKca+fI49I/rOxaVTLvpbg7
 23Jz1RmapCWH3//ya3TedMYl6Bkx4i3zFEPb9x/BvfpJC1CYcaRjKsaGdU4F2r4m8Pd/EZ9Mh1J
 I4rF1jtY3a6goppc+CGKP5llPHjTDeL6lJH3fexyfJmfHBUHvWQYHrgsxXyBBOmXlSOs5U73JdD
 LmWAOEdw52rmjzwJAkA==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b20196a cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=vG0VEwXiun-x23e7nKwA:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: 0Lr9ug38KeqBhs-bc_jeaRoTgR3OTU2L
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfX8DAWwOAdLCIj
 lu2CBtnS+2SBn2EA944+0C1IPmx8JgLaFbdCaH2+ual6A0CFYmXRIyD0GrDZZY5AdMppLZ6ZhnV
 PMsRM3SVTS3/Fg+uLBDC/IjN9bG/auE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140065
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

In this version the most notable change is in patch 6, where I changed
the approach to fix the bug after discussing it with Zhiwei.  There are
a couple of trivial fixes in patches 3 and 4 as well.


No other changes made.  Patches based on alistair-riscv-to-apply.next.
Patches 1-5 are acked.

Changes in v2:
- patch 3:
  - Fixed commit reference in the commit message;
- patch 4:
  - kept trace_pmpaddr_csr_write() at function start, tracing the
    original value being written;
- patch 6:
  - gate htval/mtval2 write based on excp_type in
    riscv_cpu_do_interrupt();
- patch 7:
  - dropped.  It was confliting with an ongoing Zhiwei work in the same
    code area.  Can be sent later.
- v1 link: https://lore.kernel.org/qemu-devel/20261210000118.1212-1-daniel.barboza@oss.qualcomm.com/

Daniel Henrique Barboza (11):
  target/riscv/csr.c: make htinst writable
  target/riscv: do not write hstatus WPRI bits
  target/riscv/pmp.c: move pmpaddr read masking to pmpaddr_csr_read()
  target/riscv/tcg/pmp.c: mask WARL zero bits in pmpaddr_csr_write()
  target/riscv: remove fault_pte_addr from get_physical_address()
  target/riscv: check excp_cause before using env->guest_phys_fault_addr
  target/riscv/tcg/cpu_helper.c: set write_gva for EXCP_BREAKPOINT
  target/riscv/tcg: use 'write_gva' to write mstatus.GVA
  target/riscv/tcg: do not change hstatus/htinval/htinst in VS-mode
    traps
  target/riscv/tcg: check HENVCFG_(ADUE|PBMTE) for HLV and friends
  target/riscv: accept zfh and zvfh for fli.h

 target/riscv/cpu_bits.h                       |  11 +-
 target/riscv/tcg/cpu_helper.c                 |  84 ++++++----
 target/riscv/tcg/csr.c                        |  30 ++--
 target/riscv/tcg/insn_trans/trans_rvzfa.c.inc |   6 +-
 target/riscv/tcg/pmp.c                        |  31 ++++
 tests/tcg/riscv64/system/meson.build          |  50 ++++++
 tests/tcg/riscv64/test-fli.S                  |  89 +++++++++++
 tests/tcg/riscv64/test-hlv-henvcfg-adue.S     | 113 ++++++++++++++
 tests/tcg/riscv64/test-hs-csrs-vs-trap.S      | 129 ++++++++++++++++
 tests/tcg/riscv64/test-hstatus-gva-ebreak.S   |  84 ++++++++++
 tests/tcg/riscv64/test-hstatus-wpri.S         |  53 +++++++
 tests/tcg/riscv64/test-htinst-w.S             |  54 +++++++
 .../riscv64/test-htval-zero-access-fault.S    | 143 ++++++++++++++++++
 tests/tcg/riscv64/test-mstatus-gva-hlv.S      |  91 +++++++++++
 tests/tcg/riscv64/test-mstatus-gva-illegal.S  | 113 ++++++++++++++
 tests/tcg/riscv64/test-pmpaddr-reserved.S     |  72 +++++++++
 16 files changed, 1105 insertions(+), 48 deletions(-)
 create mode 100644 tests/tcg/riscv64/test-fli.S
 create mode 100644 tests/tcg/riscv64/test-hlv-henvcfg-adue.S
 create mode 100644 tests/tcg/riscv64/test-hs-csrs-vs-trap.S
 create mode 100644 tests/tcg/riscv64/test-hstatus-gva-ebreak.S
 create mode 100644 tests/tcg/riscv64/test-hstatus-wpri.S
 create mode 100644 tests/tcg/riscv64/test-htinst-w.S
 create mode 100644 tests/tcg/riscv64/test-htval-zero-access-fault.S
 create mode 100644 tests/tcg/riscv64/test-mstatus-gva-hlv.S
 create mode 100644 tests/tcg/riscv64/test-mstatus-gva-illegal.S
 create mode 100644 tests/tcg/riscv64/test-pmpaddr-reserved.S

-- 
2.43.0


