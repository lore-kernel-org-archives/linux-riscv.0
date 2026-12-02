Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11D33606A31A
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 07:27:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SAQrluso;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OcwOiD/u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=j711w+eIK0mr1TRiiqJGo4PnmykJJ66PA3tVIM+SUZc=; b=SAQrluso2KFTeTAymCQB9kTrll
	KmeebSi6uvWncca/JPO07Yr9xhsl1S+CMlcgJZ7//6p9GPx/2WMqbheQDpyxuqo+ox/HOKrGczdqO
	MHybN+M57OzUxmtQDbVSuKBV/rKB3ag36Dkq/+uB1xLLPivZ94eESwypv/i7fMimi41pGy6WN7hrM
	G979ErRG3ElGF3wR9jrsqXuW5eF/fiCJSZZy3VTlv7DJ+loiK1gBLYXSz81vaM0VVEJ6mtgO5cgkM
	zSBQbMwtRaC+8On44Cgqo5QTH6vN8ONa0QzAowuUMgPPxdO6qLG3A3oRkCrGwTI+ZBfC8aOTTpkQF
	2E4QKL+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYejr-0000000AVIv-0nMo;
	Wed, 02 Dec 2026 07:26:51 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYejq-0000000AVIc-0c3n;
	Wed, 02 Dec 2026 07:26:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 237B940EAE;
	Wed,  2 Dec 2026 07:26:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FF201F000C1;
	Wed,  2 Dec 2026 07:26:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796196409;
	bh=giQ2/CIzZrWkAXSnq7RtoKJUh24ugGTMdfD/pmXnEBQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OcwOiD/ub5MzaTRSolKWSptoQ91kQ4MDFcIKo4RCFyYnj63QJS7NhvLaoTN94opEq
	 rW/PWP12iR8Ops7OHok5woUfq4ZaWQ1/c6wI/IEaLvrJ3Xkr1T359oAGem1yxu519o
	 eSAtTUk/DY3ObAIijV6g1dRRHFPGB5SES3veEMvSViiTPth16QBrN6Xa9VYHKTcKWL
	 UhRIYXzFCaAd58PDKkSRZDSuWp/9V1LTAzFaxIqheZjb+r9q64P+UeiYsy0xldgGSB
	 TBMuzB9TI1mf0PBR0Dtg+yG8Emb6iQB8zFc/WCbSdQ74Rv/aUE3iFAvyufq+/WuWgz
	 FFB7qNPUYRhsQ==
