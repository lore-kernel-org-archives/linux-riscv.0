Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B69AC606A327
	for <linux-riscv@archiver.kernel.org>; Sun, 13 Dec 2026 20:53:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NBSGe5NE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bJl4ELiH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KGob07OpPl2wlGnHR724gyWvg8xCAT5CJKPZxE/VBaE=; b=NBSGe5NEyuYIApUYTGxa3Xp/+c
	c2BQDkgZUCNg1IQbN20ijcM6j+xtrm/a1rzG0+6y6BMTC+625aMbCrKdEOHcIn3MZVf8TNq3QxefE
	tzVmw8j1dUBDXL5ArtehlX0cV1wBCmzY+byKzUkN3jsdjTeK3oSMYOAB9CArj8DzVbJ2DyQz9w5gc
	fcx1gyhT3mkdDa+CVca1wxv+GCHlVBLybswQler6DLMdgq9jLNKp1NaV9vQQFbjYAUfvUVznxLRim
	crGrLnTAKlOWpcKXcuFkSWlTA/r0XBtmizP5qojE+VPFPEwFv8KwdGBF30hZJddc0KORy9zBkM+6m
	7MRL7DFg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcqZA-00000005jWj-3mlv;
	Sun, 13 Dec 2026 20:53:08 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcqZ9-00000005jWb-1fH8
	for linux-riscv@lists.infradead.org;
	Sun, 13 Dec 2026 20:53:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 728FA60236;
	Sun, 13 Dec 2026 20:53:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAF071F00936;
	Sun, 13 Dec 2026 20:53:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797195186;
	bh=o7gfv/cuefMeOhVLlor5Bt35MX8OViJPt4ZGrSYNgxw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bJl4ELiHforvP0/JJsnFWwx5HnRxe33GC9sRQZH+MQxQTGwbOmcsPddo/4HF0q+wM
	 KE+W3lJqTm6/PzaBhHkfwE5Sm8mIXTfAXnAFcknw7nt12HOKYXPB6jGzhFtS15a6Yy
	 qULeBLKht2NUdoFtCxnYbZOOHMfRFzUOL/g0sAb/TI19O+M23Wk+Q9Vjtzshgu9V1X
	 Crc2o2MIEFSUyJw8tr5QPu2mCUb0ZL3rSH3b9OMu+cSVEiv3BO4LLUE5+716iGFzpv
	 ujz2sMseoVaxy74pqiOVkVChopNchgMaX4WzaZ6e84Ib3ygmTzRe4mNkH4lZJ+i/mP
	 6mEj/KxcgNDmw==
Date: Sun, 13 Dec 2026 13:53:00 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: Paul Walmsley <pjw@kernel.org>
Cc: wang.yechao255@zte.com.cn, linux-acpi@vger.kernel.org,
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
	zhanjie9@hisilicon.com, aou@eecs.berkeley.edu, alex@ghiti.fr,
	rafael@kernel.org, viresh.kumar@linaro.org, zhenglifeng1@huawei.com,
	pierre.gondois@arm.com, palmer@dabbelt.com, lenb@kernel.org
Subject: Re: [PATCH] ACPI: RISC-V: Fix false warning in cppc_read_ffh() for
 same-CPU reads
Message-ID: <20261213205300.GA3779338@ax162>
References: <20260609192856874Y8AaPpKL5TnmbgiWI8DI3@zte.com.cn>
 <b73841de-e818-a783-ac03-ed80feaf0903@kernel.org>
 <20261201205809.GA1860806@ax162>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261201205809.GA1860806@ax162>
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Paul,

