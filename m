Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE925606A31D
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 09:04:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1dMDXbub;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nl7eZbQl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mcdj1+gLRUbnZclX0IP9GkvfRtCRgeXYMSIZEWDAWn0=; b=1dMDXbubOyzkSzClS72EnhRzpy
	iLyHAchiqjHRHhyF8oSr9iBuxtFSLbVgp0zb+O74kOZ0NuhZcl/OmkwAUP/SV3S09DPN2htt1ufxG
	ej4QUneWjyLHEtOLDIg5lXWAM8B9Vasm3Dr3Y3oS/zDXu6koo2ZxtzVceZbc1Rf0SeZoJDffvB5gk
	hpxMqazKrW/8r2I4Pzun7fCwZDkCz77Zta7Z5X7i9J40xg0squqqYMYGs2TqkNE8wA0NxEYw2ayCE
	Gi+Zyd1qFhWedxVgOtOkWxX6HIoxNQ2qca3jhz86VYT32y+chAVfbW8IMVs57IvvubheWVVIi3Aj5
	q0x8ptLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7PK-0000000G9uQ-1gXU;
	Thu, 17 Dec 2026 09:04:14 +0000
Received: from mail-vs1-xe36.google.com ([2607:f8b0:4864:20::e36])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7PG-0000000G9tN-2Yhs
	for linux-riscv@lists.infradead.org;
	Thu, 17 Dec 2026 09:04:12 +0000
Received: by mail-vs1-xe36.google.com with SMTP id ada2fe7eead31-7d2d95c5d81so287369137.0
        for <linux-riscv@lists.infradead.org>; Thu, 17 Dec 2026 01:04:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797498249; cv=none;
        d=google.com; s=arc-20260327;
        b=pJK5rcFVyR2OF0hPbLJZmPdREUhQWAt9/muZefqqrIUnSX5x4zXcocZKoUY3cZt7Lv
         UG2rXowkrS7sjXGPqJ8TF31cBPdH/Ld0vvhcMbXlfuPMU4D7/Q9DVbTS7UE4Cza4p1Ys
         ApaXttPvMcSdH/XfapKO55eKw4BAOTUZbasv3gyIIZ26meaf13jfnZ8VYok3e+QI3CQk
         JfED45NSOqSXkA33BptFgKIeF1V2EyxPt1wE5WonjyMU2dKVVBJrc6c+6wgnfZoCpUz6
         UbwSkBfjpXW3gcuBI1C0AGovzDC86AceHCI78SighPaaWwphzy6UpDuyVKF5c5SiG1/q
         yIuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BUvdvLLS25UCRnxpqQ6OO7CfWp1WstbIwG2opDydnjw=;
        fh=55r/xiZbaIU1xcpoZPxTLrn5sTZpywKcYIRHtOxBb8U=;
        b=CxwiQQ/zIHcVEXeV/5MX7Gv59TTLgAEdU5/Lmb+yrV+vffNxSeyUHKARlpef5Q/tbh
         ygKpWPLCYGqCy2eIL1vZiMgutjYaALupwhj1wLH94zxLeB+B8Osirm31fpSvfD6W52/y
         eO8RvPujkG/uxWgkZ16Tu/If1KoBGfjE6JzN8KHc2Ym6rekq07VIOyb+PfzPCDKqVjJ5
         qa8zh1ao06BSJYpiwYZYJhSg1hJWwbB7ARQO5WLM2+z+gCgu6GnR+Hj/FpRleSNVymyp
         LXyKwUSA/53VeAcLuO1pIlme64nk1ib4wWdkchJ0mLdlgwBfRXkT0jMgT4OUfEzAKUHb
         ewBw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797498249; x=1798103049; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BUvdvLLS25UCRnxpqQ6OO7CfWp1WstbIwG2opDydnjw=;
        b=Nl7eZbQlHAiGdIIWeVQ1Cwy1TR9l4KcCMobqvrq3eUZCDGYvhxlW4gHPaVG+CCjJsq
         eLpFZFFmoKMwl0ZKg+gUZM5XTqh1B5TbCs/vatizvhTNwbKNAyIYRVQ0oElViyY9QTTa
         Z4APJTl7Net0H7Fu7/LPJUs2SNz/REFguyOdE4Sy0M7ajRkCYfDh9VJk2My4kVmtWf66
         X9rX/KFnf9E/pMTHpzbWmA+fyT/gEZjwTN773iiXMq2tBPegGBG/zKFSnPlEWfgP8W+9
         N0hMOaEFvihfSZYNsXGyivw/eIEe86CsAZgcb9g9hdxXDPrK5W0KETm3OGz4UKrMQJrs
         u5HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498249; x=1798103049;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BUvdvLLS25UCRnxpqQ6OO7CfWp1WstbIwG2opDydnjw=;
        b=iDdLadjqiv+wcSflqabzPTjR7C15THH1ANXrw3SnqLEIPaSRzszCsXQksXJ+zWg+/R
         EMK/4OOZ5Y0pMdqPasCRWEcs6z8xZJVSJZa7lBtFFKQ6mQh6DNHs0ApnwMJH7LVaeDlt
         33G2Z/nfNvoNAdsz9mQc0Z6ktP3iquCeL+Ay4N5oE0+27GH/uT1RWfeGvdsOEjTBSA0A
         CT7WDcRG4U4+Gtzz9XS8BuZfifeo6KvzTvcb3b/w50lJhaYnYG8Vkv3SmVjaUWPpR6kC
         UrrX/MFz7f7zVJJijAIglai7ZRj2yWVQ00GDGoB2jcx3jF5PjfUvo1uZ/ucxVyBjk9PQ
         6nWQ==
