Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EAE8606A31F
	for <linux-riscv@archiver.kernel.org>; Tue, 29 Dec 2026 06:26:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PRIf8E58;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xjA3ylnP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KDHOnDF9wlqM5seDYwq68673MlYSan8TBaBSasbNJHI=; b=PRIf8E58Iduw2yndqOC0C0b8zL
	/urg4och2e3yiN8t/WQEOBDzylw2wijKl+h/eAG1AXLWwfLwAjxqoiHjg1t6wHfAvhQx4cTe0EdoF
	6BTM44N1Br1ZgQXlJ9z+V2RnASVrW6FFsZxk4nkwiGZFjnKsi2jDNY1jJaGfiTqoJnqtTPF57HKX4
	lHICgKZLDI6Oqry8an1aVbna3MHjTwKBOmumdsS1fqZNVT5jdXroB1rsD6NB9N6OO+9HMDJwN90gk
	rCEWLz3kQx6t2wYXGk6UtS1f5qpJDrxurfsGQLymlMFYHd9g6nEZxgmwOOkkZVrW7ZAV1lPvTrtVj
	KJbkIheA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiQeh-00000003TOr-1G8I;
	Tue, 29 Dec 2026 06:25:55 +0000
Received: from out-196.mta0.migadu.com ([2001:41d0:1004:224b::c4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiQee-00000003TOO-0XzU
	for linux-riscv@lists.infradead.org;
	Tue, 29 Dec 2026 06:25:54 +0000
X-Envelope-To: linux-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=vn1fF2ItRBReKdoAtsM0G7Ai0rm7B3NeEZWxGiK/YVY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798525549; v=1; x=1799130349;
 b=xjA3ylnPXF91PYtnTk3PTQfmPQxvs/asHQ6JgIAFORx8UsqwmrIylA9gV0ItIDKEdyN1i3A5
 kxV/XOJcuT9HimU2nTjcmXibMjCGUOg+NYizv4J+uVTN5wyIZAKa9R21ZxYkXPPkTi8si4eo4Sp
 xvNGmtjhbYptXkmHUGebISgc=
X-Envelope-To: linux-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 79a6a10b3a57ad88;
	Tue, 29 Dec 2026 06:25:29 +0000
X-Mizu-Trace-ID: 79a6a10b3a57ad88
X-Migadu-Flow: FLOW_OUT
Message-ID: <dc376eba-fdf4-4323-9279-3b13dc5b41fc@linux.dev>
Date: Tue, 29 Dec 2026 14:25:21 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4] riscv: errata: use the T-Head cache operations on the
 SF21H8898
To: =?UTF-8?Q?Mateusz_Trzesi=C5=84ski?= <matjss3346@gmail.com>
Cc: pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu,
 conor@kernel.org, rabenda.cn@gmail.com, alex@ghiti.fr, guoren@kernel.org,
 linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261229035237.69657-1-matjss3346@gmail.com>
 <136c91dd-87eb-4041-b58a-91f5586be5f0@linux.dev>
 <20261229055331.381073-1-matjss3346@gmail.com>
From: Qingfang Deng <qingfang.deng@linux.dev>
In-Reply-To: <20261229055331.381073-1-matjss3346@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_222553_192114_27EE828E 
X-CRM114-Status: GOOD (  11.46  )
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMjAyNi8xMi8yOSAxMzo1MywgTWF0ZXVzeiBUcnplc2nFhHNraSB3cm90ZToKPiBIaSBRaW5n
ZmFuZywKPgo+IE9uIFR1ZSwgRGVjIDI5LCAyMDI2IGF0IDAxOjM1OjU3UE0gKzA4MDAsIFFpbmdm
YW5nIERlbmcgd3JvdGU6Cj4+IEM5MDggZG9lcyBub3QgaGF2ZSB0aGUgSCBleHRlbnNpb24gcmVx
dWlyZWQgYnkgS1ZNLCBzbyBpcyB0aGlzIG5lY2Vzc2FyeT8KPiBZb3UgYXJlIHJpZ2h0LCBLVk0g
ZG9lcyBub3QgbWF0dGVyIG9uIHRoZSBDOTA4LCBJIHNob3VsZCBub3QgaGF2ZQo+IG1lbnRpb25l
ZCBpdC4gSGlkaW5nIFppY2JvbSBpcyBzdGlsbCBuZWVkZWQgZm9yIHVzZXIgc3BhY2U6IHRoZSBr
ZXJuZWwKPiBzZXRzIENCQ0ZFIGFuZCBod3Byb2JlIHJlcG9ydHMgWmljYm9tLCBhbmQgY2JvLmNs
ZWFuIGZyb20gdXNlciBzcGFjZQo+IGhhcyB0aGUgc2FtZSBwcm9ibGVtLiBJZiB0aGVyZSBpcyBh
IHY1LCBJIHdpbGwgZHJvcCBLVk0gZnJvbSB0aGUgY29tbWl0Cj4gbWVzc2FnZS4KCldpdGhvdXQg
S1ZNLCB3aGF0J3MgdGhlIGludGVuZGVkIHVzZSBjYXNlIG9mIGNiby5jbGVhbi9jYm8uZmx1c2gg
aW4gCnVzZXJzcGFjZSB5b3UncmUgZ29pbmcgdG8gZml4PwoKU2VsZi1tb2RpZnlpbmcgY29kZSBz
aG91bGQgdXNlIHRoZSBiYXNlbGluZSByaXNjdl9mbHVzaF9pY2FjaGUoKSAKc3lzY2FsbC4gRm9y
IHVzZXItbWFuYWdlZCBub24tY29oZXJlbnQgRE1BLCB5b3VyIHBhdGNoIGp1c3QgYnJlYWtzIGl0
LiAKSWYgdGhlIGdvYWwgaXMgdG8gZW5mb3JjZSB0aGUgbWVtb3J5IG9yZGVyaW5nIGluIHVzZXJz
cGFjZSwgaXQncyBiZXR0ZXIgCnRvIHRyYXAgYW5kIGVtdWxhdGUgdGhlbSAtIGJ5IGNsZWFyaW5n
IHNlbnZjZmcuQ0JDRkUgd2hpbGUgc3RpbGwgCmFkdmVydGlzaW5nIFppY2JvbS4gQVJNIENvcnRl
eC1BNTMgZXJyYXRhwqA4MTk0NzIswqA4MjQwNjkswqA4MjYzMTksIGFuZCAKODI3MzE5IGFscmVh
ZHkgdXNlIHRoaXMgcGF0aCBmb3IgaXRzIGBkYyBjdmF1YCBpbnN0cnVjdGlvbi4KCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1yaXNjdiBtYWls
aW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5m
cmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
