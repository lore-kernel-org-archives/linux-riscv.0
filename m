Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C147606A32D
	for <linux-riscv@archiver.kernel.org>; Fri, 18 Dec 2026 18:04:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AVkK3vlB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lO79CB0N
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AkQFU2q294D6/dNBSK3fCHtqRlAkKNjz2bMTt+p7+/c=; b=AVkK3vlByUsD28Hvd3q1JR8sou
	YTE5kC1gWZKvsYT4sKJ877dKSy1S09FV36ZC6Fh8K9wrEbQtLGNjL2tw5UbTXChZ3SbiPRPPYzY2N
	wYFm4LGg7ech2Zxo0S368s5Ltc6+7ucD0k+AdVhkGVrwY4zxjxk6fv8MwFRHXdHq1cL84QzC3XUBc
	TsSdezseANlyBDliyAPFyyE5kGEV8Yedg9Em5Bpt9+l754gwmWy+2SAO8nSf8+52xPZyo9812Ktdi
	4SDv/oaZLfpknxuog4qsLQJMx+2IeahjhQz/Jye+0YHutEKorIQWD/64QGAvuWJBiq2ge/Hr89ykz
	SEQYyQPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xecJn-00000003KZm-2tW1;
	Fri, 18 Dec 2026 18:04:35 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xecJf-00000003KWt-3KtJ
	for linux-riscv@lists.infradead.org;
	Fri, 18 Dec 2026 18:04:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8BC79434B7;
	Fri, 18 Dec 2026 18:04:27 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797617067;
	b=jQFvqqsjkL7FGaiy1yRo7sixkeNfLgiUZzk/bsP10XU7TO63Eqojj/NmCBZ+ltgm4grY
	 EYMc3KRoBgZ73+BOKLMuPQcNtPr0aE17X8QY5LxzjcrXHicQYXlcjbaKa1+We+IRbrR8O
	 2/1G7qpNerVZWJtgUHX8jrODdhOyT8r1Hev0Xyh/+4ygHB5CiuBJX+0sHZNnuD/4xY690
	 +vQpPe7waFf0TxiSckyWZghdbR5JIupszg/5XyC8GMw2XAD03876uG6rpEdTKBxdVmt4K
	 LidY8Umc4w/InD/QlGFHrpM8s84/L3XzQceFvbW42+ZjLa/kt+ItUiK3fsOJ6iBbMcA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797617067;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vEV4D25Fhgpamh0TEtdFCQ0DYhMSM/brWERtwZMU4HM=;
	b=Iv9eN510eS37faxDlgC5P35T1WrWr8b21DhWV/PMUM1A32EnYkQ5sdWDj8c/3qgTz4V7
	 ahttoe2oXgxsmObZ9fQMMiYl6VP2rpuvsqoBivaAI9G635zL2qSBlr54WcCmqPX/VqbLD
	 jktaWBH2gJPctSwxH+UepPO97rftWu088kqcR35uthayMUkt8U/lYHzqNjVY6wnJaEcXf
	 eX6EHUsETSki8Ji5mh1nPYI5cjZ5jANwMcdjt6u5gkBW7jjq3D32CHBEbGlldKh3QLbb6
	 NNa1MHHhcMr4SNug4m5P+hlYXSL1/X6DcQlSV5JU9lXkpyz0P86jogOsNq9YCJ7+b4g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 413EA1F000D9;
	Fri, 18 Dec 2026 18:04:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797617067;
	bh=vEV4D25Fhgpamh0TEtdFCQ0DYhMSM/brWERtwZMU4HM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lO79CB0NKyyXLgoivh56YPjxnc9EH3uo739G8RMSQNAVLRxASrkUK/wzT4us7vGNY
	 s0ipJRz9Pk1/HZmR2LlDqkdTjgOO9KRckxeLdoyq9vWwixG/5pi+7//dpu7tXrUAa/
	 v8Yn3LMBV9GvUXN5SA4tNuM6sFRk4mFcPmDAPVZy3UxvKFLUm/FSSegCZWnkMT71Og
	 q9rYpNRa+njJjUQVRYcdzKlMT0BKMXh6LEJkI3hbTlh4eS1Gf2WEXPTlYQnclYI1Tt
	 lich1p84gKidK0ixsDdr4FfTB7jd7+iKTZ5T6oIZ7wlkGjPzzreTjx+uQLhszl2AaP
	 kxLbGLxF/IRNw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B503F55452;
	Fri, 18 Dec 2026 18:04:25 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Date: Fri, 18 Dec 2026 11:04:28 -0700
