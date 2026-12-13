Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 306FB606A31D
	for <linux-riscv@archiver.kernel.org>; Sun, 13 Dec 2026 17:45:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DRlryhyn;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XwnqHCqo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4TqHiwZIhEeRjLQeLM8mBFZcgm4KnY/BTBIgGGFCGa0=; b=DRlryhynGTw4hLZyaOarRgv5jf
	d8w2emREWFnBC/zA5ZBtXsRo3viyn074+QF77DRhr0Nlqy0t8X07J340EbHn2mea1yXpd+sNLDTk9
	XoQdYuRgEiYAPOY8KoxDkXRK6OuDjG8XmZXVeb7mSvc7lm9Ky0d0jto79pEpZIsVQqLwOLY1g7kuR
	zYhvwBiOlReB1bB9arVsqTezay3Dnci3TC7THPGTPzlRUr587YLQQuy831cV6HFLMaLKQs3rzh9PR
	CP/Y5zadPRKmr0Cqha+bZ2zVZIRb9WdVoRknf+C8C9yEvr4AQk0k7zfny76tLRl6hr1RGIe2WPPTJ
	RS4QQX/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcncw-00000005SnV-1Luq;
	Sun, 13 Dec 2026 17:44:50 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcnct-00000005Smy-0rtH
	for linux-riscv@lists.infradead.org;
	Sun, 13 Dec 2026 17:44:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797183887;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=E+Zt9ns55KtDbJtGlMgg4qnGz9CkIRI6lbCn6Wlfbys=;
	b=XwnqHCqoG8uZ4OpICFN2CgHBOiLLgCpSrUd3b4kH/01Koe1/6x5lqyz8tE6gxsT3yJteCT
	g+/INzbmBnDIrz9vuPTKP7FQOU3vzFGddOdxtxFv9i3v5Kk387iZQraOwk9GiAQA/5weLw
	KFfV3xI0r3/iCSEIltYJSMPILZ0Me0o=
X-MC-Rep: binary re single
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-661-0IzYmGNpPAe5H2r03ajc1w-1; Sun, 13 Dec 2026 17:44:43 +0000
X-MC-Unique: 0IzYmGNpPAe5H2r03ajc1w-1
X-Mimecast-MFC-AGG-ID: 0IzYmGNpPAe5H2r03ajc1w_1797183882
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bd7eb04b46so2435495e9.0
        for <linux-riscv@lists.infradead.org>; Sun, 13 Dec 2026 09:44:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797183882; x=1797788682;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E+Zt9ns55KtDbJtGlMgg4qnGz9CkIRI6lbCn6Wlfbys=;
        b=be2I8Dt4t6BcWr0vsXXDgEJAn8tY5OclQn4zH8BLkH7HBHXq5lEl+/ro6S/KRv9v6/
         NmSsARUY4o9qBJuFCgB64TF1Py30J9eBjAKZ4j9BmyQtPNHtaP4h49yynlbLSrBJAqvi
         r71h4BF/U5tMwqIzP5bBA2mfDcnPFe154BwZQGAPY1ICJwyvrpfz4SYlAmOsS1UxkU2H
         a6YZMh7n5hKePH7LRztgZkCFTVo/MMTms1NY2gIqRiWymtU1Yfl3v5bcfhZZFCy4gpoK
         pOKiJ8RGwH8w0lvc5GYQUjY2h/6ZitkGIoRby7kY7TNmgtYRwAHMzzRMxP/FARytlwgY
         lzdw==
X-Forwarded-Encrypted: i=1; AL+hErGO9w3l+kL6EX2CPSeYJtfuhor3zkoq9RprqeyMVLlr99UwlcbUDvFMUKSw7zN5RQ5imqiX/A2fQO0WNA==@lists.infradead.org
X-Gm-Message-State: APuU4Z+piz3b/GXKqQJd6VSUSQtxybm8yMT9H8NRJM/qukPOyNk6oqqT
	5Uwftb1f9bc/CRcuoNmARp76TLfyBTM10MY8vxS1ecgpxSZikJAZKREBisUipgkQdTgHt1DpqdT
	nrfeefdK8TJKIyzuaEphYPWUDyI7GUgu4C+arHy5U827bJe8nmOAWTZw7TrNv2bfO6PjL2A==
