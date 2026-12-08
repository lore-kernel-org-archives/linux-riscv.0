Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1104606A33A
	for <linux-riscv@archiver.kernel.org>; Tue,  8 Dec 2026 16:17:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J7leAM4j;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FYpnhVLY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LjyBepuls5NJaJJJcHHPNm35Va5mqx4ISuoa1n9GYnc=; b=J7leAM4jXQFElFaAAfpVd2wJNc
	02Ou3vTzTf7a6KrBwZVGJIS91MNQ6S2ax3Zq+jxgJtcygkfrO/NEDcVI35q/gkVqiUlkugZdG9ADJ
	zZFa7Bg7qSBKbX/ONHhImUKhKkVSmz26RJyJIPcdPx+IdhVR0NYgZamaKDr1JEuqQw9x2Kdlkbhfc
	ZN0Yz2/cRxDmwlyQod/xmym/BFwxXQZIgQDXpyaYTlt+YZKdodv9VsqztaOAOF7DTkcd9a87gDGJy
	uw+asJDfD9ttoEmGDnXbTLhnlWXgFvs/Sg0YvjIinBWK7GXvPewrbk5s5o6Ambvnlmt60flubN+/m
	T87rqk7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxsB-00000009Z89-3KVR;
	Tue, 08 Dec 2026 16:16:59 +0000
Received: from mail-qt1-x834.google.com ([2607:f8b0:4864:20::834])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxs7-00000009Z6j-3XKs
	for linux-riscv@lists.infradead.org;
	Tue, 08 Dec 2026 16:16:59 +0000
Received: by mail-qt1-x834.google.com with SMTP id d75a77b69052e-55be673e029so313721cf.1
        for <linux-riscv@lists.infradead.org>; Tue, 08 Dec 2026 08:16:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796746614; cv=none;
        d=google.com; s=arc-20260327;
        b=gpmwF57eR/oKtzx22OwuZY9zCs28bSWy0a0zQZi5Q4f5ln1xKdZuzV4hQMCQEyA7Yz
         GTnO3e4uB2/gGFwYOnd9L/QZERt/wwSGToofiFMImdkr+DAQgd1Lzz5KgiYxgLPNCedk
         aCZhGHmeKs9QD4djqzKWcixorjWnbRUAiM277DhAOqvB6NWEf04d3SxmSToPu4wIH3eL
         eN3dARn9tjzuQ9CJO4FbamtqRCAboVlO38Se/qhgzopd4OsTHKGt2uVL4kj9keGfpC1E
         7wL9nP4dLhVqHk9HtaG5wA66l/+GDbRD13dX4o6jxaQSH97Pchjuf67Gai1chuJJct1g
         i7EA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TpE/Zz+o60IT7xo6VDaxzN9hVE4W9KT3XT1VhHrl438=;
        fh=tjKV6VMIHo+dWwJ0Zwct+UGHLegtV6cQdQRrZ5Y1gYY=;
        b=nqU6etB/SFg8IMN1wOS71iw3mG+IOdgbS70FemgGW6V7MklfmR4gssFAR/8VXsriy4
         Fu+sRIc/ICbIkx/j5n6s+faVfcmFScaD825PIj59VJ8gF88QDdset6wQy99Fq0W+9EAA
         pr/GB/n7MKydC85LCq9ytUtoCxzX0wHTx8NgG/8LnvNXAMX45IJbpAm6tQ8FfqGjprax
         pKR1+g9xuf705i0XrrPJNRmdT++15oGVt2TKDj2iqJv9XFXRZhNR+0/g94dk8bNlHyB5
         0KudinCePLshXLei1ZW/ZC0BNHvNBUvxl4a0tfL9YzewhdY0YfJQLqcYfY+BIbq34CnN
         fVCQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796746614; x=1797351414; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TpE/Zz+o60IT7xo6VDaxzN9hVE4W9KT3XT1VhHrl438=;
        b=FYpnhVLY/tzqIZG6cwTjp2NYrH2KJSYBbHYuvRLM7gamdOv0+yJW17U7CemEqqWYQm
         3Go3RiUMdD8QGJPbNvFhqtVWB/JIG6e1/7YpC92ksTrU/O9mW7/W5VcTHubLWTL49Igg
         dUWOsyxz8C9aghnolg/tNln5K0V7crDN/qhN78cEWTkIW/x/ore/Dukr2oBZyTgOuxgo
         ebe4shoPXqwvrivmhfr10lorWTegCEEnSu1fpgbfg+DzA6jg95G3ku5pUHfEtxPnHYxx
         OPgx3Af6QJwFhKq7kvw8lsDuGu2+EyXB/dG321cSUSbVQTKWfUXWBgtOapqcyixdACdF
         ysUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746614; x=1797351414;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TpE/Zz+o60IT7xo6VDaxzN9hVE4W9KT3XT1VhHrl438=;
        b=TN451UnMku5j/F2xW0a7qYFqnSDKR6w+H1HF5+I8INK5PtCOYFi1JCBcXmaF36ix/q
         GUuk2XvkIKRFdODFU44ePLeh66e/jj1yOyv59KBHaJLTmk83yBx7vQG+K7eiwL/CG51I
         9vjEoeia+xyk0kby/1CXWch9s9T/vs7wsiWMPqNAODPwM5jv52/xVVIG8pxTfFw+NEtx
         jqEKY4WTm7iB3caHk/e452tMlI5xXo5LFS4tqG4CCemVsOAM79fcp52CPAQaGJ7EvoUH
         xIEUaWi/I8dz3lpL0TEMrI4PfZ/QcRFfHG3skYtIfMNO6imbMayVTbWaENYoQoa6+3GT
         A2zw==
