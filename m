Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 116DC606A333
	for <linux-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 06:10:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WPit3EYN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=crXuCsKO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:Cc:To:From:Subject:
	References:In-Reply-To:Message-Id:MIME-Version:Content-Type:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=f0nExwTeZxaGKdv9JdgPy3c8YzodAftdogPOitEDrLU=; b=WPit3EYNg7SoTdB+nUQ01OAvVr
	oxI5iygXyA8jBedpRYwHay+XZ72785AsLkwdAfWofsF2Gs5vsptvzyxtXwzOoOhrALzRarL1dSGcz
	ZcgeRoTUlDosKKGtKLBm7fH+scPZPNrR0mG0hno6ooHKFFRAL9C95f7hGpu1/L2gJbxhzLtRp0Mzz
	TWRs4pmSUAjqEc+Odzl6jSUaA6VoBAZJ8a8znUQNRAmIG81FhoamRhfuOFysmT7p7aBpJtVIc7qKR
	d8BB3U2fgfG1QAEEAwXgH90kOHuoxFzfzjNzYPuqH8YZ2R9GRT8QGgRLRH/aTwzC2xi4snDj4Cm69
	kDsYnbqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFXz-0000000CXm6-3EO9;
	Wed, 23 Dec 2026 06:09:59 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFXw-0000000CXlQ-0E6b
	for linux-riscv@lists.infradead.org;
	Wed, 23 Dec 2026 06:09:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5C63C4361A;
	Wed, 23 Dec 2026 06:09:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4E821F000D9;
	Wed, 23 Dec 2026 06:09:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798006195;
	bh=Si29eQdEUd5rvrGWMbQ5vbBahbIC5enBJPxaS01XHaE=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=crXuCsKO9KbH31Eky6kBL519zXD9NhkpS3u+wCWCgwP5AtActT9qZDqUXSRFdjzPi
	 EjDJLItsHN7g6PVfkAR+MHO9QkOFLgZPtwh8Vc9oDt4EIWaDPkJX5BMtL1aXncCe3m
	 J1kjzM5MZDhMJUtFqB6bClF+mej4A0q0HYToYNvyrk92cdjriV+yDBgkg8/eY+ZVOi
	 s2oV4zsbvAwZBxpVuS1WNZX3UHf6CSLjevpv370xugT3hXmAoHynSXF54pTAVdsIgc
	 qyzuWy9x+wG0KvCYaXG/AJ0C6V8KFZaJcEauRGUhSasJ8yj/8q9gEDLyQV99eSNwfZ
	 DikySpYkxq8KA==
Content-Type: multipart/mixed; boundary="===============6873855911482505385=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <1122504da6e9b70ccd4b48172525e3b6ffb599a32b48dbff09256b337c653098@mail.kernel.org>
In-Reply-To: <b86b258107ba0508254bf137ba6aeb0ad09e4c41.1798001241.git.jorgeekratos@gmail.com>
References: <b86b258107ba0508254bf137ba6aeb0ad09e4c41.1798001241.git.jorgeekratos@gmail.com>
Subject: Re: [RFC PATCH bpf-next v2 2/6] bpf: Reuse sealed images across verifier rewrites
From: bot+bpf-ci@kernel.org
To: jorgeekratos@gmail.com,bpf@vger.kernel.org
Cc: linux-riscv@lists.infradead.org,linux-kselftest@vger.kernel.org,bjorn@kernel.org,pulehui@huawei.com,shuah@kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed, 23 Dec 2026 06:09:53 +0000 (UTC)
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6873855911482505385==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Reuse sealed images across verifier rewrites

TL;DR: Commit message only: it could explain why sealed images need reuse,
note that the new paths stay dormant until CONFIG_BPF_PROG_INSN_RO is enabled,
and clarify the "scratch queue" sentence.

> bpf: Reuse sealed images across verifier rewrites
>
> Compute branch targets and the final layout before emitting a
> replacement image. Keep the old image intact until allocation and
> copying succeed. Transfer the auxiliary data and statistics at
> installation.
>
> Retain the previous allocation for the next rewrite of the same size.
> This lets a sequence of passes alternate between two sealed allocations.
> Constant blinding keeps the original for fallback. Pending changes use
> the verifier's existing scratch queue. A zero-growth edit at the
> instruction limit can replace the last queued instruction.
>
> Signed-off-by: nullKratos <jorgeekratos@gmail.com>

This isn't a bug, but could the changelog say why the sealed images need
to be reused, for example the cost of a fresh vmalloc plus set_memory_ro
per pass?

It could also mention that the spare, keep_prog and split-layout blinding
paths stay dormant until CONFIG_BPF_PROG_INSN_RO can be enabled later in
the series, since bpf_prog_headroom() returns 0 until then.

The sentence "Pending changes use the verifier's existing scratch queue" is
also hard to map to a change in the diff.  Which part of the patch does it
describe?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/51256755395
--===============6873855911482505385==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============6873855911482505385==--