X-Forwarded-Encrypted: i=1; AL+hErE089AtUO9/AoiF4xtFdgNeaC3Jjww0bgP8+/p9QNZCgQowI2Cs4niFNpGcl3JOBWdBDkVdTRDEnIvTpQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uH5Umo2E66MVdyy0Qck962zTa6lWUjEKfSTuXaDdnhMKc4X2sKh
	d1WypxdBIvBj3B6ZL/sbZrF3JxkiY2uzo+k3sh0NFmgYA8gtHecrb/4e+5mkjnHg40FvYXsupxT
	pxujM/VKG6IIx5JCTTgvNg7aNkvXlA2c=
X-Gm-Gg: AZFdTZephRVmpmjWaryGLat7wBGoHFcSyfinZbqKLSSWverDGtN+0Okhz154UnRms0C
	OH993ggsPE6aNLpCktJqaSMPHSjR6h9K6d8D4eeAs00xHTZS+6LipMOyo5SmSd8H2U43B5zHIW1
	D08WeOB0njDHT1Wi+AXrx+OOaO1gTQ3G5KBQfm1J2qIvfdvIq9YzP677yXZdgQNSeTlCP7MSfGn
	UYixd9YSB+Hm+99loZOzC/daQegKLuvvVk3lRBeIkZB4Wx1HO+jYZfzJQUQbwriJ2DqYVWoEgQL
	aCF/k497tfAhpi6zj4irIMbyZ0eLF9tehRJmJsMhHUpAt5Z7eNRQMfOz5OHO+cGssAJq4DXMhYb
	3sxGcJp1z4N//qKj8BFIlpAEbyxjIeZwxRaQYvTyv/LmPu1VRPQmkuXDYjCsybG5usho2W2ULTZ
	S7XZqrrEoaRjo/QnnhDh0cd97WptPQPReaV31+x1Tmwk8WAAP7wiM8I6xvwDqhfDXzYpEjvtcN1
	q+k12JaZ7eEZALfJEENj8u/wLlFzb5OK/DfN9mA7Jez3d3r4HRK
X-Received: by 2002:a05:6102:3747:b0:7ba:b5ea:c4b8 with SMTP id
 ada2fe7eead31-7dd6bed8a48mr194683137.1.1797498249219; Thu, 17 Dec 2026
 01:04:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217084023.1714215-1-angelo.compagnucci@gmail.com> <20261217084023.1714215-4-angelo.compagnucci@gmail.com>
