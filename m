Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE5B8606A31A
	for <qemu-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 00:04:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fzGeMMZv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ksbbd1wO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xbRba-0007tv-6Q; Wed, 09 Dec 2026 19:01:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xbRbN-0007pz-L7
 for qemu-riscv@nongnu.org; Wed, 09 Dec 2026 19:01:38 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xbRbL-0002xA-2M
 for qemu-riscv@nongnu.org; Wed, 09 Dec 2026 19:01:37 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9H9UEg3135482
 for <qemu-riscv@nongnu.org>; Thu, 10 Dec 2026 00:01:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=qcppdkim1; bh=VVkJRRgRZhlDLWa2QEEuM5APge/e7hoMXrs
 0RzvznFE=; b=fzGeMMZvHGr9/R8h03dNB4mlfxfR9LMw8W7u0QLfPbmV4+DNbdQ
 6WKNQaEtPsUrI3CdMWCDUnnqjL0ejChEeZCddc48+c2NA33f7N4zh7xLwbUqGl1l
 m82COOdNizTikXMbeCZV/Z8OkBlLHrdL++dkdKQkK12R36pXaawB6e7wL2xYDIEt
 EhZoVqroFofq2VN4FN2t+vxkqQ6Mh8gf86BpRrh1HalgPL8/zLXQr+JXOMM2SkZp
 JPx0oghWe4H4cKs2bMtkLYRgwfyg1Zsg1XUZD6dSuLtyxa5pLdENS4cEDVGrRS6R
 gcmMmaJgrHAZqxHitS4Z2yfpx25QTn1rj+A==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb521hkv-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Thu, 10 Dec 2026 00:01:25 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id
 6a1803df08f44-923d5f78210so629006d6.2
 for <qemu-riscv@nongnu.org>; Wed, 09 Dec 2026 16:01:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796860885; x=1797465685; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=VVkJRRgRZhlDLWa2QEEuM5APge/e7hoMXrs0RzvznFE=;
 b=Ksbbd1wOnJ8bJycANp/pQPpHuIzdE7rdAcZmCxy25gIKLmoTe9UOd54bSS11iry+Lb
 fUSGixK6Ec9j6Devvx6uuR+q0jYf4Uzy+cZ+3jTFHPEIlY9itr5Yb9LdiaLEf6kr6Vpj
 7H8lDC5FpJXXGTJgy1VwJu/lUVVrvwY4HAtnmLgJH6tVEODWGQpYPq4n6CU5HDeV6RKg
 knEC6zG1HSbVK/5hjoq2SEEb6TEjnUyacAAwwEEXJNqvj5jZcNYNw4cQyZmfMYT/TSC5
 mFZtpSKNzK4Sk5+OjUHPLE0VvVmt7hfmPEDSklPlVhh60m8/1eJwbu79jqQ7IKBcZhK0
 g9gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796860885; x=1797465685;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VVkJRRgRZhlDLWa2QEEuM5APge/e7hoMXrs0RzvznFE=;
 b=Bb5578WojGelznlvMgNMrGrvY9ZL3CEvl7aXIZR1Qm+iEPyazYoa2WItyR1UoJbLrF
 Zbb5c3ayJFNGJ/1spOIexuNKMCoDgpjVuZN9tlJ+2D5ESVD4fcJnACBPJOTv7Hh61SSC
 BHc/O7FJBqvhG5hDClw0CPByY8u39A9z7xneAjHU7iuPVf2L7bPwbTX7KI4X7lwSHyvZ
 kCby7JET5inLz+Mhk/irNrMs3RYYfme/PZaNojy4Q6PAAXq7qb9lelaAed/qcfB+orhP
 Wo73iF0/EbGBYXPPmnfrLQXQyuLAZUCzeMSlLyGQgDDr0jbrqwGUr4rpGzAoVAZKnH0w
 /n7g==
X-Gm-Message-State: AB4q+uEfHeDRuNV1hwQXY2AIaHiSBwE8wDDRXbxGQj7+8ZN5rk8uSIyE
 tFKEeBAdU1haEFsm3KmYRxbe+hiw5nj2YMLIybQhkHOr/0+dS4s5jeqG6u0ggB9Vu7vVpTP3G8x
 Zn2eSK6kT5uKAc11oJb+hfFaT2+L0to8+3SrSHKGHDjHAiitPvTNnMi6Z2A==
