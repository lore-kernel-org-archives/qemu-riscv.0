Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DF71606A336
	for <qemu-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 09:38:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EcwTUsCr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ay9Qw7EZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xgIo1-0002Wb-VD; Wed, 23 Dec 2026 04:38:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgInz-0002Uy-Pr
 for qemu-riscv@nongnu.org; Wed, 23 Dec 2026 04:38:43 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgInw-0001DK-EP
 for qemu-riscv@nongnu.org; Wed, 23 Dec 2026 04:38:43 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BN7pHAZ1864206
 for <qemu-riscv@nongnu.org>; Wed, 23 Dec 2026 09:38:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=X3+YxHF9wkU
 FRws+MX4OjxV3Nbkh7rb5Ypo9iWhjYik=; b=EcwTUsCrQ+4boBBQ+XSxZv8fOIh
 U61i03OwR9pyOcQrA6BlG/FMou7Y7woVod01Fx4gg08MwpcH0hPlSq2xpZ+kM3F/
 w5ZEoedD5uahs/nbAH2IBSfWHx5i4px9xA1oE7/gNVOpgK/8RxIFWNgJC4lFJWOc
 BknDTCdELROjLD35caSe9hr5ZhtXPYC31O2z8bWQ6uK5AT0jucgiPHpTMtbRaP5E
 cRl7sJlCAxNPX8ZyraQeEpQwsNjmYoUjElvN5jCx3JQtPvDuWLQeE7bjQi4vsnBt
 S5Mm5k49jOkJ0FnaUV1ZP0qSOb+L84IM8KeHLLrBR6b0qnNox0RjnbWd8IA==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr0bgad0c-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Wed, 23 Dec 2026 09:38:38 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id
 6a1803df08f44-924912a7277so35878756d6.3
 for <qemu-riscv@nongnu.org>; Wed, 23 Dec 2026 01:38:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798018718; x=1798623518; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=X3+YxHF9wkUFRws+MX4OjxV3Nbkh7rb5Ypo9iWhjYik=;
 b=ay9Qw7EZn1ENmOEXsWO7QgQMFYVnTpxXHcaobS4TiJRQf1q7Rx+uBkmXM5hLvw+AaW
 iU9I9gplyQ+x/ZKBJVi963WaTpjBMD2yvhRGarx7GjeaeOjMBWsfQTNKfqEP6WZcyorB
 HwHyQ47QrM69/BtgVL2gEi4jwQGbOf0IZXGgmCpTxxIBH6aiztLNZ2VF9sMRD0k6MFft
 ykyfCNx5D29ZQ3RuIiyu5gmxJEtoYJElsIWIQU0Nt7Y4cOmfmdhB9u9815CSN+Z2en4S
 wVuovXnXQ2rAgCnEVj7JrG7qE+127M8UQQieVTLo93W+zivZJ6gO/OrMnCqQMISZFj4E
 SQpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798018718; x=1798623518;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=X3+YxHF9wkUFRws+MX4OjxV3Nbkh7rb5Ypo9iWhjYik=;
 b=yUeqPZ+heU04fbu5mMzeK5oh8KZZxPnqxM9OZQN1//Z67f8pKE/ker2xQFblltZ217
 tEta/WIlIeyTqkaXcApRdbHGUi5T/q6BKxsLHy8gtgk8wcLI9s5DuypwmJWjeNtX3aJr
 9L90sEPcVVf8EdcqU0byfN7HTKaj7LcYy0WwnWrbGmSo8VI0KgW42g61upCDO8xetBOW
 ThgzilNDiu3v2jJJtZlF4MjwvACT/jG5cQ3nLQ8NJl17anDUXzHvoE1l4Kzv028ju936
 DKDk/8c9/3rEqByh5k4vSMMkdONm8P8tGZD6HhzqI+JvelO5dT+zqjtIRGmAoslYYUWB
 S+jQ==
X-Gm-Message-State: AB4q+uEgflysEyeDZpiM4rwC3pLHV/flefEf2v59AlA8A3szSywttlHM
 bANhxvEU7S8DAbBkRcTHuYZynxYndyn7xDyFA7K7sMoDRZgi6hRlFyTNztNutIfmwsekb1PVuWC
 4i6qHwl8ibwnkhP2lQtpTD53PlZdCl4xFStmaequKLV4uvRR18tyneKCuZg==
