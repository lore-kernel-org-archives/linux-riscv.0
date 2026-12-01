Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90A22606A31A
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 15:22:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=clYzAfnT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=GE96qB3g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Date:Cc:To:From:Subject:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Rr3+S5IFjFerYsdpUEnv9AU+LeOtaSD2NU0THvxoKEU=; b=clYzAfnTLSsK0d7OB9+XdgtKQt
	Sacs7IMUKhaKlmPvkWaB8OCceyErEeO7MI6AT+DF/QgfRsD1Gse+2ZW2yy779xrWZuDJ5pJbcXu4s
	70nF9bDdrjZWNoD40H1nS3q7Lm+WYgJ4LI8J2YMhC8zYn2TVc84yAuBkvl0vo/mTfKhxtEzEY9bET
	qJVK0IdFpzKtK9WjTee02jTwZjNf8ZLElt1uJK+oQr6+vxHXcqe0Uu+Bf9bS3HFVovkU0dk3bm1n0
	rWtNisetzosn3rx245uy5Nglf4OJAv5xLr475r1N5l5R4xx6Yg+1iXhpRTJFQcgVeNbMlQwDY+9+6
	ZSZOK7ig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPgK-00000008WR9-0FSF;
	Tue, 01 Dec 2026 15:22:12 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPgH-00000008WPu-2SM1;
	Tue, 01 Dec 2026 15:22:10 +0000
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 2B8FD200033;
	Tue, 01 Dec 2026 16:22:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796138523;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Ukj3uQ4YYgZpkBsrHCV1Y1x61Rr1Ay5Gc6347MucVME=;
	b=GE96qB3gmRDkHdIBaYe3W+Ovq/9jYebGR0SEEt79XM1IZlTK2TN+BibRw0bsSFW6mv1mok
	W7pcfNHAIsrOBE+QEwMKXzV2dwyLS+r5LAKjpHF/UwFNK+z9gQBsP9vhttzmfpM0IgiBki
	O8PYBB/ISsy/qVQLMmPYFg25nIQzWEOeMO41c6tzOC7pv/hq2ihMtKWSbXoZyePLLgCGFZ
	7Nw+64eyvOs2su8Wz+7RTkYsc7kv+H/coXl9YsTiFn1pRjhLK7fpQCJIWimasBVoIz37Y9
	ru9WuWSKWRAvC/cEZahApAqFFdxnZvQ0qK8U/38Zx1bxzIX3zB2yWL4k7ZMDnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796138523;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Ukj3uQ4YYgZpkBsrHCV1Y1x61Rr1Ay5Gc6347MucVME=;
	b=Nm3bY9jsIuzJrbuCF/1PEoFL/JHrHbfhXtulWTilo7hyZnF4p16H4QkoykFhPM7Tx8mqMx
	wr6AsSqdj4L5PyU8uTtmq76cqJCQ+2W5aiTENyTM5aKbpKayRrnXC38CsnsndrfbEgqCZn
	ENmxBDpovOBC32D48PHXuHDDecpHBHkTmuPMtAE7ng7gPcBCeVNRqH1g81O+tLkZJTuNEf
	iPkRaI1hwlU69svHlxbm0XZ60/QwgqeNvu/oFjL5tfpPaVfBBf2KlQGSK4dUDGmz6IVCbk
	KwIGRyI3+wd8lxGW9mtp+cu0CKXm7h4pqes60HzRRhZRud2pi/wMI/8tMlYXGA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796138523; a=rsa-sha256;
	cv=none;
	b=JQDD9PhEFs18fSPk4YxqjVi1oXB2XDjkwM1Lquu+lS6BWG75e3QBGRo7PLHPndqHzS7cvt
	Nqz0PQhi22aiZGdwe5aacWcY4VI9K/XhKJ8f21tYwMb8U+NKNAccCMV1sTC95ntnWjHHDb
	wi1m8R6zrl0ScaVvxRZAEFr5IivIXRko4EahvJ+cF+/NTJhF9iH2pXV+OG1bKumgoRfnVo
	+/STcM3XtMNb/lXbylEUyF/eq4P0p1fQN5NezlGYYj/55BzuB5n/uou4NzcVv3zU5Ftqbp
	EtDyv5pfwYjLk3bmbUtwJv8HXP0n7KcTSzvapXq2+qVP+maJklsfaqDpyh6cFA==
Message-ID: <1edc1d929eef012db0ef006b693a027fcf3883fc.camel@pengutronix.de>
Subject: Re: [PATCH v2] reset: Remove ARCH_HAS_RESET_CONTROLLER Kconfig
 symbol
From: Philipp Zabel <p.zabel@pengutronix.de>
To: Andrew Davis <afd@ti.com>, Russell King <linux@armlinux.org.uk>, Catalin
 Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, Mark
 Rutland	 <mark.rutland@arm.com>, Thomas Bogendoerfer
 <tsbogend@alpha.franken.de>,  Paul Walmsley	 <pjw@kernel.org>, Palmer
 Dabbelt <palmer@dabbelt.com>, Albert Ou	 <aou@eecs.berkeley.edu>, Alexandre
 Ghiti <alex@ghiti.fr>, Arnd Bergmann	 <arnd@arndb.de>
Cc: linux-arm-kernel@lists.infradead.org, linux-mips@vger.kernel.org, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org
Date: Tue, 01 Dec 2026 16:22:03 +0100
In-Reply-To: <20261120174751.49247-1-afd@ti.com>
References: <20261120174751.49247-1-afd@ti.com>
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_072209_777764_B6E31E93 
X-CRM114-Status: GOOD (  14.52  )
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fr, 2026-11-20 at 11:47 -0600, Andrew Davis wrote:
> Many ARCH_HAS_* symbols change some behavior based on what an ARCH
> supports, but ARCH_HAS_RESET_CONTROLLER is used only to set a default
> for RESET_CONTROLLER. Those ARCH symbols that select this can skip the
> middleman and directly select RESET_CONTROLLER, and many already do.
> 
> Replace all selection of this symbol with a direct selection of
> RESET_CONTROLLER when it is not already in the selection list.

This part is what makes the "minimal builds without reset support"
(mentioned further below) impossible on those ARCHes. I'm not sure if
that is an issue for anyone or not.

> When
> RESET_CONTROLLER is also already selected we can simply remove the
> ARCH_HAS_RESET_CONTROLLER without changing existing behavior.

Ack.

> Some ARCHs "select" this symbol when they actually "depend on" the
> RESET_CONTROLLER framework to build, in those cases the indirect select
> could lead to broken randconfig builds.

How so?

RESET_CONTROLLER is boolean and has no dependencies, so selecting it
instead of depending on it should not make any difference.

> In cases when it is not needed
> for building the ARCH code, these selections can be removed to allow for
> minimal builds without reset support.

"... again."


regards
Philipp

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
