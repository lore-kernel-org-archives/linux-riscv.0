Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D7E0606A31A
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 20:44:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I4LAhwOi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HdcsFlaz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IMNNLHp0iXsoQRqtNwxQ/xXXyQWEjnvatE72LcNZl5E=; b=I4LAhwOiFNw2GsBZ9E2h8uVt4u
	8lWoXsF3HzXW8IoSNRmLK+y6jpcQO+Cfo1DtU7WAGtkwBGjP4CIlQ+uVHNU7t5X47QMvIidoYqfHK
	+/UE5FfYOZpkJ8CcoN/bo7z4yeWJxR11yFgyuyD0BJ1g3ePP13jm6vO4mwjJAXxUcfQNgSytzu8yB
	k1ATDFjT3slMbTiIs+CTpXywX3cvxgxY25H+ucYSZhyi9Dh39uPNzhyZ0c1I66OcBLnWD+Isy+o4d
	x8RPVWyR1FMvpT84+6YChvvEXKNkCmZfxw+4iyqP8eqIlB56EYnSOKUWPJyuikkFhr+s/eGIphmhk
	brtb8TMQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUhm-00000009O4T-3zWT;
	Tue, 01 Dec 2026 20:44:02 +0000
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUhj-00000009O43-3CRY
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 20:44:01 +0000
Received: by mail-ej1-x631.google.com with SMTP id a640c23a62f3a-c5127c7abd5so1877800366b.3
        for <linux-riscv@lists.infradead.org>; Tue, 01 Dec 2026 12:43:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796157837; cv=none;
        d=google.com; s=arc-20260327;
        b=hT8O7RxqqgX0aLT8n2B45nKVV2Y6rBAym+pnqxrNbOM3a5NIjKF5VBUoBlCdzpC1pi
         YupeHenM1ZjmPn2epkmTH6jbMMJ6bZopMbz7FyNRB2a+i4kHyygRo/9Wwx/0m/UjV2+q
         XRZBVDvpNMxYN7bM9q1KpQT1wFPtvWpudUYWu2+dXuISuIB6YCpjINzfOxcbnYNeoR3S
         /OuNZ6zuT4c2oF2Az/C0bnrSn19QKFhXDlADmGCBPQCJATIOZzLWLiN8aEi0XzscGoSy
         kluYB4r6opvQTRUGurwzxoCcY1RriC2VoBK9EA61aRyrFlJ4ec0wR4UlG11VJCznTFye
         zwWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1XfcZOD7Bl3JWSISf1qWllpwr897bakFXACtGXV1dvk=;
        fh=AXgvGezLTdDSel8pO4PC5e2C0kMHwZDzuDBBeFyPIXc=;
        b=W/J2DE6lJJQ2erptRbbb2BKnXstfOV3wns4lEjDYgiR3AHGa4lmaUbu1+wKauyfKk1
         Ld4PU3ZImJeEegGZUeHAVasM7OHdqy2plxR0+CI5eA4Rv/7Y8B6N2P7wzCpPf9b3Rw3T
         QN3fH1IOP/j7x0uxbyMySci+MSjBRWolZMUydKPEB+2kxkou2eQ9nfHk8zcYWcsWoZFk
         h1niyr9/ODbIVIQ3AJtqrG/rjOMrcnLL7bUlGHXYYbIVKlK1e2WByuCVAGznj+w58+rM
         Vkm25pOT4Rqnrz9gwUbiEjktIrZUGpua01bPULbO5I9CLP3U3OCDYTdLfZ8/UZFmXfFM
         gShg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796157837; x=1796762637; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1XfcZOD7Bl3JWSISf1qWllpwr897bakFXACtGXV1dvk=;
        b=HdcsFlazEVMmMmm+X0Of9LQLrDk/0DS9I/QzTXH8C4zgNNORtDvnLH6h0N00NCEKy9
         mCMlXEnDDu0SORapI6MH2JfcgWUOzBZmjhWI61kAUTrY1xBszr95HPxKDDgpe9VnJvwt
         eFarqzT6H5PP+gfUI6gRXo9y6LOxHde29vIepMPyxeyKl0BKz02MEqkVWibxeYSCuVzY
         CtaWvnivD+J1acJ5CUItxw5aM4nv1uxFrVIbyvqacafQ7yD9foAo0UB5xFNHO9leHSoH
         JustMOARk6Yxn8u6ymfdXig3nLzVT1qbPVxDzL/bgrso4L4pDXa2+iT4CWFnuQEyMvLH
         t7cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796157837; x=1796762637;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1XfcZOD7Bl3JWSISf1qWllpwr897bakFXACtGXV1dvk=;
        b=aT7OmabFePH6dwTvDCrA2dcQVIme1D2nZp0dnYdXkbi3g7vleh+Jk439jTQ0taJn0v
         9fqmgyQwbXbhRpdcFB5twD8hAh1L+mPyg+Ob8jkaSGMjarSraFFznkSck58ioT5rK8NZ
         ycL0VGjFLKkETNEXattzlE5g0WTax5Kt4AL4Nvb6maPlBh6embDKSzgZfVIcVhRPR8YE
         cLof+zBdoRLkOGVImMParnor965YmEXuIbw9q1LxXsLNwdB97TkC+9RmMR08rOc5Drgj
         4r2SAOfD4N30Vo7m6SMB6ascjDsu7wPe3qsvEiOeCQbANwaMhhAJok01Kg2ximy0Dj8G
         MK9g==
