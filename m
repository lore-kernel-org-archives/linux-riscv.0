Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09199606A332
	for <linux-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 05:45:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LVMT86lm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=M3ZLak20
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3FZ8CgrBPsnlrxEV5YFkg6iim6yvKXAfkO+FO2qV17Y=; b=LVMT86lmRZm7EvUzXQrmAUxlh2
	RpJvSgW5L4Wsd2oIlcgX13pVan2rRSsdiAdz6gaGGWrinaL8ut8nM39p1qQGdrip0ab50Ur0+kJ0M
	WBM7W4rLcwtE3P6HsioYT4g06QY0VP8gqlL49eWgjRFM0SsciceFegCxa/6+FQYQgWQjRWBvGNxgb
	sqNz9zXvxUVJGeTkrZ/odZUHvFDgBOln1NgxEYJQL77vaUDUEeGfF+FKC5PQjS71bV48XOqGa2vlD
	G6Tc1copCdbblxnYrSoyYva2rvSFvxHhFRQ/g7a7wMj88uLRBv4myHDngCNkicEqmVbqAQ9y6xvcS
	8Wc9Y2ew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhp0-0000000Cbhm-19qX;
	Wed, 16 Dec 2026 05:45:02 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhox-0000000Cbfu-0CCd
	for linux-riscv@lists.infradead.org;
	Wed, 16 Dec 2026 05:45:00 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so12104155e9.2
        for <linux-riscv@lists.infradead.org>; Tue, 15 Dec 2026 21:44:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797399897; cv=none;
        d=google.com; s=arc-20260327;
        b=qz5tJWNPQHyZQw+dC6abQw2oZXtCBYb2mUHGq0izp7fACjyf7zOZ9ba0xQgNgGnGnM
         WYhQISx0611PSTGRbwGIiH02bBXHZyMS6RHs1I+8u2NSlLZ4Mb7zrvsm/hvfMmPu2ZqW
         CKUICCnhmb6/bU1yoypdiXJzCuZeE++ouJRAzI9lGfkkbxIR2v3zedj/t7QFDSp+eGQ3
         tkttNoaA/1jE80PYNtZyBwo7ctPiepWgY4NaxQqKxKU7kd/JZm0qh5/Wb06JoeJIOqJM
         25HKKVRY1St76FPwSwVJmhSplYqf5KrR5uoio+W2Fm0/A33Y8XypuEp8RFHVt7xYqpas
         4ojw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hv2zu9VZXIvL0aYVB0WjAMYSpR2U6VNgdI1zjrssTPU=;
        fh=tcdTftmfe0USQGJi652Yemw6WKB52OZd30E6mtd/+oE=;
        b=kz5dfQRnzGScqbukSVIsjf4uVVp4+TXmRM9NVN4bb8nGuPVPQpV6lEoUQz3ogys/Io
         YLs/R+9CLl2DQAMsgviy/Dt7jZOi2Or7EGY9N4yno+rwPNhK21U+1ecLGvNMwTNhXetd
         cevMT3QZuNsB4nSBkq8Ep8ZYNkcRayk9MqjrXLVCk5KSEuxsdcqgtHHuBZefvm/9YAAD
         RWYBeDJVOTKVizlR88BgtsnIG8FgZ4k44dDKhfEZSxqU1zDfpXRmiisW8WKjPpJQ2AbB
         jic252+up+Tan++ALgfcvwPcijBy2d44iK11/Wlv35FjC16VrPzsSjDl8rLN16AHBy/4
         FHhA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797399897; x=1798004697; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hv2zu9VZXIvL0aYVB0WjAMYSpR2U6VNgdI1zjrssTPU=;
        b=M3ZLak20nNyqnjwqbR10D46wIYaavAojhNeaV9zre/m++qxSAwOwiafrciyr89DdLN
         VKmbP7giHXyZVjdJkllFB5qmay9ddIThlF9vwTbBdAo/d+G61eB1swXmLNrZNllAdDY3
         z+KgoO59dbVlIq9cSNL5zI6CKqDN6pJM0BOd8AUFvMMyVbV6/LIzC79IWEJzQ8KZUqFk
         2dpGkVTvCsJn6SP5BFZ1mRLZWHjFZ+Fv7wNa7PBHERdDWpvfDSCqoNstFoxa8QQhH3Kl
         0U1jXaIBnpFQ4YBM6g7xDcTjPijwVzYSXmQBdf+d7wcGgB312evys9J19R0Y9EN1rJid
         IoRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797399897; x=1798004697;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hv2zu9VZXIvL0aYVB0WjAMYSpR2U6VNgdI1zjrssTPU=;
        b=eKs/zpSHjxwfTk5Vpm9GUGL8GJ2hgsX40mHihuf/imoyDAMRZDUEZdkjVud/rqpgQ0
         EsDsex31R/YpFyYpeyUZT2D2TujwEUiGE2uFD5Ly2Gku4TY7CYPt5yt2EdkvpS7qKKVl
         IXdNI+FP0GBiDKU8TKOjVoPV5TgLXE7CLc3pZ6h4PitcSccSedHc7WFW2arOXd2FEnGe
         nOlzK9kR29E4OLHhNulwJKsjjb2AVrJrdxg0pF7pDbDjmXsdy9cABVqwuMwF411ADBqZ
         vP6o6rsFOSEEhkt6SQATPWRkRPFqaqYG08Go7yuLTdSbMq37Gv+Wr0x0mmKEecnT1hnO
         UPjg==
