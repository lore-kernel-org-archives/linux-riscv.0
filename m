Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F85F606A329
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 16:06:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wLzMj0lT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hWp/7PUF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xDvGQOEoRTEdcRmpyv5pe1NGd53n7Vt1+AIL0QqqFxM=; b=wLzMj0lTXEK3z5QIPhDv6/o7Vd
	11svLhAy8ZGfSIpewcc700bCGZNq5wERwwu/uEVQEdih0hcY3zGkCiA/5bMW0edEqND/923nTMkSU
	A4MFwr+TCKD6l+mhO0GVtPPyhW85/fXCm7PRYs1uI3xJrx3woMExhZM0ThBkhXtcjfzRtkM2GAeVc
	8FoJSUVKxXOeC9FDaSsj8hpC6lyDffRUtgygn6Ed18PtM2cIhDucbPkwF2Dbu3ww+B7mrqncmcBHe
	KUU41qklVhlDGJd6O3R38JgP3hFc5aYoCxjGJyXvekeb4yD1P4PflksqYjhCLJTe6mtz6vgPIO8El
	70rBBA+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmr2-0000000C5tB-31en;
	Wed, 02 Dec 2026 16:06:48 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmqz-0000000C5r7-2djy;
	Wed, 02 Dec 2026 16:06:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9FE3B61285;
	Wed,  2 Dec 2026 16:06:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6484F1F00896;
	Wed,  2 Dec 2026 16:06:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796227604;
	bh=d6UFakdXganQDtJe83SFYjvbBNrcBBcnp5XxIkXwk0Q=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=hWp/7PUFtg6BHZ65SUbT4bOKeDRyd/1EcMeHjUJg6VPgjn4Sg/dRY1CuOlgbnWzpm
	 NaXUUtBvtUHoHwDKR3wdPeRNvA7csSf+FQGStIaPpzIv+PYPOIOzOjM9E8AF4dVykS
	 E6ejfL2h5yDVTLdeYIE0L2DndozTpD6pxA7FKjj6F3kE44G2FhUriUUKwrFaeFCEyg
	 rMoDIV/0ZqOrjDeGdrJE8PCWzvd9QmpHSF/Owp0X0IXx1AHt7yU2c+QtSdrqdGwNsT
	 ZByJh8k2bXq+2dDxM8mJNqHgJ6igcfhDA3diHYA+z3XaZEYr8T4v9PWJ2vP3oRKF/N
	 hfYkYin5eVRlA==
Message-ID: <a62ed9dd-743f-46e7-a7f5-05ba1ddc23b5@kernel.org>
Date: Wed, 2 Dec 2026 17:06:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 00/12] uaccess: Refuse and warn on user accesses when
 current->mm is NULL
To: Dave Hansen <dave.hansen@intel.com>,
 James Houghton <jthoughton@google.com>,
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
 <ee6d6795-0966-4349-b982-76c10f6b94d6@kernel.org>
 <b7a920dc-a150-468b-bee1-1c2c22dd75c5@intel.com>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <b7a920dc-a150-468b-bee1-1c2c22dd75c5@intel.com>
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

