Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57F25606A333
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 13:06:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SVDCj3rw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xr06h3p+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eSg+Wc9BQXe/maxej9qdgJNtjm1XFIs4pbWVgcw6rBQ=; b=SVDCj3rwEIEoH18KlBZWPbA6IU
	piRwSNlSsvZlLGJpVfmsee2FCthSGZ4vI/REE1wBbLVt8DHxIFhec3u3O/svp1HkX+xb3qPqE+PgS
	EUmXdczOgsHY5D2BJpn4RQ+kkeIJE1vb0kYKB/C1FReSz4pPxeJ4ynzW8glQy88xKSkfd1wXS/voA
	Q6okQC6TIycetUvr1kzjGqLF64LhFMaMmDSN428v2G51rz+YbJ58QyU93JO02hpr3+eHqD43FTN5p
	SDrH4aop2vJv+0dh54EAaNCDefiWm/NN8BRnjxMbkFQBWXa4ce3riih/db9MakBCC/AZOpsNMltA5
	Jew/Rdbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYPv-00000005k50-04re;
	Mon, 07 Dec 2026 13:06:07 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYPt-00000005k4S-31OT;
	Mon, 07 Dec 2026 13:06:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 75D2E42A3B;
	Mon,  7 Dec 2026 13:06:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2200C1F00936;
	Mon,  7 Dec 2026 13:05:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648765;
	bh=jQ6tbfPTViDtqnb/fSQfktQMepggWJPxKfncFroc+3M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Xr06h3p+IUaqeEgKfHvgZOzLg5N0g0552IRIzBL1UrOjt3o7btqSLsO10nVdrG+MW
	 rzut/fnwHmFYUoOiGr9/4eqrbGNxCRuRsOmoPrTjY9lTyqf2ZB/Xk2+vpAM2QOdmHS
	 ZfurNVe0hm5dIK9vpBiC2ll44CaLLjhDuPFAXKkr4GlOWRPUYVUZl76AO9ERZUhPdV
	 matZnpReHVtmWypua3U31bzYqpbRazBoqP5+h3USErS5YlPdeO33b+nMgk2X6F9cQ/
	 7RtGsgAVIR7NahzrPuLs87tI1IN8CGllQHul7UQxNLrmwJooQbswHjSVY0ovJh2J2U
	 H0IKWuLljKWrw==
Date: Mon, 7 Dec 2026 15:05:51 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Dave Hansen <dave.hansen@intel.com>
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
Subject: Re: [PATCH RFC v2 00/54] arch, mm: create a generic
 set_memory/change_page_attr core
Message-ID: <axavL84eu2wEA5t1@kernel.org>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
 <4304e697-55f4-4676-aeb4-4c3cd742972b@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <4304e697-55f4-4676-aeb4-4c3cd742972b@intel.com>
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

T24gVHVlLCBEZWMgMDEsIDIwMjYgYXQgMDQ6MDk6NTVQTSAtMDgwMCwgRGF2ZSBIYW5zZW4gd3Jv
dGU6Cj4gT24gMTEvMjYvMjYgMDM6MTQsIE1pa2UgUmFwb3BvcnQgKE1pY3Jvc29mdCkgd3JvdGU6
Cj4gPiB4ODYncyBpbXBsZW1lbnRhdGlvbiBpcyB0aGUgbW9zdCB2ZXJzYXRpbGUgYW5kIG1vc3Qg
YmF0dGxlIHRlc3RlZCBhbmQgYXMKPiA+IHN1Y2ggaXQgaXMgdGhlIGJlc3QgYmFzZSBmb3IgdGhl
IGdlbmVyaWMgaW1wbGVtZW50YXRpb246IGl0IHByZXNlcnZlcyBsYXJnZQo+ID4gbWFwcGluZ3Mg
d2hlbiBpdCBjYW4sIGl0IHNwbGl0cyB3aGVuIGl0IG11c3QsIGl0IGhhbmRsZXMgdGhlIGRpcmVj
dCBtYXAKPiA+IGFsaWFzLCBpdCBzZXJpYWxpemVzIGFnYWluc3QgaXRzZWxmIGFuZCBpdCBzYW5p
dHkgY2hlY2tzIHRoZSByZXN1bHQuIFRoZQo+ID4gb3RoZXJzIGFyZSBjYXRjaGluZyB1cCBvbmUg
YnVnIGF0IGEgdGltZSDwn5iJCj4gCj4gVGhpcyBpcyBzbyBzYWQuIEl0J3Mgc3VjaCBhIG1lc3Mu
IDopCj4gCj4gVG8gYmUgaG9uZXN0LCBJIHdvbmRlciBpZiB3ZSBzaG91bGQganVzdCBzdGFydCBm
cmVzaC4gVXNlIHRoZSB4ODYKPiBpbXBsZW1lbnRhdGlvbiB0byBidWlsZCBhIG5pY2Ugc2V0IG9m
IGNvbXByZWhlbnNpdmUgdGVzdHMgYW5kIHRoZW4gdHJ5Cj4gdG8gYnVpbGQgYSBuZXcsIGdlbmVy
aWMgc2V0X21lbW9yeSBmcm9tIHNjcmF0Y2guCgpSZWdhcmRsZXNzIG9mIGhvdyB3ZSBkbyB0aGUg
Z2VuZXJpYyBjb3JlLCB0aGUgY2xlYW51cHMgc2V0IEkgc2VudCBlYXJsaWVyCgpodHRwczovL2xv
cmUua2VybmVsLm9yZy9sa21sLzIwMjYxMTEyLWZpeGVzLXg4Ni12MS0wLTc5MWFkYjhkNjY3MEBr
ZXJuZWwub3JnLwoKYW5kIHBhdGNoZXMgNi0xNCBpbiB0aGlzIHNldCBoYXZlIHZhbHVlIG9uIHRo
ZWlyIG93bi4gCgotLSAKU2luY2VyZWx5IHlvdXJzLApNaWtlLgoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGluZyBsaXN0Cmxp
bnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcv
bWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
