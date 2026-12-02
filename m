Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27470606A33D
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 10:48:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WsBhwzDu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RQD+QkBI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xi0zvpZyRY7bQ7nZQkK+1jDDKTZyKT0jqyZYF9o/cJY=; b=WsBhwzDu/43Qz3d7HKqE+Ejd34
	GvavHQsMkcf5l9wWok8/QOXVThZBdIx1EUkNdBF9EERQLRG0VrAAbj6tO5NXEGMhLbnFKDDxyhfdQ
	HLuZXNs6hbcCb5JnEZvnpno9bPerdj3wxGsOPEhj0ECtC1KiccFSp7phfmEOfBQ0mc9aM+cDUFa3V
	tOs0Ts8agRQUV+2gPNrIN581agKUPFtvhVbPuPYFdKvEB2LcxZGSdKXgxQ9rKc4jTaj6OhR+EuZd/
	xjbIIECeBfWu0QzUJAa3goxAJEgD1SuWSgd917N98ieKabs/Vkz6ZFXKVLjcWFMqzn9Pvk8Z8WxjO
	l9SltRzg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhtN-0000000BE8a-1d0N;
	Wed, 02 Dec 2026 10:48:53 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhtM-0000000BE8S-3bYA
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 10:48:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4086062752;
	Wed,  2 Dec 2026 10:48:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED7871F00899;
	Wed,  2 Dec 2026 10:48:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796208532;
	bh=wifkTwpCm4FRZ61JOD8VDToyoxXmWIp/Zajfe3gI+vU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=RQD+QkBIZn+3dVJflZQ0ILIDP3YXFXF6aBA7ockM3u+y/o5VNg/GmC7EqV78fzXdj
	 ezs7503VibqEtt7HkyG9m2uQGAturCFXOs9PAF6CXq2IM/PqfITwslObixZ4NJxxNJ
	 Z2ayNCBl/qjLB5OtLoU/NG9RBQnqVxOwThNMTUA1euZjU1DU6BYu0NepYLZi0ydVYK
	 ttPTeHImHFT8rt+qs7XIjpNslXOSZWO1Xx4BHDF6J/y1evPdfZPB1Y9hyfhhay4Skg
	 BkKMn7yB7eGp+NSYAVpEjWvyPyPBmv67qqADvnTysmG1b7mnD+U/sdZ2/p1FW9Asrq
	 T0tn/a1elSHGw==
Message-ID: <ff361636-cb9f-44ad-801b-ee129cf4bba1@kernel.org>
Date: Wed, 2 Dec 2026 11:48:42 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/5] dt-bindings: timer: Add SpacemiT K1 timer
To: Troy Mitchell <troy.mitchell@linux.spacemit.com>
References: <20261201-spacemit-soc-timer-v4-0-738bd5a1f8ec@linux.spacemit.com>
 <20261201-spacemit-soc-timer-v4-1-738bd5a1f8ec@linux.spacemit.com>
 <54842438-6569-4144-a63a-ba6ee04d3dfd@kernel.org>
 <DNA0STECN4Y5.333G3CELZSPL2@linux.spacemit.com>
From: Krzysztof Kozlowski <krzk@kernel.org>
Content-Language: en-US
Autocrypt: addr=krzk@kernel.org; keydata=
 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
In-Reply-To: <DNA0STECN4Y5.333G3CELZSPL2@linux.spacemit.com>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Cc: Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Albert Ou <aou@eecs.berkeley.edu>, =?UTF-8?B?RnLDqWTDqXJpYyBNYWjDqQ==?= <frederic.mahe@cirad.fr>, Alexandre Ghiti <alex@ghiti.fr>, devicetree@vger.kernel.org, Daniel Lezcano <daniel.lezcano@kernel.org>, linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, Palmer Dabbelt <palmer@dabbelt.com>, Thomas Gleixner <tglx@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, Yixun Lan <dlan@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, spacemit@lists.linux.dev, Paul Walmsley <pjw@kernel.org>, Iker Pedrosa <ikerpedrosam@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMDIvMTIvMjAyNiAwNzowNywgVHJveSBNaXRjaGVsbCB3cm90ZToKPiBPbiBUdWUsIDEgRGVj
IDIwMjYgMTA6NTA6MTYgKzAxMDAsIEtyenlzenRvZiBLb3psb3dza2kgd3JvdGU6Cj4+IE9uIDAx
LzEyLzIwMjYgMDc6MDEsIFRyb3kgTWl0Y2hlbGwgd3JvdGU6Cj4+PiBUZXN0ZWQtYnk6IEZyw6lk
w6lyaWMgTWFow6kgPGZyZWRlcmljLm1haGVAY2lyYWQuZnI+ICMgQlBJLUYzCj4+PiBSZXZpZXdl
ZC1ieTogSWtlciBQZWRyb3NhIDxpa2VycGVkcm9zYW1AZ21haWwuY29tPgo+Pj4gUmV2aWV3ZWQt
Ynk6IEFuYW5kIE1vb24gPGxpbnV4LmFtb29uQGdtYWlsLmNvbT4KPj4+IFRlc3RlZC1ieTogQW5h
bmQgTW9vbiA8bGludXguYW1vb25AZ21haWwuY29tPgo+Pgo+PiBEcm9wIFRlc3RlZC1ieSB0YWdz
LCBub3QgYXBwbGljYWJsZS4KPj4KPj4gUGxlYXNlIGRvIG5vdCBhZGQgdGhlbSBibGluZGx5LCB3
aGVuIHRoZXkgbWFrZSBubyBzZW5zZS4KPiAKPiBTb3JyeSwgd2lsbCBkby4gSSdsbCBkcm9wIHRo
ZW0gZnJvbSB0aGUgYmluZGluZywgdGhlIEszIERUUyBhbmQgdGhlCj4gTUFJTlRBSU5FUlMgcGF0
Y2hlcywgYW5kIGtlZXAgdGhlbSBvbmx5IG9uIHRoZSBkcml2ZXIgYW5kIHRoZSBLMSBEVFMsCj4g
d2hpY2ggaXMgd2hhdCB3YXMgdGVzdGVkIG9uIHRoZSBCUEktRjMuCgpGb3IgdGhlIERUUyB0aGV5
IHNob3VsZCBzdGF5IC0gdGhlIGFyZSB2YWxpZC4gT25seSB0aGUgYmluZGluZ3MgYW5kCm1haW50
YWluZXJzIGZpbGUgYXJlIG5vbi10ZXN0YWJsZSBvbiBoYXJkd2FyZS4KCgpCZXN0IHJlZ2FyZHMs
CktyenlzenRvZgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KbGludXgtcmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5v
cmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNj
dgo=
