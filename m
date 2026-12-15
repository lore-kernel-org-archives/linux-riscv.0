Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3747E606A31D
	for <linux-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 14:16:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=45rNjERQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=qLd8JGEl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hPBzn+yaEGE/qUVZrkYN/TgR0IevL5S/BSFQbHdiLiA=; b=45rNjERQxpgWUuqWVq+CyGKF2W
	iwSbyFTk8V/Hn2pDzKdh9MSbiioHQc75iIdoleCGVN5SwYsov2+an+Wpe6eObOJCGqlWZ3qZyywSK
	wMPTlMhuEPGSKQhm2FYtJ0xkIF16gnB73PaLXPu7HQWsMCEjywSDakp7nRniBdrEzDN1EFfShCRpn
	gOzzYdh4KnhXe3mumJTq+QqnZMOqbp8zMO/8V/tZggUp9dF4gTkn6Cl0qK338c/tS/1820w8ajwbs
	3nToM+pTAp9w3THQsto5uewQadH6a1553McI7/vpXKZtHtVBb3TNFCWiCCwjq6jtQN28s6CTksxiV
	QP6r3IMQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTKL-0000000AoTE-141X;
	Tue, 15 Dec 2026 14:16:25 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTKH-0000000AoRd-1Wnj
	for linux-riscv@lists.infradead.org;
	Tue, 15 Dec 2026 14:16:23 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so7704535e9.0
        for <linux-riscv@lists.infradead.org>; Tue, 15 Dec 2026 06:16:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797344179; cv=none;
        d=google.com; s=arc-20260327;
        b=QFbqqIp3YN8X3Tvr35O33Fl4WNZwca55en4FNFnl02KOtYE069OIXG3kYB8iMFfKmA
         u3oVKDrusohbVy5fZHJQjdgqeUBG+ZeiR1hMSrmgxN85ykyaesFh+KQw8tRhxU2LgpkL
         hMF4zZTM9HjZ3cWjDmDECnFVaADs6DE24LfJcDTEC0gYDS4knhq5A3hOmCHX3x3UlCsG
         vwEPVIQSBj09/ZYhnQIVLobg/N3TB3WI0lF2X1xMc4d1tEeoa9Jdrcv3ZWIvrRfGC1ah
         LGGKAWfzSfSW790ooOxTYRdwL+CB4w3MglmNuRWOc08ZoOI5jHWFErymuSLOFWpR4QVz
         h4+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=izDtwFz9GF2FNRPcTkaiwD4qwY/1c/MOlTP/vYWJxus=;
        fh=mOS+LhWp9YPs3jyDZ9Fmpjusi0cCBUcG5yxpkZVmPhA=;
        b=nYIMKdPlX/1RtmVb2bpZYyhV7XTb9z8Hvkjk9R9IA6HGcHfn04nb5xb4g3pRLVYKHl
         TpVR7BbuSLVpCDgk504TUePWeOSTdd6s+Jue1AkwXzrI9vve2Ns5OX1638QKBm0xFB8u
         3t2fnGPlHiAMLezbVR9TAFlecZU2Dej/u6ZXiieDCRVbqN5P27NfxRk8l5EkJHk1VoL1
         2r4szBnpgi/WnFgxQ0Hk79RsE6mXAfdVjq/6H40Yb0vchE9Y3Xu5LcbUUSC0LSnEzWDj
         tWLx5/mWMla7Fdn5negdgo6X8KmCPkQbAYrMkAJ1k5xzOeKtOylWnqsonxG1Q+tSpjH+
         jljQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797344179; x=1797948979; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=izDtwFz9GF2FNRPcTkaiwD4qwY/1c/MOlTP/vYWJxus=;
        b=qLd8JGEltJfF6b5jjkeSHVFgBnDyL4CbrHSJX6RqmCSas3e6+Letmq8h4fVm9V1zpo
         OEntEZTQV3dP0SV/7ey+H2JtLJiGXAcXoCrnpFcXhHbXrAM3iiTkKhRHOzNDU47PtKHt
         5DfI37ZmU3z1rWXRyHN0gkST370sywpsGCVg5y7xFSE9+3nL2I/S5P9swKKSvu2Hw3pm
         QT8ZtrNXxMhOSFCZmS72k7lTvJXswcJYAyPXw/VZpDGoxAwqoA6H+2wavhlWIQrISZRr
         fhsLiyjlwzU3Ju4pdX+tG8VblJyD2SH9iOOAVlzBjXLnGZOS1+aX8PlWJUryfOMxHOGQ
         TM9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344179; x=1797948979;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=izDtwFz9GF2FNRPcTkaiwD4qwY/1c/MOlTP/vYWJxus=;
        b=RwaZCuP3wdVwNiZOTcd+1vhKi9gkgjynd7SHTeiwzsExKnt3j3gORSN1q0APN8ufoj
         W4JKkwciK199eRVLchKpxP0eGoj0Dqf66hanguPr4rCFtcyxtelRbcUAtksmTFnBeNKi
         Nl4eK7pwueu1dbMcb2TMLxw80HR3qyFavKNKdN+Si9AvGGARk+WC9Zd4xz/lY6qjbJz/
         H/gsbWfL34YQP2dlHu/CMUMoSJijoKD4FTxAkkqQz6HaJ0jBMNb4Kg756CE2A3TLvbwS
         oIFhRxflJKDXQiBBKJE/2zNCquM6d7Frdm9lVNkjin2wXTUHc4AcnrX1ejEwlFIJ1arC
         s3aA==
