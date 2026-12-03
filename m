Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C0BE606A322
	for <qemu-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 17:35:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l7s4FDC4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XYbeJM8U
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xZAiK-0008CB-Bz; Thu, 03 Dec 2026 12:35:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sunilvl@oss.qualcomm.com>)
 id 1xZAhh-0007zV-Vt
 for qemu-riscv@nongnu.org; Thu, 03 Dec 2026 12:34:53 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sunilvl@oss.qualcomm.com>)
 id 1xZAhe-0007RR-5w
 for qemu-riscv@nongnu.org; Thu, 03 Dec 2026 12:34:45 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3FmdRM2625371
 for <qemu-riscv@nongnu.org>; Thu, 3 Dec 2026 17:34:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=FR5ZlH+MtnC
 Qxhz0HobCYl5ZzPbLqMYTPKglIEc4fjI=; b=l7s4FDC4xP1hDKOrEBP2YDfNj10
 pZzZHjWDHfkhmvwhjFWHCYyPFlODqBfPZghYdvYVG+rCbR21JhVetO+myRDE7Kf4
 GLrtyuZicJhys2+ywap/BvxUFQKZYEOWolO52wFs4IbqmzAAirU/p4RsiE+jF6rL
 594VP4mQyLAECAvv+NKN9/mkZEkSDat9397s+tXVa55nx7YJOXXjobaBqm7RN8aW
 sPasyt3q5w8HwrXPFNybZ6QTNrM+c4j5fKQ8UOf/l+YjaweUrgK1uifYkAN/Uizn
 6MVUvjjHcOpizHJzaMvBIHfNY6/6cQFTRpUAH8hLDGOGgAzawPwerzfUhIw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3f2as8a-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Thu, 03 Dec 2026 17:34:40 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-386177b0516so11012754eec.1
 for <qemu-riscv@nongnu.org>; Thu, 03 Dec 2026 09:34:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796319280; x=1796924080; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FR5ZlH+MtnCQxhz0HobCYl5ZzPbLqMYTPKglIEc4fjI=;
 b=XYbeJM8UrUUxi2E4vPQrS2pu6JtiUR7C/+ipJI43yPWQnl52re5kAackG3WlK6FmHt
 DGM/Nkt6Ne3G1nq29Dm+ujZoLe0zq5BSFF3rtpSGEO4zRvtXGeJZdnW+on/dx6Pk8hoP
 HAPoHRrCwsfJJ5d9nGzM2z0T1TXFE84294vabEwWUrX8hfcLiSfiOyno0nhuSfEG1+tR
 Ntj0TglWy+PLiVDiepqrlVdjdvfsZLHaVk1b9lkBp4tKtDbjTf8dlKMHo01HrcRQyRSO
 lGIb9t69jFCe85EPnM1XVTqpwE4ONdRqEl0F+ywWep6jDEY8IFkJQaiN6Taa1hdrKk8p
 6a6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796319280; x=1796924080;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=FR5ZlH+MtnCQxhz0HobCYl5ZzPbLqMYTPKglIEc4fjI=;
 b=OTxSeoge8jSXcmT1xdpyXpk03JasIQntQk5yZj+3BrNlRZBdyVSV8ISS/qDfRg6Mjn
 hJ2Fn6ZHdvDGlAJnGBcUatBKPUfR7r4cFTmpg8VuS0KVRvOzQqXnzUSAE9yavd2JIRtf
 fbdRZvYQv7x+5bNpKj0B6Eyw/IjvHHwflwuOfh6rirSHK5QIDL0IzglwogQFs/UMSyKp
 8ClLz5mKwrv3WEFC7rF9Q1P7v1tPAKJxZPQuS7SyRVsztfJSbb4xRfwJ9bRdD8m4e88i
 VXSnW0avp8x4gWN9EBp79RnEUPptb+KyrBEGrvAdC8YS6dYKaFiEB2IadFAo20gliKml
 TPdQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGqD3AJxwb6O7O6/5tIqV50ty8EGWE15nMb6E1lIn9cvVzawXms+5Ljsn0Q+57R+LjLsbHyIGD5hOiT@nongnu.org
X-Gm-Message-State: APuU4Z+HnDg2oV7QiQ/8t9/C7b0nVe9+5saR/9RyOGL3AXuhvmool2c6
 N0ZOUqmMOH1X6f9BsnYYeagnunGEdRm5ZbowKA9c8yGXXwCgSBENJStVazuwnuaN+sqK6zVxpBp
 zQwHe5LeyXqfMffgXjx8XaZH8iC7IKWMgdK66ooZQjCXA4pRXJydW7+XPTQ==
