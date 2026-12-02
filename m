Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05B9D606A31A
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 11:06:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jpEtmOsm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=openrv64.org header.i=@openrv64.org header.a=rsa-sha256 header.s=mail header.b=RXb95aff
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=58VOW6bDpS1SKEIcvlI7nxUIm66k9i8p4CcHR/Jx6QA=; b=jpEtmOsmEcBF8ZDJ/CL040Xhpv
	CxbE5V9rtMnTlPr3c/zteI9n9Ht3neAqiSo8hpqnkfTMpWGQ98das6TqsZlA9otv4oesZ4r6SYBxt
	uj2FuJKhY26ht1hqqBvr8boemkUYBSKwpQvaj1RrvqZbnTDXtQejPEGe+NhwKXny2VqKZ3Uv8gOo2
	NxvGcRIM2SFmBdpXfjFFlkJYOqQuaaAWlMBb05IDOfqmmA8i9HkBElppmKkdokG13+VvZ0cwUhyCi
	sX8i9OCPcMyHbuGARG7eq1IgtLnTsnDKOhiEhHfojDoDUXkgLvLoNkmeKL0F4JkS6M3ZNhPXt+z3K
	Bd+vZ95A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYiAM-0000000BGZX-0Abd;
	Wed, 02 Dec 2026 11:06:26 +0000
