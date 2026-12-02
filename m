Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24EF6606A332
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 16:41:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fi8uXCB/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KquajAAM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lOLQ8qNoOFo8LtOX82tThdG6mUHdexHlfqnTD+p6xDs=; b=fi8uXCB/olmq28eqI9aa5NIr5O
	lL4dKfejNITpnY3G+tcpl8r4Am1AMrYf7eJywmRA/ypoZxVtbGvd22z+FPi9U9g4WimZzK2yuC48d
	N6hnSKI+nz7aFgiCKy9GsMnC8kB3U8DnIRnCZ1HIAfgUYedVuHSpzZW2XjaPW3geHmFqjNcsy2/yM
	mmpiqqLaJhJ4NtNOefTA/gLbScOZnValDskvM1hEn26ImnSN/tyeC2ZqWTQv8W2bI1payy0W95Q4S
	M9wFsjXe82QPT9kbFgmOAZToq7oQWLw7RjQJxtGLy4zrdqoYkjqJ1E90Yt+gRbzt6qVlFRcW+/YLj
	eAV5BknQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYnOX-0000000CF6C-0613;
	Wed, 02 Dec 2026 16:41:25 +0000
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYnOR-0000000CF5N-3d5Z
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 16:41:22 +0000
Received: by mail-ej1-x632.google.com with SMTP id a640c23a62f3a-c516a1623d0so1722246366b.2
        for <linux-riscv@lists.infradead.org>; Wed, 02 Dec 2026 08:41:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229678; cv=none;
        d=google.com; s=arc-20260327;
        b=l7n7nseleKdtqKsVWYHD2PxXVkl/XTICOv3ugRhgP7cQwBl7lAwyD36FIGDRgBJmGp
         6iys2WHwVIP+z6Y1blIoSCAbygVnEsEtD/g/VjB2uRzzQ1SaWvjW92tYRTh/Pgl+2IAh
         6FMRvofr9hhIQhdS9bBear4wcL41CPG8pARlOE7ZN6b3LoVFV2mSDGt+na+o/d8D8QWz
         qv2Tqx26DgSARw/wftk8V0uGeGgX7QdnJrExHUDvWMKxiEWjOw/oRCicIJgkGcaqombk
         g+5N5eyTeuk1zzdU5/6Us9sEmRpELsspVyI450u0/WCG+KTD8lzXsxn8U78kbq6W+6wu
         BcpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VkB/j9IY+KR8BTJRYWghtN0EmM7CnZaMkFclM35z97E=;
        fh=ywNqz7pGMVll3UWvaFu8m+jjGoNYjcbPQOxf0rwmqeM=;
        b=NsRXLWfOfMZ555kLGnx0yjpVEYpiWztxhwnbvxrybvREfUccjljQXgLEMW2zckwLgo
         DPrjdyv+FrmhQFw48yFrOUqkTYA/isku3kswxihZMup0H9R+wB1WJKkQW7IZpGiCw74/
         FfCq0xq4fyywyHAXFuwM93QYCD8alXW7rlrnps4Fu8HQva9jWHEPiHKVb5YsIxbvKdHf
         yDSLGwd3tXPjW88VlHNyzl+GYH8Ie//iiVyYIQDHzTu6jmdmW12ZYVnM6mQ82ZOdknhq
         rTzpTLFEmUkbkc4GkdNq+IFxl5tllRL1Fk+E4iNsELjNpK5tQvRhTYq2rUXBKKC+4sUH
         Pvjg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796229678; x=1796834478; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VkB/j9IY+KR8BTJRYWghtN0EmM7CnZaMkFclM35z97E=;
        b=KquajAAMT+J4+yoz4nrd50B6RKTxZ15SfOuxyV3izhgtwmT4+e0mqyvYetkQsVVAeS
         xmeopyAqse0SGNNs2AqNnW8EqfNMpYyaN3hgoFsxVjfwETm4l2JlSOSid/EE45xHECr3
         e2fIcveRY8T9lnusOFBJlrPQWtclDwtccFQtS4OdA4AE6LR1oQM4DsXl1SAzTGN9CGe/
         QSaO1r0Icg7StpOFL4xW9vNg+IObCP6zPi2SC29xU7Yfj6VwpjUUdjpGiSj9UtsF74Fi
         pE9LYvbNA8hXhfo2UyOb77luoJcdmqUmoAjcb7ZGc5tiX8rDN64IqQatRS4UP1ani3+G
         Ai4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229678; x=1796834478;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VkB/j9IY+KR8BTJRYWghtN0EmM7CnZaMkFclM35z97E=;
        b=2W6bBiBDBK0jk6Rg+i/Hl0uWBFU0Abp6iKe0mlOb4/G+xJY2EznHRG6+J/MKHGePdw
         KypXRkLfDgxM4R6PJjpwv/XRbkaVil34mn7/mX4Rp81XVEfwr+udY/OkHfNxvk/Y/P7C
         HNaopiLcjdib6EKoXYrjsBIjFCy21XfU5teX2kmmAlmba2DJLMood309e4O8iLDmrYE/
         8vF80cxRzgWQqvhC7BsTvxxmk0NCXHjhF4s/DFSJAH41gjrZLwF6Kez14AKY2OFn3G7Y
         iDep1+BNPme2whGl5cZh7rE0DwEWp3HcDY4Z/QMFe0SfM+skLlExYGn+vVXB0J2JvBys
         tjWA==
