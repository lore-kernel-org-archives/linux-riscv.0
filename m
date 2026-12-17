Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1D33606A68D
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 16:00:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZESk+CZj;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=mVv/SrVv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ttBTtKszlmUshI5FnrlJcH36IfYHQI42pNYBU7ySkB8=; b=ZESk+CZjn3OlGiVZ0or/Xigc6X
	xt9MAuqJ5MPZpQG0JMijeF/ESXjJgaNahGKshTx7DYhnaCyD+KQ3VslUWt2A/309/+quohP1maJ1G
	WgzVi/Fl69Q6aRH55Z7lesMdHqRUKmxo7yh0iTG4+tk3RINUSirEvdPhCrXcG84Yoa9SmxaMJ8X6f
	1N+GrYEBMaXaNkHmoL6yrEg3Qv+4VMjAQnMjhu1smZwYq6868oBB43bjWt+nlMXa2svUU7G3LG8M2
	oMfO5qmB+PGUNq4ybxXTzO2lDNB2CDfNoylI0HIlt+ahPFlsKK5EdrOkF4c1BhDyrdzCFXag/BPw5
	dyJQihMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDtd-0000000HGL3-1H7n;
	Thu, 17 Dec 2026 15:59:57 +0000
Received: from smtprelay0010.hostedemail.com ([216.40.44.10] helo=relay.hostedemail.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDta-0000000HGKA-1gMF;
	Thu, 17 Dec 2026 15:59:55 +0000
Received: from omf19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 1CF98C0221;
	Thu, 17 Dec 2026 15:59:48 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf19.hostedemail.com (Postfix) with ESMTPA id D4FF320026;
	Thu, 17 Dec 2026 15:59:38 +0000 (UTC)
Date: Thu, 17 Dec 2026 10:59:37 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Mark Rutland <mark.rutland@arm.com>
Cc: Ian Rogers <irogers@google.com>, Borislav Petkov <bp@alien8.de>,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 jremus@linux.ibm.com, jpoimboe@kernel.org, peterz@infradead.org,
 mingo@redhat.com, tglx@kernel.org, dave.hansen@linux.intel.com,
 x86@kernel.org, hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org,
 linux-arm-kernel@lists.infradead.org, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, linux-riscv@lists.infradead.org,
 hca@linux.ibm.com, gor@linux.ibm.com, agordeev@linux.ibm.com,
 borntraeger@linux.ibm.com, svens@linux.ibm.com, linux-s390@vger.kernel.org,
 luis.augenstein@tngtech.com, maximilian.huber@tngtech.com,
 gregkh@linuxfoundation.org, arnd@arndb.de, linux-arch@vger.kernel.org,
 shuah@kernel.org, linux-kselftest@vger.kernel.org, acme@kernel.org,
 namhyung@kernel.org, linux-perf-users@vger.kernel.org, wnliu@google.com,
 dylanbhatch@google.com
Subject: Re: [RFC PATCH v6 00/15] unwind_user: Minimal DWARF CFI user-space
 unwinding
Message-ID: <20261217105937.13df4392@gandalf.local.home>
In-Reply-To: <20261217085607.24ae69f8@gandalf.local.home>
References: <20261217054630.1711222-1-irogers@google.com>
	<20261217055133.GEayN4ZdkTCAC1MWe_@fat_crate.local>
	<CAP-5=fUxp5agPgMuumbrLWMpNMTJ=0ZTpnMgUjajGhr_rXQiBg@mail.gmail.com>
	<ayOpryzAxxqZVnWa@J2N7QTR9R3.cambridge.arm.com>
	<20261217085607.24ae69f8@gandalf.local.home>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspamd-Server: rspamout06
X-Rspamd-Queue-Id: D4FF320026
X-Stat-Signature: mkjktukwb5rejhcpbsi8exj43gzywwa1
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_2 autolearn=no autolearn_force=no version=4.0.1
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+knqOprGFj+vQYnU75okT0oPvum9h6uQ4=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=T06SnPUU9PmRQLF6vXDRDKK0BwJ6CZ7DwB8ahaJY3os=; b=mVv/SrVvJ1e+fxQb9EDqGtpbbqNkz4zfkKCg/adCJtTRZ+jJgxgM3e9IIBDS5PSJHOo3qIUdEKBFjy8YmqVnx9lR5ApspfVScoOKReGfWfxB6F5xx8RrkCtXzewAnXaSP/Z8WoOA33U1GLenppxaMpwEdzNCdvtzmfwqD/72fYA=
X-HE-Tag: 1797523178-454504
X-HE-Meta: U2FsdGVkX1+h0UFZvMiL1h9Q5ptJZ5X17nUiiQ0PsSgfFaxWJHBwsjTyHKBlvQd1jcnXWKb6Hlgocy9nxfWRCjE4hOifm3sOEn+4JinzuNNFaTaA31YnaLz4jwnpCfOT7wI9AyNtiJXvGSd28HD53GXq6qoMmj+ASb2BTKKE69z8gzNjgfGNqfm/tpYT+B49WmQM5lWKsVa1LCU/K3X/FuFmeNbvlNB/Hkk5MiLNDCkAl7ujTDvw+f7iY0O0gDr3NZ7enO9igp3RtA6cNCwj92KpFZENF6E0t+AE173IINXPpxwMgE1FK6MNlKsLR9dPO3uX8gVEYGaY6gCa2URFZ7ED+T1CxcZn1xed9//jLK7HTgMeVzFBktSQvy4Fb3gTMHhzGgSCws2TqTt6ZGruCymfbaXh5s3gmWeNDz77CKlbbVt8XhfV8w==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_075954_667165_2CFF5BC5 
X-CRM114-Status: GOOD (  11.09  )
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

On Thu, 17 Dec 2026 08:56:07 -0500
Steven Rostedt <rostedt@goodmis.org> wrote:

> Ian,
> 
> If you do have changes before Christmas, I'd like you to send another
> revision. But perhaps trim the Cc list.

If you want, just send them to LKML and linux-trace-kernel@vger.kernel.org
and leave off everyone else to not bother them. That way they will still get
reviewed by sashiko and I'll have easy access to them via patchwork.

I'm surprised that the x86 mailing list doesn't have a patchwork component.
Well, I'm not really surprised, as I know the x86 maintainers hate web
interfaces ;-)

But what is really nice about patchwork, is that it only displays the last
version, so if someone does send 10 versions in one day, only the last one
is displayed. Hence, I'm more immune to the multi-sends than others are. :-)

-- Steve

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