X-Forwarded-Encrypted: i=1; AL+hErGtqU/konchjqVEBsczcgHsLcBISBh7LqJG8XarhI/HeKQUiHSz989toUr5pmBqkvWiDW5hlGEDCogV8w==@lists.infradead.org
X-Gm-Message-State: APuU4Z/WVYaO1IKK1u7h37qak4MaHNf8xA2CrBdgOVMWAa8HsDTs6B5P
	U8LG50hynkrfntj5bwEyaYlcWRFDBWsbFAQkJu3fNS0MPXb3CvPhy1K+gjauEIdq8eEcobg8GaR
	LD1Ew5/Z9Fo0VleKVZfRf7I805a4oUND3A3mn
X-Gm-Gg: AZFdTZcthrLiNLtFf4YzOKGrcroKFKN7AenzMj1HoPLu4gvCIfkhFhzf6C5LNhmCO2u
	R4VjzxlWX1p0MH38QMvIoYPMtKC7RQXzo2Km+VoqQKLyzm9eAhmtOJNyl4xxEeE8aB7BpPvUq2L
	YtD4/mImjTejBXHBWFJkeqApapKmF766cPF2GEU9xZWFdv7WOh94Yg9yWmB6bfh8kL3CTSiYu3y
	eJS4XPk0AwRetajz1LkgPGpeq2eyk6/Yr8nCXnVI/bloSqY9Y8DjYvdsdySD6/cxlkPImBoha9y
	WFBSJrspc5CAdqtkP1d/LxTJLtrJ9FPeVM2pQIoNXSFMX8pYbQlcYvQ5xTuyaBIad+7CzCZgngd
	HA3ldFTcqge04pniBpdv4IzOxWlslxfV3
X-Received: by 2002:a17:906:17c9:b0:c46:7ec3:fde7 with SMTP id
 a640c23a62f3a-c513a8920damr2439665866b.31.1796157837046; Tue, 01 Dec 2026
 12:43:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org> <20261126-generic-set-memory-v0-1-v2-52-723f1e33c3d8@kernel.org>
