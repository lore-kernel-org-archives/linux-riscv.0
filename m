Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C576606A323
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 07:58:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=O0+ILK3p;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M4ADfMwm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:In-Reply-To:
	Cc:To:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kFlAWVicJYlp9dsGeDgJ09KQrt830rSZjaAXwuXFQp4=; b=O0+ILK3p89fpVe3rtCGcJuBHNn
	y04CzjLzY8qJpVt7SFclgxiKpBh0vYog5/fHApQbiaeg7ceILQM7FdgYIMZPGrJ1A+U5vM7ZoOtL7
	2zcXvd1wg+1ujKEqJ+DpxdkjEnjVlilN0gJNAz9UfirhbV4mLv83PlO4S8ntw3QsaqoGm1Req73cd
	2tiImGAPad9GjDdvjE3+Gjdgpm3BJ/2/GFHQIr60YDUljpERb7cbFgE3fS/7fmkKqDE1mRaWvDwQf
	gbvIUzQh39cSFVfYNkjchCNHi3uR1/q1pAV8IM38vfvuqTMr+I5V2FSuLT0okKiDy277rKhrlXfkv
	nDEwKYbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfEr-0000000Aalw-0nGz;
	Wed, 02 Dec 2026 07:58:53 +0000
Received: from mail-dy1-x1331.google.com ([2607:f8b0:4864:20::1331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfEo-0000000AalD-10bq
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 07:58:51 +0000
Received: by mail-dy1-x1331.google.com with SMTP id 5a478bee46e88-3869f03af6aso12088153eec.1
        for <linux-riscv@lists.infradead.org>; Tue, 01 Dec 2026 23:58:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796198329; x=1796803129; darn=lists.infradead.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1pYtnOXjjOXT04bujBa4Hhi25HgpfGKH+acM/c6omyE=;
        b=M4ADfMwmTNEbUelCJWPI1LKrO22xcUyfrnXQ6Q/2pr4kNWVzr+uhr6BZyDusbKljZg
         XBIsX0Qp+e/FCwa4yIyIqh/JXh9g95hmEk2SFekrDELFgujltgCIfDl4pnClT9pHypuh
         L5YIYQkz+wAj9ngQdQVpgtvStqKMA8l/a6ZfW9nbqmW69zYDEEFpxTVlxEt6Vf6pzrHl
         CmWNWywrQZxzfazVitbutfEm5FOAj/vAfCG8CKn40eZAzU69YGhMuEXaDU5iYiz68jWE
         ks4JM1GKF7IIdFM647ci+lWDkNttCLealjIVRfy8P6BDeHyItiU70ymM/i/aC4Qv52i7
         Urhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796198329; x=1796803129;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1pYtnOXjjOXT04bujBa4Hhi25HgpfGKH+acM/c6omyE=;
        b=bpC/Fbk67I7ob6Pvi5lE9iTQYeCFB1VeyVttUyW76zoOExxszHGd1kFZCkD6ThIftr
         xnmStJy/7umPvIXeMkKkcnWqa626jgFLa6E7IW78G4zdxslLzEUTdmpM4g4+iOgVo+UK
         v8a5LcO1gvpzrSDDTW0yHpQtuw6kAIsVqQY2Q1MLq4qrs2Sswt9SyqLZuxsaG49SPW+l
         bX1+A2xQeboOEnTGMGwceRNs7p+wZK0BkvclPIq1oun94KfEx8QiueMwF5KbFWvmFAF9
         mu/FO/ST2hv8yoSBFEWqR4ulneazG7KvrdhFow0DKs+UptVMN5J4Pip6F+051x4vZDB8
         NeOQ==
X-Forwarded-Encrypted: i=1; AL+hErHBESKpaDAZyumEDvbHlQ8AzP6P/5gl6OZyOE19Q7179XZIJSupQUKU6OsvT/wxEcsN7NH13ovJjnZi9Q==@lists.infradead.org
X-Gm-Message-State: APuU4Z8WpT3UK1ahmO7aXzwN+cM7V8drN8EAnGDKkuBhPQh51FL0kTfX
	P6LW0kqAjVisQWRQrLKHe7rXr6alp8VLgmY/EEzZg0O8v3s14QlNNM2T
X-Gm-Gg: AZFdTZcfeWp4di0Eo6bz94m/G+t+cNZMLqZNlM3qbOitdWoGSEeBRmZapsJP02efNP1
	1dLocboQvwKn7nBtgxVPDJ9zBbTYhgDGDQ6gWkd8IsOsNKUskEFpWTbWJfzNkOkuFAh0SWoDtEQ
	F85UMt7aRqkmEOUuuSZRRHG/GuUjrYgbZ1nsR6Ln8XIvxKC+B9YIkdf0AqW3f41d2UqzVwhdZBK
	ehaJyecFBYQrrg0Fhe1so6yJE69H6EmIzmpfBK/O5DqvMdBlBgmUnPcKtSziAT1l4hLckRSG7sR
	s0insUElBm80Bej9ULXOIppFNs13aEkI7Kxzf2BX1MGBHyOhEZ+2ZB0Io2l5mTXUOXgrGaXhS2m
	DRJ+21t3nEA9cIW9SllyW+vBf1hcMJ+7M03kCqRc7vYtSzRFIb29BZUb+9Cx7JylSS/SSekPG2u
	IsC0KPhJOF2xM8IEc1ZdPwR4S8ZWJKfkf9Mr0xLzNMRV5DaVqds3Qags8kCoezZUGw9m45oDLWQ
	GZGV5mmpyiX3g87qN2k2RDgAswMMTtlDbEexW3UvsPQhOiZbrWQk2//9gmj8bIeB2OiAwJWoWR+
	c/0twLt8iAX5lSRxrTTZfsi2OZK2RHeo0w38HVb7AkdGjTeg7pGF3NqrVFH9fM98u6VXi+n7rav
	xBQ==
X-Received: by 2002:a05:7300:e003:b0:386:a75c:4a78 with SMTP id 5a478bee46e88-386a75c4cb3mr31039224eec.15.1796198329039;
        Tue, 01 Dec 2026 23:58:49 -0800 (PST)
Received: from [192.168.10.146] ([67.174.242.98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7f59sm122020606eec.6.2026.12.01.23.58.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:58:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH v1] riscv: fix missed update on an interrupted RMW of
 regs->status
From: Charlie Jenkins <thecharlesjenkins@gmail.com>
To: Andy Chiu <tchiu@tenstorrent.com>
Cc: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Oleg Nesterov <oleg@redhat.com>, Andy Chiu <andybnac@gmail.com>, 
 Eric Biggers <ebiggers@google.com>, linux-riscv@lists.infradead.org, 
 Guobin Zhang <guobin.zhang@intel.com>, dfustini@oss.tenstorrent.com, 
 greentime.hu@sifive.com, Anup Patel <anup@brainfault.org>, 
 Charlie Jenkins <thecharlesjenkins@gmail.com>, 
 Kaiwen Xue <kaiwenx@rivosinc.com>, Deepak Gupta <debug@rivosinc.com>, 
 Sergey Matyukevich <geomatsi@gmail.com>, Drew Fustini <fustini@kernel.org>, 
 Yicong Yang <yang.yicong@picoheart.com>, Ivy Lopez <skunkolee@gmail.com>, 
 Aurelien Jarno <aurelien@aurel32.net>, 
 Troy Mitchell <troy.mitchell@linux.dev>, Jisheng Zhang <jszhang@kernel.org>, 
 Conor Dooley <conor.dooley@microchip.com>, Zong Li <zong.li@sifive.com>, 
 Nam Cao <namcao@linutronix.de>, Samuel Holland <samuel.holland@sifive.com>, 
 Vivian Wang <wangruikang@iscas.ac.cn>, Yunhui Cui <cuiyunhui@bytedance.com>, 
 Yong-Xuan Wang <yongxuan.wang@sifive.com>, 
 Andrew Jones <andrew.jones@linux.dev>, Zishun Yi <vulab@iscas.ac.cn>
In-Reply-To: <20261130220217.2422005-1-tchiu@tenstorrent.com>
References: <20261130220217.2422005-1-tchiu@tenstorrent.com>
Date: Tue, 01 Dec 2026 23:58:43 -0800
Message-Id: <179619832363.960622.12524807359857218816.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796198327; l=4139;
 i=thecharlesjenkins@gmail.com; s=20260605; h=from:subject:message-id;
 bh=gLS7x9yxcP052nHlPpbQda/1pvBUCVZvWTOT86zsAq8=;
 b=L9S0q/oBqga0L3mWTU5ELsR0tMWG0Of98dwC6Oka2VQaje5FzJe6uMJnyz9Gq8XmAUJIHwRG7
 jnVxlXqIsvyBCzNC0Zckcoo2k7p50glc3BPBNJ+I8G88WxjdOxqYjTj
X-Developer-Key: i=thecharlesjenkins@gmail.com; a=ed25519;
 pk=ajnnRQ98PIdwKp4HeMkq9U32okYbnh6Zb4G3o5XXvkg=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_235850_287063_B3ECF937 
X-CRM114-Status: GOOD (  24.65  )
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Before this patch, preempt_disable is not enough to protect the SR_FS
> update in signal handling. As kernel-mode vector, which also update
> regs->status, is allowed in softirq context and it can come right after
> serving an interrupt.
> 
> Move SR_FS and SR_VS into its own separate field in pt_regs so that
> RMW of SR_FS does not need to carry the same synchronization primitive
> as non-atomic update of SR_VS. Also, export vendor's alternative macros
> so that they can be reused in assembly code.
> 
> CC: Guobin Zhang <guobin.zhang@intel.com>
> Fixes: 956895b9d8f7 ("riscv: vector: make Vector always available for softirq context")
> Signed-off-by: Andy Chiu <tchiu@tenstorrent.com>
>
> diff --git a/arch/riscv/include/asm/csr.h b/arch/riscv/include/asm/csr.h
> index 621f84d1898f..71c7fd9d8f26 100644
> --- a/arch/riscv/include/asm/csr.h
> +++ b/arch/riscv/include/asm/csr.h
> @@ -27,6 +27,14 @@
>  #define SR_ELP		SR_SPELP
>  #endif
>  
> +#define SR_OFF		_AC(0x00000000, UL)
> +#define SR_INITIAL	_AC(0x00000001, UL)
> +#define SR_CLEAN	_AC(0x00000002, UL)
> +#define SR_DIRTY	_AC(0x00000003, UL)
> +#define SR_VS_THEAD_SHIFT		23
> +#define SR_VS_SHIFT			9
> +#define SR_FS_SHIFT			13
> +
>  #define SR_FS		_AC(0x00006000, UL) /* Floating-point Status */
>  #define SR_FS_OFF	_AC(0x00000000, UL)
>  #define SR_FS_INITIAL	_AC(0x00002000, UL)
> @@ -52,6 +60,7 @@
>  #define SR_XS_DIRTY	_AC(0x00018000, UL)
>  
>  #define SR_FS_VS	(SR_FS | SR_VS) /* Vector and Floating-Point Unit */
> +#define SR_FS_VS_THEAD	(SR_FS | SR_VS_THEAD)
>  
>  #ifndef CONFIG_64BIT
>  #define SR_SD		_AC(0x80000000, UL) /* FS/VS/XS dirty */
> diff --git a/arch/riscv/include/asm/ptrace.h b/arch/riscv/include/asm/ptrace.h
> index addc8188152f..a56498055218 100644
> --- a/arch/riscv/include/asm/ptrace.h
> +++ b/arch/riscv/include/asm/ptrace.h
> @@ -49,6 +49,8 @@ struct pt_regs {
>  	unsigned long t6;
>  	/* Supervisor/Machine CSRs */
>  	unsigned long status;
> +	u8 sr_vs;
> +	u8 sr_fs;
>  	unsigned long badaddr;
>  	unsigned long cause;
>  	/* a0 value before the syscall */
> diff --git a/arch/riscv/include/asm/switch_to.h b/arch/riscv/include/asm/switch_to.h
> index 970f89935f0e..61588f7b03cf 100644
> --- a/arch/riscv/include/asm/switch_to.h
> +++ b/arch/riscv/include/asm/switch_to.h
> @@ -22,21 +22,19 @@ extern void __fstate_restore(struct task_struct *restore_from);
>  
>  static inline void __fstate_clean(struct pt_regs *regs)
>  {
> -	regs->status = (regs->status & ~SR_FS) | SR_FS_CLEAN;
> +	regs->sr_fs = SR_CLEAN;
>  }
>  
>  static inline void fstate_off(struct task_struct *task,
>  			      struct pt_regs *regs)
>  {
> -	preempt_disable();
> -	regs->status = (regs->status & ~SR_FS) | SR_FS_OFF;
> -	preempt_enable();
> +	regs->sr_fs = SR_FS_OFF;
I think these operations might be able to be done atomically and then we
don't need to disable preemption or split these away from sstatus for
clean/off.

__fstate_clean is only ever entered when initial, clean, or dirty.

There is a single entry point when regs->status=initial and that is
start_thread(), which immediately goes on to call fstate_restore() which
sets regs->status to clean. So as it stands, I don't think there is any
functional difference between initial and clean. We could just have all
threads start at clean and get rid of setting it to initial in the first
place. The semantics of having a thread start off as "initial" only to
immediately have registers restored seems off to me anyway, I would
expect "initial" to be some default fp values instead of parent fp
values as it is being used here.

When __fstate_clean is entered with regs->status=clean/dirty a simple
atomic and of ~0x2000 can be performed to arrive at clean again.

__fstate_off previously has the somewhat silly operation of
"(regs->status & ~SR_FS) | SR_FS_OFF" which is the same as "regs->status
& ~SR_FS" since SR_FS_OFF is 0. An atomic and can represent this as
well.

The same idea should be true for vector.

Let me know if I am missing some condition here :)

-- 
- Charlie


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
