Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 027E8606A322
	for <qemu-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 17:36:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jt5RCamp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VhBbQfrI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xZAiF-00081N-CD; Thu, 03 Dec 2026 12:35:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sunilvl@oss.qualcomm.com>)
 id 1xZAhN-0007xP-JG
 for qemu-riscv@nongnu.org; Thu, 03 Dec 2026 12:34:32 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sunilvl@oss.qualcomm.com>)
 id 1xZAhL-0005qd-Sg
 for qemu-riscv@nongnu.org; Thu, 03 Dec 2026 12:34:25 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3FmLnN531602
 for <qemu-riscv@nongnu.org>; Thu, 3 Dec 2026 17:34:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=plg1LPPZ+aO
 kskdKFOc8fJPQ4e8qjplLm5ajfZm9STs=; b=Jt5RCampa5DbAafr6FttJD1CFHC
 XCzoYklKdukEn94CbuV8wOKxJpVadwhwTefCPzzmtLm6/1LZLaJthaNmye4wsLG/
 dCCi6r90zL+ppJeg50G2xbTHtR+ewXwMZR2vmAmrX22LlHrxuiRrGVcaSDH3YcVW
 olUHMSYIk8vOUkzbbiYXFgzYqoAYY+Lh49bSjPoQHZQ1qq6pvDKBTxvtkOx9vBJ0
 KYoZBPM5P+1dqSYMtOVVUcRBli+STcwpCLezMZ2BWjUtd5wcvmW1NyA6fZ3yw/Gs
 TgEpmIjtK6/hD0wuSqsFJiWa2vLUH2R/RoA9fWjP+soWTBoQYkYIAgCYPQA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb395jvay-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Thu, 03 Dec 2026 17:34:21 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-3846d5f54c1so15865271eec.1
 for <qemu-riscv@nongnu.org>; Thu, 03 Dec 2026 09:34:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796319261; x=1796924061; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=plg1LPPZ+aOkskdKFOc8fJPQ4e8qjplLm5ajfZm9STs=;
 b=VhBbQfrI7BJNTE6G6gKchPkP2262gWHUO3PMpr7jQuyi/HZqyHxfKJhVM7eNa5wOKy
 OMAX2fki8AsrUt8Ka/Lv3ErDV4YlMCZM6KaxVz1zdaB30hfpFA4du8L0rpSHLgomuLFa
 16y3BWljC8Ugm/ddKJOzczZ0RIG++yVlHVbpFKzFEiMil4KjlEPzSk/JXaML2aTMXK0X
 q4wEr9/HulRcK8QTRTaz01bqEvtj2Z73mR8gonPazLkiHC56Sa3sXNP8A1s5VaCnjX3s
 WyZq/queKmSxo6aruryzTSPRBw10Dg1eQKQJp8lT5XXlKPYWZJp61erpUGmQP70klMpL
 K8nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796319261; x=1796924061;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=plg1LPPZ+aOkskdKFOc8fJPQ4e8qjplLm5ajfZm9STs=;
 b=Kd619/FmwqshxGZuPyN/hoher9N4CuI65HurdOr9PuXADs+WOPAH92KxiD4PMKnhp2
 V1DcMfc+rxoTUTB5NKkBKTf9sZPdE32+B804W7+3L3G+XIqq8YrlRYsDCAFg0ZJZdT+3
 egcBBp5Zkx5GDQ2/FNS5zhXbOUjcJ/ZWwJVboFSc5rgvJzUcGjetXSi//2j5hfAr4hD5
 yjgXyeAH177CPXM9OwWCfJmFKIPZlSJL9nZg5kdoMN/iFslDX0z3Ypl1OFTgT10eVb8B
 /9EA9CChozr5EHGrXLKY3HTwjweR8x3ido6mfX9sZMT5w9FwcVyQpK61H1V+LvitSh7L
 z5ig==
X-Forwarded-Encrypted: i=1;
 AL+hErEfinfA7xEkdJs8Dojjr25tIOFKKuXj+g1H8gY561a9dWT+bEbua4vg4KSNbTb2RSg5nWpZgRpmP081@nongnu.org
X-Gm-Message-State: APuU4Z9eoTDQUDRGv66Jrd35mniAXYz6A3J0dkuL0JPlAjF4RAD3Q3NM
 f+wUwkJhDAIB/tGTCv69WExr7OLbt7n20K8au9cHpeyr0x13jkOqnd97v24xQSdFcsFWf8UxZEg
 64f6Pnaqtre95inFypRpbpu2sxh3QEj9A8klQg8aMgBZosNaFE2I3MkIEoA==
