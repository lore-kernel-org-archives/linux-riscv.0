Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70E01606A31D
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 16:18:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uTP06HPi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WA5w53i2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=tIqfTY3LBWZ6+nVay6hTjyFoI4pq7GUngTaV4TGbc/k=; b=uTP06HPimJ5fMHU8wr8I1/Yv24
	pgB9OQS8ntCwzI77YUX/k6PWMLl7jkVZ5WRCpwBQLQBhFkv+rEfQMTYK6xNcwolkBWJN+ay2Kmh7z
	DvNOY6U1xfYTqiAHgg/v0pNb2SDx5YTPIAq5tJ21Qrk2C5d414lq8wu0EDwKyWe/v8qvQCI1pH1s4
	jFWJKQ77D+/F4pR5tmIQkZLZVQ1KCeRhikOLPs+4zcQ/GS8bIDHK5xpAu8tykforMhM7ITziOxAfJ
	7b/W4flWDjGZABdynKJ04ao1JOUiQWIQSDDwxEyBIlzQzDT+YuwlnfuDGtYM24oajPOghW7edG7iS
	D8IN+jJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKN8-0000000CbfA-3eaX;
	Wed, 09 Dec 2026 16:18:26 +0000
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKN4-0000000Cbdk-43FY
	for linux-riscv@lists.infradead.org;
	Wed, 09 Dec 2026 16:18:24 +0000
Received: by mail-ej1-x635.google.com with SMTP id a640c23a62f3a-c527383d51eso2420866b.0
        for <linux-riscv@lists.infradead.org>; Wed, 09 Dec 2026 08:18:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796833101; x=1797437901; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OdRJBxtmQbGvYgbYuaDPbXMbKxFY4gFTAtPgZypOSLc=;
        b=WA5w53i2Jbk4so5Cp8hUBneIaUtJMD5w5NxO4u2KWgx3fgtwYrt/XgCS+7gAiFmFte
         0gD4vsKa98rrN5E76ThJ+Ag7vosjaZoI6ZHJl8rA/k/JJO5iKbHQy4aE//9mBHbJLvw/
         FqcWLQydDONq5rzEsQWvfbQvtO1xaQwAYyflEF4xg/NGUyGyw+4WvvkTw8vPtSbVwa3O
         flOc/6KoljUswL7hWFlTtrlc2ryXKproSG1nq+WxTTrkmLT6PmThATnF8OsP6uNXzQCY
         0S6NfsmEjz6r2jh44w6aiNKXT2ijmXz/3wxcQPczraFvzOlY256BDif1hmRImGP1lnn8
         ErBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796833101; x=1797437901;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=OdRJBxtmQbGvYgbYuaDPbXMbKxFY4gFTAtPgZypOSLc=;
        b=NdOpLRvlivw7G730tV0zL4BiAYJc1TGyNiLfIdtL8WAxkxgiUm4hQ0IyXDxxBR15Qn
         VzvknpRQVxmWceWWf6fG3mDmbC8P32rUlM6GDgtXHIrI+0ZezntNSWybUsmM8hI2c/kL
         VlxBZ6oMJkQ3HyYZJGhCCVh+msJI92pM2PYppSSl+KuHmalNzf5L1rmqel9gZ0NDhKG/
         T5PEskmbZTqMhABm3mbXEe4JsAEDujms4iqRJRba0aH2gIG+gAoSnJMkTooq6SqE/6FE
         sRRuxy39rdR2TxoPDVN0/b+vAhHW3irn7NBx4/+mmP8OL6KG2Gwp79016kD31Lble/Ro
         0Caw==
X-Forwarded-Encrypted: i=1; AL+hErEHyZLy/rURnLVW11POEyAJDSwz2aQwyETrZINtWRjk5rPTz5IZDjXE3lmwN01TOWZu926VR0WWI2eh8A==@lists.infradead.org
X-Gm-Message-State: AB4q+uF7IOR2Jtoe+fmIMTVoN67pG6u1Sy2IpkonPiip1SSDomaIjoJB
	LumMHbQoDFJYze3zOIdtkRxZoWDAwMCU6ofGaOhDwL6GhANukqEulLby
