Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D80B606A338
	for <qemu-riscv@archiver.kernel.org>; Tue,  8 Dec 2026 08:58:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ev6Kej2y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WycW77tO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xar1T-0000Zy-UM; Tue, 08 Dec 2026 03:58:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <subrahmanya.lingappa@oss.qualcomm.com>)
 id 1xar1Q-0000ZI-Gb
 for qemu-riscv@nongnu.org; Tue, 08 Dec 2026 03:58:04 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <subrahmanya.lingappa@oss.qualcomm.com>)
 id 1xar1O-0006UI-Jv
 for qemu-riscv@nongnu.org; Tue, 08 Dec 2026 03:58:04 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B886q371745596
 for <qemu-riscv@nongnu.org>; Tue, 8 Dec 2026 08:57:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=qcppdkim1; bh=i7tMQ/c1TGuAxTkdw1aByE0bplVpzaqcujb
 z1kzM3B0=; b=Ev6Kej2yWq17xVcTobC0pWjtK9n30jmyubSwkN0OB+VKVeGI5Ya
 1J/wGkLkbHftOHb4hZi7XuMS+JIUTnQFI61q5RipXZFn+5pw9f/hxt6M2Wwwz10U
 y59gM915LTYb2SK4F1h6RmIu/RHGoGg4iwf0G90Uts+8A0FCBqZq1w18n4EqAApc
 WRBBEJ63GdDWA5Dh4jKTC+ickDbQabLBMHD4O44NMINHP8vpatiVnPErOHeHXTGK
 kDtcraP7em/OIoy9Ubz2dwAzmMjmf5GgqwHuXaQh35DN4+GKWJLoGXJjiHA8mwO+
 9InkMnxX11Jhz3EIW72tfx+4bbNJzI/y9+g==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3er67d-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Tue, 08 Dec 2026 08:57:58 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-389adbf78b6so60780eec.3
 for <qemu-riscv@nongnu.org>; Tue, 08 Dec 2026 00:57:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796720278; x=1797325078; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=i7tMQ/c1TGuAxTkdw1aByE0bplVpzaqcujbz1kzM3B0=;
 b=WycW77tOZN/noOCIgmb6Xd9vTJw567o4gIDylZjTW2zcQpzDhVfbiwzZHd3Buv0qgg
 +2PUpBKWqc4kf74LziMysoG/R8HUMAsaNYZw38mJKev7Qj7nmI9tORclrzKeWsgwpPYS
 GEtSZbjwrQUvJbj8/7l8INmS1eAU6axiEMo5gsqrAQ4lq92uRgyF2WExa8mKZtk0OK1v
 BOeOdByisIGeo/+Lr2HXKI1gLrkCFPwZKaC5LvtfqTk/PIDiDflVhh1zermD4iMacgyP
 qF0rsuP6wgZ8S4PTTftwiIeBTCwxF1EiWVbkG7I+jtcBQ5sBQ8TIzAiKBrJwQsHu8X47
 R4GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796720278; x=1797325078;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=i7tMQ/c1TGuAxTkdw1aByE0bplVpzaqcujbz1kzM3B0=;
 b=VAtzEnJN8+KWUaSH7QF+esku8Ej5OcKG4/EdV9WY/dNXzNqyNXtVMpF8I1ptXV9vfT
 SzvnTFnS9QPnZ7XEHIT4uDwB/vx8N0GUSdhxMhNqoAuVVxruTU2Z76UxnkrQqTSEHVvz
 hQ6NZ4giRjvfSuwBECzi4ghLQv32sHG8tvlG4i3qfHRT86aQO7U8HVNyfH2ipKmNHgp0
 pA7NEC7VvmKNAV9X+i/EeTTcs00te1zbfH8TbS/dRHXyynnC48QQkV6uGEF2fopSP7I8
 BtnUN7jciVc8C/G0MZAR845DeVMEwExLswRp6rQCsMfS+25hUS1RN03mzx09iuIaezBs
 vefQ==
X-Gm-Message-State: AB4q+uGMuulJXYdnckPkv5CtUVIGm+qCtGSQkps0hfYwW72YOopzyLdz
 GyWxerisqrvIQNc8WjWmqmxKLXBLs8Ff8L2c6bLIDFZ01keN1KuuGm6+dA3jjI77lSKWykezbRB
 faub1ceNTIiXCOqQiexKEGGvyonnyGa8dzpduYCr6y7anfnwbZ5POTn1+ZCHst0KFlw==
X-Gm-Gg: AZFdTZc/Lf55YCVfk+/KsI6wEjKvsqoZ6GJqk7FpywfSJ+YK2l7ixJt/m2xZ1AD7Gxx
 J6OrLwuFBcBFobOBUMJtouhRchJO0iCOA+pVJoxsCE+FcY5ZN08y96OfrGozKR2Vv9/davQmT2b
 Q1GqaGskpgmdeXsvsoDcTJ1BxdTNKvWMobp4VjtAL/Nye8/T0aTJVSKvLCvset3R9xarZuLTYCp
 9UPFAy2OpoZnaKJeYnhgtvILArtxfRYG2+bIHHK2HlySuWt6PJKgeTbQO0pUZm/GhoDG6VBc2lh
 DqCVfUV3ZR0atvpQ09T9ru9svKmSPCy33JNiDOd29h4xvSyc9bGJIEY1dYAlAeyZThII9SL6vjs
 jAvR/PH9bxcNJinwLuTrJ5f++7LgcpIgkgmL4R0zztFI2hhj8nRsmCDOnwN72KthhaoTUkbbGmv
 QCCYa21yULDT+mbrAd3A9WObPHKi8drBrUABuqjuy9iChiL6xxUx2WVIjs8SUO4s7D2tKZQxxFa
 RjQAFUbP3ElOKydoccXqKcNptfaspxubQpFRrDRSjS54RIIaEeKZIj6wjQeijs/Ug==