Received: from ec2-50-18-237-193.us-west-1.compute.amazonaws.com ([50.18.237.193] helo=mail.321.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYiAJ-0000000BGXF-18Zx
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 11:06:24 +0000
Received: from xev.wo.x3ns.net (78-73-21-30-no600.tbcn.telia.com [78.73.21.30])
	by mail.321.com (Postfix) with ESMTPSA id 302698D78E5;
	Wed,  2 Dec 2026 11:06:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=openrv64.org;
	s=mail; t=1796209583;
	bh=Xjw9LRZQ4UQzi406F9esAkRztkS8IZd0lnTb6mOXltE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=RXb95affhWJ2MYSmo8+lI0V5eEScEOVegJUBSMqajELfIB6BxuC/WebumIoCHBhOY
	 42J+F0MrrcBgjoqtFA05bjEmCcZbR/U7WD6Ek7ZY7LqrOVOAAbIXG3xl6bZ45OxSkr
	 pEARtlUzMubiMvtZd3diUTfI0SeaXppuoIc9FNEHVowfAiBS0QmQpj7YrNeGsm0YJj
	 PP4LONVuD/hVO/RXRIPAstBGYek3B+1XCfsxvQkBNirOQ9Ie5RqHiGcQoQLerP8G8k
	 +Y5UJk8RPRO7wHtk7havpn48vHLUNPimU0LdiIsbiU00hdlzdQDz1k2lJxxVARS72r
	 eaPPUUrQZIB3g==
From: Ananth Jasty <ananth@openrv64.org>
To: linux-riscv@lists.infradead.org
Cc: Ananth Jasty <ananth@openrv64.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Andy Chiu <tchiu@tenstorrent.com>
Subject: [RFC PATCH 4/4] selftests/riscv: test ELF FPU requirements across exec and cpusets
Date: Wed,  2 Dec 2026 11:06:10 +0000
Message-ID: <20261201-asymmetric-fpu-rfc-4-af15b40d06de@openrv64.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201-asymmetric-fpu-rfc-0-af15b40d06de@openrv64.org>
References: <20261201-asymmetric-fpu-rfc-0-af15b40d06de@openrv64.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_030623_385938_8C89FBAC 
X-CRM114-Status: GOOD (  26.42  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Exercise hard-float placement, rejected non-FPU affinity, fork inheritance
and restoration of saved affinity by soft-float exec. Generate a soft-float
ELF with a hard-float interpreter to test interpreter-only requirements
through the real loader.

Build the driver and soft helper with nolibc and an integer-only ISA, so
the same exec/fork chains also check option-disabled, CONFIG_FPU=n and
homogeneous systems. Check running CPUs as well as affinity masks, and
keep HWCAP expectations separate from per-CPU hwprobe discovery.

Add a cgroup v2 wrapper that places only the helper children in a temporary
non-FPU cpuset. Check compatibility fallback to an ancestor and return to
the saved non-FPU affinity on soft-float exec. Document setup and skips.

Assisted-by: LLM
Signed-off-by: Ananth Jasty <ananth@openrv64.org>
---
The integer-only driver also runs with policy disabled. Tests exercise
the real ELF interpreter path and temporary cgroup v2 cpusets. FP-state
stress and hotplug evidence in 0/4 come from the separate harness.
OpenAI Codex assistance includes code, tests and message preparation.

 tools/testing/selftests/riscv/Makefile        |   2 +-
 tools/testing/selftests/riscv/elf/.gitignore  |   3 +
 tools/testing/selftests/riscv/elf/Makefile    |  27 +++
 tools/testing/selftests/riscv/elf/README      |  68 ++++++
 .../selftests/riscv/elf/float-abi-cpuset.sh   |  52 +++++
 .../selftests/riscv/elf/float-abi-helper.c    | 139 +++++++++++
 tools/testing/selftests/riscv/elf/float-abi.c | 216 ++++++++++++++++++
 tools/testing/selftests/riscv/elf/float-abi.h |  46 ++++
 8 files changed, 552 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/riscv/elf/.gitignore
 create mode 100644 tools/testing/selftests/riscv/elf/Makefile
 create mode 100644 tools/testing/selftests/riscv/elf/README
 create mode 100755 tools/testing/selftests/riscv/elf/float-abi-cpuset.sh
 create mode 100644 tools/testing/selftests/riscv/elf/float-abi-helper.c
 create mode 100644 tools/testing/selftests/riscv/elf/float-abi.c
 create mode 100644 tools/testing/selftests/riscv/elf/float-abi.h

diff --git a/tools/testing/selftests/riscv/Makefile b/tools/testing/selftests/riscv/Makefile
index 5671b4405a12..05efc1797ae1 100644
--- a/tools/testing/selftests/riscv/Makefile
+++ b/tools/testing/selftests/riscv/Makefile
@@ -5,7 +5,7 @@
 ARCH ?= $(shell uname -m 2>/dev/null || echo not)
 
 ifneq (,$(filter $(ARCH),riscv))
-RISCV_SUBTARGETS ?= abi hwprobe mm sigreturn vector cfi
+RISCV_SUBTARGETS ?= abi elf hwprobe mm sigreturn vector cfi
 else
 RISCV_SUBTARGETS :=
 endif
diff --git a/tools/testing/selftests/riscv/elf/.gitignore b/tools/testing/selftests/riscv/elf/.gitignore
new file mode 100644
index 000000000000..f1575e2985cd
--- /dev/null
+++ b/tools/testing/selftests/riscv/elf/.gitignore
@@ -0,0 +1,3 @@
+float-abi
+float-abi-soft
+float-abi-hard
diff --git a/tools/testing/selftests/riscv/elf/Makefile b/tools/testing/selftests/riscv/elf/Makefile
new file mode 100644
index 000000000000..30b205c5e8c3
--- /dev/null
+++ b/tools/testing/selftests/riscv/elf/Makefile
@@ -0,0 +1,27 @@
+# SPDX-License-Identifier: GPL-2.0
+
+CFLAGS += -Wall -O2 -I$(top_srcdir)/tools/testing/selftests
+
+TEST_PROGS := float-abi-cpuset.sh
+TEST_GEN_PROGS := float-abi
+TEST_GEN_PROGS_EXTENDED := float-abi-soft float-abi-hard
+
+include ../../lib.mk
+
+XLEN := $(shell $(CC) $(CFLAGS) -dM -E -x c /dev/null | \
+	awk '/__riscv_xlen / { print $$3 }')
+ABI := $(if $(filter 32,$(XLEN)),ilp32,lp64)
+NOLIBC_FLAGS := -nostdlib -static -fno-stack-protector \
+	-include $(top_srcdir)/tools/include/nolibc/nolibc.h
+
+$(OUTPUT)/float-abi: float-abi.c float-abi.h
+	$(CC) $(CFLAGS) $(KHDR_INCLUDES) $(LDFLAGS) $(NOLIBC_FLAGS) \
+		-march=rv$(XLEN)imac -mabi=$(ABI) $< -o $@
+
+$(OUTPUT)/float-abi-soft: float-abi-helper.c float-abi.h
+	$(CC) $(CFLAGS) $(KHDR_INCLUDES) $(LDFLAGS) $(NOLIBC_FLAGS) \
+		-march=rv$(XLEN)imac -mabi=$(ABI) $< -o $@
+
+$(OUTPUT)/float-abi-hard: float-abi-helper.c float-abi.h
+	$(CC) $(CFLAGS) $(KHDR_INCLUDES) $(LDFLAGS) $(NOLIBC_FLAGS) \
+		-march=rv$(XLEN)imafdc -mabi=$(ABI)d $< -o $@
diff --git a/tools/testing/selftests/riscv/elf/README b/tools/testing/selftests/riscv/elf/README
new file mode 100644
index 000000000000..825bb062bc1e
--- /dev/null
+++ b/tools/testing/selftests/riscv/elf/README
@@ -0,0 +1,68 @@
+RISC-V ELF floating-point affinity tests
+=======================================
+
+Cross-build with:
+
+  make -C tools/testing/selftests/riscv ARCH=riscv \
+       CROSS_COMPILE=riscv64-linux-gnu- RISCV_SUBTARGETS=elf \
+       OUTPUT=/tmp/riscv-tests
+
+Copy the complete elf output directory to the target. Mount /proc and provide
+an executable, writable /tmp. All three binaries use nolibc: the driver and
+soft helper are integer-only, so they also run without kernel FPU support.
+The hard helper uses the double-float ABI but performs only integer checks;
+FP arithmetic and register preservation require the separate stress tests.
+
+Run float-abi with stable CPU topology. On an asymmetric F+D machine booted
+with allow_mismatched_fpu, it pins a soft-float helper to a non-FPU CPU, then
+executes the hard helper. It checks the running CPU, FPU-only affinity,
+rejection of forbidden affinity without changing the existing mask, fork
+inheritance, and restoration of saved affinity by a subsequent soft-float
+exec. A second case repeats this using a generated soft-float executable
+whose sole FP requirement comes from its hard-float PT_INTERP. The interpreter
+is the static helper; no dynamic loader or soft-float libc is required.
+
+On homogeneous or disabled-policy systems the same exec/fork chains must
+preserve the original singleton affinity. HWCAP is checked against the
+system-wide contract, separately from per-CPU hwprobe discovery.
+
+Use explicit expectations for acceptance testing; a missing prerequisite
+then fails instead of silently selecting a different configuration:
+
+  ./float-abi --expect-asymmetric
+  ./float-abi --expect-disabled     # mixed F+D hardware, boot option absent
+  ./float-abi --expect-homogeneous  # F+D usable on every online CPU
+
+--expect-disabled also covers CONFIG_FPU=n. The expectation checks alone do
+not establish that hardware is heterogeneous: record the firmware/DT and
+kernel configuration with the results. CPU IDs must fit in 1024 bits.
+Run without a restrictive caller affinity or cpuset for full coverage.
+
+Cpuset fallback
+---------------
+
+Run float-abi-cpuset.sh as root, or with a writable delegated cgroup v2
+hierarchy. Its parent must already enable cpuset in cgroup.subtree_control.
+CGROUP_ROOT selects the parent (default /sys/fs/cgroup). The parent must
+include both a usable F+D CPU and a non-FPU CPU. For example, on a dedicated
+root test hierarchy:
+
+  echo +cpuset > /sys/fs/cgroup/cgroup.subtree_control
+  ./float-abi-cpuset.sh
+
+The script creates a temporary leaf containing only a non-FPU CPU. Only the
+helper children join it; the invoking process stays in its original cgroup.
+Both executable- and interpreter-selected requirements must use the ancestor
+compatibility fallback, inherit that restriction through fork, and return to
+the leaf's saved affinity on soft-float exec. The leaf is removed on exit.
+Missing cgroup support or permissions produce an explicit skip. Direct use
+with an existing non-FPU leaf is also supported:
+
+  ./float-abi --expect-asymmetric --cpuset /path/to/non-fpu-leaf
+
+The scheduler's "Overriding affinity" diagnostic is expected when an exec
+must escape an incompatible affinity/cpuset. It is not a test failure.
+
+These tests do not cover instruction-triggered migration, vector state,
+compat execution, FP register/FCSR preservation, signal handling or hotplug.
+Those require separate runs; a build or a pass here is not that evidence.
diff --git a/tools/testing/selftests/riscv/elf/float-abi-cpuset.sh b/tools/testing/selftests/riscv/elf/float-abi-cpuset.sh
new file mode 100755
index 000000000000..e0bc4430a4a7
--- /dev/null
+++ b/tools/testing/selftests/riscv/elf/float-abi-cpuset.sh
@@ -0,0 +1,52 @@
+#!/bin/sh
+# SPDX-License-Identifier: GPL-2.0-only
+# Exercise compatibility fallback from a cpuset containing only a non-FPU CPU.
+
+ksft_skip=4
+root=${CGROUP_ROOT:-/sys/fs/cgroup}
+test_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
+group=$root/riscv-float-abi-$$
+
+skip()
+{
+	echo "1..0 # SKIP $*"
+	exit "$ksft_skip"
+}
+
+echo 'TAP version 13'
+[ -r "$root/cgroup.subtree_control" ] || skip 'cgroup v2 is unavailable'
+grep -qw cpuset "$root/cgroup.subtree_control" ||
+	skip "enable cpuset in $root/cgroup.subtree_control first"
+[ -w "$root" ] || skip 'a writable cpuset hierarchy is required'
+
+pair=$("$test_dir/float-abi" --cpu-pair)
+status=$?
+[ "$status" -eq "$ksft_skip" ] && skip 'asymmetric F+D support is unavailable'
+if [ "$status" -ne 0 ]; then
+	echo '1..1'
+	echo 'not ok 1 - discover asymmetric CPUs'
+	exit 1
+fi
+set -- $pair
+[ "$#" -eq 2 ] || exit 1
+
+mkdir "$group" || skip 'cannot create test cpuset'
+trap 'rmdir "$group"' EXIT
+trap 'exit 1' HUP INT TERM
+
+echo '1..1'
+if ! cat "$root/cpuset.mems.effective" > "$group/cpuset.mems" ||
+   ! echo "$2" > "$group/cpuset.cpus"; then
+	echo 'not ok 1 - configure non-FPU cpuset'
+	exit 1
+fi
+
+output=$("$test_dir/float-abi" --expect-asymmetric --cpuset "$group" 2>&1)
+status=$?
+printf '%s\n' "$output" | sed 's/^/# /'
+if [ "$status" -eq 0 ]; then
+	echo 'ok 1 - exec escapes incompatible cpuset and soft-float exec returns'
+else
+	echo 'not ok 1 - exec escapes incompatible cpuset and soft-float exec returns'
+fi
+exit "$status"
diff --git a/tools/testing/selftests/riscv/elf/float-abi-helper.c b/tools/testing/selftests/riscv/elf/float-abi-helper.c
new file mode 100644
index 000000000000..fb7bcd138bae
--- /dev/null
+++ b/tools/testing/selftests/riscv/elf/float-abi-helper.c
@@ -0,0 +1,139 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Built twice with nolibc so the soft-float helper needs no hard-float libc. */
+#include "float-abi.h"
+
+static int fail(const char *step)
+{
+	printf("# %s failed (errno %d)\n", step, errno);
+	return 1;
+}
+
+static void single_cpu(struct cpu_mask *mask, unsigned int cpu)
+{
+	memset(mask, 0, sizeof(*mask));
+	mask->bits[cpu / BITS_PER_WORD] = 1UL << (cpu % BITS_PER_WORD);
+}
+
+#ifdef __riscv_float_abi_soft
+static int start(char **argv)
+{
+	struct cpu_mask online, fpu, one, affinity;
+	char cpu_arg[16];
+	bool restricted = !strcmp(argv[1], "start");
+	char *const next[] = { argv[2], restricted ? "hard" : "unchanged",
+			     cpu_arg, argv[3], NULL };
+	unsigned int cpu;
+
+	if (get_affinity(&affinity) < 0 || query_cpus(&online, 0) ||
+	    query_cpus(&fpu, RISCV_HWPROBE_IMA_FD))
+		return fail("hwprobe in soft-float helper");
+	for (cpu = 0; cpu < TEST_CPU_BITS; cpu++) {
+		if (!cpu_isset(cpu, &online) || !cpu_isset(cpu, &affinity) ||
+		    (restricted && cpu_isset(cpu, &fpu)))
+			continue;
+		single_cpu(&one, cpu);
+		if (!syscall(__NR_sched_setaffinity, 0, sizeof(one), &one))
+			break;
+		if (errno != EINVAL)
+			return fail("initial non-FPU affinity");
+	}
+	if (cpu == TEST_CPU_BITS) {
+		puts("# No non-FPU CPU is permitted by the initial soft-float task's cpuset");
+		return HELPER_SKIP;
+	}
+	if (get_affinity(&affinity) < 0 || memcmp(&affinity, &one, sizeof(one)))
+		return fail("initial non-FPU affinity verification");
+	printf("# Executing %s from CPU %u\n", argv[2], cpu);
+	snprintf(cpu_arg, sizeof(cpu_arg), "%u", cpu);
+	execve(next[0], next, environ);
+	return fail("exec hard-float helper");
+}
+#else
+static int check_hard(unsigned int nonfpu)
+{
+	struct cpu_mask affinity, after, fpu, one;
+	unsigned int cpu;
+	int any = 0;
+
+	if (get_affinity(&affinity) < 0 || query_cpus(&fpu, RISCV_HWPROBE_IMA_FD))
+		return fail("hard-float affinity query");
+	for (unsigned int cpu = 0; cpu < TEST_CPU_BITS; cpu++) {
+		if (!cpu_isset(cpu, &affinity))
+			continue;
+		any = 1;
+		if (!cpu_isset(cpu, &fpu))
+			return fail("hard-float task allowed on non-FPU CPU");
+	}
+	if (!any)
+		return fail("empty hard-float affinity");
+	if (syscall(__NR_getcpu, &cpu, NULL, NULL) || !cpu_isset(cpu, &fpu))
+		return fail("hard-float task entered on a non-FPU CPU");
+	single_cpu(&one, nonfpu);
+	if (syscall(__NR_sched_setaffinity, 0, sizeof(one), &one) != -1 || errno != EINVAL)
+		return fail("hard-float non-FPU affinity was not rejected with EINVAL");
+	if (get_affinity(&after) < 0 || memcmp(&after, &affinity, sizeof(after)))
+		return fail("failed affinity request changed hard-float affinity");
+	return 0;
+}
+#endif
+
+static int check_unchanged(unsigned int cpu)
+{
+	struct cpu_mask affinity, original;
+	unsigned int running;
+
+	single_cpu(&original, cpu);
+	if (get_affinity(&affinity) < 0 || memcmp(&affinity, &original, sizeof(original)))
+		return fail("exec changed the saved singleton affinity");
+	if (syscall(__NR_getcpu, &running, NULL, NULL) || running != cpu)
+		return fail("exec entered on a CPU outside the saved affinity");
+	return 0;
+}
+
+int main(int argc, char **argv)
+{
+	unsigned long cpu;
+	char *end;
+
+#ifdef __riscv_float_abi_soft
+	if (argc == 4 && (!strcmp(argv[1], "start") || !strcmp(argv[1], "baseline")))
+		return start(argv);
+	if (argc != 3 || strcmp(argv[1], "finish"))
+		return fail("soft-float helper arguments");
+#else
+	if (argc != 4 || (strcmp(argv[1], "hard") && strcmp(argv[1], "unchanged")))
+		return fail("hard-float helper arguments");
+#endif
+	cpu = strtoul(argv[2], &end, 10);
+	if (end == argv[2] || *end || cpu >= TEST_CPU_BITS)
+		return fail("non-FPU CPU argument");
+
+#ifdef __riscv_float_abi_soft
+	if (check_unchanged(cpu))
+		return 1;
+	puts("# Soft-float exec restored the original affinity");
+#else
+	char *const next[] = { argv[3], "finish", argv[2], NULL };
+	int (*check)(unsigned int) = !strcmp(argv[1], "hard") ? check_hard : check_unchanged;
+	int status;
+	pid_t child;
+
+	if (check(cpu))
+		return 1;
+	child = fork();
+	if (child < 0)
+		return fail("fork hard-float helper");
+	if (!child)
+		_exit(check(cpu));
+	while (waitpid(child, &status, 0) < 0) {
+		if (errno != EINTR)
+			return fail("wait for hard-float child");
+	}
+	if (!WIFEXITED(status) || WEXITSTATUS(status))
+		return fail("fork did not inherit hard-float restriction");
+	puts("# Hard-float exec and fork have the expected affinity");
+	execve(next[0], next, environ);
+	return fail("exec soft-float helper");
+#endif
+	return 0;
+}
diff --git a/tools/testing/selftests/riscv/elf/float-abi.c b/tools/testing/selftests/riscv/elf/float-abi.c
new file mode 100644
index 000000000000..2311b0f0cc89
--- /dev/null
+++ b/tools/testing/selftests/riscv/elf/float-abi.c
@@ -0,0 +1,216 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* The driver is integer-only so it also runs with FPU support disabled. */
+#include <linux/elf.h>
+#include <linux/limits.h>
+#include <asm/elf.h>
+
+#include "kselftest.h"
+#include "float-abi.h"
+
+#if __riscv_xlen == 64
+#define Elf_Ehdr Elf64_Ehdr
+#define Elf_Phdr Elf64_Phdr
+#define TEST_ELF_CLASS ELFCLASS64
+#else
+#define Elf_Ehdr Elf32_Ehdr
+#define Elf_Phdr Elf32_Phdr
+#define TEST_ELF_CLASS ELFCLASS32
+#endif
+
+/*
+ * The kernel enters the static hard-float helper as this soft-float ELF's
+ * interpreter. Its entry point is never used. Map it away from the helper.
+ */
+static int make_interpreted(const char *path, const char *interpreter)
+{
+	Elf_Ehdr ehdr = {
+		.e_ident = { ELFMAG0, ELFMAG1, ELFMAG2, ELFMAG3,
+			     TEST_ELF_CLASS, ELFDATA2LSB, EV_CURRENT },
+		.e_type = ET_EXEC,
+		.e_machine = EM_RISCV,
+		.e_version = EV_CURRENT,
+		.e_entry = 0x200000,
+		.e_phoff = sizeof(Elf_Ehdr),
+		.e_flags = EF_RISCV_FLOAT_ABI_SOFT,
+		.e_ehsize = sizeof(Elf_Ehdr),
+		.e_phentsize = sizeof(Elf_Phdr),
+		.e_phnum = 2,
+	};
+	size_t len = strlen(interpreter) + 1;
+	size_t offset = sizeof(ehdr) + 2 * sizeof(Elf_Phdr);
+	Elf_Phdr phdr[] = {
+		{
+			.p_type = PT_INTERP,
+			.p_offset = offset,
+			.p_filesz = len,
+		}, {
+			.p_type = PT_LOAD,
+			.p_vaddr = 0x200000,
+			.p_filesz = offset + len,
+			.p_memsz = offset + len,
+			.p_flags = PF_R | PF_X,
+			.p_align = 4096,
+		},
+	};
+	int fd, ret = -1;
+
+	fd = open(path, O_WRONLY | O_CREAT | O_EXCL, 0700);
+	if (fd < 0)
+		return -1;
+	if (write(fd, &ehdr, sizeof(ehdr)) == sizeof(ehdr) &&
+	    write(fd, phdr, sizeof(phdr)) == sizeof(phdr) &&
+	    write(fd, interpreter, len) == len)
+		ret = 0;
+	if (close(fd))
+		ret = -1;
+	return ret;
+}
+
+static int join_cpuset(const char *dir)
+{
+	char path[PATH_MAX], pid[32];
+	int fd, len, ret;
+
+	if ((size_t)snprintf(path, sizeof(path), "%s/cgroup.procs", dir) >= sizeof(path))
+		return -1;
+	fd = open(path, O_WRONLY);
+	if (fd < 0)
+		return -1;
+	len = snprintf(pid, sizeof(pid), "%d", getpid());
+	ret = write(fd, pid, len) == len ? 0 : -1;
+	close(fd);
+	return ret;
+}
+
+static void run_case(const char *name, const char *soft, const char *executable,
+		     bool restricted, bool required, const char *cpuset)
+{
+	char *const args[] = { (char *)soft, restricted ? "start" : "baseline",
+			       (char *)executable, (char *)soft, NULL };
+	int status;
+	pid_t child;
+
+	child = fork();
+	if (child < 0) {
+		ksft_test_result_fail("%s: fork: %s\n", name, strerror(errno));
+		return;
+	}
+	if (!child) {
+		if (cpuset && join_cpuset(cpuset)) {
+			perror("join test cpuset");
+			_exit(KSFT_FAIL);
+		}
+		execve(soft, args, environ);
+		perror("exec soft-float helper");
+		_exit(KSFT_FAIL);
+	}
+	while (waitpid(child, &status, 0) < 0) {
+		if (errno != EINTR) {
+			ksft_test_result_fail("%s: waitpid: %s\n", name, strerror(errno));
+			return;
+		}
+	}
+	if (WIFSIGNALED(status))
+		ksft_print_msg("%s: helper terminated by signal %d\n", name, WTERMSIG(status));
+	if (WIFEXITED(status) && WEXITSTATUS(status) == HELPER_SKIP && !required)
+		ksft_test_result_skip("%s: no permitted non-FPU CPU\n", name);
+	else
+		ksft_test_result(WIFEXITED(status) && !WEXITSTATUS(status), "%s\n", name);
+}
+
+int main(int argc, char **argv)
+{
+	struct cpu_mask online, fpu, affinity;
+	char self[PATH_MAX], soft[PATH_MAX], hard[PATH_MAX], *slash;
+	char dir[64], interpreted[80];
+	bool asymmetric, disabled = false, homogeneous = false, required = false;
+	const char *cpuset = NULL;
+	int first_fpu = -1, first_nonfpu = -1;
+	unsigned long hwcap, fd;
+	bool print_cpus = false;
+	ssize_t len;
+
+	for (int i = 1; i < argc; i++) {
+		if (!strcmp(argv[i], "--expect-asymmetric"))
+			required = true;
+		else if (!strcmp(argv[i], "--expect-disabled"))
+			disabled = true;
+		else if (!strcmp(argv[i], "--expect-homogeneous"))
+			homogeneous = true;
+		else if (!strcmp(argv[i], "--cpu-pair"))
+			print_cpus = true;
+		else if (!strcmp(argv[i], "--cpuset") && i + 1 < argc)
+			cpuset = argv[++i];
+		else
+			ksft_exit_fail_msg("unknown or incomplete argument: %s\n", argv[i]);
+	}
+	if (required + disabled + homogeneous > 1 || (cpuset && !required))
+		ksft_exit_fail_msg("select one expectation; "
+				   "--cpuset requires --expect-asymmetric\n");
+	if (!print_cpus)
+		ksft_print_header();
+	if (get_affinity(&affinity) < 0) {
+		if (errno == EINVAL)
+			ksft_exit_skip("kernel CPU mask exceeds %d CPU IDs\n", TEST_CPU_BITS);
+		ksft_exit_fail_perror("sched_getaffinity");
+	}
+	if (query_cpus(&online, 0) || query_cpus(&fpu, RISCV_HWPROBE_IMA_FD))
+		ksft_exit_fail_perror("riscv_hwprobe");
+	for (unsigned int cpu = 0; cpu < TEST_CPU_BITS; cpu++) {
+		if (!cpu_isset(cpu, &online))
+			continue;
+		if (cpu_isset(cpu, &fpu))
+			first_fpu = cpu;
+		else
+			first_nonfpu = cpu;
+	}
+	asymmetric = first_fpu >= 0 && first_nonfpu >= 0;
+	if (print_cpus) {
+		if (!asymmetric)
+			return KSFT_SKIP;
+		printf("%d %d\n", first_fpu, first_nonfpu);
+		return KSFT_PASS;
+	}
+	if ((required && !asymmetric) || (disabled && first_fpu >= 0) ||
+	    (homogeneous && (first_fpu < 0 || first_nonfpu >= 0)))
+		ksft_exit_fail_msg("hwprobe disagrees with the requested test configuration\n");
+	/* Default runs also exercise the unchanged homogeneous/disabled paths. */
+	if (!asymmetric) {
+		homogeneous = first_fpu >= 0;
+		disabled = !homogeneous;
+	}
+
+	len = readlink("/proc/self/exe", self, sizeof(self) - 1);
+	if (len < 0 || (size_t)len == sizeof(self) - 1)
+		ksft_exit_fail_msg("cannot resolve test executable path\n");
+	self[len] = '\0';
+	slash = strrchr(self, '/');
+	if (!slash)
+		ksft_exit_fail_msg("test executable path has no directory\n");
+	*slash = '\0';
+	if ((size_t)snprintf(soft, sizeof(soft), "%s/float-abi-soft", self) >= sizeof(soft) ||
+	    (size_t)snprintf(hard, sizeof(hard), "%s/float-abi-hard", self) >= sizeof(hard))
+		ksft_exit_fail_msg("helper executable path too long\n");
+	snprintf(dir, sizeof(dir), "/tmp/float-abi-%d", getpid());
+	snprintf(interpreted, sizeof(interpreted), "%s/interpreted", dir);
+	if (mkdir(dir, 0700))
+		ksft_exit_fail_perror("create temporary directory");
+	if (make_interpreted(interpreted, hard)) {
+		unlink(interpreted);
+		rmdir(dir);
+		ksft_exit_fail_perror("create interpreter-only ELF");
+	}
+
+	ksft_set_plan(3);
+	hwcap = getauxval(AT_HWCAP);
+	fd = (1UL << ('F' - 'A')) | (1UL << ('D' - 'A'));
+	ksft_test_result((hwcap & fd) == (homogeneous ? fd : 0),
+			 "HWCAP retains the system-wide F+D contract\n");
+	run_case("hard-float executable: placement, affinity, fork and soft-float exec",
+		 soft, hard, asymmetric, required || disabled || homogeneous, cpuset);
+	run_case("interpreter-only requirement: placement, affinity, fork and soft-float exec",
+		 soft, interpreted, asymmetric, required || disabled || homogeneous, cpuset);
+	unlink(interpreted);
+	rmdir(dir);
+	ksft_finished();
+}
diff --git a/tools/testing/selftests/riscv/elf/float-abi.h b/tools/testing/selftests/riscv/elf/float-abi.h
new file mode 100644
index 000000000000..f9cb814af856
--- /dev/null
+++ b/tools/testing/selftests/riscv/elf/float-abi.h
@@ -0,0 +1,46 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef SELFTEST_RISCV_FLOAT_ABI_H
+#define SELFTEST_RISCV_FLOAT_ABI_H
+
+#include <asm/hwprobe.h>
+#include <asm/unistd.h>
+
+#define TEST_CPU_BITS 1024
+#define BITS_PER_WORD (8 * sizeof(unsigned long))
+#define HELPER_SKIP 4
+
+struct cpu_mask {
+	unsigned long bits[TEST_CPU_BITS / BITS_PER_WORD];
+};
+
+static inline int cpu_isset(unsigned int cpu, const struct cpu_mask *mask)
+{
+	return !!(mask->bits[cpu / BITS_PER_WORD] &
+		  (1UL << (cpu % BITS_PER_WORD)));
+}
+
+static inline int get_affinity(struct cpu_mask *mask)
+{
+	memset(mask, 0, sizeof(*mask));
+	return syscall(__NR_sched_getaffinity, 0, sizeof(*mask), mask);
+}
+
+static inline int query_cpus(struct cpu_mask *mask, unsigned long extensions)
+{
+	struct riscv_hwprobe pair = {
+		.key = RISCV_HWPROBE_KEY_IMA_EXT_0,
+		.value = extensions,
+	};
+
+	memset(mask, 0, sizeof(*mask));
+	if (syscall(__NR_riscv_hwprobe, &pair, 1, sizeof(*mask), mask,
+		    RISCV_HWPROBE_WHICH_CPUS))
+		return -1;
+	if (pair.key != RISCV_HWPROBE_KEY_IMA_EXT_0) {
+		errno = EINVAL;
+		return -1;
+	}
+	return 0;
+}
+
+#endif
-- 
2.47.3


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