In-Reply-To: <20261126-generic-set-memory-v0-1-v2-52-723f1e33c3d8@kernel.org>
From: Yang Shi <shy828301@gmail.com>
Date: Tue, 1 Dec 2026 12:43:44 -0800
X-Gm-Features: Aa3M54rvAtJCwguDo5WqltJPp70zbYB_NIvDhvBpVryQVkmYvCD0F2FPwgTnEgQ
Message-ID: <CAHbLzkqTxentkVauiGVb=dJza9rQU9vVdzAJz12=9MZMyQrFog@mail.gmail.com>
Subject: Re: [PATCH RFC v2 52/54] arm64: count the mappings of the linear map
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Cc: linux-mm@kvack.org, =?UTF-8?Q?Adrian_Barna=C5=9B?= <abarnas@google.com>, 
	Alexander Gordeev <agordeev@linux.ibm.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Andy Lutomirski <luto@kernel.org>, Arnd Bergmann <arnd@arndb.de>, Borislav Petkov <bp@alien8.de>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Catalin Marinas <catalin.marinas@arm.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, David Hildenbrand <david@kernel.org>, 
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>, 
	Huacai Chen <chenhuacai@kernel.org>, Ingo Molnar <mingo@kernel.org>, 
	Kevin Brodsky <kevin.brodsky@arm.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Madhavan Srinivasan <maddy@linux.ibm.com>, Michal Hocko <mhocko@suse.com>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Russell King <linux@armlinux.org.uk>, 
	Suren Baghdasaryan <surenb@google.com>, Thomas Gleixner <tglx@kernel.org>, Vasily Gorbik <gor@linux.ibm.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Will Deacon <will@kernel.org>, linux-arch@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, loongarch@lists.linux.dev, x86@kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_124359_877763_2F37E4A1 
