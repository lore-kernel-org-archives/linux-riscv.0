Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 358A2606A325
	for <linux-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 00:26:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0sdPpr7R;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EzWg0cq5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Nl/UAspFMyx+NZHswPlDMdtx7j60LOwTCZ2Qg7vpNZ4=; b=0sdPpr7RKz40aVvyxuklOsGJEm
	XDPII7yQtMYLJMmnstgVzgPV0voU74JOiIMYPP9OcmN8oItzIgRl2Kpi88zttYSWchfWDt0gMZpei
	J8WteQJLMavtS29MIZj4N2+sjU4lluYJQrNlszDMWInv3QaBm0FTZnNFSJ8ZJCShMmK4VubwYIL+e
	sGJyZDvjyGy/Ct5zBllEkFO3OQXFMdV+P8EdU93rau0gfrlkWjciwgvmC50Fu1oEio8TBdgNgQokP
	ZX1kZeX6n0jok+p0jOyJneizGJuG2Wqqxf/luiSodyLNXALpxz2XkBjgsia28KQ52BNqkIo9kENnI
	nyXawqJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXpDP-00000002fl4-0K9L;
	Mon, 30 Nov 2026 00:25:55 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXpDN-00000002fkj-0dhs
	for linux-riscv@lists.infradead.org;
	Mon, 30 Nov 2026 00:25:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E545741018
	for <linux-riscv@lists.infradead.org>; Mon, 30 Nov 2026 00:25:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B2261F00929
	for <linux-riscv@lists.infradead.org>; Mon, 30 Nov 2026 00:25:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795998352;
	bh=JEXrh9i9wspnESxWO7FBtapSviXWA3K0n1kTgB7m7uI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=EzWg0cq5sp/P3kMxWfFFZ4iI+lus3CS3b45qYVwPYcd9jEWxG8K6sAQF6gb/Qe5Ra
	 v+2wOG7xBKouBkfsMISMeYwnHrecqG3amwBo3qBMUde4XBnPcmptxrph+jl97Tk8S8
	 J5JUuXbj+ZKJetah9hiC2P7A6iTBkmXZFFUe4BugN4Z6IZPKT+ePSAml0ew6ECHmIt
	 FS91w1B8Ey0B/nGWUUJFKagxrPE7o6dRBbydl5uyKcVZaywiA+RTp0YTxQrdYcxfXF
	 G7H02H2+ifBOxTYrS0JFTtL4cRzzLE2Z7njfOIk7ilagd3wqcmamGqadYWpki/u5to
	 r2sbtTMectiEA==
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c3369bdbd4so1425293e87.3
        for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 16:25:52 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG+z2cHE1CDKaS9XpYUbxSo6NT7zarxP7RPnDO5pPSSdzCJs4ZhBQpl2lZd+LD5it6sn7M/P/Y0yLA1bg==@lists.infradead.org
X-Gm-Message-State: APuU4Z8jPAExGZm4mmq2VPepnhDS/TQ+StRHx77rCD+crlFlCZe1pvuJ
	hXgbszqrwBN6Mnr5vSYS0n4xbIQQYp8XgCYGAOH1intE6TqP88lL8bwLJuvuRrCckMWXw5aqnJ6
	Xu/S1ewfJqNrgjjy8Ax5giP2uQxutvfE=
X-Received: by 2002:ac2:4f0e:0:b0:5c3:282d:4ee9 with SMTP id
 2adb3069b0e04-5c3282d4f55mr5429579e87.48.1795998349836; Sun, 29 Nov 2026
 16:25:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261114-irqchip-cleanup-api-v1-1-4a9d598b0bdb@nxp.com>