X-Forwarded-Encrypted: i=1; AL+hErHfgBf73lUiNZcqBdO8lxWxwOAD99Utq6Jv1AtL30198FMBCicX5Kd1oikSVRfNSyy3L7pVADwuahMr1g==@lists.infradead.org
X-Gm-Message-State: AB4q+uFgtX1d2bhKbgpXOznhRT0/rxsU09KrDItCeyCp8eMHRT4QuLNM
	Fd03UUbfQMmv2jb0C3XD+OJ875de3ljxFMHIVwUR3AUcyk3aEHarQZKB74D/0jFf8EDuxQ8UO+M
	n7JDLZLeKTnvR/e9z0oFK9j96sl4/ls1as99jFFrNGQ==
X-Gm-Gg: AZFdTZf6L2Svjav82flUWWe8mYKqiW+fmAhD3GaTbNQFUt6fdSIZGSnuTJwW2u6h84R
	/XM4lWTN6iz9R5ALwDhpM8YYhW1sN/W1XHSG7UWIymUPcAJSU9RUpghKwbn5lDq8+Y6sBAg6H30
	Saf4Ex5K20R2M5bHmZZJwH0RD8bPbiUdh4uLj3OGg8CU6DrCdKq/dqx0dxc02l9wnTYJQKb7gtr
	NF20PJsYlGxYZTh99EIXMWv+eBHQTAOodPqlXcIMSbQdWNakg+tpD2hEalxf/1mvAvEjoiKNaJs
	96LDg/yIoa44KaTp0ewLKuxKqZW3RDOIKpNZyiehhVWP55Yn4ht57sshm1/Nw2wGSUgmX7aJlXA
	phRlOAfcGHXcoGURi5sK8lj1XWdew6inu1hhUCTxpObREoXmD315FX5BTArPC21hhN7rzrl3ECn
	TdRfJrkzY+rjpQkWAqbfpetGxNOxgsDZbv8DdDw8A02RLYe/X44PcHyYR3iguec2laeUkrCu3i1
	J6q
X-Received: by 2002:a05:600c:3496:b0:4bc:1347:f92d with SMTP id
 5b1f17b1804b1-4bd92d0cb95mr24018955e9.8.1797399896605; Tue, 15 Dec 2026
 21:44:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204111504.3362889-1-anup.patel@oss.qualcomm.com>
 <CAAhSdy2je4-1+9dyv3CtUjURFXxJbNDmBZAA9j+PkztGDmZ+nw@mail.gmail.com> <CABb+yY3z4EcZn8vf5aDNtoOUH-8xmNgg4dhFktDdxdGB99+2UA@mail.gmail.com>
