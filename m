Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 232BF606A682
	for <qemu-riscv@archiver.kernel.org>; Wed, 30 Dec 2026 00:31:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qP6ga7ay
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xihaQ-0001iF-1l; Tue, 29 Dec 2026 19:30:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhengxiuyuan3@gmail.com>)
 id 1xiglD-0005NZ-Dz
 for qemu-riscv@nongnu.org; Tue, 29 Dec 2026 18:37:44 -0500
Received: from mail-qt1-x832.google.com ([2607:f8b0:4864:20::832])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <zhengxiuyuan3@gmail.com>)
 id 1xiglA-00060k-J0
 for qemu-riscv@nongnu.org; Tue, 29 Dec 2026 18:37:43 -0500
Received: by mail-qt1-x832.google.com with SMTP id
 d75a77b69052e-55fc7e8596fso71876401cf.0
 for <qemu-riscv@nongnu.org>; Tue, 29 Dec 2026 15:37:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798587459; x=1799192259; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Z1A4dsqgMmXIw347DdlLNuZUiP1cwcAxdQCsauowqbk=;
 b=qP6ga7ay12lcL9bvuB27w9r/bT/lGPgwVu2My6uYkgSi3Ouei/a1OqjFmvtzp88be0
 PQx+5Xk/mo6uayVuLYjObnbFvYmNwlro4aKudjyaf8VpFZ8pFZrL7GwxjAjk53eW9Wpz
 1zKcJMrK68NjDMvU7j6CoyK7vqOVUqmfxyw+sl95sMHtmoqcVNas+Gjoz5Sk3xz0HAfH
 vb+xxizUeSySIFu8hCWrLtj27bYxunjVT4duJKjnF/lyoR6JOMVOw8EO1zQKqUOLf0fH
 UM8GT3rjPIZDPv6Avb8SZKAZ4NpxVYIMCvpMYvlV2nZKAbcbDgbf+O837m8Sui8LDMTg
 jf9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798587459; x=1799192259;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Z1A4dsqgMmXIw347DdlLNuZUiP1cwcAxdQCsauowqbk=;
 b=TYwc+sFA3alzGWmmxa4hubCuiqDYhgYHdiSToAK4fcgGnRFYl9S5H/huG9+fcm6WCV
 25OMHnpO92s61vBqWomfgvOBBlwxAbJTbdTVSD+pDcuqeQn8hxpum/Lh8b3/gra2dNQ+
 C0vsIU1wvRqZmTOk2O1MdooJUGgF6n5PRs3HAHaxJRT1NslBwWBfKe6NhUkBCW6A1DqC
 WMSXdGlz9elVFjzcYV4wUmND3/flIpRXCifkntnF/epqC1/t4Ni1RKS74AG5au5etbmm
 +TKsprMspEgHiOyoi2VtbBaXUKTQ4MGsjNyvgdF31W8kQtzTlFPeZa8SFmLz6jNnwnq5
 Gx0Q==
X-Forwarded-Encrypted: i=1;
 AL+hErEDPVxdbcamXc2NWJ41mrVEEIHhhBFH5PP4+mqvPYkYbkGDXdGyd7ygnkOBPoQuM+/j2M9nmVkcscBY@nongnu.org
X-Gm-Message-State: AB4q+uFGOpNW+oobgh4TZUJ5pX4n5PwLxp/BTbOTrS7BvlJKZKbmrXYJ
 969HYq/Xv02B1SC4r2HrjxV0TtoNuFwEXsoMgsEmLdloB9uBb3lB6MZbsIpjygUMbqw=
