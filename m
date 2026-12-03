Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F3D2606A322
	for <qemu-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 17:35:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ou97QNqX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZXOqUnPz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xZAht-0007zN-Cr; Thu, 03 Dec 2026 12:34:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sunilvl@oss.qualcomm.com>)
 id 1xZAhI-0007x5-FC
 for qemu-riscv@nongnu.org; Thu, 03 Dec 2026 12:34:21 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sunilvl@oss.qualcomm.com>)
 id 1xZAhD-0004sm-VY
 for qemu-riscv@nongnu.org; Thu, 03 Dec 2026 12:34:18 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3FmfZi2625449
 for <qemu-riscv@nongnu.org>; Thu, 3 Dec 2026 17:34:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=qcppdkim1; bh=LePUTa8M/l7rcmE3qlt5OXXEZJGsU9320hE
 PPfO6jv0=; b=Ou97QNqXbEQ3v2RPWlgoN9G3pG+cRcRZr6lD9Ar7uNsuBju76MU
 XUCIZY4Fv51pBRdVOhSEnJSxixBSzDIVw17GQa8qQqXl+lKuDDLyr3XPV3jpYfmH
 dnjKbSfHaCIbl0hMy9JRbLUnD5JiO2k1zVmxvMGCMcJQ95xCeqhN6wNPXH1iIEJL
 AsUS6gmDFjWQfH3OUil076bWzqdPpKj4ii1i/ZeBfKTZtx9GiobpCj612HXkEwhX
 gSB/TL4yOsCzGeyDCpp1thtg+g1g1pYoyubS3umjm4+IxwEFfrpzIO5ecOpDIeWw
 +MbmFddB3skJntKP1iEFa0Y480eRfyMOA5A==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3f2as5y-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Thu, 03 Dec 2026 17:34:09 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-33c35f5ca6cso16988252eec.1
 for <qemu-riscv@nongnu.org>; Thu, 03 Dec 2026 09:34:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796319249; x=1796924049; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=LePUTa8M/l7rcmE3qlt5OXXEZJGsU9320hEPPfO6jv0=;
 b=ZXOqUnPz5LJrZ/ZkIuEr123xoJExULtlY/WkqqwWwXdAy4fE6R9ucWkkl45E2Ukqgz
 KFK3D8kPplbHm6cJELfoBJ0utgfPYvB4PKoO15uZOfaIvh3tPvRrHgaqrxLK+7g1UbU1
 F6V73UUfcrMMgt3L+sJtvD3ZT1mc+ujOKKiPq3WhSpB+9mCtjzyflKg6MqaCrYHmc8uX
 7iuD30u0wb5pR/JKLWyfyHRKLqcAHMOd4qt4jRV2/bcwNb7cnUrlfVzguhTFaXjiuWzV
 5/tCj8QCmd2Xq+mApN+aOONix7tP/ZHSHs8wOvcn9LxK1KDRi6JSFJzClyMaofRTeDwU
 CcdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796319249; x=1796924049;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LePUTa8M/l7rcmE3qlt5OXXEZJGsU9320hEPPfO6jv0=;
 b=cDePPTuqzjJ3Lmcme/YGV1eMt+ieUPqDvoOnf4gl3E7Vl1/XwQ/Edgy5jnHPRd5vzN
 EBNA5ZFrfCWVZYhSc2+ZGrJFYdcnZRcnXk+3SxFJnViFdrvRKsneEYNbuhPgFRCLqyyC
 YziOXxuMzEMRvOg4MyDmCGKXJhbCcPp/zry5VwjfzD/CJOMYkAlsmGNM6DprFulen9vQ
 ql/zjpOTuQBhJqT7moImY4FUsocY1s5f2D2TlAxkr8JTvQJrOEDAyEFgRn3xSdwMAkwF
 otCmnYCJA296uVParjqKpAQsZ4XhgLG52PXtGv0OVM+NpBX6Dk9Gmh4sN6gX1bi+PTru
 zHKA==
