Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1854B606A331
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 17:25:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xcb6XPot;
	dkim=fail reason="signature verification failed" (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=NkUmbSSk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aKMP3Qqi4DnxWkA0MCWIs19BQIW6kdTrFz+3t+NkPaY=; b=xcb6XPotDB3N89DxmjVF5xHhqX
	cOiVeNxNpcZNHo6AdcLhNWjY6EWR8gAYnRUPpFenZGYWPO4b4XA2W/8yOlhdwdkHrxKtjqAAZXLLy
	Hoc/zIrODbbzzSE54nH01wJfbuzuptfghDXToCrqNKzzo4ba41ou8fsTH9dw7Qo5NxfHKPwykHVA3
	b/VG168F31vITsDYHNxxcT8NwAemfCGBFOaVyiKl3muglKgiodsKx84xFfsneRDpQMy0OXUO3trkA
	VS+ObzbrWsZhgWTt/rcUDVIsSxuPF+K4g0GuUh1qdZvsnxvN/9pwL3xBhn1E8TvkEt4RT9PLyUZAN
	E9YTJsbg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeFDv-0000000HXs3-3qEi;
	Thu, 17 Dec 2026 17:24:59 +0000
Received: from mail.alien8.de ([2a01:4f9:3051:3f93::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeFDr-0000000HXrE-3BGR;
	Thu, 17 Dec 2026 17:24:58 +0000
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id B3B8340E021D;
	Thu, 17 Dec 2026 17:24:49 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id mq1BbO3t10Fi; Thu, 17 Dec 2026 17:24:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797528286; bh=+wrIMcGayhcHLi4UK4nQFQqLBHZ6FfAOPrc2PEmUKj8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=NkUmbSSkaIT7zZwRt51KJj/W9SZKKEfZzd7S/xU+98ho+ztNrTHgC4TQRdpWYs/bf
	 gjUnb8qsBWqDTv1xqgs4/KU5RShAIp6/yHADNkw8oinEAuwHgZHjGkYoU0I0UCIxhW
	 vRTDGWo4TaX3MC5Ejpihz9iLbNVouT/c2zCoLZnGPAnHQvRTwkDJ7f82Ct5yBcvR6E
	 Y2Kr2PqU1tiZIRTvUPGOigKxR6fqZpAlxxCLqvOKfFUO+OydbQ4Hk3s25TUYoIjRjV
	 2MgJsqXW+8tBS2vDhAxPTAP41v6Ei6jHYJkySkTZyPEfEPSqDGdZzM3hsCAAGVbygO
	 DZuqbGZ/LJ4c8ZmpLA4x70BmXviqWoR12SJKf0I3bTg2Wu0I0eOTv218j2Ks86437G
	 sbxXN70A+NhgeFpxvseWHeATczDWfI8pvPRmBQI6ZVE2pxaOQPPb3OaAl1QMvNZl3y
	 QRkX30OfEeqPn8T6XWfSxWY/Rc4atNJC2UQOdUgcggPN1wb7VfGSAK6fCd+Xx0D9XA
	 W7nT9lOvMI+1WxFmA0U2z0XOwkalgC/Ph8RR3gmQ0xyR8xdWxfx9DR/eXLGBY87sBI
	 BCs8U1WC3ogq9wCf7ExSD/Stk6EPy8nFZVdxdHHfvOA1Qi0qXLQIthjg3bgVEQuzir
	 CLQUcVnE9w9ZmrsDk3cjRcpU=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::1b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 1265640E0149;
	Thu, 17 Dec 2026 17:24:06 +0000 (UTC)
Date: Thu, 17 Dec 2026 09:24:03 -0800
From: Borislav Petkov <bp@alien8.de>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Mark Rutland <mark.rutland@arm.com>, Ian Rogers <irogers@google.com>,
	linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
	jremus@linux.ibm.com, jpoimboe@kernel.org, peterz@infradead.org,
	mingo@redhat.com, tglx@kernel.org, dave.hansen@linux.intel.com,
	x86@kernel.org, hpa@zytor.com, catalin.marinas@arm.com,
	will@kernel.org, linux-arm-kernel@lists.infradead.org,
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu,
	alex@ghiti.fr, linux-riscv@lists.infradead.org, hca@linux.ibm.com,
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
Message-ID: <20261217172403.GAayQas_WzDvCvkfjs@fat_crate.local>
References: <20261217054630.1711222-1-irogers@google.com>
 <20261217055133.GEayN4ZdkTCAC1MWe_@fat_crate.local>
 <CAP-5=fUxp5agPgMuumbrLWMpNMTJ=0ZTpnMgUjajGhr_rXQiBg@mail.gmail.com>
 <ayOpryzAxxqZVnWa@J2N7QTR9R3.cambridge.arm.com>
 <20261217085607.24ae69f8@gandalf.local.home>
 <20261217105937.13df4392@gandalf.local.home>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261217105937.13df4392@gandalf.local.home>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_092455_955674_6E81938C 
X-CRM114-Status: GOOD (  15.70  )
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

On Thu, Dec 17, 2026 at 10:59:37AM -0500, Steven Rostedt wrote:
> If you want, just send them to LKML and linux-trace-kernel@vger.kernel.org
> and leave off everyone else to not bother them. That way they will still get
> reviewed by sashiko and I'll have easy access to them via patchwork.

I wonder if we should do something like that more: CC only a mailing list and
people can b4 it from lore at their convenience. I actually do that when
reviewing stuff - I b4 into a separate mbox which doesn't move all the
time due to new crap arriving constantly.
 
> I'm surprised that the x86 mailing list doesn't have a patchwork component.
> Well, I'm not really surprised, as I know the x86 maintainers hate web
> interfaces ;-)

You can sell that new contraption to me next time we meet over beers. :-P
 
> But what is really nice about patchwork, is that it only displays the last
> version, so if someone does send 10 versions in one day, only the last one
> is displayed. Hence, I'm more immune to the multi-sends than others are. :-)

Yes, my little special snowflake. :-) :-) :-)

  [ I'm appending three smiles so that this does not get misunderstood by CoC
    watchdogs. ]

But yeah, I can paste our ML rules a gazillion times to people but it doesn't
really work. No one reads or cares about our documentation. It is time for
me to start enabling mailbox rules and filter out crap... no matter how much
I hate the idea.

Thx.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