X-Gm-Gg: AZFdTZdZrDXVDbmeqCQ/K2TbI/UOhYO6UQY7vlDNJtoUVQsGuHX0CJ0POmjGum+lys1
	K7GYzODyBmV5N2eBf5YIW0Haky0LXE8bHwvxOsrynOOP0Zq4smgULfIAQm1XFlMmMTT1ssYqQge
	doEvCGdIGiYw/GRbeayDtCC92IB/shm/0PeHfkgYmDAQNhmzTocGbJo3N9omEJAUP78RNhC6w89
	I0T9JuUGbR7/wJ++E++4t6E/gBJ+yqwQVw7S3YWMYIv7UueiyhNipu+5/YA79Rwgy5E7+Q04566
	PBVwnB4InW//JrPTLQARPcEjP6dfdsWB5ef/AmOKyPbA/J6Eup5ITC+Y7LPOh1AP+/17IkEBBI2
	265Lhzj2guDYNFO8FDZDdJBLeFB/6MO0M53qkOXmY3EbpMWeP+OzhK2qvy8CzvQ9v1iYJ2qCgVx
	FCtxffLoy3GKIGxElDWADEktcm/NBtoqV9yBmTngYL+3naDh1UZsj5EqoBjJEx+Ff6D4iMd/vh7
	6A7M69IvHE/llEAOnK9K9I8DPNPtVdX7iaNc/e4A4CNXBd3Oa0TWsRF
X-Received: by 2002:a05:600c:548d:b0:4a1:d459:db4b with SMTP id 5b1f17b1804b1-4bc368c4184mr73794695e9.24.1797183882139;
        Sun, 13 Dec 2026 09:44:42 -0800 (PST)
X-Received: by 2002:a05:600c:548d:b0:4a1:d459:db4b with SMTP id 5b1f17b1804b1-4bc368c4184mr73794435e9.24.1797183881746;
        Sun, 13 Dec 2026 09:44:41 -0800 (PST)
