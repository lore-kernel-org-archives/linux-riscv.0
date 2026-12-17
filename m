Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 968B5606A31D
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 17:18:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nljfUv+n;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=tI57Pyrr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ARpKRnl08ybfwilncJBRSpJSLgfr7gPTgrO3u5Z7ff8=; b=nljfUv+n7xoPzpWEGoeoGkszDY
	96/6wxkYlfrnvLuhnFn6NNxyRDWh2tR7TRbrAn3OiB3sK1i9w7uy7RSm/RDSxlXaNzuaqrLe3kqg7
	7sxRGu5c6km0GzQy6lwLAfsFeh4R4np1r7vCrxaH3DJx6GDBod+9GnCgwvCbH+DvANJPNiCiSh00h
	v+dzTo1FF+E+BoaCk5ldMznWz5NjkVlye7U0y/U2+DM/h08Otvydu+tJ/1OJygDsktVfFZTOuy1Cy
	RtzGTnMTB4qLF7V4j1aBYVZjRcdRqn6Vdg8Hbm0zSNrp6umxCUniz5ez6UqxnSJ9I+kLhBBiffjPy
	v0i4w0tg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeF7W-0000000HWzH-0orZ;
	Thu, 17 Dec 2026 17:18:22 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeF7R-0000000HWwt-3rCK;
	Thu, 17 Dec 2026 17:18:20 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 6C2214E41A0E;
	Thu, 17 Dec 2026 17:18:13 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 176E860439;
	Thu, 17 Dec 2026 17:18:13 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 71883103C11C7;
	Thu, 17 Dec 2026 18:17:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797527886; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=neK8ykxN0CLE3iDwU2OPLdqbUPb2ZoIcC4Mee9l4oxc=;
	b=tI57PyrrDeYpkhO+JsvD19plbiIJSjSygiSHwv+Yu/JF6iyZpEzCT8KMPa0H3TyFF4hqto
	fo0ocbHjoBr7TbSsHSEi3JG19vx7IT0EZFYmYGito1eB/wfI/KkvXgLH5osuEJPSTw2tZH
	yO8ia3JjO02gpPZXODcsXZzYed2NTD9k3sJgl7ZnIJ76tSgVfY8R0FdVmsfWNYfV+w4nb4
	h2l5RMwMzuh8Rp0EcyKdq13Lchy1YAiJEH5FLp/sDN0G2CMWB7Kgl9dURgPYLO5fn3/TBE
	wpzyJUJtRBcM7cNajco5q4uM0x4fQDqOV4FvpaLtHgnCpnVsN+ngD0Kbf0f2oQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liang Yang <liang.yang@amlogic.com>,  Feng Chen <feng.chen@amlogic.com>,
  Xianwei Zhao <xianwei.zhao@amlogic.com>,  Han Xu <han.xu@nxp.com>,  Conor
 Dooley <conor.dooley@microchip.com>,  Valentina Fernandez
 <valentina.fernandezalanis@microchip.com>,  Daire McNamara
 <daire.mcnamara@microchip.com>,  Haibo Chen <haibo.chen@nxp.com>,  Jyan
 Chou <jyanchou@realtek.com>,  Yu-Chun Lin <eleanor.lin@realtek.com>,
  Maxime Coquelin <mcoquelin.stm32@gmail.com>,  Alexandre Torgue
 <alexandre.torgue@foss.st.com>,  Pratyush Yadav <pratyush@kernel.org>,
  Michael Walle <mwalle@kernel.org>,  Takahiro Kuwano
 <takahiro.kuwano@infineon.com>,  Richard Weinberger <richard@nod.at>,
  Vignesh Raghavendra <vigneshr@ti.com>,  Tudor Ambarus
 <tudor.ambarus@linaro.org>,  Steven Rostedt <rostedt@goodmis.org>,  Masami
 Hiramatsu <mhiramat@kernel.org>,  Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>,  Nicolas Ferre
 <nicolas.ferre@microchip.com>,  Alexandre Belloni
 <alexandre.belloni@bootlin.com>,  Claudiu Beznea
 <claudiu.beznea@tuxon.dev>,  Matthias Brugger <matthias.bgg@gmail.com>,
  AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
  Yogesh Gaur <yogeshgaur.83@gmail.com>,  Chris Packham
 <chris.packham@alliedtelesis.co.nz>,  Jonathan =?utf-8?Q?Neusch=C3=A4fer?=
 <j.neuschaefer@gmx.net>,  Michal Simek <michal.simek@amd.com>,  Thomas
 Petazzoni <thomas.petazzoni@bootlin.com>,  Alvin Zhou
 <alvinzhou@mxic.com.tw>,  Cheng Ming Lin <chengminglin@mxic.com.tw>,
  linux-spi@vger.kernel.org,  linux-kernel@vger.kernel.org,
  linux-amlogic@lists.infradead.org,  imx@lists.linux.dev,
  linux-riscv@lists.infradead.org,
  linux-stm32@st-md-mailman.stormreply.com,
  linux-arm-kernel@lists.infradead.org,  linux-mtd@lists.infradead.org,
  linux-trace-kernel@vger.kernel.org,  linux-mediatek@lists.infradead.org,
  openbmc@lists.ozlabs.org
Subject: Re: [PATCH RFC v2 00/35] spi: spi-mem: Express the dummy phase
 using cycles when relevant
