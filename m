Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC480606A31F
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 12:50:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=c83zR/tq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TxhINCM4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/41yGSqFgXxLGndaplCOl8U7VeIwRnyxNnuEhMiiibc=; b=c83zR/tqe/3+eCbaCGuVUXAMMD
	dl5M8biR7nPbUFIGI4IIK9MnjfD21sPYQQxbtPK2UUD6a4CeByK3elydQRTabplpRdl9ctzY1NdNX
	Mb3EpuTh07PrnnMx/BX9pApEgam/AR9T/TibSSx0GDT7vH8gD5Q1hwDIqtMSA0b+UkzLlFr2Ewbvw
	hbQnsFoW7Ejt6ZNhQN8yqooYGTYhO1UvNa7f6+2+cJJtJfdCVD3IOgIeg8uM8vyOFXPRjVzdLFKwD
	kxUPfF4BWSdNzzagQptRZVwIe3uXQFbqL3bM9G9LH1i9+DACpeibMK9BHNagj6UuxYe4HsyPBeRzD
	jAXLVuDQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYAf-00000005ghC-0hK7;
	Mon, 07 Dec 2026 12:50:21 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYAd-00000005gfb-24Q3;
	Mon, 07 Dec 2026 12:50:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 181E9412A9;
	Mon,  7 Dec 2026 12:50:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E68E81F00A21;
	Mon,  7 Dec 2026 12:50:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796647819;
	bh=HyiGca2yc9/wW0/jZsz9VBO2DSd0Q+REmDbWG6oB57s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TxhINCM4Lp5R9fjhvwBscrH2Ipx6cpsyRqfwTsWhP/VYEISGKKGZ5WwSWOpL+0trQ
	 AmicyryTZCu/SEx3YlJeRcKmTTsm4TOET7MKcUb0USos5O9oR1ABAfJSn9EkCd+Pf0
	 wM9P9z6qzQb5FPT/q7VjhWH0llnogNKkmY+M8QcFkk5STfSBL+vc8Hh/O7W42E07NH
	 dK94AVkW4hPIthXHo5dG4oVVAV/kaChmSpsb5tx4dIcYVBu/amh0kK6/BdF6SwrT5I
	 NhIWzTA3foIbonWTfrrlpxrE8k2eUdUdKH4X988Vx4BSpfaujpYhM10d8z5kFKFHko
	 uYPh8TcGNY0kw==
Date: Mon, 7 Dec 2026 14:50:03 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Huacai Chen <chenhuacai@kernel.org>
Cc: linux-mm@kvack.org, Adrian =?utf-8?Q?Barna=C5=9B?= <abarnas@google.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Andy Lutomirski <luto@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	Borislav Petkov <bp@alien8.de>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	David Hildenbrand <david@kernel.org>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>, Ingo Molnar <mingo@kernel.org>,
	Kevin Brodsky <kevin.brodsky@arm.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michal Hocko <mhocko@suse.com>, Palmer Dabbelt <palmer@dabbelt.com>,
	Paul Walmsley <pjw@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Russell King <linux@armlinux.org.uk>,
	Suren Baghdasaryan <surenb@google.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Vlastimil Babka <vbabka@kernel.org>, Will Deacon <will@kernel.org>,
	linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
	linux-s390@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
	loongarch@lists.linux.dev, x86@kernel.org
Subject: Re: [PATCH RFC v2 34/54] LoongArch: stop pretending LoongArch
 supports set_direct_map APIs