X-Gm-Gg: AZFdTZcutAydwmKX6PFCkBbuN6DCJeNvJhQDT99aSGV5RGV5YEH+TghNklBjARW//S/
 ulwzE9iic6A0HQu6l/j0NFyz163Ze1cabDlNxMvhPDCKscslWszN2DDKFSuTCXcdQsvvf6ee6Up
 dAWFeYDY7qF2WtgseZcmBEMM4+c8MSXBIcyKidSeP5l3vKd8rFonHtljoQ8H1XKHgcVh3OS4H3l
 m3jVLb1HzoTqBx/q18nVmWNMFCpN1iGKDA8LDWyTjxU6VXvkma7tpcKJsbYkHaA+ipohuGmJNLS
 1MnmRCVkoQHWRDQOwW6X31cQR/LJ17ECvSB+rm1nEwWYiL+T5ZLptxsJUG3j4ySdJf3qH7YXfyb
 ck+vdxkxpikgqEx/kMgxu/+sHMq5KZKzGezK3CFP0Wkv4bK0QhQJsXYZLqWbiK5l4V2yvDsMXN2
 1/3eAYgXAntWiNLYNtRC/KL1qbyUO+r8d/Rf3sbzG4a96XukjR+ktq4z0iz0/8
X-Received: by 2002:a05:693c:8819:10b0:387:30df:333 with SMTP id
 5a478bee46e88-38730df035fmr6720829eec.11.1796319279920; 
 Thu, 03 Dec 2026 09:34:39 -0800 (PST)
X-Received: by 2002:a05:693c:8819:10b0:387:30df:333 with SMTP id
 5a478bee46e88-38730df035fmr6720794eec.11.1796319279223; 
 Thu, 03 Dec 2026 09:34:39 -0800 (PST)
Received: from hu-sunilvl-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-385666e99fdsm149394369eec.5.2026.12.03.09.34.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 09:34:38 -0800 (PST)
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
Subject: [PATCH v3 4/6] tests/qtest/bios-tables-test: Update riscv64 virt PPTT
 golden reference
Date: Thu,  3 Dec 2026 23:03:56 +0530
Message-ID: <20261203173358.992632-6-sunilvl@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203173358.992632-1-sunilvl@oss.qualcomm.com>
References: <20261203173358.992632-1-sunilvl@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2OSBTYWx0ZWRfX31wlmIycu5NH
 ez6iF3Rs7I8d4Fj/SRh1gAZRUXSja3feqDC3fiv2r/OKX5YvmcO0338qb051DnGdA6TaIE8+9DC
 Ako8yAh8lrEghQ2+n+8+m+IP/F7XBM5ozL+qEc2iz3NkPjvRHfJUJcBGEP1AdLVE4VlyyY3QpBE
 Qga8eSSpfQn6jgJaL6uLNX79FeHUiSKfWoEnzP5lrInLbbUF9+moULvIBibTk2E1Z7ozzmliHKW
 9zVFHnO4/AFr5zC/y4uQbTbTxX2SW/7qVTc7jtg5YqRtUh0+OvCXQPlqGZ+5tM9tooobh4Hsldb
 zBOlnSchTNPSYh/b1phl/wkykXJuyoMb8L3a2oDnPloKF14XGgZMneXFGETcZxV9HOnZl1+ayLT
 /RGAvT5cW9I/rYZ7pcLh6uly62u+idAxjHI0d6ysVm1zo5vs7P6ddH544lkPk+Spk5es1yrXXN2
 HOTT6Lvj3DE8VGjN/sg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2OSBTYWx0ZWRfX8iOO01V3abnm
 Kq8Jf/I+oAUN8thk8kqYSyNxXlFSFz+43ZKQB8YBnLNoByQZjoj/2qr9j0GKcccW0kUK2rwKulv
 ic3RMGMwhMKWHDUTFASqKFe32cmevZg=
X-Proofpoint-ORIG-GUID: UZqL91mIZQgLg7c0A-5ltOVvgQhjVAkM
X-Proofpoint-GUID: UZqL91mIZQgLg7c0A-5ltOVvgQhjVAkM
X-Authority-Analysis: v=2.4 cv=QYPzLcbv c=1 sm=1 tr=0 ts=6b11a830 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=7nS_kZPvwonqTfo6PMEA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Update the riscv64 virt SPCR golden reference file to have the fix for
the UART register width.

Diffs from iasl:

