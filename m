Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9814606A695
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 17:33:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=blQMgD6Y;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QJN6StSo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zPYBBCzvo2eOWIyWv5Yg3A3jINDxWYPQmm3aauxVckY=; b=blQMgD6Y5AvSM+4Tk5nP97uUvR
	mG/iCwf974i7kzww58JXIKvPDFRvfDaFJQXmRUAq1ZUWryl6IdhWQ0lEo5FIZHLeaE5WJKqSFphwI
	ijRE+04Ee1LXUxUzWA5x1CmThfrUmAH+nRJHAA8PonmUYC7rtnK4rRXwLP3KTw/u1e7XLaRXi0Fao
	Fg9axu269Hx0x4widZsfAPQFFwsWIObnApAvQcuoPu1bqxFT0WkoezRo3gHG1CFWqpdvDZiDoYat6
	vXKSUhUSoDTR1lqo2qZVwOjrYzOpIl390zIrKXZo/lN+E47Zhb3JEG5pVGsLyEqlBiaG7eqq2FnH6
	jyHN+SHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLXX-0000000Cr7l-36sM;
	Wed, 09 Dec 2026 17:33:15 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLXV-0000000Cr72-4Bt5
	for linux-riscv@lists.infradead.org;
	Wed, 09 Dec 2026 17:33:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 707B5436D5;
	Wed,  9 Dec 2026 17:33:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24BE51F00936;
	Wed,  9 Dec 2026 17:33:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796837593;
	bh=Hs7QbqBJFgyFhfsRH4Ovxo6GemPEOoJoqhAlALhKUfg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=QJN6StSoD1RVDeuU87QSChbGBQkk+kkg1k7LNdX1begC3sk1gwr/pGtXmOAOIVLSb
	 T/cgwbdXBSDSSO9SxKUmcZ2Ki29j5jBQhShj0TtlGUjBd1K5FuUtTAlPAthud6maPB
	 CcH2562PMCPgGsGQN/lYk/dTLm45ZKwL/Ic9waJpE0pKWwYJ2Qm+rz32OaI9F8AbbT
	 T+lKytoh+RRHbOviyXItVL92cZPFYr6qTX9WSpPWOQ8s5QtRGVC7nZjGMFY/qiER3C
	 bChymdUIHmKt196AtOjNgKEb20YGb2QeKDd1Y5DWoPLLO/Bv4Ugne7L0q586VytwUm
	 hCaAVg12M/2JQ==
From: Manivannan Sadhasivam <mani@kernel.org>
To: =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Jayaraj Devaraj <jayarajdmit@gmail.com>
Cc: Paul Walmsley <pjw@kernel.org>, Greentime Hu <greentime.hu@sifive.com>, 
 Samuel Holland <samuel.holland@sifive.com>, Rob Herring <robh@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, linux-pci@vger.kernel.org, 
 linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261201192218.35189-1-jayarajdmit@gmail.com>
References: <20261201192218.35189-1-jayarajdmit@gmail.com>
Subject: Re: [PATCH v2] PCI: fu740: Check return value of
 clk_prepare_enable()
Message-Id: <179683758866.687770.12522274661955527005.b4-ty@b4>
Date: Wed, 09 Dec 2026 23:03:08 +0530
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

Ck9uIFdlZCwgMDIgRGVjIDIwMjYgMDA6NTI6MTggKzA1MzAsIEpheWFyYWogRGV2YXJhaiB3cm90
ZToKPiBmdTc0MF9wY2llX2hvc3RfaW5pdCgpIGlnbm9yZXMgdGhlIHJldHVybiB2YWx1ZSBvZiB0
aGUgc2Vjb25kCj4gY2xrX3ByZXBhcmVfZW5hYmxlKCkgY2FsbCBvbiBwY2llX2F1eCwgc28gYSBm
YWlsdXJlIHRvIGVuYWJsZSB0aGUKPiBjbG9jayBpcyBzaWxlbnRseSBpZ25vcmVkIGFuZCB0aGUg
Y29udHJvbGxlciBpcyBwcm9ncmFtbWVkIGFueXdheS4KPiAKPiBDaGVjayB0aGUgcmV0dXJuIHZh
bHVlIGFuZCBwcm9wYWdhdGUgdGhlIGVycm9yLgo+IAo+IAo+IFsuLi5dCgpBcHBsaWVkLCB0aGFu
a3MhCgpbMS8xXSBQQ0k6IGZ1NzQwOiBDaGVjayByZXR1cm4gdmFsdWUgb2YgY2xrX3ByZXBhcmVf
ZW5hYmxlKCkKICAgICAgY29tbWl0OiA5YmRhOTNjMjEyZTlkM2JmMGFkNGMxZjNkMDllY2E1ZDI3
OTZiZmNjCgpCZXN0IHJlZ2FyZHMsCi0tIArgrq7grqPgrr/grrXgrqPgr43grqPgrqngr40g4K6a
4K6k4K6+4K6a4K6/4K614K6u4K+NCgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0
cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGlu
Zm8vbGludXgtcmlzY3YK
