Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C316606A320
	for <qemu-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 16:06:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=HGosN7L/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYQKK-0001ia-0l; Tue, 01 Dec 2026 11:03:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQJx-0000hb-FW
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 11:03:11 -0500
Received: from mail-pl1-x630.google.com ([2607:f8b0:4864:20::630])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQJv-0006Or-Lo
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 11:03:08 -0500
Received: by mail-pl1-x630.google.com with SMTP id
 d9443c01a7336-2f03eeda984so65123345ad.2
 for <qemu-riscv@nongnu.org>; Tue, 01 Dec 2026 08:03:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796140986; x=1796745786; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=13EDeSlqL+uDdFeVdgBxRhVf48/WQPHEtPKc2q+8Kao=;
 b=HGosN7L/5F+1MY4gu2rNROKzKifi4X8ms34+mMo2lv6TC6/83LWDJWoRRk3g5Ij6IB
 kx8oefToL4vvKfhu229IQBAoKcGTWfRHcr+/NnuxoJ/uyqHhCHHIiYLS8EZtPHusxLfa
 MrQ/P9CxJy4bBaXd9CyxRJ/UvRpdsMBqtZQlXLMdXJM92lo7iDYs3cU67xkoxJraaa2O
 W9l1S09gAfPHYu4B6panB6yqtKeO77FwEmB3TAIC2G5bmPCqtIdBJoDlmNoSb/VAhvpP
 LkzsuhFylI1ywiV8Lh85F6UKAB0jUvzDTczG9KOIlwgQgCCXcTbs/Fw4iFO/pAdXtuP2
 wI+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796140986; x=1796745786;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=13EDeSlqL+uDdFeVdgBxRhVf48/WQPHEtPKc2q+8Kao=;
 b=aGtGyXP3pNMjBtqlEPOt3snKFocWAah4ykENkMoZYy1/jytxpl2oPl780s3RvKWiyD
 h9YY2v+zZb4sM/GAsQz41cGVxuPczYSlKkn/rdKnx2ICt8BvIe0HGNtQE3SD7CfQc0ot
 Y0CD7kn9DcBR5XlhYefqVNIPpFWy4a52/mCiYe6xExRY9sPtD2fPCb3LmjX5Rrh7Gdmm
 RbHMZS2RPBgHpMkOPuWPKjE0AyWWX0a3BeoYo/jze76ZGkfBc70dmZiFBN0Id4BoKHXX
 LOfpQQosBU7R42CGVPTGU7GcL+XR7IHSOXlo9nC4/E1mxkXGMOq4yKaXyCZxI+9ovWEj
 5AdQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGBlZdjUZ5BG+o5GXH6rGVhjeJ/ewd7ks/TpswHCSYhT3BxCYnoR/gxOD5vmhevqGL/WHzentAm6t43@nongnu.org
X-Gm-Message-State: APuU4Z9I2bdfXmEN/f47vsNS13RMX4Kz1AfBg9nB26O2MHS/DSQMcv2q
 8xCeuIJXQ8Wpx3WTKb0TKDcACXQGPbnM5FdkAeT2XmLLJB22xOWRYmXvi/RToP62mkY=
X-Gm-Gg: AZFdTZcBbPrj4GeKrBnvUDhMcvYLNFpzysFoi7t0FWpB6B7qC9bl8++1XC9T2miVDp9
 562Us70n/FdAk0rYiPkVPYUO/fOI8hxf0gClpucZyuJLaEaOavHjLZ4E0GDjVJOlUmz2top0uSe
 n3jgsH0ZtF93j8m88fxUxQkBk6PCCS/Qc/fn0vxCg0tVE507aaV68o/wvh1mM2On0Kuf8jCRJaa
 YLqvXEaERwIYNmaJM2sgtSGXso63Fvl9llMVvHUy/XUvpg3eVF4R4nymdi4WLZb79JzOgMPCJji
 WdhrXHDh8lI3vRB4RD+sSlj2ghAhaNuyNyZSzjashlO1dKZvrlHRO3Nbkh5qCbGSolsLRlNO2RU
 Ab/p9CKzpYsDLhG/iIdneO/tkm1qLkTk2HDEz33UZmSz4bCMpejHQdRXM34EX6e9gBDYYN9IYG1
 8fOaZRNmMusGxIXNPdipSZE6fPq3YgGuDxOC8Ak0lY5J3nkFCllYCnhiIhLaL9CiBizK4V2u5u+
 7KIZqrgq2rcX7YJ2BFsj4MpkMc/ubEWkCEmdMtL+UmnaNFBrtH0qoKv5T+A4WARlg+1j/SP+75C
 NxBjDwIRVGIYEFgNpcOv1N+ajodwdcRuKSwt8fNm6vcABXbbT6/SeaWRnY7TUbCl4c1xFC7XzzI
 Lyonr3CfBzevcJn/FHtgtHm3v8S7Vn0/qQUVDd07SN+yaRGSNghulWjy2juxOqLgVh565epA9sP
 45GpWzdhW7vB+JhA==