X-Gm-Gg: AZFdTZcTT8KDgJXpD9aQ/f51Fzz3WxY0nSm3Ud7MshrUQP1ag2hzFAL6e579++rvXNV
 MJe9VPM8SLalwQmpQiVeGa9X2KfzkcGO1BN8HZxqayC9LLMW4p0QyjmW9t+OSIxCt51PSDI2YyX
 RGYpWODz2ZVI8O2sCfn5400Si9IRvgKxsHXF1MCjlIbT3ILAA6Mt1JetE7JrG+2tVkyhqTLriUk
 IvSbLJMnl+dCGOafzlE43nTXgU5zFE6gP1eDCbDMiKv/ZyMgdjP7+tpR0CkToPg6FCKyE4H/KFJ
 Alk6zloTr8uTEn6xkEw7pZL4duLCKXYkLEQ9+wX5CLmrf4S7TNm6SdC1E+jXeh5VcrEzdvmuAtL
 BOxM/jmDjRiwdcvernkap9adKavJqJxIjN3sewVLCN6/5BsuYl7uEhDRINPMfLjAKTNsDW4TKRh
 FOY+PnJ1LoQaq/fwOzoXrD0wiHG0w4efKhwIqt8lL0Fjcq5KKHR0HGQG9xmeKB
X-Received: by 2002:a05:7300:f68e:b0:386:240c:19d6 with SMTP id
 5a478bee46e88-386241b6d72mr39285772eec.6.1796319261261; 
 Thu, 03 Dec 2026 09:34:21 -0800 (PST)
X-Received: by 2002:a05:7300:f68e:b0:386:240c:19d6 with SMTP id
 5a478bee46e88-386241b6d72mr39285734eec.6.1796319260659; 
 Thu, 03 Dec 2026 09:34:20 -0800 (PST)
Received: from hu-sunilvl-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-385666e99fdsm149394369eec.5.2026.12.03.09.34.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 09:34:20 -0800 (PST)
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
Subject: [PATCH v3 1/6] tests/qtest/bios-tables-test: Allow PPTT for RISC-V
Date: Thu,  3 Dec 2026 23:03:53 +0530
Message-ID: <20261203173358.992632-3-sunilvl@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203173358.992632-1-sunilvl@oss.qualcomm.com>
References: <20261203173358.992632-1-sunilvl@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=DK8acCNb c=1 sm=1 tr=0 ts=6b11a81d cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=ou02Ivcb4NLdwMP0g4sA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2OSBTYWx0ZWRfXxtHYvRscZexR
 IUl9NlCjaDkqsOK9CEXk3LlYGAD21XB2OWImmiV8pj5s6hkOTN9G4Ns2nSnYxYO6P61SK/pUrJw
 NYquc1VvWvYLQ0UHKb4CdURhJBJDByG29JlT2eD3DOptQZtsl5zQWShEJkqxuWflOULXiF7sCfJ
 zP+iXnvneANuXLA4n/SwRxqgShDdzobCRM8ut8RB70UyOAGMJAMUKImrmRsbxoNclon4IT+FTQn
 nOJHtpjrOYBlvFCOT5yGdfH//nYIiK8z6u42iuIbXsqdqEgKm0r/Vth1eZ+VjOdOcaXiCNVpcsf
 wtKMC3lvZ3Hz1kCyIIQ4WWUXWiu/+6XXtMT2Px6bbsiGbCeawDgVUI6iFoHdKk+/gzL95Dv3eyi
 c7aS0EVpARNxVeACAg7LcluEGHTHg0HE+VmB8wxm4nEZw6jjx/5QKyg8UDYiw4PYILfrZf48pSN
 Q1w10wNzBszxEExTvJQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2OSBTYWx0ZWRfX44eQX0FYbFQh
 6fOdrgqw5ABDlSIWCfWq01NRvdywnczPaM6PIH4V2opGTDCAfyiHFOSBBZh38aGv88pQHUXzc54
 aZQaEPml9kAoPnP4agwYBFijdjAwvT0=
X-Proofpoint-ORIG-GUID: eFJbrPM6WG37iOp-MnuimRoHUfyFpC5c
X-Proofpoint-GUID: eFJbrPM6WG37iOp-MnuimRoHUfyFpC5c
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 suspectscore=0 adultscore=0 phishscore=0 clxscore=1015 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030069
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=sunilvl@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Allow changes to the riscv64 virt board to add PPTT support.

Signed-off-by: Sunil V L <sunilvl@oss.qualcomm.com>
Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
---
 tests/data/acpi/riscv64/virt/PPTT           | 0
 tests/qtest/bios-tables-test-allowed-diff.h | 1 +
 2 files changed, 1 insertion(+)
 create mode 100644 tests/data/acpi/riscv64/virt/PPTT

diff --git a/tests/data/acpi/riscv64/virt/PPTT b/tests/data/acpi/riscv64/virt/PPTT
new file mode 100644
index 000000000000..e69de29bb2d1
diff --git a/tests/qtest/bios-tables-test-allowed-diff.h b/tests/qtest/bios-tables-test-allowed-diff.h
index dfb8523c8bf4..94be7a69a22e 100644
--- a/tests/qtest/bios-tables-test-allowed-diff.h
+++ b/tests/qtest/bios-tables-test-allowed-diff.h
@@ -1 +1,2 @@
 /* List of comma-separated changed AML files to ignore */
+"tests/data/acpi/riscv64/virt/PPTT",
-- 
2.43.0


