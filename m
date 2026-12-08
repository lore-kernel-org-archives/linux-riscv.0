Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFACE606A330
	for <linux-riscv@archiver.kernel.org>; Tue,  8 Dec 2026 09:42:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w5Dfkl9B;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EpAzVSqR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=54w5s1lxNt4jcnfDHRCU5N1mEEdhxk4klvyqMZxg5ig=; b=w5Dfkl9B+l6dMp/bBS3Ijsr00O
	IQxiibxP8UiK9HqkgwmZuNe3vcuD6kWtgizxaiPERSE0Nnlj3LGy3p0nn1bQNwE0WinKWaXhFnupC
	GVR3jPma9/PDZ98HpkjO3tJncgOVj+1Qg+cQ0q++WjAI2S16P9gRz0gPToCfOgS6hcGay9+vW7fik
	wVpQtA/vI8PrkkYJr5gSYWnAUhYgQqlCy6t3LMsx+fLIKzzWZTgiB09l2jkxwoAOXSPCZDK1AFNeA
	UYzjcM3raxNM4Q0OdaZ3ucrS6gw3okE1WDr7VgTtw7kwU2jaVNNb5djlmfhdi9caVlLoCiOmgfS2U
	XUpoVjQw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xariY-00000008eAF-42mJ;
	Tue, 08 Dec 2026 09:42:38 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xariY-00000008e9a-0Whn
	for linux-riscv@lists.infradead.org;
	Tue, 08 Dec 2026 09:42:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 26EA760D65;
	Tue,  8 Dec 2026 09:42:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 505B91F00A06;
	Tue,  8 Dec 2026 09:42:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796722956;
	bh=qaMXVJF5L4QSdmHICzu+N5aoYomGNbNyGxYSVuQkJWc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EpAzVSqRHRi/KA9UrvnIlG7v0Xu9+yRduCgxWHoEH7Kc/H6P8iVNBxCMNI3Q5UNhh
	 YH6eossIV1zUSBe9HViqcrtUygAQB/PUJZg3rNBa3WoO76IGda9A5c+uhrw1ab/WKW
	 sBCXvVGybfsfaDRyDLWC/nDfex8MbaWuFPPJBQAnOw6WxlaUi5+29dbRG0voIxE9tt
	 qtTwWUmBUdvLcJgsjFXMh7/OmLtPLhIxO2TAStDIfJ6mEc+3jfROkTmRo7sSrXuBpg
	 t/R/GRGalnWB2V+tJHMWI7LYg6RwKdkRsA4kgPRwa93YsGfzTopf47rdW9XPDa0VFG
	 LIHFHBECLwPrA==
Date: Tue, 8 Dec 2026 09:42:28 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Nick Desaulniers <ndesaulniers@google.com>
Cc: David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Suren Baghdasaryan <surenb@google.com>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Nathan Chancellor <nathan@kernel.org>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Peter Xu <peterx@redhat.com>, linux-mm@kvack.org, 
	linux-riscv@lists.infradead.org, llvm@lists.linux.dev, 
	Andrii Nakryiko <andrii.nakryiko@gmail.com>
