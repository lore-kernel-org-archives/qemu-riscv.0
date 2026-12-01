Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85228606A327
	for <qemu-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 11:32:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GnlEPc/Z
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYM3s-0004Y3-3s; Tue, 01 Dec 2026 06:30:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xYM3q-0004VW-Az
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 06:30:14 -0500
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xYM3l-0000LT-KC
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 06:30:13 -0500
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4bb70074ab2so122479645e9.0
 for <qemu-riscv@nongnu.org>; Tue, 01 Dec 2026 03:30:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796124608; x=1796729408; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=9QUZA6GKmAsGzjJmX8JMTjYAy56JuEHAYqMz7g+icHo=;
 b=GnlEPc/ZGEZgoYueqAz6PttIKL/7Iur1d1UwD9/HYQgzZSvhAfeapkVv+P/Bmm1Ir1
 JwuXTjZDTJPNExZgCh4QoTP6XGXZSE9NoTkvKlBhT8pZ5/fzaP7FslDaHKl6y5lFaRXp
 /6EX1NRWbHvio6fYgL4+MQIX33JOV3w5W3OnlcLlK1tUvyde5n41rFpJ8RnyKm9Tvhp1
 F4pQkA/urgTQMtcpoNlmj1zUlVrhUsTFOJOoQg6rhzr++fr6Ern+I0AxB3rvd/bSPf5B
 UGExyckGvA2Jmc+dLygyegDx8LD1SO5Hno3Ck1qz2KKWinE1S4wVU7srEWOf+iVUJdEu
 CGcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796124608; x=1796729408;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9QUZA6GKmAsGzjJmX8JMTjYAy56JuEHAYqMz7g+icHo=;
 b=Y8+7KOKmK7bsdDgjUnO9E9CITNAOBy3TZZy6wYMSzqmCYc570//XTdecYXqsXP2kAt
 dO6GmaU0RIyNWgyoHZ6dGY/7gdFL2imo828wvURAv/pigLm+qll52kT4h9DLyjHSutFc
 wcodtciANPqn+f8g2HnratqdPrlfYA0QPLN6idKXFLrPJ48zxufZDR6RVX6zVeWr+C86
 vNGooejsT5U9VR4iua2E/L7r3xFaAjN1ZWHKFgh/AAMnE/evPK+5DT2ZqyxV7svCTKWi
 dc6WVL8WZ0hAc8JdCOGg4k560A39Vr7I8jlpvg/wpAim8dP3evBX2nxmFIxq/ddAOw/n
 jgpQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF/9j+eHPNhwo/pUxYeQlYy9W9Ih7eFD+JaBb5aSVEEyqW3x5ouy0PwJ85+0NT+vnJ+SsEVVbZS0rWk@nongnu.org
X-Gm-Message-State: APuU4Z/0n3+LAFyUGd6Dh2jNGFh8pxnS1leh7P5/vGxih53hgyYAziw6
 67Cncamz2px6J7HbrZw5Q8+88mmY4eszyWk34/ejEmq5RtY/zZCYlxtuLJIl+Vr6mfc=
X-Gm-Gg: AZFdTZdjmLyKHsJuUMuM3IcHwHh3h/dnmGi9ekQ+2D50lNgEengdmOX6b3YeYG9eQwK
 q6SXtyTyycW3ES+pSA/5jAo9IDmjbDvhPV5Gir60Q0FM9r45TdLKoWnZWZtqNZhZr8yJb2/cDRO
 ApOd2DCwZcOstEp02VrrLde3Ej5Ie/BnqPh1zG71VM3ZFcwt/TA9hhZaSZ2Ns3M9xAmJi7jjnn3
 MNHOYcwaF0C4POLhTc6U3MDbKxoeLQ4qOqyisV/OHBQU/T6JXiQku2da4OLBwXqbROw9GcAky/Y
 eKW4so0cUYANHso1NMNBq9RL79N385tjcYgXwWaj1BfMSZj9atXoDln4LW8pYB7y0u7FK/l9Gyk
 ivJs88aIAvZAsEunb2SNaWjwEi9sYqQzw12JI7QFWg5gJb2VUitBoWVAkXOBaKGrjh3ZtcK1+5V
 lyysWcd6Fxn9RLMeJt6pVC+9wsb20tDalL1Gs7Vw3fjtsDPCj/fN3b4+jalYMCxKuWbRUKKCMLK
 nHcrEdJLYYoGB3w2KNE1BZR0EwBRmmNtU/yCH9hF18BNf0lWwWOW85fRU/uDQCt4OPmNkyF+nnU
 WGv09uiSNQnNGr6dt89UM6s7Z28R
X-Received: by 2002:a05:600c:3ba5:b0:4b0:a307:46f8 with SMTP id
 5b1f17b1804b1-4bb8880f29bmr804001175e9.10.1796124607819; 
 Tue, 01 Dec 2026 03:30:07 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb9067a0e6sm539866425e9.4.2026.12.01.03.30.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 03:30:06 -0800 (PST)