X-Forwarded-Encrypted: i=1; AL+hErFjJFYIN4h6Qd3wVqU25nMXdfLxfYp8qG5rqV22PZ52SiRudpsIVgODLFDi46jPmSDhiyvILAdtHJjH8A==@lists.infradead.org
X-Gm-Message-State: APuU4Z+7OqzraIS20PwUp15o7ZkLJLWcBi96v620rYZ8QRUGTalYMv4U
	7gJUEwyZYyNriWGGzZzvMv2kyH4XOSUx/jGsKcIElDLT2nk5sgFQZ2tcspvD3Ix9qe2SuiT944Z
	BzIHG0oLxHlBvNJJR7u8buHwc2vQ8N9AipjTPTdvj
X-Gm-Gg: AZFdTZcr0OZfii1UfqIbJuPX1JeEHAjxge/IyPBr6Ea7qzRRJMHxO+g/RikY3lOkBUp
	2bWCBNCaU19L18rBAnPtSK/PXT0D8Yv6/bO46H/aEjC65wK4DKNWXFJBdomqnmrHYdJ/EsixiOt
	iCJ9bNTks6mDRUGXXDLUw/DSdpIVUEe7U3ComchoMs1uGJ8eYnMWsgk1FGiGLAmn+shmoJgbfOs
	U7s/G2Ii5wczOapc/yjmeCdTYyCfws0FbyQQgHzA+DUeoRXeBL59ihuTWbawEMX9iID8rzZQNEq
	dpccFD0hzLUT73mn+S6jjreU2PhzgY3vU4w8SQApHbUxNgfIMng1i4Rp05qVSKqFQXjeDW75l3O
	kqvWlJSlT4t56ZNOEuH3fCy2pKVYo71TdWGdVtQOk1aCcqjBIK9BlKGkYyZAyU9aXV74YKd1hJO
	c+28IGwyo/7udoqQeGQIyjQ2mJRFWgzGHD0Sd7+NzIgMcnHfk=
