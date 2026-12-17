Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E45DF606A31D
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 17:58:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lRwjyrK4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ENvjIhom
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tezQybtTy8B/ZuS86OBw5XYMl1IQPbU7i7Fe9bBwUTg=; b=lRwjyrK47A7Z/ximfIg0xH2qw0
	4Jpe2pLw8h3d3ZctCThoNHCU2uA+B8P7Sf310Zq8t/w6UjtHdBhsfBG7Sl/A9MDbrcl2qxWK4P9RQ
	YwNeLfIiZ6To49Zojuk/9HTIjc08fDCn+eI7hy+jzVZZD4x/QaqBz5jz7YErbQjm+wFdkTlNbC/y+
	IQyVj+xOwqEJ8lbfZzgBV3N/cP+WcKndg5Z8acFwidG5+0RIlRl4rmy8ViTTK6XPel1VIZL5qWrWb
	m0l+zzxypri+htNkG22AI6+W5EQq4zXGefwXfX0yMgLzterT2HPzazGwwhtIwkWh0tAEjQjPgjByH
	l0gRBY3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeFjt-0000000011f-2D1z;
	Thu, 17 Dec 2026 17:58:01 +0000
Received: from mail-vk1-xa33.google.com ([2607:f8b0:4864:20::a33])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeFjr-0000000010q-0gEu
	for linux-riscv@lists.infradead.org;
	Thu, 17 Dec 2026 17:58:00 +0000
Received: by mail-vk1-xa33.google.com with SMTP id 71dfb90a1353d-5f1c92fbfc8so45336e0c.0
        for <linux-riscv@lists.infradead.org>; Thu, 17 Dec 2026 09:57:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797530278; cv=none;
        d=google.com; s=arc-20260327;
        b=K7yds2a/tk/9/JxVx6gfdyWrsgpSTHSpxrTiCaL+o1mlbI9wG0mlNG0GI035O1JSHK
         7DD6nNcmJZEIPBECpBjLEobTJWFCQNYFrl0EnIURoHobtmK8GkhwdKvjWdjYIac1z2+B
         nfKl9raeJ3InoytIoCql5hZwikT9Tb03lhh6xTM+FKAVxWLdyKFVw8QMB54RHpSgoWxb
         3uHtCWdiwkPeNNHoXRZc6ll+G7uOmErtPkBMkXQTvCrDWl+4U4UPBrkuPfs9zR5mOiYP
         cGhwtwwO1XtQt1oGl4kU33Z0uLLwHyp772xrjEsWz7s2pHCfi5Z6H3fjJ77apQKu0Whh
         ROyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5c+qinrOyk2YdiRvVBmR20iAyTAXdLiQ/zQ1n5vt9ZQ=;
        fh=bSow69ArqkTL2XUbq/A+tXMAsiITAJJ5a/WjFaH62rA=;
        b=V8eht6z/jMgUWf2t/oO+7zST8tdTd982Y0cng6D2rqxX++t1mKF6OlK4cZggmpTR2d
         H5YGS2b32fvHp9pGpE6czl+u/0UTFXUwhUk8Nvu84VB7jaP1sSHBSyK0JcTUrevdir1h
         chf4jAQGQifIx4AVelZu/1CwZBQ9db0oivYEKGmYTF72O2ynwo9rksPq9zXTiemHDFaN
         ph7zD8j9ms4kHEwrO1kWzIt5M/kRZ6/dFWCyJQRIMbNBVL0sqPqvD84n7V44b3lVxt/6
         46a7iKrKsCu9QlTkCTjKyth0ZsvyWnuS5A1LT+n6fTtmBSmVcfZtgpKVBU16S7HRLNSF
         0LPg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797530278; x=1798135078; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5c+qinrOyk2YdiRvVBmR20iAyTAXdLiQ/zQ1n5vt9ZQ=;
        b=ENvjIhomBDk+H74/KezaB0Qkvy2ZfC3R0PRFEJMXhenlkec3Sp4qT3hEFYClruDNtY
         MEA4PcEZAeOEJmj+HbmwzOCWyY+fFkMcbwajrnJa3kzfpm14Jo7SCWvwPr+N/eSttXKb
         IeaisijqdRcZ35AyF5C5oelpDM7L6gY913YSwQyVpTw2XhBgfIncvD0F7aGiEWeGz+PQ
         951Un84EvZVwWk0GEkmcgEVadG5D/XA80ZsCCjPmfrcEa1Cw/z8ZlVrVZXHiwMgUKoxv
         3YhKM7moCzJHLjRkFEOw7WdezP4Ee7hHGwp4cAP9dLFhD12sdHPFXKiEgMc6t7VrOtWK
         lJHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530278; x=1798135078;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5c+qinrOyk2YdiRvVBmR20iAyTAXdLiQ/zQ1n5vt9ZQ=;
        b=E031bzmLZDJvzjzab683QtbX0PqEkp2PXfQTAyWgsdslIuEiIzcGED4D1y+aC+Wrhd
         W1rVNbn6HgxDMcCY9eB+PuiBTEyyYusQM2S5s08b1RFKPh+d3JqkWiedYIVcBNExHbZu
         E0CkuXZs/hum9ZJj2UnSC2vsr3j5mc3n4pl1Q20xEHdZFSfh7iclzLoLDikLMJ2H44SW
         zjG7bvVbX6UbkLOVVFEdxFsJ7T5po3VnW8qxuTyhQv/oyfGq8jjLAqC6NVtivEmwqVoD
         fb6riBhPt2uTsesQbb7ZwdK4IR7D55wZEkRfI2kafZiU3WiTn+hBrlQVPOSj5qc5fQLh
         ox0g==