X-Gm-Gg: AZFdTZdlQFScV2grtFnvVmzw+ZsixkGHrhk9y4oYq66zWDkBQmYevCYqzzGXBY8jLIk
 vZpDDiRsUHgkX3dtmhWIZDb12ExdAe/gUhsZu2WTNAxFsEArBYxFreXj5krLbv5VTWCfjdMPCGT
 zDzOOWyJpC6BAB7QfElES2nLms/EITV248A231l1vIipHF7fwZ3HeAqCeO9u7CKxZF0B1FeJxh3
 kZW7FfVu6UOCLMnwa7zctX8u4VqaB9sEfKDkml9w2xIuV5edbrDcmrMZqD8zTC8cgv8JYIT3vuM
 ZeEm19yqspSQzysJ9fzc9QobGNh3z5/wl/ryH8Ji5aFp1z1HIdTxRvE7puX8SjBFy5ur674qvOp
 8WqVwdjs3jo7gdfH69CV2znljBMIqyClYJ7lGfB5eYdh5rAX81BfGpMjdbEn911dPKFFSrb+sDt
 HDn+3dk9uCddE=
X-Received: by 2002:a05:6214:8408:b0:923:c545:aa48 with SMTP id
 6a1803df08f44-923c545aab8mr46267686d6.12.1796860884517; 
 Wed, 09 Dec 2026 16:01:24 -0800 (PST)
X-Received: by 2002:a05:6214:8408:b0:923:c545:aa48 with SMTP id
 6a1803df08f44-923c545aab8mr46267236d6.12.1796860883940; 
 Wed, 09 Dec 2026 16:01:23 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com ([152.250.131.216])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-923c3027d55sm29238246d6.5.2026.12.09.16.01.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 16:01:23 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Subject: [PATCH 00/12] target/riscv: Gitlab fixes super pack 2.0
Date: Wed,  9 Dec 2026 21:01:06 -0300
Message-ID: <20261210000118.1212-1-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 70pU4PDtbkWoiU-KZAt5Q5pVA1lm2v1f
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA5MSBTYWx0ZWRfXwZdd80ldk511
 gFG+/7Y2P0ZcJODZ3AbbKKym/w5d3eHGzTsyHec8m+Ghz/iOb+6Btb+pdqEw61IW+TgR/JRzeql
 zK+xRHuXTiB6jCqGkARdbPEz5CSQyVQg4OifPFMlOvWkwD6Ge8b7f0ElnWez494mGxjNw17692m
 Coyow32fwNYxwVFiUv9wPcJQw9a1GAetWplgNNapoQTuvb7cTvYBoTNvkm27x9L42yETmvcHh5J
 cd0cKO42MKWgIanAFtSB1o7uZe0yEh1Dwle4E3Clkhlm0ibV11RUVczZ325r31AoK/3O7N09h9L
 EmLsmg1qNzJRU2i8YFxFiMzheCP0XS0feabtvKUh6kCkmNSruAypAyiUr8aNTjY7vZfTPEkT2ye
 GqMkLW1crH+9QE5bt1W157Nw4+b5VHqLd13Vzr/2d7LfEEX3ThquMfEfP5JQQDX0GVQv6bgU70A
 ve1hk51F5InHTSDo2JQ==
X-Proofpoint-ORIG-GUID: 70pU4PDtbkWoiU-KZAt5Q5pVA1lm2v1f
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b19ebd5 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=wX2dV7Am6Ph+F2OxIKrMVQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=p0WdMEafAAAA:8
 a=vG0VEwXiun-x23e7nKwA:9 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA5MSBTYWx0ZWRfX94bUqix+/eIJ
 4SMTHQCgKUFXPBTOppmVYCOn6Ybi/LOd7SWXMNzObZxTsXrkmsgDqu86oOF3ge/rRnXsGAIoFkC
 +FHQr4X9xSJSwnItivoBkP+2r5PvL3U=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090091
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

In this fixes collection we're handling the following issues:

