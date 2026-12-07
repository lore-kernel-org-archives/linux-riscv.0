Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1285606A33E
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 21:42:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vsSUUoiX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ItKMzWFS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=N7RAT9RK4s1+bhrEZV7r56nHSK4O+2hIaRosAK2VbGk=; b=vsSUUoiXEcf93D+XcNZNfA7aZH
	oMAEOi/SHUvMTEFZmiIEm9O30f8Ufe4sbNWKXebHOnyhA/6n+snQ7Dvx4gqAb4yd22jgboU308Ecw
	MZ5OjXJnvi2LdU1yYh21NuI3Wax6k5bl0+5Ytbe837+EfnoF1JzOToBiqwsOenCjHyJ2Iu/AmmySb
	n+lA9VUt8zplBL8luEoGe2p/BbKNUUBd+0fEGEUpIupwlKfSF/2If3GLbfaJtYivBpyFH1tgYiMrG
	z4JulTD2Z0miHL1MM72k4lWI4H0c6Gqn5YL9ymDDUNpWL3oj95p6J81/akgUAm7M+r9xeov+bsiky
	ORCc933g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagTk-00000007VZP-31KS;
	Mon, 07 Dec 2026 21:42:36 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagTh-00000007VXT-1IKS
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 21:42:35 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-4aa5833c263so2829519f8f.2
        for <linux-riscv@lists.infradead.org>; Mon, 07 Dec 2026 13:42:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796679750; cv=none;
        d=google.com; s=arc-20260327;
        b=VHIbR7hZlwxfRRmsqbaapgUD6aGM0Agm25e/HQeBGoM6++Z0izetRcewhyUEXJTXTR
         MvuDIvavJpHueIh/AnvFJYjJmn5Lhe8/l5JDxx6p3UQNNKHl0cbSZFUTpxq99DKVjnJp
         n9fxQ3EslVaqQbSX79ubxcVY/SST6VehV3j9PQUJXxMPMfoHIMATN3ywjmmF3UtqtT26
         F1+trlh1CP62Z16+WhM/5oxWOMxfiDsuK8Pi8AxXLSSTNhNQcRAvCeG6ZkdPfDjUbhl6
         FDvcgYrpvGUs0ablH623vWPV+P9TaBh/Wq/5NVrL7XnoftxDP/rau++uGmFXk0nAY8bk
         iJjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EzJ2I83j2EO6JvCLWnH+VewTc1RORkIQ3YBk5Q7m5Bo=;
        fh=9XBVFni2mTaNvVn7OW43B4Re0kCTaczMslde2vtXmqQ=;
        b=h/juxefjkPJGjqgBxznHrKjEtdsFAreRd22fXU4RIEqd3nFjG5fXZLIjKGcnjY75Sd
         9bsSXhnmdfhsRCV08FjPhjYXIw4yQoSesy7Xxgv5HKP1yBBtl8lnRz1a2AWMLGan1MMV
         3yVtvfL7uDbO9WERVAL57p7tMFjUCzzxiRvvG4BPFzxMY2Y8KBF/KtuAqpBAssE6Zukv
         uyjt9BMrRaAeFrH3LVhUvD1NYE0yCe/cbl5nOj8luNh9SKKS3agFmUTpqrMiCFhfosc7
         HkFS245qO84wwID2sU73huiNjS29wwb+Ql7Vc9laHCpDSvQ1EcWPskILZ86KRqsUTYFt
         Bk8w==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796679750; x=1797284550; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EzJ2I83j2EO6JvCLWnH+VewTc1RORkIQ3YBk5Q7m5Bo=;
        b=ItKMzWFS4azxn251qkz4cOlgsQWLi1IjXqkUODsiZ7+ZvIDOyhp+qsXNhV80vvs1SD
         XZgZ26pLXc9fO5ZvLoNLwnp5zto6clQxhQbMo+eZikRuoJk9yUSG8E6fibs3DAFBv2rl
         RFUWXm/smXmeU5/yaFqr+2plpSd+tjIIwywLnaVVOs3ZZd0usg5njNotLOLUuJgK8Jm8
         qabqWWuUzOtC90UYWafyWX5wbOBqTDUPSQGObIpoPddvMeKNYId19eENN1F0w2C/IYZR
         wMv4sEGzY0bkKfdRURMtXuUUQ635yd8OJsiKEEP+XafWPOUQTjA/sMZpq7qk0B0mR2B6
         L0hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679750; x=1797284550;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EzJ2I83j2EO6JvCLWnH+VewTc1RORkIQ3YBk5Q7m5Bo=;
        b=WI8AejNRD1R4idZB5Fa+vdeWxu7Exv+xMCauZG41F0Y3lS7h8I5nEnF5Fs3+AYccls
         oIXDdyt/wRGUiB/9y4W4F4SilgWDXxdN2CWNYoOILpOK1AO+x6Lw6p0rSeBZfh7R+Qlz
         ioVhGd3bkQPjcyul6DC8dmYpDmqThZR0YuJt4kd7JPcdi20W/yOGfRp/O2K4kOY00Jop
         bZJDXrKmcAeD2hDkBoEaSoBQb4x351rHNN708PGNSoNs+lsjPcxnHA4y7DC546gnO+Bm
         Cr974klLk0a0tizH3d3NRfabtlB3cDHKZ1wO4sTEBgXVDzsyKp9doSCbqLa7uUr61SUi
         QCIw==
