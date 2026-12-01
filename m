Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08116606A69C
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 19:46:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yDlhOc3X;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ihdyvUB/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YP9/aPsJJsDiCzf+aFT+HnYAM7+7cMXPD4gp/aPlDt0=; b=yDlhOc3X/23bNUREcDk/syR2T2
	LyIr9B1gfc0JNKXPxmAaUQ88EOz/1RXUYv4c/3MACLfsoJyYRMWUuXVCGkCtMHh4kCd9jR0gvBpB4
	tORAUCuoTPpRpcvepKJKVvYbVvTdWtBFbP4e2fiqWw8S/k7Jtrr4SUrPjZGDBo+jajwhp4fx+K/ex
	xCBxK/wTV3SngBNvPljNTA9sAT9K1ek03pzpKIko+AOHkQdWhBHJNCiYCDrNy6rrfhJzd6Cyzpcz9
	Vtgsi3EG7MsAr8iOkdE4CAJ8Ws13qDt6N+X6yURA1PloCUbudkxbCqetkQdrW4PdSpgIqD1NiyIXB
	fHabMK9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTnd-00000009GCr-0uR2;
	Tue, 01 Dec 2026 19:46:01 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTnb-00000009GCQ-0Uay;
	Tue, 01 Dec 2026 19:46:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4D294611CE;
	Tue,  1 Dec 2026 19:45:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5E171F000C1;
	Tue,  1 Dec 2026 19:45:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796154357;
	bh=6wdXBE+RltHMdT+PJz161w8I7DBIuRjsF8P16qItBGQ=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=ihdyvUB/4Ec/XVNosMIMacM9Gwce/t15AZs3B9bp649bdpDgOEP4JmtrzfnVjzk8E
	 v3Mc6JYzJtlGSmWFwAB/ChEYl8QWqAOR1xkOGOwG3PMDguxiRkB5EhxPcPS0iI3+Cp
	 OfVCP/xEI7Irwe/phn/p183XaqNvOUDmcB5YKqustRsMlifSMlavymdz6aWk+iOIyu
	 UVqPKHdE9WXDNTlZ+qOAgrj5LetTBzRtw3CgqHHcDr39w0uwpQdY3vj2ODnsFPwlrm
	 afHEX9L8DjMvv9qsmQWfGr/RnQaLQRz3WuMQ9ygObdWq+hB4o8nBQve+q3g2+7I90O
	 B7uJF1ugSb46Q==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 91973CE18FD; Tue,  1 Dec 2026 11:45:57 -0800 (PST)
Date: Tue, 1 Dec 2026 11:45:57 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Song Liu <song@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
	live-patching@vger.kernel.org, linux-arch@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org,
	linux-riscv@lists.infradead.org, bpf@vger.kernel.org,
	rostedt@goodmis.org, mhiramat@kernel.org, mark.rutland@arm.com,
	peterz@infradead.org, tglx@kernel.org, frederic@kernel.org,
	catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com,
	mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org,
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu,
	alex@ghiti.fr, ast@kernel.org, daniel@iogearbox.net,
	andrii@kernel.org, ojeda@kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 11/22] rcu: Mark the Tiny RCU rcu_is_watching() notrace
Message-ID: <8ac715bd-da0d-40f6-9bd0-64ab9e35af1f@paulmck-laptop>
References: <20261201042201.3199928-1-song@kernel.org>
 <20261201042201.3199928-12-song@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261201042201.3199928-12-song@kernel.org>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Reply-To: paulmck@kernel.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 08:21:50PM -0800, Song Liu wrote:
> ftrace_test_recursion_trylock() calls rcu_is_watching() before it has
> taken the recursion lock. The Tree RCU version is a notrace function,
> but the Tiny RCU version is a plain inline function. An out-of-line copy
> of it is untraced only because inline implies notrace.
> 
> Mark it notrace explicitly. No functional change.
> 
> Assisted-by: Claude:claude-opus-5
> Signed-off-by: Song Liu <song@kernel.org>

Reviewed-by: Paul E. McKenney <paulmck@kernel.org>

> ---
>  include/linux/rcutiny.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/include/linux/rcutiny.h b/include/linux/rcutiny.h
> index e56ded733b1b..38a3427de0c7 100644
> --- a/include/linux/rcutiny.h
> +++ b/include/linux/rcutiny.h
> @@ -123,7 +123,7 @@ static inline void rcu_preempt_deferred_qs(struct task_struct *t) { }
>  void rcu_scheduler_starting(void);
>  static inline void rcu_end_inkernel_boot(void) { }
>  static inline bool rcu_inkernel_boot_has_ended(void) { return true; }
> -static inline bool rcu_is_watching(void) { return true; }
> +static inline bool notrace rcu_is_watching(void) { return true; }
>  static inline void rcu_momentary_eqs(void) { }
>  
>  /* Avoid RCU read-side critical sections leaking across. */
> -- 
> 2.53.1-Meta
> 

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