X-Forwarded-Encrypted: i=1;
 AL+hErE4Xs5Pa8zc5hgGdKVBDOU7gl7MV0NtI4tiNSrYsLP11mz57ARZdUiCcinmSMluu24GiU1JjEfDoAGu@nongnu.org
X-Gm-Message-State: APuU4Z8Hj1P8vFil2QD//1bu7vR7OusQwRh13+rkRStS/VUapAvz4wY/
 c94Cdxvo4U4wcHwWXWNIAosl1DsG3swuIgHjZolwOEwU1ENlpoltvvz3cA7IcMUCKfS4OXnLasv
 ihftNUca3kkk6TtmG+ktgoutfB8R5WEr56ZFhWtu69MlOxz6791D91DC0mQ==
X-Gm-Gg: AZFdTZe6crVaYD0megtNXCND+NeMnAxfJAwaj2bQT3RkeBdZjK2Jsr2NdOYTPbM1uDt
 Le1pc0ykkZ4r/JhfQFLeSvUCjpENu39q8wCB4svRiAEeud2N7xDybTJmJCOfGTC13LFj5JXaBvs
 xLqnxHO5V8RKTQfL3WK3L4coSxwMwz1scppbyRMCryxjkLmWZeVXmztRjMbWSIrmTWY2GzX6fN5
 CjtMxpW9hzQtYPIXmJGboXyBAjwiDrPh8P+PSelsviGQZbFmWacdqaJpI2YmJBpPwaq145dAfJj
 o53q78maEGAGkDDH49OHi6+Tc4GmTK144hsLdnhr6xgnJEJy4ysazL/VMtw7mDFUvEp+6OIV/h8
 sqpj67zlG3Z7hERzr4YbsguQhio36jt/dJbEDGV483f5F8j9ai4vkXxfWV3cGm4buuwAC43hCdg
 P/ta3Bwl2wR5DC/dQRvA3sgLE00e+gFzbpdcngiTykPfCi0u+N9UhRqR+3DIFC
X-Received: by 2002:a05:693c:880e:20b0:386:b54a:7f6e with SMTP id
 5a478bee46e88-386b54a8032mr34171130eec.6.1796319249162; 
 Thu, 03 Dec 2026 09:34:09 -0800 (PST)
X-Received: by 2002:a05:693c:880e:20b0:386:b54a:7f6e with SMTP id
 5a478bee46e88-386b54a8032mr34171105eec.6.1796319248455; 
 Thu, 03 Dec 2026 09:34:08 -0800 (PST)
Received: from hu-sunilvl-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-385666e99fdsm149394369eec.5.2026.12.03.09.34.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 09:34:08 -0800 (PST)
From: Sunil V L <sunilvl@oss.qualcomm.com>
To: qemu-devel@nongnu.org, qemu-riscv@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>,
 "Michael S . Tsirkin" <mst@redhat.com>,
 Igor Mammedov <imammedo@redhat.com>, Ani Sinha <anisinha@redhat.com>,
 Drew Fustini <fustini@kernel.org>,
 Anup Patel <anup.patel@oss.qualcomm.com>,
 Prajwal N <prajwal.n@oss.qualcomm.com>,
 Shankar C <shankar.c@oss.qualcomm.com>,
 Sunil V L <sunilvl@oss.qualcomm.com>