X-Forwarded-Encrypted: i=1; AL+hErFZ053gSPyiwrgas5rFC5SE5+KKh8IJ51oSn0sUtz1M3t+SjJozLqTd9Z5Hl2p8fMxwO6R0SzB4hR0Oag==@lists.infradead.org
X-Gm-Message-State: AB4q+uHUV8cLStd6Ngqy4/uDzxe+uy51eE5ptBqBXB+OPeBd97P91LVe
	ILOEsKu5wYAlX3q7kLMUMp/fWP9GwOrK1ZmHexF/s3320RnLKaXYABAi2IAy3h6wkt5bZwgk1EU
	RGGo+sSzG9xAr0Bsp+RYnMBzNpJdlPANjd/3oG+o1
X-Gm-Gg: AZFdTZcr1Y8dxlckFhAqlusKWkvi6zYWex0abPPdWD5ogJXm0amH/n6RbrqF09nraZz
	WgJFdeZPcqO8u2EvS3srheAoIms9Bj3XzZSoRys+aE7savD7+UEddGT4vn8A9cKTvJFglc5dzLv
	3ZPpztRmEjOd95Pg7toAjVkWi9ae372Bpjyw9YV3J5Zr9dfgUQ3J1hCVSQSwANs7l1/s22dS67R
	Qq21mA0JayxiUI7iI48JqZNnI9ZACzHJ1NIIJK0eYhN98BYYXhgi9NovQkwlYkuOJzQCNa6KIXY
	Pl3VLLjE1L3/SPH9Onk7ulkrsH2jsOTqp3wuQwGTIUc7FocuRKtjeqsULy+AF29wKEZmY6N9Zp/
	jQwf0QDF6O4/5GsYWeuOXZDXyhkbSTHLTsmJw82PmKIJ1TMUFzWoMA2za0P7D5fOn0M9ykS7oA/
	tCa4lamRa/+Ec0Z0wkHTbZr9aojo+KTeUlnHuB35lkP8PISpIkdYBaVpWNm+uC501/0d/7ppCiY
	YKoipl08nDkS7Nb/qMWetXFiYSr10PkB1Ud4qH1
X-Received: by 2002:a05:6000:3c8:b0:48c:67d6:a87a with SMTP id
 ffacd0b85a97d-4d1ea4b3ae8mr23119278f8f.32.1796679749650; Mon, 07 Dec 2026
 13:42:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207-fix-gcc-vma-flags-folding-v1-0-fe21254695c2@kernel.org> <20261207-fix-gcc-vma-flags-folding-v1-1-fe21254695c2@kernel.org>