X-Forwarded-Encrypted: i=1; AL+hErFDzMd+DOmUUVvGgrK9JhJ1ILN9n28fw0mutksPD7CUhTw/QVeQnY53mtD9Ku51t2hDLziHmxAC37/d6g==@lists.infradead.org
X-Gm-Message-State: AB4q+uFN9lAv1Ve+2RDTuJ1Lolf6vjEJ/lCPeiUiYjW/rmLDW3iqIyqD
	2/y3iUrTo0jLCpOoLJKUNMG1rtjNm/d7qKeOj9DPSeU+UEN6oUXxMl32sy5ZostmD3p8y9ndRAi
	iuib8Rr2RYTb/Bs9U66zalHVbtWGF2dECnxUm2veYDg==
X-Gm-Gg: AZFdTZcUU0koH/STR0x3e7vE1a0cAWx5DywypF2fdisLfnlVXONDDy03/FvfT4n0jxd
	AyPPPWucCz921OLCXj1ZMxFMDOVuwCpqNDXKbxiu+YP16/UnwZYx+xEsQvieRNJlvBjPi1tGV4t
	vJoYXRz2oUKpo9SekKmDl6bwPoYIznrmEcJk3OBd9unR0KPfLCIf+MciHwvmt8YzTdewPjhbiQM
	i4ldU91vUSDNfgji0InDAhjzcrLcdzRy2t7YS3AtweHIDrXjFq9QfA9/5g7jpV2jnoPQ4lCg583
	yS4eaqoWJP64efI6m2ExA/8i3SMOqBke9s6/+ECbIi7yh2ZtZ3ur/C6Ra93bLtnu+m4tyS087kK
	u2IRk1713xr6TKOlzFfSsbAikxSjmcUf8xb9bcsY1r0X+1Noum2VegHPw3QcL4Rv6+S5uz9exzI
	6itrIGXVCTuUHr5N22VN+9mCGOP0ifGCcwwVoCKvHssPFkE5UfcCRxngUQuf2kZjmomErdwONQl
	KK6mQ==
X-Received: by 2002:a05:600c:3f0d:b0:4bc:549a:d53 with SMTP id
 5b1f17b1804b1-4bc549a0fa1mr136377415e9.5.1797344179175; Tue, 15 Dec 2026
 06:16:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204111504.3362889-1-anup.patel@oss.qualcomm.com>