X-Gm-Gg: AZFdTZfYsuLN9Ir/5xBbs5OEdMx1Y48bbj3l7cGWfqe8I3Vl5Z5q2SM2wli1aorFDc1
	IomcgPYVDfVbOwyrgRoYhrFeI0m+xKlQ3htTKXRjbuJq4h8x1krYFoLAIlUMhZijEv7vbHMtdS2
	YEwTdERVZH4NtB7gPFKEY0kPyJqm0vCiYZK+WrpEgFl7yTG1o+guURi9Ii6znZ7yJqMjgdzXOoR
	KLaTIOs7kff+MAaqxvrB4B0o8VxYbJ4cNa4Ee7T3C1xn9T5rLDwxCyHmOJw6S5OAHp4B7jpbTA2
	Wpn/D1bYJxNfjPMbOKp2hVVQQrqnEXaMEik4XxNBhlOI+5fa6ivDw/fHx1ghcnFLlUWPKDidOvz
	lKZEvzOGXVtYq0GXwv2hBHpIJzDsLBGC84oMEEhWfyA73FX5jelUynP2vpmQFhQxeqBGkQkYBwW
	XhIOaCmBt44LgWPQTZ06SQBBiehuJQ16sdLxE2WoXH1aOcoKMZohTx0TFB58QtdmuJ7jFeG96G5
	b/Jsn1Xt6Fvds9GsDKbS6aI3056PeJSB6n2xobEuNBQQpg5I05UVqQ6LhGlzAtdk/9uQ9g2/ZFK
	7sdsx01E1cmdiy95uz1trHNEpRJmViTGFgy9F/AtQKOUYoz5SNMqWNc7dNL+LgbuxDSytqIXkNO
	NhB3KK46vTw==
X-Received: by 2002:a17:906:3c19:b0:c52:6893:127f with SMTP id a640c23a62f3a-c557702c87bmr332832466b.24.1796833100382;
        Wed, 09 Dec 2026 08:18:20 -0800 (PST)
Received: from [127.0.1.1] (89-65-152-218.dynamic.play.pl. [89.65.152.218])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c11737sm90998866b.54.2026.12.09.08.18.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:18:19 -0800 (PST)
From: Roman 'Hedin' Storozhenko <romeusmeister@gmail.com>
Date: Wed, 09 Dec 2026 17:18:16 +0100
Subject: [PATCH v9] riscv: mm: Trace TLB flush requests
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-tlb_tracepoint-v9-1-3b1fa83dedc1@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33Qy2rDMBAF0F8JWtdFmtHLWfU/Sil6jBJBYgfbm
 Jbgf6+cRetatMs7cO4wc2cjDZlGdjzc2UBzHnPfldA+HVg4u+5ETY4lM+CguYW2mS7+fRpcoFu
 fu6mxUgqunFe8BVbQbaCUPx6Fr28ln/M49cPno38W6/TPqlk0ookpOopkyEjxcrq6fHkO/ZWtV
 TNsOPKKQ+GEwdoAMibl9xy/ueBCVRxXTgnLNei9xj2X/3NZeAK0Dny0ydCeqy03FVeFg9LJK2z
 RmbTnesttxXXhQkqjJRhreMXNltefN4XLEJDaNqI1bs/tDxdQ327X7db5SAiU+C++LMsX2RTQv
 GUCAAA=
X-Change-ID: 20260829-tlb_tracepoint-844105ab5092
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Jisheng Zhang <jszhang@kernel.org>, 
 =?utf-8?q?Radim_Kr=C4=8Dm=C3=A1=C5=99?= <rkrcmar@ventanamicro.com>, 
 =?utf-8?q?Bj=C3=B6rn_T=C3=B6pel?= <bjorn@kernel.org>, 
 Drew Fustini <fustini@kernel.org>, linux-riscv@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, 
 Roman 'Hedin' Storozhenko <romeusmeister@gmail.com>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_081823_181969_E69BAE81 
