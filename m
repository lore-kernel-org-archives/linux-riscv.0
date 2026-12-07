Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6871606A31D
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 05:57:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2DCEkJl8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OlvvnolZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eHcrsfCkWXiQgObZ5Obg6DJazDlXJrbBvWibBv15HqM=; b=2DCEkJl8symkQZXT9N1D82J8yz
	gs6niJ37V0Mirc/ZMTqC1Z4tuiJ/XhFuEXB/tJR+VkQufVRrOSMsbXwAdWVVO9j2vC2qcNHBIiXrP
	IO9RLSAKwEcaG8ZLQwAmjZBYWz7XuOy5l1RuGITD2mPFiEZzJkgWlQBttMHhE05v7n8FyiUz4Dcdh
	5gtFBEu8QDmTb5iJxTBPkpQa3BYtD6WrscZR8Q8xzFXQt/HM+M7nq03UbLsVFJ/8U0IjXUkNulVF6
	kdEEUmZB7NqH5P8NQItHV+a+iJ4qt51ppN2P/E5NPwmlHBvqd3YrpUQv+dDbDaQw9tVKEcG8N5R41
	Th4+UVYQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaRim-00000004g3J-0i3l;
	Mon, 07 Dec 2026 05:57:08 +0000
Received: from mail-dy2-x0b.google.com ([2607:f8b0:4864:36::b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaRii-00000004g2G-2m6b
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 05:57:06 +0000
Received: by mail-dy2-x0b.google.com with SMTP id 5a478bee46e88-377157fde7bso1436644eec.0
        for <linux-riscv@lists.infradead.org>; Sun, 06 Dec 2026 21:57:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796623024; x=1797227824; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZBrT2xkhu0oA1foKInhD/mcvOCrNvP5z11gCqtJqUlU=;
        b=OlvvnolZ0Hd7JwOYtiTwPHlu0XlBJ9UYBmakYN0L9XMKpsoDqMfNVEiDZcxLuU9NQI
         IiiyO+jygTQUe/wtpfuHT65IlBfcNRKFSPxTxamPvlJ3cO4lp0R4kSpGLI08JmD2pnQz
         ibCSq5pCZG3PzlKZ1HWORLFmOW7fUxYSHH9rPw8NIuzJ2LlfCSjTAWL077UWoVzCfn/0
         Xh0y8nw/9T6x9tyV3tDQ9iPUq1vUi92xmzhu0bFHKRY3ByWMiUdTQe2ws3vtZDA+O4Uy
         12YT9knQQAAGqjQIArof58maozQEvyv2NrsJPITRlTRGv6YfQfP8i1qzcX1cubHoR5ta
         ciPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796623024; x=1797227824;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZBrT2xkhu0oA1foKInhD/mcvOCrNvP5z11gCqtJqUlU=;
        b=q2FLNT74h9n2TAc2m/sT3SY0cTdt5dmr50HVB+rGpWWIugLKhIcoQW8PmGXIvauXtU
         yraE4sGdpzZFoMaOFqFKm/68iaMDZbzuvfB+RYSpOOyHX/3Ur7ihyvU5fm5aKCcoL72h
         uaEZwsE01rApQWRD1ryD/KJ+FqsU2NwYtmuDz4M96mWM7WrMJ82hpb2ij1+YyAvHHALL
         jmczQyhOo4ts6ih0yOqEVojaM+7N8W0FFRmnsvA2BbXu031gAMiniQLzvniNMFaB8ozT
         heAY+HhvdOQUW1xSUeBXwqA0MwhM1lexUf1LorKs6gXingUkcYHsslsEyYdsGv6rZ80g
         r7Sw==
X-Forwarded-Encrypted: i=1; AL+hErF/jBz92Aw6Lr2WefkGiRV6CIfOHz73u3W8MitH3wyXcw6sJ7W9U44HATIiMTF9C3hMQeVu6eV34ovR+A==@lists.infradead.org
X-Gm-Message-State: AB4q+uEHYKowHRIAaSm/x1yhuMgpRrdKk88p59C786jDthjTONMp1Quq
	hi7Xmf6dyYVu9fnjECnzhPfA92TxlYVBdAzUOeP+oLabI8GHeVsWFgW7
X-Gm-Gg: AZFdTZcxRRhdpmLbZZyEpyVvK9Fm4I/KDhtHe3xGunp0IqThASeshXVcNIKUK3zSnZu
	ItNbVGId6ID0FpjOQ3YQnwkIeq62WSQaD5JHep96ZG7OUFyDQLAN8FUemwwTFResxi0iG0v9Q50
	9fybL6YKQCphxghz9BRtTQIzv+Tx58+jKTYlUsnMw+W68bYQ//lpwGGMtIS7qclr8cWIBZX1WVY
	1ebftSYW70631AJJtPa0CUhlFXq6EYaRZcwc19wvF3e5sIEy0xxwainBxaho2J8DhihnsVl7CsC
	Q6scH3brtZDz3UUluEYiOm8dtuhW4lhrBGIGcsieFeCcmgJSNQwcDfH1TipsvBTyygT2OKt5sMp
	2jHiRCTqhv5PqHNT99opiCW7qqyNyQOPJ+xAehLgZLAwmjBl4+JuLCOe4m2OURKHesQs3Nuqjjw
	i4REcrczCO2wUQh5FS40HZdnaLM7ImIFcv2mExtIWG457b9coi0UtW+dXfwhyHzBgsrkEWUw65h
	isyauwS0W+MImOE3GVtbW1zWdX08CgR2bAotdY5G81fo5S3i0lp6NjMdxtlYCo2Vez13yg5cqHd
	0RcatX47m8CPEoSSVk0dhik5clFpoMx/r4FruF05zeTVrNhUyxKecdqtkOOVF1m3U9cXqGDIj6c
	Tkim17kQ=
X-Received: by 2002:a05:7300:72ce:b0:36f:202c:48 with SMTP id 5a478bee46e88-38752155739mr13606449eec.14.1796623023731;
        Sun, 06 Dec 2026 21:57:03 -0800 (PST)
Received: from zihui.lxd ([137.132.218.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm41814488eec.25.2026.12.06.21.57.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:57:03 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>
Cc: Alexandre Ghiti <alex@ghiti.fr>,
	=?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] selftests: riscv: Add a test for misaligned cm.push
Date: Mon,  7 Dec 2026 05:56:54 +0000
Message-ID: <20261207055655.3554582-3-youzih27@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207055655.3554582-1-youzih27@gmail.com>
References: <20261207055655.3554582-1-youzih27@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_215704_704123_3CDAC775 
X-CRM114-Status: GOOD (  19.24  )
X-Spam-Score: -1.9 (-)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Zcmp reuses the c.fsdsp encoding of Zcd. Run cm.push {ra}, -16 with a
misaligned sp in a child process: the push must either complete or
raise SIGBUS. Without "riscv: misaligned: Do not decode cm.push as
c.fsdsp without Zcd", the kernel emulates the misaligned store as
c.fsdsp: sp is not adjusted, f16 is stored at sp - 8, and the child
continues without a signal.

The test is skipped when hwprobe reports Zcd, and when the hart does
not run 0xb842 as cm.push with an aligned sp.
Signed-off-by: Zihui Guo <youzih27@gmail.com>
---
 tools/testing/selftests/riscv/Makefile        |   2 +-
 .../selftests/riscv/misaligned/.gitignore     |   1 +
 .../selftests/riscv/misaligned/Makefile       |  10 ++
 .../selftests/riscv/misaligned/cm_push.c      | 107 ++++++++++++++++++
 4 files changed, 119 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/riscv/misaligned/.gitignore
 create mode 100644 tools/testing/selftests/riscv/misaligned/Makefile
 create mode 100644 tools/testing/selftests/riscv/misaligned/cm_push.c

diff --git a/tools/testing/selftests/riscv/Makefile b/tools/testing/selftests/riscv/Makefile
index 5671b4405a12..50e922ad45ff 100644
--- a/tools/testing/selftests/riscv/Makefile
+++ b/tools/testing/selftests/riscv/Makefile
@@ -5,7 +5,7 @@
 ARCH ?= $(shell uname -m 2>/dev/null || echo not)
 
 ifneq (,$(filter $(ARCH),riscv))
-RISCV_SUBTARGETS ?= abi hwprobe mm sigreturn vector cfi
+RISCV_SUBTARGETS ?= abi hwprobe mm sigreturn vector cfi misaligned
 else
 RISCV_SUBTARGETS :=
 endif
diff --git a/tools/testing/selftests/riscv/misaligned/.gitignore b/tools/testing/selftests/riscv/misaligned/.gitignore
new file mode 100644
index 000000000000..4193862b4cac
--- /dev/null
+++ b/tools/testing/selftests/riscv/misaligned/.gitignore
@@ -0,0 +1 @@
+cm_push
diff --git a/tools/testing/selftests/riscv/misaligned/Makefile b/tools/testing/selftests/riscv/misaligned/Makefile
new file mode 100644
index 000000000000..7e5fe6a244dd
--- /dev/null
+++ b/tools/testing/selftests/riscv/misaligned/Makefile
@@ -0,0 +1,10 @@
+# SPDX-License-Identifier: GPL-2.0
+
+CFLAGS += -I$(top_srcdir)/tools/include
+
+TEST_GEN_PROGS := cm_push
+
+include ../../lib.mk
+
+$(OUTPUT)/cm_push: cm_push.c
+	$(CC) -static -o $@ $(CFLAGS) $(LDFLAGS) $^
diff --git a/tools/testing/selftests/riscv/misaligned/cm_push.c b/tools/testing/selftests/riscv/misaligned/cm_push.c
new file mode 100644
index 000000000000..9d692509bd35
--- /dev/null
+++ b/tools/testing/selftests/riscv/misaligned/cm_push.c
@@ -0,0 +1,107 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Zcmp reuses the c.fsdsp encoding of Zcd. Run cm.push with a misaligned
+ * sp: whether the hart or the kernel handles the misaligned store, the push
+ * must either complete or raise SIGBUS. It must not run as c.fsdsp.
+ */
+
+#include <signal.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <string.h>
+#include <sys/syscall.h>
+#include <sys/wait.h>
+#include <unistd.h>
+
+#include <asm/hwprobe.h>
+
+#include "kselftest.h"
+
+#define RA_VALUE	0x5a5a5a5aUL
+
+static uint64_t stack[16];
+
+/*
+ * Run cm.push {ra}, -16 with the given sp and ra: it stores ra at
+ * sp - sizeof(long) and subtracts 16 from sp. Return the new sp.
+ */
+static unsigned long cm_push(unsigned long sp, unsigned long ra)
+{
+	unsigned long new_sp;
+
+	asm volatile("mv	t0, sp\n\t"
+		     "mv	t1, ra\n\t"
+		     "mv	sp, %[sp]\n\t"
+		     "mv	ra, %[ra]\n\t"
+		     ".2byte	0xb842\n\t"	/* cm.push {ra}, -16 */
+		     ".2byte	0x0001\n\t"	/* c.nop, keeps 4-byte alignment */
+		     "mv	%[new_sp], sp\n\t"
+		     "mv	sp, t0\n\t"
+		     "mv	ra, t1\n\t"
+		     : [new_sp] "=&r" (new_sp)
+		     : [sp] "r" (sp), [ra] "r" (ra)
+		     : "t0", "t1", "ra", "memory");
+	return new_sp;
+}
+
+/*
+ * Run cm.push in a child, which exits with 0 if ra was pushed and sp
+ * adjusted. Return the wait status of the child.
+ */
+static int run_cm_push(unsigned long sp)
+{
+	unsigned long new_sp, val;
+	int status;
+	pid_t pid;
+
+	fflush(stdout);
+	pid = fork();
+	if (pid < 0)
+		ksft_exit_fail_perror("fork");
+	if (!pid) {
+		new_sp = cm_push(sp, RA_VALUE);
+		memcpy(&val, (void *)(sp - sizeof(long)), sizeof(long));
+		if (new_sp == sp - 16 && val == RA_VALUE)
+			_exit(0);
+		ksft_print_msg("sp %#lx -> %#lx, %#lx at sp - %zu\n",
+			       sp, new_sp, val, sizeof(long));
+		fflush(stdout);
+		_exit(1);
+	}
+	if (waitpid(pid, &status, 0) != pid)
+		ksft_exit_fail_perror("waitpid");
+	return status;
+}
+
+int main(void)
+{
+	struct riscv_hwprobe pair = { .key = RISCV_HWPROBE_KEY_IMA_EXT_0 };
+	int status;
+
+	ksft_print_header();
+
+	if (syscall(__NR_riscv_hwprobe, &pair, 1, 0, NULL, 0) || pair.key < 0)
+		ksft_exit_skip("hwprobe failed\n");
+	if (pair.value & RISCV_HWPROBE_EXT_ZCD)
+		ksft_exit_skip("Zcd present, 0xb842 is c.fsdsp\n");
+
+	/* With an aligned sp, check that 0xb842 runs as cm.push */
+	status = run_cm_push((unsigned long)&stack[4]);
+	if (WIFSIGNALED(status) && WTERMSIG(status) == SIGILL)
+		ksft_exit_skip("cm.push not supported\n");
+	if (!WIFEXITED(status) || WEXITSTATUS(status))
+		ksft_exit_skip("0xb842 does not run as cm.push\n");
+
+	ksft_set_plan(1);
+
+	status = run_cm_push((unsigned long)&stack[4] + sizeof(long) / 2);
+	if (WIFSIGNALED(status) && WTERMSIG(status) == SIGBUS)
+		ksft_test_result_pass("misaligned cm.push: SIGBUS\n");
+	else if (WIFEXITED(status) && !WEXITSTATUS(status))
+		ksft_test_result_pass("misaligned cm.push: ra pushed\n");
+	else
+		ksft_test_result_fail("misaligned cm.push: wait status %#x\n",
+				      status);
+
+	ksft_finished();
+}
-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
