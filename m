Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2752606A31D
	for <qemu-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 22:36:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L5k5Aflz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QqkIcK0c
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xdb8Q-0007V3-MJ; Tue, 15 Dec 2026 17:36:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdb8J-0007U5-Bd
 for qemu-riscv@nongnu.org; Tue, 15 Dec 2026 17:36:32 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdb8H-00031T-7n
 for qemu-riscv@nongnu.org; Tue, 15 Dec 2026 17:36:31 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFLGgkZ1982882
 for <qemu-riscv@nongnu.org>; Tue, 15 Dec 2026 22:36:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=huWJn2hOEgAZuAfa8Uu2fl
 xXE1jBOzCVO769DBKRrFw=; b=L5k5AflziUALadNbyYG4TGTDhGACLwSxanD4tK
 BeBkOhybz5NFG+BZD5JOL42Ri1siCmnWp5CwZFs6pFt0UOpJXi+T/sTjLFA6ZDnQ
 MGg6MB6ngIrk2Mb/jkxKiz+/1sVON1VBL4C90MLUMIBQprT9+1aQazSN1QQpEERZ
 xVEFyvuFGsZhZ/ezmL/R6jralT5f18rIpujb+3MQXZcIsqpD5Ff0l3b64KhCk7L+
 RpwVRs1/oUFx1fLnxLw+tYratDbC7TDS+9NOjr38C6qQbvTsmGgYfegI8jl7wJhv
 c2L1f2HuFYVwpLyAk9diiPJvbPLwdSS++ZjZaJf0dWyWTuPQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0c5yu-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Tue, 15 Dec 2026 22:36:26 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-55d53d0bd3dso18236711cf.1
 for <qemu-riscv@nongnu.org>; Tue, 15 Dec 2026 14:36:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797374186; x=1797978986; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=huWJn2hOEgAZuAfa8Uu2flxXE1jBOzCVO769DBKRrFw=;
 b=QqkIcK0cI6Cunnqih13/nle4rahqGaPx651X7k/ufmyV9wKP1qNS1UuxJ0D+mcsfMF
 41HI+f5YvFMjdsjzjQpdTE2GcZE5JsUklLChOCGjTfJ9Vcics6Z8m6a+NV/TswopkVjv
 4wrLeiNLUYAKCFdFdWLRxFdAAxxplg2BKNytdgQEUa5dD5oikgVQrU8Nz1wsWlkLsMdz
 WUGEeLu8LV9GTA5Pu1xVBOpAiY2B8xWZV0/XnKpKz4apgZrsacKjT+IXiaiJPBH+9SEK
 XUs1qPLSs40ypPtxXZnpEJIJnKeic686MYye25f1UpNAsJkmRNhPOq//+M5Uueyhd07A
 Hnzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797374186; x=1797978986;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=huWJn2hOEgAZuAfa8Uu2flxXE1jBOzCVO769DBKRrFw=;
 b=1yB3QwanVQsE3S+gzcTcchnek41HKNrDXkFaFbPyNV8Pz1R+JNaxC/4PH+dq7LnFtl
 Vr134y1DUvfHc0ulyp7Bc8xBmEjW320Qzyv+yHXDTzuMLGqFQmtx0osxSPF9VofybF9P
 6/v2NemiRaF1yUJznokVXM/bF+i7enHkcPeD8+8rEQm8hJ0IIWIYg49U3lkVumtiAiyF
 Pwivu4fH0ff61XoV5CMvTEDHIBGzeOSEamF5OljP/6k++4wEBr6x/1y9F+9x1kYai9g3
 4LvPfHlHPeXZqOhB9wxr/D+QWhywCvHLDpnLykJQt8xlMOVt3mRQDDu4LM1+KS4w5bcn
 ngqg==
X-Forwarded-Encrypted: i=1;
 AL+hErHTFFiT3ZxM/QfPqLY3ZNKa+fc3OS2cqOizsd4UCFu+/RjdhkzEPVyOKzKkuMsjnlINSQW4gBOgOIIG@nongnu.org
X-Gm-Message-State: AB4q+uGN035vVI/1ZrvkZH6a8Xm9NcCDpb+/JlvuJss0Z68yEDbLgt6a
 54BLkecQzo6L+h4GeTBbQpbGIi98xuCj5+dhOCIFam2JJynCldWNMQFfPp3ROgDw78laEcNWfIa
 hLUiIjSpo7do5F6UE9nqti9jC6iLxAkxKm/bi5S0HKkIlIr4FMuwADvQJ8Q==
X-Gm-Gg: AZFdTZeyEr/ISztI5OpUyqxUDpPxnhucVHdkfFW0X6nd+/Q3CBSul6qKA2K3rHMNLJ1
 V1eKP/PO07KOBWTBtBkmvvpxr9RZ8SGcnbVgMU53AsvtBDjRvM7bzZaMlL9/3nzBS+cg5MQO9vL
 okvy1oWsM5N6yHkVxFu82ZVU1ra34CqwZBW/lcYlVOJ+N/Z3h7bpHUQu2I8cgDINjdtzgXMn82U
 8yq/FX8jiflyJ/eASMI7eCbE619vjtpQxpTZcuxKAbKY+W0q/rVf21ywullGjE34BrbyA+PQvmJ
 Ho4yvrA3TDBsvac3c+WtRa7042/GRxpSGUXhSSlXBT2XXAPcahNTt0MUAmNn0VDUGKLkTJjETIT
 KBhNT+D0H9y3y3EnMoSPcteyXhGhAyGsKOICQO27Z8l99fLTwYXjVCfaBw78K9NK5xjK0OWoYE9
 r+8zINAWMpfEuxjXYv3S9EXuhF