Subject: [PATCH v4 7/7] selftests/ftrace: Add concurrent static_call and
 jump_label batch test
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261218-tracepoint-batch-v4-7-332f72c47853@gmail.com>
References: <20261218-tracepoint-batch-v4-0-332f72c47853@gmail.com>
In-Reply-To: <20261218-tracepoint-batch-v4-0-332f72c47853@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>, 
 Josh Poimboeuf <jpoimboe@kernel.org>, Jason Baron <jbaron@akamai.com>, 
 Alice Ryhl <aliceryhl@google.com>, Steven Rostedt <rostedt@goodmis.org>, 
 Ard Biesheuvel <ardb@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
 "H. Peter Anvin" <hpa@zytor.com>, Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Shuah Khan <shuah@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, linux-riscv@lists.infradead.org, 
 Jim Cromie <jim.cromie@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797617063; l=4147;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=gOO+sGoqA2K0b6JkwMwBNBSxkhHLjJybZURrLgKqqRk=;
 b=p2hTG70FEkJONPsUWFM24evDINM/VZaLOR9xC8n7DUv01tVsBb2/87cLZx2EIyPatIl2882mZ
 OJ2gBYWo2PyA7g6xIGncaieKGkJvdLeEngdFaa7iRtGt4cKKzaKKdlY
X-Developer-Key: i=jim.cromie@gmail.com; a=ed25519;
 pk=C6E5ODlPQo7ZBynATXH9wg7K6HxP0pIXyf4s38Qw0XE=
X-Endpoint-Received: by B4 Relay for jim.cromie@gmail.com/20260203 with
 auth_id=958
X-Original-From: Jim Cromie <jim.cromie@gmail.com>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Reply-To: jim.cromie@gmail.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jim Cromie <jim.cromie@gmail.com>

Add an ftrace selftest that concurrently toggles mass set_event
enable/clear (static_call_batch via tracepoint_batch) and
function_graph tracing (static_call_update) against dynamic_debug
pr_debug enabling/disabling (static_key_batch under jump_label_mutex),
then verifies set_event enable/clear counts, to catch cross-subsystem
races on x86 text patching.  Enable CONFIG_DYNAMIC_DEBUG=y in
tools/testing/selftests/ftrace/config so kselftest-merge kernels run
the test.

Signed-off-by: Jim Cromie <jim.cromie@gmail.com>
---
 tools/testing/selftests/ftrace/config              |   1 +
 .../ftrace/test.d/event/event-batch-race.tc        | 113 +++++++++++++++++++++
 2 files changed, 114 insertions(+)

diff --git a/tools/testing/selftests/ftrace/config b/tools/testing/selftests/ftrace/config
index 29f05f7c6e2c..a6f42664aba9 100644
--- a/tools/testing/selftests/ftrace/config
+++ b/tools/testing/selftests/ftrace/config
@@ -3,6 +3,7 @@ CONFIG_BOOTTIME_TRACING=y
 CONFIG_BPF_SYSCALL=y
 CONFIG_DEBUG_INFO_BTF=y
 CONFIG_DEBUG_INFO_DWARF4=y
+CONFIG_DYNAMIC_DEBUG=y
 CONFIG_EPROBE_EVENTS=y
 CONFIG_FPROBE=y
 CONFIG_FPROBE_EVENTS=y