X-Gm-Gg: AZFdTZdLDAykERuAc6ChuNUrLLr8RkUNxPfoBkNumoGjxY04sWqhRAOwyKmkl6k/4w3
 jfmoD+XKDaRo87fU3v0g+atISwkwpOXGOTD3tTuCm4Hxhi8my4mQ/QJsotuSReFCDmlGCJCIeP2
 qtu8Idx6sjycuiHv2Dyz4c3B8fkCR4/v5gQtYosHRZp8ILvmnEUjQC0S7iTfWYDaj5l14nsXTql
 K35yoEsD9SwEg/CJQEnxSae3x4HlS9I+iGN48Os6f39ZWMhH6f7yL3B+Tb6tVYDnQzxCd7Muy9m
 bQEWtPKM2pDbS+NlBIgwSnuHLTYcjN9jTjmx9MZwul+Nj2AR9m/32uajfz0WQ+SfFZxFqQx3qNF
 lizLdBIQjVqRBAYegX4G/L04e3WifE3ffLo66Fbsg773bUtpPq2CH3n7TWascZCet0ytqipq/T+
 qR8Qt19s1wRtT5VqnwlBo=
X-Received: by 2002:a05:620a:40ce:b0:94c:dc76:b59c with SMTP id
 af79cd13be357-95627c1eceemr924364485a.6.1798018717831; 
 Wed, 23 Dec 2026 01:38:37 -0800 (PST)
X-Received: by 2002:a05:620a:40ce:b0:94c:dc76:b59c with SMTP id
 af79cd13be357-95627c1eceemr924361685a.6.1798018717389; 
 Wed, 23 Dec 2026 01:38:37 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com ([191.8.109.223])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-951dc34bdb9sm1005054985a.6.2026.12.23.01.38.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 01:38:36 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Juliet Mathis <julietmathis2004@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH 03/12] target/riscv: fix VS-mode sireg access to a counter
 exception
Date: Wed, 23 Dec 2026 06:38:14 -0300
Message-ID: <20261223093824.55556-4-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223093824.55556-1-daniel.barboza@oss.qualcomm.com>
References: <20261223093824.55556-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: Nzr0Xjkt_QSgQZIFlDc3r3M2hf9coyOQ
X-Authority-Analysis: v=2.4 cv=c/0+0h9l c=1 sm=1 tr=0 ts=6b2b969e cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=qIIKOz99e4yQwZhHQXdaRw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=p0WdMEafAAAA:8
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=aHvhx3o7zdVM7PwfczEA:9
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-GUID: Nzr0Xjkt_QSgQZIFlDc3r3M2hf9coyOQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfX+p34b9HE5eSU
 W4MMZclOo0xGP+QqAouAkKHtnHMZWZmtfbNrUqq+mBDrVwmgnZ20bu3tCkkHuxKGYW02aRMpvCH
 9OugftHxWk0gERXkOVE+E3eTOROWM8I=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfX14SPluc1GW3M
 9d8DfMwefEpl92Epv+jUcN6HY7HFh0ECyaAftPrvsjnt4dmFDtnBB8buWjh3MyWb8lcRxRLpW9Z
 M7RYqAo9DhCwQrdac+ocbd7mF/TIS+6S/2rONrocyqzmI/8GwxyArzVb7W+ZtMxGNq/wjmFPN5j
 UXg48hI2kzBdr7rffM3VcIW9rGV1g4M9HVITUk6bLk/42EvN8RTzT9KHYTDE36lrK720zAvmIB1
 ubWd7dYXyV1M+a4bP/OZNOnkePMYMYns6u4Irx4glif3zPrNROVWx202kGlWbkG52ULutN2iDk8
 Y/zySv1B+GT5LWaHXAvEJ8FL9U8zW1LlxJshbq/XAgwSsU/ywYRyar7maUgZhtLHDyp7D+lEGCv
 omcLE4Hx4L3FSPlzTYvFMRJxkDApbvXDWaaYEUiNKWHYACim/qKc7D7u7yrduUJwRx5p/BwFzL1
 ahZhfMWpyZZja4eMENA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230036
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Juliet Mathis <julietmathis2004@gmail.com>