In-Reply-To: <20261204111504.3362889-1-anup.patel@oss.qualcomm.com>
From: Anup Patel <anup@brainfault.org>
Date: Tue, 15 Dec 2026 19:46:05 +0530
X-Gm-Features: Aa3M54qbjQfE-zPTNndV_gnrA_XqoZ90i_6cUOvW9Ekc15mVzZ0ac8-1yYASaX0
Message-ID: <CAAhSdy2je4-1+9dyv3CtUjURFXxJbNDmBZAA9j+PkztGDmZ+nw@mail.gmail.com>
Subject: Re: [PATCH v3 0/5] Parallel message send using SBI MPXY
To: Jassi Brar <jassisinghbrar@gmail.com>
Cc: Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>, 
	Rahul Pathak <rahul@summations.net>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Sunil V L <sunilvl@oss.qualcomm.com>, 
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>, Atish Patra <atish.patra@linux.dev>, 
	Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org, 
	Anup Patel <anup.patel@oss.qualcomm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_061621_445749_4214AB6F 
X-CRM114-Status: GOOD (  14.22  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgSmFzc2ksCgpPbiBGcmksIERlYyA0LCAyMDI2IGF0IDQ6NDXigK9QTSBBbnVwIFBhdGVsIDxh
bnVwLnBhdGVsQG9zcy5xdWFsY29tbS5jb20+IHdyb3RlOgo+Cj4gVGhpcyBzZXJpZXMgcHJpbWFy
aWx5IGV4dGVuZHMgbWFpbGJveCBmcmFtZXdvcmsgYW5kIFNCSSBNUFhZIG1haWxib3gKPiBkcml2
ZXIgdG8gYWxsb3cgc2VuZGluZyBtZXNzYWdlcyBpbi1wYXJhbGxlbCBmcm9tIG11bHRpcGxlIENQ
VXMuIEl0Cj4gYWxzbyBzZXJ2ZXMgYXMgcGVycGFyYXRvcnkgc2VyaWVzIGZvciB0aGUgdXBjb21p
bmcgUklTQy1WIEFDUEkgRUlOSgo+IHN1cHBvcnQgYW5kIFJJU0MtViBURUUgc3VwcG9ydC4KPgo+
IFRoZXNlIHBhdGNoZXMgY2FuIGFsc28gYmUgZm91bmQgaW4gdGhlIHJpc2N2X21weHlfaW1wX3Yz
IGJyYW5jaCBhdDoKPiBodHRwczovL2dpdGh1Yi5jb20vYXZwYXRlbC9saW51eC5naXQKPgo+IENo
YW5nZXMgc2luY2UgdjI6Cj4gIC0gUmViYXNlIG9uIExpbnV4LTcuNC1yYzUKPiAgLSBBZGRlZCB0
eF9sZW4gY2hlY2tzIGluIHNiaV9tcHh5X3NlbmRfbWVzc2FnZV93aXRoX3Jlc3AoKSBhbmQKPiAg
ICBzYmlfbXB4eV9zZW5kX21lc3NhZ2Vfd2l0aG91dF9yZXNwKCkgZm9yIFBBVENIMQo+ICAtIERy
b3BwZWQgbGFzdCBwYXJhZ3JhcGggaW4gRG9jdW1lbnRhdGlvbi9kcml2ZXItYXBpL21haWxib3gu
cnN0Cj4gICAgYWRkZWQgYnkgUEFUQ0g0IHNpbmNlIGl0IHdhcyBjaXRpbmcgYSBub24tZXhpc3Rl
bnQgc291cmNlIGZpbGUuCj4KPiBDaGFuZ2VzIHNpbmNlIHYxOgo+ICAtIFJlYmFzZSBvbiBMaW51
eC03LjQtcmMyCj4gIC0gUmVwbGFjZSBQQVRDSDIgdG8gZmFjdG9yLW91dCBwZXItaGFydCBNUFhZ
IHNoYXJlZC1tZW1vcnkgYWNxdWlzaXRpb24KPiAgICB3aXRoIGEgbmV3IHBhdGNoIHRvIFVzZSBp
cnFzYXZlIHRvIHByZXZlbnQgaW50ZXJydXB0IHdoZW4gYWNjZXNzaW5nCj4gICAgTVBYWSBzaGFy
ZWQgbWVtb3J5Cj4gIC0gQWRvcHQgSmFzc2kncyBpbXBsZW1lbnRhdGlvbiBvZiBtYm94X3NlbmRf
bWVzc2FnZV9zeW5jKCkgZnJvbToKPiAgICBodHRwczovL2dpdC5rZXJuZWwub3JnL3B1Yi9zY20v
bGludXgva2VybmVsL2dpdC9qYXNzaWJyYXIvbWFpbGJveC5naXQvbG9nLz9oPWpzYi9yZmMtc3lu
Y2gteGZlcgo+Cj4gQW51cCBQYXRlbCAoMik6Cj4gICBSSVNDLVY6IE1vdmUgY29tbW9uIE1QWFkg
aGVscGVyIHJvdXRpbmVzIHRvIGFyY2gvcmlzY3YKPiAgIFJJU0MtVjogUHJldmVudCBpbnRlcnJ1
cHQgd2hlbiBhY2Nlc3NpbmcgTVBYWSBzaGFyZWQgbWVtb3J5Cj4KPiBKYXNzaSBCcmFyICgzKToK
PiAgIG1haWxib3g6IGFkZCBkaXJlY3Qgc3luY2hyb25vdXMgdHJhbnNtaXQgQVBJCj4gICBtYWls
Ym94OiBkb2N1bWVudCBkaXJlY3Qgc3luY2hyb25vdXMgdHJhbnNtaXQKPiAgIG1haWxib3g6IGNv
bnZlcnQgUklTQy1WIFNCSSBNUFhZIHRvIGRpcmVjdCB0cmFuc21pdAo+Cj4gIERvY3VtZW50YXRp
b24vZHJpdmVyLWFwaS9tYWlsYm94LnJzdCAgICAgICAgICB8IDM0NiArKysrKysrKysrKysrKy0K
PiAgYXJjaC9yaXNjdi9pbmNsdWRlL2FzbS9zYmkuaCAgICAgICAgICAgICAgICAgIHwgIDg2ICsr
Ky0KPiAgYXJjaC9yaXNjdi9rZXJuZWwvTWFrZWZpbGUgICAgICAgICAgICAgICAgICAgIHwgICAy
ICstCj4gIGFyY2gvcmlzY3Yva2VybmVsL3NiaV9tcHh5LmMgICAgICAgICAgICAgICAgICB8IDM0
NCArKysrKysrKysrKysrKysKPiAgZHJpdmVycy9jbGsvY2xrLXJwbWkuYyAgICAgICAgICAgICAg
ICAgICAgICAgIHwgICAzIC0KPiAgZHJpdmVycy9pcnFjaGlwL2lycS1yaXNjdi1ycG1pLXN5c21z
aS5jICAgICAgIHwgICAzIC0KPiAgZHJpdmVycy9tYWlsYm94L21haWxib3guYyAgICAgICAgICAg
ICAgICAgICAgIHwgMTQ0ICsrKysrLQo+ICBkcml2ZXJzL21haWxib3gvcmlzY3Ytc2JpLW1weHkt
bWJveC5jICAgICAgICAgfCA0MTUgKysrLS0tLS0tLS0tLS0tLS0tCj4gIC4uLi9wbWRvbWFpbi9y
aXNjdi9yaXNjdi1ycG1pLWRldmljZS1wb3dlci5jICB8ICAgMyAtCj4gIGluY2x1ZGUvbGludXgv
bWFpbGJveC9yaXNjdi1ycG1pLW1lc3NhZ2UuaCAgICB8ICAxNyArLQo+ICBpbmNsdWRlL2xpbnV4
L21haWxib3hfY2xpZW50LmggICAgICAgICAgICAgICAgfCAgIDkgKy0KPiAgaW5jbHVkZS9saW51
eC9tYWlsYm94X2NvbnRyb2xsZXIuaCAgICAgICAgICAgIHwgIDM4ICsrCj4gIDEyIGZpbGVzIGNo
YW5nZWQsIDEwMDYgaW5zZXJ0aW9ucygrKSwgNDA0IGRlbGV0aW9ucygtKQo+ICBjcmVhdGUgbW9k
ZSAxMDA2NDQgYXJjaC9yaXNjdi9rZXJuZWwvc2JpX21weHkuYwo+CgpDYW4gdGhpcyBzZXJpZXMg
YmUgY29uc2lkZXJlZCBmb3IgTGludXgtNy41ID8KClJlZ2FyZHMsCkFudXAKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcg
bGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRl
YWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