X-CRM114-Status: GOOD (  26.18  )
X-Spam-Score: -2.1 (--)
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

Make RISC-V TLB flush requests observable together with the
architecture-specific context available when the request reaches
the RISC-V implementation.

The generic tlb:tlb_flush event provides reason and page-count
information. At the RISC-V implementation level, additional
context is available, including the invalidation range and stride,
ASID, target CPU mask, and invalidation scope.

This context is useful for debugging and workload analysis. The
target CPU mask shows the address-space CPU footprint involved in
an invalidation, while range and stride distinguish requests at
different mapping granularities. The ASID and scope help correlate
requests with MM, scheduler, IPI, and firmware activity.

Add riscv_tlb:riscv_tlb_flush_request in flush_tlb_all() and
__flush_tlb_range(). Record start, size, stride, ASID (or the
no-ASID sentinel), whether an mm is associated with the request,
the target CPU mask and its weight, and the derived scope.

Record the complete target mask because CPU identity cannot be
reconstructed from a count. Calculate its weight from the recorded
bitmap so both fields agree even if mm_cpumask() changes during
recording.

The event describes an invalidation request before dispatch. It
does not report whether a remote flush uses SBI RFENCE or Linux
cross-CPU coordination, since that choice is effectively established
during initialization rather than made for each request.

The address field (start) may contain kernel virtual addresses
for flushes involving kernel mappings. Require perf tracepoint
permissions even for counting-only events, since perf filters
could otherwise reveal address information through event counts.

Apply the permission check only to non-inherited events.
Inherited events have already been authorized through their
parent. Rechecking permissions during inheritance can cause
fork() to fail when a privileged perf session monitors an
unprivileged task.

Document the event fields, request semantics, limitations, and
usage through tracefs and userspace tracing tools. Describe the
target CPU mask semantics for batched invalidations and clarify
that the all scope does not necessarily imply all online CPUs.

Earlier testing on QEMU virt with OpenSBI used local and shared-mm
mprotect()/munmap() workloads, exercising single, range, and
address-space invalidations. A MADV_PAGEOUT reclaim workload
exercised global flushes. All four scope values were observed.

Confirmed that trace-cmd records the event and that perf can count
it with sufficient privileges.

Tested local and shared-mm invalidations with
CONFIG_UBSAN_ALIGNMENT=y on QEMU virt without tracepoint-related
alignment warnings.

Repeated local and shared-mm mprotect() workloads on the updated
kernel base, observing single, range, and address-space
invalidations.

With perf_event_paranoid=0, verified that an unprivileged task
monitored by privileged perf can fork with event inheritance
enabled. Also tested with inheritance disabled. Direct
unprivileged attempts to count the event were denied, while
privileged counting succeeded.

Built with and without CONFIG_PERF_EVENTS.

Built and verified the RISC-V HTML documentation.

Signed-off-by: Roman 'Hedin' Storozhenko <romeusmeister@gmail.com>
---
Add a RISC-V tracepoint for observing TLB invalidation requests
before they are dispatched by the architecture-specific
implementation.

The generic tlb:tlb_flush event describes TLB flush activity using
reason and page-count information. The RISC-V event records
additional context, including the invalidation range and stride,
ASID, target CPU mask and its weight, and derived request scope.

This context helps correlate TLB invalidation activity with MM,
scheduler, IPI, and firmware activity. The event describes the
request rather than the execution backend. SBI RFENCE versus Linux
cross-CPU coordination is effectively determined at initialization
rather than selected independently for each request.

The target CPU mask weight is derived from the recorded bitmap to
keep both fields consistent under concurrent mm_cpumask() updates.
Since the address field (start) may contain kernel virtual
addresses, the event requires perf tracepoint permissions even
for counting-only access.

