Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB246606A333
	for <linux-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 05:12:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XR/zAsGQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jDRUYQpK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=8TlYJftpBwt/ddXKQcCv0QsWoTdRHTatwAZ6rpCrf8Q=; b=XR/zAsGQeVyPNs/GD+IBlv92KN
	ct4JITyyZ5no+tSJa8phMfXBuggVteQaZnV0ybS6we/gpE4PWgexz/bn5dfaT1JolLqTz5SqfUXfO
	wzAtuPN6cb5RaVPM4rFyxGIlLtWFhwGMPsigIr+v8gRQFt8JJRQ3FtUpA/dZBnmMocXcTWgB8oUrq
	uSPOpVNHTGgnGmWoymo2Xmek0N7p3zx0elx1Tuhy1D6b/8wnaIX0rLnBHKY2+BhN8fw5DyzLlj0az
	aeQBiU3iEZ3XiiV8s0tyApjE+f9MP39fDE5d4/brHEz9R+Izfkdo0GdillI0TcIaYRvhstfav9X68
	V8DUauPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgEdx-0000000CQ4e-3CBx;
	Wed, 23 Dec 2026 05:12:05 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgEdp-0000000CQ2i-25Mo
	for linux-riscv@lists.infradead.org;
	Wed, 23 Dec 2026 05:12:02 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bdd16d737bso11971905e9.3
        for <linux-riscv@lists.infradead.org>; Tue, 22 Dec 2026 21:11:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798002715; x=1798607515; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eEFQD9L3eqsbMZSnIkAe/dc9E5adkskevYMejVVt7k0=;
        b=jDRUYQpKgJeE9nfolMUGac7sh7g+49X/YWbfEh60Rk1Nqr08/eKgqxgw+FZ41KqRES
         n7Gh0b5JZrdMsBPh1+QRxYR2YecCBcje/in6D7NaJR1zFBD1AnQUg5fyqY/WUkfeiUdi
         RBjgUjv+AUs9bEQZIxRZ/HleQSK+9dauEVldrGkpTrNTHKoeA3fOxjBX1YRihEai9JRP
         WBcJGJYgUgHt6zlY7SZJV+2l0HiEHkaLV2bET8YTBTLw+j8FvYILlRYmvMRMttt1rPi3
         UeAkPKKCT3AfIULhpquTYIEPZ0JPvSc8dyQuqXCPWqT+3tAcBIAXue3EpidKg1LqDl69
         mClg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798002715; x=1798607515;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eEFQD9L3eqsbMZSnIkAe/dc9E5adkskevYMejVVt7k0=;
        b=M5hkf4FeXFBHUwm7ywBuKlLmbKmBhuV++7z9xOpe7VkrZSbvJcEH9GHH8SL3BIFPdj
         aWvzNX3nZEhAc2m0XdDyBr1JGzYLx6wT52ZiMleOtZu0dGHvLUFtPEAPvHzR3WN+dg+x
         wYCacslz88iEcBAPWtlufPv+Q+UQ4dIJLO994mMfGZYOx6A9A1/cpgKrQkPmsJh9nNDR
         TXo9+AsvRyE0BqpuxxRajpwr9KYyKUIARl1Br8Wf/RpBBd0nj/7iGwpOmaLcy5Vk4f1q
         GMOeMaNqG0NIo0mJUtu/YC0nSvdVUFmsVu1G1tu0g+2wiKSRDKJdBV1zn5PQwsTbcCAM
         YbdA==
X-Gm-Message-State: AB4q+uHiR6YSmTQNVjkYbouBucXsvhm/DQrFJL+yj/bVON3Z1+YGxaL5
	F7SrDV4SB63DxAgRmxyowk3xtlpcUKZb4YoXaXRYv0l53ANHAKZsbmqN
X-Gm-Gg: AZFdTZfwFG+Fg4GYn+3a/aM47sJgyJKres2dMBHVIjaSSLpLWzUGXnwjOplWlVsZ+la
	QiLgFGI1VUI1rPxODqtDEfCcrapSDCSePRBT9RoXNQix+V9xdLsPq2TfTRqorbgmAyTE+CXzZGF
	YPhFqrEm/EcaHXGQDR3MEsp++NQ6gkTyjc1rw+LnTg2hYFe9GGPac5B8Ge+ADlHgTWxxcTsgWrB
	/JgM0SsUvSbE8xSQQQ/d92MMVyZXwxZsdjPbgx6+e6Iy7+e4Lj9WljyPGG+ONAy3RspDpZPvpc0
	UDExUz6jyoDPmzLNinPhqLZzKim5v5TKNS3XGb77ahAqR+qRnuMWE2rUOJvxBIGChvOjOI1aZpX
	agP4svidPo+LSLMKayNNfnjeXK6JbXrltfc9Etemo5lPViW6AYGqsAlNFsDZRQ0MjRXLotTtcSN
	ERvzsrTFWyrPRZTlFAMQTEcqOwovdH0QtrGbpkfx3nXVP7YPfYJUpWqAatWIBtfUCeiakCLtvaK
	Vpsl/Ir3XJBnx8mYBxJ7K56wTCBnH5cKmJWQeif+iIewN/kFLY5mnrvKoCo5+ulFJBUQwjpZkJp
	RaTPw76SQpKJVfp6vUdscvOBntf8ZlwHpYNn7Ju839ePyhV3fySSq+I4qnIzAAz9VUCbprnHouC
	FyDpAafN5s+cmmeg3ji26a9Yh2xTy6m16a2ehNNvC/1fDo/9z4Fv+Ib+p1+E50uAN373XnAeeUr
	U69E8AxwtEOXkOHkxaBEdfXcdojIh92W63cHKgp9UNUJuaQo0mSeeTCtYJRSxzTYdZ0mddhiuup
	mYqqiVOhF18GgeSjAuKjSKRjQ1/0q54XrsMtUwwj+7Xt4dUlCJSdcBOUAicE13zdZOFNdX5tszY
	aHdSnSgNNQ==