Subject: Re: [PATCH 1/2] mm/vma: fix mk_vma_flags() failing to constant-fold
Message-ID: <axfPeEoRWCmwMRpN@gremlin>
References: <20261207-fix-gcc-vma-flags-folding-v1-0-fe21254695c2@kernel.org>
 <20261207-fix-gcc-vma-flags-folding-v1-1-fe21254695c2@kernel.org>
 <CAKwvOd=4jkM46z+=xG2g8XRjq+au3eUuyX-__2hvRsqBOK5bXw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAKwvOd=4jkM46z+=xG2g8XRjq+au3eUuyX-__2hvRsqBOK5bXw@mail.gmail.com>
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
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCBEZWMgMDcsIDIwMjYgYXQgMDE6NDI6MThQTSAtMDgwMCwgTmljayBEZXNhdWxuaWVy
cyB3cm90ZToKPiBPbiBNb24sIERlYyA3LCAyMDI2IGF0IDEyOjE04oCvUE0gTG9yZW56byBTdG9h
a2VzIChBUk0pIDxsanNAa2VybmVsLm9yZz4gd3JvdGU6Cj4gPiBkaWZmIC0tZ2l0IGEvaW5jbHVk
ZS9saW51eC9tbS5oIGIvaW5jbHVkZS9saW51eC9tbS5oCj4gPiBpbmRleCAzODI2ZTUxYjFiYzUu
LmQwYjMwNGU2OWJjMyAxMDA2NDQKPiA+IC0tLSBhL2luY2x1ZGUvbGludXgvbW0uaAo+ID4gKysr
IGIvaW5jbHVkZS9saW51eC9tbS5oCj4gPiBAQCAtMzksNiArMzksNyBAQAo+ID4gICNpbmNsdWRl
IDxsaW51eC9pb21tdS1kZWJ1Zy1wYWdlYWxsb2MuaD4KPiA+ICAjaW5jbHVkZSA8bGludXgva2Nz
YW4tY2hlY2tzLmg+Cj4gPiAgI2luY2x1ZGUgPGxpbnV4L3ZtZW1tYXAtb3B0aW1pemF0aW9uLmg+
Cj4gPiArI2luY2x1ZGUgPGxpbnV4L3Vucm9sbC5oPgo+ID4KPiA+ICBzdHJ1Y3QgbWVtcG9saWN5
Owo+ID4gIHN0cnVjdCBhbm9uX3ZtYTsKPiA+IEBAIC0xMDM0LDcgKzEwMzUsOCBAQCBzdGF0aWMg
X19hbHdheXNfaW5saW5lIHZvaWQgdm1hX2ZsYWdzX3NldF9mbGFnKHZtYV9mbGFnc190ICpmbGFn
cywKPiA+ICB7Cj4gPiAgICAgICAgIHVuc2lnbmVkIGxvbmcgKmJpdG1hcCA9IGZsYWdzLT5fX3Zt
YV9mbGFnczsKPiA+Cj4gPiAtICAgICAgIF9fc2V0X2JpdCgoX19mb3JjZSBpbnQpYml0LCBiaXRt
YXApOwo+ID4gKyAgICAgICAvKiB4ODYgYXJjaF9fX3NldF9iaXQoKSBpcyBpbmxpbmUgYXNtLCBw
cmV2ZW50aW5nIGNvbnN0YW50LWZvbGRpbmcuICovCj4KPiBeIGl0J3MgcGVyaGFwcyB3b3J0aCBm
aXhpbmcgdGhhdC4gV2UndmUgaGFkIGlzc3VlcyBpbiB0aGUgcGFzdCB3aGVyZQo+IGtlcm5lbCBk
ZXZzIHRob3VnaHQgIkkgbmVlZCB0byBnbyBmYXN0LCBpbmxpbmUgYXNtIGlzIHRoZSByaWdodCB0
b29sISIKPiB0aGVuIHBlc3NpbWl6ZWQgY29uc3RhbnQgZm9sZGluZyBhdCBjb21waWxlIHRpbWUg
KExPTCkuICBXZSd2ZSBoYWQKPiBmaXhlcyBmb3IgdGhhdCBpbiB0aGUgcGFzdCAodGhleSB1c3Vh
bGx5IGludm9sdmUgX19idWlsdGluX2NvbnN0YW50X3AuCj4gU29tZXRoaW5nIGxpa2UKPgo+IHZv
aWQgZm9vIChpbnQgYmFyKToKPiAgIGlmIF9fYnVpbHRpbl9jb25zdGFudF9wKGJhcik6Cj4gICAg
IC8vIHN0cmFpZ2h0Zm9yd2FyZCBjIGNvZGUKPiAgIGVsc2U6Cj4gICAgIC8vIGlubGluZSBhc20K
ClRoaXMgZG9lcyBmaXggdGhhdCwgYW5kIEkgZG9uJ3QgdGhpbmsgaXQncyByZWFsbHkgd29ydGgg
YWRkaW5nIGFkZGl0aW9uYWwKY29tcGxleGl0eSBoZXJlIGp1c3QgdG8gb3B0aW1pc2UgYW4gdW51
c3VhbCBydW50aW1lIGVkZ2UgY2FzZS4KCldoYXQgd2UgYWN0dWFsbHkgY2FyZSBhYm91dCBpcyBj
b25zdGFudC1mb2xkaW5nLCBhbmQgdXNpbmcgZ2VuZXJpY19fc2V0X2JpdCgpCnJlc29sdmVzIHRo
ZSBpc3N1ZS4KCi0tCkNoZWVycywgTG9yZW56bwoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2
QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9s
aXN0aW5mby9saW51eC1yaXNjdgo=
