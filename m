Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A42BB606A32D
	for <linux-riscv@archiver.kernel.org>; Tue,  8 Dec 2026 06:41:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WUlNGsvT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j0G/ol7B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/60oVnF8n1oXmblpatOZM8L+jSUGxl+xx0cJXwlKbl4=; b=WUlNGsvTZxSt8wjvzGjz7Gm6g2
	5OmDpBtnypTNW96LfRgmf/JoNtKic/mj4vts9u3FfbKP7gJhpI39aurcQ5FRKrLRUIgEa3zB9DBdJ
	6voJQpVX1UCQZIUyRNhgUUDvaB7nWOadFsYG7p4CzyLG079qOVQlvsU61SmHUbDqjIooG5xWztxAj
	+zRpziXQ5x5Hr1S8eMcbL+LbKnWZ6ImoQyJrK4c3wGpWdhz4QbW5htN7LBxwm4eUw6llVQJUwYcZx
	SH4wpiyHweXDiP1fEm20UnyHUFH3dWwxiH6BXLYbJBFuXh5jGbjyheMbSPhe7DUlzGGFTlp51gX1U
	x+orCksg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaosd-00000008J73-3OQA;
	Tue, 08 Dec 2026 06:40:51 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaosc-00000008J6j-1LdT;
	Tue, 08 Dec 2026 06:40:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9AE0A4161F;
	Tue,  8 Dec 2026 06:40:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CF621F0092B;
	Tue,  8 Dec 2026 06:40:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796712049;
	bh=Y8ItjsHL4DMShyA8sHD6lby4wBnXWFz+K03I2fan3aU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=j0G/ol7BPobwclH3/Lz5Z5KNI4bh7LyS1p6j/Js4vTFbNnbkFh9lG8ZwLdnRiB52x
	 mlC8c11fO8SkNZip+O8AT+WJn/n+xaEq0lglHFM3grn+V3SZ2VxZ06RWKZDZNqWt0F
	 slSoDkZE1kPY5NQONp3qMsQjTv2fziTmCnWSQDdBuDhT80KnekD8Sf5YqseznwEpVj
	 Zr4LDjrv0hvzFzODgzFFjbzvS1uQe0BRBj0IrKpWJ40Qa+mZQj1eY7KMyiAPoTt+ZE
	 /3V6esQlOgXBKH4b4BLDeumk7VbSGgix34xkLpUqzuZI10ESdpCKa2wtOSzZ8Kmjyh
	 I7pB8kchjKdKQ==
Message-ID: <eefbe298-44f4-4be9-a866-8ca61df206df@kernel.org>
Date: Tue, 8 Dec 2026 07:40:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC v2 46/54] s390: remove set_memory_rwnx()
To: Mike Rapoport <rppt@kernel.org>
Cc: Heiko Carstens <hca@linux.ibm.com>, linux-mm@kvack.org,
 =?UTF-8?Q?Adrian_Barna=C5=9B?= <abarnas@google.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Andrew Morton <akpm@linux-foundation.org>, Andy Lutomirski
 <luto@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
 Borislav Petkov <bp@alien8.de>, Brendan Jackman <brendan.jackman@linux.dev>,
 Catalin Marinas <catalin.marinas@arm.com>,
 Dave Hansen <dave.hansen@linux.intel.com>,
 David Hildenbrand <david@kernel.org>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 Huacai Chen <chenhuacai@kernel.org>, Ingo Molnar <mingo@kernel.org>,
 Kevin Brodsky <kevin.brodsky@arm.com>, "Liam R. Howlett"
 <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>, Michal Hocko <mhocko@suse.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>,
 Peter Zijlstra <peterz@infradead.org>, Russell King <linux@armlinux.org.uk>,
 Suren Baghdasaryan <surenb@google.com>, Thomas Gleixner <tglx@kernel.org>,
 Vasily Gorbik <gor@linux.ibm.com>, Vlastimil Babka <vbabka@kernel.org>,
 Will Deacon <will@kernel.org>, linux-arch@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
 linuxppc-dev@lists.ozlabs.org, loongarch@lists.linux.dev, x86@kernel.org
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
 <20261126-generic-set-memory-v0-1-v2-46-723f1e33c3d8@kernel.org>
 <20261203104925.77590A0b-hca@linux.ibm.com> <axF9BESVLl_aMnLm@kernel.org>
 <3c6ff1c3-817b-4417-acce-90a1b3231a89@kernel.org>
 <axasUJOknSdOWZfc@kernel.org>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <axasUJOknSdOWZfc@kernel.org>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CgpMZSAwNy8xMi8yMDI2IMOgIDEzOjUzLCBNaWtlIFJhcG9wb3J0IGEgw6ljcml0wqA6Cj4gT24g
