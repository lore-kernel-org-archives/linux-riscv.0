Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D832606A31A
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 03:28:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=41oDH1Cd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=picoheart.com header.i=@picoheart.com header.a=rsa-sha256 header.s=feishu2604151535 header.b=llbtUpKg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Subject:Cc:To:References:
	Mime-Version:Message-Id:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9jT3Fz2ATWEUSpFYkOaaBq8UWyb2k92VzFtUoPMw2EI=; b=41oDH1CdYhlYmoG4HqA1uzp/OG
	//2X0WZ7nYPMrzMpUj04Yt5pHZbFc7j0tageS4lXK1itUhY6LtPfY/GhhgaEDJ6CnYNhaIbpeCaWA
	37MULNtQkn+PEtxEUdlhxfM1Mw8z4g99b5B7WecwHE3K0qz7c29rPxjCT/5oeTL+Dj6Xi+9fW10oS
	6bMHWmHxTjYViRCoROWEZja8Dg/70XpE5UKPygd7SclOv2wSfOQHpem49bushmY4wusVbA6u/8AL/
	qaNuAoypuc6MR8TwVqI5jxIJW8AoDiruOZG2YNpaHJ1mBIZXs2Zdl6/49mP+u/oeUD9691+EMYPag
	7iW54Bkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbUps-0000000DnDb-2xYW;
	Thu, 10 Dec 2026 03:28:48 +0000
Received: from va-2-43.ptr.blmpb.com ([209.127.231.43])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbUpl-0000000DnAD-270f
	for linux-riscv@lists.infradead.org;
	Thu, 10 Dec 2026 03:28:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2604151535; d=picoheart.com; t=1796873310; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=XY8mUzlUIkGp907P4yX3nNzVS2YC9zZVdEez9eVKhpE=;
 b=llbtUpKgQ9FfTtrrYDjO+18anLJmuhh85JO3gIcylUlsi1Gz5FrsR//4gMiuSFR8ywJf9o
 JdoNGRJn5Mc/N6aWh9tWrXxLx/u0Hj3Q+6ts6dt/70pQSUrJRh3lJ9s+afNCbagDkAUwif
 tSSDlRLplcv9UCZGkHnxbA7rr5OxXywBFCUFzXxz2/T8kNzCZ8NrmmJQGJWu9/bQR+pscz
 QQJUxwaFunJEzwLmxsiSjw0P2LcSPD34/BHdcI7oEtMR8f89VpvUrFz3rCPhpD0dJiwNa7
 e+rEAJSFflLCcib/hvzd8DdyRCyZ6ChbyPa/EeZKnRqb9LXYD4EO+Fw+NWEbFg==
From: "Huisong Li" <lihuisong@picoheart.com>
User-Agent: Mozilla Thunderbird
Date: Thu, 10 Dec 2026 11:28:23 +0800
Message-Id: <7e356202-a39d-4e12-b275-6969fe7afcb6@picoheart.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261115084218.951411-1-anup.patel@oss.qualcomm.com> <20261115084218.951411-2-anup.patel@oss.qualcomm.com>
To: "Anup Patel" <anup.patel@oss.qualcomm.com>, 
	"Sunil V L" <sunilvl@oss.qualcomm.com>, 
	"Rafael J . Wysocki" <rafael@kernel.org>, 
	"Atish Patra" <atish.patra@linux.dev>
Cc: "Palmer Dabbelt" <palmer@dabbelt.com>, 
	"Paul Walmsley" <paul.walmsley@sifive.com>, 
	"Alexandre Ghiti" <alex@ghiti.fr>, "Len Brown" <lenb@kernel.org>, 
	"Anup Patel" <anup@brainfault.org>, "Will Deacon" <will@kernel.org>, 
	"Mark Rutland" <mark.rutland@arm.com>, <linux-acpi@vger.kernel.org>, 
	<linux-riscv@lists.infradead.org>, <linux-kernel@vger.kernel.org>, 
	"Anup Patel" <apatel@ventanamicro.com>, 
	"Sunil V L" <sunilvl@ventanamicro.com>, 
	"Andrew Jones" <ajones@ventanamicro.com>, 
	"Atish Patra" <atishp@rivosinc.com>, "Nutty Liu" <nutty.liu@hotmail.com>