X-Forwarded-Encrypted: i=1; AL+hErHidrKbpiIr3t9Ks9EHYpAeGwqJDzhVdce/tbZRJZWfVRfIjow7LJYdX/SXZ5yKD8AlaJhlt1pU1rzwUA==@lists.infradead.org
X-Gm-Message-State: APuU4Z+4tufm7RHxZHpgSNbRAzigpvxgkkfRf2yXUE4TqYCaGrvYjo0g
	Va4niUar+O6++lsTRazoRxPLpjQ871BNYBbiYXv8/I+yoNLiVNivK48o9IzkAwRrG6dp6sZ95ca
	UuOf+SCvXnB48kjfLdUsR2sWESklkXrr1u+dgLFGO
X-Gm-Gg: AZFdTZfG+uRl6Y3tth5PhkXuUpBijUNTjyUr3KxG+BdHA24wohRu1bd0QwxGwOLNQnb
	2RiQSXzAzISvJApxi8F+kQVJa4/veWLWzN8aDxQMzIOVXwZ/SyN96ATT/ncXwV+ymQDLedoK7tM
	yel9uNiITQhMNPzGTWzsH1eK38jWaKgkBv5YGFi5TgY3vcX02ttMgOQIe9IejZRCjzKYkifj7fb
	pU8l7VfMrqrF3nMHIHeo3E9PQq/2AIpmu017xJAe6rIliHka+OxWE+oQRnp6wq+v1z1OVoObj+v
	+TDeFc4svPu9D7lM8pGuiohtlhh4cFqVhx+gvEJM/343WcS7wsNpJQc7obdwNcEG0PRHJkGt4fb
	oMQFkLjqdLY8PazjWX5AW0GRMxIfBxiT1aj4b8mkb5BPjqOr24QxhlVsU2qZteVEID+coPIZKf9
	5ZI7GQBOoUJXfhNg09K+2LFaKeG6183dhQOV+Ra1D4Kz3co8XcYw+LI86/ybDyKBkWRtAG6VfXM
	GTWMYC4
X-Received: by 2002:a17:906:2b0c:b0:c51:22b1:e797 with SMTP id
 a640c23a62f3a-c513a5e20f4mr2738356966b.10.1796229677262; Wed, 02 Dec 2026
 08:41:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-7-jthoughton@google.com> <DN9Y8L5AIGLD.W827PTR0U1KG@gmail.com>
 <a611a1a5-e20f-4ff1-aeb1-520a307e6d30@app.fastmail.com>
In-Reply-To: <a611a1a5-e20f-4ff1-aeb1-520a307e6d30@app.fastmail.com>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:40:39 -0500
X-Gm-Features: Aa3M54qH3Ajv-WFQHf57TkKQIP6_G21Svxuu-7JqNiv_3bwvOqZ9hx-qfTPH_MA
Message-ID: <CADrL8HXNem+4wdiWfbMURp=wLwRaocEwX0PHNEo3ajgPzBkbew@mail.gmail.com>
Subject: Re: [PATCH v2 06/12] bpf: Don't read user memory without an mm in
 tracing helpers