In-Reply-To: <d95e931f-0521-42db-85ac-a4d1fc4018fd@sirena.org.uk> (Mark
	Brown's message of "Fri, 27 Nov 2026 15:03:39 +0000")
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
	<d95e931f-0521-42db-85ac-a4d1fc4018fd@sirena.org.uk>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 17 Dec 2026 18:17:48 +0100
Message-ID: <878q1nddxf.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_091818_093418_50C9F7B1 
X-CRM114-Status: GOOD (  14.41  )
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgTWFyaywKCj4gUGxlYXNlIGRvIG5vdCBzdGFjayBzZXJpZXNlcyBvbiB0b3Agb2Ygb2YgZWFj
aCBvdGhlciBsaWtlIHRoaXMsCj4gZXNwZWNpYWxseSBub3QgZW5vcm1vdXMgb25lcyBsaWtlIHRo
aXMuICBJdCBtYWtlcyBpdCBmYXIgdG9vIGRpZmZpY3VsdAo+IHRvIHRyYWNrIHdoYXQgaXMgZ29p
bmcgb24uCgpUaGVzZSB3ZXJlIG1hcmtlZCBSRkMsIEkgZGlkbid0IHRob3VnaHQgeW91IHdvdWxk
IHRyeSB0byBhcHBseSB0aGVtLCBJCmluc3RlYWQgd2FudGVkIHRvIHNob3cgb2ZmIHdoYXQgd2Fz
IGdvaW5nIG9uIHNpbmNlIGl0IGlzIGEgcHJldHR5CmltcGFjdGluZyBzZXJpZXMuCgpUaGUgc2Vy
aWVzIGlzIG5vdyBpbmRlcGVuZGVudCBhbmQgaGFzIG5vIG1vcmUgZGVwZW5kZW5jaWVzLgoKQmFz
ZWQgb24gdGhlIGZlZWRiYWNrIEkgcmVjZWl2ZWQsIEkgZGVjaWRlZCB0byBnbyBhIGxpdHRsZSBi
aXQgZnVydGhlcgphbmQgSSB3b3VsZCBsaWtlIHRvIGNvbXBsZXRlbHkgZ2V0IHJpZCBvZiB0aGUg
bm90aW9uIG9mICdkdW1teSBieXRlJwp3aGljaCBpcyBhIHJlYWwgcGFpbiBhbmQgaXMgbW9zdGx5
IGluY29ycmVjdCBkdWUgdG8gdGhlIGNvbmNlcHRzIG9mCmJ1c3dpZHRoIGFuZCBEVFIgd2hpY2gg
YXJlIGltcHJlY2lzZSBkdXJpbmcgdGhvc2UgZHVtbXkgY3ljbGVzLiBJbnN0ZWFkCm9mIGRvaW5n
IGEgcGFydGlhbCB0cmFuc2l0aW9uIGxpa2UgaW4gdGhlIHYyIG9mIHRoZSBSRkMsIEkgYW0gbm93
CnByZXBhcmluZyBhIGNvbXBsZXRlIHRyYW5zaXRpb24uIFRoaXMgbWVhbnMsIGVhY2ggYW5kIGV2
ZXJ5IGNvbnRyb2xsZXIKZHJpdmVyIHRoYXQgaW1wbGVtZW50cyBzcGktbWVtIG9wZXJhdGlvbnMg
aXMgaW1wYWN0ZWQuCgpBdCB0aGlzIHN0YWdlIHRoZSBzZXJpZXMgaXMgbGlrZSB0aGlzOgotIDYg
c3BpLW1lbSBjaGFuZ2VzIHRvIGFkYXB0IHRoZSBjb3JlIHRvIHRoZSBjb25jZXB0IG9mIGR1bW15
IGN5Y2xlCi0gNjYgY29udmVydGlvbiBwYXRjaGVzIHRvIHVzZSBkdW1teSBjeWNsZXMgaW4gYWxs
IHJlbGV2YW50IHNwaS1tZW0KICBjb250cm9sbGVyIGRyaXZlcnMKLSAzIHBhdGNoZXMgdG8gY29u
dmVydCBTUEkgTk9SIGFuZCBTUEkgTkFORCB0byBwcm9kdWNpbmcgZHVtbXkgY3ljbGVzCi0gMSBs
YXN0IHBhdGNoIGVudGlyZWx5IGRyb3BwaW5nIHN1cHBvcnQgZm9yIGR1bW15IGJ5dGVzCgpUaGUg
c2VyaWVzIGlzIGJpZywgYnV0IGV4Y2VwdCB0aGUgY29yZSBjaGFuZ2VzIChhYm91dCAxMCBwYXRj
aGVzKSB3aGljaAphcmUgYSBiaXQgdGhpY2tlciwgdGhlIG90aGVycyBhcmUgbm90IHNvIGNvbXBs
ZXguIEkga2luZCBvZiBkaXNsaWtlCnBhcnRpYWwgdHJhbnNpdGlvbnMgdGhhdCBsYXN0IGluZGVm
aW5pdGVseSwgc28gSSBhbSBtb3JlIGluIGZhdm9yIG9mCmtlZXBpbmcgdGhlc2UgcGF0Y2hlcyBn
cm91cGVkLCBidXQgSSBrbm93IHRoZSBmZWVsaW5nIHdoZW4gcmVjZWl2aW5nCidwYXRjaCBib21i
cycgbGlrZSB0aGF0LiBTbyBsZXQgbWUga25vdyBob3cgeW91IHRoaW5rIHRoaXMgc2hvdWxkIGJl
CmhhbmRsZWQuCgpUaGFua3MsCk1pcXXDqGwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBs
aXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlz
dGluZm8vbGludXgtcmlzY3YK
