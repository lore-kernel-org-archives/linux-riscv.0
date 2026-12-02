Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5107D606A323
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 17:12:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bVXpojEE;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=R/A/mwtR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eNaHZO/sArsNacd/3ap5kV7dBQBtbL5UjZ8sZYA0g+s=; b=bVXpojEE1IJ5R3aHWWKRHW010N
	im0P58NEQNH0GdZyjJKZBZ2HDa9a4LWRAFL+2jPxTQ7wjFp86UZwqk428k35Py4EUZPrIxWd1STLX
	rq+haJnk2xsbfAx/lmDDlpDDvUp1ojMfOlYkoWmsefOvdQout5AmWQ1j2CGYH6LOL4u662M/MmXOe
	s5Zb01iTxw477Kjt0l7LmGYvIiB3K3JaQTMzplWpgS5giesNkSooe7LZYMg1fRRbNzexMheVHq05b
	+8SeUbMqknKAYGmSqTiG1x5lngOjUMs4X9VTCxIWdFFxjB+GOJvUEHPvEqz6HpZ5ohCd4hmgO837J
	EpjNEtkA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYnsF-0000000CK3R-38Oi;
	Wed, 02 Dec 2026 17:12:07 +0000
Received: from smtprelay0013.hostedemail.com ([216.40.44.13] helo=relay.hostedemail.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYnsB-0000000CK2f-2rDd;
	Wed, 02 Dec 2026 17:12:05 +0000
Received: from omf17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 3BD031C3AE3;
	Wed,  2 Dec 2026 17:11:58 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf17.hostedemail.com (Postfix) with ESMTPA id 127D817;
	Wed,  2 Dec 2026 17:11:51 +0000 (UTC)
Date: Wed, 2 Dec 2026 12:11:50 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: song@kernel.org, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org,
 linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org,
 bpf@vger.kernel.org, mark.rutland@arm.com, peterz@infradead.org,
 tglx@kernel.org, frederic@kernel.org, paulmck@kernel.org,
 catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com,
 mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org,
 palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, ojeda@kernel.org,
 kernel-team@meta.com
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
Message-ID: <20261202121150.15e37fc8@gandalf.local.home>
In-Reply-To: <undine-1796219381766788557-2cd50063816d16a4@undined.local>
References: <20261201042201.3199928-1-song@kernel.org>
	<undine-1796219381766788557-2cd50063816d16a4@undined.local>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Stat-Signature: aumesp5qus6icxxdr5fbn3zny8wucrak
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_2 autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspamout01
X-Rspamd-Queue-Id: 127D817
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/I9orv3ODgPdqgkbrSoWI1G5xtk9eTO5M=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=6hkX7dY/HM4A8LuXvW5Jk2n8fqRTqWKmVEFg/i/ABIc=; b=R/A/mwtRaBdvyU+cB4bgKAi7sEfgEFxV/cX6dEK3ImUozcE4u/ntn+bSTD1WnQY5tNjHcgdz9Ray+iF5vS4CY85RJhIR5jDifnOyaq2cDXGGbAaLjuS9QqQ44wocYU4aYkyg7+/kJNi1STnYrKkGVcLOaLlHHC3FaU4dE8WVG48=
X-HE-Tag: 1796231511-709100
X-HE-Meta: U2FsdGVkX1+QVsedUy7e53rD0l1D/CsVDsU7yPgYE/X4cAWVBK+siMt5RBvzzB5h6F1jLvBnRzlsjz2GIZ66AGEc5sObykStFZ6u/3dDNXZh6FMhZoiblTkdvBoLxfOT0pluCJHesDGws54gh0QGPsOmER/ZqACJghBr4OdV8KHPBDe/1hif8URNPegVHuCnICOcJgnpIDePwsi7kCXM8mKLsIuNB18KCwR0AgkRSMB+/ISCW6+vOLpIr+ik357Imx8OcLOQEkKsiLOVxxwqKfyPYla71TmcdjTerSrhwOp8d0oGKVuUDfwiWJS1LzDUcQ0UnjDQKGwtcSA2jFETtKAbayFNf8u1
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_091203_947158_62E67D8C 
X-CRM114-Status: GOOD (  10.77  )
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
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 02 Dec 2026 22:49:41 +0900
"Masami Hiramatsu (Google)" <mhiramat@kernel.org> wrote:

> More importantly, there is a structural maintainability problem.
> It is impossible to know in advance whether a `static inline` helper
> function will actually be inlined or generated as standalone code.
> Unlike `noinstr` on x86, there is no compile-time check tool
> (such as objtool) detecting - across different architectures -
> calls from a function marked `notrace` to a function that is
> traceable.
> 
> So, I am opposed to making global semantic changes before such tools
> are in place.

Could simply add a config to make all inline nops. If you really need
something inlined, you use __always_inline.

-- Steve


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