X-Forwarded-Encrypted: i=1; AL+hErHfGklOKCV+/oteCqViv7SZCjGV8G7vFgHkouuQC8D3PJii4szC9X1iEMm99wSTB1CTAkupKPb34+3PFA==@lists.infradead.org
X-Gm-Message-State: AB4q+uFNcz8cj1wS46TTkazO/eAUapYypY2QiWOO9EvsAi9vgiAp3XJA
	KJgMW44zGd4jqf1zR3ydT0wbBMMc7VKTLB6cZvqF2zVgWugORmAcNfU6RyKdWlbFqQYLoT7Q5Gc
	GB4bh2LEOgDAlufoWisLqlKzKH4KDKHk=
X-Gm-Gg: AZFdTZfXqf/6nbn+9Rdfn023SpKr/GHInf0LBXV+jsCORbHuLnDQY4T69iojzJYKAtA
	Y2pzE/GJYl6aIMSonJ/lLglqlvFXdoePN2nS4lp2KCvJgVFKKyCCzOEEJzzEtTXM9JElsmMYLBz
	QcUStf6RooUtmfqcW3bZjdrE6DodQlMP7hcN6P/aZfF76Fqzbj0mtiOKaXi3K4HDPlB7qk0Pom6
	bC7M7QfzY25O4BqcGfkIAonmk2qGRU0l6tQ/CnZVYVWFUwmMnwX+qWmtHFy14iRsbtHUMQuCWm1
	dIZh5ScQKCL99wiQAEtTiz6lxrb68NhyZL9SErFtQ5lQlatyxd4ZT+/0BxVirsHgLi2m8IfK95g
	xgsL+fcSc5i+37NlQBK0X4YITkYKSE3L0kJS+/trZTLayybyBzzz8g9WgfO695b5aDXLghkt3gG
	4CwEt+/68UBVSO3LW8HffREBtWMvNfN+XNblVGvJ5OVsuogwRwy4xCUHZysG+qr5q5qmSG2487z
	Fa0VVySTGABg6gBRhLB6YZNWRl3rvA58+pxbJp+JMjZ9oPJWWrbsz1sWHzhKs9n62HJ20yDaw==