In-Reply-To: <20261207-fix-gcc-vma-flags-folding-v1-1-fe21254695c2@kernel.org>
From: Nick Desaulniers <ndesaulniers@google.com>
Date: Mon, 7 Dec 2026 13:42:18 -0800
X-Gm-Features: Aa3M54og720sjKQL7Ap7Qs2FDOb5bNsZyIWbR4a6yDjb_qQQY1dj_MKjkBOsFRI
Message-ID: <CAKwvOd=4jkM46z+=xG2g8XRjq+au3eUuyX-__2hvRsqBOK5bXw@mail.gmail.com>
Subject: Re: [PATCH 1/2] mm/vma: fix mk_vma_flags() failing to constant-fold
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Suren Baghdasaryan <surenb@google.com>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Nathan Chancellor <nathan@kernel.org>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Peter Xu <peterx@redhat.com>, linux-mm@kvack.org, linux-riscv@lists.infradead.org, 
	llvm@lists.linux.dev, Andrii Nakryiko <andrii.nakryiko@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_134233_718861_5DE49382 
X-CRM114-Status: GOOD (  27.05  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCBEZWMgNywgMjAyNiBhdCAxMjoxNOKAr1BNIExvcmVuem8gU3RvYWtlcyAoQVJNKSA8
bGpzQGtlcm5lbC5vcmc+IHdyb3RlOgo+Cj4gVGhlIGludGVudCBvZiB0aGUgbmV3IFZNQSBmbGFn
cyBoZWxwZXJzIGlzIHRoYXQgdGhleSBhcmUgZXF1aXZhbGVudCB0byB0aGUKPiBsZWdhY3kgVk1B
IGZsYWdzIGludGVyZmFjZSwgaS5lLiB3aGVuIGVzdGFibGlzaGluZyBhIGNvbnN0YW50IGZsYWcg
bWFzaywKPiB0aGF0IHRoZSBjb21waWxlciBnZW5lcmF0ZSBhIGNvbnN0YW50IHZhbHVlIGluIHRo
ZSBhc3NlbWJseS4KPgo+IFRoaXMsIGhvd2V2ZXIsIGlzIHVuZm9ydHVuYXRlbHkgYnJva2VuIGlu
IHNvbWUgdmVyc2lvbnMgb2YgR0NDIHdoZXJlCj4gYXJjaF9fX3NldF9iaXQoKSBkb2VzIGEgbWVt
b3J5IGNsb2JiZXIgd2hpY2ggY2FuIHJlc3VsdCBpbiBnZW5lcmF0ZWQKPiBpbnN0cnVjdGlvbnMu
Cj4KPiBBZGRpdGlvbmFsbHksIEdDQyBkb2VzIG5vdCByZWxpYWJseSB1bnJvbGwgdGhlIGxvb3Ag
aW4gX19ta192bWFfZmxhZ3MoKSwKPiB3aGljaCBwcmV2ZW50cyBjb25zdGFudC1mb2xkaW5nIHJl
Z2FyZGxlc3Mgb2YgYXJjaGl0ZWN0dXJlLgo+Cj4gY2xhbmcgaXMgYWxzbyBhZmZlY3RlZCwgdGhv
dWdoIHRvIGEgbGVzc2VyIGRlZ3JlZSwgcHJpbWFyaWx5IHdoZW4KPiBDT05GSUdfQ0NfT1BUSU1J
WkVfRk9SX1NJWkUgaXMgc2V0Lgo+Cj4gRm9yY2UgYm90aCB0aGUgbG9vcCB1bnJvbGxpbmcgaW4g
X19ta192bWFfZmxhZ3MoKSBhbmQgdGhlIHVzZSBvZiB0aGUKPiBnZW5lcmljIGJpdCBzZXR0aW5n
IEFQSSBpbiB2bWFfZmxhZ3Nfc2V0X2ZsYWcoKSB0byBlbnN1cmUgR0NDIGRvZXMgdGhlCj4gcmln
aHQgdGhpbmcgdW5kZXIgdGhlc2UgY2lyY3Vtc3RhbmNlcy4KPgo+IEFmdGVyIHRoaXMgcGF0Y2g6
Cj4KPiAgICAgICAgICAgICB8IEZvbGRzICAgICAgICAgfCBGdWxsIGJ1aWxkICB8ICAgICAgfCBC
b290ICsKPiAgICAgICAgICAgICB8IC1PMiAgLU9zICBEQkcgfCBkZWYgIGFsbG1vZCB8IFNpemUg
fCB0ZXN0cwo+ID09PT09PT09PT09PSs9PT09PT09PT09PT09PT0rPT09PT09PT09PT09PSs9PT09
PT0rPT09PT09PT0KPiB4ODYtNjQgICAgICB8ICBZICAgIFkgICAgWSAgfCAgWSAgICAgWSAgICB8
ICBZICAgfCAgICBZCj4gYXJtNjQgICAgICAgfCAgWSAgICBZICAgIFkgIHwgIFkgICAgIGEgICAg
fCAgWSAgIHwgICAgLQo+IHJpc2N2NjQgICAgIHwgIFkgICAgWSAgICBZICB8ICAtICAgICAtICAg
IHwgIC0gICB8ICAgIC0KPiBwcGM2NGxlICAgICB8ICBZICAgIFkgICAgWSAgfCAgLSAgICAgLSAg
ICB8ICAtICAgfCAgICAtCj4gczM5MHggICAgICAgfCAgWSAgICBZICAgIFkgIHwgIC0gICAgIC0g
ICAgfCAgLSAgIHwgICAgLQo+IGxvb25nYXJjaDY0IHwgIFkgICAgWSAgICBZICB8ICAtICAgICAt
ICAgIHwgIC0gICB8ICAgIC0KPiBpMzg2ICAgICAgICB8ICBZICAgIC0gICAgLSAgfCAgWSAgICAg
LSAgICB8ICAtICAgfCAgICAtCj4KPiBZID0gbWtfdm1hX2ZsYWdzKCkvYXBwZW5kX3ZtYV9mbGFn
cygpIG9mIGNvbnN0YW50IGJpdHMgZm9sZHMgLyBidWlsZHMKPiAgICAgY2xlYW4gLyB0ZXN0cyBw
YXNzIHdpdGggZXZlcnkgY29tcGlsZXIgdGVzdGVkIChHQ0MgPj0gMTEgYW5kIGNsYW5nIDIzKQo+
IC0gPSBub3QgdGVzdGVkCj4gYSA9IGJ1aWxkIGVycm9yIGluIG15cmkxMGdlIG9ubHkgKEdDQyAx
Ni4yLCB0aGUgb25seSBjb21waWxlciB0cmllZCksCj4gICAgIHRoZSBzYW1lIGJ1aWxkIGVycm9y
IG9jY3VycyB3aXRob3V0IHRoaXMgcGF0Y2gKPgo+IGJsb2F0LW8tbWV0ZXIgb24gZGVmY29uZmln
IHZtbGludXg6Cj4KPiAgIHg4Ni02NCwgR0NDIDExLjUgIC04MjU0IGJ5dGVzCj4gICB4ODYtNjQs
IEdDQyAxNS4zICAtNDk4NiBieXRlcwo+ICAgeDg2LTY0LCBHQ0MgMTYuMiAgLTUxMDYgYnl0ZXMK
PiAgIHg4Ni02NCwgY2xhbmcgMjMgICAtNDU0IGJ5dGVzCj4gICBhcm02NCwgR0NDIDE2LjIgICAg
KzEwNCBieXRlcwo+ICAgYXJtNjQsIGNsYW5nIDIzICAgICArMjkgYnl0ZXMKPgo+IEFsc28gdXBk
YXRlIHRoZSB1c2VybGFuZCBWTUEgdGVzdHMgdG8gcmVmbGVjdCB0aGUgY2hhbmdlLgo+Cj4gU3Vn
Z2VzdGVkLWJ5OiBBbmRyaWkgTmFrcnlpa28gPGFuZHJpaS5uYWtyeWlrb0BnbWFpbC5jb20+Cj4g
UmVwb3J0ZWQtYnk6IEFuZHJpaSBOYWtyeWlrbyA8YW5kcmlpLm5ha3J5aWtvQGdtYWlsLmNvbT4K
PiBDbG9zZXM6IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2FsbC9DQUVmNEJ6YVpDY0NVaTRHYjdl
dUg9Y0IxT3F5MDZoaXc3bkY1TDcyVkEwZmhfSFVqSFFAbWFpbC5nbWFpbC5jb20vCj4gRml4ZXM6
IDFjNjI4MDA0ZTBkZSAoIm1tOiBhZGQgbWtfdm1hX2ZsYWdzKCkgYml0bWFwIGZsYWcgbWFjcm8g
aGVscGVyIikKPiBTaWduZWQtb2ZmLWJ5OiBMb3JlbnpvIFN0b2FrZXMgKEFSTSkgPGxqc0BrZXJu
ZWwub3JnPgo+IC0tLQo+ICBpbmNsdWRlL2xpbnV4L21tLmggICAgICAgICAgICAgICAgfCA2ICsr
KysrLQo+ICB0b29scy90ZXN0aW5nL3ZtYS9pbmNsdWRlL2R1cC5oICAgfCA1ICsrKystCj4gIHRv
b2xzL3Rlc3Rpbmcvdm1hL2luY2x1ZGUvc3R1YnMuaCB8IDMgKysrCj4gIDMgZmlsZXMgY2hhbmdl
ZCwgMTIgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKPgo+IGRpZmYgLS1naXQgYS9pbmNs
dWRlL2xpbnV4L21tLmggYi9pbmNsdWRlL2xpbnV4L21tLmgKPiBpbmRleCAzODI2ZTUxYjFiYzUu
LmQwYjMwNGU2OWJjMyAxMDA2NDQKPiAtLS0gYS9pbmNsdWRlL2xpbnV4L21tLmgKPiArKysgYi9p
bmNsdWRlL2xpbnV4L21tLmgKPiBAQCAtMzksNiArMzksNyBAQAo+ICAjaW5jbHVkZSA8bGludXgv
aW9tbXUtZGVidWctcGFnZWFsbG9jLmg+Cj4gICNpbmNsdWRlIDxsaW51eC9rY3Nhbi1jaGVja3Mu
aD4KPiAgI2luY2x1ZGUgPGxpbnV4L3ZtZW1tYXAtb3B0aW1pemF0aW9uLmg+Cj4gKyNpbmNsdWRl
IDxsaW51eC91bnJvbGwuaD4KPgo+ICBzdHJ1Y3QgbWVtcG9saWN5Owo+ICBzdHJ1Y3QgYW5vbl92
bWE7Cj4gQEAgLTEwMzQsNyArMTAzNSw4IEBAIHN0YXRpYyBfX2Fsd2F5c19pbmxpbmUgdm9pZCB2
bWFfZmxhZ3Nfc2V0X2ZsYWcodm1hX2ZsYWdzX3QgKmZsYWdzLAo+ICB7Cj4gICAgICAgICB1bnNp
Z25lZCBsb25nICpiaXRtYXAgPSBmbGFncy0+X192bWFfZmxhZ3M7Cj4KPiAtICAgICAgIF9fc2V0
X2JpdCgoX19mb3JjZSBpbnQpYml0LCBiaXRtYXApOwo+ICsgICAgICAgLyogeDg2IGFyY2hfX19z
ZXRfYml0KCkgaXMgaW5saW5lIGFzbSwgcHJldmVudGluZyBjb25zdGFudC1mb2xkaW5nLiAqLwoK
XiBpdCdzIHBlcmhhcHMgd29ydGggZml4aW5nIHRoYXQuIFdlJ3ZlIGhhZCBpc3N1ZXMgaW4gdGhl
IHBhc3Qgd2hlcmUKa2VybmVsIGRldnMgdGhvdWdodCAiSSBuZWVkIHRvIGdvIGZhc3QsIGlubGlu
ZSBhc20gaXMgdGhlIHJpZ2h0IHRvb2whIgp0aGVuIHBlc3NpbWl6ZWQgY29uc3RhbnQgZm9sZGlu
ZyBhdCBjb21waWxlIHRpbWUgKExPTCkuICBXZSd2ZSBoYWQKZml4ZXMgZm9yIHRoYXQgaW4gdGhl
IHBhc3QgKHRoZXkgdXN1YWxseSBpbnZvbHZlIF9fYnVpbHRpbl9jb25zdGFudF9wLgpTb21ldGhp
bmcgbGlrZQoKdm9pZCBmb28gKGludCBiYXIpOgogIGlmIF9fYnVpbHRpbl9jb25zdGFudF9wKGJh
cik6CiAgICAvLyBzdHJhaWdodGZvcndhcmQgYyBjb2RlCiAgZWxzZToKICAgIC8vIGlubGluZSBh
c20KCj4gKyAgICAgICBnZW5lcmljX19fc2V0X2JpdCgoX19mb3JjZSBpbnQpYml0LCBiaXRtYXAp
Owo+ICB9Cj4KPiAgc3RhdGljIF9fYWx3YXlzX2lubGluZSB2bWFfZmxhZ3NfdCBfX21rX3ZtYV9m
bGFncyh2bWFfZmxhZ3NfdCBmbGFncywKPiBAQCAtMTA0Miw2ICsxMDQ0LDggQEAgc3RhdGljIF9f
YWx3YXlzX2lubGluZSB2bWFfZmxhZ3NfdCBfX21rX3ZtYV9mbGFncyh2bWFfZmxhZ3NfdCBmbGFn
cywKPiAgewo+ICAgICAgICAgaW50IGk7Cj4KPiArICAgICAgIC8qIFVucm9sbCBzbyB0aGUgY29t
cGlsZXIgY2FuIGNvbnN0YW50LWZvbGQuICovCj4gKyAgICAgICB1bnJvbGxlZF9mdWxsCj4gICAg
ICAgICBmb3IgKGkgPSAwOyBpIDwgY291bnQ7IGkrKykKPiAgICAgICAgICAgICAgICAgdm1hX2Zs
YWdzX3NldF9mbGFnKCZmbGFncywgYml0c1tpXSk7Cj4gICAgICAgICByZXR1cm4gZmxhZ3M7Cj4g
ZGlmZiAtLWdpdCBhL3Rvb2xzL3Rlc3Rpbmcvdm1hL2luY2x1ZGUvZHVwLmggYi90b29scy90ZXN0
aW5nL3ZtYS9pbmNsdWRlL2R1cC5oCj4gaW5kZXggZGM0OTI3ZDI2Mjk2Li42ZDg1MGE3OWYwM2Eg
MTAwNjQ0Cj4gLS0tIGEvdG9vbHMvdGVzdGluZy92bWEvaW5jbHVkZS9kdXAuaAo+ICsrKyBiL3Rv
b2xzL3Rlc3Rpbmcvdm1hL2luY2x1ZGUvZHVwLmgKPiBAQCAtODc1LDcgKzg3NSw4IEBAIHN0YXRp
YyBfX2Fsd2F5c19pbmxpbmUgdm9pZCB2bWFfZmxhZ3Nfc2V0X2ZsYWcodm1hX2ZsYWdzX3QgKmZs
YWdzLAo+ICB7Cj4gICAgICAgICB1bnNpZ25lZCBsb25nICpiaXRtYXAgPSBBQ0NFU1NfUFJJVkFU
RShmbGFncywgX192bWFfZmxhZ3MpOwo+Cj4gLSAgICAgICBfX3NldF9iaXQoKF9fZm9yY2UgaW50
KWJpdCwgYml0bWFwKTsKPiArICAgICAgIC8qIHg4NiBhcmNoX19fc2V0X2JpdCgpIGlzIGlubGlu
ZSBhc20sIHByZXZlbnRpbmcgY29uc3RhbnQtZm9sZGluZy4gKi8KPiArICAgICAgIGdlbmVyaWNf
X19zZXRfYml0KChfX2ZvcmNlIGludCliaXQsIGJpdG1hcCk7Cj4gIH0KPgo+ICAvKiBVc2Ugd2hl
biBWTUEgaXMgbm90IHBhcnQgb2YgdGhlIFZNQSB0cmVlIGFuZCBuZWVkcyBubyBsb2NraW5nICov
Cj4gQEAgLTkxNyw2ICs5MTgsOCBAQCBzdGF0aWMgX19hbHdheXNfaW5saW5lIHZtYV9mbGFnc190
IF9fbWtfdm1hX2ZsYWdzKHZtYV9mbGFnc190IGZsYWdzLAo+ICB7Cj4gICAgICAgICBpbnQgaTsK
Pgo+ICsgICAgICAgLyogVW5yb2xsIHNvIHRoZSBjb21waWxlciBjYW4gY29uc3RhbnQtZm9sZC4g
Ki8KPiArICAgICAgIHVucm9sbGVkX2Z1bGwKPiAgICAgICAgIGZvciAoaSA9IDA7IGkgPCBjb3Vu
dDsgaSsrKQo+ICAgICAgICAgICAgICAgICB2bWFfZmxhZ3Nfc2V0X2ZsYWcoJmZsYWdzLCBiaXRz
W2ldKTsKPiAgICAgICAgIHJldHVybiBmbGFnczsKPiBkaWZmIC0tZ2l0IGEvdG9vbHMvdGVzdGlu
Zy92bWEvaW5jbHVkZS9zdHVicy5oIGIvdG9vbHMvdGVzdGluZy92bWEvaW5jbHVkZS9zdHVicy5o
Cj4gaW5kZXggY2U1ZGYyZWRlODkxLi5jNTY1MDFlNmU4ZTEgMTAwNjQ0Cj4gLS0tIGEvdG9vbHMv
dGVzdGluZy92bWEvaW5jbHVkZS9zdHVicy5oCj4gKysrIGIvdG9vbHMvdGVzdGluZy92bWEvaW5j
bHVkZS9zdHVicy5oCj4gQEAgLTMxLDYgKzMxLDkgQEAgc3RydWN0IHVubWFwX2Rlc2M7Cj4KPiAg
I2RlZmluZSBkYXRhX3JhY2UoZXhwcikgZXhwcgo+Cj4gKyNkZWZpbmUgdW5yb2xsZWRfZnVsbAo+
ICsjZGVmaW5lIGdlbmVyaWNfX19zZXRfYml0IF9fX3NldF9iaXQKPiArCj4gICNkZWZpbmUgQVNT
RVJUX0VYQ0xVU0lWRV9XUklURVIoeCkKPgo+ICBzdHJ1Y3Qgdm1fdXNlcmZhdWx0ZmRfY3R4IHt9
Owo+Cj4gLS0KPiAyLjU2LjEKPgoKCi0tIApUaGFua3MsCn5OaWNrIERlc2F1bG5pZXJzCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1yaXNjdiBt
YWlsaW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMu
aW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