X-Received: by 2002:a17:902:cf0b:b0:2ed:4c7a:31e4 with SMTP id
 d9443c01a7336-2f03ef59365mr378301445ad.1.1796140984772; 
 Tue, 01 Dec 2026 08:03:04 -0800 (PST)
Received: from duncan.localdomain (114-35-142-126.hinet-ip.hinet.net.
 [114.35.142.126]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f08d73dfe0sm149803225ad.69.2026.12.01.08.03.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:03:04 -0800 (PST)
From: Max Chou <max.chou@sifive.com>
To: qemu-devel@nongnu.org,
	qemu-riscv@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <Alistair.Francis@wdc.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Aurelien Jarno <aurelien@aurel32.net>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Weiwei Li <liwei1518@gmail.com>, Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, Max Chou <max.chou@sifive.com>
Subject: [PATCH v1 37/38] disas/riscv: Support Zvfbdota32f extension
Date: Wed,  2 Dec 2026 00:00:57 +0800
Message-ID: <20261201160100.1911581-38-max.chou@sifive.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201160100.1911581-1-max.chou@sifive.com>
References: <20261201160100.1911581-1-max.chou@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::630;
 envelope-from=max.chou@sifive.com; helo=mail-pl1-x630.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Adds support to disassemble Zvfbdota32f instructions.
- vfbdota.vv

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
Tested-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Max Chou <max.chou@sifive.com>
---
 disas/riscv-op.c.inc | 1 +
 disas/riscv.c        | 1 +
 2 files changed, 2 insertions(+)

diff --git a/disas/riscv-op.c.inc b/disas/riscv-op.c.inc
index 58f6ddac35a..779fc26a27c 100644
--- a/disas/riscv-op.c.inc
+++ b/disas/riscv-op.c.inc
@@ -538,6 +538,7 @@ OP(vdivu_vv, "vdivu.vv", rv_codec_v_r, rv_fmt_vd_vs2_vs1_vm)
 OP(vdivu_vx, "vdivu.vx", rv_codec_v_r, rv_fmt_vd_vs2_rs1_vm)
 OP(vfadd_vf, "vfadd.vf", rv_codec_v_r, rv_fmt_vd_vs2_fs1_vm)
 OP(vfadd_vv, "vfadd.vv", rv_codec_v_r, rv_fmt_vd_vs2_vs1_vm)
+OP(vfbdota_vv, "vfbdota.vv", rv_codec_v_r_ci, rv_fmt_vd_vs2_vs1_ci_vm)
 OP(vfclass_v, "vfclass.v", rv_codec_v_r, rv_fmt_vd_vs2_vm)
 OP(vfcvt_f_x_v, "vfcvt.f.x.v", rv_codec_v_r, rv_fmt_vd_vs2_vm)
 OP(vfcvt_f_xu_v, "vfcvt.f.xu.v", rv_codec_v_r, rv_fmt_vd_vs2_vm)
diff --git a/disas/riscv.c b/disas/riscv.c
index a124cbb4bbe..8330ba34a30 100644
--- a/disas/riscv.c
+++ b/disas/riscv.c
@@ -2647,6 +2647,7 @@ static const rv_opcode_data *decode_inst_opcode(rv_decode *dec, rv_isa isa)
                 case 36: return &op_vfwdota_vv;
                 case 38: return &op_vfqwdota_vv;
                 case 39: return &op_vfqwdota_alt_vv;
+                case 43: return &op_vfbdota_vv;
                 case 44: return &op_vfwbdota_vv;
                 case 46: return &op_vfqwbdota_vv;
                 case 47: return &op_vfqwbdota_alt_vv;
-- 
2.43.0