Received: from draig.lan (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 9C66F5F9CE;
 Tue, 01 Dec 2026 11:30:05 +0000 (GMT)
From: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
To: qemu-devel@nongnu.org
Cc: Aurelien Jarno <aurelien@aurel32.net>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 Chinmay Rath <rathc@linux.ibm.com>, Helge Deller <deller@gmx.de>,
 Chao Liu <chao.liu@processmission.com>, Weiwei Li <liwei1518@gmail.com>,
 David Hildenbrand <david@kernel.org>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 qemu-riscv@nongnu.org, qemu-s390x@nongnu.org,
 Brian Cain <brian.cain@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Ilya Leoshkevich <iii@linux.ibm.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Song Gao <17746591750@163.com>, Palmer Dabbelt <palmer@dabbelt.com>,
 qemu-arm@nongnu.org, Stafford Horne <shorne@gmail.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 Yoshinori Sato <yoshinori.sato@nifty.com>, qemu-ppc@nongnu.org,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Bibo Mao <maobibo@loongson.cn>, Xianglai Li <lixianglai@loongson.cn>,
 Laurent Vivier <laurent@vivier.eu>, Jiaxun Yang <jiaxun.yang@flygoat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Nicholas Piggin <npiggin@gmail.com>, Aleksandar Rikalo <arikalo@gmail.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Glenn Miles <milesg@linux.ibm.com>
Subject: [PATCH v2 2/6] scripts/tests: add regen-reference.sh
Date: Tue,  1 Dec 2026 11:30:00 +0000
Message-ID: <20261201113005.394788-3-alex.bennee@linaro.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201113005.394788-1-alex.bennee@linaro.org>
References: <20261201113005.394788-1-alex.bennee@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32c;
 envelope-from=alex.bennee@linaro.org; helo=mail-wm1-x32c.google.com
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

While we should verify references with real hardware we don't have
hardware for all cases. Since the meson conversion we've made
reference files mandatory so lets include a helper script to make
things a bit easier to update.

Signed-off-by: Alex Bennée <alex.bennee@linaro.org>

---
v2
  - moved the refs to the next patch
---
 scripts/tests/regen-reference.sh | 87 ++++++++++++++++++++++++++++++++
 1 file changed, 87 insertions(+)
 create mode 100755 scripts/tests/regen-reference.sh

diff --git a/scripts/tests/regen-reference.sh b/scripts/tests/regen-reference.sh
new file mode 100755
index 00000000000..0600b56bef8
--- /dev/null
+++ b/scripts/tests/regen-reference.sh
@@ -0,0 +1,87 @@
+#!/bin/sh
+#
+# Regenerate TCG test reference files.
+#
+# SPDX-License-Identifier: GPL-2.0-or-later
+
+set -eu
+
+usage() {
+    cat <<EOF
+Usage: ./run $(basename "$0") [-n] <test-name-or-stub>
+
+Regenerate TCG reference (.ref) files for tests matching <test-name-or-stub>.
+This script must be executed from inside a QEMU build directory using the './run' wrapper.
+
+Options:
+  -n         Dry run (print commands without executing or overwriting files)
+  -h         Show this help message
+EOF
+    exit "${1:-1}"
+}
+
+DRY_RUN=0
+
+while getopts "nh" opt; do
+    case "$opt" in
+        n) DRY_RUN=1 ;;
+        h) usage 0 ;;
+        *) usage 1 ;;
+    esac
+done
+shift $((OPTIND - 1))
+
+if [ $# -lt 1 ]; then
+    usage 1
+fi
+
+TEST_PATTERN="$1"
+
+# Must be run using the ./run wrapper which provides MESON_SOURCE_ROOT and MESON_BUILD_ROOT
+if [ -z "${MESON_SOURCE_ROOT:-}" ] || [ -z "${MESON_BUILD_ROOT:-}" ]; then
+    echo "Error: MESON_SOURCE_ROOT or MESON_BUILD_ROOT is not set." >&2
+    echo "This script must be executed from inside a build directory using the './run' wrapper, e.g.:" >&2
+    echo "  cd <build-dir> && ./run \$PWD/../scripts/tests/regen-reference.sh ${TEST_PATTERN}" >&2
+    exit 1
+fi
+
+SRC_ROOT="$MESON_SOURCE_ROOT"
+BUILD_DIR="$MESON_BUILD_ROOT"
+
+# Ensure we are inside the build directory
+if [ ! -f "build.ninja" ] || [ "$(pwd -P)" != "$(cd "$BUILD_DIR" && pwd -P)" ]; then
+    echo "Error: This script must be executed from inside the build directory." >&2
+    echo "Please cd into your build directory and run via './run'." >&2
+    exit 1
+fi
+
+echo "!!! Warning: about to regenerate with TCG !!!"
+echo "You should verify the real hardware generates the same reference files where you can"
+
+# Query meson test list
+TEST_LIST=$(meson test --suite tcg --list "*${TEST_PATTERN}*" | grep -v "plugin")
+
+while IFS= read -r line; do
+    case "$line" in
+        *" / "*)
+            test_name="${line##* / }"
+            case "$test_name" in
+                *-linux-user-*)
+                    arch="${test_name%%-linux-user-*}"
+                    test_base="${test_name#*-linux-user-}"
+
+                    qemu_bin="./qemu-${arch}"
+                    test_bin="tests/tcg/${test_name}.test"
+                    ref_file="${SRC_ROOT}/tests/tcg/${arch}/${test_base}.ref"
+
+                    echo "${qemu_bin} ${test_bin} > ${ref_file}"
+                    if [ "$DRY_RUN" -eq 0 ]; then
+                        "${qemu_bin}" "${test_bin}" > "${ref_file}"
+                    fi
+                    ;;
+            esac
+            ;;
+    esac
+done <<EOF
+$TEST_LIST
+EOF
-- 
2.47.3


