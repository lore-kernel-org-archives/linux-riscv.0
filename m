Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41DF3606A324
	for <linux-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 20:27:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NTahXGjW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UhFjOJ02
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WSmCnCKtHJuvF9uga8ciGx/W7veUfHeIeJj610n9h68=; b=NTahXGjW7TPymqhlsI2TT4qOdY
	M26dgtk5VWbwfihBk9JnjQ4Nd29uwzI49fscyM3HY7KBEs9dPpSFH2k0rdx64ZFJkQRVUb5ZhV3DM
	W5CL9yL1I8/LZ3cmM8J2qyT/oALSVDTuAQ7zWr9IG2mWKHeDz8L8sp/YLKqobri8wlo6Zv1Yp0S/O
	qYj7QImZfypNX+HXDSyCSvSUShgkE3KbtuXWzdYMyyokvIUJFHNInqqiEjXDMiaRVCVuqbcywsUyj
	P3LhCUeZud36RPxC5AuDcUEdN11MadEo/6ej7RCd2mKkh+zJ/InUO0rj9GCLgd000VHDq+n51kncU
	Trv6f5Rg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdZ7R-0000000BYiU-0g7a;
	Tue, 15 Dec 2026 20:27:29 +0000
Received: from mail-oi1-x235.google.com ([2607:f8b0:4864:20::235])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdZ7N-0000000BYhr-2kma
	for linux-riscv@lists.infradead.org;
	Tue, 15 Dec 2026 20:27:27 +0000
Received: by mail-oi1-x235.google.com with SMTP id 5614622812f47-55650fe1f0dso728976b6e.2
        for <linux-riscv@lists.infradead.org>; Tue, 15 Dec 2026 12:27:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797366444; cv=none;
        d=google.com; s=arc-20260327;
        b=mQUMn6W5KSAD3Y7rImOYib7ggG1JUFgpQ9yfTCJ+1LFdCmtjCTUuJ8T3M4L2WFPsOm
         3rqbLiRvtzO9g5LkrFm4XigCRZH7F4HIOyN0SmTchkgxphKmscQ5OX+ewDs7rtovVLCF
         L3IBxqkGfNOs1MJm4CFOzFz9mmCVsHTWp/7MOw76MbCg6v9wr6A9u8Ll9soPK5p2gFrD
         jngdPbDUtXl2k+Aohddbluqfd793ETGlBofxHFEvO+BnCbm40uCI57xMxiRDZaMcFzuY
         2/0RPBd8xK4XQ1AglGb53WCzzfPUqkW/tF6v1WvkYxlK8ClFiJAOMqAEE6axpo2pl5fL
         xgOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3GMpgr+p5x0x1LLFY/NqEzSNNnmrVQc+AO27BPnRKr0=;
        fh=oty6niNbvvKHUTcpjNJf1g7FcEyu6paTJUYjO+EFDyM=;
        b=IYabv66aXTXVFWHgKiHVOZ5d+vM7/9F2zUUkXmqQBxcN27n/Ov6GcvnpzmwSKSAN0v
         wsooRGvRCCIbE5p8xjbRYsaFLSiI4DhdtnpFKAG6LowtrNF4UJhLQJK23lRMjGaKz06Z
         TQE7Tl5tcACWMOT0a6MnkK1PTc+tpsjzb6wv9jM58gVV1saeR92qANsxOVajfGlhkI5k
         6p4NRRNe9nBasj/xZAlJTITpe62VvcJU6oQINGc1y+W/MQf//8iszQmE/RnTzLyZyBWi
         7v5Mnv0sjgLkwWnwDzRGGIacafnOHWlqFoGeBMJKE8uERMIj2IUVY6f5SK3G2HiyWUm5
         B8Xw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797366444; x=1797971244; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3GMpgr+p5x0x1LLFY/NqEzSNNnmrVQc+AO27BPnRKr0=;
        b=UhFjOJ02SfvAj9cGl/sSeW4anCa8mWqd6FsA7d98fsq6tWtLT5A60Yufv2Ap6FshCV
         j74/cM6Gar6R2nO2CvWe23EOXAKsLdTCSPEVnOv8TLyPxbifuxPIzoj0/+iQZQ4zkboO
         RcYTeaoH/DK3Fp4iBSqhh/a67aPv1hfwOoBz59d7OXsryDsVp8F7qJtVLe9IjU00fcuc
         c7wC+HyiqB6hfXt4KvRMhDEo2UE0wEut7YHnfvFskS8c/tHZ4+clj7SSOdxQXX2cmh4g
         o/lVfgQXdRXfVmWd7to11+a5wpHTJeTOEqJGPY1jkq/8MFOCmx3c2kpKcCvu8z4X0N1P
         yCIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797366444; x=1797971244;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3GMpgr+p5x0x1LLFY/NqEzSNNnmrVQc+AO27BPnRKr0=;
        b=QRjSu6YvUJEOxP+6Ycc//MPsU5yJyWy2gxB69eWxTtlnOvAn+DsdRyIKkUIJ4YCzzP
         qyBAw5ylg7Rj2ncx6qtDiUIaZm9XwR0JrKYlzJqC/twAvJhJcTLboYOL4de3iAfqbPjs
         ED/ZvsaI8CADQZW9xgoSTEh7SbUZyT8hfhKva9Wji+bQ12Kh3zxQ28v5F7jhUuznF0yb
         LskefQlAz2EI7p8EiE0qS7NTnuZKn8SQgkdtoaWEVDdJqLSkjOAHOjaaQHvplg/G4vja
         nkCfzUEFlI+T9vTqO+Uyb7uP0IyG3LmB/ZgPQKck29ebbpKqxTaVM1twL4D4IAEaZmq+
         qHKg==
