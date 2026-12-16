Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1D87606A33C
	for <qemu-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 20:46:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=n3pUtAb1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xdvsN-0007vo-A7; Wed, 16 Dec 2026 15:45:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tgamblin@baylibre.com>)
 id 1xdvsI-0007uV-Ke
 for qemu-riscv@nongnu.org; Wed, 16 Dec 2026 15:45:22 -0500
Received: from mail-qk1-x732.google.com ([2607:f8b0:4864:20::732])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <tgamblin@baylibre.com>)
 id 1xdvsG-0001BB-8c
 for qemu-riscv@nongnu.org; Wed, 16 Dec 2026 15:45:22 -0500
Received: by mail-qk1-x732.google.com with SMTP id
 af79cd13be357-94965745d92so7856185a.2
 for <qemu-riscv@nongnu.org>; Wed, 16 Dec 2026 12:45:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797453918; x=1798058718; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tbYWiiR2KVMFdwy+JsgaawC0xVG2ov50rJBe8ATYr5M=;
 b=n3pUtAb1aNjlDHJRPBbgvA5sdkmQt6l2eTccElrlmumRIsrF9hyhmERTpIo9Dxq5G4
 x/WNpkiw2riBlReaBa5OLDN1yibNhuqR3tSu5WIWKfYqKUzJhxZXNKKC2lmaIeP+Bics
 kk9Bg3Yo7xq++WM3AbZjDhqAPR43sximeMFN1T8x5J6k+gpOOwFm9fKtNYTjXYx5xcYK
 FXnY33QYpzquBjx0TGPvKpOdH6d81SAWwNLFoYHIY5GykpW1x6Y6SGCw58774AWPZQ5b
 o99rcTHV31U8Iz1FS2zSyv48v6+PrwbpUcZv3d3UQqp66kmRNZIgUISWBZ01OBNEyzRN
 Vhhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797453918; x=1798058718;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=tbYWiiR2KVMFdwy+JsgaawC0xVG2ov50rJBe8ATYr5M=;
 b=i2CokYRZz2zTpRiayieMhMCn48FJEJ44OnnnYztf9/N4G+AbrVrPM+Fj+yzZ2CkL6Z
 p8fnHpCvktsApLmHeFBscTLhydJuMebuUkqBGgRecIBnxIW/Rs0kqMyHqEbbqAGP3guz
 davdQACRYHIHR7EieWnhNLaXbRuCEsPLbaR4VDHISYGaBMOcRh/f8XXgMRNR/b3dm2DX
 KIGhoCLbR//h+TH/sAjX1OMErzW9Y3lhBJRoGXGEXUcZPI1l87Ykg4tkbzoGqScbhTyY
 py3TWFowTgxpnMVi4ZI9NCLKf75fGM3FWLo3qCrjhwWGN78buHzoOd09B9Aep8dqLorW
 voqQ==
X-Forwarded-Encrypted: i=1;
 AL+hErG7wI+x/89F7Z98qvmAY2IVt3eB8XcHSez3UJL01h1WfxPSK/iD8fI3OBpHsk13zo91pa4E+O8XsItO@nongnu.org
X-Gm-Message-State: AB4q+uFNQrnL1oJRC+lWnVexUTf96odWZV2R+QfvktaPqmsI0UNiA08C
 H9Rb92+/RGDTtB4FGLHCqAo1QTbDZ5m9xihxu0lqHPinwDeZdcDu41BQQoCLaYeB8MXeXRYcL4k
 cEPmlGHk=
X-Gm-Gg: AZFdTZcd2p3Pcp2dzXAur//4fzVOmizgszoHn30Nf5yjpCDAanMi0Fvu4TQc8mT+d9m
 V8yhH2DcNxlcnDLURhkVvzOXOh64Uv1kh9VCPMTsXavw/d2KWKsCssYK1fGLc26yrT0sHLNsOXx
 QEuykuTGTpqFVoQP1fev14s9nwMBck0iXzLWJVdAdEnjIVuaUdmysPBo2x8Z1cTf46kje8bt8h2
 CbsWG+nC9qcrovUowgKnvqFFaIBCaNWV5Kr+JftX5Zl/f5Sn6JBD2t1An8Am1+XtwE1cok8rmst
 kJMrDAgvdKTCEpBpuf6ql+ASNiOKtl+986GEeSWO0jwuOX9VgsISTkWISu3hpeqtzHnz2ea1sdp
 qCKXpokd6BLO3GAw7KGkN+uHncLj2pYvkGeUOfe0+CNXOrcsRN0s0lRHRVVgPoMHosqkxQO4onl
 fmdpN8s8UnrjCOR0cyGZnSVNXNBgGKtctX3vlT5/dMZXjZAiRWWYZrhiA5NpwEy+yaHz61WXLf+
 kL6wvUF2qERV66Lej/et9UOFhrquTE8P9G4N93E/NDKGwPR7fn953coEgJE3i8JGG8gQY5iDTwi
 xuHdBOfKbxrL15rggRzIFd1sYimNTbAdRBDWeiWnYM6oHhBQuxg5RoscGxmd3vXcD2ra7eTOPH0
 OKKLrcK34EItkMmMaKkQX
