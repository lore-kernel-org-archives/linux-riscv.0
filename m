Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8431606A31A
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 04:56:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b3+t/j7I;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k1AcdiCg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:Cc:To:From:Subject:
	References:In-Reply-To:Message-Id:MIME-Version:Content-Type:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9Mbq9uPYimDPqPXSVxeArRiOi41qA3n9/xzdnZenmmk=; b=b3+t/j7Iv+QsQ8maaFEetFMYDL
	ZR+P6M2Dr3aBt+grLlYWLyZt9m/ykY8vYKfps0tN+JfBRr+LkXj6Hnxrp2en/pRzA+qZ/+BtYLa9m
	An59pgCQytljDJ0pIed15vGKGgT0YvFcQz+Ajq7GLEsJIn5DqmK46zXy0nGn7ACKDLPBWTEinuCV8
	7N9gn10nXnfiXXiK/8gBO5Alu6bEZF6IOTwF6q5rkVJMsTkuUQRuU5hEQbqx1lDG1FMFrbP+6+HRA
	OhlAYnentlQU9chgGihMrG+sr/+Lce7qFPuMKcqcLISi1UkzNOfBEZ9q49PDkrY007slvaFJYkyoL
	L9WiOG9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYFuJ-00000006f0o-1Gep;
	Tue, 01 Dec 2026 04:55:59 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYFu3-00000006ev1-3onu;
	Tue, 01 Dec 2026 04:55:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 47BA74504D;
	Tue,  1 Dec 2026 04:55:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D798B1F00893;
	Tue,  1 Dec 2026 04:55:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796100943;
	bh=TEWBLNcda2ayhDx9vRg7cYwkBzpabkVYGurnYgxVhKg=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=k1AcdiCgSnUTKA+DzmoygZZFJ3dbGuUyeypmlADD2rKRIdKprIYNtybjRE/iGAjYl
	 HnnZzCdjZJhnRvpqiahlSX3FIQY3PZNU00UUuD9UIeYwYjAnGchAv/oSS2ZaU2Frlr
	 zmXzFZLs+FZom+18cGEk2yBktmqrf6JRCX7XKe4Twd93HW/D05bgLGmSWQfsrih9TO
	 xdso2ma4ecppBMKigGEZd9L0n66VJD/totZ5aQAjytNxB32YdFrHHc/bYnVKww8zcs
	 j2uTS1gLIF+m29UCtjByCVcJRFR+QFGkNljk4LP8ZulpXmXteeJlCaut2GwDbzx3sK
	 H0tKeK5fY5eCQ==
Content-Type: multipart/mixed; boundary="===============8360390418620704777=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <e329490ffb6be11c7bb9714de7b478abb0671b1d368e921644e2ab2133f9b76d@mail.kernel.org>
In-Reply-To: <20261201042201.3199928-4-song@kernel.org>
References: <20261201042201.3199928-4-song@kernel.org>
Subject: Re: [PATCH v3 03/22] bpf: Mark bpf_spin_lock helpers notrace
From: bot+bpf-ci@kernel.org
To: song@kernel.org,linux-kernel@vger.kernel.org,linux-trace-kernel@vger.kernel.org,live-patching@vger.kernel.org,linux-arch@vger.kernel.org,linux-arm-kernel@lists.infradead.org,linuxppc-dev@lists.ozlabs.org,linux-riscv@lists.infradead.org,bpf@vger.kernel.org
Cc: rostedt@goodmis.org,mhiramat@kernel.org,mark.rutland@arm.com,peterz@infradead.org,tglx@kernel.org,frederic@kernel.org,paulmck@kernel.org,catalin.marinas@arm.com,will@kernel.org,maddy@linux.ibm.com,mpe@ellerman.id.au,npiggin@gmail.com,chleroy@kernel.org,pjw@kernel.org,palmer@dabbelt.com,aou@eecs.berkeley.edu,alex@ghiti.fr,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,ojeda@kernel.org,kernel-team@meta.com,song@kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  1 Dec 2026 04:55:39 +0000 (UTC)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8360390418620704777==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Mark bpf_spin_lock helpers notrace

TL;DR: Commit message only: the claim that nothing called by
bpf_spin_lock()/unlock() is traceable looks inaccurate, since out-of-line
callees like queued_spin_release_traced() and the qspinlock slowpath remain
traceable; narrow it or cover them.

>     bpf: Mark bpf_spin_lock helpers notrace
>
>     [ ... ]
>     __bpf_spin_unlock_irqrestore(), __bpf_spin_unlock()
>     and queued_spin_unlock() run with the lock held, so an fentry program
>     attached to an out-of-line copy of one of them can hit the same
>     deadlock. These copies are untraced today only because inline implies
>     notrace.
>     Mark all of these helpers notrace explicitly, so that nothing called by
>     bpf_spin_lock() and bpf_spin_unlock() is traceable. No functional
>     change.
>     [ ... ]
>     Signed-off-by: Song Liu <song@kernel.org>

Is the claim that "nothing called by bpf_spin_lock() and bpf_spin_unlock()
is traceable" accurate?

The patch only covers the inline helpers, and btf_id_deny in
kernel/bpf/verifier.c has no lock entries.  Some out-of-line callees
remain traceable.

With CONFIG_QUEUED_SPINLOCKS_TRACE_CONTENDED_RELEASE and no x86
PARAVIRT_SPINLOCKS, the generic queued_spin_unlock() calls the extern
queued_spin_release_traced():

  kernel/locking/qspinlock.c:queued_spin_release_traced()

It runs with the lock still held, which is the same deadlock the message
describes, and it is not marked notrace (qspinlock.o is not built without
-pg).

queued_spin_lock_slowpath() / native_queued_spin_lock_slowpath() in
qspinlock.c is also a traceable out-of-line function called from the
bpf_spin_lock() path.

The x86 "static inline queued_spin_lock_slowpath" wrapper and
native_queued_spin_unlock() in paravirt-spinlock.h are plain inline and
are not marked.  The end of this series (a833438864c3) removes notrace from
inline, so an out-of-line copy of that wrapper in helpers.c would then
become traceable.

Could the sentence be narrowed, or should these callees be covered as well?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46577721107
--===============8360390418620704777==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============8360390418620704777==--