diff --git a/tools/testing/selftests/ftrace/test.d/event/event-batch-race.tc b/tools/testing/selftests/ftrace/test.d/event/event-batch-race.tc
new file mode 100644
index 000000000000..7d5a315b3928
--- /dev/null
+++ b/tools/testing/selftests/ftrace/test.d/event/event-batch-race.tc
@@ -0,0 +1,113 @@
+#!/bin/sh
+# SPDX-License-Identifier: GPL-2.0
+# description: event tracing - concurrent static_call and jump_label batching
+# requires: set_event function_graph:tracer
+
+do_reset() {
+	reset_tracer || :
+	echo > set_event || :
+	clear_trace || :
+}
+
+fail() { #msg
+	echo "$1"
+	exit_fail
+}
+
+DD_CTL="/proc/dynamic_debug/control"
+if [ ! -w "$DD_CTL" ]; then
+	echo "$DD_CTL not writable"
+	exit_unsupported
+fi
+
+dd_prefix=
+for p in drivers/base/ drivers/acpi/ kernel/ fs/ net/; do
+	if awk -v pfx="$p" '!/^#/ && index($1, pfx) == 1 && $NF !~ /^class:/ { found=1; exit } END { exit !found }' "$DD_CTL"; then
+		dd_prefix=$p
+		break
+	fi
+done
+if [ -z "$dd_prefix" ]; then
+	dd_prefix=$(awk '!/^#/ && $NF !~ /^class:/ {
+		sub(/:.*/, "", $1); sub(/[^\/]+$/, "", $1); print $1; exit
+	}' "$DD_CTL")
+fi
+if [ -z "$dd_prefix" ]; then
+	echo "no dynamic_debug callsites"
+	exit_unsupported
+fi
+
+saved_dd=$(awk -v pfx="$dd_prefix" '
+	!/^#/ && index($1, pfx) == 1 && $3 ~ /p/ && $NF !~ /^class:/ {
+		print "file " $1 " +p"
+	}' "$DD_CTL")
+
+# Stress concurrent static_call_batch() (via set_event) and
+# static_call_update() (via function_graph) against jump_label
+# static_key_batch() (via dynamic_debug).
+cleanup() {
+	if [ -n "${pid_sc:-}" ]; then
+		kill "$pid_sc" 2>/dev/null || :
+		wait "$pid_sc" 2>/dev/null || :
+		pid_sc=
+	fi
+	if [ -n "${pid_dd:-}" ]; then
+		kill "$pid_dd" 2>/dev/null || :
+		wait "$pid_dd" 2>/dev/null || :
+		pid_dd=
+	fi
+	echo "file ${dd_prefix}* -p" > "$DD_CTL" 2>/dev/null || :
+	if [ -n "$saved_dd" ]; then
+		printf '%s\n' "$saved_dd" | while IFS= read -r q; do
+			echo "$q" > "$DD_CTL" 2>/dev/null || :
+		done
+	fi
+	do_reset
+}
+trap cleanup EXIT
+trap 'exit 1' INT TERM HUP
+
+(
+	i=0
+	while [ "$i" -lt 6 ]; do
+		echo '*:*' > set_event
+		echo > set_event
+		echo function_graph > current_tracer
+		echo nop > current_tracer
+		i=$((i + 1))
+	done
+) &
+pid_sc=$!
+
+(
+	i=0
+	while [ "$i" -lt 6 ]; do
+		echo "file ${dd_prefix}* +p" > "$DD_CTL"
+		echo "file ${dd_prefix}* -p" > "$DD_CTL"
+		i=$((i + 1))
+	done
+) &
+pid_dd=$!
+
+rc=0
+wait "$pid_sc" || rc=$?
+pid_sc=
+wait "$pid_dd" || rc=$?
+pid_dd=
+if [ "$rc" -ne 0 ]; then
+	fail "background worker failed ($rc)"
+fi
+
+# Verify mass event enable armed events and clear_events disarms them.
+echo '*:*' > set_event
+count=$(wc -l < set_event)
+if [ "$count" -eq 0 ]; then
+	fail "set_event empty after enable"
+fi
+echo > set_event
+count=$(wc -l < set_event)
+if [ "$count" -ne 0 ]; then
+	fail "set_event not empty after clear"
+fi
+
+exit 0

-- 
2.56.1



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