Date: Wed, 2 Dec 2026 09:26:34 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Yang Shi <shy828301@gmail.com>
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
	Heiko Carstens <hca@linux.ibm.com>,
	Huacai Chen <chenhuacai@kernel.org>, Ingo Molnar <mingo@kernel.org>,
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
Subject: Re: [PATCH RFC v2 52/54] arm64: count the mappings of the linear map
Message-ID: <aw_IKkVwJwFIc5gv@kernel.org>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
 <20261126-generic-set-memory-v0-1-v2-52-723f1e33c3d8@kernel.org>
 <CAHbLzkqTxentkVauiGVb=dJza9rQU9vVdzAJz12=9MZMyQrFog@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAHbLzkqTxentkVauiGVb=dJza9rQU9vVdzAJz12=9MZMyQrFog@mail.gmail.com>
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgWWFuZywKCk9uIFR1ZSwgRGVjIDAxLCAyMDI2IGF0IDEyOjQzOjQ0UE0gLTA4MDAsIFlhbmcg
U2hpIHdyb3RlOgo+IE9uIFRodSwgTm92IDI2LCAyMDI2IGF0IDM6MjPigK9BTSBNaWtlIFJhcG9w
b3J0IChNaWNyb3NvZnQpCj4gPHJwcHRAa2VybmVsLm9yZz4gd3JvdGU6Cj4gPgo+ID4gVGhlIGNv
cmUga2VlcHMgYSBjb3VudGVyIG9mIHRoZSBkaXJlY3QgbWFwIGVudHJpZXMgYXQgZXZlcnkgcGFn
ZSB0YWJsZQo+ID4gbGV2ZWwuIEEgc3BsaXQgbW92ZXMgYW4gZW50cnkgdG8gdGhlIGxldmVsIGJl
bG93IGFuZCBjb3VudHMgYQo+ID4gZGlyZWN0X21hcF9sZXZlbDJfc3BsaXRzIG9yIGRpcmVjdF9t
YXBfbGV2ZWwzX3NwbGl0cyBldmVudCBpbiAvcHJvYy92bXN0YXQuCj4gPiBUaGUgY291bnRlcnMg
c3RhcnQgZnJvbSB3aGF0IHRoZSBhcmNoaXRlY3R1cmUgbWFwcGVkLgo+ID4KPiA+IGFybTY0IG5l
dmVyIGNvdW50cyBpdHMgbGluZWFyIG1hcCwgc28gdGhlIGNvcmUgZmluZHMgbm8gbGFyZ2UgcGFn
ZXMgdG8gdGFrZQo+ID4gYSBzcGxpdCBmcm9tLCBhbmQgdGhlIHNwbGl0IGV2ZW50cyBzdGF5IGF0
IHplcm8uCj4gPgo+ID4gQ291bnQgdGhlIGxpbmVhciBtYXAgd2hlbiBpdCBpcyBjcmVhdGVkIGF0
IGJvb3QgYW5kIG9uIG1lbW9yeSBob3RwbHVnLCBhbmQKPiA+IHdoZW4gbWVtb3J5IGlzIHJlbW92
ZWQuIG1hcF9tZW0oKSBtYXBzIHRoZSBrZXJuZWwgYWxpYXMgYW5kIHRoZSBLRkVOQ0UgcG9vbAo+
ID4gYmVmb3JlIGl0IG1hcHMgYWxsIG9mIG1lbW9yeSBvdmVyIHRoZW0sIHNvIG9ubHkgdGhlIGVu
dHJpZXMgdGhhdCB3ZXJlIGVtcHR5Cj4gPiBjb3VudC4gVGhlIHNwbGl0IG9mIHRoZSBsaW5lYXIg
bWFwIGF0IGJvb3QsIHdoZW4gbm90IGFsbCBDUFVzIHN1cHBvcnQKPiA+IEJCTUwzLCBieXBhc3Nl
cyB0aGUgY29yZSwgc28gY291bnQgaXRzIHNwbGl0cyBhcyB3ZWxsLgo+ID4KPiA+IFJlcG9ydCB0
aGUgY291bnRlcnMgaW4gL3Byb2MvbWVtaW5mby4KPiAKPiBIaSBNaWtlLAo+IAo+IEkgaGFkIGJl
ZW4gd29ya2luZyBvbiB0aGlzIGEgY291cGxlIG9mIG1vbnRocyBhZ28uIFBsZWFzZSByZWZlciB0
bwo+IHRoaXMgcGF0Y2g6IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2xpbnV4LWFybS1rZXJuZWwv
MjAyNjA2MDkyMTQyMDUuMTI2MDI3OS0xLXlhbmdAb3MuYW1wZXJlY29tcHV0aW5nLmNvbS8KPiAK
PiBUaGVyZSBhcmUgdGhyZWUgdHJpY2t5IHRoaW5ncyBmb3IgQVJNNjQgaWYgSSByZW1lbWJlciBj
b3JyZWN0bHkgKG15Cj4gbWVtb3J5IGlzIGEgbGl0dGxlIHZhZ3VlKToKPiAxLiBBUk02NCBzdXBw
b3J0cyBDT05UX1BURS9DT05UX1BNRCwgd2UgZG8gcHJlZmVyIHNob3cgdGhlIGNvdW50ZXJzCj4g
Zm9yIHRoZW0gdG9vLgoKWWVhaCwgbWFrZXMgc2Vuc2UuCgo+IDIuIE1lbW9yeSBob3R1bnBsdWcu
IFRoZSBjdXJyZW50IG1lbW9yeSBob3R1bnBsdWcgY29kZSBkb2Vzbid0IGhhbmRsZQo+IENPTlRf
UFRFL0NPTlRfUE1EIGJlY2F1c2UgaXQgaXMgdW5uZWNlc3NhcnkgaWYgd2UgZG9uJ3QgbmVlZCB0
byBjb3VudAo+IHRoZSBkaXJlY3QgbWFwcGluZyBlbnRyaWVzLgoKSSdsbCB0YWtlIGEgbG9vayBh
dCBtZW1vcnkgaG90cGx1ZyBmb3IgdGhlIG5leHQgdmVyc2lvbi4gCgo+IDMuIExvY2tpbmcuIElJ
UkMsIHg4NiBwcm90ZWN0cyB0aGUgY291bnRlcnMgdXBkYXRlIHdpdGggcGdkX2xvY2suCj4gSUlV
QywgQVJNNjQgc2hvdWxkIG5lZWQgc3VjaCBhIGxvY2sgdG9vLgoKSXQgZG9lc24ndCBhZnRlciBw
YXRjaCAxMyBpbiB0aGlzIHNlcmllcyA6KQpUaGUgY291bnRlcnMgYXJlIGF0b21pYywgbGlrZSBp
biBzMzkwIHRvZGF5LgogCj4gQW55d2F5IEkgZG9uJ3QgdGhpbmsgSSdtIGdvaW5nIHRvIGhhdmUg
dGltZSB0byB3b3JrIG9uIHRoaXMuIFNvIHBsZWFzZQo+IGZlZWwgZnJlZSB0byB0YWtlIHRoZSBw
YXRjaC4KClRoYW5rcyEKIAo+IFRoYW5rcywKPiBZYW5nCgotLSAKU2luY2VyZWx5IHlvdXJzLApN
aWtlLgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGlu
dXgtcmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0
cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