X-Received: by 2002:ac5:c910:0:b0:5f1:c7d9:b2ed with SMTP id
 71dfb90a1353d-5f1c7d9b422mr426801e0c.2.1797530277751; Thu, 17 Dec 2026
 09:57:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217084023.1714215-1-angelo.compagnucci@gmail.com>
 <20261217084023.1714215-4-angelo.compagnucci@gmail.com> <CADvTj4ruU88c=v1ZCOmvLgGH1k0SVGFVddnoZRY+mZYqUpncXA@mail.gmail.com>
 <20261217092503.2199825-1-angelo.compagnucci@gmail.com>
In-Reply-To: <20261217092503.2199825-1-angelo.compagnucci@gmail.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 10:57:46 -0700
X-Gm-Features: Aa3M54pSiIgMnWS20eapquljBlhshlGv0ltwlN65erVv2cF4kdDarTkZdlouGNM
Message-ID: <CADvTj4p9_wJG9N3x6sJ0MAcPawo76uZMtXu-XYMimEbHvxW=FQ@mail.gmail.com>
Subject: Re: [PATCH 3/3] riscv: dts: allwinner: d1s-t113: Add UART compatible
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Chen-Yu Tsai <wens@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-serial@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_095759_213758_E8C969F3 
X-CRM114-Status: GOOD (  12.52  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-0.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBEZWMgMTcsIDIwMjYgYXQgMjoyNeKAr0FNIEFuZ2VsbyBDb21wYWdudWNjaQo8YW5n
ZWxvLmNvbXBhZ251Y2NpQGdtYWlsLmNvbT4gd3JvdGU6Cj4KPiBPbiBUaHUsIERlYyAxNywgMjAy
NiBhdCAxMDowMyBBTSBKYW1lcyBIaWxsaWFyZAo+IDxqYW1lcy5oaWxsaWFyZDFAZ21haWwuY29t
PiB3cm90ZToKPiA+IFRoaXMgc2VlbXMgbGlrZSBpdCBtaWdodCBvdmVybGFwIHdpdGggd2hhdCB0
aGlzIHNlcmllcyBvZiBtaW5lIGRvZXM/Ogo+ID4gaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvYWxs
LzIwMjYxMjE1LXN1Ym1pdC1oNjE2LXVhcnQtZmlmby12MS12MTQtMTAtNTIzNmIyMTVjZmRiQGdt
YWlsLmNvbS9ULwo+Cj4gWWVzLCBpdCBkb2VzLiBQYXRjaCAyIGdpdmVzIHRoZSBEMSBhIGZpeGVk
IGNvbmZpZ3VyYXRpb24sIGxpa2UgeW91cgo+IEg2MTYgcGF0Y2gsIGJ1dCB3aXRob3V0IHRoZSBS
WCB0cmlnZ2VyIHdvcmsuCj4KPiBUaGUgRDEvVDExMyBVQVJUcyBhbHNvIGhhdmUgdGhlIEZDQyBy
ZWdpc3RlciBhdCAweGYwLiBPbiBhIFQxMTMtUzMgaXQKPiByZWFkcyA2NCBvbiBVQVJUMCBhbmQg
MjU2IG9uIFVBUlQxIHRvIFVBUlQ1LCBzbyB0aGUgRDEgY291bGQgdXNlIHlvdXIKPiBBNTIzIHNl
dHVwIGFzIGl0IGlzLCB3aXRoIG9ubHkgYSBuZXcgY29tcGF0aWJsZS4KPgo+IFdvdWxkIHlvdSBs
aWtlIHRvIGFkZCB0aGUgRDEgdG8geW91ciBzZXJpZXMsIG9yIHNob3VsZCBJIHNlbmQgaXQgb24g
dG9wCj4gb2YgeW91ciBzZXJpZXM/CgpJIGNhbiBhZGQgaXQgdG8gbXkgc2VyaWVzLgoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFp
bGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmlu
ZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