To: Arnd Bergmann <arnd@arndb.de>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Sean Christopherson <seanjc@google.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	"David Hildenbrand (Red Hat)" <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	"schuster.simon@siemens-energy.com" <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	Linux-Arch <linux-arch@vger.kernel.org>, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_084120_092869_37E99905 
X-CRM114-Status: GOOD (  17.82  )
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCBEZWMgMiwgMjAyNiBhdCA4OjAy4oCvQU0gQXJuZCBCZXJnbWFubiA8YXJuZEBhcm5k
Yi5kZT4gd3JvdGU6Cj4KPiBPbiBXZWQsIERlYyAyLCAyMDI2LCBhdCAwNTowNywgQWxleGVpIFN0
YXJvdm9pdG92IHdyb3RlOgo+ID4gT24gVHVlLCBEZWMgMDEsIDIwMjYgYXQgMDY6MzkgUE0gSmFt
ZXMgSG91Z2h0b24gPGp0aG91Z2h0b25AZ29vZ2xlLmNvbT4gd3JvdGU6Cj4gPj4gKyAgICAvKgo+
ID4+ICsgICAgICogVHJhY2luZyBwcm9ncmFtcyBtYXkgcnVuIGluIGFueSBjb250ZXh0LCBpbmNs
dWRpbmcga2VybmVsIHRocmVhZHMKPiA+PiArICAgICAqIGFuZCBleGl0aW5nIHRhc2tzLCB3aGlj
aCBoYXZlIG5vIHVzZXIgbWVtb3J5IHRvIHJlYWQuIFRoYXQncyBub3QgYQo+ID4+ICsgICAgICog
a2VybmVsIGJ1Zywgc28gZmFpbCBiZWZvcmUgdGhlIHVzZXIgY29weSBoZWxwZXJzIHdhcm4gYWJv
dXQgaXQuCj4gPj4gKyAgICAgKi8KPiA+PiArICAgIGlmICh1bmxpa2VseSghY3VycmVudC0+bW0p
KQo+ID4+ICsgICAgICAgICAgICByZXQgPSAtRUZBVUxUOwo+ID4+ICsgICAgZWxzZQo+ID4+ICsg
ICAgICAgICAgICByZXQgPSBjb3B5X2Zyb21fdXNlcl9ub2ZhdWx0KGRzdCwgdW5zYWZlX3B0ciwg
c2l6ZSk7Cj4gPgo+ID4gVGhlIG5vZmF1bHQgaGVscGVycyBleGlzdCBmb3IgY2FsbGVycyB0aGF0
IHJ1biBpbiBhbnkgY29udGV4dC4KPiA+IHYxIGhhZCB0aGUgY2hlY2sgaW5zaWRlIHRoZSBoZWxw
ZXJzLiBUaGF0IHdhcyB0aGUgcmlnaHQgcGxhY2UuCj4gPiBOYWNrIHRvIHYyLgo+Cj4gTG9va2lu
ZyB0aHJvdWdoIGl0IGFsbCBhZ2FpbiwgSSBhZ3JlZSB3aXRoIHRoaXMgbm93LCBhcyBpdCBzaW1w
bGlmaWVzCj4gdGhlIHJ1bGVzLiBJZiB7Y29weV9mcm9tLHN0cm5jcHlfZnJvbSxzdHJubGVufV91
c2VyX25vZmF1bHQoKQo+IHNpbGVudGx5IGZhaWwgb24gIWN1cnJlbnQtPm1tLCBhIGNvdXBsZSBv
ZiBwYXRjaGVzIGluIHRoaXMgc2VyaWVzCj4gYXJlIG5vIGxvbmdlciBuZWVkZWQsIGFuZCBKYW1l
cyBoYXMgY2hlY2tlZCB0aGUgcmVtYWluaW5nIHVzZXJzCj4gZm9yIGNvcnJlY3RuZXNzLgoKVGhh
bmtzIEFsZXhlaSwgQXJuZC4gSSdtIGhhcHB5IHRvIGdvIGJhY2sgdG8gaG93IHYxIGRpZCBpdCAo
c28gd2UgY2FuCmRyb3AgcGF0Y2hlcyA2LTgpLiBIZXJlJ3MgYSBXSVAgb2YgdjMgaWYgeW91IHdh
bnQgdG8gdGFrZSBhIGxvb2sgWzFdLgoKWzFdIGh0dHBzOi8vZ2l0aHViLmNvbS80OGNhL2xpbnV4
IHVhY2Nlc3MtdjMtd2lwCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpsaW51eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFk
ZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4
LXJpc2N2Cg==
