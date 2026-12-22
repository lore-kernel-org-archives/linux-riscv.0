Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15DD9606A333
	for <linux-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 10:10:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HINPG38i;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=icenowy.me header.i=@icenowy.me header.a=rsa-sha256 header.s=zmail2 header.b=nmryALm2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Date:Cc:To:From:Subject:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mnbN8a7xBX/QAjU7BgYhAkHhvBcHEs/GJnp7uYujpuo=; b=HINPG38ihV7Fs8zIAMCLMQfjE7
	JgNFsmZRFUNgzLqXDpXV9sLufEandtm0zsJhA6LvvDGCgNVakkoZEQIkP7leLL7rViYYp9V6qRKNd
	PDtbv5UJHcAqy4SXiwk3W/BEeePO1Pn8y05ebpEOeUS9h68hy3U01zLwQZvN5lfn43sZ1M7QsThH/
	C79IIknGGin6h65taJpBc3Hu7paWjoem61gGY9U/enRGn1pUWyELqFOQlXlDsNonLwHLTpApZnNEn
	WFb+Mpo4vUq+dGlnDtfFLpgAtP/v4E4R6PnzCtlMgBltQPkv0pEfF3k0TrNX1tuetixmB0jBe/zGm
	xUGRtNXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwpC-0000000AMQ8-1TCA;
	Tue, 22 Dec 2026 10:10:30 +0000
Received: from sender5-op-o15.zoho.com ([165.173.182.15])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwp9-0000000AMPY-3TRB
	for linux-riscv@lists.infradead.org;
	Tue, 22 Dec 2026 10:10:29 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1797934223; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=FhQ5pQvp2PocaVzLnTIY6YpNmKLreybrfGKUu2uy/VvjJCRWotr64tqtN++XmPTKGsGmeCPradnso0nS0SdVX+Cf7+Vbub/q3zUEKG+pUojV7KylMqaRgAVFC+qx0m3lRUKocbtbPjvgvhEs0FyolkgmVl3nqLqUPnrs9W2MYVU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797934223; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=QENUM3emtufQ9KffQyL1v6Qy9m/3KbonFFBEX75AFL0=; 
	b=nb/U5BibaHto16CFJybv6NQCzUaA3xaXNOg+PkeGFthc1nGgKs8+WZ3sbGTmZzVAK+WSy4njbPdeHqBw84E+jm9EJBAZFo6+LggyEVb6gPfvunir0B8IBVMvrqdeiJp4De3ZfNYdkey6e0TxqF7ZBDmazM/KZ0ZxGRGHtH4KErk=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=icenowy.me;
	spf=pass  smtp.mailfrom=uwu@icenowy.me;
	dmarc=pass header.from=<uwu@icenowy.me>
DKIM-Signature: a=rsa-sha256; b=nmryALm2210ZiQHpN16rwCICunYsRLyJu8EFBMOXfSjvf3LoR/Rivi8xX79N366z+hegVG+Fcvm3x0YHjijm1DoGQQfLC3BNmNoN/JkNPcecY9EMm1CI9VBd2PQvQgh6Kl3YpPSdnXtRxG9Woe/MXV7q1cpA4uLK48Nvzbc6VzCewgEssbKymohrhV/LTp81DEjoWlzNyGvrmHArCfb8p5cDHQR9/yphvR9lD+9Wk6A7gdbrFdTxR3vDIajwbsXMqJGP/Yw0+4eAmg2+LD7bKv5Sxzy9j4oawYMnDCPpP/3CWYuE7yizd+Nzaiuf2lwVn+BYRIrjpHAeVLeN5OIedg==; c=relaxed/relaxed; s=zmail2; d=icenowy.me; v=1; bh=QENUM3emtufQ9KffQyL1v6Qy9m/3KbonFFBEX75AFL0=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797934222428374.67444762519176;
	Tue, 22 Dec 2026 02:10:22 -0800 (PST)
Message-ID: <d99da626389b3363f978430fff13ac62a3802d8a.camel@icenowy.me>
Subject: Re: [PATCH 03/12] dt-bindings: mailbox: th1520: add definitions for
 channel ACK poll flags
From: Icenowy Zheng <uwu@icenowy.me>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, Fu Wei	
 <wefu@redhat.com>, Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring	
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley	
 <conor+dt@kernel.org>, Michal Wilczynski <m.wilczynski@samsung.com>, Paul
 Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou
 <aou@eecs.berkeley.edu>,  Alexandre Ghiti	 <alex@ghiti.fr>, Han Gao
 <gaohan@iscas.ac.cn>, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
Date: Tue, 22 Dec 2026 18:10:17 +0800
In-Reply-To: <20261222-sloppy-satisfied-mussel-a17717@quoll>
References: <20261214-mailbox-th1520-add-a210-v1-0-248d1d2eb083@iscas.ac.cn>
	 <20261214-mailbox-th1520-add-a210-v1-3-248d1d2eb083@iscas.ac.cn>
	 <20261222-sloppy-satisfied-mussel-a17717@quoll>
User-Agent: Evolution 3.58.3 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ZohoMailClient: External
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_021027_911182_7CE562A0 
X-CRM114-Status: GOOD (  10.50  )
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

5ZyoIDIwMjYtMTItMjLkuoznmoQgMTE6MDUgKzAxMDDvvIxLcnp5c3p0b2YgS296bG93c2tp5YaZ
6YGT77yaCj4gT24gTW9uLCBEZWMgMTQsIDIwMjYgYXQgMDI6MzE6MTVQTSArMDgwMCwgSWNlbm93
eSBaaGVuZyB3cm90ZToKPiA+IEFkZCBkZWZpbml0aW9ucyBmb3IgdGhlIGNoYW5uZWwgQUNLIHBv
bGxpbmcgYmVoYXZpb3IgZm9yIGJvdGggc2lkZXMuCj4gPiAKPiA+IFNpZ25lZC1vZmYtYnk6IElj
ZW5vd3kgWmhlbmcgPHpoZW5neGluZ2RhQGlzY2FzLmFjLmNuPgo+ID4gLS0tCj4gPiAgaW5jbHVk
ZS9kdC1iaW5kaW5ncy9tYWlsYm94L3RoZWFkLHRoMTUyMC1tYm94LmggfCAxNyArKysrKysrKysr
KysrKysrKwo+ID4gIDEgZmlsZSBjaGFuZ2VkLCAxNyBpbnNlcnRpb25zKCspCj4gCj4gVGhhdCdz
IG5vdCBhIHNlcGFyYXRlIHBhdGNoLiBXaGVyZSBkaWQgeW91IGFkZCBjZWxscz0yPyBUaGlzIGlz
IHRoZSBzYW1lCj4gY2hhbmdlLgoKT2theSwgSSB3aWxsIG1lcmdlIHRoZW0gaW4gdGhlIG5leHQg
cmV2aXNpb24uCgpUaGFua3MsCkljZW5vd3kKCj4gCj4gQmVzdCByZWdhcmRzLAo+IEtyenlzenRv
ZgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgt
cmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDov
L2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