https://gitlab.com/qemu-project/qemu/-/work_items/4953
https://gitlab.com/qemu-project/qemu/-/work_items/4954
https://gitlab.com/qemu-project/qemu/-/work_items/4965
https://gitlab.com/qemu-project/qemu/-/work_items/4955
https://gitlab.com/qemu-project/qemu/-/work_items/4813
https://gitlab.com/qemu-project/qemu/-/work_items/4594
https://gitlab.com/qemu-project/qemu/-/work_items/4951
https://gitlab.com/qemu-project/qemu/-/work_items/4815
https://gitlab.com/qemu-project/qemu/-/work_items/4684

The reason I'm sending a fix pack instead of standalone fixes is that the
standalone fixes tend to trip on each other if applied separately.  I
think this is a more convenient way of absorving a huge fix volley in
the tree.

Bugs were fixed in no particular order, although this time I tried to
focus on issues in cpu_helper.c that were hitting the same code area.

I made use of the brand new "AI-used-for: tests" trailing in a couple of
patches.  The reproducers of some of these bugs are too annoying to
adapt/reproduce by hand.

Patches based on alistair/riscv-to-apply.next.

Daniel Henrique Barboza (12):
  target/riscv/csr.c: make htinst writable
  target/riscv: do not write hstatus WPRI bits
  target/riscv/pmp.c: move pmpaddr read masking to pmpaddr_csr_read()
  target/riscv/tcg/pmp.c: mask WARL zero bits in pmpaddr_csr_write()
  target/riscv: remove fault_pte_addr from get_physical_address()
  target/riscv: do not set guest_phys_addr_fault outside of
    get_physical_address()
  target/riscv: clear first_stage_error flag in second stage start
  target/riscv/tcg/cpu_helper.c: set write_gva for EXCP_BREAKPOINT
  target/riscv/tcg: use 'write_gva' to write mstatus.GVA
  target/riscv/tcg: do not change hstatus/htinval/htinst in VS-mode
    traps
  target/riscv/tcg: check HENVCFG_(ADUE|PBMTE) for HLV and friends
  target/riscv: accept zfh and zvfh for fli.h

 target/riscv/cpu_bits.h                       |  11 +-
 target/riscv/tcg/cpu_helper.c                 |  72 +++++-----
 target/riscv/tcg/csr.c                        |  30 ++--
 target/riscv/tcg/insn_trans/trans_rvzfa.c.inc |   6 +-
 target/riscv/tcg/pmp.c                        |  34 ++++-
 tests/tcg/riscv64/system/meson.build          |  50 +++++++
 tests/tcg/riscv64/test-fli.S                  |  89 ++++++++++++
 tests/tcg/riscv64/test-hlv-henvcfg-adue.S     | 113 +++++++++++++++
 tests/tcg/riscv64/test-hs-csrs-vs-trap.S      | 129 ++++++++++++++++++
 tests/tcg/riscv64/test-hstatus-gva-ebreak.S   |  84 ++++++++++++
 tests/tcg/riscv64/test-hstatus-wpri.S         |  53 +++++++
 tests/tcg/riscv64/test-htinst-w.S             |  54 ++++++++
 tests/tcg/riscv64/test-htval-zero.S           | 114 ++++++++++++++++
 tests/tcg/riscv64/test-mstatus-gva-hlv.S      |  91 ++++++++++++
 tests/tcg/riscv64/test-mstatus-gva-illegal.S  | 113 +++++++++++++++
 tests/tcg/riscv64/test-pmpaddr-reserved.S     |  72 ++++++++++
 16 files changed, 1058 insertions(+), 57 deletions(-)
 create mode 100644 tests/tcg/riscv64/test-fli.S
 create mode 100644 tests/tcg/riscv64/test-hlv-henvcfg-adue.S
 create mode 100644 tests/tcg/riscv64/test-hs-csrs-vs-trap.S
 create mode 100644 tests/tcg/riscv64/test-hstatus-gva-ebreak.S
 create mode 100644 tests/tcg/riscv64/test-hstatus-wpri.S
 create mode 100644 tests/tcg/riscv64/test-htinst-w.S
 create mode 100644 tests/tcg/riscv64/test-htval-zero.S
 create mode 100644 tests/tcg/riscv64/test-mstatus-gva-hlv.S
 create mode 100644 tests/tcg/riscv64/test-mstatus-gva-illegal.S
 create mode 100644 tests/tcg/riscv64/test-pmpaddr-reserved.S

-- 
2.43.0