X-Received: by 2002:a05:622a:4d06:b0:55e:36e8:b805 with SMTP id
 d75a77b69052e-55e6a098806mr9354731cf.22.1796746613500; Tue, 08 Dec 2026
 08:16:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207-fix-gcc-vma-flags-folding-v1-0-fe21254695c2@kernel.org>
 <20261207-fix-gcc-vma-flags-folding-v1-1-fe21254695c2@kernel.org> <he7trifq3caskew446gnypesfekenf7eykiaqdqap4srpblvpm@ylute5a7rpla>
In-Reply-To: <he7trifq3caskew446gnypesfekenf7eykiaqdqap4srpblvpm@ylute5a7rpla>
From: Suren Baghdasaryan <surenb@google.com>
Date: Tue, 8 Dec 2026 08:16:42 -0800
X-Gm-Features: Aa3M54rJva1iFXsyIdcxIDMuKT94EkNg7F_brbi4d5slb5hn9v9UaWVBwbIYI-c
Message-ID: <CAJuCfpFtKQWOGpJ1WheP_G9rMmnE6k-wun=y9fOguThjSiTAcg@mail.gmail.com>
Subject: Re: [PATCH 1/2] mm/vma: fix mk_vma_flags() failing to constant-fold
To: "Liam R. Howlett" <liam@infradead.org>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, David Hildenbrand <david@kernel.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Peter Xu <peterx@redhat.com>, linux-mm@kvack.org, linux-riscv@lists.infradead.org, 
	llvm@lists.linux.dev, Andrii Nakryiko <andrii.nakryiko@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_081657_899364_A2749DE7 