X-Received: by 2002:a05:622a:30c:b0:560:1fe9:3fc5 with SMTP id
 d75a77b69052e-5603fdc6105mr2637941cf.11.1797374185685; 
 Tue, 15 Dec 2026 14:36:25 -0800 (PST)
X-Received: by 2002:a05:622a:30c:b0:560:1fe9:3fc5 with SMTP id
 d75a77b69052e-5603fdc6105mr2637661cf.11.1797374185162; 
 Tue, 15 Dec 2026 14:36:25 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfc2144sm72883775e9.8.2026.12.15.14.36.23
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 14:36:24 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Alistair Francis <alistair.francis@wdc.com>, qemu-riscv@nongnu.org,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Chao Liu <chao.liu@processmission.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Weiwei Li <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH] target/riscv: Use host carry-less multiply for Zvbc helpers
Date: Tue, 15 Dec 2026 23:36:22 +0100
Message-ID: <20261215223623.296-1-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfX6pTVTasyKKYH
 EyjGOrz1wCFlwl9StunLoQX0p/LPRbsc98ZTjwOlPDDuv1aFzWu4Z73Leo2ZxY5CaQMy/ApcmR1
 2mCLMwjQuY5S3ZN4b3WKEIjYT/hYlVrhYBcS0Lxa2nN3jhc6E6b6Y8n4zCmtoIynxwBWlZ/n8dr
 QoPbVP/p5cMEYUGDLrrCS1ZBzLenDfdy0O8Szelhglw/9pElHl54NswR79IgZMD9bjmL7JnsKtu
 98nI/TmhMhK7Hzl2FFNYNk/I2aSJZGO2XMgoIFJ7iatHr1dhyiAY8rHqwe3mut9o9vN55l0cAja
 IjrpWsidfeUw+wU/Jb1f+56brz8nIjw7paKsLlQ12kIay9oTUJ8VMkyq78VyfCOwDdTL20Z6G/J
 rOzy0Ad2Lx4yR0U0bxo5bK1+LX3Xqy++bRuLZaU8xdxrvlFiB+jzs8vFZsLtH4TE/86Fl6RWNIG
 Z7fmHhszUhPw+keLE6w==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b21c0ea cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=3G_zmSyvHGMI6PF1Z7cA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfX/TPFXvrIfujC
 tF/XLinnaG0hlwsi6sav7Ccw13OpNqMq8BwtE66TyNAg19cYRPHMbhjqd9klSGTpcKFUsIOsrYN
 CvoPCCIpTJEuZY3D2cT6jYkOMIQrlSc=
X-Proofpoint-ORIG-GUID: MjKkCC7LxUfia-OqK8DJblKp0sMau2WN
X-Proofpoint-GUID: MjKkCC7LxUfia-OqK8DJblKp0sMau2WN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150090
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use clmul_64() for vclmul[h].{vv,vx} when the host has carry-less
multiply instructions. Otherwise keep the single-half loops:
clmul_64_gen() computes both halves and is slower.

Note: HAVE_CLMUL_ACCEL is evaluated twice, but the compiler merges
the two; the outer one only selects the cheaper single-half software
fallback.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 target/riscv/tcg/vcrypto_helper.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/target/riscv/tcg/vcrypto_helper.c b/target/riscv/tcg/vcrypto_helper.c
index 9a0d9b4f536b..5136ed022251 100644
--- a/target/riscv/tcg/vcrypto_helper.c
+++ b/target/riscv/tcg/vcrypto_helper.c
@@ -24,6 +24,7 @@
 #include "cpu.h"
 #include "crypto/aes.h"
 #include "crypto/aes-round.h"
+#include "crypto/clmul.h"
 #include "crypto/sm4.h"
 #include "exec/memop.h"
 #include "exec/helper-proto.h"
@@ -33,6 +34,10 @@
 static uint64_t clmul64(uint64_t y, uint64_t x)
 {
     uint64_t result = 0;
+
+    if (HAVE_CLMUL_ACCEL) {
+        return int128_getlo(clmul_64(y, x));
+    }
     for (int j = 63; j >= 0; j--) {
         if ((y >> j) & 1) {
             result ^= (x << j);
@@ -44,6 +49,10 @@ static uint64_t clmul64(uint64_t y, uint64_t x)
 static uint64_t clmulh64(uint64_t y, uint64_t x)
 {
     uint64_t result = 0;
+
+    if (HAVE_CLMUL_ACCEL) {
+        return int128_gethi(clmul_64(y, x));
+    }
     for (int j = 63; j >= 1; j--) {
         if ((y >> j) & 1) {
             result ^= (x >> (64 - j));
-- 
2.55.0


