Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C6B7606A330
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 15:21:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PjuKx9xN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J9j4Xe7V
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ChLSan9FTKcXzUvgMO/NoIxUThc/48eQ45S0afHD6Kg=; b=PjuKx9xNtvTkATdi1QfpYOw/0D
	fK/An4/Kqx1PUjY8cWQsrDiwJjpkn8iy+SlkcFkj5HZ0/iSuVT5JSD5sLmOp+BZjtsvC1RLvx2l/h
	cxfvYDlktdbsjisY2BO46t+Rffqi13HfQyKd7NSKwjfGUgAAmY8k73HVaN6Gmbbl0n67k4Iyhd/AD
	eR4+FW8jtz0mJ+G2VPpAwYh76bf0Z3VG0lQotvqRNowff0ZMy0yFQhTGl+Uui8zF2MCcvkZ7L5Spe
	6SODeEpqqoDfsWUuzsza6nVWm0hDROuKWOEWw/cTXJK2/gdR8fMuzIBrfzFyXXf9UMhr0tQXgn+G1
	wpJ6JUOg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJTa-0000000CPsl-2sr9;
	Wed, 09 Dec 2026 15:21:02 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJTZ-0000000CPsV-0jdR
	for linux-riscv@lists.infradead.org;
	Wed, 09 Dec 2026 15:21:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9BC7962528;
	Wed,  9 Dec 2026 15:21:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82C5A1F0092B;
	Wed,  9 Dec 2026 15:20:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796829660;
	bh=kvDAXYepi/5gpAvno5U7vR7mNjHBH+17dO2CSL0yaBg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=J9j4Xe7VRO8TphnQ5H9qEKDYriEr8gDqqAmmuxQQsUYkNGaB8JGHGwwLt9von+2Ks
	 +g3dBcqgfHZ1XkS1kqQx1vFYCwaOzprmtCsXBBFtuJpFOwUM0qz9IpAr7/omT3phhe
	 09bj/LADt1lpO8OpGO5aRjHdZ07wvO0TV0RdHZxhC96HATeDELcvNPI9hrAVulFeen
	 8dpu2JRwD0J9NzTl0l78JiJPZiFuChJ5CkX/ideZT9NHlgbwyGzinDlj8d0J2SHzX9
	 QxLx5/OcWmrEipxYKxktjLrFLUe1s7chfJnyu9H263mrY4LDxJwBkUPyhyeqgxvuFZ
	 bc9Eb4u8bNKdg==
From: Manivannan Sadhasivam <mani@kernel.org>
To: Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 =?utf-8?q?Fr=C3=A9d=C3=A9ric_Mah=C3=A9?= <frederic.mahe@cirad.fr>
Cc: Rob Herring <robh@kernel.org>, Yixun Lan <dlan@kernel.org>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Alex Elder <elder@riscstar.com>, 
 Encrow Thorne <encrow.thorne@linux.spacemit.com>, 
 Aurelien Jarno <aurelien@aurel32.net>, linux-pci@vger.kernel.org, 
 spacemit@lists.linux.dev, linux-riscv@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261117085508.83388-1-frederic.mahe@cirad.fr>
References: <20261117085508.83388-1-frederic.mahe@cirad.fr>
Subject: Re: [PATCH] PCI: spacemit-k1: Request the Gen2 speed change once
 the link is up
Message-Id: <179682965511.650919.2769677782493330972.b4-ty@b4>
Date: Wed, 09 Dec 2026 20:50:55 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-7.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ck9uIFR1ZSwgMTcgTm92IDIwMjYgMDk6NTU6MDYgKzAxMDAsIEZyw6lkw6lyaWMgTWFow6kgd3Jv
dGU6Cj4gT24gYSBCYW5hbmEgUGkgQlBJLUYzLCBhbiBOVk1lIFNTRCBpbiB0aGUgTS4yIHNsb3Qg
KHBjaWUxKSBhbHdheXMgY29tZXMKPiB1cCBhdCAyLjUgR1QvcywgYWx0aG91Z2ggdGhlIHJvb3Qg
cG9ydCBhbmQgdGhlIGRyaXZlIGJvdGggc3VwcG9ydAo+IDUgR1Qvcy4gVGhlIERpcmVjdGVkIFNw
ZWVkIENoYW5nZSB0aGF0IGR3X3BjaWVfc2V0dXBfcmMoKSByZXF1ZXN0cwo+IGJlZm9yZSB0aGUg
TFRTU00gaXMgZW5hYmxlZCBoYXMgbm8gZWZmZWN0IG9uIEsxLiBTZXR0aW5nIFJldHJhaW4gTGlu
awo+IGluIHRoZSByb290IHBvcnQncyBMaW5rIENvbnRyb2wgZnJvbSB1c2Vyc3BhY2UgYnJpbmdz
IHRoZSBsaW5rIHRvCj4gNSBHVC9zLCBzbyB0aGUgbGluayBpdHNlbGYgaXMgZmluZS4KPiAKPiBb
Li4uXQoKQXBwbGllZCwgdGhhbmtzIQoKWzEvMV0gUENJOiBzcGFjZW1pdC1rMTogUmVxdWVzdCB0
aGUgR2VuMiBzcGVlZCBjaGFuZ2Ugb25jZSB0aGUgbGluayBpcyB1cAogICAgICAobm8gY29tbWl0
IGluZm8pCgpCZXN0IHJlZ2FyZHMsCi0tIArgrq7grqPgrr/grrXgrqPgr43grqPgrqngr40g4K6a
4K6k4K6+4K6a4K6/4K614K6u4K+NCgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0
cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGlu
Zm8vbGludXgtcmlzY3YK