X-Received: by 2002:a05:620a:1713:b0:94b:989:bde2 with SMTP id
 af79cd13be357-94d48a87f17mr801713285a.31.1797453918431; 
 Wed, 16 Dec 2026 12:45:18 -0800 (PST)
Received: from [192.168.40.230] ([2001:1970:3847:e000:1977:be2f:4a71:2892])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9243586fee6sm27045136d6.42.2026.12.16.12.45.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 12:45:17 -0800 (PST)
From: Trevor Gamblin <tgamblin@baylibre.com>
Date: Wed, 16 Dec 2026 15:44:24 -0500
Subject: [PATCH v4 2/3] target/riscv: extract check_sfence_vma() from
 tlb_flush helper
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-riscv_tlb_page_flush-v4-2-4b5ace4c4658@baylibre.com>
References: <20261216-riscv_tlb_page_flush-v4-0-4b5ace4c4658@baylibre.com>
In-Reply-To: <20261216-riscv_tlb_page_flush-v4-0-4b5ace4c4658@baylibre.com>
To: qemu-devel@nongnu.org
Cc: Trevor Gamblin <tgamblin@baylibre.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1797453906; l=1856;
 i=tgamblin@baylibre.com; h=from:subject:message-id;
 bh=IR6FPbhxcav0nMpp5tkB6RvcVncLzZR42XXUHLT3mqk=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgUcqXz03EQCLmeMcFWHJ02d0VYeV6z
 Ttk+yGZStDiR14AAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QMc12GB+EJ7nms/XHHHrXp7pirmeXd8XDUw70yzQ8g6UPO8GrHPYO7BGPv6qvLOmb3ZZTOTf8+J
 pS3togC4oRQo=
X-Developer-Key: i=tgamblin@baylibre.com; a=openssh;
 fpr=SHA256:s+VaJcD7eTAm/Hi9cl2BGATus4b9m4IlclRWXnHE1xI
Received-SPF: pass client-ip=2607:f8b0:4864:20::732;
 envelope-from=tgamblin@baylibre.com; helo=mail-qk1-x732.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Create a new function to encapsulate the privilege/hypervisor checks
performed inside the tlb_flush helper. The idea is to pass GETPC() as an
argument directly to it inside the helper function. We'll use this
function in the following patch for the new tlb_flush_page helper.

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Signed-off-by: Trevor Gamblin <tgamblin@baylibre.com>
---
 target/riscv/tcg/op_helper.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/target/riscv/tcg/op_helper.c b/target/riscv/tcg/op_helper.c
index f9c79fe6b9..43192969d4 100644
--- a/target/riscv/tcg/op_helper.c
+++ b/target/riscv/tcg/op_helper.c
@@ -660,21 +660,25 @@ void HELPER(wrs_nto)(CPURISCVState *env)
     }
 }
 
-void HELPER(tlb_flush)(CPURISCVState *env)
+static void check_sfence_vma(CPURISCVState *env, uintptr_t ra)
 {
-    CPUState *cs = env_cpu(env);
     if (!env->virt_enabled &&
         (env->priv == PRV_U ||
          (env->priv == PRV_S && get_field(env->mstatus, MSTATUS_TVM)))) {
-        riscv_raise_exception(env, RISCV_EXCP_ILLEGAL_INST, GETPC());
+        riscv_raise_exception(env, RISCV_EXCP_ILLEGAL_INST, ra);
     } else if (env->virt_enabled &&
                (env->priv == PRV_U || get_field(env->hstatus, HSTATUS_VTVM))) {
-        riscv_raise_exception(env, RISCV_EXCP_VIRT_INSTRUCTION_FAULT, GETPC());
-    } else {
-        tlb_flush(cs);
+        riscv_raise_exception(env, RISCV_EXCP_VIRT_INSTRUCTION_FAULT, ra);
     }
 }
 
+void HELPER(tlb_flush)(CPURISCVState *env)
+{
+    CPUState *cs = env_cpu(env);
+    check_sfence_vma(env, GETPC());
+    tlb_flush(cs);
+}
+
 void HELPER(tlb_flush_all)(CPURISCVState *env)
 {
     CPUState *cs = env_cpu(env);

-- 
2.56.1


