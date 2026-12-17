Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BB4D606A333
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 05:52:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=omqJhw4W;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=miAisoYj;
	dkim=fail reason="signature verification failed" (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=hau9Covi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=u4iZR1yGFamW12fzmlrzD+sa9TOGLAaw0FYUwWBjQHM=; b=omqJhw4WsyXYbhneRRw3gkjErP
	48GjSCTp3eK5m6wo3DLfqSDZ2Z3M92IR7i6eLEp6610hv7srn5i4EWLgUeeCzvmuuJGzm8tzLMjxg
	fH6dAIU7hZK5jN5ADw/c2k+PJ/EQc7HkzlsnnRI1uSsZZ3VFZKCr9syBCKB4oJ7jipO6I4+px3pnM
	EJqumRg+87Sh3/nahc2PCZzmVyCt2iWb7/jD/2YCfbE5ORPpBDnCa4v4vH7AHQb9VnMw9ZLczKcOw
	f4+glu/UDyotVkRYphEFe8ubiW8Kc6Xbn1BTl9xKnGt/zY8ySSGO4Y+XH184g/VfTByCSlEwNWftm
	4OjcaYRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe4Pj-0000000Foy6-18LY;
	Thu, 17 Dec 2026 05:52:27 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe4Ph-0000000Foxt-2YlV;
	Thu, 17 Dec 2026 05:52:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=cdx4rdOzTkPEv+mWblpTgo+i1cqde0EmoJc2SZ6iNUo=; b=miAisoYjGIOflUhqa1A9QTe+p2
	RcE3YfO4aPauYobnDCEJ1auAmm0F9d7okzOz27BgQsK0/IUEH0iTCONDKwlEo/Eer765Njk7h+/5K
	7BNcp3K3nYH9M9db1za5cmIRg0GnRF1URIpTj4NBmOH+zotT4ubNIXUKTrdJclERaVoFEDVDonwbe
	CmIwvRSYAYDH3CSZwgm3O5iRdTV0uegTAnZ/rTGBCM1B+9KQMUrzzTYsiuk9Mj+SBhdtqtBlH7zKh
	EVWWXaMA3Fqu6VH4QviDswHCeDWMjV7H1AHBuQoWpIzcDSGt3+yas4wzzNXedC0lSOKqo9G1nnOdx
	NH6UhPSQ==;
Received: from mail.alien8.de ([65.109.113.108])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe4Pe-00000007Ir1-0vxl;
	Thu, 17 Dec 2026 05:52:24 +0000
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id B565D40E00C2;
	Thu, 17 Dec 2026 05:52:19 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id kg5eABapL_Mp; Thu, 17 Dec 2026 05:52:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797486736; bh=cdx4rdOzTkPEv+mWblpTgo+i1cqde0EmoJc2SZ6iNUo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=hau9CoviBpCxaJ3XWGDptfKR9UeDj0zjUSuK4/NlIGTlsEy5ZYtvUH7nsv0WBBRBw
	 T0uCVQ1bqjxJD+bjWOYIBBCNOluRwn4cR71HlrnlrmtFFc7Vu56MpKGVH+stnA/OHb
	 M2/2vza5EA2/4SN1X5dBdejJHmc7Xs5tSvSLBtNygPm7nxt3tyGlN2Ij9S+XKyacVa
	 vNMWRi1Tm10ZTwf2QGqAfTFZi5xNepZBEfT8L1Qqcn4zkdVJlqXQaRLiSQK22XZT6A
	 WQ0LBSeDVAW8kjLU5P4FixP7rdowJzK7dsUwTzMaHa42zLzN8juDMo6S8pTlMHY5Mv
	 NTXTy3WV1fZ6uf7g8vhA9otPz9jzxV2CIPp7lkq2Hs12EBCK/zr/jqhUWeFFoXcJld
	 m/QvcYgU86bfKg9/GDDxrySPxIo442Qohy/tqLtIsqzSHHa16abzJGMjAktssTAloz
	 sOhgr8V7iZMPzxxRXx8G3DEUe9YtN9rqVYa9wMhJJvQLzA3nozGpzhy0KnwS7xWtuS
	 dvPGOJ9uSkmnLjsP0gdawjtiKAZZ2pA/BhTUYm7+FuiMmXJqJVOJAO0HsI2+IvFrZ4
	 VaiYij8949yiR3PoWpSt9bhMoPOtGEO1Fdolv/AP4q7qwP5A7uLoRFGNYdjHKtjir/
	 vp1X4jzm/hxnR8LgiTkYRt9g=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::1b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 7D37F40E01B4;
	Thu, 17 Dec 2026 05:51:36 +0000 (UTC)
Date: Wed, 16 Dec 2026 21:51:33 -0800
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
Message-ID: <20261217055133.GEayN4ZdkTCAC1MWe_@fat_crate.local>
References: <20261217054630.1711222-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261217054630.1711222-1-irogers@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_055222_416461_7AC4D7A5 
X-CRM114-Status: UNSURE (   7.63  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.2 (/)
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

On Wed, Dec 16, 2026 at 09:46:15PM -0800, Ian Rogers wrote:
> Overview
> ========

C Dec 14 Ian Rogers [RFC PATCH v4 00/15] unwind_user: Minimal DWARF CFI user-space unwinding
C Dec 15 Ian Rogers [RFC PATCH v5 00/16] unwind_user: Minimal DWARF CFI user-space unwinding
C Dec 16 Ian Rogers [RFC PATCH v6 00/15] unwind_user: Minimal DWARF CFI user-space unwinding

Stop spamming!

You're sending a new version every day!

From: Documentation/process/submitting-patches.rst

Don't get discouraged - or impatient
------------------------------------

After you have submitted your change, be patient and wait.  Reviewers are
busy people and may not get to your patch right away.

Once upon a time, patches used to disappear into the void without comment,
but the development process works more smoothly than that now.  You should
receive comments within a week or so; if that does not happen, make sure
that you have sent your patches to the right place.  Wait for a minimum of
						     ^^^^^^^^^^^^^^^^^^^^^

one week before resubmitting or pinging reviewers - possibly longer during
^^^^^^^^

busy times like merge windows.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
