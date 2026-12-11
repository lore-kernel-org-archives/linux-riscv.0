Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25530606A330
	for <linux-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 01:55:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wAYWviqw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ueCO+puv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=4/+9H82AMKybllwTNu75AEa3hwgYqsUHIDoaqT9nU8Y=; b=wAYWviqwPRv3zYSF86tX2AEU3V
	WZrnvRo4lDnDQ/P2Kma9uzeNAR8V76u/NyassX3jWpFw87UCByKDZoMgUisfYfWQHthf5+yXBzNcR
	tVUJVa0yhl4RveHeJlj9GcOJLuUxiX6dgybWnht3AA9BC5pF+vyj+3j973vjukQO3btolvRE+y850
	5TiHihWzORf82x7s6NT650+HAt92Q4BAocqdFMTy4isZoC9XKOsvMaaVtphsqU/VBMybWpXmOpudn
	vGhRHriGYezI0ljlQ2GdWAhumZs9yU/Qy80kyzNMQMrv5j3fKGBJJnERSsulT53pRPZt+id4POAXx
	s5PlS92g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpqr-0000000H40S-3Kb4;
	Fri, 11 Dec 2026 01:55:13 +0000
Received: from mail-qt1-x830.google.com ([2607:f8b0:4864:20::830])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpqo-0000000H3zi-3lOs
	for linux-riscv@lists.infradead.org;
	Fri, 11 Dec 2026 01:55:12 +0000
Received: by mail-qt1-x830.google.com with SMTP id d75a77b69052e-55d846e884eso2365081cf.2
        for <linux-riscv@lists.infradead.org>; Thu, 10 Dec 2026 17:55:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796954109; x=1797558909; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PRanIbnR3hDKXDqF2sjaTsV+z06KtG7Egr5U+ihPVUE=;
        b=ueCO+puv5ZNL+QoZK10vIwtsQzqUtInsBd6ed8mlGwO5tc2/23jXWsdAnpRRb9RYGG
         5gqTM3CQLplZnbaX8v5RjRlhNJ8aZmMfGNBayvaTlZyjvJEJk9jgukvauN405UKJC9fo
         pupz9flAC5lRP58xSjQc9cbF07P9UZKwLzO1ikBT7q1haG5mTmZmMboa2E9lQWexT07t
         yhPMgLAN2E/Wi+0bvL5OD1Az35D9db3A1eI8mYo7qt6WEeSKeNaHhX9JwTTUxCZbrKOq
         gNBMrnmNNiHDryHkNVH24dFeeeWoUQbChgKGdK1i/gVHI2ESvAY68ezc3pPqnFPay08+
         IiLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796954109; x=1797558909;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PRanIbnR3hDKXDqF2sjaTsV+z06KtG7Egr5U+ihPVUE=;
        b=MQBoFCJEKcrW2xp4gN2dBgeawn+sqLDzEuRWH0U88djxBu7Jp/5UdxvU+hisiod+2b
         NUn55h4gZqvU7eMuPR2qp/0tRHhLIbyl3G9fjwhJdZ7ZC9rq9KMV7ceD+/AV4iXZCF3z
         qUMKDNgXP5l93OMy8rhLvbsUv3ZivVB9/1oF8c/DBD+M0iduPFqzOsNx/1fBh3dxQHPL
         ZnZDEHCcevRmhXvqCrvH44aF4iqmxvIoKpyJkYZ/v3viF+zLHOW7KwRIfBiFN5fX8ZTV
         N+hMgTlX/PR86APmimYzFmPyN1ZaohF6MwkvxzQSLpPeGHkkxxeTo3KAOhZVSXxEI+wR
         0/nA==
X-Forwarded-Encrypted: i=1; AL+hErFvHOG/atn8bZpsCoc9xTLEH8BxqpE7oHh8sOhLOYVNnv6QuhBJ4kNKnnL5Dt6xVgVAKskIntBvqyn8WA==@lists.infradead.org
X-Gm-Message-State: APuU4Z+i2YfjtBDj5bZ7X1D8APDYunSJOKANJNhM4am9w4NEiCnpuvfx
	QL0Ho2s7+TI6obFLcUWIM7awz455N2p4u2wgKSj8qTyzZnZe1rd6Bj6a