RnJpLCBEZWMgMDQsIDIwMjYgYXQgMTA6NDA6NThBTSArMDEwMCwgQ2hyaXN0b3BoZSBMZXJveSAo
Q1MgR1JPVVApIHdyb3RlOgo+Pgo+Pgo+PiBMZSAwMy8xMi8yMDI2IMOgIDE1OjMwLCBNaWtlIFJh
cG9wb3J0IGEgw6ljcml0wqA6Cj4+PiBPbiBUaHUsIERlYyAwMywgMjAyNiBhdCAxMTo0OToyNUFN
ICswMTAwLCBIZWlrbyBDYXJzdGVucyB3cm90ZToKPj4+PiBPbiBUaHUsIE5vdiAyNiwgMjAyNiBh
dCAwMToxNDo1OVBNICswMjAwLCBNaWtlIFJhcG9wb3J0IChNaWNyb3NvZnQpIHdyb3RlOgo+Pj4+
PiBzZXRfbWVtb3J5X3J3bngoKSBoYXMgbm8gdXNlcnMgc2luY2UgY29tbWl0IDMzYmQ4ZDE1M2Mz
MyAoInMzOTA6IEtlZXAKPj4+Pj4gaW5pdHRleHQgc2VjdGlvbiB3cml0YWJsZSIpLgo+Pj4+Pgo+
Pj4+PiBSZW1vdmUgaXQuCj4+Pj4+Cj4+Pj4+IFNpZ25lZC1vZmYtYnk6IE1pa2UgUmFwb3BvcnQg
KE1pY3Jvc29mdCkgPHJwcHRAa2VybmVsLm9yZz4KPj4+Pj4gLS0tCj4+Pj4+ICAgIGFyY2gvczM5
MC9pbmNsdWRlL2FzbS9zZXRfbWVtb3J5LmggfCAxIC0KPj4+Pj4gICAgMSBmaWxlIGNoYW5nZWQs
IDEgZGVsZXRpb24oLSkKPj4+Pgo+Pj4+IEknZCByYXRoZXIga2VlcCBpdCwgc2luY2UgaXQgd291
bGQgYmUgdXNlZnVsIGZvciBleGVjbWVtX2ZvcmNlX3J3KCksIHdoaWNoCj4+Pj4gaXMgZG9pbmcg
c2V0X21lbW9yeV9ueCgpICsgc2V0X21lbW9yeV9ydygpLCB3aGljaCBjb3VsZCBiZSByZXBsYWNl
ZCB3aXRoCj4+Pj4gc2V0X21lbW9yeV9yd254KCkuCj4+Pj4KPj4+PiBzZXRfbWVtb3J5KigpIGNh
bGxzIGFyZSBxdWl0ZSBleHBlbnNpdmUgb24gczM5MCAoSSBndWVzcyB0aGF0J3MgdHJ1ZSBmb3Ig
YWxsCj4+Pj4gYXJjaGl0ZWN0dXJlcykuIENvbGxhcHNpbmcgY2FsbHMgZG9lc24ndCBzZWVtIHRv
IGJlIHRoZSB3b3JzdCBpZGVhLgo+Pj4KPj4+IEkgYWdyZWUgdGhhdCBpdCBtYWtlcyBzZW5zZS4g
cmlzY3YgYWxzbyBoYXMgc2V0X21lbW9yeV9yd254KCkgYW5kIGl0IGNhbiBiZQo+Pj4gYWRkZWQg
b24geDg2IGFuZCBtYXliZSBvdGhlcnMgYXMgd2VsbC4KPj4+Cj4+PiBTaW5jZSB0aGUgcmV3b3Jr
IGlzIGdvaW5nIHRvIGJlIHNsb3csIEkgY2FuIHRha2UgaXQgZnJvbSBoZXJlIGFuZCBwb3N0Cj4+
PiBhIG1vcmUgZ2VuZXJhbCBwYXRjaCB0aGF0IHVwZGF0ZXMgb3RoZXIgYXJjaGl0ZWN0dXJlcyB0
b28uCj4+Cj4+IFJJU0NWIG5hbWVzIGl0IHNldF9tZW1vcnlfcndfbngoKSBub3Qgc2V0X21lbW9y
eV9yd254KCkuCj4gCj4gVHJ1ZSwgYnV0IHRoZSBlc3NlbmNlIGlzIHRoZSBzYW1lIDopCj4gQW5k
IEkgbGlrZSBSSVNDViBuYW1lIGJldHRlci4KPiAgIAo+Pj4+IFNvbWV0aGluZyBsaWtlIHRoZSBi
ZWxvdyBtYXliZT8KPj4KPj4gWWVzIHdvdWxkIGJlIG5pY2UgdG8ganVzdCBkbyBsaWtlIGZvciBz
ZXRfbWVtb3J5X3JveCgpLCB3aXRoIGEgZmFsbGJhY2sgaW4KPj4gaW5jbHVkZS9saW51eC9zZXRf
bWVtb3J5LmgKPiAKPiBJJ20gcmF0aGVyIHRoaW5raW5nIHRoYXQgYWxsIGFyY2hpdGVjdHVyZXMg
dGhhdCBzdXBwb3J0IHNldF9tZW1vcnkgc2hvdWxkCj4gaGF2ZSBvbmUtc3RlcCBzZXRfbWVtb3J5
X3JveCgpIGFuZCBzZXRfbWVtb3J5X3J3X254KCkgYW5kIHRoZSBzdHViIGluCj4gaW5jbHVkZS9s
aW51eC9zZXRfbWVtb3J5Lmggd2lsbCBiZSBlbXB0eS4KCkZvciBwb3dlcnBjIEknbSBmaW5lIGFk
ZGluZyBzZXRfbWVtb3J5X3J3X254KCkgLCBpdCBhbHJlYWR5IGhhcyAKc2V0X21lbW9yeV9yb3go
KSBhbnl3YXkuIE1ha2UgZmFpbHVyZSBoYW5kbGluZyBlYXNpZXIsIGF2b2lkaW5nIHBhcnRpYWwg
CmNoYW5nZXMuCgpDaHJpc3RvcGhlCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3Rz
LmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5m
by9saW51eC1yaXNjdgo=
