Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D57F606A339
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 19:50:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jDG9rCrg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rLYCJk8O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=VcC5ID6sH5PF7zz0xUGE78w8J+SN51UgjC9wS/1xUR0=; b=jDG9rCrgXbQaiYHkdjhg2TbQDt
	Eq36CWHQPwv0VlCDfE71N6H8EEfxxNrxIRSr/iyjSCg1y91VNECtClPztG90bLy8yuPhAZ3Pi08Jf
	W46jPuTrY+KSaGW6xCeRhuG6Nh4nj3X3ZvXGzXjU6RYtUazXzG6WDp5xy5x3E74R16UMJBG1rOkLp
	pViAycXPnwNM8NYaHpZMvxQeRwxx4AdrFSLLicdo48ZOvBxuhAutRRGpMfjvNZFwKMCvsDqfWWh1j
	kAPImi3bTzRH31a+wVlTd0xYJM/uMYyuBD3ffU1QV0Hm9xedwYTk7VON81Uoyd5nBaDoTXhuK7jTF
	rt7C6pJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaejY-0000000773v-2hGn;
	Mon, 07 Dec 2026 19:50:48 +0000
Received: from mail-qk1-x734.google.com ([2607:f8b0:4864:20::734])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaejV-0000000773X-2wKa
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 19:50:47 +0000
Received: by mail-qk1-x734.google.com with SMTP id af79cd13be357-93f2f2edb19so358545085a.0
        for <linux-riscv@lists.infradead.org>; Mon, 07 Dec 2026 11:50:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796673044; x=1797277844; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RbdX7tD51oKiojYgFZspGtelfGwA+/qbLT671zSZH6I=;
        b=rLYCJk8OzAmh2Z73rWc5jK7ldIXWX0sOh5Ip/RDw42Wq1kUU+Kf8eqk/47j9ufphgG
         fHN5HmUB2jY7JF02mMuOqLyQy6yvubA+1NNV/uJuSoBohEIZNL2B/JQ6bCFBrsnCywz3
         zqtaoRfJsgcPKiOKHHTw0pPhmRX1RikTbthjvt6MrE1nKH0BSiHQjwkYx5jTgeiRN/a3
         6WN9DFefMXPLqQ00nrkx+CK4vNpbQpzTlXSVpxXsQU/D4BUq/TMLQ75DdDXNwyIAtAgF
         AeiLgjAblaZTmdA4mn3+lH0BW89+lLZ9Q836GQstmRPa/B7Atz0NvUkxUllzuWVCDSoa
         qEgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796673044; x=1797277844;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RbdX7tD51oKiojYgFZspGtelfGwA+/qbLT671zSZH6I=;
        b=arkZzUuw4yENWSwi/nJ+LdyQquGsteSqSAOTMxIyxR5M0yda0P6FWBahmqinRGqgHa
         UG0NJemtjUBzLlcWA3EMTi3yik+SnykqESxnTWTNwXektdIqYquKykJ7gAL1maIBVxqP
         TG8emeu0UAoibHAXUAH/SOmPwfRtkQ8Ky4nVMYbebJ4SXjOBTNYOjOhIWaKVIRMsYCrK
         8biBWBt/8FNDU9QtpQMsyiZm0kFb3c3flfHqvW4JIxYTaaKR0HxiCoCdTRhh7w+2Z5zF
         v48VPjuAgG4WgIqdfbAlWUZLPJ0SUmYwkYOXn3lVVyLDoHMLqxxOaIYK2YxJKJVNT5gN
         k89Q==
X-Forwarded-Encrypted: i=1; AL+hErH8xUoI7r9DxB5gpo+knFxdVdJA49gA20lZ4zZN0sIld8d4VBjGJmdd9Kyku4Cl7tuh0uiIVb9Xl55SlQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z9pfaz/9zOYqi3Kk3SQN3ibBIZeV3oIeLee9gdAdSkUl9iCuSGD
	5R8CFcBwyTDY4pymkgVCkj4M/VEenMX8HNg14Pe+iLy7PanHqc6f43EL