X-Received: by 2002:a05:6000:2904:b0:4e7:6093:3f33 with SMTP id ffacd0b85a97d-4effb7ab4cdmr7851047f8f.8.1798002714651;
        Tue, 22 Dec 2026 21:11:54 -0800 (PST)
Received: from DESKTOP-CFF38A7 (ppp-94-67-74-170.home.otenet.gr. [94.67.74.170])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8187493sm10587120f8f.33.2026.12.22.21.11.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:11:53 -0800 (PST)
From: nullKratos <jorgeekratos@gmail.com>
To: bpf@vger.kernel.org
Cc: linux-riscv@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	bjorn@kernel.org,
	pulehui@huawei.com,
	shuah@kernel.org
Subject: [RFC PATCH bpf-next v2 0/6] bpf: Protect instruction pages during verification and JIT compilation
Date: Wed, 23 Dec 2026 07:10:25 +0200
Message-ID: <cover.1798001241.git.jorgeekratos@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_211157_586590_223633AE 
X-CRM114-Status: GOOD (  12.05  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The verifier changes BPF instructions as it resolves map references,
rewrites context accesses and fixes up helper calls. Today the loader
leaves the instruction pages writable while those passes run.

This series gives the program header and the instructions separate
page permissions. With CONFIG_BPF_PROG_INSN_RO enabled, the loader
makes the instruction mapping read-only after import. The verifier
queues edits in writable scratch space and applies them through a
checked copy. JIT subprograms get private copies with one permission
change for their instruction range.

The option defaults to off on x86-64, arm64 and riscv64. Small
programs can cost an extra page. In x86-64 QEMU, memlock for 64
two-instruction programs rose from 256 KiB to 512 KiB. DirectMap4k
stayed 6 to 10 MiB above its starting value 30 seconds after close
in three runs with boot tests disabled. I'd appreciate feedback on
whether that cost is acceptable for an opt-in setting.

Changes since the first RFC [1]

* Resolve timer and per-CPU calls on a local copy before queuing the
  prefix and call. Return const pointers from the patch list helpers.
* Preserve zext_dst and non_stack_access on mode changes. Handle a
  zero-length reservation at BPF_PROG_MAX_LEN.
* Batch edits up to 16 KiB, reuse a spare image of the same size and
  group the instruction pages for JIT subprograms.
* Use the RISC-V data write path for BPF instructions. Keep instruction
  cache synchronization for the native code.
* Add KUnit tests and a selftest for edits across page boundaries.

With bpf_jit_harden=0, ftrace in x86-64 QEMU counted one instruction
copy for 512 consecutive helper calls, down from 512 in the RFC.
For a main function with 32 callees, set_memory_ro() calls for the
subprograms fell from 33 to one. Load latency and TLB effects on
physical machines still need measurement.

All 13 KUnit cases passed on x86-64, arm64 and riscv64. The timer and
per-CPU selftests passed with KASAN and lockdep at all three hardening
levels on x86-64.

At level 2, 16 ctx_rewrite subtests and share_subprogs/value failed
on the unmodified base and on v2 with the option both on and off.
The tests expect specific instructions that constant blinding rewrites.
The same 21 focused subtests passed at levels 0 and 1 on all three
kernels.

[1] https://lore.kernel.org/r/CABFT46b9QZ28K+sUxbgPEUQv=nkH5xVN-LppZGT_zxvtL5E3gg@mail.gmail.com

nullKratos (6):
  bpf: Prepare page-aligned verifier instruction storage
  bpf: Reuse sealed images across verifier rewrites
  bpf: Finish instruction fixups before queuing edits
  bpf: Protect loaded instruction pages before verification
  bpf: Test helper fixups and instruction permissions
  selftests/bpf: Exercise rewrites at instruction page boundaries

 arch/riscv/net/bpf_jit_core.c                 |  13 +
 include/linux/bpf.h                           |   9 +-
 include/linux/bpf_verifier.h                  |  61 +-
 include/linux/filter.h                        |  30 +-
 kernel/bpf/Kconfig                            |  28 +
 kernel/bpf/Makefile                           |   1 +
 kernel/bpf/check_btf.c                        |  23 +-
 kernel/bpf/const_fold.c                       |  12 +-
 kernel/bpf/core.c                             | 806 ++++++++++++++----
 kernel/bpf/fixups.c                           | 557 ++++++------
 kernel/bpf/insn_ro_test.c                     | 572 +++++++++++++
 kernel/bpf/syscall.c                          |  17 +-
 kernel/bpf/verifier.c                         |  76 +-
 .../selftests/bpf/prog_tests/insn_pages.c     |  82 ++
 14 files changed, 1812 insertions(+), 475 deletions(-)
 create mode 100644 kernel/bpf/insn_ro_test.c
 create mode 100644 tools/testing/selftests/bpf/prog_tests/insn_pages.c


base-commit: 6eb627effe3d01088c29ad34b9d9434141efd8a3

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
