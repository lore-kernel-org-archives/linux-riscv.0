Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A77B606A332
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 10:58:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FExF9y+0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=ZKDijGNx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CwzdW6/P7sPop1KlmEuYo2yUdjbwvYDePlREqrv6eaM=; b=FExF9y+0K5LkgWgNJj/HICtYkU
	W/r3Yc/psF/D4MFynaodpjm941YDJmW5pzWlf9XtcG64djF+WEr3D/jN075uHA8WIFbEIho9q/KX6
	opAagz+jMujMSzvTI33lq1W6AaUa66Bqdlml4Vvf1mQ5DOAboJF3TH+hWTZp/MAIUZ/Ala3ytrC/y
	EhyEjuYNzaoVbJ+S57xKZ8IRF0FaPAngLeLRBs+97ACZX0BoiBzy/5dmNg8OT9S0fXH03/QjlAxc7
	mxBR+VfSpcF3snElZigNg0FiZJfJpGaTY9Iv7OtkhgJ9P/ikoQijvNTk/NPT8TvqCxqlFRUoJzH/o
	u/czoacw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQzx-000000003h6-169x;
	Fri, 04 Dec 2026 10:58:41 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQzu-000000003fN-2FQr
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 10:58:40 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso642555f8f.3
        for <linux-riscv@lists.infradead.org>; Fri, 04 Dec 2026 02:58:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796381917; cv=none;
        d=google.com; s=arc-20260327;
        b=FbCfOJZWKbrirdQ/+LfwWDFPGGMtTguhlM6+CU9Tnvd5MqKzSlt0cLN3TxjSqLVPYk
         k2dSoRyQDIHnnblacwEW5u0ZvlS1XSA0NxpSJOI543wgSKaiqiN1u38vEOsUaCqgNmTV
         9HniE7MnJ5pJWkTvsH0EJHVaS53D2CbKGBX53wsQxkpamX0V/g+zQnErxUSyiYvF/Nkf
         jU95NyDannQySsDjU5S11olKQwOx5sdxJBZxpgQnPXGPN6ZdVcwyLGYksN+t7+axlUDr
         BDReY8JcOLNS4fIPdijTHYqonJdJJX41iEC69hLjU1NMglnwSSo0xSXqRWAsmm70tzyz
         batA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tGd2auMMnTijwd6EOyF0fq7ozVMHBYfYptbh7pp0K1Y=;
        fh=05fxHDqMg41GgDb2Y5YhvebnFP5XhAwP2bKJcgKVv+k=;
        b=BUPmP5nsSE/XQldsBST7WFCCK6HXIqAQKo23v9qslommJxFCEvBr9CSxcX61gLD3bW
         NqvCngItenX9W9MQ7O3H+mq7UoIWptdIbN0+VdiJYrgX4A4ft6K5FC6CGffnq7zIhvyu
         o7iDPpyhJFa8np5nVbZnz/oCXT515Gc+kuUaKm+HwTd8Jvhdm75fZJZtqm7wvQBhQseF
         7pqaN8ObWFTqMk0a33o13eMp4+yTjNs+5tBWbL/QSO0y1SFzNZgmm/zSxoYhhoIrXBU4
         6/6r8p/ADoCJcp+WmFh1SThrbBGuruz+JwotYJYIOTSGvdpvoLBL5qb+wpO/fRaYyWxf
         xSBg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796381917; x=1796986717; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tGd2auMMnTijwd6EOyF0fq7ozVMHBYfYptbh7pp0K1Y=;
        b=ZKDijGNxvFRbVV8qlf6MKd9+xTkLusUM+GbpskxXL/pV6VNjUCx7nic0JdpiLNx1wc
         R36fvG1eqfUOIhW0xKzs5xX/qfKNtShhm0BaGeHe2dCuFoPBGvFZ5yF2TqqyMlix2qpz
         hKyve194DDtenfTDbFgqQrNxPtjGGGXJJRNMrw49dEjF/gDYbLv1VWgh5IZSN2so4ZOK
         u7QRUTSqKK+EyQsJD7bTQrruua1bqflNIOJ/yje/PlmMbyvLsb5Gxwp9asnGyrqJSP5D
         czD8JZuyLRJheELUJG8V10YoaHiGMxi4dx6g1OdIUQxb54nAWPvHkHqokaoUmJNPX6Z8
         4HjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381917; x=1796986717;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tGd2auMMnTijwd6EOyF0fq7ozVMHBYfYptbh7pp0K1Y=;
        b=SKNUeGzrSEvxmqQdUBCCNk/zvUcGXrv+uu/ngL0QaO7xk9AoQxrL1p+hgGgo+V/WW3
         FqiQHI6lGdbuBzi4EXYVXmN/sl28GkJdmBJ9I5QTxAhDSKX259xPOHnA3USu0hpiEbfn
         NX4f6Q6rLd+fNOuHaL8X0Ft4wu62QfK02YdNvUTQYbXJJ2XeaA14N9ggwL5QBbdCI1sb
         884Igjq3h1XqLqgCdyHDAzy7nvqiNivzfc1lDaDa/9SbeqpDAVqpE4FnBQuJIc/I/E2U
         S5mU8aP3LAcJhMwwaN3LnIvgSOCfVGhLzVfIIi8LxopjQphWqDiubCZADzGAqJ3tG1Tl
         +Sng==