On Tue, Dec 01, 2026 at 01:58:09PM -0700, Nathan Chancellor wrote:
> On Mon, Nov 30, 2026 at 06:18:16PM -0700, Paul Walmsley wrote:
> > On Tue, 9 Jun 2026, wang.yechao255@zte.com.cn wrote:
> > 
> > > Commit 997c021abc6e ("cpufreq: CPPC: Update FIE arch_freq_scale in
> > > ticks for non-PCC regs") changed the CPPC Frequency Invariance Engine
> > > to read AMU counters directly from the scheduler tick for non-PCC
> > > register spaces (like FFH), instead of deferring to a kthread. This
> > > means cppc_read_ffh() is now called with IRQs disabled from the tick
> > > handler, triggering the warning.
> > > 
> > > This is the same fix as commit df6e4ab654dc ("arm64: topology: Fix
> > > false warning in counters_read_on_cpu() for same-CPU reads").
> > > 
> > > Fixes: 997c021abc6e ("cpufreq: CPPC: Update FIE arch_freq_scale in ticks for non-PCC regs")
> > > Signed-off-by: Wang Yechao <wang.yechao255@zte.com.cn>
> > 
> > Thanks, queued for v7.4-rc.
> 
> This patch breaks the -Werror clang build in -next with:
> 
>   drivers/acpi/riscv/cppc.c:112:8: error: variable 'ret' is used uninitialized whenever 'if' condition is false [-Werror,-Wsometimes-uninitialized]
>     112 |                         if (WARN_ON_ONCE(cpu != smp_processor_id()))
>         |                             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>   include/asm-generic/bug.h:119:33: note: expanded from macro 'WARN_ON_ONCE'
>     119 | #define WARN_ON_ONCE(condition) ({                                      \
>         |                                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>     120 |         int __ret_warn_on = !!(condition);                              \
>         |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>     121 |         if (unlikely(__ret_warn_on))                                    \
>         |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>     122 |                 __WARN_FLAGS(#condition,                                \
>         |                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>     123 |                              BUGFLAG_ONCE |                             \
>         |                              ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>     124 |                              BUGFLAG_TAINT(TAINT_WARN));                \
>         |                              ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>     125 |         unlikely(__ret_warn_on);                                        \
>         |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>     126 | })
>         | ~~
>   drivers/acpi/riscv/cppc.c:120:7: note: uninitialized use occurs here
>     120 |                 if (ret)
>         |                     ^~~
>   drivers/acpi/riscv/cppc.c:112:4: note: remove the 'if' if its condition is always true
>     112 |                         if (WARN_ON_ONCE(cpu != smp_processor_id()))
>         |                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>     113 |                                 return -EPERM;
>   drivers/acpi/riscv/cppc.c:100:9: note: initialize the variable 'ret' to silence this warning
>     100 |         int ret;
>         |                ^
>         |                 = 0
>   1 error generated.
> 
> Seems legitimate?

Ping? I am still seeing this build breakage in -next. Would you prefer a
separate patch or can you just fold in the following diff, which is Wang
Yechao's diff applied against current riscv-fixes? I figured since it is
marked for stable, it would better for this to be addressed within the
patch than having two separate patches that need to backported together.

diff --git a/drivers/acpi/riscv/cppc.c b/drivers/acpi/riscv/cppc.c
index 358efde5b293..f33724c1bb76 100644
--- a/drivers/acpi/riscv/cppc.c
+++ b/drivers/acpi/riscv/cppc.c
@@ -115,10 +115,10 @@ int cpc_read_ffh(int cpu, struct cpc_reg *reg, u64 *val)
 			sbi_cppc_read(&data);
 		} else {
 			ret = smp_call_function_single(cpu, sbi_cppc_read, &data, 1);
+			if (ret)
+				return ret;
 		}
 
-		if (ret)
-			return ret;
 		if (data.ret.error)
 			return sbi_err_map_linux_errno(data.ret.error);
 
@@ -135,10 +135,10 @@ int cpc_read_ffh(int cpu, struct cpc_reg *reg, u64 *val)
 			cppc_ffh_csr_read(&data);
 		} else {
 			ret = smp_call_function_single(cpu, cppc_ffh_csr_read, &data, 1);
+			if (ret)
+				return ret;
 		}
 
-		if (ret)
-			return ret;
 		if (data.ret.error)
 			return data.ret.error;
 
-- 
Cheers,
Nathan

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