X-CRM114-Status: GOOD (  32.45  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBOb3YgMjYsIDIwMjYgYXQgMzoyM+KAr0FNIE1pa2UgUmFwb3BvcnQgKE1pY3Jvc29m
dCkKPHJwcHRAa2VybmVsLm9yZz4gd3JvdGU6Cj4KPiBUaGUgY29yZSBrZWVwcyBhIGNvdW50ZXIg
b2YgdGhlIGRpcmVjdCBtYXAgZW50cmllcyBhdCBldmVyeSBwYWdlIHRhYmxlCj4gbGV2ZWwuIEEg
c3BsaXQgbW92ZXMgYW4gZW50cnkgdG8gdGhlIGxldmVsIGJlbG93IGFuZCBjb3VudHMgYQo+IGRp
cmVjdF9tYXBfbGV2ZWwyX3NwbGl0cyBvciBkaXJlY3RfbWFwX2xldmVsM19zcGxpdHMgZXZlbnQg
aW4gL3Byb2Mvdm1zdGF0Lgo+IFRoZSBjb3VudGVycyBzdGFydCBmcm9tIHdoYXQgdGhlIGFyY2hp
dGVjdHVyZSBtYXBwZWQuCj4KPiBhcm02NCBuZXZlciBjb3VudHMgaXRzIGxpbmVhciBtYXAsIHNv
IHRoZSBjb3JlIGZpbmRzIG5vIGxhcmdlIHBhZ2VzIHRvIHRha2UKPiBhIHNwbGl0IGZyb20sIGFu
ZCB0aGUgc3BsaXQgZXZlbnRzIHN0YXkgYXQgemVyby4KPgo+IENvdW50IHRoZSBsaW5lYXIgbWFw
IHdoZW4gaXQgaXMgY3JlYXRlZCBhdCBib290IGFuZCBvbiBtZW1vcnkgaG90cGx1ZywgYW5kCj4g
d2hlbiBtZW1vcnkgaXMgcmVtb3ZlZC4gbWFwX21lbSgpIG1hcHMgdGhlIGtlcm5lbCBhbGlhcyBh
bmQgdGhlIEtGRU5DRSBwb29sCj4gYmVmb3JlIGl0IG1hcHMgYWxsIG9mIG1lbW9yeSBvdmVyIHRo
ZW0sIHNvIG9ubHkgdGhlIGVudHJpZXMgdGhhdCB3ZXJlIGVtcHR5Cj4gY291bnQuIFRoZSBzcGxp
dCBvZiB0aGUgbGluZWFyIG1hcCBhdCBib290LCB3aGVuIG5vdCBhbGwgQ1BVcyBzdXBwb3J0Cj4g
QkJNTDMsIGJ5cGFzc2VzIHRoZSBjb3JlLCBzbyBjb3VudCBpdHMgc3BsaXRzIGFzIHdlbGwuCj4K
PiBSZXBvcnQgdGhlIGNvdW50ZXJzIGluIC9wcm9jL21lbWluZm8uCgpIaSBNaWtlLAoKSSBoYWQg
YmVlbiB3b3JraW5nIG9uIHRoaXMgYSBjb3VwbGUgb2YgbW9udGhzIGFnby4gUGxlYXNlIHJlZmVy
IHRvCnRoaXMgcGF0Y2g6IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2xpbnV4LWFybS1rZXJuZWwv
MjAyNjA2MDkyMTQyMDUuMTI2MDI3OS0xLXlhbmdAb3MuYW1wZXJlY29tcHV0aW5nLmNvbS8KClRo
ZXJlIGFyZSB0aHJlZSB0cmlja3kgdGhpbmdzIGZvciBBUk02NCBpZiBJIHJlbWVtYmVyIGNvcnJl
Y3RseSAobXkKbWVtb3J5IGlzIGEgbGl0dGxlIHZhZ3VlKToKMS4gQVJNNjQgc3VwcG9ydHMgQ09O
VF9QVEUvQ09OVF9QTUQsIHdlIGRvIHByZWZlciBzaG93IHRoZSBjb3VudGVycwpmb3IgdGhlbSB0
b28uCjIuIE1lbW9yeSBob3R1bnBsdWcuIFRoZSBjdXJyZW50IG1lbW9yeSBob3R1bnBsdWcgY29k
ZSBkb2Vzbid0IGhhbmRsZQpDT05UX1BURS9DT05UX1BNRCBiZWNhdXNlIGl0IGlzIHVubmVjZXNz
YXJ5IGlmIHdlIGRvbid0IG5lZWQgdG8gY291bnQKdGhlIGRpcmVjdCBtYXBwaW5nIGVudHJpZXMu
CjMuIExvY2tpbmcuIElJUkMsIHg4NiBwcm90ZWN0cyB0aGUgY291bnRlcnMgdXBkYXRlIHdpdGgg
cGdkX2xvY2suCklJVUMsIEFSTTY0IHNob3VsZCBuZWVkIHN1Y2ggYSBsb2NrIHRvby4KCkFueXdh
eSBJIGRvbid0IHRoaW5rIEknbSBnb2luZyB0byBoYXZlIHRpbWUgdG8gd29yayBvbiB0aGlzLiBT
byBwbGVhc2UKZmVlbCBmcmVlIHRvIHRha2UgdGhlIHBhdGNoLgoKVGhhbmtzLApZYW5nCgo+Cj4g
U2lnbmVkLW9mZi1ieTogTWlrZSBSYXBvcG9ydCAoTWljcm9zb2Z0KSA8cnBwdEBrZXJuZWwub3Jn
Pgo+IC0tLQo+ICBhcmNoL2FybTY0L21tL21tdS5jICAgICAgfCAyOCArKysrKysrKysrKysrKysr
KysrKysrKysrKysrCj4gIGFyY2gvYXJtNjQvbW0vcGFnZWF0dHIuYyB8IDEzICsrKysrKysrKysr
KysKPiAgMiBmaWxlcyBjaGFuZ2VkLCA0MSBpbnNlcnRpb25zKCspCj4KPiBkaWZmIC0tZ2l0IGEv
YXJjaC9hcm02NC9tbS9tbXUuYyBiL2FyY2gvYXJtNjQvbW0vbW11LmMKPiBpbmRleCA0MGM1YWM5
NWY1NzQuLmM0MTViODFmYjZmMyAxMDA2NDQKPiAtLS0gYS9hcmNoL2FybTY0L21tL21tdS5jCj4g
KysrIGIvYXJjaC9hcm02NC9tbS9tbXUuYwo+IEBAIC0xNjAsOSArMTYwLDE5IEBAIHN0YXRpYyB2
b2lkIGluaXRfY2xlYXJfcGd0YWJsZSh2b2lkICp0YWJsZSkKPiAgICAgICAgIGRzYihpc2hzdCk7
Cj4gIH0KPgo+ICtzdGF0aWMgdm9pZCBsaW5lYXJfbWFwX2NvdW50KHVuc2lnbmVkIGxvbmcgYWRk
ciwgZW51bSBwZ3RhYmxlX2xldmVsIGxldmVsLAo+ICsgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgbG9uZyBucikKPiArewo+ICsgICAgICAgaWYgKF9faXNfbG1fYWRkcmVzcyhhZGRyKSkKPiAr
ICAgICAgICAgICAgICAgZGlyZWN0X21hcF9jb3VudF91cGRhdGUobGV2ZWwsIG5yKTsKPiArfQo+
ICsKPiAgc3RhdGljIHZvaWQgaW5pdF9wdGUocHRlX3QgKnB0ZXAsIHVuc2lnbmVkIGxvbmcgYWRk
ciwgdW5zaWduZWQgbG9uZyBlbmQsCj4gICAgICAgICAgICAgICAgICAgICAgcGh5c19hZGRyX3Qg
cGh5cywgcGdwcm90X3QgcHJvdCkKPiAgewo+ICsgICAgICAgdW5zaWduZWQgbG9uZyBzdGFydCA9
IGFkZHI7Cj4gKyAgICAgICBsb25nIG5yID0gMDsKPiArCj4gICAgICAgICBkbyB7Cj4gICAgICAg
ICAgICAgICAgIHB0ZV90IG9sZF9wdGUgPSBfX3B0ZXBfZ2V0KHB0ZXApOwo+Cj4gQEAgLTE3OSw4
ICsxODksMTIgQEAgc3RhdGljIHZvaWQgaW5pdF9wdGUocHRlX3QgKnB0ZXAsIHVuc2lnbmVkIGxv
bmcgYWRkciwgdW5zaWduZWQgbG9uZyBlbmQsCj4gICAgICAgICAgICAgICAgIEJVR19PTighcGdh
dHRyX2NoYW5nZV9pc19zYWZlKHB0ZV92YWwob2xkX3B0ZSksCj4gICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgIHB0ZV92YWwoX19wdGVwX2dldChwdGVwKSkpKTsK
Pgo+ICsgICAgICAgICAgICAgICBpZiAocHRlX25vbmUob2xkX3B0ZSkpCj4gKyAgICAgICAgICAg
ICAgICAgICAgICAgbnIrKzsKPiAgICAgICAgICAgICAgICAgcGh5cyArPSBQQUdFX1NJWkU7Cj4g
ICAgICAgICB9IHdoaWxlIChwdGVwKyssIGFkZHIgKz0gUEFHRV9TSVpFLCBhZGRyICE9IGVuZCk7
Cj4gKwo+ICsgICAgICAgbGluZWFyX21hcF9jb3VudChzdGFydCwgUEdUQUJMRV9MRVZFTF9QVEUs
IG5yKTsKPiAgfQo+Cj4gIHN0YXRpYyBib29sIHB0ZV9yYW5nZV9oYXNfdmFsaWRfbm9uY29udChw
dGVfdCAqcHRlcCkKPiBAQCAtMjc0LDYgKzI4OCw5IEBAIHN0YXRpYyBpbnQgaW5pdF9wbWQocG1k
X3QgKnBtZHAsIHVuc2lnbmVkIGxvbmcgYWRkciwgdW5zaWduZWQgbG9uZyBlbmQsCj4gICAgICAg
ICAgICAgICAgICAgICAgICAgICovCj4gICAgICAgICAgICAgICAgICAgICAgICAgQlVHX09OKCFw
Z2F0dHJfY2hhbmdlX2lzX3NhZmUocG1kX3ZhbChvbGRfcG1kKSwKPiAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBSRUFEX09OQ0UocG1kX3ZhbCgq
cG1kcCkpKSk7Cj4gKwo+ICsgICAgICAgICAgICAgICAgICAgICAgIGlmIChwbWRfbm9uZShvbGRf
cG1kKSkKPiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGxpbmVhcl9tYXBfY291bnQo
YWRkciwgUEdUQUJMRV9MRVZFTF9QTUQsIDEpOwo+ICAgICAgICAgICAgICAgICB9IGVsc2Ugewo+
ICAgICAgICAgICAgICAgICAgICAgICAgIGludCByZXQ7Cj4KPiBAQCAtNDEwLDYgKzQyNyw5IEBA
IHN0YXRpYyBpbnQgYWxsb2NfaW5pdF9wdWQocDRkX3QgKnA0ZHAsIHVuc2lnbmVkIGxvbmcgYWRk
ciwgdW5zaWduZWQgbG9uZyBlbmQsCj4gICAgICAgICAgICAgICAgICAgICAgICAgICovCj4gICAg
ICAgICAgICAgICAgICAgICAgICAgQlVHX09OKCFwZ2F0dHJfY2hhbmdlX2lzX3NhZmUocHVkX3Zh
bChvbGRfcHVkKSwKPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICBSRUFEX09OQ0UocHVkX3ZhbCgqcHVkcCkpKSk7Cj4gKwo+ICsgICAgICAgICAg
ICAgICAgICAgICAgIGlmIChwdWRfbm9uZShvbGRfcHVkKSkKPiArICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgIGxpbmVhcl9tYXBfY291bnQoYWRkciwgUEdUQUJMRV9MRVZFTF9QVUQsIDEp
Owo+ICAgICAgICAgICAgICAgICB9IGVsc2Ugewo+ICAgICAgICAgICAgICAgICAgICAgICAgIHJl
dCA9IGFsbG9jX2luaXRfY29udF9wbWQocHVkcCwgYWRkciwgbmV4dCwgcGh5cywgcHJvdCwKPiAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHBndGFibGVf
YWxsb2MsIGZsYWdzKTsKPiBAQCAtNzUwLDYgKzc3MCw3IEBAIHN0YXRpYyBpbnQgc3BsaXRfdG9f
cHRlc19wdWRfZW50cnkocHVkX3QgKnB1ZHAsIHVuc2lnbmVkIGxvbmcgYWRkciwKPiAgICAgICAg
ICAgICAgICAgcmV0dXJuIC1FTk9NRU07Cj4KPiAgICAgICAgIHNwbGl0X3B1ZChwdWRwLCBwdWQs
IHBtZHAsIGZhbHNlKTsKPiArICAgICAgIGRpcmVjdF9tYXBfY291bnRfc3BsaXQoUEdUQUJMRV9M
RVZFTF9QVUQpOwo+Cj4gICAgICAgICByZXR1cm4gMDsKPiAgfQo+IEBAIC03NzEsNiArNzkyLDcg
QEAgc3RhdGljIGludCBzcGxpdF90b19wdGVzX3BtZF9lbnRyeShwbWRfdCAqcG1kcCwgdW5zaWdu
ZWQgbG9uZyBhZGRyLAo+ICAgICAgICAgaWYgKHBtZF9jb250KHBtZCkpCj4gICAgICAgICAgICAg
ICAgIHNwbGl0X2NvbnRwbWQocG1kcCk7Cj4gICAgICAgICBzcGxpdF9wbWQocG1kcCwgcG1kLCBw
dGVwLCBmYWxzZSk7Cj4gKyAgICAgICBkaXJlY3RfbWFwX2NvdW50X3NwbGl0KFBHVEFCTEVfTEVW
RUxfUE1EKTsKPgo+ICAgICAgICAgLyoKPiAgICAgICAgICAqIFdlIGhhdmUgc3BsaXQgdGhlIHBt
ZCBkaXJlY3RseSB0byBwdGVzIHNvIHRoZXJlIGlzIG5vIG5lZWQgdG8KPiBAQCAtMTQyNCw2ICsx
NDQ2LDggQEAgc3RhdGljIHZvaWQgdW5tYXBfaG90cGx1Z19wdGVfcmFuZ2UocG1kX3QgKnBtZHAs
IHVuc2lnbmVkIGxvbmcgYWRkciwKPiAgICAgICAgICAgICAgICAgICAgICAgICBmbHVzaF90bGJf
a2VybmVsX3JhbmdlKGFkZHIsIGFkZHIgKyBQQUdFX1NJWkUpOwo+ICAgICAgICAgICAgICAgICAg
ICAgICAgIGZyZWVfaG90cGx1Z19wYWdlX3JhbmdlKHB0ZV9wYWdlKHB0ZSksCj4gICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgUEFHRV9TSVpFLCBhbHRtYXAp
Owo+ICsgICAgICAgICAgICAgICB9IGVsc2Ugewo+ICsgICAgICAgICAgICAgICAgICAgICAgIGRp
cmVjdF9tYXBfY291bnRfdXBkYXRlKFBHVEFCTEVfTEVWRUxfUFRFLCAtMSk7Cj4gICAgICAgICAg
ICAgICAgIH0KPiAgICAgICAgICAgICAgICAgLyogdW5tYXBfaG90cGx1Z19yYW5nZSgpIGZsdXNo
ZXMgVExCIGZvciAhZnJlZV9tYXBwZWQgKi8KPiAgICAgICAgIH0gd2hpbGUgKGFkZHIgKz0gUEFH
RV9TSVpFLCBhZGRyIDwgZW5kKTsKPiBAQCAtMTQ1OCw2ICsxNDgyLDggQEAgc3RhdGljIHZvaWQg
dW5tYXBfaG90cGx1Z19wbWRfcmFuZ2UocHVkX3QgKnB1ZHAsIHVuc2lnbmVkIGxvbmcgYWRkciwK
PiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGZsdXNoX3RsYl9rZXJuZWxfcmFuZ2Uo
YWRkciwgYWRkciArIFBBR0VfU0laRSk7Cj4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICBmcmVlX2hvdHBsdWdfcGFnZV9yYW5nZShwbWRfcGFnZShwbWQpLAo+ICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgUE1EX1NJWkUsIGFsdG1h
cCk7Cj4gKyAgICAgICAgICAgICAgICAgICAgICAgfSBlbHNlIHsKPiArICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgIGRpcmVjdF9tYXBfY291bnRfdXBkYXRlKFBHVEFCTEVfTEVWRUxfUE1E
LCAtMSk7Cj4gICAgICAgICAgICAgICAgICAgICAgICAgfQo+ICAgICAgICAgICAgICAgICAgICAg
ICAgIC8qIHVubWFwX2hvdHBsdWdfcmFuZ2UoKSBmbHVzaGVzIFRMQiBmb3IgIWZyZWVfbWFwcGVk
ICovCj4gICAgICAgICAgICAgICAgICAgICAgICAgY29udGludWU7Cj4gQEAgLTE0ODksNiArMTUx
NSw4IEBAIHN0YXRpYyB2b2lkIHVubWFwX2hvdHBsdWdfcHVkX3JhbmdlKHA0ZF90ICpwNGRwLCB1
bnNpZ25lZCBsb25nIGFkZHIsCj4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBmbHVz
aF90bGJfa2VybmVsX3JhbmdlKGFkZHIsIGFkZHIgKyBQQUdFX1NJWkUpOwo+ICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgZnJlZV9ob3RwbHVnX3BhZ2VfcmFuZ2UocHVkX3BhZ2UocHVk
KSwKPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgIFBVRF9TSVpFLCBhbHRtYXApOwo+ICsgICAgICAgICAgICAgICAgICAgICAgIH0gZWxzZSB7
Cj4gKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBkaXJlY3RfbWFwX2NvdW50X3VwZGF0
ZShQR1RBQkxFX0xFVkVMX1BVRCwgLTEpOwo+ICAgICAgICAgICAgICAgICAgICAgICAgIH0KPiAg
ICAgICAgICAgICAgICAgICAgICAgICAvKiB1bm1hcF9ob3RwbHVnX3JhbmdlKCkgZmx1c2hlcyBU
TEIgZm9yICFmcmVlX21hcHBlZCAqLwo+ICAgICAgICAgICAgICAgICAgICAgICAgIGNvbnRpbnVl
Owo+IGRpZmYgLS1naXQgYS9hcmNoL2FybTY0L21tL3BhZ2VhdHRyLmMgYi9hcmNoL2FybTY0L21t
L3BhZ2VhdHRyLmMKPiBpbmRleCBhMmY1MjY2Yjc3YjIuLjVlNjc4MmVmNGI2YyAxMDA2NDQKPiAt
LS0gYS9hcmNoL2FybTY0L21tL3BhZ2VhdHRyLmMKPiArKysgYi9hcmNoL2FybTY0L21tL3BhZ2Vh
dHRyLmMKPiBAQCAtOSw2ICs5LDcgQEAKPiAgI2luY2x1ZGUgPGxpbnV4L3NjaGVkLmg+Cj4gICNp
bmNsdWRlIDxsaW51eC92bWFsbG9jLmg+Cj4gICNpbmNsdWRlIDxsaW51eC9wYWdlYXR0ci5oPgo+
ICsjaW5jbHVkZSA8bGludXgvcHJvY19mcy5oPgo+Cj4gICNpbmNsdWRlIDxhc20vY2FjaGVmbHVz
aC5oPgo+ICAjaW5jbHVkZSA8YXNtL3BndGFibGUtcHJvdC5oPgo+IEBAIC0xNiw2ICsxNywxOCBA
QAo+ICAjaW5jbHVkZSA8YXNtL3RsYmZsdXNoLmg+Cj4gICNpbmNsdWRlIDxhc20va2ZlbmNlLmg+
Cj4KPiArI2lmZGVmIENPTkZJR19QUk9DX0ZTCj4gK3ZvaWQgYXJjaF9yZXBvcnRfbWVtaW5mbyhz
dHJ1Y3Qgc2VxX2ZpbGUgKm0pCj4gK3sKPiArICAgICAgIHVuc2lnbmVkIGxvbmcgbGV2ZWxzID0g
QklUKFBHVEFCTEVfTEVWRUxfUFRFKSB8IEJJVChQR1RBQkxFX0xFVkVMX1BNRCk7Cj4gKwo+ICsg
ICAgICAgaWYgKHB1ZF9zZWN0X3N1cHBvcnRlZCgpKQo+ICsgICAgICAgICAgICAgICBsZXZlbHMg
fD0gQklUKFBHVEFCTEVfTEVWRUxfUFVEKTsKPiArCj4gKyAgICAgICBjcGFfcmVwb3J0X21lbWlu
Zm8obSwgbGV2ZWxzKTsKPiArfQo+ICsjZW5kaWYKPiArCj4gIHZvaWQgYXJjaF9jcGFfZGVjb2Rl
X2xlYWYoc3RydWN0IGNwYV9sZWFmICpsZWFmKQo+ICB7Cj4gICAgICAgICBlbnVtIHBndGFibGVf
bGV2ZWwgbGV2ZWwgPSBsZWFmLT5sZXZlbDsKPgo+IC0tCj4gMi41My4wCj4KPgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGlu
ZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJh
ZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
