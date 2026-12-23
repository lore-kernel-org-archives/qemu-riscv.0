Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE876606A334
	for <qemu-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 09:39:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ma674Rod;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZzlhqeOZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xgInr-0002Mq-8h; Wed, 23 Dec 2026 04:38:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgInq-0002Mh-6h
 for qemu-riscv@nongnu.org; Wed, 23 Dec 2026 04:38:34 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgIno-0001C0-An
 for qemu-riscv@nongnu.org; Wed, 23 Dec 2026 04:38:33 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BN7pNDq514271
 for <qemu-riscv@nongnu.org>; Wed, 23 Dec 2026 09:38:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=qcppdkim1; bh=n6p141aqEqTtyjliVjg82a+8De7LWGFdIzV
 Agj901F4=; b=Ma674RodTg4zhR+Edyg85sUI4UcHozA+J1lK+L29udwgDTMrdB0
 w7yvU03VLqNccmyT1Wi+XeBr7Dat7Z8l421fV6j6ACWOCaKzJHiHdPdAaBdGSK3p
 GriNaql1obsUNlB2V2Vs1yGbqXOmvpckEg+/wWNmLWjl9kY1rUSkeVaQ0K7Nu7A+
 Ag5XmuXMRkS3Lqa1Po2AXePuyZLzR96MfndPN6zOh/Sl/pAiLAYkAGr8++7oupJj
 /Sj3EQyjASX5rirb3fBF7jh7Mf9M5H66oK19rvA0/nF6L/VZQwIeooY8LfuzZAlh
 q/DiAOjVmynJOit9fz2FxSrWq9KzRmUevWw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqy53jkee-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Wed, 23 Dec 2026 09:38:30 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-953c4593a2dso79214785a.0
 for <qemu-riscv@nongnu.org>; Wed, 23 Dec 2026 01:38:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798018709; x=1798623509; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=n6p141aqEqTtyjliVjg82a+8De7LWGFdIzVAgj901F4=;
 b=ZzlhqeOZCbsU8WYFTvX4+QCbP812PlBEq+cUTgeLsd9TaqXdwr6pwQoOD9OTqjDKmr
 yFZhZ+qUS1km7L3hy8Qw0QvkZn2hfAvlXfL5H9dEtL05KVugUVDFXSCiSlplqAH4Uvqa
 PGy4++8VBBV8KQ6lPo2wMu5PDteaajolIfYn+9NgMha2AoGn/KNEGE5qVnReMYosG2NZ
 vmPLV1Dk54cOylDF8txTDT+R9nQ7h138d/eByQoQBQNzI02QEIrsOi8OAisk+FLi1MJj
 Ee8/TjedKSwBsQst9SFkOrMPNQwFlY2T7xO0P6Mif4YIPb0qTa5JVQ7YoO1vJyY0rp7X
 pFXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798018709; x=1798623509;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=n6p141aqEqTtyjliVjg82a+8De7LWGFdIzVAgj901F4=;
 b=dUmfstz/9Om4G7PUe3+f60itW+wOC5WppWx/ZGWhB+Bnlbwwm6R4N0dOho0UJvivf8
 fqIQFcCS/krzv4nb6asIG/4vWWLUpZWp/TmNiKOYjkEeswQ1jcb9/oyRUxxVEVMgcXy9
 wQWWmjuxSy7Ezpq85ygjWHTzknaLvVulMaJKSLZQI2I93KuTueW9JM4asaLIcB0VD5Oo
 G62K0poezSZ46yauikO0l0aSHEPoZ3EB1UPwNBqJpvJDfvq0jC5i9x2Ds7AujImq2kBl
 DtcMu0xuQ+wBF4xZ1v1WESXyy0Arz7+48T/WQFTbc8Ufqr4lglLzBtJEMSLNlNa8XLfR
 kEMQ==
X-Gm-Message-State: AB4q+uGLP3GkJ/BHXEkrKOmRH7qaSE56KxBFgFmOn9iqfp9c9PEYZxm0
 /CVJtEScf7FMAogA+RUhnSc68NKpdlW0FyJt5EXSL6/FNZQG/yjPwx3hlDnGdpd9xSK96o8YSh0
 kfBE6fk48yrJlW0/nWdZfVvDKdlwL/hVZKEvIencWotZBKyCBK0b0hkT+ow==
X-Gm-Gg: AZFdTZdEEmjiuFekajKlW5fzkzYP9RwQi5lDD9hwIgTYJ88qVK+3S4kycaa8OmIJn5Z
 RX4hs4Fx+MAzzawx/A4HXgBfcL3mn8+QqInGnRerRUah1aduBjsz++pBlb3RVnSqJJdIrXWkce6
 ceZqyYk1uX64xEnk4Reoi58DWQAd569Tqe2uqSdbN3C7lSCkDftGYtGQ133nSz9KoQw8PdDbQMM
 ssm2IKxV0YoaW1MeUtyXUHpqswzicSQbczHHA713Z0I93dc3LuNj91wb0EcCoDS5vJNodhGrMzp
 WWhs7xTIN9rQ0OXbusDTwMTRDY/zqEO6YzEW1ec5jco5kUhv8Wc6nly8EniLjyziby0dkr/2wim
 hJxS+XbOs5GRWg+HhtWtpvCRDbNZ3sYkELDTpKNUclJBar/GfSoFPJo72xkwuDThMp82soaGbdh
 +kJnbBIGKJFkdXdYBXH64=
