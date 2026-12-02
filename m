Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25044606A31A
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 07:52:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X/49RnW1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZNsVCOS/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rn8kbHIVReOKf/YqJRnvI3KiBFY/jVSfU6Ell0TSyfM=; b=X/49RnW1XM4b/1PZSjLe86nOs7
	VpX4RXx80UqfiE4bJA19AjZrzuLs41xwhDb6cTNOKn+TCZ4fsHDW55YvvWpmSzEH+W2wXMVjeT5T/
	Gv8RrYdNG/XWY2IdUiom83NLnxNEWtwUXGGAPbjJbLVIodac7RbiCE/VH8JiT3yU+Sea9GDBVHmre
	4rpxGRCuZo9UeIARpVVAqMMFU1uyKUXhAQEe8aONObiMSGhjv1O6u7ZYkBb7e6lWjSQHsT4aSNixU
	YJiNUxNbWw9ZyDliQ46jKiY05Kt1/e+CERXODDUk3CZT0XKDklGQp8/MKXVLUilpH136dzhm1Egl3
	4nb2Xumw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYf8t-0000000AZbA-3G66;
	Wed, 02 Dec 2026 07:52:43 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYf8q-0000000AZXh-2Ko2;
	Wed, 02 Dec 2026 07:52:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4F845442DD;
	Wed,  2 Dec 2026 07:52:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 143241F00893;
	Wed,  2 Dec 2026 07:52:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796197960;
	bh=J2Xjt9ceGbc1Gx9SgRmd4yunzXMlFEgBnlK+s6GL9h4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZNsVCOS/fMX6btbb7jdhV0ZkaVCiLg2zoaysohkKblSFMSO+O7yam334PwUX5K9pN
	 2Lb97kroOrCA1mMIqJnZdQZZubeCkHNEmtQdVeC1+3mfabjTrHzhN/pbDHVM95Dk7t
	 Pv1X/7q3ptX4NZp7o9js1tYp3sUmMN+2OhnKQa9DhPkZKWZzkAKxu2a7mTc0KlZERf
	 YBipdY/60wdQqBvzHnDzXKgNfUbdiyk/hmrwD7T04tKevgxCwfJrRRqcFutCV+KRc6
	 FSN7cgrzu0FX1q5HjZAW3RuQw/hvcspBF4qZS++5pvpKJ3H6zMN0n2AAdEJfePFk/o
	 saR7hPeSFKQdw==
Date: Wed, 2 Dec 2026 09:52:25 +0200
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
Message-ID: <aw_OOQY-VhmbsC1n@kernel.org>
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
aWMgc2V0X21lbW9yeSBmcm9tIHNjcmF0Y2guCiAKSSBoZXNpdGF0ZWQgYSBsb3QgYWJvdXQgaXQu
CgpJIHdlbnQgd2l0aCBwdWxsaW5nIHg4NiBpbXBsZW1lbnRhdGlvbiBpbnRvIHRoZSBjb3JlLCBh
cyByZmMgdjEgZGlkIGl0IGFuZAppdCB3YXMgZWFzaWVyIHRvIGNvbnRpbnVlIGZyb20gdGhlcmUg
OikKClRoaXMgd2F5IHdlIHN0YXJ0IGZyb20gc29tZXRoaW5nIHdlIGtub3cgYWxyZWFkeSB3b3Jr
cyBhbmQgaW4gYWJvdXQgNDAKc21hbGwoaXNoKSBzdGVwcyBtYWtlIGl0IGludG8gdGhlIGdlbmVy
aWMgY29yZS4gCgpBbHNvIGl0IHJlZHVjZXMgYW1vdW50IG9mIGNodXJuLCBhdCBsZWFzdCBpbiB4
ODYsIGFuZCBtYWtlcyBpdCBlYXNpZXIgdG8KcmV2aWV3IGZvciB0aGUgbW9zdCBwaWNreSB4ODYg
bWFpbnRhaW5lcnMgOy1QCgpPVE9ILCB0aGVyZSBzdGlsbCBnYXBzIGZyb20gd2hlcmUgd2Ugd2Fu
dCBzZXRfbWVtb3J5IHRvIGJlLCB0aGUgbW9zdAppbXBvcnRhbnQgaXMgdGhhdCBhIHNldF9tZW1v
cnkgY2FsbCBsZWF2ZXMgYSByYW5nZSB3aXRoIG1peGVkIHByb3RlY3Rpb25zCmlmIGl0IGZhaWxz
IG1pZHdheS4gV2l0aCBhIGZyZXNoIGNvcmUgd2UgY2FuIGRlYWwgd2l0aCBpdCBmcm9tIGRheSAx
LgoKU3RhcnRpbmcgZnJlc2ggc291bmRzIGdvb2QgdG8gbWUgYW5kIEkgc3VyZWx5IGNhbiBtYWtl
IHRoZSBuZXh0IHZlcnNpb24KdGhhdCB3YXkuCgotLSAKU2luY2VyZWx5IHlvdXJzLApNaWtlLgoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlz
Y3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xp
c3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
