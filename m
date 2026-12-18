Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4137F606A698
	for <qemu-riscv@archiver.kernel.org>; Fri, 18 Dec 2026 15:23:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GX2Zs92H;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Htov38Iy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xeZmZ-0007ZX-Hp; Fri, 18 Dec 2026 10:22:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <himanshu.chauhan@oss.qualcomm.com>)
 id 1xeZmW-0007YA-JN
 for qemu-riscv@nongnu.org; Fri, 18 Dec 2026 10:22:04 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <himanshu.chauhan@oss.qualcomm.com>)
 id 1xeZmU-0003T8-Qs
 for qemu-riscv@nongnu.org; Fri, 18 Dec 2026 10:22:04 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIEblbX4129481
 for <qemu-riscv@nongnu.org>; Fri, 18 Dec 2026 15:21:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=qcppdkim1; bh=Irr6x3F8aZXTiC5aS+3WpRhHm7CSsbXDUxS
 RZ/yApmg=; b=GX2Zs92HDQJkeIIfsDJgdj1xt0Ldg7l5KqxWavJygemZlT1qlF/
 N9GvQK36gNBvEgMeaccH35mNBhVBzAbYK62JKH8FG79KKwds+NA5Sip8inkHOIiE
 3x5E4TgPjQGkWr4EKdDJ1ns0cWr1I77/mzoV4FOyT2r9aWXEry4NkwXOEIvqSrN/
 lG6wXMsP0bpIWaP6bAFLLKywiV77mBRkHzyaGBdMMgGSBHQRoyK1XA/OF6Eopt3v
 QBb/e8uFHghXtnaRfULhQQjyE+Oq1k6Ymtlu95iEU6BL1XJBCdzv2A3Ax6nT63aw
 +x7yw/XCumSzkJz5GmRpKk9FHpPXMsgYOKA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyeaa2y0-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Fri, 18 Dec 2026 15:21:59 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-375bac6bd21so829827eec.0
 for <qemu-riscv@nongnu.org>; Fri, 18 Dec 2026 07:21:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797607319; x=1798212119; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Irr6x3F8aZXTiC5aS+3WpRhHm7CSsbXDUxSRZ/yApmg=;
 b=Htov38IypiEYrnHruee7Z3Wn60NY+QthkOyRuCyoG4tCED/jFTcZZ+Lyg/zsjDinHS
 8MG4NuGSOMHaiDASAChP6wxXDL6OLJF6CsShjAIr8Vo/G6lDcm18z7sZuqIBi4sIrWo7
 UgkRwaL9UujKxC5ErOpo+G6HcpeHAfNzVRNl0Q67vwQFWAJD5datNwx1/U1F/3enNKNk
 K4AO04u8vJ18KRX9fQf0muzSQT2aRAMGJ5JNgwAsBDYQeqSqXjuGUzidmHNAa5De4cua
 jdozprImNL/cgjCp7ozlbwq/m1FNt8DddxecuzDOGf1PdtAUR8lmrPebaVgwLFgWQiNf
 G2/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797607319; x=1798212119;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Irr6x3F8aZXTiC5aS+3WpRhHm7CSsbXDUxSRZ/yApmg=;
 b=2TGZRrk6YWARqN1tX9q8dYcipLGLKQ4Ix7kn9rOWR5kL6UZDxk70NY7Gc5DLxn75FF
 Tujd+V4DJfqK+JJ6jr1QAQJFqR7bDRzlnqyBIrNdi6WMBOjd3vnSbh6uxs1Q+acQaZAk
 P7VVa4vDfwetIoIJg2N3BJDtc5pq3jV/wmTy0ExiwwnK0Hw++3F7WUiftWC/0wuKygpB
 lhW6/bZudz/voN1sb0uM8/Hb6MgH/Iptw/s5TSPzEee2Zw+4G0V6XfFprYmFbpp+wwPv
 Ocu3VcadCSRH+invGnzJGLQlNpNYnPbziwzySPoIH6BSs9PORvCEgDmOb33y2Lih7u86
 iUxQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF3oz9nQu565FPsop7VrMBssZ2PV+Y21l842WGgcQg80j/vqVRlCFJLX9ZML4CwMSqngfzC7Hq3hPZ0@nongnu.org
X-Gm-Message-State: AB4q+uFPbm8AxlvZAH6i81WFxhiimEqqyjE8jZ5gReiWoPvMrEKV9Eai
 6ak4HujRFzyAprx40ShZK2PwEj/8ejJ9vLS1G8neAV1T8Ie7OXeA7P++nztTpqk5CacqHcEKR95
 IZtr0z+J6XA/8icEunhNZDXTlgVEOrGmSewiXA+/t36KXu/RzKCEF1xwLvg==
X-Gm-Gg: AZFdTZeN3H/Wp499FEIKFD76BN7kO4YMnqMhpoQQNMEXYGVp3Wk0uvkJggTTM7uPP+E
 iGrb7niFWx6Z3lUryvGoGHmg5PHNFPKDt2xe2mZiTfpnOzQjXxNskIx7rrDzfElkGRCBkvZmb6b
 0aef2xfHVEYnCzPRMQCDEYrOUdULE91ICLEeMvw8r/oU5k08XokDVKSrh3DrLWrT8gLwZLuL3EW
 6XovWkXwV+Lw9ST2Sb2ljMVG0Og7QTShTG/Wt1ZFO9YKttBNqTtnlilyWDAW7dds6giocp4Vt2L
 oJw6ELx9btDG72+qRh3eWVTBULSKho4oaejI4oiJgvmrH2ZEswfwE/X5H3hfT1RTaEh1xT4lmGI
 Cg2nJI0aDF/wS5B+VRREZ2vqwCne8lMCR3dg5nySwIf2VTHNnyZhQFyFkr0JY0KVXL8uHivGV5E
 J89e5oV74gm5udXfSvNwKT5CkWE7YFwAzWhQ1ixqj47tOQQbFiwy21A6kV6nYttr7c33bm9R20S
 Q+4t+Boiic=
