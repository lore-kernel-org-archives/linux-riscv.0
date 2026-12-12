Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A51A606A31A
	for <linux-riscv@archiver.kernel.org>; Sat, 12 Dec 2026 04:06:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lOVZhkfj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=THs3G9iF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:Message-ID:
	In-Reply-To:Subject:cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AssxBalIVxTvgpgsEj6iXSs7yv6dCrA6y1IE7ZS2ET0=; b=lOVZhkfjCCeSSCBrCtUSxkP8L4
	qxiorMR7NDFhIwG28rt/00Q879UO/xn/ACzxkQMPmu2bFIOzYWLFbqAu3wrKaqj2POxWgOpXcySsR
	p5W0wrKAg/QVrDsYvDI8pz6LwVUlAw8QqZt8nBIGKmDq9hifCk+HkS97IFXtBMAVL19ZgUHNbNqhy
	aNBgAgYWEDO+Hek6czrGmWCbz3xrTAfUBQGr71Xk3anfybhMN+kihDPLOF105+dzn0vx0Cg/ZonVC
	U7TbFcNrjWYZdga0rcxHfXycxiQCbMAAqgWp8eH5vlgw3uL0PwAgOGrh7iFZ76obZlbw1Iqs3wT/k
	9MDs2/iQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcENh-00000002SNM-3RjH;
	Sat, 12 Dec 2026 04:06:47 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcENf-00000002SN0-0exq
	for linux-riscv@lists.infradead.org;
	Sat, 12 Dec 2026 04:06:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 96D9260E4F;
	Sat, 12 Dec 2026 04:06:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EFDB1F01572;
	Sat, 12 Dec 2026 04:06:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797048402;
	bh=gawega7pxfJLLklR2ZfoFipVvVP1cK31R4OmLOU3dTs=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=THs3G9iFdZxJddB2gX3Sq/2WhX1oSf3Pu1Jb2fdd16Jto/asvzwu0OuN0W7BHmKXH
	 zdvzI0LdEnoK2k5gWz1VmuGV6kEayPM5731WzUn6CbwNqKeAEY7rd+dClfWaYGjMGf
	 MQ/6OcqZ7Y6pcwx8gRAqDWo2JS51sPoMJY+gbEpwmb4RIt/WqsadiHKblHIRPqrSrT
	 nQq9oe0+m22ROCCYJHmtZMJ3l3oebQckmo/OU5Nf17LAIOP54JkbT91Ir4x7FgElWn
	 uGyBBTmbiURyr8Sslv4oQocEjOmYbCAn9LzFyszj7lhd0l2pspqx81WBBPGxzE4RMm
	 P0gL3uco1BxRg==
Date: Fri, 11 Dec 2026 21:06:40 -0700 (MST)
From: Paul Walmsley <pjw@kernel.org>
To: Karl Mehltretter <kmehltretter@gmail.com>
cc: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
    Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
    Guo Ren <guoren@kernel.org>, Andrey Konovalov <andreyknvl@gmail.com>, 
    Alexander Potapenko <glider@google.com>, 
    Dmitry Vyukov <dvyukov@google.com>, kasan-dev@googlegroups.com, 
    linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] riscv: Always inline on_thread_stack()
In-Reply-To: <20261012204211.3351-1-kmehltretter@gmail.com>
Message-ID: <0c4d8d51-1cf5-2d7d-07ff-436ec6efe42e@kernel.org>
References: <20261012204211.3351-1-kmehltretter@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 12 Oct 2026, Karl Mehltretter wrote:

> With CONFIG_IRQ_STACKS=y, GCC may outline on_thread_stack().
> CONFIG_KCOV_INSTRUMENT_ALL instruments it, and do_irq() calls it before
> irq_enter_rcu() increments the hardirq count.
> 
> Normal KCOV records this interrupt coverage in the task's buffer, making
> results timing-dependent.
> 
> With CONFIG_KCOV_SELFTEST=y, current->kcov_area remains NULL. In QEMU, a
> timer interrupt called the helper before hardirq accounting. KCOV treated
> it as task coverage and dereferenced NULL. Fault handling recursed to stack
> overflow and stopped boot.
> 
> On a BeagleV Ahead, the unpatched kernel did not finish the selftest within
> 120 seconds. Three patched boots completed it and reached init.
> 
> Mark the helper __always_inline to keep it in noinstr do_irq(), following
> commit 1894a4030582 ("x86: Always inline on_thread_stack() and
> current_top_of_stack()"), which fixed the same out-of-line call from x86
> noinstr code.
> 
> Fixes: 163e76cc6ef4 ("riscv: stack: Support HAVE_IRQ_EXIT_ON_IRQ_STACK")
> Cc: stable@vger.kernel.org
> Assisted-by: LLM
> Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>

Thanks, queued for v7.5.


- Paul


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