X-Forwarded-Encrypted: i=1; AL+hErGXPOmvoJfMkKEVor8AQ5RxtXdUDoJNyktiNC7yzU5iZtd6OhwDfTYAThjkdCQ/RTPWVLoZVAbzewyrYg==@lists.infradead.org
X-Gm-Message-State: AB4q+uH5e8R5zPpYGvkrpaAR95i+I3CA6z4/JE1EOKBU1a67vlqeqLV2
	Utglfj5SB2oe97PsKKy6IojsUSXIgzrOqyVB/fao0BUzg6ASizIIRmXSAoB5WS8NK5YYiCknJzI
	UzLsupnCu+ffz0fHiPK0XaS+p8VbrJbg=
X-Gm-Gg: AZFdTZeQ40+/92wVSje/kn1TaU1fcZJbWhHrP5wVbGrJRkCkBVu3m5oAZ8Rg7UN8Tzo
	CqrqFHJx71YhWyLsESZLOmtsmAqAyulUnfnF39VAmPYZtKFTQ+iBQYdwBXZ8aGYSgfQtY5Sm8Ay
	ixaEi+gSdav4grmjRSXtKK89JHz8pF/Z1hkuQmP7qSK6aZkLI9b6gXKUAlEx0endlmrOiam/WZ3
	ke80aI+kGzxh0AKT8qXDpOBgjE1qne8ToCUwx3X+6S8OCJjtWAqn44Ncm65SHkDO/SFY4n+O3hF
	eZUboo+vIFzDJ2RiQ+A4pnCWDQj9eSejYE5QYQj24bN3jXlS3AlefLxF64Fp15b7mBygTbf9NO4
	vE7DGMM6iITujJ2XxmMucUeuiOrh69GFbFg0yucIAg9k2kAs+NICVZg44IrTa9xhHMGW2UFWE
X-Received: by 2002:a05:6808:320c:b0:580:3763:b385 with SMTP id
 5614622812f47-581f2248550mr769529b6e.63.1797366443656; Tue, 15 Dec 2026
 12:27:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204111504.3362889-1-anup.patel@oss.qualcomm.com> <CAAhSdy2je4-1+9dyv3CtUjURFXxJbNDmBZAA9j+PkztGDmZ+nw@mail.gmail.com>
In-Reply-To: <CAAhSdy2je4-1+9dyv3CtUjURFXxJbNDmBZAA9j+PkztGDmZ+nw@mail.gmail.com>
From: Jassi Brar <jassisinghbrar@gmail.com>
Date: Tue, 15 Dec 2026 15:27:11 -0500
X-Gm-Features: Aa3M54qXqiR9U4HnGtvCM-wzCNmTrkQrLm2HcBvpEz51qsI3VpQExQGvgXsrYAw
Message-ID: <CABb+yY3z4EcZn8vf5aDNtoOUH-8xmNgg4dhFktDdxdGB99+2UA@mail.gmail.com>
Subject: Re: [PATCH v3 0/5] Parallel message send using SBI MPXY
To: Anup Patel <anup@brainfault.org>
Cc: Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>, 
	Rahul Pathak <rahul@summations.net>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Sunil V L <sunilvl@oss.qualcomm.com>, 
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>, Atish Patra <atish.patra@linux.dev>, 
	Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org, 
	Anup Patel <anup.patel@oss.qualcomm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_122725_701644_1384C808 