+/*
+ * Intel ACPI Component Architecture
+ * AML/ASL+ Disassembler version 20230628 (64-bit version)
+ * Copyright (c) 2000 - 2023 Intel Corporation
+ *
+ * Disassembly of /tmp/aml-GDHZZ3, Thu Dec  3 19:37:00 2026
+ *
+ * ACPI Data Table [PPTT]
+ *
+ * Format: [HexOffset DecimalOffset ByteLength]  FieldName : FieldValue (in hex)
+ */
+
+[000h 0000 004h]                   Signature : "PPTT"    [Processor Properties Topology Table]
+[004h 0004 004h]                Table Length : 00000060
+[008h 0008 001h]                    Revision : 02
+[009h 0009 001h]                    Checksum : 27
+[00Ah 0010 006h]                      Oem ID : "BOCHS "
+[010h 0016 008h]                Oem Table ID : "BXPC    "
+[018h 0024 004h]                Oem Revision : 00000001
+[01Ch 0028 004h]             Asl Compiler ID : "BXPC"
+[020h 0032 004h]       Asl Compiler Revision : 00000001
+
+
+[024h 0036 001h]               Subtable Type : 00 [Processor Hierarchy Node]
+[025h 0037 001h]                      Length : 14
+[026h 0038 002h]                    Reserved : 0000
+[028h 0040 004h]       Flags (decoded below) : 00000011
+                            Physical package : 1
+                     ACPI Processor ID valid : 0
+                       Processor is a thread : 0
+                              Node is a leaf : 0
+                    Identical Implementation : 1
+[02Ch 0044 004h]                      Parent : 00000000
+[030h 0048 004h]           ACPI Processor ID : 00000000
+[034h 0052 004h]     Private Resource Number : 00000000
+
+[038h 0056 001h]               Subtable Type : 00 [Processor Hierarchy Node]
+[039h 0057 001h]                      Length : 14
+[03Ah 0058 002h]                    Reserved : 0000
+[03Ch 0060 004h]       Flags (decoded below) : 00000011
+                            Physical package : 1
+                     ACPI Processor ID valid : 0
+                       Processor is a thread : 0
+                              Node is a leaf : 0
+                    Identical Implementation : 1
+[040h 0064 004h]                      Parent : 00000024
+[044h 0068 004h]           ACPI Processor ID : 00000000
+[048h 0072 004h]     Private Resource Number : 00000000
+
+[04Ch 0076 001h]               Subtable Type : 00 [Processor Hierarchy Node]
+[04Dh 0077 001h]                      Length : 14
+[04Eh 0078 002h]                    Reserved : 0000
+[050h 0080 004h]       Flags (decoded below) : 0000000A
+                            Physical package : 0
+                     ACPI Processor ID valid : 1
+                       Processor is a thread : 0
+                              Node is a leaf : 1
+                    Identical Implementation : 0
+[054h 0084 004h]                      Parent : 00000038
+[058h 0088 004h]           ACPI Processor ID : 00000000
+[05Ch 0092 004h]     Private Resource Number : 00000000
+
+Raw Table Data: Length 96 (0x60)
+
+    0000: 50 50 54 54 60 00 00 00 02 27 42 4F 43 48 53 20  // PPTT`....'BOCHS
+    0010: 42 58 50 43 20 20 20 20 01 00 00 00 42 58 50 43  // BXPC    ....BXPC
+    0020: 01 00 00 00 00 14 00 00 11 00 00 00 00 00 00 00  // ................
+    0030: 00 00 00 00 00 00 00 00 00 14 00 00 11 00 00 00  // ................
+    0040: 24 00 00 00 00 00 00 00 00 00 00 00 00 14 00 00  // $...............
+    0050: 0A 00 00 00 38 00 00 00 00 00 00 00 00 00 00 00  // ....8...........

Signed-off-by: Sunil V L <sunilvl@oss.qualcomm.com>
Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
---
 tests/data/acpi/riscv64/virt/PPTT           | Bin 0 -> 96 bytes
 tests/qtest/bios-tables-test-allowed-diff.h |   1 -
 2 files changed, 1 deletion(-)

diff --git a/tests/data/acpi/riscv64/virt/PPTT b/tests/data/acpi/riscv64/virt/PPTT
index e69de29bb2d1d6434b8b29ae775ad8c2e48c5391..15598a9b8a3cc0cdd50bc1f77c73ae0ba728a272 100644
GIT binary patch
literal 96
zcmWFt2nk7GU|?WUck*}k2v%^42yj*a0!E-1hz+6{L>L$ZK{PUeim9N9aRK=jNMZmJ
Cwg&+K

literal 0
HcmV?d00001

diff --git a/tests/qtest/bios-tables-test-allowed-diff.h b/tests/qtest/bios-tables-test-allowed-diff.h
index 94be7a69a22e..dfb8523c8bf4 100644
--- a/tests/qtest/bios-tables-test-allowed-diff.h
+++ b/tests/qtest/bios-tables-test-allowed-diff.h
@@ -1,2 +1 @@
 /* List of comma-separated changed AML files to ignore */
-"tests/data/acpi/riscv64/virt/PPTT",
-- 
2.43.0


