Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 255EC606A322
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 16:10:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xk7OtSQ0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AakGL98x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ocGAFolyCqIl7QfjfKuEVMsKRvBzLCsTe+ineL5H5qQ=; b=xk7OtSQ0PdM1PNtxdGg+MsuZyK
	+6VMwLhFlNzhF2dtTrJJRkIB6fRKJFzAUFKbnTjR+Oxs65SrUAsB8O1Xd3jhSZYoRzS4tFwR9ZA3j
	Gmc4Y+XHaQua52UgZTk8iJZAukL/Js+9J2Tr2osY/0wWRpoLhNo9mrubfdEJQChkgptjucgENFlb1
	OHgy/QJ5PpZQPA5pG5Nd+i/a6yt6mQFqjnYd4+DEFQGGKIpJ3kMEOIH45FttjHm+IDFqPy7vnDgxo
	w1CGjMY848mk25+5VVFYNsMSKwDEStqX7We9s9b0G9NX4gCvyZClDQsraBeOi1xwN5tH/JL7SgXF7
	EWRdz8Jg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmuz-0000000C6Yw-13vE;
	Wed, 02 Dec 2026 16:10:53 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmux-0000000C6Xw-19nm;
	Wed, 02 Dec 2026 16:10:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B758A4137F;
	Wed,  2 Dec 2026 16:10:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 049141F00893;
	Wed,  2 Dec 2026 16:10:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796227850;
	bh=oiaL6pDTrrdUeXMPpKwh0B6lc3q5B4pebz/X3ZBBRKs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=AakGL98xGF+w8QmFS+Vzqx3f1MWVJL7/57i5OwfJf3AOEUtKo3uB4YRNHaDJzcr2J
	 aOGIpEvGWh86ARzXOuyPgqqKS11Mf6KMZekxzTxaGn/fOdq0Q+Ih/rTrnG47Am4wBX
	 0eneGi739ZCMEW8U8Cb+z5Bvlr0Mq11UO42YO1OGOw4WlEQf2J1wzHohwuIoPQIWBM
	 ZXFsKCcsCcnKszguiL+TXSHsVsUwKKGI8X6NVlCy86hkx+fbfOIbuDhsQxk9bosUEY
	 bZpqMH+qaNAW/N8BrJloLyNf/9ORZlsi0usjazJFLukdFUIENgofy0Y7vfha68ryWg
	 imS2TwC4/Yaiw==
Message-ID: <aefad044-af59-4c91-8b38-89237392ef64@kernel.org>
Date: Wed, 2 Dec 2026 17:10:38 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 12/12] uaccess: Refuse and warn on unchecked user
 accesses without an mm
To: James Houghton <jthoughton@google.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>, Arnd Bergmann <arnd@arndb.de>
Cc: Sean Christopherson <seanjc@google.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>,
 Jens Axboe <axboe@kernel.dk>, David Hildenbrand <david@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org, Catalin Marinas <catalin.marinas@arm.com>,
 Will Deacon <will@kernel.org>, Paul Walmsley <pjw@kernel.org>,
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
 Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>,
 Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>,
 Simon Schuster <schuster.simon@siemens-energy.com>,
 David Sterba <dsterba@suse.com>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>,
 Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>,
 Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Steven Rostedt <rostedt@goodmis.org>,
 Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org,
 linux-arch@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org,
 bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-riscv@lists.infradead.org, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-13-jthoughton@google.com>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <20261202023920.595207-13-jthoughton@google.com>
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CgpMZSAwMi8xMi8yMDI2IMOgIDAzOjM5LCBKYW1lcyBIb3VnaHRvbiBhIMOpY3JpdMKgOgo+IF9f
Y29weV97ZnJvbSx0b31fdXNlcigpIGFuZCBfX2NvcHlfe2Zyb20sdG99X3VzZXJfaW5hdG9taWMo
KSBkb24ndCBjYWxsCj4gYWNjZXNzX29rKCk6IHRoZXkgcmVseSBvbiB0aGUgY2FsbGVyIGhhdmlu
ZyBjYWxsZWQgaXQgZWFybGllci4gVGhhdAo+IGVhcmxpZXIgY2hlY2sgbWF5IGhhdmUgaGFwcGVu
ZWQgaW4gYSBkaWZmZXJlbnQgY29udGV4dCwgZS5nLiBLVk0gY2hlY2tzCj4gYSBndWVzdCdzIG1l
bW9yeSBzbG90cyB3aGVuIHRoZXkgYXJlIHNldCB1cCwgYW5kIHRoZW4gYWNjZXNzZXMgdGhlbQo+
IHRocm91Z2ggX19jb3B5X3tmcm9tLHRvfV91c2VyKCkgZnJvbSB3aGljaGV2ZXIgdGFzayBoYXBw
ZW5zIHRvIHJ1biB0aGUKPiB2Q1BVLCBvciB0byB0ZWFyIGRvd24gdGhlIFZNLiBTbyB0aGUgY2hl
Y2sgaW4gYWNjZXNzX29rKCkgZG9lc24ndCBjb3Zlcgo+IHRoZXNlIGFjY2Vzc2VzLgo+IAo+IEFk
ZCB1YWNjZXNzX3Nob3VsZF9mYWlsKCksIHdoaWNoIGNvbWJpbmVzIHRoZSBOVUxMIGN1cnJlbnQt
Pm1tIGNoZWNrCj4gd2l0aCB0aGUgZXhpc3Rpbmcgc2hvdWxkX2ZhaWxfdXNlcmNvcHkoKSBmYXVs
dCBpbmplY3Rpb24sIGFuZCB1c2UgaXQgaW4KPiBwbGFjZSBvZiBzaG91bGRfZmFpbF91c2VyY29w
eSgpIGluIF9fY29weV97ZnJvbSx0b31fdXNlcigpIGFuZAo+IF9fY29weV90b191c2VyX2luYXRv
bWljKCkuIF9fY29weV9mcm9tX3VzZXJfaW5hdG9taWMoKSBuZXZlciBjYWxsZWQKPiBzaG91bGRf
ZmFpbF91c2VyY29weSgpLCBzbyBvbmx5IGFkZCB0aGUgTlVMTCBtbSBjaGVjayB0aGVyZSwgcmF0
aGVyIHRoYW4KPiBzdGFydCBpbmplY3RpbmcgZmFpbHVyZXMgdGhhdCBzb21lIG9mIGl0cyBjYWxs
ZXJzIGRvbid0IGV4cGVjdCwgZS5nLgo+IF9fd3BfcGFnZV9jb3B5X3VzZXIoKSB3YXJucyBpZiB0
aGUgY29weSBmYWlscyB0d2ljZS4KPiAKCkluc3RlYWQsIHNob3VsZG4ndCB3ZSB0cnkgdG8gZ2V0
IHJpZCBvZiB0aGlzIHVuY2hlY2tlZCB1c2VyIGFjY2Vzc2VzIApjb21wbGV0ZWx5ID8gTGludXMg
c3RhcnRlZCBhbHJlYWR5IHRvIHRyeSBhbmQgZ2V0IHJpZCBvZiBfX2dldF91c2VyKCkgCmFuZCBf
X3B1dF91c2VyKCkgY29tcGxldGVseS4gU2hvdWxkbid0IHdlIGNvbnRpbnVlIGluIHRoYXQgZGly
ZWN0aW9uID8KCkNocmlzdG9waGUKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5p
bmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8v
bGludXgtcmlzY3YK
