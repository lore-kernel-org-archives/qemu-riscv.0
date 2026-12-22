Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45259606A31A
	for <qemu-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 01:25:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=fdB3j+FN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xfocL-0006Jx-Ql; Mon, 21 Dec 2026 20:24:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <portias@tenstorrent.com>)
 id 1xfoc1-0005c3-EG
 for qemu-riscv@nongnu.org; Mon, 21 Dec 2026 20:24:23 -0500
Received: from mail-pl1-x62e.google.com ([2607:f8b0:4864:20::62e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <portias@tenstorrent.com>)
 id 1xfoby-0000jZ-PH
 for qemu-riscv@nongnu.org; Mon, 21 Dec 2026 20:24:20 -0500
Received: by mail-pl1-x62e.google.com with SMTP id
 d9443c01a7336-2f75588e101so262845ad.2
 for <qemu-riscv@nongnu.org>; Mon, 21 Dec 2026 17:24:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797902657; x=1798507457; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=n29DbePpq/dkmAtPtddDvukNrbmOOqh6BgBoP3bniZQ=;
 b=fdB3j+FNvfcpOOYOcJmPOW7kYbmw3XVIWjZ1DzOmTK0iF0cvQoPSZ6UYQN3jO9ueFx
 e6sfMGNS1yu7xI3q0/4pw/uts+dKe61UJm2nXzypIHAc41LHCKiAi9n+S2Sd+VNOQ/ie
 XGGOHNTZCUHI+bakLAvy+MqhExLhvkXVcg9CoX7HYStQ5pNzd6RVjeaEbIXSH++d1JID
 pT5OuA2dmehfuJ0FDwbbaDN+9w0WckiMoodzL+iHvfazuotGuA1e3fPJOrYKx0sL7uZa
 LXjVr3EgHkjVFLtQ25yL7JH7XNyg03E6rIUxuex6mN/4Y8GeiURkuXOSMLA0vEdJR5jK
 VdZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797902657; x=1798507457;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=n29DbePpq/dkmAtPtddDvukNrbmOOqh6BgBoP3bniZQ=;
 b=v02QpT9RZe7YNCeKP2CTfa7mp3dPdABmnrUu5NPcaXiLGVl5KhGBA4gzcdMeIxJfsS
 tr6zr+EKptgz7bZmoaFa2RQ2jQ2unrCduVM6I1LVMwuKKDjJmR/po0yYyonG7aYzmTf8
 GXjSl/wsDGeWviHwPFt3AlNg9BRxt/womE49JXF0nFRRgqWU7t+6Sm3VFjYJnBR3hevf
 tF2VOzzkSpMmh9afKacNiCzPqQABGcCVB4vSMpFhhNdiDwWNcMIihx87VGzpymmPBsqB
 FoUdf142oCtUGgeTk6OZPqgfwW5NvVlVe8g38Jz3CIUBzahDSBV3y50wS3yJsBkT6KEg
 CCPg==
X-Forwarded-Encrypted: i=1;
 AL+hErEM/A3U9pJeXbWE0Mb7FqPoO/6hL1a4P41C8NgvZjpy27hwDUP97Sx+9b+Tv/G+9BF0AElaRT/l4qBt@nongnu.org
X-Gm-Message-State: AB4q+uHaehLFEbssF7sgu2t/VId4ThLhnkAn56ruFKK7zGcNmYv4YQfj
 DWN4/eivnySEUtPj5g7jOfa1FIJj7LW//7hphZrFSp++vfZ75tV4M8Ykpt1aPVRWqPU=
X-Gm-Gg: AZFdTZfh6r1EekomWZwwM3cozW8V2PtzxHy5f20P6SYySVH9kPKoZD1DQZsjruja5AM
 aDrEnTPUy6b1WBkzaTVdjlwO8pye4mGSbo+iT3Cx+2Tfz3JFb+ELmkKeKwJpzkUrMes0SeIDEkl
 QeqWC/1mhgD9RYn8DezG7eU8UFi2b+NNE3c34nktG1RzmXcvX5YiaufNtQ6ULRx8mvZ/rd54HTA
 bQ/mb6Lph3/VC5mH+uGR9STbaWYOMuUHI8e/sKzdphz2yiZ7hmEGCeVZtVd8fCm6LpCB+SZbP8E
 kbMyeZ9FZn1j0pBPe4c+3KRB+RF2Ej5S75OmYkjtn44KoEzjQ7LHs6WVKfFACyQ1B37+bLjFPsi
 QaIo3vw/nyaF4UgKcB5pOcXxZOwSaOVDrzjkSkpSXetiJAKRFecBoT1nDT9hxzVW++gFm0AEqth
 UZjjNhlHhaxaJq7b7cuKvcuqYtJSJBSNeS20QefPi9DlXc7VrcKIg5MXOnp5OfuQG9bKysSfucI
 x2lRNvRPJg4GzCt+s3l/CohtIUf3eK1Nj8Utuk8IujIZz5Xs5/nr/xbPdlBi5Bz91iu4kTL+J1/
 qU5XjO8Xiz79+0PZH9l+UehuRbLfOFxLNKXO9Hg4PNmjb/6F5uAh1zPccjJNZlNefuuYpUe4dTw
 uFdSvKaMsinYZ
X-Received: by 2002:a17:90b:3909:b0:3ab:a188:b898 with SMTP id
 98e67ed59e1d1-3bbbafb1051mr848506a91.2.1797902657189; 
 Mon, 21 Dec 2026 17:24:17 -0800 (PST)
Received: from tt-p14-portias.tail89d63.ts.net ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98db32f32sm9301746a91.2.2026.12.21.17.24.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 17:24:16 -0800 (PST)
From: Portia Stephens <portias@oss.tenstorrent.com>
To: qemu-devel@nongnu.org
Cc: Portia Stephens <portias@oss.tenstorrent.com>,
 Hanna Reitz <hreitz@redhat.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 qemu-riscv@nongnu.org, Alistair Francis <alistair@alistair23.me>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Chao Liu <chao.liu@processmission.com>, Joel Stanley <joel@jms.id.au>,
 Michael Ellerman <mpe@kernel.org>, qemu-block@nongnu.org,
 Kevin Wolf <kwolf@redhat.com>, Palmer Dabbelt <palmer@dabbelt.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Nicholas Piggin <npiggin@gmail.com>,
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PATCH 9/9] tests/functional/riscv64: Check Atlantis boot mode
Date: Tue, 22 Dec 2026 11:23:01 +1000
Message-ID: <20261222012301.201324-10-portias@oss.tenstorrent.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222012301.201324-1-portias@oss.tenstorrent.com>
References: <20261222012301.201324-1-portias@oss.tenstorrent.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62e;
 envelope-from=portias@tenstorrent.com; helo=mail-pl1-x62e.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Atlantis machine supports setting the boot mode through a machine
property. Check that the bootrom image is detecting the correct default
boot mode, NOR.

Signed-off-by: Portia Stephens <portias@oss.tenstorrent.com>
---
 tests/functional/riscv64/test_tt_atlantis.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tests/functional/riscv64/test_tt_atlantis.py b/tests/functional/riscv64/test_tt_atlantis.py
index 81c786d112..586fff8a30 100755
--- a/tests/functional/riscv64/test_tt_atlantis.py
+++ b/tests/functional/riscv64/test_tt_atlantis.py
@@ -35,7 +35,7 @@ def do_test_riscv64_tt_rcpu(self):
         self.vm.add_args('-device', f'loader,file={hilt_path},cpu-num=8')
 
         self.vm.set_console(console_index=1)
-        pattern = 'HILT bootrom'
+        pattern = 'HILT bootrom: boot mode NOR'
 
         self.vm.launch()
         self.wait_for_console_pattern(pattern)
-- 
2.43.0