Tested on QEMU virt with OpenSBI using local and shared-mm
mprotect()/munmap() workloads. A MADV_PAGEOUT reclaim workload
on QEMU virt with APLIC+IMSIC exercised global flushes. All four
scope values -- single, range, address-space, and all -- were
observed.

Confirmed trace-cmd recording and privileged perf counting.
With perf_event_paranoid=0, unprivileged attempts to count the
event using perf were denied, as intended. The kernel was built
with and without CONFIG_PERF_EVENTS.

Tested local and shared-mm invalidations with
CONFIG_UBSAN_ALIGNMENT=y on QEMU virt without tracepoint-related
alignment warnings.
---
Reproduced the fork() failure reported by Sashiko on v8 and
verified the fix in v9. Direct unprivileged perf access remains
restricted.

Changes in v9:
- Fix perf event inheritance by skipping the permission check for
  inherited events.
- Document target CPU mask semantics for batched TLB invalidations.
- Clarify that scope=all does not necessarily imply all online CPUs.
- Rebase onto riscv/for-next (b06114f8e746).
- Link to v8: https://lore.kernel.org/r/20261209-tlb_tracepoint-v8-1-c724fb68536a@gmail.com

Changes in v8:
- Rebase on the current RISC-V for-next branch (c9b3feb61e61)
- Add documentation describing the trace event fields, request
  semantics, limitations, and usage.
- Link to v7: https://lore.kernel.org/r/20261019-tlb_tracepoint-v7-1-4cc3e99d387a@gmail.com

Changes in v7:
- Rename the tracepoint header to asm/tlb_trace.h to make its
  purpose explicit, as suggested by Steven Rostedt.
- Link to v6: https://lore.kernel.org/r/20261018-tlb_tracepoint-v6-1-14476427870f@gmail.com

Changes in v6:
- Change the scope field from u8 to u32 to ensure the dynamic
  CPU mask is properly aligned for bitmap operations.
- Verify local and shared-mm TLB flush tracing with
  CONFIG_UBSAN_ALIGNMENT=y on QEMU virt.
- Link to v5: https://lore.kernel.org/r/20261017-tlb_tracepoint-v5-1-256fb5393a7f@gmail.com

Changes in v5:
- Move the architecture-specific trace event definition under
  arch/riscv/, as requested by Steven Rostedt.
- Calculate target_mask_weight from the recorded CPU mask to
  keep both fields consistent under concurrent updates.
- Require perf tracepoint permissions for counting-only access,
  since the event may expose kernel virtual addresses.
- Link to v4: https://lore.kernel.org/r/20261015-tlb_tracepoint-v4-1-f238a2bd8f7e@gmail.com

Changes in v4:
- Drop unrelated whitespace-only changes in arch/riscv/mm/tlbflush.c.
- Link to v3: https://lore.kernel.org/all/20261015-tlb_tracepoint-v3-1-eef305a3bb63@gmail.com/

Changes in v3:
- Rebase on current RISC-V for-next.
- Thanks to Jisheng Zhang for pointing out that SBI RFENCE versus Linux
  cross-CPU coordination is effectively a system-wide choice established
  during initialization rather than a per-request decision.
- Drop the local/SBI RFENCE/cross-CPU path field.
- Rename the event from riscv_tlb_flush_path to
  riscv_tlb_flush_request and refocus it on the semantic TLB
  invalidation request.
- Emit one request event independently of the mechanism subsequently
  used to perform the invalidation.
- Address checkpatch.pl --strict alignment issues.
- Link to v2: https://lore.kernel.org/r/20260830-tlb_tracepoint-v2-1-e3c88c24df5b@gmail.com

Changes in v2:
- Use trace_call__riscv_tlb_flush_path() after the explicit
  trace_riscv_tlb_flush_path_enabled() check to avoid a second
  tracepoint static-key test, as suggested by Steven Rostedt.