In-Reply-To: <CABb+yY3z4EcZn8vf5aDNtoOUH-8xmNgg4dhFktDdxdGB99+2UA@mail.gmail.com>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 16 Dec 2026 11:14:45 +0530
X-Gm-Features: Aa3M54pEqR_TpYlNenSmnrexVzgjQ4HU0XFBEG0reGhbdk303HT_Doe8VoGKbhc
Message-ID: <CAAhSdy0-KB=YigZtZE-sQpiOr5RDeVa7PeeF4W2E=MToxke2vw@mail.gmail.com>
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
X-CRM114-CacheID: sfid-20261215_214459_115151_5ACC51A8 
X-CRM114-Status: GOOD (  22.32  )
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgSmFzc2ksCgpPbiBXZWQsIERlYyAxNiwgMjAyNiBhdCAxOjU34oCvQU0gSmFzc2kgQnJhciA8
amFzc2lzaW5naGJyYXJAZ21haWwuY29tPiB3cm90ZToKPgo+IE9uIFR1ZSwgRGVjIDE1LCAyMDI2
IGF0IDg6MTbigK9BTSBBbnVwIFBhdGVsIDxhbnVwQGJyYWluZmF1bHQub3JnPiB3cm90ZToKPiA+
Cj4gPiBIaSBKYXNzaSwKPiA+Cj4gPiBPbiBGcmksIERlYyA0LCAyMDI2IGF0IDQ6NDXigK9QTSBB
bnVwIFBhdGVsIDxhbnVwLnBhdGVsQG9zcy5xdWFsY29tbS5jb20+IHdyb3RlOgo+ID4gPgo+ID4g
PiBUaGlzIHNlcmllcyBwcmltYXJpbHkgZXh0ZW5kcyBtYWlsYm94IGZyYW1ld29yayBhbmQgU0JJ
IE1QWFkgbWFpbGJveAo+ID4gPiBkcml2ZXIgdG8gYWxsb3cgc2VuZGluZyBtZXNzYWdlcyBpbi1w
YXJhbGxlbCBmcm9tIG11bHRpcGxlIENQVXMuIEl0Cj4gPiA+IGFsc28gc2VydmVzIGFzIHBlcnBh
cmF0b3J5IHNlcmllcyBmb3IgdGhlIHVwY29taW5nIFJJU0MtViBBQ1BJIEVJTkoKPiA+ID4gc3Vw
cG9ydCBhbmQgUklTQy1WIFRFRSBzdXBwb3J0Lgo+ID4gPgo+ID4gPiBUaGVzZSBwYXRjaGVzIGNh
biBhbHNvIGJlIGZvdW5kIGluIHRoZSByaXNjdl9tcHh5X2ltcF92MyBicmFuY2ggYXQ6Cj4gPiA+
IGh0dHBzOi8vZ2l0aHViLmNvbS9hdnBhdGVsL2xpbnV4LmdpdAo+ID4gPgo+ID4gPiBDaGFuZ2Vz
IHNpbmNlIHYyOgo+ID4gPiAgLSBSZWJhc2Ugb24gTGludXgtNy40LXJjNQo+ID4gPiAgLSBBZGRl
ZCB0eF9sZW4gY2hlY2tzIGluIHNiaV9tcHh5X3NlbmRfbWVzc2FnZV93aXRoX3Jlc3AoKSBhbmQK
PiA+ID4gICAgc2JpX21weHlfc2VuZF9tZXNzYWdlX3dpdGhvdXRfcmVzcCgpIGZvciBQQVRDSDEK
PiA+ID4gIC0gRHJvcHBlZCBsYXN0IHBhcmFncmFwaCBpbiBEb2N1bWVudGF0aW9uL2RyaXZlci1h
cGkvbWFpbGJveC5yc3QKPiA+ID4gICAgYWRkZWQgYnkgUEFUQ0g0IHNpbmNlIGl0IHdhcyBjaXRp
bmcgYSBub24tZXhpc3RlbnQgc291cmNlIGZpbGUuCj4gPiA+Cj4gPiA+IENoYW5nZXMgc2luY2Ug
djE6Cj4gPiA+ICAtIFJlYmFzZSBvbiBMaW51eC03LjQtcmMyCj4gPiA+ICAtIFJlcGxhY2UgUEFU
Q0gyIHRvIGZhY3Rvci1vdXQgcGVyLWhhcnQgTVBYWSBzaGFyZWQtbWVtb3J5IGFjcXVpc2l0aW9u
Cj4gPiA+ICAgIHdpdGggYSBuZXcgcGF0Y2ggdG8gVXNlIGlycXNhdmUgdG8gcHJldmVudCBpbnRl
cnJ1cHQgd2hlbiBhY2Nlc3NpbmcKPiA+ID4gICAgTVBYWSBzaGFyZWQgbWVtb3J5Cj4gPiA+ICAt
IEFkb3B0IEphc3NpJ3MgaW1wbGVtZW50YXRpb24gb2YgbWJveF9zZW5kX21lc3NhZ2Vfc3luYygp
IGZyb206Cj4gPiA+ICAgIGh0dHBzOi8vZ2l0Lmtlcm5lbC5vcmcvcHViL3NjbS9saW51eC9rZXJu
ZWwvZ2l0L2phc3NpYnJhci9tYWlsYm94LmdpdC9sb2cvP2g9anNiL3JmYy1zeW5jaC14ZmVyCj4g
PiA+Cj4gPiA+IEFudXAgUGF0ZWwgKDIpOgo+ID4gPiAgIFJJU0MtVjogTW92ZSBjb21tb24gTVBY
WSBoZWxwZXIgcm91dGluZXMgdG8gYXJjaC9yaXNjdgo+ID4gPiAgIFJJU0MtVjogUHJldmVudCBp
bnRlcnJ1cHQgd2hlbiBhY2Nlc3NpbmcgTVBYWSBzaGFyZWQgbWVtb3J5Cj4gPiA+Cj4gPiA+IEph
c3NpIEJyYXIgKDMpOgo+ID4gPiAgIG1haWxib3g6IGFkZCBkaXJlY3Qgc3luY2hyb25vdXMgdHJh
bnNtaXQgQVBJCj4gPiA+ICAgbWFpbGJveDogZG9jdW1lbnQgZGlyZWN0IHN5bmNocm9ub3VzIHRy
YW5zbWl0Cj4gPiA+ICAgbWFpbGJveDogY29udmVydCBSSVNDLVYgU0JJIE1QWFkgdG8gZGlyZWN0
IHRyYW5zbWl0Cj4gPiA+Cj4gPiA+ICBEb2N1bWVudGF0aW9uL2RyaXZlci1hcGkvbWFpbGJveC5y
c3QgICAgICAgICAgfCAzNDYgKysrKysrKysrKysrKystCj4gPiA+ICBhcmNoL3Jpc2N2L2luY2x1
ZGUvYXNtL3NiaS5oICAgICAgICAgICAgICAgICAgfCAgODYgKysrLQo+ID4gPiAgYXJjaC9yaXNj
di9rZXJuZWwvTWFrZWZpbGUgICAgICAgICAgICAgICAgICAgIHwgICAyICstCj4gPiA+ICBhcmNo
L3Jpc2N2L2tlcm5lbC9zYmlfbXB4eS5jICAgICAgICAgICAgICAgICAgfCAzNDQgKysrKysrKysr
KysrKysrCj4gPiA+ICBkcml2ZXJzL2Nsay9jbGstcnBtaS5jICAgICAgICAgICAgICAgICAgICAg
ICAgfCAgIDMgLQo+ID4gPiAgZHJpdmVycy9pcnFjaGlwL2lycS1yaXNjdi1ycG1pLXN5c21zaS5j
ICAgICAgIHwgICAzIC0KPiA+ID4gIGRyaXZlcnMvbWFpbGJveC9tYWlsYm94LmMgICAgICAgICAg
ICAgICAgICAgICB8IDE0NCArKysrKy0KPiA+ID4gIGRyaXZlcnMvbWFpbGJveC9yaXNjdi1zYmkt
bXB4eS1tYm94LmMgICAgICAgICB8IDQxNSArKystLS0tLS0tLS0tLS0tLS0KPiA+ID4gIC4uLi9w
bWRvbWFpbi9yaXNjdi9yaXNjdi1ycG1pLWRldmljZS1wb3dlci5jICB8ICAgMyAtCj4gPiA+ICBp
bmNsdWRlL2xpbnV4L21haWxib3gvcmlzY3YtcnBtaS1tZXNzYWdlLmggICAgfCAgMTcgKy0KPiA+
ID4gIGluY2x1ZGUvbGludXgvbWFpbGJveF9jbGllbnQuaCAgICAgICAgICAgICAgICB8ICAgOSAr
LQo+ID4gPiAgaW5jbHVkZS9saW51eC9tYWlsYm94X2NvbnRyb2xsZXIuaCAgICAgICAgICAgIHwg
IDM4ICsrCj4gPiA+ICAxMiBmaWxlcyBjaGFuZ2VkLCAxMDA2IGluc2VydGlvbnMoKyksIDQwNCBk
ZWxldGlvbnMoLSkKPiA+ID4gIGNyZWF0ZSBtb2RlIDEwMDY0NCBhcmNoL3Jpc2N2L2tlcm5lbC9z
YmlfbXB4eS5jCj4gPiA+Cj4gPgo+ID4gQ2FuIHRoaXMgc2VyaWVzIGJlIGNvbnNpZGVyZWQgZm9y
IExpbnV4LTcuNSA/Cj4gPgo+IEkgd2lsbCBwaWNrIHAzIGFuZCBwNCwgd2hpbGUgdGhlIHA1IGdv
ZXMgdmlhIHJpc2Mtdi4gIG9rPwo+CgpJIHRoaW5rIHlvdSBjYW4gcGljayBwMywgcDQsIGFuZCBw
NSBzaW5jZSBhbGwgdGhyZWUgYXJlIGluCm1haWxib3ggY29udHJvbGxlciBhbmQgbWFpbGJveCBj
bGllbnQgc3BhY2UuIFRoZSBwMSBhbmQgcDIKaGF2ZSBhIGdvb2QgYW1vdW50IG9mIGNoYW5nZXMg
aW4gYXJjaC9yaXNjdiBzcGFjZSBzbyBJIHdpbGwKc3luYy11cCB3aXRoIFBhdWwuCgpTZXBhcmF0
ZWx5LCBJIGRpZCB0ZXN0IHAzLCBwNCBhbmQgcDUgaW5kZXBlbmRlbnRseSAod2l0aG91dApwMSBh
bmQgcDIgYXBwbGllZCkgd2hpY2ggd29ya2VkIGZpbmUgZm9yIG1lLgoKUmVnYXJkcywKQW51cAoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlz
Y3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xp
c3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