X-Gm-Gg: AZFdTZfk2TzQ0fhhYFms8Pdd1tVZuFKesqr5EmFDUH0bqLusYShwqrKAT+hR0tf/WF0
	MZ5IS0VLIyId/bSVDkxi769zHprTlhMRS6jm8wRtXixGM43ro67uLUefZH8//UVbRGJRhtb/9bj
	mQt9PMN0XUCyDmK8FQyJZbx8x22MwYq+V/nZoA6kV3VB1177se+T7oIyqn5oi7jSoxk0WNZ7T/a
	rXD5T/nGiQ/x7e83mWnHnoTOBNVEeWUnyWO0o/b+u7/99Ptb4nOuQq9VgHAZqBGzKlQxFzgNNO5
	XrN9EOTLDQRY5/9zzfQWryw/tpGhPp0Jwqt0qG3uf4dApRHN02SWF8PlA1uUKW0v+SCj+gu+IzR
	XT5DhMFWrHMqtN0dDVoT+W1iYE4Sh/Bp6xiI0euSOtnol3vv//lhj5pWB4ZcvcktHer3+04OfvX
	VYjlVgw3UTikvjBwicwgtXgWdPArhL6JDxxyHtBmwlGf9SoYIk/s/oEvq+Rxi1BG6LlMOE55pE5
	LZh+2FYhDsj8c7ZUdIsOfOJNeQHJm3g5oTZ4uvT+jpmzYKNqMXFQOJuySSLn5lSS6qujUULvgJz
	tD0Ep73/a9Buf7ScnZAwgxnapIbYeo3Rxoq/7JE4jcxFOz8Ozvt7iHXixoX+Be0E+JMgnIPwLl0
	IRVeDncAzEJ/ue1JIkoDFdnlGplDMigFhyNokKykALtrIHSRl2sadj04=
X-Received: by 2002:a05:620a:7084:b0:947:90cc:f151 with SMTP id af79cd13be357-94ae6b0c64emr156422785a.7.1796954109158;
        Thu, 10 Dec 2026 17:55:09 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4c01c65sm106127685a.24.2026.12.10.17.55.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 17:55:08 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Masami Hiramatsu <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	x86@kernel.org,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	linux-trace-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-riscv@lists.infradead.org,
	linux-s390@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH v3 0/2] rethook: link the node before replacing the return address
Date: Thu, 10 Dec 2026 17:55:00 -0800
Message-Id: <20261211015502.55084-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_175510_973548_35C81883 
X-CRM114-Status: GOOD (  14.45  )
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

rethook_hook() replaces the return address of the probed function with
arch_rethook_trampoline before the node that holds the real address is
on current->rethooks.  A stack unwinder that runs in between, from an
interrupt or an NMI, finds the trampoline address but no node for it,
and the stack trace ends at the probed function.

The fix follows the order that Masami Hiramatsu asked for [1]: save the
real return address in the node, link the node with ordered stores, and
only then replace the return address.

  Patch 1 adds __llist_add_local() to llist.h.
  Patch 2 is the fix.  It moves the store of the trampoline address out
          of arch_rethook_prepare() into a new arch_rethook_set_return(),
          on the five architectures that have rethook, and links the
          node between the two calls.

Testing, on v7.4-rc5 without and with the series:

x86-64 (KVM guest): return probes on 44 functions, call chains sampled
by a cycles perf event for 60 seconds.  Chains cut short in
rethook_hook(): 415 of 120527 without the series, 0 of 121677 with it.
The kprobes KUnit test and the kprobe, dynevent and ftrace selftests
give the same results without and with the series.  A KASAN and lockdep
kernel with the series reports nothing under the same load.

riscv64, s390x, ppc64le: cross-built with gcc 12 and booted in QEMU
(TCG).  The kprobes KUnit test passes without and with the series.
riscv64 and ppc64le were booted with v2; kernel/trace/rethook.o,
kprobes.o and the arch rethook.o compile to the same code with v3
there.

loongarch64: build-tested only (gcc 14.2).  I could not boot it in the
QEMU that I have.

Changes in v3:
- Patch 1: the helper is renamed to __llist_add_local(), has a
  kernel-doc comment that states its rules, and returns bool like
  __llist_add() (Steven Rostedt, Masami Hiramatsu, Sashiko).
- Patches 2 and 3 of v2 are one patch (Masami Hiramatsu).
- __rethook_find_ret_addr() reads the list pointers with READ_ONCE(),
  which the comment of the helper asks of a reader.

Changes in v2:
- New approach, as suggested by Masami Hiramatsu.  The placeholder
  values of v1 are gone, and the stores are ordered with WRITE_ONCE()
  and barrier(), which the Sashiko review of v1 had asked for.

v2: https://lore.kernel.org/r/20261207195038.15302-1-evanfengff@gmail.com
v1: https://lore.kernel.org/r/20261127184037.71903-1-evanfengff@gmail.com
[1] https://lore.kernel.org/r/undine-1796530688909648146-b5c7d6691b4b3d6f@undined.local

Found and written with the help of an AI coding assistant.

Yifan Feng (2):
  llist: add __llist_add_local()
  rethook: link the node before replacing the return address

 arch/loongarch/kernel/rethook.c    |  8 ++++++--
 arch/powerpc/kernel/rethook.c      |  8 ++++++--
 arch/riscv/kernel/probes/rethook.c |  9 +++++++--
 arch/s390/kernel/rethook.c         |  8 ++++++--
 arch/x86/kernel/rethook.c          | 10 ++++++++--
 include/linux/llist.h              | 22 ++++++++++++++++++++++
 include/linux/rethook.h            |  1 +
 kernel/trace/rethook.c             |  9 +++++----
 8 files changed, 61 insertions(+), 14 deletions(-)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.39.3 (Apple Git-146)


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