- Link to v1: https://lore.kernel.org/r/20260829-tlb_tracepoint-v1-1-dfdaede7e741@gmail.com
---
 Documentation/arch/riscv/index.rst     |   1 +
 Documentation/arch/riscv/tlb-trace.rst | 138 +++++++++++++++++++++++++++++++++
 arch/riscv/include/asm/tlb_trace.h     | 103 ++++++++++++++++++++++++
 arch/riscv/mm/tlbflush.c               |  45 ++++++++++-
 4 files changed, 283 insertions(+), 4 deletions(-)

diff --git a/Documentation/arch/riscv/index.rst b/Documentation/arch/riscv/index.rst
index ac535c52d509..a5450811e4af 100644
--- a/Documentation/arch/riscv/index.rst
+++ b/Documentation/arch/riscv/index.rst
@@ -9,6 +9,7 @@ RISC-V architecture
     boot
     boot-image-header
     vm-layout
+    tlb-trace
     hwprobe
     patch-acceptance
     uabi
diff --git a/Documentation/arch/riscv/tlb-trace.rst b/Documentation/arch/riscv/tlb-trace.rst
new file mode 100644
index 000000000000..0959f4c59005
--- /dev/null
+++ b/Documentation/arch/riscv/tlb-trace.rst
@@ -0,0 +1,138 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+========================
+RISC-V TLB Flush Tracing
+========================
+
+Overview
+========
+
+The RISC-V Linux kernel provides the
+``riscv_tlb:riscv_tlb_flush_request`` trace event to observe TLB
+invalidation requests at the architecture-specific implementation.
+The event records the virtual address range, stride, ASID, target CPU
+mask, and derived request scope.
+
+This information can help correlate TLB invalidation requests with
+memory management, scheduler, IPI, and firmware activity. The event
+reports the request before dispatch; it does not identify the mechanism
+used to carry it out or confirm that a particular hart invalidated its
+TLB. In particular, it does not distinguish SBI RFENCE from Linux
+cross-CPU coordination.
+
+Event fields
+============
+
+``start``
+    Starting virtual address supplied with the invalidation request.
+    It is not a meaningful range boundary for a full global flush.
+    Requests involving kernel mappings may contain kernel virtual
+    addresses.
+
+``size``
+    Size of the requested range in bytes. ``FLUSH_TLB_MAX_SIZE``
+    denotes a full-range invalidation.
+
+``stride``
+    Invalidation granularity supplied to the RISC-V implementation.
+    It may be zero for a full global flush.
+
+``asid``
+    Address-space identifier, or ``FLUSH_TLB_NO_ASID`` when no ASID
+    is specified. ASIDs can be reused and must not be treated as
+    persistent identifiers of address spaces.
+
+``has_mm``
+    Whether the request is associated with an ``mm_struct``.
+
+``target_cpus``
+    CPU mask associated with the request. For an mm-associated
+    request, it reflects the relevant address-space CPU mask.
+    For batched invalidations, it reflects the accumulated batch
+    CPU mask. For global and kernel-range flushes, it reflects
+    the online CPU mask. It does not prove which CPUs or harts
+    actually performed an invalidation.
+
+``target_mask_weight``
+    Number of CPUs in the recorded ``target_cpus`` bitmap.
+
+``scope``
+    Derived invalidation scope:
+
+    * ``single``: a range no larger than one stride.
+    * ``range``: a range larger than one stride.
+    * ``address-space``: a full-range request with an associated
+      ``mm_struct``.
+    * ``all``: a full-range request without an associated
+      ``mm_struct``. It does not necessarily target all online CPUs.
+
+Using the event
+===============
+
+The event is available through tracefs when kernel event tracing is
+configured. The commands below assume tracefs is mounted at
+``/sys/kernel/tracing`` and are run with sufficient privileges.
+
+Inspect the available event fields::
+
+    # cat /sys/kernel/tracing/events/riscv_tlb/riscv_tlb_flush_request/format
+
+To record requests, clear the current trace buffer and enable the event::
+
+    # cd /sys/kernel/tracing
+    # echo > trace
+    # echo 1 > events/riscv_tlb/riscv_tlb_flush_request/enable
+
+Run a workload that changes memory mappings or permissions, for example
+one using ``munmap()`` or ``mprotect()``. Then disable the event and
+read the buffer::
+
+    # echo 0 > events/riscv_tlb/riscv_tlb_flush_request/enable
+    # cat trace
+
+``trace_pipe`` can be used instead of ``trace`` to consume events as
+they occur. Clearing ``trace`` affects the current tracing instance;
+avoid doing so while another tracing session is using it.
+
+Example output
+==============
+
+The following lines were captured in separate QEMU ``virt`` test runs.
+Addresses, ASIDs, CPU masks, and timestamps depend on the workload and
+system configuration::
+
+    tlb_workload-ri-290 [000] ...5. 748.436198: riscv_tlb_flush_request: start=0xfffffffffff000 size=0x1000 stride=0x1000 asid=0x158 has_mm=1 target_mask_weight=1 target_cpus=00000000,00000001 scope=single
+    tlb_workload-ri-290 [000] ...1. 748.580051: riscv_tlb_flush_request: start=0x7fff891e2000 size=0x20000 stride=0x1000 asid=0x158 has_mm=1 target_mask_weight=2 target_cpus=00000000,00000003 scope=range
+    tlb_scope_all-r-309 [000] ...1. 986.214468: riscv_tlb_flush_request: start=0 size=0xffffffffffffffff stride=0x1000 asid=0xffffffffffffffff has_mm=0 target_mask_weight=3 target_cpus=0-2 scope=all
+
+The first request covers one 4 KiB stride. The second covers a 128 KiB
+range and records two target CPUs (mask ``0x3``). The last is an
+mm-independent full-range request; its target mask includes CPUs 0-2.
+The different CPU-mask representations reflect tracing output options.
+
+Userspace tools
+---------------
+
+The event may also be recorded with the external ``trace-cmd`` tool::
+
+    # trace-cmd record -e riscv_tlb:riscv_tlb_flush_request ./workload
+    # trace-cmd report
+
+It is also accessible to perf and other tools supporting kernel trace
+events, subject to access permissions. For general tracefs usage and
+event filtering, see ``Documentation/trace/events.rst``.
+
+Limitations
+===========
+
+This event describes a Linux TLB invalidation request, not hardware TLB
+state, the execution path within firmware, or completion of remote
+invalidation operations.
+
+The recorded CPU mask and its weight agree, but copying a concurrently
+changing mask does not provide an atomic snapshot of all CPU or
+address-space state.
+
+Since the event can contain kernel virtual addresses, access to its
+trace data must be appropriately restricted. Perf access permissions
+also apply to counting-only use of this event.
diff --git a/arch/riscv/include/asm/tlb_trace.h b/arch/riscv/include/asm/tlb_trace.h
new file mode 100644
index 000000000000..d20f1f2da2c5
--- /dev/null
+++ b/arch/riscv/include/asm/tlb_trace.h
@@ -0,0 +1,103 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#undef TRACE_SYSTEM
+#define TRACE_SYSTEM riscv_tlb
+
+#if !defined(_TRACE_RISCV_TLB_TRACE_H) || defined(TRACE_HEADER_MULTI_READ)
+#define _TRACE_RISCV_TLB_TRACE_H
+
+#include <linux/cpumask.h>
+#include <linux/tracepoint.h>
+#include <linux/perf_event.h>
+
+#ifndef _TRACE_RISCV_TLB_ENUMS
+#define _TRACE_RISCV_TLB_ENUMS
+
+enum riscv_tlb_flush_scope {
+	RISCV_TLB_FLUSH_SCOPE_SINGLE,
+	RISCV_TLB_FLUSH_SCOPE_RANGE,
+	RISCV_TLB_FLUSH_SCOPE_ADDRESS_SPACE,
+	RISCV_TLB_FLUSH_SCOPE_ALL,
+};
+
+#endif /* _TRACE_RISCV_TLB_ENUMS */
+
+TRACE_DEFINE_ENUM(RISCV_TLB_FLUSH_SCOPE_SINGLE);
+TRACE_DEFINE_ENUM(RISCV_TLB_FLUSH_SCOPE_RANGE);
+TRACE_DEFINE_ENUM(RISCV_TLB_FLUSH_SCOPE_ADDRESS_SPACE);
+TRACE_DEFINE_ENUM(RISCV_TLB_FLUSH_SCOPE_ALL);
+
+#define show_riscv_tlb_flush_scope(scope) \
+	__print_symbolic(scope, \
+		{ RISCV_TLB_FLUSH_SCOPE_SINGLE,        "single" }, \
+		{ RISCV_TLB_FLUSH_SCOPE_RANGE,         "range" }, \
+		{ RISCV_TLB_FLUSH_SCOPE_ADDRESS_SPACE, "address-space" }, \
+		{ RISCV_TLB_FLUSH_SCOPE_ALL,           "all" })
+
+/*
+ * Record the invalidation request received by the RISC-V architecture code
+ *
+ * The target CPU mask represents the CPUs Linux intends to cover for the
+ * request. It can be correlated with per-CPU activity, but does not describe
+ * which harts ultimately performed an invalidation.
+ *
+ * The ASID is hardware-visible and may be reused. It must not be treated as a
+ * persistent identifier for an mm.
+ *
+ * The stride describes the invalidation granularity supplied to the RISC-V
+ * implementation.
+ *
+ * The event records the invalidation request before it is dispatched. It does
+ * not describe the mechanism used to execute the request.
+ *
+ */
+TRACE_EVENT(riscv_tlb_flush_request,
+	    TP_PROTO(unsigned long start, unsigned long size,
+		     unsigned long stride, unsigned long asid, bool has_mm,
+		     const struct cpumask *cmask,
+		     enum riscv_tlb_flush_scope scope),
+
+	TP_ARGS(start, size, stride, asid, has_mm, cmask, scope),
+
+	TP_STRUCT__entry(__field(unsigned long, start)
+		__field(unsigned long, size)
+		__field(unsigned long, stride)
+		__field(unsigned long, asid)
+		__field(bool, has_mm)
+		__field(unsigned int, target_mask_weight)
+		__cpumask(target_cpus)
+		__field(u32, scope)
+	),
+
+	TP_fast_assign(__entry->start = start;
+		__entry->size = size;
+		__entry->stride = stride;
+		__entry->asid = asid;
+		__entry->has_mm = has_mm;
+		__assign_cpumask(target_cpus, cpumask_bits(cmask));
+		__entry->target_mask_weight = cpumask_weight((const struct cpumask *)
+						     __get_cpumask(target_cpus));
+		__entry->scope = scope;
+	),
+
+	TP_printk("start=%#lx size=%#lx stride=%#lx asid=%#lx has_mm=%d target_mask_weight=%u target_cpus=%s scope=%s",
+		  __entry->start, __entry->size, __entry->stride,
+		  __entry->asid, __entry->has_mm,
+		  __entry->target_mask_weight, __get_cpumask(target_cpus),
+		  show_riscv_tlb_flush_scope(__entry->scope))
+);
+
+#ifdef CONFIG_PERF_EVENTS
+TRACE_EVENT_PERF_PERM(riscv_tlb_flush_request,
+		      p_event->parent ? 0 : perf_allow_tracepoint());
+#endif
+
+#endif /* _TRACE_RISCV_TLB_TRACE_H */
+
+#undef TRACE_INCLUDE_PATH
+#undef TRACE_INCLUDE_FILE
+
+#define TRACE_INCLUDE_PATH asm
+#define TRACE_INCLUDE_FILE tlb_trace
+
+/* This part must be outside protection. */
+#include <trace/define_trace.h>
diff --git a/arch/riscv/mm/tlbflush.c b/arch/riscv/mm/tlbflush.c
index a74a7d5258aa..815867c34e18 100644
--- a/arch/riscv/mm/tlbflush.c
+++ b/arch/riscv/mm/tlbflush.c
@@ -9,6 +9,9 @@
 #include <asm/mmu_context.h>
 #include <asm/cpufeature.h>
 