CgpMZSAwMi8xMi8yMDI2IMOgIDE2OjI0LCBEYXZlIEhhbnNlbiBhIMOpY3JpdMKgOgo+IE9uIDEy
LzIvMjYgMDc6MDQsIENocmlzdG9waGUgTGVyb3kgKENTIEdST1VQKSB3cm90ZToKPj4gQWxzbyBh
Ym91dCB0aGUgbWFza2VkIHVzZXIgYWNjZXNzIHBhdGgsIHRoZSBwcmluY2lwbGUgb2YgdGhhdCBw
YXRoIGlzIHRvCj4+IGJlIGJyYW5jaC1sZXNzLCB0aGUgd2hvbGUgcHVycG9zZSB3YXMgdGhlIHJl
bW92ZSB0aGUgdGVzdC9icmFuY2ggZnJvbQo+PiBhY2Nlc3Nfb2soKS4gV2l0aCB5b3VyIG5ldyBj
aGVjayBpdCBpcyBub3QgYW55bW9yZSBicmFuY2gtbGVzcwo+IAo+IEJyYW5jaGVzIHRoZW1zZWx2
ZXMgYXJlIE9LLiBUaGUgcHJvYmxlbSBicmFuY2hlcyBhcmUgYXJvdW5kIGFjY2Vzcwo+IGNoZWNr
cyBiZWNhdXNlIHRoZXkgcG90ZW50aWFsbHkgYWxsb3cgdHJhbnNpZW50IGV4ZWN1dGlvbiBwYXRo
cyB0byBza2lwCj4gdGhlIGNoZWNraW5nLgo+IAo+IEluIHRoaXMgY2FzZSwgdGhlIG5ldyBjaGVj
ayBmb3JjZXMgYSByZXR1cm4gYmVmb3JlIGFueSBhY2Nlc3NlcyBoYXBwZW4KPiBvciBhbnkgYm91
bmRzIGNoZWNrcyBhcmUgZG9uZS4gSWYgdGhlIG5ldyBjaGVjayB3YXMgaW5jb3JyZWN0bHkKPiBz
cGVjdWxhdGVkLCB3ZSdkIGp1c3QgaGF2ZSB0cmFuc2llbnQgZXhlY3V0aW9uIGRvaW5nIHdoYXQg
dGhlCj4gKmFyY2hpdGVjdHVyYWwqIHBhdGggaXMgYWxsb3dlZCB0byBkbyB0b2RheS4KPiAKPiBJ
IF90aGlua18gdGhhdCdzIE9LLCBhdCBsZWFzdCBmcm9tIGEgc3BlY3RyZSB2MSBwZXJzcGVjdGl2
ZS4gQnV0IGl0Cj4gY291bGQgZGVmaW5pdGVseSB1c2Ugc29tZSBtb3JlIGV5ZWJhbGxzIG9uIGl0
LgoKVGhhbmtzIGZvciB0aGUgZXhwbGFuYXRpb24uCgo+IAo+IEkgZG8gYWdyZWUgd2l0aCB5b3Ug
YWJvdXQgdGhlIGNvZGUgc2l6ZSBjb25jZXJucy4KPiAKCkJlaGluZCB0aGUgY29kZSBzaXplLCBt
eSB3b3JyeSBpcyB0aGF0IGZvciBhIHNpbXBsZSBnZXRfdXNlcigpIHdpdGggaXMgCm1vcmUgb3Ig
bGVzcyBhIHNpbXBsZSBtZW1vcnkgcmVhZCwgd2UgZW5kIHVwIHdpdGggMyBtZW1vcnkgcmVhZHMg
YmVjYXVzZSAKd2UgZmlyc3QgbmVlZCB0byByZWFkIHBhY2EtPl9fY3VycmVudCwgdGhlbiBwYWNh
LT5fX2N1cnJlbnQtPm1tCgpPdGhlciBwb2ludCwgaXMgY3VycmVudC0+bW0gPT0gTlVMTCB0aGUg
b25seSBwcm9ibGVtYXRpYyBzaXR1YXRpb24gPyBObyAKcmlzayB0byBoYXZlIC0+bW0gbm90IE5V
TEwgeWV0IG5vdCB0aGUgcmlnaHQgb25lID8gSXNuJ3QgaXQgdGhpcyB0aGF0IApoYWQgdG8gYmUg
Zml4ZWQgYnkgY29tbWl0IDI1MjA2OTRlNjA0OCAoIktWTTogUmVqZWN0IHVzZXIgYWNjZXNzZXMg
dG8gCmd1ZXN0IG1lbW9yeSBpZiBjdXJyZW50LT5tbSAhPSBrdm0tPm1tIikgPwoKQ2hyaXN0b3Bo
ZQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4
LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6
Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