X-Forwarded-Encrypted: i=1; AL+hErEIyALoC1etDPH1QT1HquD68QDnY2M72vUJkK++FjBje/nqD92z7sOaCuF2fi5HMb25F41R6O8ig+nAAA==@lists.infradead.org
X-Gm-Message-State: APuU4Z++Pa3L2NJ6lhAY6uNLN1fSqdAxXY3OL+B+fwWzmOj4MgAqzLqA
	Arm1ASBaN3LUGzVpwZ1BbdoL0LO8GMSExlO3zp2vgWFiI8ItPQTJaRai5+NCUJcB6ffnHMBvuFa
	2/E5HqWnizsmhgHRpIsnxP2HtA5nUEKw7QzsjAsQuCA==
X-Gm-Gg: AZFdTZeV3ODoX+OcT1S0+nw0O81JYdAIomra45Pm6uTX023d7/JmPae5ODbnprGk2MZ
	LuEC04sw7AE7XxwYmSeFekyZoFDTSKM3wZMsrSLuenTsPZpXFvrcO3CerQWckGAhTX0DOJiboDV
	ktBE1C+7kxXgH3MAwUxBm0a8nqdKOYAg/9MGa/OSPnXrL7hmUaKQzBkfCe31xdIehY2OqTos7uy
	weY5MRRhtJVZS/W2Yu+6rl8t5f3IgjF66+11BjK13eMUmjdx+enERLA3/euEgVob7g/IW7rrioo
	7mR5TPRbUz+MwlRvQy0a6Mg8sg4td7A2OTUp3TCsJPc41Ly1I/Q8wenNh3SNr2x2gurD3FAYzgq
	hMsiLLj8wQbwYI2AzoUPDBfXFrgKKdVMXaoBc0nG3Zg4Qwa6+j2flQOQzyezjJA5Gg+kQq+7w9N
	JZGbwPMOjpIV8gnBj9bQAXnfim5OBUymh0uFTm+QEmLK17d/iVRAm2pEk=
X-Received: by 2002:a05:6000:2881:b0:48d:f99d:a0d3 with SMTP id
 ffacd0b85a97d-4d1eb8cd405mr2879285f8f.46.1796381916605; Fri, 04 Dec 2026
 02:58:36 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261116040049.1795610-1-anup.patel@oss.qualcomm.com>
 <20261116040049.1795610-5-anup.patel@oss.qualcomm.com> <CAFR3w357Qa1yk+Xdk4nFvaw-E9L53ieMyadanaZLqNivYPA2Kw@mail.gmail.com>