+#define CREATE_TRACE_POINTS
+#include <asm/tlb_trace.h>
+
 #define has_svinval()	riscv_has_extension_unlikely(RISCV_ISA_EXT_SVINVAL)
 
 /*
@@ -63,6 +66,32 @@ void local_flush_tlb_kernel_range(unsigned long start, unsigned long end)
 	local_flush_tlb_range_asid(start, end - start, PAGE_SIZE, FLUSH_TLB_NO_ASID);
 }
 
+static enum riscv_tlb_flush_scope
+riscv_tlb_get_flush_scope(unsigned long size, unsigned long stride, bool has_mm)
+{
+	if (size == FLUSH_TLB_MAX_SIZE)
+		return has_mm ? RISCV_TLB_FLUSH_SCOPE_ADDRESS_SPACE :
+			RISCV_TLB_FLUSH_SCOPE_ALL;
+
+	return size <= stride ? RISCV_TLB_FLUSH_SCOPE_SINGLE :
+		RISCV_TLB_FLUSH_SCOPE_RANGE;
+}
+
+static __always_inline void
+riscv_tlb_trace_flush_request(const struct cpumask *cmask, unsigned long start,
+			      unsigned long size, unsigned long stride,
+			      unsigned long asid, bool has_mm)
+{
+	enum riscv_tlb_flush_scope scope;
+
+	if (!trace_riscv_tlb_flush_request_enabled())
+		return;
+
+	scope = riscv_tlb_get_flush_scope(size, stride, has_mm);
+	trace_call__riscv_tlb_flush_request(start, size, stride, asid, has_mm,
+					    cmask, scope);
+}
+
 static void __ipi_flush_tlb_all(void *info)
 {
 	local_flush_tlb_all();
@@ -70,12 +99,18 @@ static void __ipi_flush_tlb_all(void *info)
 
 void flush_tlb_all(void)
 {
-	if (num_online_cpus() < 2)
+	riscv_tlb_trace_flush_request(cpu_online_mask, 0,
+				      FLUSH_TLB_MAX_SIZE, 0,
+				      FLUSH_TLB_NO_ASID, false);
+
+	if (num_online_cpus() < 2) {
 		local_flush_tlb_all();
-	else if (riscv_use_sbi_for_rfence())
-		sbi_remote_sfence_vma_asid(NULL, 0, FLUSH_TLB_MAX_SIZE, FLUSH_TLB_NO_ASID);
-	else
+	} else if (riscv_use_sbi_for_rfence()) {
+		sbi_remote_sfence_vma_asid(NULL, 0, FLUSH_TLB_MAX_SIZE,
+					   FLUSH_TLB_NO_ASID);
+	} else {
 		on_each_cpu(__ipi_flush_tlb_all, NULL, 1);
+	}
 }
 
 struct flush_tlb_range_data {
@@ -105,6 +140,8 @@ static void __flush_tlb_range(struct mm_struct *mm,
 
 	cpu = get_cpu();
 
+	riscv_tlb_trace_flush_request(cmask, start, size, stride, asid, !!mm);
+
 	/* Check if the TLB flush needs to be sent to other CPUs. */
 	if (cpumask_any_but(cmask, cpu) >= nr_cpu_ids) {
 		local_flush_tlb_range_asid(start, size, stride, asid);

---
base-commit: b06114f8e74680fa61f5f3fd403ab9f21c01e5f7
change-id: 20260829-tlb_tracepoint-844105ab5092

Best regards,
-- 
Roman 'Hedin' Storozhenko <romeusmeister@gmail.com>


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