X-Gm-Gg: AZFdTZcd+or90t8NnwZ5bHlxXowYiON6PaifUodA3rkXtZRfBAw5J9JVPiqNgT5ZRdq
 17F/J1CAGQPHr07I6J+qEMTKQgheZ9H9ZJVI9GmscGL4RyMgsKaxbuDcOEJQjrBBYhpXnDbM/CD
 27rPILzMZR9WutoWDNSEFMQqV7r+Ec3CZR1F9x/adjMSxDSa9lyr8GweSLiKU7qm6R7YvXTPZA0
 IC8E2WciC4WdgrX/whpTcOnFWQwcQISJBk9P32mwTQ/17KdFPs3NpELFwOFU1BArvxWHnChwTbk
 2EfBOQR/OA8x5SJ66G8zTMSYmx8kfE1o2+m1qVisjJ4BboOspG9KucQJi5NXoQqbnqyKBd/Z/Aq
 jr4OvApkErtWdveRBDgxUU9zV8BQf9IfsVwcMNS2Pk8Ib/+tb5YDTM1T1iFNqyhuMYPHNUKmXII
 mBi544SMTE6alF4pbSjD6SpH4mNxGzBGlfllAqZMXMe3OYZop3F/Ih5AFb47C7CKuK6DmOrLoAN
 D7OX18HquC/bcpyQFFM23TScd7pnubPH4dl1YHjHLJNuTVQblwCjrV393fQhrDIXOTE28gl89kL
 Zb1Qowg3iVKMYKIEjyyaTzGN3susmg6WGIPAnni8J+mCvNzNRQP/RTCMt9JVNOFZSLySdI0Vn/X
 OF1K1C+t27NwSwAXO7thESbvGiEFVYJyJjoqST602JdZh74/oKKkXx2+lIfLacwePukVw9v5Z0T
 yjzDU=
X-Received: by 2002:a05:622a:34a:b0:560:8d2f:6fc9 with SMTP id
 d75a77b69052e-5608f51413cmr378358231cf.74.1798587459008; 
 Tue, 29 Dec 2026 15:37:39 -0800 (PST)
Received: from garret-gcp.us-east4-c.c.peppy-appliance-482116-q3.internal
 (99.74.48.34.bc.googleusercontent.com. [34.48.74.99])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5606a698462sm265122361cf.29.2026.12.29.15.37.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 15:37:38 -0800 (PST)
From: Xiuyuan Zheng <zhengxiuyuan3@gmail.com>
To: qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org,
 qemu-stable@nongnu.org
Subject: [PATCH 1/2] target/riscv: Fix STCE enable check in write_henvcfgh()
Date: Tue, 29 Dec 2026 23:37:12 +0000
Message-ID: <fd2064e8ae26faf1f6d575efef039b9b25c26cc5.1798585424.git.zhengxiuyuan3@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798585424.git.zhengxiuyuan3@gmail.com>
References: <cover.1798585424.git.zhengxiuyuan3@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::832;
 envelope-from=zhengxiuyuan3@gmail.com; helo=mail-qt1-x832.google.com
X-Spam_score_int: -1
X-Spam_score: -0.2
X-Spam_bar: /
X-Spam_report: (-0.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HK_RANDOM_ENVFROM=0.6,
 HK_RANDOM_FROM=0.999, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 29 Dec 2026 19:30:31 -0500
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On RV32, henvcfg.STCE is accessed through bit 31 of henvcfgh,
while HENVCFG_STCE represents bit 63 of the full register.

write_henvcfgh() correctly uses the shifted value valh to detect
STCE changes, but uses the unshifted value val when notifying
riscv_timer_stce_changed(). Consequently, the enable argument is
always false, preventing the VS timer from being armed when STCE
is set.

Use valh for the enable check, consistent with write_menvcfgh().

Fixes: dff5f515409f ("target/riscv: Enable/Disable S/VS-mode Timer when STCE bit is changed")
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5146
Cc: qemu-stable@nongnu.org
AI-used-for: code
Signed-off-by: Xiuyuan Zheng <zhengxiuyuan3@gmail.com>
---
 target/riscv/tcg/csr.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
index c6e63d6..fcb6e21 100644
--- a/target/riscv/tcg/csr.c
+++ b/target/riscv/tcg/csr.c
@@ -3789,7 +3789,7 @@ static RISCVException write_henvcfgh(CPURISCVState *env, int csrno,
     }
 
     if (stce_changed) {
-        riscv_timer_stce_changed(env, false, !!(val & HENVCFG_STCE));
+        riscv_timer_stce_changed(env, false, !!(valh & HENVCFG_STCE));
     }
 
     return RISCV_EXCP_NONE;