In-Reply-To: <20261217084023.1714215-4-angelo.compagnucci@gmail.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 02:03:58 -0700
X-Gm-Features: Aa3M54q_tB1UXvTN-tb4cMDQM2OvQG8qEL_VAF00MnD6NYJxOx3YPnvT7mgE5no
Message-ID: <CADvTj4ruU88c=v1ZCOmvLgGH1k0SVGFVddnoZRY+mZYqUpncXA@mail.gmail.com>
Subject: Re: [PATCH 3/3] riscv: dts: allwinner: d1s-t113: Add UART compatible
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-serial@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_010410_656940_2332D18D 
X-CRM114-Status: GOOD (  17.28  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBEZWMgMTcsIDIwMjYgYXQgMTo0M+KAr0FNIEFuZ2VsbyBDb21wYWdudWNjaQo8YW5n
ZWxvLmNvbXBhZ251Y2NpQGdtYWlsLmNvbT4gd3JvdGU6Cj4KPiBUaGUgVUFSVHMgb2YgdGhlIEQx
LCBEMXMsIFQxMTMgYW5kIFI1MjggZG8gbm90IGltcGxlbWVudCB0aGUgQ1BSCj4gcmVnaXN0ZXIs
IHNvIHRoZSBGSUZPIHNpemUgYW5kIHRoZSBmZWF0dXJlcyBjYW4ndCBiZSByZWFkIGZyb20gdGhl
Cj4gaGFyZHdhcmUuIEFkZCB0aGUgImFsbHdpbm5lcixzdW4yMGktZDEtdWFydCIgY29tcGF0aWJs
ZSB0byB0aGUgc2l4Cj4gVUFSVHMsIHNvIDgyNTBfZHcgY2FuIHVzZSBmaXhlZCB2YWx1ZXMuIEtl
ZXAgInNucHMsZHctYXBiLXVhcnQiIGFzIHRoZQo+IGZhbGxiYWNrLgoKVGhpcyBzZWVtcyBsaWtl
IGl0IG1pZ2h0IG92ZXJsYXAgd2l0aCB3aGF0IHRoaXMgc2VyaWVzIG9mIG1pbmUgZG9lcz86Cmh0
dHBzOi8vbG9yZS5rZXJuZWwub3JnL2FsbC8yMDI2MTIxNS1zdWJtaXQtaDYxNi11YXJ0LWZpZm8t
djEtdjE0LTEwLTUyMzZiMjE1Y2ZkYkBnbWFpbC5jb20vVC8KCj4KPiBUaGUgQVJNIFQxMTMgYm9h
cmRzIHVzZSB0aGlzIGR0c2kgdG9vLCB0aHJvdWdoIHN1bjhpLXQxMTNzLmR0c2kuCj4KPiBXaXRo
IDgyNTBfZHcsIHRoZXNlIFVBUlRzIGJlY29tZSAxNjU1MEEgcG9ydHMgd2l0aCBhIDY0IGJ5dGUg
RklGTywKPiBhdXRvIGZsb3cgY29udHJvbCBhbmQgRE1BLgo+Cj4gU2lnbmVkLW9mZi1ieTogQW5n
ZWxvIENvbXBhZ251Y2NpIDxhbmdlbG8uY29tcGFnbnVjY2lAZ21haWwuY29tPgo+IC0tLQo+ICBh
cmNoL3Jpc2N2L2Jvb3QvZHRzL2FsbHdpbm5lci9zdW54aS1kMXMtdDExMy5kdHNpIHwgMTIgKysr
KysrLS0tLS0tCj4gIDEgZmlsZSBjaGFuZ2VkLCA2IGluc2VydGlvbnMoKyksIDYgZGVsZXRpb25z
KC0pCj4KPiBkaWZmIC0tZ2l0IGEvYXJjaC9yaXNjdi9ib290L2R0cy9hbGx3aW5uZXIvc3VueGkt
ZDFzLXQxMTMuZHRzaSBiL2FyY2gvcmlzY3YvYm9vdC9kdHMvYWxsd2lubmVyL3N1bnhpLWQxcy10
MTEzLmR0c2kKPiBpbmRleCAxM2IxZTU3MTY2MDQwLi5hYjAyM2ZkMWIyNmY4IDEwMDY0NAo+IC0t
LSBhL2FyY2gvcmlzY3YvYm9vdC9kdHMvYWxsd2lubmVyL3N1bnhpLWQxcy10MTEzLmR0c2kKPiAr
KysgYi9hcmNoL3Jpc2N2L2Jvb3QvZHRzL2FsbHdpbm5lci9zdW54aS1kMXMtdDExMy5kdHNpCj4g
QEAgLTMyMSw3ICszMjEsNyBAQCB3ZHQ6IHdhdGNoZG9nQDIwNTAwYTAgewo+ICAgICAgICAgICAg
ICAgICB9Owo+Cj4gICAgICAgICAgICAgICAgIHVhcnQwOiBzZXJpYWxAMjUwMDAwMCB7Cj4gLSAg
ICAgICAgICAgICAgICAgICAgICAgY29tcGF0aWJsZSA9ICJzbnBzLGR3LWFwYi11YXJ0IjsKPiAr
ICAgICAgICAgICAgICAgICAgICAgICBjb21wYXRpYmxlID0gImFsbHdpbm5lcixzdW4yMGktZDEt
dWFydCIsICJzbnBzLGR3LWFwYi11YXJ0IjsKPiAgICAgICAgICAgICAgICAgICAgICAgICByZWcg
PSA8MHgyNTAwMDAwIDB4NDAwPjsKPiAgICAgICAgICAgICAgICAgICAgICAgICByZWctaW8td2lk
dGggPSA8ND47Cj4gICAgICAgICAgICAgICAgICAgICAgICAgcmVnLXNoaWZ0ID0gPDI+Owo+IEBA
IC0zMzQsNyArMzM0LDcgQEAgdWFydDA6IHNlcmlhbEAyNTAwMDAwIHsKPiAgICAgICAgICAgICAg
ICAgfTsKPgo+ICAgICAgICAgICAgICAgICB1YXJ0MTogc2VyaWFsQDI1MDA0MDAgewo+IC0gICAg
ICAgICAgICAgICAgICAgICAgIGNvbXBhdGlibGUgPSAic25wcyxkdy1hcGItdWFydCI7Cj4gKyAg
ICAgICAgICAgICAgICAgICAgICAgY29tcGF0aWJsZSA9ICJhbGx3aW5uZXIsc3VuMjBpLWQxLXVh
cnQiLCAic25wcyxkdy1hcGItdWFydCI7Cj4gICAgICAgICAgICAgICAgICAgICAgICAgcmVnID0g
PDB4MjUwMDQwMCAweDQwMD47Cj4gICAgICAgICAgICAgICAgICAgICAgICAgcmVnLWlvLXdpZHRo
ID0gPDQ+Owo+ICAgICAgICAgICAgICAgICAgICAgICAgIHJlZy1zaGlmdCA9IDwyPjsKPiBAQCAt
MzQ3LDcgKzM0Nyw3IEBAIHVhcnQxOiBzZXJpYWxAMjUwMDQwMCB7Cj4gICAgICAgICAgICAgICAg
IH07Cj4KPiAgICAgICAgICAgICAgICAgdWFydDI6IHNlcmlhbEAyNTAwODAwIHsKPiAtICAgICAg
ICAgICAgICAgICAgICAgICBjb21wYXRpYmxlID0gInNucHMsZHctYXBiLXVhcnQiOwo+ICsgICAg
ICAgICAgICAgICAgICAgICAgIGNvbXBhdGlibGUgPSAiYWxsd2lubmVyLHN1bjIwaS1kMS11YXJ0
IiwgInNucHMsZHctYXBiLXVhcnQiOwo+ICAgICAgICAgICAgICAgICAgICAgICAgIHJlZyA9IDww
eDI1MDA4MDAgMHg0MDA+Owo+ICAgICAgICAgICAgICAgICAgICAgICAgIHJlZy1pby13aWR0aCA9
IDw0PjsKPiAgICAgICAgICAgICAgICAgICAgICAgICByZWctc2hpZnQgPSA8Mj47Cj4gQEAgLTM2
MCw3ICszNjAsNyBAQCB1YXJ0Mjogc2VyaWFsQDI1MDA4MDAgewo+ICAgICAgICAgICAgICAgICB9
Owo+Cj4gICAgICAgICAgICAgICAgIHVhcnQzOiBzZXJpYWxAMjUwMGMwMCB7Cj4gLSAgICAgICAg
ICAgICAgICAgICAgICAgY29tcGF0aWJsZSA9ICJzbnBzLGR3LWFwYi11YXJ0IjsKPiArICAgICAg
ICAgICAgICAgICAgICAgICBjb21wYXRpYmxlID0gImFsbHdpbm5lcixzdW4yMGktZDEtdWFydCIs
ICJzbnBzLGR3LWFwYi11YXJ0IjsKPiAgICAgICAgICAgICAgICAgICAgICAgICByZWcgPSA8MHgy
NTAwYzAwIDB4NDAwPjsKPiAgICAgICAgICAgICAgICAgICAgICAgICByZWctaW8td2lkdGggPSA8
ND47Cj4gICAgICAgICAgICAgICAgICAgICAgICAgcmVnLXNoaWZ0ID0gPDI+Owo+IEBAIC0zNzMs
NyArMzczLDcgQEAgdWFydDM6IHNlcmlhbEAyNTAwYzAwIHsKPiAgICAgICAgICAgICAgICAgfTsK
Pgo+ICAgICAgICAgICAgICAgICB1YXJ0NDogc2VyaWFsQDI1MDEwMDAgewo+IC0gICAgICAgICAg
ICAgICAgICAgICAgIGNvbXBhdGlibGUgPSAic25wcyxkdy1hcGItdWFydCI7Cj4gKyAgICAgICAg
ICAgICAgICAgICAgICAgY29tcGF0aWJsZSA9ICJhbGx3aW5uZXIsc3VuMjBpLWQxLXVhcnQiLCAi
c25wcyxkdy1hcGItdWFydCI7Cj4gICAgICAgICAgICAgICAgICAgICAgICAgcmVnID0gPDB4MjUw
MTAwMCAweDQwMD47Cj4gICAgICAgICAgICAgICAgICAgICAgICAgcmVnLWlvLXdpZHRoID0gPDQ+
Owo+ICAgICAgICAgICAgICAgICAgICAgICAgIHJlZy1zaGlmdCA9IDwyPjsKPiBAQCAtMzg2LDcg
KzM4Niw3IEBAIHVhcnQ0OiBzZXJpYWxAMjUwMTAwMCB7Cj4gICAgICAgICAgICAgICAgIH07Cj4K
PiAgICAgICAgICAgICAgICAgdWFydDU6IHNlcmlhbEAyNTAxNDAwIHsKPiAtICAgICAgICAgICAg
ICAgICAgICAgICBjb21wYXRpYmxlID0gInNucHMsZHctYXBiLXVhcnQiOwo+ICsgICAgICAgICAg
ICAgICAgICAgICAgIGNvbXBhdGlibGUgPSAiYWxsd2lubmVyLHN1bjIwaS1kMS11YXJ0IiwgInNu
cHMsZHctYXBiLXVhcnQiOwo+ICAgICAgICAgICAgICAgICAgICAgICAgIHJlZyA9IDwweDI1MDE0
MDAgMHg0MDA+Owo+ICAgICAgICAgICAgICAgICAgICAgICAgIHJlZy1pby13aWR0aCA9IDw0PjsK
PiAgICAgICAgICAgICAgICAgICAgICAgICByZWctc2hpZnQgPSA8Mj47Cj4gLS0KPiAyLjUzLjAK
Pgo+CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51
eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRw
Oi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