X-Received: by 2002:a05:7300:bb0a:b0:386:6c8e:b4f7 with SMTP id
 5a478bee46e88-38a92116911mr236714eec.12.1797607318553; 
 Fri, 18 Dec 2026 07:21:58 -0800 (PST)
X-Received: by 2002:a05:7300:bb0a:b0:386:6c8e:b4f7 with SMTP id
 5a478bee46e88-38a92116911mr236674eec.12.1797607317891; 
 Fri, 18 Dec 2026 07:21:57 -0800 (PST)
Received: from hu-himchau-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a8e6f0767sm2216300eec.11.2026.12.18.07.21.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 07:21:57 -0800 (PST)
From: Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
To: qemu-devel@nongnu.org, Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org
Cc: Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Subject: [PATCH v4 0/2] target/riscv: Fix icount trigger exception PC
Date: Fri, 18 Dec 2026 20:51:48 +0530
Message-ID: <20261218152150.3912737-1-himanshu.chauhan@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MSBTYWx0ZWRfX0K0xxp/PyVE2
 ZWCL/0HEBXaiuRW3ONY68yHV+2sIj/m1CNeRuZbyCyErgQT6vTIXm7cZ0IzFcETOdd97DdFjRO8
 4pm3efT6IKacgWCUozugFSb2sb/mKHnffZoBJsQfGMyOALArqVvunI6OiahVQEequYXCsvm2oeW
 zX1DAISd96FLoFZ0NuyBWtqfiCn1JEIW9Im9/oQ2r9rxscZTCCAIIgOSZYYjNZseSdI15SIiKJT
 38cQrOoHwoKwyZttJ/ZGo0lg/Cr0B00dO9/EMJf5gTt6TiYUVTe2/06R2gTYUyn6AgGLsGioyjT
 yZ7Wsdo2KZaiX9akl3ZqeDYblUmcR6faT5b6vdfcxXAzbPmmnFrxC00KY2Bq+RmLYG0g8XuSVAz
 5nNr83sl+wg5jr0e53k4/+i4nzFsWbZz7/30UUf3EZqpxFuStaC1pxD6OHN+aP35KqxWTrD8caO
 LGT8to/grqzTdznHwYQ==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b254f97 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EwCL19PAiXdwFe56MGIA:9
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: klJsQDxAdTq5Noc_u5vPm36mK_0ovLsC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MSBTYWx0ZWRfX0cw2g6p0hB+N
 YHJ+E3Kb6nGQyMhHsbQXUqkQSauiJ0sjejLcDZueoFeLKfbhcG30UBkNe6Qhfg3PF0Okt+dFTSs
 bzGL6JGECE7D9+cDLUiV09NEPeW3r1Q=
X-Proofpoint-GUID: klJsQDxAdTq5Noc_u5vPm36mK_0ovLsC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180061
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=himanshu.chauhan@oss.qualcomm.com;
 helo=mx0a-0031df01.pphosted.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Changes in v4:
 - Fix the KVM-only CI build. riscv_itrigger_enabled() is implemented
   in target/riscv/tcg/debug.c, which is omitted when TCG is disabled.

Changes in v3:
 - Split in two commits
   - guest-visible tdata CSR availability change
   - icount trigger exception PC
 - reword the commit log to properly phrase the rationale
 - Added fixes to CSR available change

Changes in v2:
 - Added fixes tag
 - Always load itrigger_enabled flag in migration load
 - Reload itrigger_enabled flag after tdata3 write
 - Refresh stale itrigger_enabled after mcontext writes

Changes in v1:
Per the Sdtrig specification, on a breakpoint exception with icount, the
xepc must contain the virtual address of the next instruction that must
be executed to preserve the program flow. So for a one-instruction
trigger must fire only after the counted instruction retires. The xepc
must contains the architectural successor PC which for a taken branch
should be the branch target and the fallthrough otherwise.

QEMU previously disabled the translated-block trigger flag when icount was
enabled and relied on timer and privilege-change callbacks to update the
count, so the trigger could fire outside instruction retirement before the
guest PC advanced, causing Linux to observe the old PC and re-enter the same
breakpoint while single-stepping with icount.

Fix this by
  - publishing the icount trigger flag in translated blocks even with
    icount enabled
  - making the helper decrement the trigger count after the
    instruction has committed its successor PC and raise the trigger
    action only then
  - privilege-change callbacks refresh cached enabled state because itriggers
    tied to privilege mode.

Also make trigger data CSR availability depend on an implemented trigger slot
rather than the currently selected trigger type, so software can disable a
trigger with type zero and still write the rest of the slot state before
selecting another supported type.

itrigger timers are completely removed as they are not required now.

Himanshu Chauhan (2):
  target/riscv: Keep tdata CSRs available for disabled slots
  target/riscv: Fix icount trigger exception PC

 target/riscv/cpu.h            |   5 +-
 target/riscv/machine.c        |   7 +-
 target/riscv/tcg/cpu_helper.c |  10 +-
 target/riscv/tcg/csr.c        |   3 +
 target/riscv/tcg/debug.c      | 171 ++++++++++------------------------
 target/riscv/tcg/tcg-cpu.c    |   7 +-
 6 files changed, 68 insertions(+), 135 deletions(-)

-- 
2.43.0


