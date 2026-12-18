Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B82A606A683
	for <linux-riscv@archiver.kernel.org>; Fri, 18 Dec 2026 19:07:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tTVsVIyX;
	dkim=fail reason="signature verification failed" (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=iHT/zRv7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=H+NpjIQq0+tiu1dykpOD54Nu0DmDi3a9HoTIS+boQ+Q=; b=tTVsVIyX9bMaooxRav41gzCcJc
	qN47XH47Chz3lLDffsWjJW/FpiM5gpVQ1ufh7/oaVuPEOopko2CxxoMADKRuyAXOSoJjeuWhpnw7Y
	5kwC6UXEaKSnfF7XBdHapWSSWBV3O0o5FlrtnDRAsZwGEfs9spH4KhRmwLDTSijYAS6Ub2bI8u3sR
	Q/U00ltMgu+A0xNqPIjCIaXDpQYM+xka0MGp3WF7op2bwJ/azIC9+tXe6NCAJ2joJwrWrP/PPiqyz
	PliJwGCy8GQOoV5AqXb3XBnJgcScS7AaadqgdPK9B5N+sd6o5Hkj95CysxTGOTFt5LIvSlW7bSsMB
	KRyUMVMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedIB-00000003UPW-2Qpr;
	Fri, 18 Dec 2026 19:06:59 +0000
Received: from mail.alien8.de ([2a01:4f9:3051:3f93::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedI1-00000003UEK-3fXz
	for linux-riscv@lists.infradead.org;
	Fri, 18 Dec 2026 19:06:55 +0000
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id A480B40E0149;
	Fri, 18 Dec 2026 19:06:46 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id SrWIQOzIV8D9; Fri, 18 Dec 2026 19:06:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797620802; bh=TkryQBMP1v8lkCKfx6XocyjXeH58bNiaRmLgeFEqltg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=iHT/zRv73z+X+8j0fSV6lzDA56H5A8pqB0LhwzrrAQjNskP8LRhBE5POrIDX+YS+N
	 b0t7Sqi07u7trAAu4IcM7dSKz9Mkk4Pwok29bZ36HpfdReLirpgLdZjE8dD/UWPSOd
	 55DAcEsmPIqN6PLQl9mInIOvCWsJv5boyukROtFSRJ+tPTqkGXrXhb9ESJuDNRHi8l
	 L0gWXxeKVEWHNgiVs7blpwke/tUFMQ3M8EJpZb6k0NsHagcfQk/CzioDw8az/CEuLD
	 fjVV4BwNL8+/Ao+ELtcmQKOUEAbQ/NFfes08FhswgPhBnrNraV8mTVxoPZ4bejgHs6
	 PCSSpAHgUNQ9NpvQEMelUBIlaoNwtzrZ8S8vLlqYILy7Z87J2wC/8MQkVemwdEqi2K
	 qIHEbSwKnt3c53bRkKlE6pstiuhHUiii185kPzrPlHFFsV4MuHmRG/Mm9IaodApj0N
	 B/zPvlUtko84am/FfWnGG5wZLIfHURn2m9NAl4qqqr4w5gNzowBqr45RD3pJDOI1XE
	 4b8ZJqO0FKhcYMod1xhY+eF0eBdI53/JUd7+NAttOrPRlZ9WFB706VeK1+Zised84i
	 J7W663jeKhldo7A17fAEVhlhNGTP96PTRICfmA3150/cTtwNNvz4T6cTJ1cqNba2bP
	 3ZMOfWZ6LYhuO5kUP0bgXtwE=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::1b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 1B63440E00C2;
	Fri, 18 Dec 2026 19:06:18 +0000 (UTC)
Date: Fri, 18 Dec 2026 11:06:16 -0800
From: Borislav Petkov <bp@alien8.de>
To: jim.cromie@gmail.com
Cc: Peter Zijlstra <peterz@infradead.org>,
	Josh Poimboeuf <jpoimboe@kernel.org>,
	Jason Baron <jbaron@akamai.com>, Alice Ryhl <aliceryhl@google.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ard Biesheuvel <ardb@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Shuah Khan <shuah@kernel.org>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-riscv@lists.infradead.org
Subject: Re: [PATCH v4 0/7] static_call, tracepoint, tracing: Batch
 multi-event tracepoint updates
Message-ID: <20261218190616.GHayWEKMxYhem9ecDE@fat_crate.local>
References: <20261218-tracepoint-batch-v4-0-332f72c47853@gmail.com>
 <20261218183506.GFayV82mJx8YAZyVKJ@fat_crate.local>
 <CAJfuBxwpXGTEF-TzRhyEmu-4dxfbzsqhZ7_O2S1nj3J2Kx+Xsw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAJfuBxwpXGTEF-TzRhyEmu-4dxfbzsqhZ7_O2S1nj3J2Kx+Xsw@mail.gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_110650_720836_A6C985F7 
X-CRM114-Status: UNSURE (   7.84  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-5.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 11:59:49AM -0700, jim.cromie@gmail.com wrote:
> PeterZ had replied asking for a single text_poke_array instead
> of sc_poke_array, so I reworked and tested that,
> and replied with a new revision.

And? That doesn't mean you should spam within two days again!

> I'll wait for further feedback.

While you're waiting, do me a favor, please, and read that section from
Documentation/process/submitting-patches.rst I keep pasting to you and others
so that you can understand how this whole kernel development flow thing should
work.

Thx.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