X-Received: by 2002:a05:620a:448f:b0:949:710e:2ccc with SMTP id
 af79cd13be357-9562cab59e5mr845371185a.77.1798018709444; 
 Wed, 23 Dec 2026 01:38:29 -0800 (PST)
X-Received: by 2002:a05:620a:448f:b0:949:710e:2ccc with SMTP id
 af79cd13be357-9562cab59e5mr845367385a.77.1798018709001; 
 Wed, 23 Dec 2026 01:38:29 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com ([191.8.109.223])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-951dc34bdb9sm1005054985a.6.2026.12.23.01.38.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 01:38:28 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Subject: [PATCH 00/12] target/riscv: Gitlab pack 3.0
Date: Wed, 23 Dec 2026 06:38:11 -0300
Message-ID: <20261223093824.55556-1-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfX5JE25/so2ZRM
 tsoR3DOVeH+CLJzLg8E5uRtBuAP/5ITrQVvEVKlgRadfxc6ZUQ0xeqGtSjRDfMQE9onig7wpXuC
 /jgSUgl0aLjNFfkynp5Rof6XH1bpBH4V89otl8BU5cMfXmB8JiHi4I3Pt4XUZATkgjNFu76vAx5
 vt8GebaXOvRd1tPO25otahoKv+sOY2pEdgOaaxDWil18ZgBdRBwGMiKvAPkqiRVGGe8XKVNpcyO
 PcO0nvp8Yb1Qcjf78tqwBcEYvYOwqr3G7gRdncLfwiucFzflOtGO57+aaDPukRty0/fYFhRPY1I
 gUs2VRHUO6pnRChW80YKgoD1E8l+BKQwTRy8RGflCsbLB2Wvi2kR9Zi22ojMTihgbSI9vxIG/Xe
 CzDDokYd2ZHlG+56pYYfUhh8FxCaYKx/dq198WJTYGEnmwsG1ohSnaVSYmUsoUoye6oQZfUS811
 esFcg0iyqYiVqZpqobg==
X-Proofpoint-GUID: iEBdhk_DUb1Glo4j5Y7wk_Gyc8y8R_6w
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfX+BRXFQ+VkLlT
 V6bQHFuXP8S/ygUpVT+qjiNNiC1e6GH0QOlZWcCk4cgQTdb4tXOSem5fFQliEzYorF7oLyoBOhs
 mhgXDNdzmSE2i4Pdp7VjiBdr0O5osCI=
X-Proofpoint-ORIG-GUID: iEBdhk_DUb1Glo4j5Y7wk_Gyc8y8R_6w
X-Authority-Analysis: v=2.4 cv=Bt8IUoX5 c=1 sm=1 tr=0 ts=6b2b9696 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=qIIKOz99e4yQwZhHQXdaRw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=GPwsDnq4qJsZJZeEpKEA:9
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 clxscore=1015 phishscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Here are more Gitlab fixes.

I added this patch from the mailing list:

"target/riscv: fix VS-mode sireg access to a counter exception"

Because it is related to another bug I was addressing.  As long as this
patch is applied before this series it is ok.

Also, following the discussions in our last risc-v call, I'm not adding
TCG tests for every single change.  If I judged the fix to be simple
enough and the associated Gitlab reproducer works, I skipped adding the
test.  For some of the bugs the Gitlab reproducer didn't work and I had
to come up with something else (either by hand or AI assisted).  In that
case might as well add the TCG test ...

Patches based on master.

Daniel Henrique Barboza (11):
  target/riscv: fix mcyclecfg/minstretcfg read masks
  target/riscv: fix counter delegation/config rmw functions
  target/riscv: check mstateen/hstateen CTR before acessing (v)sireg*
  target/riscv/tcg: add csrind_xiselect_check() helper
  target/riscv, trans_privileged.c.inc: save opcode in trans_sctrclr()
  target/riscv: remove mstateen0.P1P13 from rv64 write mask
  target/riscv: fix sstatus r/w mask
  target/riscv: rewrite vsstatus read/write callbacks
  target/riscv: fix bit shuffling in rmw_vsip64()
  target/riscv: fix mstateen0/hstateen0/mstateen rv32 masks
  target/riscv/tcg/op_helper.c: fix wfi VU-mode + mstatus.TW exception

Juliet Mathis (1):
  target/riscv: fix VS-mode sireg access to a counter exception

 target/riscv/cpu_bits.h                       |   4 +-
 target/riscv/tcg/csr.c                        | 231 +++++++++++++-----
 .../tcg/insn_trans/trans_privileged.c.inc     |   1 +
 target/riscv/tcg/op_helper.c                  |  10 +-
 tests/tcg/riscv32/system/meson.build          |   5 +
 tests/tcg/riscv32/test-mstateenh-hstateenh.S  |  74 ++++++
 tests/tcg/riscv64/system/meson.build          |  15 ++
 tests/tcg/riscv64/test-ctr-sireg-stateen.S    | 170 +++++++++++++
 tests/tcg/riscv64/test-sctrclr-stateen.S      | 100 ++++++++
 tests/tcg/riscv64/test-vsstatus.S             | 152 ++++++++++++
 10 files changed, 697 insertions(+), 65 deletions(-)
 create mode 100644 tests/tcg/riscv32/test-mstateenh-hstateenh.S
 create mode 100644 tests/tcg/riscv64/test-ctr-sireg-stateen.S
 create mode 100644 tests/tcg/riscv64/test-sctrclr-stateen.S
 create mode 100644 tests/tcg/riscv64/test-vsstatus.S

-- 
2.43.0


