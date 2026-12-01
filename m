Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20EBE606A327
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 02:09:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vDHVBsMP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OqilsC2C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:Message-ID:
	In-Reply-To:Subject:cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=t1LFtitylMx7p6ElOvYN9/fK2LeBc13IXC/MSVa1qpA=; b=vDHVBsMP8aBEmw6bGhLj6A57TI
	czehcLyLMePo9XWKUzTFLQ/xvyDHWJ19/+PgOD11DW2liKXQNRz0caaq55Ws3tlLjhyVsc35tDBEX
	WzD6mHl+UGYVIkq2GjqPTY3WHLd6Eg/O04ldXfMHHn0q7p2cO++s4b6cdT9d0uY0CsGOWEEBw3x8k
	oPiV3iu0CyuKWd/ornhp96WsTe+7vzoABnFUa4vx4QAS//O/dQ2OGN/0AxiPfvMkAV+RIRIFxe0CH
	LPDVQ32kb687zkavjZ9t5PEcM7Gtbhku/fQvcvVgdvoMUkeiYkM71W+3WPTXAh27yCXjR09IuL5nW
	BCU5vVog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDJR-00000006I96-3vkY;
	Tue, 01 Dec 2026 02:09:45 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDJR-00000006I8p-0aG0
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 02:09:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9282643D44;
	Tue,  1 Dec 2026 02:09:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC1F31F000C1;
	Tue,  1 Dec 2026 02:09:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796090984;
	bh=JNc6/por5iStkS7lVGKZz+AOioDpJjsoDmecuPlWW4E=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=OqilsC2CnmlZr72oygDysdy1Ex2DaUCGp92m0oTnzAthhWnViI586poidcwiPH2XB
	 ThLwSZAJBrzF+uxDIxxe7qbLGX/Caupf59VcbL+IJvg3fybyEwGayqzy1EIlcyiOzN
	 Wm4PqO9oxRVG2kvsqU5QbXHKfcgYQmunhCx3j5BpuLwhUcChbgvt+JWUc8yv4lSrZd
	 g+3m0fbMKuC10WVX+zdYFeHl8Jed9cHbakac9nRotjq66gbBcR7D9iYs7DOIru2PdF
	 mwvEtFVKYI/w9oC2MqDXKwqHWWkekB0C9R0rI0pFPijfRHZ750Zaj22bT0G5jJAyrj
	 n5YM0pcY1svQQ==
Date: Mon, 30 Nov 2026 19:09:42 -0700 (MST)
From: Paul Walmsley <pjw@kernel.org>
To: zhang.anmeng@zte.com.cn
cc: pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, 
    linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
    alex@ghiti.fr, qirui.001@bytedance.com, hu.shengming@zte.com.cn, 
    gao.rui@zte.com.cn, luo.haiyang@zte.com.cn, zhang.run@zte.com.cn, 
    zhangchunyan@iscas.ac.cn
Subject: Re: [PATCH] riscv: stacktrace: Fix NULL task pointer in^J
 ftrace_graph_ret_addr()
In-Reply-To: <20260708095046716mVQlEvhyoXko9eueCxict@zte.com.cn>
Message-ID: <796fec4e-c5d1-7d96-5166-eb6477e4daf7@kernel.org>
References: <20260708095046716mVQlEvhyoXko9eueCxict@zte.com.cn>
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 8 Jul 2026, zhang.anmeng@zte.com.cn wrote:

> When dump_backtrace() is called with a NULL task argument, and the
> call stack contains functions that are being traced,
> walk_stackframe() eventually calls ftrace_graph_ret_addr() with the
> NULL task pointer, which results in a NULL pointer dereference when
> accessing task->curr_ret_stack.
> 
> Fix this by assigning the task pointer to the current task in
> walk_stackframe() when it is NULL, keeping the behavior consistent
> with other architectures.
> 
> Fixes: ecbf894165a2 ("riscv: Fix ftrace_graph_ret_addr() to use the correct task pointer")
> Reviewed-by: Shengming Hu <hu.shengming@zte.com.cn>
> Reviewed-by: Rui Gao <gao.rui@zte.com.cn>
> Reviewed-by: Luo Haiyang <luo.haiyang@zte.com.cn>
> Reviewed-by: Run Zhang <zhang.run@zte.com.cn>
> Signed-off-by: Anmeng Zhang <zhang.anmeng@zte.com.cn>

Thanks, queued for v7.4-rc with a cc to stable.


- Paul

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
