Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31605606A68A
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 17:33:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=n4r0h+fX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jfZ3I8ci
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Wh+I5ht+D6FIH+ex9d1zs3u/jzjo4N7Z1/KvLySLgBE=; b=n4r0h+fXELS1RCaeasIVrzb1Wg
	Zyk27AWGCZy3eESRihkhFjQni8m898sVMuMZfpy/T/b9dZQpRXBc7+TGN+HQA/k82NXmTtCciczyi
	uaykzM2Ymj7mecWOoHPZ8lzY11g144eBqeQ6XzywG1dJA4hragN0a8pQKPI3Ec+0VvFgAf1zBCfYr
	EIEaXwuRP2QxYetqFKCdEcuinOiq727JJj7NStZo1I/vVI+sAyqCawm/OGkXRf0oQ5hGF/dWbbYeY
	4KKFLaB5rVlmBi3jLVFSDT6E3D2W8aonglGsrW0lhVzDBUmCrDlvsltQ8XYjxGt+4g2Maf6Ihl75M
	jrXg+hgA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLX2-0000000Cqx0-2HnB;
	Wed, 09 Dec 2026 17:32:44 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLX1-0000000CqwA-1dG5
	for linux-riscv@lists.infradead.org;
	Wed, 09 Dec 2026 17:32:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D281F61C64;
	Wed,  9 Dec 2026 17:32:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CDA21F00A10;
	Wed,  9 Dec 2026 17:32:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796837562;
	bh=GGdYArSoOia2HhoF7xdM7n44tKKDLJfO1vgE0JIow54=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=jfZ3I8cik8bJNDV7+AhQr7QZyUI561+cgZ+a1zs65WZ2goDxBEOSPxbO3M+F0i+Sn
	 oB2m5KhMG3Z6GK8iftXOjv8SyA2v2vaOtLngboYdWpiWcNNLBiK+z16ZP+biQadxXL
	 fTK1tWkrwy1BbyztkFQJi5d6wWL/Cht9NxhvDzMSIHyggi3nZ18BFRC9fBGJe4Ac9Q
	 Y35Lt3y23G6Y34deLpwkJ5pObwhiqmi+LIwXD8rzdhxd2fREIWOGVt/l409F5pb1P2
	 tNO2PUdxYWmk3aNOOjWrZrAYV0HO4r1NmKsvcF5JcpEWv7r7cyqNo1xA3BSnNyH32V
	 Thpd7D/w6GrrA==
From: Manivannan Sadhasivam <mani@kernel.org>
To: Conor Dooley <conor.dooley@microchip.com>, 
 Daire McNamara <daire.mcnamara@microchip.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, Jiawen Liu <1298662399@qq.com>
Cc: Rob Herring <robh@kernel.org>, linux-riscv@lists.infradead.org, 
 linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <tencent_06BA22104833DD66A70640855FE04AFC7A07@qq.com>
References: <tencent_06BA22104833DD66A70640855FE04AFC7A07@qq.com>
Subject: Re: [PATCH] PCI: microchip: handle clock cleanup registration
 failures
Message-Id: <179683755889.687621.12116087758634708741.b4-ty@b4>
Date: Wed, 09 Dec 2026 23:02:38 +0530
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

Ck9uIFN1biwgMjkgTm92IDIwMjYgMTc6NDQ6NTQgKzA0MDAsIEppYXdlbiBMaXUgd3JvdGU6Cj4g
bWNfcGNpZV9pbml0X2NsaygpIGVuYWJsZXMgYSBGSUMgY2xvY2sgYW5kIHJlZ2lzdGVycyBhIGRl
dnJlcyBhY3Rpb24gdG8KPiBkaXNhYmxlIGl0LiBJZiByZWdpc3RlcmluZyB0aGF0IGFjdGlvbiBm
YWlscywgdGhlIHJlc2V0IGhlbHBlciBkaXNhYmxlcwo+IHRoZSBjbG9jayBpbW1lZGlhdGVseSwg
YnV0IHRoZSBpZ25vcmVkIGVycm9yIG1ha2VzIG1jX3BjaWVfaW5pdF9jbGsoKQo+IHJldHVybiBh
IHZhbGlkIGNsb2NrIHBvaW50ZXIuIFByb2JlIGNhbiB0aGVuIGNvbnRpbnVlIHdpdGhvdXQgcmV0
YWluaW5nCj4gdGhlIHJlcXVpcmVkIGNsb2NrIGVuYWJsZS4KPiAKPiBSZXR1cm4gdGhlIHJlZ2lz
dHJhdGlvbiBlcnJvciBiZWZvcmUgcHJvY2VlZGluZyB3aXRoIFBDSSBob3N0IHNldHVwLgo+IAo+
IFsuLi5dCgpBcHBsaWVkLCB0aGFua3MhCgpbMS8xXSBQQ0k6IG1pY3JvY2hpcDogaGFuZGxlIGNs
b2NrIGNsZWFudXAgcmVnaXN0cmF0aW9uIGZhaWx1cmVzCiAgICAgIGNvbW1pdDogYjkyZDZjNzAx
ZGZiODdhNzIzYjY3NGMwNmIzZGE5M2YyYTc3NzA2ZAoKQmVzdCByZWdhcmRzLAotLSAK4K6u4K6j
4K6/4K614K6j4K+N4K6j4K6p4K+NIOCumuCupOCuvuCumuCuv+CuteCuruCvjQoKCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1yaXNjdiBtYWls
aW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5m
cmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