Received: from [192.168.1.99] ([67.218.232.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a3f92aasm206700215e9.2.2026.12.13.09.44.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 09:44:41 -0800 (PST)
Message-ID: <b34e7630-412b-4242-8f85-ca32b3074157@redhat.com>
Date: Sun, 13 Dec 2026 18:44:38 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 0/3] Add polling temperature monitoring for SpacemiT
 K3
To: Jiayu Du <duge1256@gmail.com>, daniel.lezcano@kernel.org,
 rafael@kernel.org
References: <20261204142313.137015-1-duge1256@gmail.com>
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <20261204142313.137015-1-duge1256@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: JYSVpbgAV0dSc63aVOJo_lipbBmZCvvJWj4mjHbHPYo_1797183882
X-Mimecast-Originator: redhat.com
Content-Language: en-GB
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_094447_380056_768FAE1B 
X-CRM114-Status: GOOD (  16.76  )
X-Spam-Score: -3.8 (---)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Cc: me@ziyao.cc, linux-riscv@lists.infradead.org, robh@kernel.org, alex@ghiti.fr, lukasz.luba@arm.com, dlan@kernel.org, rui.zhang@intel.com, devicetree@vger.kernel.org, conor+dt@kernel.org, aou@eecs.berkeley.edu, p.zabel@pengutronix.de, linux-pm@vger.kernel.org, spacemit@lists.linux.dev, krzk+dt@kernel.org, linux-kernel@vger.kernel.org, shuwei.wu@mailbox.org, palmer@dabbelt.com, troy.mitchell@linux.spacemit.com, srini@kernel.org, pjw@kernel.org, aurelien@aurel32.net
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gNC8xMi8yNiAxNToyMywgSmlheXUgRHUgd3JvdGU6Cj4gVGhpcyBzZXJpZXMgYWRkcyBwb2xs
aW5nIHRlbXBlcmF0dXJlIG1vbml0b3JpbmcgZm9yIHRoZSBTcGFjZW1pVCBLMyBTb0MuCj4gSXQg
ZXhwb3NlcyBzZXZlbiBvbi1kaWUgc2Vuc29ycyBmb3IgdGhlIFNvQywgVlBVLCBHUFUgYW5kIGZv
dXIgQ1BVCj4gY2x1c3RlcnMgdGhyb3VnaCB0aGUgdGhlcm1hbCBhbmQgaHdtb24gaW50ZXJmYWNl
cy4gSXQgZG9lcyBub3QgYWRkCj4gdGhlcm1hbCB0cmlwcywgY29vbGluZyBtYXBzIG9yIGludGVy
cnVwdC1kcml2ZW4gdXBkYXRlcy4KPiAKPiBUaGlzIHNlcmllcyBkZXBlbmRzIG9uIHRoZSBLMyBl
RnVzZSB2NCBzZXJpZXMgWzFdLCB3aGljaCBwcm92aWRlcyB0aGUKPiBOVk1FTSBkcml2ZXIgYW5k
IHRoZSBwcmltYXJ5IGFuZCBiYWNrdXAgdm9sdGFnZSByZWZlcmVuY2UgY2FsaWJyYXRpb24KPiBj
ZWxscy4KPiAKPiBUZXN0ZWQgb24gYSBTcGFjZW1pVCBLMyBDT00yNjAgS2l0IGFmdGVyIGEgY29s
ZCBib290LiBBbGwgc2V2ZW4gY2hhbm5lbHMKPiByZXBvcnRlZCB0ZW1wZXJhdHVyZXMgdGhyb3Vn
aCBib3RoIHRoZSB0aGVybWFsIGFuZCBod21vbiBpbnRlcmZhY2VzLgo+IFRoZSB0ZXN0IGtlcm5l
bCBhbHNvIGluY2x1ZGVkIHRoZSBzZXBhcmF0ZSBTb0MgaW5mb3JtYXRpb24gcGF0Y2hlcywKPiB3
aGljaCBhcmUgbm90IHJlcXVpcmVkIGJ5IHRoaXMgc2VyaWVzLgo+IAo+IFRTRU4gQ0ZHIGJpdHMg
MjUvMjYgc3RpbGwgbmVlZCBjbGFyaWZpY2F0aW9uLiBBZnRlciBlbmFibGluZyB0aGUgc2Vuc29y
cywKPiB0aGUgZG93bnN0cmVhbSBkcml2ZXIgWzJdIHNldHMgYm90aCBiaXRzLCByZWFkcyBiYWNr
IENGRywgY2xlYXJzIGJvdGgKPiBiaXRzIGFuZCByZWFkcyBpdCBiYWNrIGFnYWluLiBUaGlzIFJG
QyBsZWF2ZXMgdGhvc2UgYml0cyB1bmNoYW5nZWQuCj4gSSBoYXZlIGFza2VkIFNwYWNlbWlUIHdo
YXQgdGhlc2UgYml0cyBjb250cm9sLCB3aGV0aGVyIHRoaXMgc2VxdWVuY2UgaXMKPiByZXF1aXJl
ZCwgYW5kIHdoZXRoZXIgdGhlcmUgYXJlIGFueSB0aW1pbmcgb3IgcmVhZGJhY2sgcmVxdWlyZW1l
bnRzLgo+IEkgYW0gd2FpdGluZyBmb3IgdGhlaXIgcmVwbHkuCgpIaSBKaWF5dSwKCkkgaGF2ZSB0
ZXN0ZWQgdGhpcyBzZXJpZXMgb24gYSBTcGFjZW1pVCBLMyBQaWNvLUlUWCBib2FyZCB3aXRoIHRo
ZSBlRnVzZQp2NCBzZXJpZXMgYXBwbGllZCBhbmQgY2FuIHNoYXJlIHRoZSBmb2xsb3dpbmcgb2Jz
ZXJ2YXRpb25zOgoKLSBCb3RoIGRyaXZlcnMgcHJvYmUgY2xlYW5seS4gVGhlIGVGdXNlIGJhbmtz
IGhvbGRpbmcgdGhlIHRyaW0gY2VsbHMKcmVhZCBiYWNrIGFsbC16ZXJvIG9uIHRoaXMgdW5pdCAo
d2hpY2ggSSBoYXZlIGNvbmZpcm1lZCB0byBiZSB1bmZ1c2VkKSwKc28gdGhlIGRyaXZlciB0YWtl
cyB0aGUgZGVmYXVsdC1jYWxpYnJhdGlvbiBwYXRoIGFuZCBsb2dzICJVc2luZyBkZWZhdWx0CnRl
bXBlcmF0dXJlIGNhbGlicmF0aW9uIiBhcyBleHBlY3RlZC4KLSBBbGwgc2V2ZW4gem9uZXMgYXBw
ZWFyIHRocm91Z2ggYm90aCB0aGUgdGhlcm1hbCBhbmQgaHdtb24gaW50ZXJmYWNlcy4KLSBJZGxl
IHRlbXBlcmF0dXJlcyBzaXQgYXQgMzTigJMzOCDCsEMgYWNyb3NzIHRoZSBzZXZlbiBjaGFubmVs
cy4gVW5kZXIgYW4KOC1DUFUgc3RyZXNzIGxvYWQsIGFsbCB6b25lcyBjbGltYiB0byA0MeKAkzQ4
IMKwQyBhbmQgZGVjYXkgYmFjayB0bwpiYXNlbGluZSBvbmNlIHRoZSBsb2FkIHN0b3BzLiBSZXBl
YXRlZCByZWFkcyBzaG93IG5vIGRyaWZ0IGJldHdlZW4gY2hhbm5lbHMuCi0gUmVnYXJkaW5nIHRo
ZSBpbml0aWFsaXNhdGlvbiBzZXF1ZW5jZTogd2l0aCBDRkcgYml0cyAyNS8yNiBsZWZ0IGF0CnRo
ZWlyIHJlc2V0IGRlZmF1bHRzLCB0aGUgc2Vuc29ycyBzYW1wbGUgYW5kIHRyYWNrIGxvYWQgcHJv
cGVybHkgb24gdGhpcwpib2FyZC4gVGhhdCBpcyBvbmUgZGF0YSBwb2ludCBzdWdnZXN0aW5nIHRo
ZSBkb3duc3RyZWFtIHNlcXVlbmNlIGlzIG5vdApzdHJpY3RseSByZXF1aXJlZCBmb3IgYmFzaWMg
cG9sbGluZywgdGhvdWdoIGl0IHNheXMgbm90aGluZyBhYm91dCBzZW5zb3IKYWNjdXJhY3kgb24g
ZnVzZWQgcHJvZHVjdGlvbiB1bml0cy4gSSBhbSBhbHNvIGN1cmlvdXMgdG8gaGVhciB3aGF0ClNw
YWNlbWlUIHNheSBhYm91dCB0aG9zZSBiaXRzLCBhcyB1bmRlcnN0YW5kaW5nIHRoZWlyIHB1cnBv
c2Ugd291bGQgaGVscApzZXR0bGUgd2hldGhlciB0aGUgc2VxdWVuY2UgaXMgbmVlZGVkLgoKVGVz
dGVkLWJ5OiBJa2VyIFBlZHJvc2EgPGlwZWRyb3NhQHJlZGhhdC5jb20+CgotLSAKQmVzdCByZWdh
cmRzLApJa2VyIFBlZHJvc2EKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZy
YWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGlu
dXgtcmlzY3YK