Subject: Re: [PATCH v8 1/1] RISC-V: Add common csr_read_num() and csr_write_num() functions
Received: from [100.86.208.25] ([58.250.106.103]) by smtp.feishu.cn with ESMTPS; Thu, 10 Dec 2026 11:28:27 +0800
In-Reply-To: <20261115084218.951411-2-anup.patel@oss.qualcomm.com>
Content-Language: en-US
X-Lms-Return-Path: <lba+26b1a1c5c+6e7b66+lists.infradead.org+lihuisong@picoheart.com>
X-Original-From: Huisong Li <lihuisong@picoheart.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_192841_744969_68B47613 
X-CRM114-Status: UNSURE (   7.80  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MSGID_FROM_MTA_HEADER,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

5ZyoIDIwMjYvMTEvMTUgMTY6NDIsIEFudXAgUGF0ZWwg5YaZ6YGTOgo+IEZyb206IEFudXAgUGF0
ZWwgPGFwYXRlbEB2ZW50YW5hbWljcm8uY29tPgo+Cj4gSW4gUklTQy1WLCB0aGVyZSBpcyBubyBD
U1IgcmVhZC93cml0ZSBpbnN0cnVjdGlvbiB3aGljaCB0YWtlcyBDU1IKPiBudW1iZXIgdmlhIHJl
Z2lzdGVyIHNvIGFkZCBjb21tb24gY3NyX3JlYWRfbnVtKCkgYW5kIGNzcl93cml0ZV9udW0oKQo+
IGZ1bmN0aW9ucyB3aGljaCBhbGxvdyBhY2Nlc3NpbmcgY2VydGFpbiBDU1JzIGJ5IHBhc3Npbmcg
Q1NSIG51bWJlcgo+IGFzIHBhcmFtZXRlci4gVGhlc2UgY29tbW9uIGZ1bmN0aW9ucyB3aWxsIGJl
IGZpcnN0IHVzZWQgYnkgdGhlCj4gQUNQSSBDUFBDIGRyaXZlciBhbmQgUklTQy1WIFBNVSBkcml2
ZXIuCj4KPiBBbHNvLCB0aGUgUklTQy1WIEFDUEkgRkZIIHNwZWNpZmljYXRpb24gYWxsb3dzIGFy
Yml0cmFyeSBDU1IgbnVtYmVyCj4gYXMgQ1BQQyByZWdpc3RlciBhbmQgdGhlIFJJU0MtViBTQkkg
c3BlY2lmaWNhdGlvbiBhbGxvd3MgYXJiaXRyYXJ5Cj4gQ1NSIG51bWJlciBhcyBQTVUgaGFyZHdh
cmUgY291bnRlci4gVGhpcyBtZWFucyBBQ1BJIENQUEMgZHJpdmVyIGFuZAo+IFJJU0MtViBQTVUg
ZHJpdmVyIG5vIGxvbmdlciBuZWVkIHRvIGRvIHNhbml0eSBjaGVja3Mgb24gQ1NSIG51bWJlcgo+
IHdoaWNoIGFyZSBub3cgZG9uZSBieSB0aGUgY29tbW9uIGNzcl9yZWFkX251bSgpIGFuZCBjc3Jf
d3JpdGVfbnVtKCkKPiBmdW5jdGlvbnMuCj4KPiBTaWduZWQtb2ZmLWJ5OiBBbnVwIFBhdGVsIDxh
cGF0ZWxAdmVudGFuYW1pY3JvLmNvbT4KPiBSZXZpZXdlZC1ieTogU3VuaWwgViBMIDxzdW5pbHZs
QHZlbnRhbmFtaWNyby5jb20+Cj4gUmV2aWV3ZWQtYnk6IEFuZHJldyBKb25lcyA8YWpvbmVzQHZl
bnRhbmFtaWNyby5jb20+Cj4gUmV2aWV3ZWQtYnk6IEF0aXNoIFBhdHJhIDxhdGlzaHBAcml2b3Np
bmMuY29tPgo+IFJldmlld2VkLWJ5OiBOdXR0eSBMaXUgPG51dHR5LmxpdUBob3RtYWlsLmNvbT4K
PiAtLS0KCkxHVE0sCgpBY2tlZC1ieTogSHVpc29uZyBMaSA8bGlodWlzb25nQHBpY29oZWFydC5j
b20+CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51
eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRw
Oi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