In-Reply-To: <CAFR3w357Qa1yk+Xdk4nFvaw-E9L53ieMyadanaZLqNivYPA2Kw@mail.gmail.com>
From: Anup Patel <anup@brainfault.org>
Date: Fri, 4 Dec 2026 16:28:24 +0530
X-Gm-Features: Aa3M54rz2asauvGF4yk304gGvsAFT14xqUtX2bUIVviVAiCA4ivJFQ_aVRqvRQ0
Message-ID: <CAAhSdy1n=ODNs8XFsBEu2kT7TmD4j-QF5X4ZG38adkGMzhawAA@mail.gmail.com>
Subject: Re: [PATCH v2 4/5] mailbox: document direct synchronous transmit
To: Rahul Pathak <rahul.pathak@oss.qualcomm.com>
Cc: Anup Patel <anup.patel@oss.qualcomm.com>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Paul Walmsley <pjw@kernel.org>, Rahul Pathak <rahul@summations.net>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Jassi Brar <jassisinghbrar@gmail.com>, 
	Sunil V L <sunilvl@oss.qualcomm.com>, 
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>, Atish Patra <atish.patra@linux.dev>, 
	Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_025838_713426_3D10EFAA 
X-CRM114-Status: GOOD (  10.03  )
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
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gU3VuLCBOb3YgMjksIDIwMjYgYXQgOToyM+KAr0FNIFJhaHVsIFBhdGhhawo8cmFodWwucGF0
aGFrQG9zcy5xdWFsY29tbS5jb20+IHdyb3RlOgo+Cj4gPgo+ID4KPiA+ICsgICAgIC0gVW5jaGFu
Z2VkOyBpdCBvbmx5IHJlcG9ydHMgY2hhbm5lbCBvd25lcnNoaXAuCj4gPiArCj4gPiArRGVidWdn
aW5nIGFpZHMgcHJvdmlkZWQgYnkgdGhlIGZyYW1ld29yayBhcmUKPiA+ICtgYGxvY2tkZXBfYXNz
ZXJ0X25vdF9oZWxkKCZjaGFuLT5sb2NrKWBgIGluIGJvdGggZGlyZWN0IHdyYXBwZXJzLAo+ID4g
K2BgbWlnaHRfc2xlZXAoKWBgIGluIHRoZSBzbGVlcGFibGUgd3JhcHBlciwgdHhkb25lIG1pc3Vz
ZSB3YXJuaW5ncywgYW5kCj4gPiArcmVnaXN0cmF0aW9uLXRpbWUgY2FwYWJpbGl0eSB2YWxpZGF0
aW9uLiAgYGBDT05GSUdfREVCVUdfQVRPTUlDX1NMRUVQYGAgYW5kCj4gPiArYGBDT05GSUdfUFJP
VkVfTE9DS0lOR2BgIGNhdGNoIGNvbnRyb2xsZXIgYnVncyB0aGF0IHRoZSBmcmFtZXdvcmsgY2Fu
bm90Cj4gPiArZGV0ZWN0IHN0YXRpY2FsbHkuCj4gPiArCj4gPiArVGhlIEtVbml0IHN1aXRlIGlu
IGBgZHJpdmVycy9tYWlsYm94L21haWxib3gtc3luYy10ZXN0LmNgYCBleGVyY2lzZXMgdGhlCj4K
PiBJIGFwcGxpZWQgdGhpcyBzZXJpZXMgYnV0IGNvdWxkbid0IGZpbmQgdGhpcyBmaWxlLCBpcyB0
aGlzIGEgdHlwbz8KCkxvb2tzIGxpa2UgYGBkcml2ZXJzL21haWxib3gvbWFpbGJveC1zeW5jLXRl
c3QuY2BgIGlzIG5vdCB5ZXQgdXBzdHJlYW1lZApzbyBmb3Igbm93IGxldCBtZSBkcm9wIHRoaXMg
bGFzdCBwYXJhZ3JhcGguCgpSZWdhcmRzLApBbnVwCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGludXgtcmlz
Y3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