X-Received: by 2002:a05:7301:618c:20b0:384:a0cb:a6d0 with SMTP id
 5a478bee46e88-387606aed99mr16901699eec.1.1796720277503; 
 Tue, 08 Dec 2026 00:57:57 -0800 (PST)
X-Received: by 2002:a05:7301:618c:20b0:384:a0cb:a6d0 with SMTP id
 5a478bee46e88-387606aed99mr16901667eec.1.1796720276773; 
 Tue, 08 Dec 2026 00:57:56 -0800 (PST)
Received: from hu-slingapp-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875218c602sm77716390eec.7.2026.12.08.00.57.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 00:57:56 -0800 (PST)
From: Subrahmanya Lingappa <subrahmanya.lingappa@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org
Subject: [PATCH 0/7] riscv: add remaining RPMI virt services
Date: Tue,  8 Dec 2026 14:27:37 +0530
Message-ID: <20261208085744.1072270-1-subrahmanya.lingappa@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 0_64PC5ShQ2MIb2OnSSUeyMTt3s11bJo
X-Authority-Analysis: v=2.4 cv=QaTzLcbv c=1 sm=1 tr=0 ts=6b17c696 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=w_Jwbz3Anat5f0dNLHUA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX8DZTQRlJw5uW
 thoRTUJ4SE3qoduGPg1Ezb/kDayfrayFZP5BWOfiLOnm3IOaPeS1jHqJ/oB/m55vTsupG4TR3li
 ZdgZedCSUA/Gwm/qndA6GL+YPult9KE=
X-Proofpoint-ORIG-GUID: 0_64PC5ShQ2MIb2OnSSUeyMTt3s11bJo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX0U7jq/AzXQ+m
 mHsNXRqZoXS9MiomFNwycGQ+fPeSazfIbmd+7WlmvYUBghv1N8CQ1mahc5OHfLfMs6iDoU9AatC
 eDji6P2oDCybAKNa+pEVXjd9/Sojh8z6kPCWi9iBBnXUGIxm0prnUsClvo7OHeKmTNvUlNID0ba
 wT0EblTDarI8KaLH6DsQm56ELoauozz3sb8OuaQOVOPw8X5USomUdL1F04Ua6LlRJtoAOHzrEmY
 1OyJYw3y0KxHjpZbuX2KuNGEI32u7ePFkxNT3QBCYsu1SA0rSfk7a8LY3QLh63i2+OWW7SUvjV3
 FqiCdK8fXkd92X/gBmmJIJxplBLew36E3E0wmTlwG5ysvH/+Fi4WEXPBVtO+g7rA5Tk6zRVTCME
 vwKKdH7V97ozrlDc9ATwtvcQZVbAe8Dvw7+/yVjrjcQhASeS4C9o2D/ffbDK1d3YTo2/NrVwW7h
 QUtNgOqfd+YguqYcTKQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 bulkscore=0 suspectscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080030
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=subrahmanya.lingappa@oss.qualcomm.com;
 helo=mx0b-0031df01.pphosted.com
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Extend RPMI support with CPPC, System MSI, Clock, and Logging service
groups for RISC-V virt and riscv-server-ref. The series also expands the
RPMI documentation, qtest coverage, and guest functional coverage.

This series is based on the following posted prerequisite series:

- [PATCH v16 00/10] riscv: add initial RPMI virt support
  https://lore.kernel.org/qemu-devel/20261113075906.715870-1-subrahmanya.lingappa@oss.qualcomm.com/
- [PATCH v6 0/2] hw/riscv: add RPMI support for server reference platform
  https://lore.kernel.org/qemu-devel/20261113080038.720571-1-subrahmanya.lingappa@oss.qualcomm.com/

Subrahmanya Lingappa (7):
  riscv: add RPMI CPPC service
  riscv: add RPMI SysMSI service
  riscv: add RPMI clock service
  hw/misc: add RISC-V RPMI logging service
  docs/system/riscv: document virt RPMI support
  tests/qtest: add RISC-V RPMI coverage
  tests/functional: add RISC-V RPMI virt guest smoke

 docs/system/riscv/virt.rst                 |  43 +-
 hw/misc/meson.build                        |   4 +
 hw/misc/riscv_rpmi.c                       |  75 +-
 hw/misc/riscv_rpmi_clock.c                 | 372 ++++++++
 hw/misc/riscv_rpmi_cppc.c                  | 410 +++++++++
 hw/misc/riscv_rpmi_internal.h              |  23 +
 hw/misc/riscv_rpmi_logging.c               |  86 ++
 hw/misc/riscv_rpmi_sysmsi.c                | 165 ++++
 hw/riscv/rpmi-fdt-stub.c                   |  26 +
 hw/riscv/rpmi-fdt.c                        |  83 ++
 hw/riscv/server_platform_ref.c             |  62 +-
 hw/riscv/virt.c                            |  72 +-
 include/hw/misc/riscv_rpmi.h               |  62 ++
 include/hw/riscv/rpmi-fdt.h                |  13 +
 include/hw/riscv/virt.h                    |   1 +
 meson.build                                |   6 +-
 tests/functional/riscv64/test_rpmi_virt.py |  77 +-
 tests/qtest/riscv-rpmi-test.c              | 949 ++++++++++++++++++++-
 18 files changed, 2474 insertions(+), 55 deletions(-)
 create mode 100644 hw/misc/riscv_rpmi_clock.c
 create mode 100644 hw/misc/riscv_rpmi_cppc.c
 create mode 100644 hw/misc/riscv_rpmi_logging.c
 create mode 100644 hw/misc/riscv_rpmi_sysmsi.c

-- 
2.43.0


