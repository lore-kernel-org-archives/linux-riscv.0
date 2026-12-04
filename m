Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCFAF606A32D
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 10:33:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r2X4+A/n;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I9xVOxy0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FYbYqF7bsQsWlXYC4LVQXAFsVQSXd/aZT+YON18tptw=; b=r2X4+A/ncoWwD/SZjyvFfEVr+O
	e9WYNXgytMUDcImvcKHCQOffkQVh63evtqf1GS1ZmGz57hhbJArU7826ZYtCOcrPxoxwi/ypvg4N/
	NBNKyTSUy6MhBV1b8aeZWew3G26MaRcHnzPRAgBxndWFe6V8GMKTHizhPQyjdUho+RJRe7Nxtz2r7
	KTHHBRcmBAmE3wwf23wlL64OglvcltlwpcLX5Vy+cYDj6TqvhJJUTAfENyw7hXG4BZoS1LnSZkbpw
	G2ouMR7A6YthL7P2BRb7NFvAAGfb7qhbNObC2w0iDNbMBEEaXt+G7N9OsNqZ1AZj73ukcQ9CoGUND
	nA954ZjA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQba-0000000HZjv-0uim;
	Fri, 04 Dec 2026 10:33:30 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQbY-0000000HZjG-2GBt;
	Fri, 04 Dec 2026 10:33:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 948B062D11;
	Fri,  4 Dec 2026 10:33:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DA8E1F000C2;
	Fri,  4 Dec 2026 10:33:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796380407;
	bh=4ITQHqdPRxjb9HJqRcF4INtoLVy9qxakFWUC0jqj7Vk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=I9xVOxy0MOoa8jY8eyYN/A7P8zjyZT6RPkvrW19Fhq38odaLFmjDxObfzpvtZJyga
	 WFXAThKskJGfHRQPc7o+Rny2uC0TMYvAPMm2AtXsWtEwiArSsNM4dXP8UKLKuryENA
	 8j4Zip0Ce6vgkH5SeoeeYsa2Z/4p8VrBmKyS/P104DOanQyjXfVDrrGebLMIyNesJC
	 m6cWnj9x9vhQKwVxbRQsyE3EKvsfl+apMdjbeYPT68pVZd0ZB43q6PhwNtFLovOk3p
	 1uj7d6CTP4vnUHRqCIVpXuBZImlNGwRMnkRBMS1MCoKFKFz7CfVrnVLcW8K1R2LvAN
	 VwTt1ajJlq6gg==
Message-ID: <dd16168b-d95f-4cca-bd53-65267210db04@kernel.org>
Date: Fri, 4 Dec 2026 11:33:20 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/3] clocksource: Drop the inclusion of asm/clocksource.h
To: =?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>,
 Thomas Gleixner <tglx@kernel.org>, John Stultz <jstultz@google.com>,
 Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-csky@vger.kernel.org,
 loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org,
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
 sparclinux@vger.kernel.org
