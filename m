Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07BC2606A31A
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 21:49:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sCotHeX5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LotOOnFA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:Cc:To:From:Subject:
	References:In-Reply-To:Message-Id:MIME-Version:Content-Type:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Wpp5V8TPF2NGNapg886/bXtljXV7sr26ovimINGDaxM=; b=sCotHeX5GWvzwjhWRlLPXJtmuN
	qYowNbWi14iNX0QwVHQQDKfHmKbPQZ2oJ358xTYNNzFKtPvKJhuURDU/oqdpfl9iUxrgLHh/JNMNZ
	5Aa0XP7vTNCU1B5z7UYt0qImofQDPNmluXQNq1GSZ7Yy2CLqIew9Pc+W4XNk4GHCXApwLL7D7p62Z
	TAAtLWCyFMyHgas2yo2lm/BaGtUhie6nhTBCMzII1/Iw2z91Yqy6eiYTjvKNo9yJHbDM1pNHlqu2B
	85aMWp++tivyG1xmJKtZZEiBh0ROCI5O6iK6nNH1mUW1LQLzqie3V6v1d+DArkLj3rIJaNrc02Vty
	a8yBAqOg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYVih-00000009Use-3yv9;
	Tue, 01 Dec 2026 21:49:03 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYVig-00000009UrA-1fA1;
	Tue, 01 Dec 2026 21:49:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 710406060D;
	Tue,  1 Dec 2026 21:49:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51B2A1F00897;
	Tue,  1 Dec 2026 21:48:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796161740;
	bh=Kx1Vot91SR9+0SvM9ESsju92PXyi67PrY13T2mj08Ms=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=LotOOnFAFhGWkIran9NdzX9ivxemwMv9dE9/ZHgxdIKkjGA6IzjtPI6k6+/kt9JSD
	 ynv57Yu5gSuSWWa0YhRDJ06KcpCgEXhcK2U1LY2u9gXUNEaIAUqC5ZuYmCSPkGMAQz
	 kVR3NYr6gXns/havmeXq40d6gfQvu8Nhok5UhutI9Iltn1cponPx0vkOdlfHZ8nyo6
	 aT4dJHaZhO+K4I3/iUMrFMG1g+lk30pukPvFvcjvc/LrmbUeIseJ8boUx9pXXBDF94
	 tU4nTMZWp9+z6rxF3RQYPEYP6gjMFlGcGUWsFq8NlA9uC//WjmPbZS1gVsxX559hb2
	 ZtLn7mrY/Wm1Q==
Content-Type: multipart/mixed; boundary="===============2008535801873605411=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <c62f3fc27856984f9986e1088779275588d1415994f458b14d3590fa186d459f@mail.kernel.org>
In-Reply-To: <20261201042201.3199928-21-song@kernel.org>
References: <20261201042201.3199928-21-song@kernel.org>
Subject: Re: [PATCH v3 20/22] powerpc: Mark helpers called from noinstr code notrace
From: bot+bpf-ci@kernel.org
To: song@kernel.org,linux-kernel@vger.kernel.org,linux-trace-kernel@vger.kernel.org,live-patching@vger.kernel.org,linux-arch@vger.kernel.org,linux-arm-kernel@lists.infradead.org,linuxppc-dev@lists.ozlabs.org,linux-riscv@lists.infradead.org,bpf@vger.kernel.org
Cc: rostedt@goodmis.org,mhiramat@kernel.org,mark.rutland@arm.com,peterz@infradead.org,tglx@kernel.org,frederic@kernel.org,paulmck@kernel.org,catalin.marinas@arm.com,will@kernel.org,maddy@linux.ibm.com,mpe@ellerman.id.au,npiggin@gmail.com,chleroy@kernel.org,pjw@kernel.org,palmer@dabbelt.com,aou@eecs.berkeley.edu,alex@ghiti.fr,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,ojeda@kernel.org,kernel-team@meta.com,song@kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  1 Dec 2026 21:48:57 +0000 (UTC)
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

--===============2008535801873605411==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> powerpc: Mark helpers called from noinstr code notrace

TL;DR:
- Nit: modified declarations still use __inline__ instead of inline, as
  requested on v3
- Question: is notrace on unused poll_pending() needed, since it still hits
  hcall tracepoints?

> diff --git a/arch/powerpc/include/asm/atomic.h b/arch/powerpc/include/asm/atomic.h
> index d1ea554c33ed..60af4f955d99 100644
> --- a/arch/powerpc/include/asm/atomic.h
> +++ b/arch/powerpc/include/asm/atomic.h
> @@ -24,7 +24,7 @@
>  #define __atomic_release_fence()					\
>  	__asm__ __volatile__(PPC_RELEASE_BARRIER "" : : : "memory")
>  
> -static __inline__ int arch_atomic_read(const atomic_t *v)
> +static __inline__ notrace int arch_atomic_read(const atomic_t *v)
>  {
>  	int t;
>  

Christophe Leroy pointed out on v3 that include/linux/compiler_types.h says
"New kernel code should only use the inline spelling", and asked for
__inline__ to be changed to inline on all the lines this patch modifies.

Could the modified declarations here, such as arch_atomic_read() and
arch_atomic_set(), switch from __inline__ to inline?

[ ... ]

> diff --git a/arch/powerpc/include/asm/plpar_wrappers.h b/arch/powerpc/include/asm/plpar_wrappers.h
> index f2b6cc4341bb..dd45f632272d 100644
> --- a/arch/powerpc/include/asm/plpar_wrappers.h
> +++ b/arch/powerpc/include/asm/plpar_wrappers.h
> @@ -13,12 +13,12 @@
>  #include <asm/lppaca.h>
>  #include <asm/page.h>
>  
> -static inline long poll_pending(void)
> +static inline notrace long poll_pending(void)
>  {
>  	return plpar_hcall_norets(H_POLL_PENDING);
>  }

This isn't a bug, but is the notrace on poll_pending() needed?  It has no
callers in the tree, and the plpar_hcall_norets() it calls still goes
through the hcall tracepoints.

By contrast, cede_processor() just below uses plpar_hcall_norets_notrace()
because tracepoints cannot run inside RCU idle regions, so notrace on
poll_pending() may suggest it is safe to call from such regions.

[ ... ]


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46748297297
--===============2008535801873605411==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============2008535801873605411==--