X-CRM114-Status: GOOD (  19.00  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCBEZWMgMTUsIDIwMjYgYXQgODoxNuKAr0FNIEFudXAgUGF0ZWwgPGFudXBAYnJhaW5m
YXVsdC5vcmc+IHdyb3RlOgo+Cj4gSGkgSmFzc2ksCj4KPiBPbiBGcmksIERlYyA0LCAyMDI2IGF0
IDQ6NDXigK9QTSBBbnVwIFBhdGVsIDxhbnVwLnBhdGVsQG9zcy5xdWFsY29tbS5jb20+IHdyb3Rl
Ogo+ID4KPiA+IFRoaXMgc2VyaWVzIHByaW1hcmlseSBleHRlbmRzIG1haWxib3ggZnJhbWV3b3Jr
IGFuZCBTQkkgTVBYWSBtYWlsYm94Cj4gPiBkcml2ZXIgdG8gYWxsb3cgc2VuZGluZyBtZXNzYWdl
cyBpbi1wYXJhbGxlbCBmcm9tIG11bHRpcGxlIENQVXMuIEl0Cj4gPiBhbHNvIHNlcnZlcyBhcyBw
ZXJwYXJhdG9yeSBzZXJpZXMgZm9yIHRoZSB1cGNvbWluZyBSSVNDLVYgQUNQSSBFSU5KCj4gPiBz
dXBwb3J0IGFuZCBSSVNDLVYgVEVFIHN1cHBvcnQuCj4gPgo+ID4gVGhlc2UgcGF0Y2hlcyBjYW4g
YWxzbyBiZSBmb3VuZCBpbiB0aGUgcmlzY3ZfbXB4eV9pbXBfdjMgYnJhbmNoIGF0Ogo+ID4gaHR0
cHM6Ly9naXRodWIuY29tL2F2cGF0ZWwvbGludXguZ2l0Cj4gPgo+ID4gQ2hhbmdlcyBzaW5jZSB2
MjoKPiA+ICAtIFJlYmFzZSBvbiBMaW51eC03LjQtcmM1Cj4gPiAgLSBBZGRlZCB0eF9sZW4gY2hl
Y2tzIGluIHNiaV9tcHh5X3NlbmRfbWVzc2FnZV93aXRoX3Jlc3AoKSBhbmQKPiA+ICAgIHNiaV9t
cHh5X3NlbmRfbWVzc2FnZV93aXRob3V0X3Jlc3AoKSBmb3IgUEFUQ0gxCj4gPiAgLSBEcm9wcGVk
IGxhc3QgcGFyYWdyYXBoIGluIERvY3VtZW50YXRpb24vZHJpdmVyLWFwaS9tYWlsYm94LnJzdAo+
ID4gICAgYWRkZWQgYnkgUEFUQ0g0IHNpbmNlIGl0IHdhcyBjaXRpbmcgYSBub24tZXhpc3RlbnQg
c291cmNlIGZpbGUuCj4gPgo+ID4gQ2hhbmdlcyBzaW5jZSB2MToKPiA+ICAtIFJlYmFzZSBvbiBM
aW51eC03LjQtcmMyCj4gPiAgLSBSZXBsYWNlIFBBVENIMiB0byBmYWN0b3Itb3V0IHBlci1oYXJ0
IE1QWFkgc2hhcmVkLW1lbW9yeSBhY3F1aXNpdGlvbgo+ID4gICAgd2l0aCBhIG5ldyBwYXRjaCB0
byBVc2UgaXJxc2F2ZSB0byBwcmV2ZW50IGludGVycnVwdCB3aGVuIGFjY2Vzc2luZwo+ID4gICAg
TVBYWSBzaGFyZWQgbWVtb3J5Cj4gPiAgLSBBZG9wdCBKYXNzaSdzIGltcGxlbWVudGF0aW9uIG9m
IG1ib3hfc2VuZF9tZXNzYWdlX3N5bmMoKSBmcm9tOgo+ID4gICAgaHR0cHM6Ly9naXQua2VybmVs
Lm9yZy9wdWIvc2NtL2xpbnV4L2tlcm5lbC9naXQvamFzc2licmFyL21haWxib3guZ2l0L2xvZy8/
aD1qc2IvcmZjLXN5bmNoLXhmZXIKPiA+Cj4gPiBBbnVwIFBhdGVsICgyKToKPiA+ICAgUklTQy1W
OiBNb3ZlIGNvbW1vbiBNUFhZIGhlbHBlciByb3V0aW5lcyB0byBhcmNoL3Jpc2N2Cj4gPiAgIFJJ
U0MtVjogUHJldmVudCBpbnRlcnJ1cHQgd2hlbiBhY2Nlc3NpbmcgTVBYWSBzaGFyZWQgbWVtb3J5
Cj4gPgo+ID4gSmFzc2kgQnJhciAoMyk6Cj4gPiAgIG1haWxib3g6IGFkZCBkaXJlY3Qgc3luY2hy
b25vdXMgdHJhbnNtaXQgQVBJCj4gPiAgIG1haWxib3g6IGRvY3VtZW50IGRpcmVjdCBzeW5jaHJv
bm91cyB0cmFuc21pdAo+ID4gICBtYWlsYm94OiBjb252ZXJ0IFJJU0MtViBTQkkgTVBYWSB0byBk
aXJlY3QgdHJhbnNtaXQKPiA+Cj4gPiAgRG9jdW1lbnRhdGlvbi9kcml2ZXItYXBpL21haWxib3gu
cnN0ICAgICAgICAgIHwgMzQ2ICsrKysrKysrKysrKysrLQo+ID4gIGFyY2gvcmlzY3YvaW5jbHVk
ZS9hc20vc2JpLmggICAgICAgICAgICAgICAgICB8ICA4NiArKystCj4gPiAgYXJjaC9yaXNjdi9r
ZXJuZWwvTWFrZWZpbGUgICAgICAgICAgICAgICAgICAgIHwgICAyICstCj4gPiAgYXJjaC9yaXNj
di9rZXJuZWwvc2JpX21weHkuYyAgICAgICAgICAgICAgICAgIHwgMzQ0ICsrKysrKysrKysrKysr
Kwo+ID4gIGRyaXZlcnMvY2xrL2Nsay1ycG1pLmMgICAgICAgICAgICAgICAgICAgICAgICB8ICAg
MyAtCj4gPiAgZHJpdmVycy9pcnFjaGlwL2lycS1yaXNjdi1ycG1pLXN5c21zaS5jICAgICAgIHwg
ICAzIC0KPiA+ICBkcml2ZXJzL21haWxib3gvbWFpbGJveC5jICAgICAgICAgICAgICAgICAgICAg
fCAxNDQgKysrKystCj4gPiAgZHJpdmVycy9tYWlsYm94L3Jpc2N2LXNiaS1tcHh5LW1ib3guYyAg
ICAgICAgIHwgNDE1ICsrKy0tLS0tLS0tLS0tLS0tLQo+ID4gIC4uLi9wbWRvbWFpbi9yaXNjdi9y
aXNjdi1ycG1pLWRldmljZS1wb3dlci5jICB8ICAgMyAtCj4gPiAgaW5jbHVkZS9saW51eC9tYWls
Ym94L3Jpc2N2LXJwbWktbWVzc2FnZS5oICAgIHwgIDE3ICstCj4gPiAgaW5jbHVkZS9saW51eC9t
YWlsYm94X2NsaWVudC5oICAgICAgICAgICAgICAgIHwgICA5ICstCj4gPiAgaW5jbHVkZS9saW51
eC9tYWlsYm94X2NvbnRyb2xsZXIuaCAgICAgICAgICAgIHwgIDM4ICsrCj4gPiAgMTIgZmlsZXMg
Y2hhbmdlZCwgMTAwNiBpbnNlcnRpb25zKCspLCA0MDQgZGVsZXRpb25zKC0pCj4gPiAgY3JlYXRl
IG1vZGUgMTAwNjQ0IGFyY2gvcmlzY3Yva2VybmVsL3NiaV9tcHh5LmMKPiA+Cj4KPiBDYW4gdGhp
cyBzZXJpZXMgYmUgY29uc2lkZXJlZCBmb3IgTGludXgtNy41ID8KPgpJIHdpbGwgcGljayBwMyBh
bmQgcDQsIHdoaWxlIHRoZSBwNSBnb2VzIHZpYSByaXNjLXYuICBvaz8KClJlZ2FyZHMKSmFzc2kK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LXJp
c2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9s
aXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