In-Reply-To: <20261114-irqchip-cleanup-api-v1-1-4a9d598b0bdb@nxp.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 01:25:36 +0100
X-Gmail-Original-Message-ID: <CAD++jLmT-D8gbeJM+w+s6=MYuYnHN1pF7t0Osbwn4nxM_Y1CBQ@mail.gmail.com>
X-Gm-Features: Aa3M54ozV4kMo1J7VtYrlzDggA1CUr1VdoqjrnoVzCJUDm0WakBPQGzWS0HfFNw
Message-ID: <CAD++jLmT-D8gbeJM+w+s6=MYuYnHN1pF7t0Osbwn4nxM_Y1CBQ@mail.gmail.com>
Subject: Re: [PATCH] irqchip: Convert chained handlers to guard_chained_irq()
To: Peng Fan <peng.fan@linux.dev>
Cc: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Krzysztof Kozlowski <krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Andrew Lunn <andrew@lunn.ch>, 
	Gregory Clement <gregory.clement@bootlin.com>, 
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, Ryan Chen <ryan_chen@aspeedtech.com>, 
	Benjamin Herrenschmidt <benh@kernel.crashing.org>, Joel Stanley <joel@jms.id.au>, 
	Andrew Jeffery <andrew@codeconstruct.com.au>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	Tan Siewert <tan.siewert@9elements.com>, Eddie James <eajames@linux.ibm.com>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Ray Jui <rjui@broadcom.com>, 
	Scott Branden <sbranden@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Caleb James DeLisle <cjd@cjdns.fr>, 
	Marc Zyngier <maz@kernel.org>, Miodrag Dinic <miodrag.dinic@mips.com>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Herve Codina <herve.codina@bootlin.com>, 
	Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>, 
	Jiaxun Yang <jiaxun.yang@flygoat.com>, Vladimir Zapolskiy <vz@mleia.com>, 
	Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>, Anup Patel <anup@brainfault.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Samuel Holland <samuel.holland@sifive.com>, 
	Qin Jian <qinjian@cqplus1.com>, Changhuang Liang <changhuang.liang@starfivetech.com>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, Nishanth Menon <nm@ti.com>, 
	Tero Kristo <kristo@kernel.org>, Santosh Shilimkar <ssantosh@kernel.org>, 
	Michal Simek <michal.simek@amd.com>, Anirudha Sarangi <anirudha.sarangi@amd.com>, 
	Tushar Nimkar <tushar.nimkar@amd.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
	linux-i2c@vger.kernel.org, openbmc@lists.ozlabs.org, 
	linux-aspeed@lists.ozlabs.org, linux-rpi-kernel@lists.infradead.org, 
	linux-mips@vger.kernel.org, imx@lists.linux.dev, loongarch@lists.linux.dev, 
	linux-riscv@lists.infradead.org, linux-stm32@st-md-mailman.stormreply.com, 
	linux-sunxi@lists.linux.dev, git@amd.com, linux-arm-msm@vger.kernel.org, 
	Peng Fan <peng.fan@nxp.com>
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gU2F0LCBOb3YgMTQsIDIwMjYgYXQgNDowNuKAr1BNIFBlbmcgRmFuIDxwZW5nLmZhbkBsaW51
eC5kZXY+IHdyb3RlOgoKPiBGcm9tOiBQZW5nIEZhbiA8cGVuZy5mYW5AbnhwLmNvbT4KPgo+IFVz
ZSB0aGUgc2NvcGUtYmFzZWQgZ3VhcmRfY2hhaW5lZF9pcnEoKSBoZWxwZXIgaW4gYWxsIGNoYWlu
ZWQgaGFuZGxlcnMKPiB1bmRlciBkcml2ZXJzL2lycWNoaXAvIHNvIHRoYXQgY2hhaW5lZF9pcnFf
ZXhpdCgpIGlzIGFsd2F5cyBpbnZva2VkIHdoZW4KPiB0aGUgaGFuZGxlciByZXR1cm5zLiBIYW5k
bGVycyB0aGF0IGR1cGxpY2F0ZWQgdGhlIGV4aXQgY2FsbCBvbiBhbiBlcnJvcgo+IHBhdGggb3Ig
anVtcGVkIHRvIGEgY29tbW9uIGV4aXQgbGFiZWwgc2ltcGx5IHJldHVybiBub3cgYW5kIHJlbHkg
b24gdGhlCj4gZ3VhcmQuCj4KPiBObyBmdW5jdGlvbmFsIGNoYW5nZXMuCj4KPiBTaWduZWQtb2Zm
LWJ5OiBQZW5nIEZhbiA8cGVuZy5mYW5AbnhwLmNvbT4KCk5pY2UuClJldmlld2VkLWJ5OiBMaW51
cyBXYWxsZWlqIDxsaW51c3dAa2VybmVsLm9yZz4KCllvdXJzLApMaW51cyBXYWxsZWlqCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1yaXNjdiBt
YWlsaW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMu
aW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