X-Gm-Gg: AZFdTZcQ6PpYLmnn9uzf+wfDBc8eP9iJL4q6oC/Wg/0EPz44koGz3rpNv9W4LZP1hUV
	pt6dr66o7cA6Y7+8xX/qfGq4iSyn77Fm3gpdLeNEIYZc9aQYfnXZGyvOALf4n/YWf5Q9shrPX8a
	23RCmtsOSx94oRH3O4Eq2PrRrBRzEmeGPZCsAC7kah3p1SnT1lqZ/bw4JqAxd7VEVgmVCfJlyR4
	1W8bVRp4sB6bVObiIPn70GSu+OKrMJ59b8DsiNrrRXHzdaqGfxUHUsrZ7nKgqTBeH59KgAnuyC0
	MAlMBwcDMzhGUnxLA55UVsfe89zPcNWcfdTBtDqxItZF1GID+SANGoD5H3Zg18iFUWYb1LRWixP
	agP43haTcMO4n9ucRuSg816eKUm/VQZMsaQHpeRLapYcc8MFmxKy22hfapiFbpTBAIFxR/9Rgmi
	B0TrQD/iDIpyrIeaBSng+vmbNPa2RexwMvsDyD8bQZ6nzVf8P1cQ4PJ3qJbqyhrkiirtzg7zbFl
	9PZlvq7/67owFMzLFY3Qz2jIjWPWcZ3ghyCJOgLbZ5Tpmld2UxEOeb6DSM1Prpfwfw4HlZ3AgRW
	56WvPI8nMBrO+82c1/SNypZnI1E0h/n8bzrXb37U6l4DRFhMVAiPJtJJohuyX5uWbA+AiXiAcaC
	JR8s8vgR3XGDr6MbO3Xii+4qDkUPh6QTFJwTXNA==
X-Received: by 2002:a05:620a:a209:b0:94a:a844:6481 with SMTP id af79cd13be357-94aa8446542mr493712785a.26.1796673043545;
        Mon, 07 Dec 2026 11:50:43 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([72.29.204.230])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f51b655sm1001366585a.40.2026.12.07.11.50.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 11:50:43 -0800 (PST)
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
Subject: [PATCH v2 0/3] rethook: link the node before replacing the return address
Date: Mon,  7 Dec 2026 11:50:35 -0800
Message-Id: <20261207195038.15302-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_115045_752077_4E0A6197 
X-CRM114-Status: GOOD (  15.38  )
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

Version 1 linked the node first, with placeholder values in it.  Masami
Hiramatsu asked for a cleaner order [1]: save the real return address
in the node, link the node with ordered stores, and only then replace
the return address.  This version does that:

  Patch 1 adds __llist_add_ordered() to llist.h.
  Patch 2 moves the store of the trampoline address out of
          arch_rethook_prepare() into a new arch_rethook_set_return(),
          on the five architectures that have rethook.  No change in
          behaviour.
  Patch 3 is the fix: prepare the node, link it, set the return
          address.

Testing, on v7.4-rc5 without and with the series:

x86-64 (KVM guest): return probes on 44 functions, call chains sampled
by a cycles perf event for 60 seconds.  Chains cut short in
rethook_hook(): 214 of 59777 without the series, 356 of 53630 with
patches 1 and 2, 0 of 54696 with all three.  The kprobes KUnit test
and the kprobe, dynevent and ftrace selftests give the same results
without and with the series.  A KASAN and lockdep kernel with the
series reports nothing under the same load.

riscv64, s390x, ppc64le: cross-built with gcc 12 and booted in QEMU
(TCG).  The kprobes KUnit test passes without and with the series.

loongarch64: build-tested only (gcc 14.2).  I could not boot it in the
QEMU that I have.

Changes in v2:
- New approach, as suggested by Masami Hiramatsu.  The placeholder
  values of v1 are gone, and the stores are ordered with WRITE_ONCE()
  and barrier(), which the Sashiko review of v1 had asked for.
- Patches 1 and 2 are new.

v1: https://lore.kernel.org/r/20261127184037.71903-1-evanfengff@gmail.com
[1] https://lore.kernel.org/r/undine-1796530688909648146-b5c7d6691b4b3d6f@undined.local

Found and written with the help of an AI coding assistant.

Yifan Feng (3):
  llist: add __llist_add_ordered()
  rethook: split arch_rethook_set_return() out of arch_rethook_prepare()
  rethook: link the node before replacing the return address

 arch/loongarch/kernel/rethook.c    |  8 ++++++--
 arch/powerpc/kernel/rethook.c      |  8 ++++++--
 arch/riscv/kernel/probes/rethook.c |  9 +++++++--
 arch/s390/kernel/rethook.c         |  8 ++++++--
 arch/x86/kernel/rethook.c          | 10 ++++++++--
 include/linux/llist.h              |  8 ++++++++
 include/linux/rethook.h            |  1 +
 kernel/trace/rethook.c             |  3 ++-
 8 files changed, 44 insertions(+), 11 deletions(-)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.39.3 (Apple Git-146)


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