When counter delegation is disabled, the counter range is unimplemented.
Any access to a counter while in VS-mode should raise an illegal
instruction exception.

Any failure to access a register in VS-mode raises a virtual instruction
exception without considering the value of menvcfg.CDE.

Our fix makes the registers unavailable in their CSR predicates instead.
Accesses to vsireg* (and sireg*, which VS-mode reaches through vsireg*)
now raise an illegal instruction exception when menvcfg.CDE = 0 and the
selected index (vsiselect, or siselect outside VS-mode) is within the
counter delegation range. Additionally, had to insert a forward
declaration of xiselect_cd_range() in order to minimize the diff and
ensure functionality.

Fixes: 5e33a2082715 ("target/riscv: Support generic CSR indirect access")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4830
Signed-off-by: Samarth Sarda <samarthsarda@utexas.edu>
Signed-off-by: Dana Coates <elladana.coates@gmail.com>
Signed-off-by: Juliet Mathis <julietmathis2004@gmail.com>
Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
---
 target/riscv/tcg/csr.c | 43 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)

diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
index fd50f067b6..d4a602a71f 100644
--- a/target/riscv/tcg/csr.c
+++ b/target/riscv/tcg/csr.c
@@ -431,21 +431,44 @@ static bool csrind_or_aia_extensions_present(CPURISCVState *env)
     return csrind_extensions_present(env) || aia_extensions_present(env);
 }
 
+/* Forward declaration to minimize diff */
+static bool xiselect_cd_range(uint16_t isel);
+
 static RISCVException csrind_smode(CPURISCVState *env, int csrno)
 {
+    target_ulong isel;
+
     if (!csrind_extensions_present(env)) {
         return RISCV_EXCP_ILLEGAL_INST;
     }
 
+    /* In VS-mode a sireg* access is redirected to vsireg* via vsiselect */
+    isel = env->virt_enabled ? env->vsiselect : env->siselect;
+    if (xiselect_cd_range(isel) && !get_field(env->menvcfg, MENVCFG_CDE)) {
+        return RISCV_EXCP_ILLEGAL_INST;
+    }
+
     return smode(env, csrno);
 }
 
 static RISCVException csrind_or_aia_smode(CPURISCVState *env, int csrno)
 {
+    target_ulong isel;
+
     if (!csrind_or_aia_extensions_present(env)) {
         return RISCV_EXCP_ILLEGAL_INST;
     }
 
+    /* siselect is shared with this predicate: only sireg is affected. */
+    if (csrno == CSR_SIREG) {
+        /* In VS-mode a sireg access is redirected to vsireg via vsiselect */
+        isel = env->virt_enabled ? env->vsiselect : env->siselect;
+        if (xiselect_cd_range(isel) &&
+            !get_field(env->menvcfg, MENVCFG_CDE)) {
+            return RISCV_EXCP_ILLEGAL_INST;
+        }
+    }
+
     return smode(env, csrno);
 }
 
@@ -474,6 +497,15 @@ static RISCVException csrind_hmode(CPURISCVState *env, int csrno)
         return RISCV_EXCP_ILLEGAL_INST;
     }
 
+    /*
+     * menvcfg.CDE = 0 makes the counter range unimplemented, so a
+     * vsireg* access selecting it is an illegal instruction.
+     */
+    if (xiselect_cd_range(env->vsiselect) &&
+        !get_field(env->menvcfg, MENVCFG_CDE)) {
+        return RISCV_EXCP_ILLEGAL_INST;
+    }
+
     return hmode(env, csrno);
 }
 
@@ -483,6 +515,17 @@ static RISCVException csrind_or_aia_hmode(CPURISCVState *env, int csrno)
         return RISCV_EXCP_ILLEGAL_INST;
     }
 
+    /*
+     * vsiselect is shared with this predicate: only vsireg is affected.
+     * With menvcfg.CDE = 0 the counter range is unimplemented, so the
+     * access is an illegal instruction regardless of privilege mode.
+     */
+    if (csrno == CSR_VSIREG &&
+        xiselect_cd_range(env->vsiselect) &&
+        !get_field(env->menvcfg, MENVCFG_CDE)) {
+        return RISCV_EXCP_ILLEGAL_INST;
+    }
+
     return hmode(env, csrno);
 }
 
-- 
2.43.0


