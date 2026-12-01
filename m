Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8A95606A327
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 04:55:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zz6Qy1gp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WtNeQ88y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:Cc:To:From:Subject:
	References:In-Reply-To:Message-Id:MIME-Version:Content-Type:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Iax/tCdZ/D8egZc8htCn61S0m4nyRIUK48HJVfpQFSg=; b=zz6Qy1gpxS3dNOrAG02y2LLkgz
	IF90xyAr29NrcNdbL8LIsUQkP2fjHX5RTGU9C9IpSBbLev8xgXjcQnojXexxyS8S5e0buZ1k23qnH
	Dl7xBmJpLZsVRZRWtnGDgugpRNY6eB8IAlBKzEDuk2IIC85zgGdL4OZUgjs+7bzs1tWCA0JZXS5Jk
	M3Ss5aMctHHONwd5iAwEyS7xucBT4YLG4IRkrkJ5QXuK9nHwerR8fhzJF73yryfXxtPBr+dPC8NzH
	gtjJRzLvwQ7bfkWILyWKiNGHZF85YQ2IgksaS1sgjMoZ4zyYQszKC+r5fd5vZB5lTpjPOZKWE+CYo
	n9Z3doTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYFu0-00000006euN-1Tgp;
	Tue, 01 Dec 2026 04:55:41 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYFty-00000006eu9-405n;
	Tue, 01 Dec 2026 04:55:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 117EB60A78;
	Tue,  1 Dec 2026 04:55:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2AAE1F000C1;
	Tue,  1 Dec 2026 04:55:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796100937;
	bh=UZjrTA2szc22XkRJv3AQZ4GbPeRFWFT2cX6k3NPhDUw=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=WtNeQ88yqO9lwp6aQBLXG1bLg3IrWy4o9zFSlqMiMfJTiZXGWGRvwO3jQA41Ut1Gg
	 SGu9EhTf3KrHPyPOs3w9KHA8Ad0Y/xmlFX0bY/5+uRA0iBHP0H36cWrmmgj3CCFYjg
	 m2gORZFy1EcFclFJE165c6CX9S28zilmolW9NfAH1O0vgUUbO+/byF6JOxN9LR9mm8
	 mnQgg6z5hPJBYr0S00K53X0eg0MyRk3C9dyXWtiQC/qA692ekCsxVGz5psTtE4eDl5
	 prDgvXKd7ynflekk9Toueb6nUKgYleOWTjCS8JUPEwPmrnTqREt+4EAT7qqmI2cxBa
	 OatJ1w87Od1+Q==
Content-Type: multipart/mixed; boundary="===============8179807642073132361=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <25bede665ab4f21aca96aa43bd8aa85d6f8e8af925dc3e232ed19433f0433418@mail.kernel.org>
In-Reply-To: <20261201042201.3199928-7-song@kernel.org>
References: <20261201042201.3199928-7-song@kernel.org>
Subject: Re: [PATCH v3 06/22] u64_stats: Mark the update helpers used by BPF notrace
From: bot+bpf-ci@kernel.org
To: song@kernel.org,linux-kernel@vger.kernel.org,linux-trace-kernel@vger.kernel.org,live-patching@vger.kernel.org,linux-arch@vger.kernel.org,linux-arm-kernel@lists.infradead.org,linuxppc-dev@lists.ozlabs.org,linux-riscv@lists.infradead.org,bpf@vger.kernel.org
Cc: rostedt@goodmis.org,mhiramat@kernel.org,mark.rutland@arm.com,peterz@infradead.org,tglx@kernel.org,frederic@kernel.org,paulmck@kernel.org,catalin.marinas@arm.com,will@kernel.org,maddy@linux.ibm.com,mpe@ellerman.id.au,npiggin@gmail.com,chleroy@kernel.org,pjw@kernel.org,palmer@dabbelt.com,aou@eecs.berkeley.edu,alex@ghiti.fr,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,ojeda@kernel.org,kernel-team@meta.com,song@kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  1 Dec 2026 04:55:34 +0000 (UTC)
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8179807642073132361==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> u64_stats: Mark the update helpers used by BPF notrace

TL;DR: The seqcount helpers called by the u64_stats helpers
(32-bit/PREEMPT_RT) aren't marked notrace, so once plain inline stops implying
notrace, an fentry program may possibly recurse from BPF stats updates.

> diff --git a/include/linux/u64_stats_sync.h b/include/linux/u64_stats_sync.h
> --- a/include/linux/u64_stats_sync.h
> +++ b/include/linux/u64_stats_sync.h

[ ... ]

> @@ -166,19 +166,19 @@ static inline void u64_stats_inc(u64_stats_t *p)
>  		seqcount_init(&__s->seq);		\
>  	} while (0)
>  
> -static inline void __u64_stats_update_begin(struct u64_stats_sync *syncp)
> +static inline void notrace __u64_stats_update_begin(struct u64_stats_sync *syncp)
>  {
>  	preempt_disable_nested();
>  	write_seqcount_begin(&syncp->seq);
>  }
>  
> -static inline void __u64_stats_update_end(struct u64_stats_sync *syncp)
> +static inline void notrace __u64_stats_update_end(struct u64_stats_sync *syncp)
>  {
>  	write_seqcount_end(&syncp->seq);
>  	preempt_enable_nested();
>  }

On 32-bit and PREEMPT_RT, these helpers call write_seqcount_begin() and
write_seqcount_end(), which expand to do_write_seqcount_begin() and
do_write_seqcount_end() in include/linux/seqlock.h, and then to the
do_raw_write_seqcount_*() helpers.

Those are plain static inline without notrace.  Once the last patch in this
series removes notrace from plain inline, can an out-of-line copy of them
be traced?

If so, could an fentry program attached there and run from
bpf_prog_inc_misses_counter() or __update_prog_stats() recurse, which is
what this patch is meant to prevent?

Should the seqcount helpers be marked notrace as well, or is the
commit message claim that the helpers they call are covered too broad?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46577721107
--===============8179807642073132361==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============8179807642073132361==--

