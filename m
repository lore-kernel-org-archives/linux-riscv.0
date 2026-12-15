Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A5E2606A32D
	for <linux-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 04:00:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Zd8Jr3oI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dp/wBE97
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:Message-ID:
	In-Reply-To:Subject:cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9nW90uZqWbTf7Xl59nP49p6RvcVcbVSC3I75w+639ac=; b=Zd8Jr3oI9Qn7AnBWY5yCpDbQUn
	TCGbujfTLrPbmsU81RcZnY1Y3UHoOqynH4ItHYzD8YTJB19BkuHOUJ+60gSm+sj1RTCt1dhXU37SG
	j74IG+Gr68tYsFEujDHv0etkoKHHWFyRWciM3cHPe1Cwk0LfynppFy4nWN+DCl8rf7nvNTbnNaAGN
	NyG71bh8sOfee6kpdC6zpzwDlG4KQLKsTXDxW+K6RJKpv3qj80+EX8GVsMpdNZr6dK46Wov7Ozi03
	Nhdz1Oxzqlv+NWKp+N9p8MgK+xBowD3qg2Vn8twXs1aMpYFBkG2uqc9Ji/C790T1Qz5J4OhlwOuTY
	p1Z8hS/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdJhi-00000009Zbi-17LH;
	Tue, 15 Dec 2026 03:59:54 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdJhg-00000009ZbZ-1EC7
	for linux-riscv@lists.infradead.org;
	Tue, 15 Dec 2026 03:59:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 67438609FE;
	Tue, 15 Dec 2026 03:59:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43D1B1F00936;
	Tue, 15 Dec 2026 03:59:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797307191;
	bh=PNuP22Kd2JcKUxvyZ64sm/lC0PVdUNnZ0LjbZGUpO7M=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=dp/wBE97t7ze8C92wKdnSdtHMCyrsI/LLT40jGncY65XHfoUI2aNsBUac1hlnIL2u
	 xTwCij41KrdOQQih9jsz61RNtHZW7zylngFVtD/XhWtLpyLBlp2rEPqwqaCQ7LED9o
	 Y9nwTI4pqEOmiNB0ueA6hu3KZ7q/NzYWYehsKZfPq1Z44GiEqT6l95Q5qN2z0MORvb
	 foJfKmXz/qGvEZH22QMDKUYrSzdCbROORplwuthehuUyN8JMCkbNUeseaKjZdwRrJ/
	 P7gPwvZ9aDurPCw9bwWNYXJIt3W+/IASIG0ySAHkmmVSw+EkVU1kox/0Idgg3PuPgo
	 Ij8a5ZJwXvT0A==
Date: Mon, 14 Dec 2026 20:59:46 -0700 (MST)
From: Paul Walmsley <pjw@kernel.org>
To: Nathan Chancellor <nathan@kernel.org>
cc: Paul Walmsley <pjw@kernel.org>, wang.yechao255@zte.com.cn, 
    linux-acpi@vger.kernel.org, linux-riscv@lists.infradead.org, 
    linux-kernel@vger.kernel.org, zhanjie9@hisilicon.com, 
    aou@eecs.berkeley.edu, alex@ghiti.fr, rafael@kernel.org, 
    viresh.kumar@linaro.org, zhenglifeng1@huawei.com, pierre.gondois@arm.com, 
    palmer@dabbelt.com, lenb@kernel.org
Subject: Re: [PATCH] ACPI: RISC-V: Fix false warning in cppc_read_ffh() for
 same-CPU reads
In-Reply-To: <20261213205300.GA3779338@ax162>
Message-ID: <094f41ab-3a8d-2be4-404a-7a0f956ee2e3@kernel.org>
References: <20260609192856874Y8AaPpKL5TnmbgiWI8DI3@zte.com.cn> <b73841de-e818-a783-ac03-ed80feaf0903@kernel.org> <20261201205809.GA1860806@ax162> <20261213205300.GA3779338@ax162>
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
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Nathan,

sorry about the delay,

On Sun, 13 Dec 2026, Nathan Chancellor wrote:

> On Tue, Dec 01, 2026 at 01:58:09PM -0700, Nathan Chancellor wrote:
> > On Mon, Nov 30, 2026 at 06:18:16PM -0700, Paul Walmsley wrote:
> > > On Tue, 9 Jun 2026, wang.yechao255@zte.com.cn wrote:
> > > 
> > > > Commit 997c021abc6e ("cpufreq: CPPC: Update FIE arch_freq_scale in
> > > > ticks for non-PCC regs") changed the CPPC Frequency Invariance Engine
> > > > to read AMU counters directly from the scheduler tick for non-PCC
> > > > register spaces (like FFH), instead of deferring to a kthread. This
> > > > means cppc_read_ffh() is now called with IRQs disabled from the tick
> > > > handler, triggering the warning.
> > > > 
> > > > This is the same fix as commit df6e4ab654dc ("arm64: topology: Fix
> > > > false warning in counters_read_on_cpu() for same-CPU reads").
> > > > 
> > > > Fixes: 997c021abc6e ("cpufreq: CPPC: Update FIE arch_freq_scale in ticks for non-PCC regs")
> > > > Signed-off-by: Wang Yechao <wang.yechao255@zte.com.cn>
> > > 
> > > Thanks, queued for v7.4-rc.
> > 
> > This patch breaks the -Werror clang build in -next with:
> > 
> >   drivers/acpi/riscv/cppc.c:112:8: error: variable 'ret' is used uninitialized whenever 'if' condition is false [-Werror,-Wsometimes-uninitialized]
> >     112 |                         if (WARN_ON_ONCE(cpu != smp_processor_id()))
> >         |                             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> >   include/asm-generic/bug.h:119:33: note: expanded from macro 'WARN_ON_ONCE'
> >     119 | #define WARN_ON_ONCE(condition) ({                                      \
> >         |                                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> >     120 |         int __ret_warn_on = !!(condition);                              \
> >         |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> >     121 |         if (unlikely(__ret_warn_on))                                    \
> >         |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> >     122 |                 __WARN_FLAGS(#condition,                                \
> >         |                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> >     123 |                              BUGFLAG_ONCE |                             \
> >         |                              ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> >     124 |                              BUGFLAG_TAINT(TAINT_WARN));                \
> >         |                              ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> >     125 |         unlikely(__ret_warn_on);                                        \
> >         |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> >     126 | })
> >         | ~~
> >   drivers/acpi/riscv/cppc.c:120:7: note: uninitialized use occurs here
> >     120 |                 if (ret)
> >         |                     ^~~
> >   drivers/acpi/riscv/cppc.c:112:4: note: remove the 'if' if its condition is always true
> >     112 |                         if (WARN_ON_ONCE(cpu != smp_processor_id()))
> >         |                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> >     113 |                                 return -EPERM;
> >   drivers/acpi/riscv/cppc.c:100:9: note: initialize the variable 'ret' to silence this warning
> >     100 |         int ret;
> >         |                ^
> >         |                 = 0
> >   1 error generated.
> > 
> > Seems legitimate?
> 
> Ping? I am still seeing this build breakage in -next. Would you prefer a
> separate patch or can you just fold in the following diff, which is Wang
> Yechao's diff applied against current riscv-fixes? I figured since it is
> marked for stable, it would better for this to be addressed within the
> patch than having two separate patches that need to backported together.
> 
> diff --git a/drivers/acpi/riscv/cppc.c b/drivers/acpi/riscv/cppc.c
> index 358efde5b293..f33724c1bb76 100644
> --- a/drivers/acpi/riscv/cppc.c
> +++ b/drivers/acpi/riscv/cppc.c
> @@ -115,10 +115,10 @@ int cpc_read_ffh(int cpu, struct cpc_reg *reg, u64 *val)
>  			sbi_cppc_read(&data);
>  		} else {
>  			ret = smp_call_function_single(cpu, sbi_cppc_read, &data, 1);
> +			if (ret)
> +				return ret;
>  		}
>  
> -		if (ret)
> -			return ret;
>  		if (data.ret.error)
>  			return sbi_err_map_linux_errno(data.ret.error);
>  
> @@ -135,10 +135,10 @@ int cpc_read_ffh(int cpu, struct cpc_reg *reg, u64 *val)
>  			cppc_ffh_csr_read(&data);
>  		} else {
>  			ret = smp_call_function_single(cpu, cppc_ffh_csr_read, &data, 1);
> +			if (ret)
> +				return ret;
>  		}
>  
> -		if (ret)
> -			return ret;
>  		if (data.ret.error)
>  			return data.ret.error;

I'll fold this fix into the original patch.  

Thanks very much,


- Paul

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