Subject: [PATCH v3 0/6] RISC-V: ACPI: Add PPTT support
Date: Thu,  3 Dec 2026 23:03:51 +0530
Message-ID: <20261203173358.992632-1-sunilvl@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2OSBTYWx0ZWRfX4j8LQl8MlPih
 uo1p9aCqYdnj1iPRGk9n9J1pbMjWbygP6TDJ8YDL5Tusg9JqjMkJ4VqdFjZGJ2C9pG3PKuDurlI
 N7RhOsSl7FHjNsgdftmxLLGdA59RQQspN3DSro8aGyS3cylNh61GpMgv4ouVbqWeQB6evQwYqGR
 12Kr+QrHSH2osD0riXHKiLWsXyZv2/yfZk84dGuLnqpasLo6kAe76hYWF4fVXwtAILfpDly8aau
 KZJ5/44bFO5OzX3PY/5LLeP0bWrF/V/K0j+90viipSXRl4LFLmdDoH8Q0gupqKUFML3bpVwrl9W
 MvN4BVV6mTcTUlKIzk5hOnNG0BVXOl5zDZpMEl2Lef32kSZVVD2ufKhEHN7Xq/n/JZB/Llzssjg
 xtinuvoiXxQlZwKXnGsB6wiWW1uUHogn2HcgCTdU4Aw0zIyOcz8EVynq2bN9Gxkt5x3yv+sCRT9
 XuesoiStbqmKj2cPu7g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2OSBTYWx0ZWRfXxBZmMqGqJxxY
 hU+JIZYP2y6Zmv7uw6jQ47f4wKkrNHEARWPzDLx2BMciC0omRjpyCaflhrUzLEtqqpKwOQ6rK54
 nrRuEslDpyw2OZaUo2PPjFEnMxA8SNE=
X-Proofpoint-ORIG-GUID: yPQMrhI0yonX5Sn2FwTopfBXsIwm40ZY
X-Proofpoint-GUID: yPQMrhI0yonX5Sn2FwTopfBXsIwm40ZY
X-Authority-Analysis: v=2.4 cv=QYPzLcbv c=1 sm=1 tr=0 ts=6b11a812 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=mDV3o1hIAAAA:8
 a=GI_S_7i5XJrne7bJ-YEA:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030069
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=sunilvl@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

This series adds ACPI Processor Properties Topology Table (PPTT) support
to the RISC-V virt machine. PPTT allows the guest to discover the
processor and cache topology exposed by the machine, which can help with
scheduling and cache-management decisions.

RISC-V does not provide an architectural mechanism to discover cache
topology through CPU registers. Therefore, the cache information needs
to be provided by the CPU model or platform.

Following review feedback, the default cache definitions are moved into
the CPU model rather than being hardcoded in the virt machine. This
allows the virt machine to use the cache information provided by the
selected CPU model and enables vendor-specific CPU models to define
their own cache configurations in the future.

The series also updates the bios-tables-test data for PPTT.

This work builds on the earlier discussion and implementation:
https://lists.gnu.org/archive/html/qemu-riscv/2024-01/msg00928.html

I have retained Sia Jee Heng's contribution and included his
Signed-off-by tag in the relevant patch.

Changes since v2:
	1) Added cache descriptor fields to the RISC-V CPU definition.
	2) Removed hardcoding of cache values for generic cpu.
	3) Updated the virt machine to get the cache details from the CPU model.
	4) Added documentation patch for virt machine as per Alistair's feedback.
	5) Updated RB tags.

Changes since v1:
	1) Replaced loop with memcpy
	2) Made virt_caches static in virt.c
	3) Added Daniel's RB tags


Sunil V L (6):
  tests/qtest/bios-tables-test: Allow PPTT for RISC-V
  target/riscv/cpu: Add cache descriptors to CPU definitions
  hw/riscv/virt: Add ACPI PPTT table
  tests/qtest/bios-tables-test: Update riscv64 virt PPTT golden
    reference
  docs/system/riscv/virt: Document smp-cache usage
  MAINTAINERS: Update Sunil's email id

 MAINTAINERS                       |   2 +-
 docs/system/riscv/virt.rst        |  30 ++++++++++++++++++++++++++++++
 hw/riscv/virt-acpi-build.c        |   7 +++++++
 hw/riscv/virt.c                   |  21 +++++++++++++++++++++
 include/hw/riscv/virt.h           |   4 ++++
 target/riscv/cpu.c                |   5 +++++
 target/riscv/cpu.h                |   2 ++
 tests/data/acpi/riscv64/virt/PPTT | Bin 0 -> 96 bytes
 8 files changed, 70 insertions(+), 1 deletion(-)
 create mode 100644 tests/data/acpi/riscv64/virt/PPTT

-- 
2.43.0


