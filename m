Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45383606A31F
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 01:34:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CAod+boU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oGKef9xN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Dul7H/k9i78GZ3MhFAmDSJhFJlPvRl/7kEUDKcxcn5g=; b=CAod+boU79XM4krNAxbmaKwZHy
	L2nZhr4toLMHA5RQHosgLzE/E/L3/lRC8mcJJXY3vqbvj2dsu8OzgjP/sS2q8W+C3Efhnrt1YZm33
	3PwR8SmAc+bxFl5Swp4Q19mz5u7MjkMyle4GunnoMJLxgy0+krjq8HOAkS0A3mpsdzvjMLKhopLYv
	+A0EY47CZ+0yvX7yT5QcyBbmIIKAmn+6Yq/Igewh1JTCGKBN0GFoIIE7KjRnG/tOlnDC2UOjQPpN3
	vDjOVMjjOww2sxHfSLi+el5QatnrsYk6PsfZqpHv0Cue77w4iTXVqcHLTZAckXlT/B+bHjtLFZLCO
	DpvdDOZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhzct-00000001QtB-0fiD;
	Mon, 28 Dec 2026 01:34:15 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhzcs-00000001Qsq-1XnO
	for linux-riscv@lists.infradead.org;
	Mon, 28 Dec 2026 01:34:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8307D60D7F;
	Mon, 28 Dec 2026 01:34:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D8A71F000D9;
	Mon, 28 Dec 2026 01:34:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798421653;
	bh=VC+FVIeXrKnJpEobAb5jBdu1ute3+dCIEm0Pi87YzkM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oGKef9xN2+xjkGfDYCANpmq2WftQl32rA/6VUYfl7IzlrWEeN9Mo9ZqX8IxxJk/Dk
	 UxSQoQWYUFmPrcE1SkmYXOWUurOHBiyIM5crt9ERicw/bGQDzFP3+xE99f73/7pur5
	 ZNBSiUJPlQ0lo1amGnlgDEwp5ox8OG4nGzAdI5hgdCTMcyoG/6K/xpUVfcWEKDlhW3
	 Ei7VciKm/9ONGtDL5BAbID9yBdCgKhqYuDbBsdBNjY9kO2ADFOWZeU5bPYGxuKw9Ek
	 7ZMeUCJjguMy9YXIRAyvspPIEIHQwwbrQe0oXTEeV5Y+pad636qOOryTL4gPHWiBiB
	 YVdSvGscCJAww==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: daichengrong <daichengrong@iscas.ac.cn>, "Oleg Nesterov" <oleg@redhat.com>, "Peter Zijlstra" <peterz@infradead.org>
Cc: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, "Oleg Nesterov" <oleg@redhat.com>
Subject: Re: [PATCH v2] uprobes: Restore original return address in uretprobe context
Date: Mon, 28 Dec 2026 10:34:09 +0900
Message-ID: <undine-1798421649126834221-054c2dfcce93e254@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20260810080140.96587-1-daichengrong@iscas.ac.cn>
References: <20260810080140.96587-1-daichengrong@iscas.ac.cn>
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Sorry, I found this is not picked yet. This looks good to me, especially
non x86 arch. I would like to pick this and make another series to fix
this leakage problem on other architectures too.

Thanks,

On Mon, 10 Aug 2026 16:01:40 +0800, daichengrong <daichengrong@iscas.ac.cn> wrote:
> uretprobe replaces the original return address of a probed function with
> a trampoline address to capture function return events.
>
> After the trampoline is entered and the uretprobe handler completes, the
> original return address needs to be restored in the user register context
> to keep the register state consistent with the state before probing.
>
> Add an architecture-specific hook for restoring the original return
> address during uretprobe handling.
>
> The initial implementation adds support for RISC-V. Other architectures
> keep the default empty implementation until their corresponding restore
> logic is implemented.
>
> Signed-off-by: daichengrong <daichengrong@iscas.ac.cn>
> ---
> Change in v2:
>  - Rename arch_uretprobe_hijack_set_addr() to arch_uretprobe_restore_return_address() as suggested
>  
> v1: https://lore.kernel.org/all/20260717082331.27058-1-daichengrong@iscas.ac.cn/
> ---
>  arch/riscv/kernel/probes/uprobes.c | 7 +++++++
>  include/linux/uprobes.h            | 1 +
>  kernel/events/uprobes.c            | 5 +++++
>  3 files changed, 13 insertions(+)
>
> diff --git a/arch/riscv/kernel/probes/uprobes.c b/arch/riscv/kernel/probes/uprobes.c
> index eb177d0ce8ab..90ed8596e73f 100644
> --- a/arch/riscv/kernel/probes/uprobes.c
> +++ b/arch/riscv/kernel/probes/uprobes.c
> @@ -139,6 +139,13 @@ arch_uretprobe_hijack_return_addr(unsigned long trampoline_vaddr,
>  	return ra;
>  }
>  
> +void
> +arch_uretprobe_restore_return_address(unsigned long orig_ret_vaddr,
> +				  struct pt_regs *regs)
> +{
> +	regs->ra = orig_ret_vaddr;
> +}
> +
>  int arch_uprobe_exception_notify(struct notifier_block *self,
>  				 unsigned long val, void *data)
>  {
> diff --git a/include/linux/uprobes.h b/include/linux/uprobes.h
> index f548fea2adec..af5b633f92dd 100644
> --- a/include/linux/uprobes.h
> +++ b/include/linux/uprobes.h
> @@ -230,6 +230,7 @@ extern bool arch_uprobe_xol_was_trapped(struct task_struct *tsk);
>  extern int  arch_uprobe_exception_notify(struct notifier_block *self, unsigned long val, void *data);
>  extern void arch_uprobe_abort_xol(struct arch_uprobe *aup, struct pt_regs *regs);
>  extern unsigned long arch_uretprobe_hijack_return_addr(unsigned long trampoline_vaddr, struct pt_regs *regs);
> +extern void arch_uretprobe_restore_return_address(unsigned long orig_ret_vaddr, struct pt_regs *regs);
>  extern bool arch_uretprobe_is_alive(struct return_instance *ret, enum rp_check ctx, struct pt_regs *regs);
>  extern bool arch_uprobe_ignore(struct arch_uprobe *aup, struct pt_regs *regs);
>  extern void arch_uprobe_copy_ixol(struct page *page, unsigned long vaddr,
> diff --git a/kernel/events/uprobes.c b/kernel/events/uprobes.c
> index 6300b216012c..9a2e9ce4e398 100644
> --- a/kernel/events/uprobes.c
> +++ b/kernel/events/uprobes.c
> @@ -1748,6 +1748,10 @@ void * __weak arch_uretprobe_trampoline(unsigned long *psize)
>  	return &insn;
>  }
>  
> +void __weak arch_uretprobe_restore_return_address(unsigned long orig_ret_vaddr, struct pt_regs *regs)
> +{
> +}
> +
>  static struct xol_area *__create_xol_area(unsigned long vaddr)
>  {
>  	struct mm_struct *mm = current->mm;
> @@ -2659,6 +2663,7 @@ void uprobe_handle_trampoline(struct pt_regs *regs)
>  		valid = !next_chain || arch_uretprobe_is_alive(next_chain, RP_CHECK_RET, regs);
>  
>  		instruction_pointer_set(regs, ri->orig_ret_vaddr);
> +		arch_uretprobe_restore_return_address(ri->orig_ret_vaddr, regs);
>  		do {
>  			/* pop current instance from the stack of pending return instances,
>  			 * as it's not pending anymore: we just fixed up original
>

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