X-CRM114-Status: GOOD (  28.86  )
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
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCBEZWMgOCwgMjAyNiBhdCA3OjIz4oCvQU0gTGlhbSBSLiBIb3dsZXR0IDxsaWFtQGlu
ZnJhZGVhZC5vcmc+IHdyb3RlOgo+Cj4gT24gMjYvMTIvMDcgMDg6MTNQTSwgTG9yZW56byBTdG9h
a2VzIChBUk0pIHdyb3RlOgo+ID4gVGhlIGludGVudCBvZiB0aGUgbmV3IFZNQSBmbGFncyBoZWxw
ZXJzIGlzIHRoYXQgdGhleSBhcmUgZXF1aXZhbGVudCB0byB0aGUKPiA+IGxlZ2FjeSBWTUEgZmxh
Z3MgaW50ZXJmYWNlLCBpLmUuIHdoZW4gZXN0YWJsaXNoaW5nIGEgY29uc3RhbnQgZmxhZyBtYXNr
LAo+ID4gdGhhdCB0aGUgY29tcGlsZXIgZ2VuZXJhdGUgYSBjb25zdGFudCB2YWx1ZSBpbiB0aGUg
YXNzZW1ibHkuCj4gPgo+ID4gVGhpcywgaG93ZXZlciwgaXMgdW5mb3J0dW5hdGVseSBicm9rZW4g
aW4gc29tZSB2ZXJzaW9ucyBvZiBHQ0Mgd2hlcmUKPiA+IGFyY2hfX19zZXRfYml0KCkgZG9lcyBh
IG1lbW9yeSBjbG9iYmVyIHdoaWNoIGNhbiByZXN1bHQgaW4gZ2VuZXJhdGVkCj4gPiBpbnN0cnVj
dGlvbnMuCj4gPgo+ID4gQWRkaXRpb25hbGx5LCBHQ0MgZG9lcyBub3QgcmVsaWFibHkgdW5yb2xs
IHRoZSBsb29wIGluIF9fbWtfdm1hX2ZsYWdzKCksCj4gPiB3aGljaCBwcmV2ZW50cyBjb25zdGFu
dC1mb2xkaW5nIHJlZ2FyZGxlc3Mgb2YgYXJjaGl0ZWN0dXJlLgo+ID4KPiA+IGNsYW5nIGlzIGFs
c28gYWZmZWN0ZWQsIHRob3VnaCB0byBhIGxlc3NlciBkZWdyZWUsIHByaW1hcmlseSB3aGVuCj4g
PiBDT05GSUdfQ0NfT1BUSU1JWkVfRk9SX1NJWkUgaXMgc2V0Lgo+ID4KPiA+IEZvcmNlIGJvdGgg
dGhlIGxvb3AgdW5yb2xsaW5nIGluIF9fbWtfdm1hX2ZsYWdzKCkgYW5kIHRoZSB1c2Ugb2YgdGhl
Cj4gPiBnZW5lcmljIGJpdCBzZXR0aW5nIEFQSSBpbiB2bWFfZmxhZ3Nfc2V0X2ZsYWcoKSB0byBl
bnN1cmUgR0NDIGRvZXMgdGhlCj4gPiByaWdodCB0aGluZyB1bmRlciB0aGVzZSBjaXJjdW1zdGFu
Y2VzLgo+ID4KPiA+IEFmdGVyIHRoaXMgcGF0Y2g6Cj4gPgo+ID4gICAgICAgICAgICAgfCBGb2xk
cyAgICAgICAgIHwgRnVsbCBidWlsZCAgfCAgICAgIHwgQm9vdCArCj4gPiAgICAgICAgICAgICB8
IC1PMiAgLU9zICBEQkcgfCBkZWYgIGFsbG1vZCB8IFNpemUgfCB0ZXN0cwo+ID4gPT09PT09PT09
PT09Kz09PT09PT09PT09PT09PSs9PT09PT09PT09PT09Kz09PT09PSs9PT09PT09PQo+ID4geDg2
LTY0ICAgICAgfCAgWSAgICBZICAgIFkgIHwgIFkgICAgIFkgICAgfCAgWSAgIHwgICAgWQo+ID4g
YXJtNjQgICAgICAgfCAgWSAgICBZICAgIFkgIHwgIFkgICAgIGEgICAgfCAgWSAgIHwgICAgLQo+
ID4gcmlzY3Y2NCAgICAgfCAgWSAgICBZICAgIFkgIHwgIC0gICAgIC0gICAgfCAgLSAgIHwgICAg
LQo+ID4gcHBjNjRsZSAgICAgfCAgWSAgICBZICAgIFkgIHwgIC0gICAgIC0gICAgfCAgLSAgIHwg
ICAgLQo+ID4gczM5MHggICAgICAgfCAgWSAgICBZICAgIFkgIHwgIC0gICAgIC0gICAgfCAgLSAg
IHwgICAgLQo+ID4gbG9vbmdhcmNoNjQgfCAgWSAgICBZICAgIFkgIHwgIC0gICAgIC0gICAgfCAg
LSAgIHwgICAgLQo+ID4gaTM4NiAgICAgICAgfCAgWSAgICAtICAgIC0gIHwgIFkgICAgIC0gICAg
fCAgLSAgIHwgICAgLQo+Cj4gV2UgbmVlZCBtb3JlIEFTQ0lJIHRhYmxlcy4KPgo+ID4KPiA+IFkg
PSBta192bWFfZmxhZ3MoKS9hcHBlbmRfdm1hX2ZsYWdzKCkgb2YgY29uc3RhbnQgYml0cyBmb2xk
cyAvIGJ1aWxkcwo+ID4gICAgIGNsZWFuIC8gdGVzdHMgcGFzcyB3aXRoIGV2ZXJ5IGNvbXBpbGVy
IHRlc3RlZCAoR0NDID49IDExIGFuZCBjbGFuZyAyMykKPiA+IC0gPSBub3QgdGVzdGVkCj4gPiBh
ID0gYnVpbGQgZXJyb3IgaW4gbXlyaTEwZ2Ugb25seSAoR0NDIDE2LjIsIHRoZSBvbmx5IGNvbXBp
bGVyIHRyaWVkKSwKPiA+ICAgICB0aGUgc2FtZSBidWlsZCBlcnJvciBvY2N1cnMgd2l0aG91dCB0
aGlzIHBhdGNoCj4gPgo+ID4gYmxvYXQtby1tZXRlciBvbiBkZWZjb25maWcgdm1saW51eDoKPiA+
Cj4gPiAgIHg4Ni02NCwgR0NDIDExLjUgIC04MjU0IGJ5dGVzCj4gPiAgIHg4Ni02NCwgR0NDIDE1
LjMgIC00OTg2IGJ5dGVzCj4gPiAgIHg4Ni02NCwgR0NDIDE2LjIgIC01MTA2IGJ5dGVzCj4gPiAg
IHg4Ni02NCwgY2xhbmcgMjMgICAtNDU0IGJ5dGVzCj4gPiAgIGFybTY0LCBHQ0MgMTYuMiAgICAr
MTA0IGJ5dGVzCj4gPiAgIGFybTY0LCBjbGFuZyAyMyAgICAgKzI5IGJ5dGVzCj4gPgo+ID4gQWxz
byB1cGRhdGUgdGhlIHVzZXJsYW5kIFZNQSB0ZXN0cyB0byByZWZsZWN0IHRoZSBjaGFuZ2UuCj4g
Pgo+ID4gU3VnZ2VzdGVkLWJ5OiBBbmRyaWkgTmFrcnlpa28gPGFuZHJpaS5uYWtyeWlrb0BnbWFp
bC5jb20+Cj4gPiBSZXBvcnRlZC1ieTogQW5kcmlpIE5ha3J5aWtvIDxhbmRyaWkubmFrcnlpa29A
Z21haWwuY29tPgo+ID4gQ2xvc2VzOiBodHRwczovL2xvcmUua2VybmVsLm9yZy9hbGwvQ0FFZjRC
emFaQ2NDVWk0R2I3ZXVIPWNCMU9xeTA2aGl3N25GNUw3MlZBMGZoX0hVakhRQG1haWwuZ21haWwu
Y29tLwo+ID4gRml4ZXM6IDFjNjI4MDA0ZTBkZSAoIm1tOiBhZGQgbWtfdm1hX2ZsYWdzKCkgYml0
bWFwIGZsYWcgbWFjcm8gaGVscGVyIikKPiA+IFNpZ25lZC1vZmYtYnk6IExvcmVuem8gU3RvYWtl
cyAoQVJNKSA8bGpzQGtlcm5lbC5vcmc+Cj4KPiBSZXZpZXdlZC1ieTogTGlhbSBSLiBIb3dsZXR0
IChHb29nbGUpIDxsaWFtQGluZnJhZGVhZC5vcmc+CgpBY2tlZC1ieTogU3VyZW4gQmFnaGRhc2Fy
eWFuIDxzdXJlbmJAZ29vZ2xlLmNvbT4KCj4KPiA+IC0tLQo+ID4gIGluY2x1ZGUvbGludXgvbW0u
aCAgICAgICAgICAgICAgICB8IDYgKysrKystCj4gPiAgdG9vbHMvdGVzdGluZy92bWEvaW5jbHVk
ZS9kdXAuaCAgIHwgNSArKysrLQo+ID4gIHRvb2xzL3Rlc3Rpbmcvdm1hL2luY2x1ZGUvc3R1YnMu
aCB8IDMgKysrCj4gPiAgMyBmaWxlcyBjaGFuZ2VkLCAxMiBpbnNlcnRpb25zKCspLCAyIGRlbGV0
aW9ucygtKQo+ID4KPiA+IGRpZmYgLS1naXQgYS9pbmNsdWRlL2xpbnV4L21tLmggYi9pbmNsdWRl
L2xpbnV4L21tLmgKPiA+IGluZGV4IDM4MjZlNTFiMWJjNS4uZDBiMzA0ZTY5YmMzIDEwMDY0NAo+
ID4gLS0tIGEvaW5jbHVkZS9saW51eC9tbS5oCj4gPiArKysgYi9pbmNsdWRlL2xpbnV4L21tLmgK
PiA+IEBAIC0zOSw2ICszOSw3IEBACj4gPiAgI2luY2x1ZGUgPGxpbnV4L2lvbW11LWRlYnVnLXBh
Z2VhbGxvYy5oPgo+ID4gICNpbmNsdWRlIDxsaW51eC9rY3Nhbi1jaGVja3MuaD4KPiA+ICAjaW5j
bHVkZSA8bGludXgvdm1lbW1hcC1vcHRpbWl6YXRpb24uaD4KPiA+ICsjaW5jbHVkZSA8bGludXgv
dW5yb2xsLmg+Cj4gPgo+ID4gIHN0cnVjdCBtZW1wb2xpY3k7Cj4gPiAgc3RydWN0IGFub25fdm1h
Owo+ID4gQEAgLTEwMzQsNyArMTAzNSw4IEBAIHN0YXRpYyBfX2Fsd2F5c19pbmxpbmUgdm9pZCB2
bWFfZmxhZ3Nfc2V0X2ZsYWcodm1hX2ZsYWdzX3QgKmZsYWdzLAo+ID4gIHsKPiA+ICAgICAgIHVu
c2lnbmVkIGxvbmcgKmJpdG1hcCA9IGZsYWdzLT5fX3ZtYV9mbGFnczsKPiA+Cj4gPiAtICAgICBf
X3NldF9iaXQoKF9fZm9yY2UgaW50KWJpdCwgYml0bWFwKTsKPiA+ICsgICAgIC8qIHg4NiBhcmNo
X19fc2V0X2JpdCgpIGlzIGlubGluZSBhc20sIHByZXZlbnRpbmcgY29uc3RhbnQtZm9sZGluZy4g
Ki8KPiA+ICsgICAgIGdlbmVyaWNfX19zZXRfYml0KChfX2ZvcmNlIGludCliaXQsIGJpdG1hcCk7
Cj4gPiAgfQo+ID4KPiA+ICBzdGF0aWMgX19hbHdheXNfaW5saW5lIHZtYV9mbGFnc190IF9fbWtf
dm1hX2ZsYWdzKHZtYV9mbGFnc190IGZsYWdzLAo+ID4gQEAgLTEwNDIsNiArMTA0NCw4IEBAIHN0
YXRpYyBfX2Fsd2F5c19pbmxpbmUgdm1hX2ZsYWdzX3QgX19ta192bWFfZmxhZ3Modm1hX2ZsYWdz
X3QgZmxhZ3MsCj4gPiAgewo+ID4gICAgICAgaW50IGk7Cj4gPgo+ID4gKyAgICAgLyogVW5yb2xs
IHNvIHRoZSBjb21waWxlciBjYW4gY29uc3RhbnQtZm9sZC4gKi8KPiA+ICsgICAgIHVucm9sbGVk
X2Z1bGwKPiA+ICAgICAgIGZvciAoaSA9IDA7IGkgPCBjb3VudDsgaSsrKQo+ID4gICAgICAgICAg
ICAgICB2bWFfZmxhZ3Nfc2V0X2ZsYWcoJmZsYWdzLCBiaXRzW2ldKTsKPiA+ICAgICAgIHJldHVy
biBmbGFnczsKPiA+IGRpZmYgLS1naXQgYS90b29scy90ZXN0aW5nL3ZtYS9pbmNsdWRlL2R1cC5o
IGIvdG9vbHMvdGVzdGluZy92bWEvaW5jbHVkZS9kdXAuaAo+ID4gaW5kZXggZGM0OTI3ZDI2Mjk2
Li42ZDg1MGE3OWYwM2EgMTAwNjQ0Cj4gPiAtLS0gYS90b29scy90ZXN0aW5nL3ZtYS9pbmNsdWRl
L2R1cC5oCj4gPiArKysgYi90b29scy90ZXN0aW5nL3ZtYS9pbmNsdWRlL2R1cC5oCj4gPiBAQCAt
ODc1LDcgKzg3NSw4IEBAIHN0YXRpYyBfX2Fsd2F5c19pbmxpbmUgdm9pZCB2bWFfZmxhZ3Nfc2V0
X2ZsYWcodm1hX2ZsYWdzX3QgKmZsYWdzLAo+ID4gIHsKPiA+ICAgICAgIHVuc2lnbmVkIGxvbmcg
KmJpdG1hcCA9IEFDQ0VTU19QUklWQVRFKGZsYWdzLCBfX3ZtYV9mbGFncyk7Cj4gPgo+ID4gLSAg
ICAgX19zZXRfYml0KChfX2ZvcmNlIGludCliaXQsIGJpdG1hcCk7Cj4gPiArICAgICAvKiB4ODYg
YXJjaF9fX3NldF9iaXQoKSBpcyBpbmxpbmUgYXNtLCBwcmV2ZW50aW5nIGNvbnN0YW50LWZvbGRp
bmcuICovCj4gPiArICAgICBnZW5lcmljX19fc2V0X2JpdCgoX19mb3JjZSBpbnQpYml0LCBiaXRt
YXApOwo+ID4gIH0KPiA+Cj4gPiAgLyogVXNlIHdoZW4gVk1BIGlzIG5vdCBwYXJ0IG9mIHRoZSBW
TUEgdHJlZSBhbmQgbmVlZHMgbm8gbG9ja2luZyAqLwo+ID4gQEAgLTkxNyw2ICs5MTgsOCBAQCBz
dGF0aWMgX19hbHdheXNfaW5saW5lIHZtYV9mbGFnc190IF9fbWtfdm1hX2ZsYWdzKHZtYV9mbGFn
c190IGZsYWdzLAo+ID4gIHsKPiA+ICAgICAgIGludCBpOwo+ID4KPiA+ICsgICAgIC8qIFVucm9s
bCBzbyB0aGUgY29tcGlsZXIgY2FuIGNvbnN0YW50LWZvbGQuICovCj4gPiArICAgICB1bnJvbGxl
ZF9mdWxsCj4gPiAgICAgICBmb3IgKGkgPSAwOyBpIDwgY291bnQ7IGkrKykKPiA+ICAgICAgICAg
ICAgICAgdm1hX2ZsYWdzX3NldF9mbGFnKCZmbGFncywgYml0c1tpXSk7Cj4gPiAgICAgICByZXR1
cm4gZmxhZ3M7Cj4gPiBkaWZmIC0tZ2l0IGEvdG9vbHMvdGVzdGluZy92bWEvaW5jbHVkZS9zdHVi
cy5oIGIvdG9vbHMvdGVzdGluZy92bWEvaW5jbHVkZS9zdHVicy5oCj4gPiBpbmRleCBjZTVkZjJl
ZGU4OTEuLmM1NjUwMWU2ZThlMSAxMDA2NDQKPiA+IC0tLSBhL3Rvb2xzL3Rlc3Rpbmcvdm1hL2lu
Y2x1ZGUvc3R1YnMuaAo+ID4gKysrIGIvdG9vbHMvdGVzdGluZy92bWEvaW5jbHVkZS9zdHVicy5o
Cj4gPiBAQCAtMzEsNiArMzEsOSBAQCBzdHJ1Y3QgdW5tYXBfZGVzYzsKPiA+Cj4gPiAgI2RlZmlu
ZSBkYXRhX3JhY2UoZXhwcikgZXhwcgo+ID4KPiA+ICsjZGVmaW5lIHVucm9sbGVkX2Z1bGwKPiA+
ICsjZGVmaW5lIGdlbmVyaWNfX19zZXRfYml0IF9fX3NldF9iaXQKPiA+ICsKPiA+ICAjZGVmaW5l
IEFTU0VSVF9FWENMVVNJVkVfV1JJVEVSKHgpCj4gPgo+ID4gIHN0cnVjdCB2bV91c2VyZmF1bHRm
ZF9jdHgge307Cj4gPgo+ID4gLS0KPiA+IDIuNTYuMQo+ID4KCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51
eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21h
aWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
