Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E687B606A335
	for <qemu-riscv@archiver.kernel.org>; Wed, 30 Dec 2026 00:31:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dayx9fER
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xihaM-0001gw-H2; Tue, 29 Dec 2026 19:30:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhengxiuyuan3@gmail.com>)
 id 1xigl9-0005ME-Ll
 for qemu-riscv@nongnu.org; Tue, 29 Dec 2026 18:37:40 -0500
Received: from mail-qt1-x831.google.com ([2607:f8b0:4864:20::831])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <zhengxiuyuan3@gmail.com>)
 id 1xigl8-00060W-4t
 for qemu-riscv@nongnu.org; Tue, 29 Dec 2026 18:37:39 -0500
Received: by mail-qt1-x831.google.com with SMTP id
 d75a77b69052e-56077e737d8so74837561cf.3
 for <qemu-riscv@nongnu.org>; Tue, 29 Dec 2026 15:37:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798587457; x=1799192257; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=BDViZDGuRAuVeBAt/0kkkRqspYi1fSiG3nIhFp2GWS0=;
 b=Dayx9fERyVyJPWHjkpQHJYW+xueSMJfujOvc4UucQ68t4Fy7QDo2tMm2VXANuQcVWD
 aYzqBVH1pyw4EtFsiVzjpH6DskLBgXsjBAM1p0xK9d9hxaUIMi2dqzMPU/J6K0UAC/It
 6rW1JSAnny14z76cx5/e/6GMtF7d0zLz0TNN/d3B20KJdxVxO3ukKF4h2g1832Cyayw3
 3LsgX9j0oz25/5WNNYT6fCHPm9/+dNTZlc81Do/zVtqXo8JoEHnqTYzKgUZmO23atji9
 OjygoS+1nZ0qJo7465jzbHfKnRx6wTtXetO9XhX1Tamvht7HAxLvWtRAFVWMigccoeaM
 I1Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798587457; x=1799192257;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BDViZDGuRAuVeBAt/0kkkRqspYi1fSiG3nIhFp2GWS0=;
 b=1Wi4ATqd+dyxRkZW2REHSPdN5/K+WyjrrQrd3t+KAm+0Q56/5fimHq5iX8Vy9G+fM/
 l57kGVAiszZ+6LalVQhTDIAtf5ORU2jQ/hG63TrbewJW5qJwvMWm9EPVnSwF3Bw/UOxh
 w3WSrr7A2kph9eSAuPuXgVieMYi8csiyXVf2t8F/9CvEx1m3RoltCnNKuPcEV5/pvSLZ
 uu4A8jPXBHxP9Ty84RM7Eww6pzXWkpNGp/5bKYrQCWTQR+aKNVnd7QjIbma6JLI5HQH9
 PsiQOOufg2YmMW7r/pfK8nsSfwDP69zcUwMIY5qDRmdp7EYrj2ig1WpAL7cUG9bcE4JY
 5GJw==
X-Forwarded-Encrypted: i=1;
 AL+hErEV2Q429MLKwK6emZfLef/SXtI/0jTRhJKv3dhNbk/JBt6Vto6YwJ5F5jKF95vbTtb6Ou4GF1kq1dyY@nongnu.org
X-Gm-Message-State: AB4q+uFxAXEBJnmxhQPvqgpwL4MVvWvVljCT70qXqKIKve4kveDT9qO9
 b9tQjUWfDI16gYv2KUfSJeR0Y3PurkTmKXzu4vxpv22sC1DOjUa09I00
X-Gm-Gg: AZFdTZeRTt08AqIfpKUcsUfzW9+DPAGHe5iRMhQ6IvQNpO90G+oErxi+WPS6gy1jqiZ
 FmCFNmX7tpWkcOJE2vb4eSMjn6IijMovHZyujXmPL6HNoBqUIEWvvQ4ftDpUAyksT21C8b88dli
 xKfaARXA8MNp/fNVtFYPW7tl/Ux/X43alehbzOKRvFBSG06HnwINkvXrFF7VBNNW4FSF48VRfXA
 6ao4NlCmz4TUZU78+COoOX15nDuRBcVsbFJIXOOLsZpQB9cetpFf1DUD4ONhHk1XV+oe5954Oem
 LkLJ+mX0BEGGIYq+QUbLbdqZ2JXdg7iTbGkRL300n8+5FIX663o70D43Q4DOUOWvM01Zu4DlQUi
 uMXxbn7VSK7ZFX7/lbyio2jY/acSuG2DIvKiQRI4SANroASqh07Cot+EjV4bqQa+2PmnAPfynD9
 Xm2oTkWo0PL4omdCHy3RxdaHFulRbzaXBJPc0UEShyvaNebd2ZN+ZFtNuhOOhaeXo7AysFqff4q
 Mg00qy1sX0zyEY6K8r7ZKN/0d8AIuQ2vfZ/tTcAb5FVB2SJQqjcYHSVVCDmsd5YfuhekPzLZVAi
 hDmvV2vTNgYAcPqzFuAlE6/ZD8fcGv0UQ6crfq137t/pcjqUIQLVIq9gIEqH9ttZ8CNj5QyNssC
 mbX2TTmIfHeHhinA9uO0s5qS1WLHbUAdU+wdzurOupiZ2Cvi1Mw+NsZ4Lm7urg89FxCwkPYJBKs
 nZsQ==
X-Received: by 2002:ac8:5756:0:b0:55d:8486:8fba with SMTP id
 d75a77b69052e-5608f43f11fmr380109491cf.21.1798587456637; 
 Tue, 29 Dec 2026 15:37:36 -0800 (PST)
Received: from garret-gcp.us-east4-c.c.peppy-appliance-482116-q3.internal
 (99.74.48.34.bc.googleusercontent.com. [34.48.74.99])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5606a698462sm265122361cf.29.2026.12.29.15.37.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 15:37:36 -0800 (PST)
From: Xiuyuan Zheng <zhengxiuyuan3@gmail.com>
To: qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org,
 qemu-stable@nongnu.org
Subject: [PATCH 0/2] target/riscv: Fix VS timer handling in henvcfgh on RV32
Date: Tue, 29 Dec 2026 23:37:11 +0000
Message-ID: <cover.1798585424.git.zhengxiuyuan3@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::831;
 envelope-from=zhengxiuyuan3@gmail.com; helo=mail-qt1-x831.google.com
X-Spam_score_int: 8
X-Spam_score: 0.8
X-Spam_bar: /
X-Spam_report: (0.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FORGED_GMAIL_RCVD=1,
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes an issue with VS-mode timer interrupts on RV32.

When vstimecmp is already expired, setting henvcfgh.STCE fails to
raise mip.VSTIP until vstimecmp is written again.

The first patch corrects the STCE enable check in write_henvcfgh().
The second patch adds a regression test covering both enabling and
disabling the VS-mode timer.

Testing:
- Reproduced the issue on RV32 using the original reproducer.
- Verified the expected behavior on both RV32 and RV64.
- All 52 local RISC-V TCG tests passed.
- All 9 RV32 TCG tests passed on GitLab CI.

 target/riscv/tcg/csr.c                 |  2 +-
 tests/tcg/riscv32/system/meson.build   |  5 +++
 tests/tcg/riscv32/test-henvcfgh-stce.S | 45 ++++++++++++++++++++++++++
 3 files changed, 51 insertions(+), 1 deletion(-)
 create mode 100644 tests/tcg/riscv32/test-henvcfgh-stce.S


base-commit: a8576ec53c3204c6335270e7b71270da272bf56a

