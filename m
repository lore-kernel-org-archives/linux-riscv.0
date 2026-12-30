Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A97DC606A31F
	for <linux-riscv@archiver.kernel.org>; Wed, 30 Dec 2026 07:11:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ulgXeZbZ;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=H1jNBntr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UuOhAY4lu5QY7a71g0U9iQz6MT02BcK80kbSBF8Z4Rg=; b=ulgXeZbZTBLeMYi+JRcRpjyfRD
	/AJruEP6o9rpj+z8a0k0VfLYWBTcgUtbXeLXa3whrKXFOsWrFKmBtEhhzDDq/2NwYu6BzQqK/YQtH
	9PmxFGdfx2lVzVIYjrAgwcuK5YKlKykCccRjPQ1Qd3TY2fTBeIs2bLVAd9MVZqHDpq/AEwcTwT+9U
	FjrS2L3AJslwFGg6IqfQwQRWzVolpnK/WDow/ZQGbnRe8MT75/GMKIKSpgkQdNoIEWUMNBPH7mYz9
	9sRdU3ndSJa9RbXz9/UwAGVhCcYHu6aiwKzKMBDg4NZruZG4KHUs6qugThRLKJzjgThN2dXnEAqQa
	nLlSD9Vg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xinq4-000000058S6-3yXH;
	Wed, 30 Dec 2026 07:11:12 +0000
Received: from m16.mail.163.com ([220.197.31.2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xinq1-000000058Rh-2l0Z
	for linux-riscv@lists.infradead.org;
	Wed, 30 Dec 2026 07:11:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=AemkWxbK7GgsQOD8ssFNwH5HRLbe5W6jQv7r/RZVgpo=;
	b=H1jNBntrIx0tMsrfrsKlcnkazegxNwB0lG7o13jE474DozKEBrnjIzDypJGeBV
	WCMMG1P/A7NMlArE1egbMuavR9ny8WVKNwZSjgaKkKYY8YO+8WMuKc9K196QLyxb
	3X0nhnU/JDJfwoY9BdpqV6eT79Qqk1V1ufiSey4xNMISI=
Message-ID: <9afcfa71-1cf0-4655-b211-aadb90a66524@163.com>
Date: Wed, 30 Dec 2026 15:10:15 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 0/2] riscv: kgdb: Coordinate I-cache synchronization
 on parked CPUs
To: Daniel Thompson <danielt@kernel.org>
Cc: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Jason Wessel
 <jason.wessel@windriver.com>, Alexandre Ghiti <alex@ghiti.fr>,
 Douglas Anderson <dianders@chromium.org>, linux-riscv@lists.infradead.org,
 linux-kernel@vger.kernel.org, kgdb-bugreport@lists.sourceforge.net,
 Xionggui Chen <chenxionggui@lanxincomputing.com>
References: <20261215120829.744277-1-evers_chen@163.com>
 <azJdgAZ2z_tkXRKE@aspen.lan>
Content-Language: en-US
From: Xionggui Chen <evers_chen@163.com>
In-Reply-To: <azJdgAZ2z_tkXRKE@aspen.lan>
X-CM-TRANSID: _____wDXvwVXrjRr_NoqTg--.59626S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Ar15uF1kCFykJryUGFyxGrg_yoW5JF4xpa
	98Kayj9F4DtFW7Cwn7Ar48X34SyrWrXr47Xr4rt34Fy3s8tr9agF18ta4Y9F9rWrs3Gw4I
	gr4j93s5X34jyFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRy7KsUUUUU=
X-CM-SenderInfo: xhyh22pbfkv0i6rwjhhfrp/xtbC7Bips2s0rlhUjwAA3c
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_231110_420158_F17D494F 
X-CRM114-Status: GOOD (  18.03  )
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
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-2.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Daniel,

Thanks for the suggestion.

I agree that keeping the fix within the RISC-V architecture code would 
be preferable.

Deferring remote instruction-cache synchronization until each hart 
resumes from the debugger should significantly simplify the 
implementation and avoid introducing additional synchronization and 
state management into the KGDB core.

I'll investigate this approach and focus on fixing the reproducible 
deadlock in the normal stop-the-world debugging path. Incomplete roundup 
handling could be considered separately, provided the proposed fix does 
not introduce new regressions in that path.

I'll test the architecture-only approach on both QEMU and RISC-V hardware.

Thanks,
Xionggui


On 12/28/26 21:00, Daniel Thompson wrote:
> On Tue, Dec 15, 2026 at 08:08:27PM +0800, Xionggui Chen wrote:
>> From: Xionggui Chen <chenxionggui@lanxincomputing.com>
>>
>> Hi all,
>>
>> Can KGDB use the debugger wait loop to synchronize instruction caches
>> when a synchronous IPI cannot reach a CPU parked with interrupts off?
>>
>> On RISC-V, the CPU writing a software breakpoint may wait for an IPI
>> to complete while the target waits for the debugger to release it.
>> This is a possible circular wait. I have not established that it
>> caused the original hang.
>>
>> Patch 1 gives KGDB its own flush interface and preserves the default
>> behavior. Patch 2 lets parked CPUs execute a local fence.i and
>> acknowledge a request. It synchronizes the next KDB CPU before a
>> handover and the parked CPUs before release. An incomplete roundup
>> restricts debugger operations that could modify instructions.
>>
>> Two questions for reviewers:
>>
>>    - Is the restricted GDB command set appropriate when some CPUs
>>      have not entered the debugger?
>>    - How should KGDB handle a CPU that stops acknowledging requests
>>      after parking? The wait is currently unbounded. Simply timing
>>      out and resuming could expose stale instructions.
> kgdb/kdb are "stop the world" debuggers so I wonder if this problem can
> be solved purely in the RISC-V code. We could avoid the IPI entirely if
> in_dbg_master() providing there is an unconditional fence.i on the
> debug resume path (which is also arch code). This approach is safe since
> kgdb/kdb shouldn't be modifying it's own code.
>
> Breakpoints are cleared and resumed on each debug enter/exit already so
> it should be fine to make the fence.i unconditional (since it will be
> needed).
>
>
> Daniel.


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