Message-ID: <axare3cN4vYu_p-a@kernel.org>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
 <20261126-generic-set-memory-v0-1-v2-34-723f1e33c3d8@kernel.org>
 <CAAhV-H7jvB2MDa6OsmQBd0zoniYU44b2yvJgtj67Ys6-5957Dg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAAhV-H7jvB2MDa6OsmQBd0zoniYU44b2yvJgtj67Ys6-5957Dg@mail.gmail.com>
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgSHVhY2FpLAoKT24gRnJpLCBEZWMgMDQsIDIwMjYgYXQgMDI6NDQ6MTZQTSArMDgwMCwgSHVh
Y2FpIENoZW4gd3JvdGU6Cj4gSGksIE1pa2UsCj4gCj4gT24gVGh1LCBOb3YgMjYsIDIwMjYgYXQg
NzoxOeKAr1BNIE1pa2UgUmFwb3BvcnQgKE1pY3Jvc29mdCkKPiA8cnBwdEBrZXJuZWwub3JnPiB3
cm90ZToKPiA+Cj4gPiBMb29uZ0FyY2ggc2VsZWN0cyBBUkNIX0hBU19TRVRfRElSRUNUX01BUCBh
bmQgaW1wbGVtZW50cyBzZXRfZGlyZWN0X21hcCooKQo+ID4gQVBJcyB0byBhbGxvdyBjb2V4aXN0
ZW5jZSBvZiBoaWJlcm5hdGlvbiB3aXRoIEtGRU5DRSwgc2VlCj4gPiBjb21taXQgZjA0ZGU2ZDhm
MjUyICgiTG9vbmdBcmNoOiBBZGQgQVJDSF9IQVNfU0VUX0RJUkVDVF9NQVAgc3VwcG9ydCIpLgo+
ID4KPiA+IEhvd2V2ZXIsIExvb25nQXJjaCBkb2VzIG5vdCBoYXZlIHBhZ2UgdGFibGVzIGZvciBp
dHMgZGlyZWN0IG1hcCB0byBiZWdpbgo+ID4gd2l0aC4gSXQgbWFwcyB0aGUgcGh5c2ljYWwgbWVt
b3J5IHdpdGggYSBoYXJkd2FyZSB3aW5kb3csIHNvIHRoZXJlIGlzIG5vCj4gPiB3YXkgdG8gY2hh
bmdlIHRoZSBwZXJtaXNzaW9ucyBvZiBhbiBpbmRpdmlkdWFsIHBhZ2UgdGhlcmUuCj4gPgo+ID4g
UHJvdGVjdGlvbiBvZiBLRkVOQ0UgcGFnZXMgaXMgaGFuZGxlZCBvdXRzaWRlIHRoZSBkaXJlY3Qg
bWFwOiB0aGV5IGFyZQo+ID4gbWFwcGVkIGluIHRoZSBkZWRpY2F0ZWQgYWRkcmVzcyBzcGFjZSBh
cmVhIGFuZCB0aGVpciB2aXJ0dWFsIGFkZHJlc3MgaXMKPiA+IGV4cGxpY2l0bHkgc2V0IHdpdGgg
c2V0X3BhZ2VfYWRkcmVzcygpIHRvIGtlZXAgcGFnZV9hZGRyZXNzKCkgd29ya2luZyBmb3IKPiA+
IHRob3NlIHBhZ2VzLgo+ID4KPiA+IFNlbGVjdGluZyBBUkNIX0hBU19TRVRfRElSRUNUX01BUCBl
bmFibGVzIHNlY3JldG1lbSBvbiBMb29uZ0FyY2gsIGFsdGhvdWdoCj4gPiB3aXRob3V0IHRoZSBh
Y3R1YWwgYWJpbGl0eSB0byBtb2RpZnkgdGhlIGRpcmVjdCBtYXAsIHNlY3JldG1lbSBiZWNvbWVz
IGEKPiA+IGxpbWl0ZWQgbWVtZmQgYW5kIGRvZXMgbm90IHByb3ZpZGUgdGhlIHNlY3VyaXR5IGl0
IHByb21pc2VzLgo+ID4KPiA+IEFmdGVyIHRoZSByZXdvcmsgb2YgdGhlIHRlbXBvcmFyeSBtYXBw
aW5ncyBpbiB0aGUgaGliZXJuYXRpb24gY29kZSBbMV0sCj4gPiB0aGVyZSBpcyBubyBuZWVkIGZv
ciBMb29uZ0FyY2ggdG8gcHJldGVuZCBpdCBzdXBwb3J0cyBkaXJlY3QgbWFwCj4gPiBvcGVyYXRp
b25zLgo+ID4KPiA+IFJlbW92ZSB0aGUgc2V0X2RpcmVjdF9tYXAqKCkgaW1wbGVtZW50YXRpb24g
YW5kIHN0b3AgZW5hYmxpbmcKPiA+IEFSQ0hfSEFTX1NFVF9ESVJFQ1RfTUFQLgo+IEkgd2FudCB0
byBrZWVwIGl0Lgo+IAo+IFllcywgZm9yIG5vdyBMb29uZ0FyY2ggZG9lcyBub3QgaGF2ZSBwYWdl
IHRhYmxlcyBmb3IgaXRzIGRpcmVjdCBtYXAuCj4gVGhlIG1ham9yIHJlYXNvbiBpcyBQQUxFTiBh
bmQgVkFMRU4gYXJlIGJvdGggNDgsIHdoaWNoIG1lYW5zIHRoZQo+IHZpcnR1YWwgYWRkcmVzcyBz
cGFjZSBjYW5ub3QgY292ZXIgYWxsIHBoeXNpY2FsIG1lbW9yeSBpbiBpdHMgZGlyZWN0Cj4gbWFw
IGFuZCBoYXZlIGEgdm1hbGxvYyBzcGFjZSBhdCB0aGUgc2FtZSB0aW1lICh1bmxlc3MgZW5hYmxl
IEhJR0hNRU0KPiBmb3IgNjRiaXQsIGJ1dCB0aGF0IGlzIGEgZGlzYXN0ZXIpLgoKTm9ib2R5IGlz
IGdvaW5nIHRvIGVuYWJsZSBISUdITUVNIGZvciA2NCBiaXQuIEV2ZW4gMzItYml0IHN1cHBvcnQg
aXMKZ3JhZHVhbGx5IGJlaW5nIHBoYXNlZCBvdXQuCiAKPiBUaGluZ3Mgd2lsbCBjaGFuZ2UsIG5l
dyBnZW5lcmF0aW9ucyBvZiBvdXIgcHJvY2Vzc29yIHdpbGwgc3VwcG9ydCBWQTUyCj4gb3IgVkE1
NiwgdGhlbiB3ZSBjYW4gbW92ZSB0aGUgZGlyZWN0IG1hcCB0byB0aGUgcGFnZSB0YWJsZSBtYXBw
ZWQKPiBhcmVhLgo+IAo+IEN1cnJlbnQgc2V0X2RpcmVjdF9tYXBfKiBBUEkgbmVlZG4ndCBjaGFu
Z2UsIGluIGZ1dHVyZSB0aGUgZGlyZWN0IG1hcAo+IHdpbGwgYmUgYWJvdmUgdm1fbWFwX2Jhc2Uu
CgpZZWFoLCB3aXRoIHRoZSBkaXJlY3QgbWFwIGFib3ZlIHZtX21hcF9iYXNlICBpdCBtYWtlcyBz
ZW5zZSA6KQoKSSdtIGdvaW5nIHRvIGRyb3AgdGhpcyBwYXRjaCBmcm9tIHRoZSBuZXh0IHZlcnNp
b24gb2YgY29udmVyc2lvbiBvZgpsb29uZ2FyY2ggdG8gdGhlIGdlbmVyaWMgY29yZS4KCj4gSHVh
Y2FpCgotLSAKU2luY2VyZWx5IHlvdXJzLApNaWtlLgoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJp
c2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1h
bi9saXN0aW5mby9saW51eC1yaXNjdgo=