References: <20261204-vdso-asm-clocksource-v1-0-6fae836f286b@linutronix.de>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <20261204-vdso-asm-clocksource-v1-0-6fae836f286b@linutronix.de>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CgpMZSAwNC8xMi8yMDI2IMOgIDA4OjI2LCBUaG9tYXMgV2Vpw59zY2h1aCBhIMOpY3JpdMKgOgo+
IE9ubHkgeDg2IHJlcXVpcmVzIGFzbS9jbG9ja3NvdXJjZS5oLiBBcyB0aGUgZ2VuZXJpYyB2RFNP
IGluZnJhc3RydWN0dXJlCj4gaW5jbHVkZXMgdGhpcyBoZWFkZXIgYWxsIG90aGVyIGFyY2hpdGVj
dHVyZXMgYXJlIGZvcmNlIHRvIHByb3ZpZGUgaXQuCj4gQnV0IG9uIHg4NiBhbGwgdXNlcnMgb2Yg
dGhlIGhlYWRlciBhbHJlYWR5IGluY2x1ZGUgaXQgZXhwbGljaXRseSwKPiBtYWtpbmcgdGhlIGlu
Y2x1c2lvbiBmcm9tIGxpbnV4L2Nsb2Nrc291cmNlLmggdW5uZWNlc3NhcnkuCj4gCj4gRHJvcCB0
aGUgaW5jbHVzaW9uIG9mIGFzbS9jbG9ja3NvdXJjZS5oIGZyb20gbGludXgvY2xvY2tzb3VyY2Uu
aC4KPiAKPiBBbHNvIHJlbW92ZSBhbGwgdGhlIG5vdyB1bnVzZWQgYXJjaGl0ZWN0dXJlLXNwZWNp
ZmljIGZpbGVzLgo+IAo+IFNpZ25lZC1vZmYtYnk6IFRob21hcyBXZWnDn3NjaHVoIDx0aG9tYXMu
d2Vpc3NzY2h1aEBsaW51dHJvbml4LmRlPgoKUmV2aWV3ZWQtYnk6IENocmlzdG9waGUgTGVyb3kg
KENTIEdST1VQKSA8Y2hsZXJveUBrZXJuZWwub3JnPgoKPiAtLS0KPiBUaG9tYXMgV2Vpw59zY2h1
aCAoMyk6Cj4gICAgICAgIE1JUFM6IHZkc286IERyb3AgdGhlIGluY2x1ZGUgb2YgYXNtL2Nsb2Nr
c291cmNlLmgKPiAgICAgICAgeDg2L3Zkc286IERyb3AgdGhlIGluY2x1ZGUgb2YgYXNtL3Zkc28v
Y2xvY2tzb3VyY2UuaAo+ICAgICAgICBjbG9ja3NvdXJjZTogRHJvcCB0aGUgaW5jbHVzaW9uIG9m
IGFzbS9jbG9ja3NvdXJjZS5oCj4gCj4gICBhcmNoL2FybS9pbmNsdWRlL2FzbS9jbG9ja3NvdXJj
ZS5oICAgICAgICB8ICA3IC0tLS0tLS0KPiAgIGFyY2gvYXJtNjQvaW5jbHVkZS9hc20vY2xvY2tz
b3VyY2UuaCAgICAgIHwgIDcgLS0tLS0tLQo+ICAgYXJjaC9jc2t5L2luY2x1ZGUvYXNtL2Nsb2Nr
c291cmNlLmggICAgICAgfCAgOCAtLS0tLS0tLQo+ICAgYXJjaC9sb29uZ2FyY2gvaW5jbHVkZS9h
c20vY2xvY2tzb3VyY2UuaCAgfCAxMiAtLS0tLS0tLS0tLS0KPiAgIGFyY2gvbWlwcy9pbmNsdWRl
L2FzbS9jbG9ja3NvdXJjZS5oICAgICAgIHwgMTEgLS0tLS0tLS0tLS0KPiAgIGFyY2gvbWlwcy9p
bmNsdWRlL2FzbS92ZHNvL2dldHRpbWVvZmRheS5oIHwgIDEgLQo+ICAgYXJjaC9wb3dlcnBjL2lu
Y2x1ZGUvYXNtL2Nsb2Nrc291cmNlLmggICAgfCAgNyAtLS0tLS0tCj4gICBhcmNoL3Jpc2N2L2lu
Y2x1ZGUvYXNtL2Nsb2Nrc291cmNlLmggICAgICB8ICA3IC0tLS0tLS0KPiAgIGFyY2gvczM5MC9p
bmNsdWRlL2FzbS9jbG9ja3NvdXJjZS5oICAgICAgIHwgIDcgLS0tLS0tLQo+ICAgYXJjaC9zcGFy
Yy9pbmNsdWRlL2FzbS9jbG9ja3NvdXJjZS5oICAgICAgfCAgOCAtLS0tLS0tLQo+ICAgYXJjaC94
ODYvaW5jbHVkZS9hc20vY2xvY2tzb3VyY2UuaCAgICAgICAgfCAgMiAtLQo+ICAgaW5jbHVkZS9s
aW51eC9jbG9ja3NvdXJjZS5oICAgICAgICAgICAgICAgfCAgNCAtLS0tCj4gICAxMiBmaWxlcyBj
aGFuZ2VkLCA4MSBkZWxldGlvbnMoLSkKPiAtLS0KPiBiYXNlLWNvbW1pdDogMTNjZTY0YjcyMmQx
NWZjNzBiYTU0ZGQ1ZDRiYWZjOTlmMmExYmMxMQo+IGNoYW5nZS1pZDogMjAyNjEyMDMtdmRzby1h
c20tY2xvY2tzb3VyY2UtMDY2ZjljMTJkMjBkCj4gCj4gQmVzdCByZWdhcmRzLAo+IC0tCj4gVGhv
bWFzIFdlacOfc2NodWggPHRob21hcy53ZWlzc3NjaHVoQGxpbnV0cm9uaXguZGU+Cj4gCj4gCgoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlz
Y3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xp
c3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
