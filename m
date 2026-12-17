Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 965B3606A337
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 06:28:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pHdyxvvM;
	dkim=fail reason="signature verification failed" (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=V9nuHNjQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VW0GUdv81NlWompwduV3Boj4DuOjZS0QH76QqfrtGew=; b=pHdyxvvMTp6j3hcLwE8Di5z7Ez
	fZ412IiX4S6AdgfC95Umf03Cnbfu+JK7HzAF6X1d9PuPOl2ImwReptqyjqhHaPNERfbgmGMjv863z
	f5xNakhA7yEgTKgYCu/xjAd3AZ7qFlsCnkOy0oFGDCMY/r1wPNaQf/+jiX0Cc9FDPBQ6i/uLdMliR
	jSX5CkArx6R4P2fZ0lLbj+hKVEGJ0ZyMlxb7DDvHWHfio+e2aWbGqV5IxGWyjZCZWMws3akkJXr9Q
	yVrMVMWs57MGCOhLUGkwt3GY+/7+0pUq7FcUBEz4STlKusZ4qRBUWtASnwlqSnmtgIPRKVQgQDZhF
	p87UGg3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe4yi-0000000Fqxu-1QMJ;
	Thu, 17 Dec 2026 06:28:36 +0000
Received: from mail.alien8.de ([65.109.113.108])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe4ye-0000000Fqwv-3BcJ;
	Thu, 17 Dec 2026 06:28:34 +0000
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 3853A40E023A;
	Thu, 17 Dec 2026 06:28:29 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id pqsztuo29WZk; Thu, 17 Dec 2026 06:28:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797488905; bh=pWumDRE7ODl4kEJKPDgf+7zO4Utio6PMhZrxm9LU4xY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=V9nuHNjQ/jCXt6Apj1irMnLjCsE/iK5TXWXiUzw2bCiPTWLhSBufgBb+Gb5/k5blQ
	 dCM4rIthKOneoOfXVtylhbl8BFTFt+0ZQxYdPvZzP2aQvRwPvaDW8mLApybQj0AMkv
	 rp4ZyNPc9C0skHUKHn+TisSYDaWB8kfPcWTdT6o1yxKb7mSFJrRyNnYWME4sTSPdW2
	 grS3JSQzrLpYkj8Od1ZxRWxQDqR6MIl+UXKga40M4YmeDU1C3vQrvTRGD3f4nJnQKv
	 JNolQICNuCCUbQK/xYFrr2mJQiyX4WdJo4HOTjXkJr9DlkApkH1R2K3DIQrE+Ugi1E
	 m/TNQ3Dnr9lnWolZcQSKerBFW65A8AaDkzQ4eNwdDu9aiSmwt6iPyuP3Fwix2l8BSO
	 M3Zz0v+IkGPyVoKQwv0WaVbSYvyXZVypeOZOpz6Ve4Yo9S2Ny/JVFcKXsea41FOiqE
	 jxGxyJcTU7Z3N9ucB2mOzmo8VdPzraWVOeFRGWujP0A9/XoWR4wgkDaE1fCAkI8S0l
	 rgCy7hbFrRZkoG8TjA9UR8v6DGLveDWijlzXk81dxBlP4CjimK48MEvAe7ZFO/i4Nb
	 TzMVnw8NuwgVqgga3kW2aog6YP4Q2jhyCTsW7qu11dKANrEwztz/x/G/YCDIvMUdPg
	 f+KxSo3jCjlAbrV9SW4s1xsA=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::1b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 1217140E01B4;
	Thu, 17 Dec 2026 06:27:45 +0000 (UTC)
Date: Wed, 16 Dec 2026 22:27:41 -0800
From: Borislav Petkov <bp@alien8.de>
To: Ian Rogers <irogers@google.com>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
	jremus@linux.ibm.com, rostedt@goodmis.org, jpoimboe@kernel.org,
	peterz@infradead.org, mingo@redhat.com, tglx@kernel.org,
	dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com,
	catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com,
	linux-arm-kernel@lists.infradead.org, pjw@kernel.org,
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr,
	linux-riscv@lists.infradead.org, hca@linux.ibm.com,
	gor@linux.ibm.com, agordeev@linux.ibm.com,
	borntraeger@linux.ibm.com, svens@linux.ibm.com,
	linux-s390@vger.kernel.org, luis.augenstein@tngtech.com,
	maximilian.huber@tngtech.com, gregkh@linuxfoundation.org,
	arnd@arndb.de, linux-arch@vger.kernel.org, shuah@kernel.org,
	linux-kselftest@vger.kernel.org, acme@kernel.org,
	namhyung@kernel.org, linux-perf-users@vger.kernel.org,
	wnliu@google.com, dylanbhatch@google.com
Subject: Re: [RFC PATCH v6 00/15] unwind_user: Minimal DWARF CFI user-space
 unwinding
Message-ID: <20261217062741.GFayOA3aCpz4LdI0Jl@fat_crate.local>
References: <20261217054630.1711222-1-irogers@google.com>
 <20261217055133.GEayN4ZdkTCAC1MWe_@fat_crate.local>
 <CAP-5=fUxp5agPgMuumbrLWMpNMTJ=0ZTpnMgUjajGhr_rXQiBg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAP-5=fUxp5agPgMuumbrLWMpNMTJ=0ZTpnMgUjajGhr_rXQiBg@mail.gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_222832_965364_A7813E1A 
X-CRM114-Status: GOOD (  12.08  )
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 09:59:52PM -0800, Ian Rogers wrote:
> This follows up on today's SFrame meeting and was requested by those
> attending. I'm happy to drop you from future emails.

Yes, please.

> You are quoting guidance on resubmitting the same series or pinging
> reviewers about the same series. This isn't the same series as made
> clear in the cover letter. Indeed, your quote above shows a differing
> number of patches. Anyway, don't let the content of a series of
> changes get in the way of wanting to shout at somebody on LKML. You
> may want to watch the youtube talks from LPC on AI code review where
> the expectation of slower feedback was called out as being
> unreasonable.

Oh, ofc you would come up with some bullsh*t arguments how the community rules
do not apply to you. Well, IDGF what you think - rules are rules and we all
- including you - get to adhere to them.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
