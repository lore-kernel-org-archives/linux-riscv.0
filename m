Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B151606A322
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 02:26:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EJvhiF3W;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PKg+NreA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4734vwIoFMJ06uem7s2yc0Wk15JvFOvgMINzs4lSSC0=; b=EJvhiF3WTOQ2f98+elt0lyMvB1
	wgUmEwYiLXs9IGeMzObUvigjjcb95G2PTWFDnZikffkjxKzvrddSuU2IAIV2lDbKIwWKEuCqcCgov
	X8VNchanncIYAkX7mtcWvxFnGLY4Oq5u8EVQQx8N+QZb6EvMmQcVvs9zNfYyPE34vK+RMne6qucin
	1UMq7xaXBA6A1HY9xGcreG4J1a1OEHnPGYEwybBBWrcpVJkG6brBul6XluUv5yazS8ppvqTXvgzjn
	hRhsrWIh6/m9T/KMmqoGojV1ta7W80npm0gOJjWpCXatzi2YpORlLDy+FpHsZQNhPoh7yC2dVYgnw
	hG0dulRg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJ0S-0000000GPxN-2uVz;
	Fri, 04 Dec 2026 02:26:40 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJ0L-0000000GPva-178Z
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 02:26:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A506741463
	for <linux-riscv@lists.infradead.org>; Fri,  4 Dec 2026 02:26:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 742CA1F00937
	for <linux-riscv@lists.infradead.org>; Fri,  4 Dec 2026 02:26:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796351192;
	bh=5fJvAP+cfBbSEO/t0oOf5NyOQ1lbNLWZ32jhwfDtzeU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=PKg+NreAVQrHszU5rcXFYIPBZI3xLFv61MDL8LiBV1ivTD+TN74ZJNzkk//zYEBcg
	 TDeGMyzdJOzfCJaizf2w7Z5ggtNf9v+Lb9VY7t9svxkCCG5XSX33kPQpra9ZhPvzYJ
	 XWNxV4/yOR+IYPgkLvqGeAZxwZ6CufzPHm9rkZmGbDIqKAOQm9QlOw/1V43ZxCKek7
	 pLLagijNOeosP5U/5pcX1q7vetEySTxpFJlfX1stVWm9G/n/5QlzRo8Tj6liL0FsIh
	 UHesOCTPBAqtV0OZ2cwYeKUe3g6x8sPyxlTxvhNj6vWxBfF5jQ8GmRwFJZ1AvKE1uC
	 vfMMpOiGE+HXQ==
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so1139885e9.0
        for <linux-riscv@lists.infradead.org>; Thu, 03 Dec 2026 18:26:32 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG9BTx8fCBEtloyMkVv8rXdPbDrKDisnKo6xmGQ7s6cQbNnJB8SiDVYqntL/uuzclyA/Bn+wjzYO123Ew==@lists.infradead.org
X-Gm-Message-State: APuU4Z8SqC9LO6Mqs3fk4lGXwX04KbBc5qBqYcdoitKyk8aMBXDoRXkk
	mazq4m42K1FDeuJrzx0gdLygc2+lPnzS7LxlYWyuAeX4Zac5fxDC4m0OXfXf+Q4CpRGghYPYZt3
	j3R11eeOFpTuV8YZa4Ny129CF9PGsaP8=
X-Received: by 2002:a05:600c:2289:b0:4bb:e25c:ea10 with SMTP id
 5b1f17b1804b1-4bbeb8f6cf9mr5067285e9.32.1796351191167; Thu, 03 Dec 2026
 18:26:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-write_once-v8-1-3e98413e2d4c@kernel.org> <awztAhy5Kj-EhUUe@thelio>
In-Reply-To: <awztAhy5Kj-EhUUe@thelio>
From: Guo Ren <guoren@kernel.org>
Date: Fri, 4 Dec 2026 10:26:17 +0800
X-Gmail-Original-Message-ID: <CAJF2gTThuyvU1qoz6JdDUG1+OfJkMr-tOO6DQrst2nY9t565mw@mail.gmail.com>
X-Gm-Features: Aa3M54rfbTT1FQoJUawAob2e1O3VYUZr738PPluJTecMdxrtC-WCUP6XGHPpN_w
Message-ID: <CAJF2gTThuyvU1qoz6JdDUG1+OfJkMr-tOO6DQrst2nY9t565mw@mail.gmail.com>
Subject: Re: [PATCH v8] riscv: errata: Add C-SKY ERRATA WRITE_ONCE fixup
To: Drew Fustini <fustini@kernel.org>
Cc: Han Gao <gaohan@iscas.ac.cn>, Inochi Amaoto <inochiama@gmail.com>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Arnd Bergmann <arnd@arndb.de>, Chen Wang <chen.wang@linux.dev>, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, sophgo@lists.linux.dev, 
	Alexandre Ghiti <alexghiti@rivosinc.com>, Leonardo Bras <leobras@redhat.com>, Yao Zi <me@ziyao.cc>, 
	Chen Wang <unicorn_wang@outlook.com>, Xiaoguang Xing <xiaoguang.xing@sophgo.com>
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCBOb3YgMzAsIDIwMjYgYXQgMTE6MjfigK9BTSBEcmV3IEZ1c3RpbmkgPGZ1c3RpbmlA
a2VybmVsLm9yZz4gd3JvdGU6Cj4KPiBPbiBNb24sIE5vdiAzMCwgMjAyNiBhdCAwMTo1ODozNUFN
ICswMDAwLCBHVU8gUmVuIChYdWFuVGllKSB3cm90ZToKPiA+IFRoZSBlYXJseSB2ZXJzaW9uIG9m
IEMtU0tZIEM5MTAgY29yZSBoYXMgYSBzdG9yZSBtZXJnZSBidWZmZXIKPgo+IEl0IGlzIGNvbmZ1
c2luZyB0byBtZSB0aGF0IHRoaXMgbm93IHNheXMgQy1TS1kuIElmIGl0IGlzIGdvaW5nIHRvIGJl
Cj4gY2hhbmdlZCBmcm9tIHRoZSBwcmV2aW91cyByZXZpc2lvbiwgdGhlbiBJIHRoaW5rIHRoZXJl
IG5lZWRzIHRvIGJlIGFuCj4gZXhwbGFuYXRpb24uIEl0IGlzIG5vdCBjbGVhciB3aGF0IHRoZSBk
aWZmZXJlbmNlIGlzIGJldHdlZW4gVC1IRUFEIGFuZAo+IEMtU0tZLgo+Cj4gPiBkZWxheSBwcm9i
bGVtLiBUaGUgc3RvcmUgbWVyZ2UgYnVmZmVyIGNvdWxkIGltcHJvdmUgdGhlIHN0b3JlIHF1ZXVl
Cj4gPiBwZXJmb3JtYW5jZSBieSBtZXJnaW5nIG11bHRpLXN0b3JlIHJlcXVlc3RzLCBidXQgd2hl
biB0aGVyZSBhcmUgbm90Cj4gPiBjb250aW51ZWQgc3RvcmUgcmVxdWVzdHMsIHRoZSBwcmlvciBz
aW5nbGUgc3RvcmUgcmVxdWVzdCB3b3VsZCBiZQo+ID4gd2FpdGluZyBpbiB0aGUgc3RvcmUgcXVl
dWUgZm9yIGEgbG9uZyB0aW1lLiBUaGF0IHdvdWxkIGNhdXNlCj4gPiBzaWduaWZpY2FudCBwcm9i
bGVtcyBmb3IgY29tbXVuaWNhdGlvbiBiZXR3ZWVuIG11bHRpLWNvcmVzLiBUaGlzCj4gPiBwcm9i
bGVtIHdhcyBmb3VuZCBvbiBzZzIwNDIgcGxhdGZvcm0gd2l0aCB0aGUgcXNwaW5sb2NrIGxvY2sg
dG9ydHVyZQo+ID4gdGVzdC4KPiA+Cj4gPiBTbyBhcHBlbmRpbmcgYSBmZW5jZSB3Lm8gY291bGQg
aW1tZWRpYXRlbHkgZmx1c2ggdGhlIHN0b3JlIG1lcmdlCj4gPiBidWZmZXIgYW5kIGxldCBvdGhl
ciBjb3JlcyBzZWUgdGhlIHdyaXRlIHJlc3VsdC4KPiA+Cj4gPiBUaGlzIHdpbGwgYXBwbHkgdGhl
IFdSSVRFX09OQ0UgZXJyYXRhIHRvIGhhbmRsZSB0aGUgbm9uLXN0YW5kYXJkCj4gPiBiZWhhdmlv
ciB2aWEgYXBwZW5kaW5nIGEgZmVuY2Ugdy5vIGluc3RydWN0aW9uIGZvciBXUklURV9PTkNFKCku
Cj4gPgo+ID4gVGhpcyBwcm9ibGVtIGlzIG9ubHkgb2JzZXJ2ZWQgb24gdGhlIHNnMjA0MiBoYXJk
d2FyZSBwbGF0Zm9ybTogaXQKPiA+IHRha2VzIGhvdXJzIG9mIGxvY2t0b3J0dXJlIHN0cmVzcyB0
ZXN0aW5nIHRvIHRyaWdnZXIgdGhlIGxpdmVsb2NrCj4gPiBvbmNlLCBhbmQgYW4gaW50ZXJydXB0
IGNhbiBicmVhayB0aGUgbGl2ZWxvY2suIE5vIHVzZXIgc3BhY2UKPiA+IGFwcGxpY2F0aW9uIGhh
cyBiZWVuIG9ic2VydmVkIHRvIGhpdCB0aGlzIHByb2JsZW0sIHNvIHRoZXJlIGlzIG5vCj4gPiBu
ZWVkIHRvIG1vZGlmeSB1c2VyIHNwYWNlIFdSSVRFX09OQ0UoKS4gVGhlIHZEU08gY29kZSBydW5z
IGluIHVzZXIKPiA+IHNwYWNlIGNvbnRleHQgYXMgd2VsbCwgc28gaXRzIFdSSVRFX09OQ0UoKSBk
b2VzIG5vdCBuZWVkIHRoZSBlcnJhdGEKPiA+IGZlbmNlIGVpdGhlci4KPiA+Cj4gPiBBY2tlZC1i
eTogQXJuZCBCZXJnbWFubiA8YXJuZEBhcm5kYi5kZT4KPiA+IFJldmlld2VkLWJ5OiBBbGV4YW5k
cmUgR2hpdGkgPGFsZXhnaGl0aUByaXZvc2luYy5jb20+Cj4gPiBSZXZpZXdlZC1ieTogTGVvbmFy
ZG8gQnJhcyA8bGVvYnJhc0ByZWRoYXQuY29tPgo+ID4gUmV2aWV3ZWQtYnk6IElub2NoaSBBbWFv
dG8gPGlub2NoaWFtYUBnbWFpbC5jb20+Cj4gPiBUZXN0ZWQtYnk6IEhhbiBHYW8gPGdhb2hhbkBp
c2Nhcy5hYy5jbj4KPiA+IFRlc3RlZC1ieTogWWFvIFppIDxtZUB6aXlhby5jYz4KPiA+IENjOiBD
aGVuIFdhbmcgPHVuaWNvcm5fd2FuZ0BvdXRsb29rLmNvbT4KPiA+IENjOiBYaWFvZ3VhbmcgWGlu
ZyA8eGlhb2d1YW5nLnhpbmdAc29waGdvLmNvbT4KPiA+IENjOiBQYXVsIFdhbG1zbGV5IDxwandA
a2VybmVsLm9yZz4KPiA+IENjOiBEcmV3IEZ1c3RpbmkgPGZ1c3RpbmlAa2VybmVsLm9yZz4KPiA+
IENvLWRldmVsb3BlZC1ieTogSGFuIEdhbyA8Z2FvaGFuQGlzY2FzLmFjLmNuPgo+ID4gU2lnbmVk
LW9mZi1ieTogSGFuIEdhbyA8Z2FvaGFuQGlzY2FzLmFjLmNuPgo+ID4gUmV2aWV3ZWQtYnk6IERy
ZXcgRnVzdGluaSA8ZnVzdGluaUBrZXJuZWwub3JnPgo+ID4gU2lnbmVkLW9mZi1ieTogR1VPIFJl
biAoWHVhblRpZSkgPGd1b3JlbkBrZXJuZWwub3JnPgo+IFsuLl0KPiA+IGRpZmYgLS1naXQgYS9h
cmNoL3Jpc2N2L0tjb25maWcuZXJyYXRhIGIvYXJjaC9yaXNjdi9LY29uZmlnLmVycmF0YQo+ID4g
aW5kZXggNGY3N2IzYzZkN2ZkLi5kZmE5OWYxY2ZkNGUgMTAwNjQ0Cj4gPiAtLS0gYS9hcmNoL3Jp
c2N2L0tjb25maWcuZXJyYXRhCj4gPiArKysgYi9hcmNoL3Jpc2N2L0tjb25maWcuZXJyYXRhCj4g
PiBAQCAtMTc5LDQgKzE3OSwyMiBAQCBjb25maWcgRVJSQVRBX1RIRUFEX0dIT1NUV1JJVEUKPiA+
Cj4gPiAgICAgICAgIElmIHlvdSBkb24ndCBrbm93IHdoYXQgdG8gZG8gaGVyZSwgc2F5ICJZIi4K
PiA+Cj4gPiArY29uZmlnIEVSUkFUQV9USEVBRF9XUklURV9PTkNFCj4gPiArICAgICBib29sICJB
cHBseSBDLVNLWSBXUklURV9PTkNFIGVycmF0YSIKPgo+IEFsc28sIGhlcmUgaXQgaXMgRVJSQVRB
X1RIRUFEX1dSSVRFX09OQ0UgYnV0ICJDLVNLWSBXUklURV9PTkNFIgoKVGhhbmtzLCBEcmV3LCBm
b3IgdGhlIGZlZWRiYWNrLgoKVG8gY2xhcmlmeSB0aGUgbmFtaW5nIGNoYW5nZTogWHVhblRpZSBp
cyB0aGUgUklTQy1WIHByb2Nlc3NvciBicmFuZC4KVGhlIGVhcmx5IEM5MTAgKGFuZCByZWxhdGVk
IEM5eHgpIGNvcmVzIHdlcmUgZGV2ZWxvcGVkIGFzIHBhcnQgb2YgdGhlCkMtU0tZIGxpbmVhZ2Uu
IEFmdGVyIEFsaWJhYmEgYWNxdWlyZWQgQy1TS1kgTWljcm9zeXN0ZW1zIGluIDIwMTggYW5kCmZv
cm1lZCBULUhlYWQsIHRoZSBicmFuZCB0cmFuc2l0aW9uZWQsIGJ1dCBmb3IgdGhlc2UgZWFybHkg
c2lsaWNvbgpyZXZpc2lvbnMgdGhlIHZlbmRvciBpZGVudGlmaWNhdGlvbiByZW1haW5zIHRpZWQg
dG8gQy1TS1kuIFRoaXMgaXMgYQpsZWdhY3kgbmFtaW5nIGlzc3VlIHJhdGhlciB0aGFuIGEgcmVj
ZW50IHJlYnJhbmRpbmcuIFNwZWNpZmljYWxseToKCiAtIFh1YW5UaWUgaXMgdGhlIFJJU0MtViBw
cm9jZXNzb3IgYnJhbmQgb2YgQy1TS1kgTWljcm9zeXN0ZW1zIENvLiwgTHRkLgogLSBKRURFQyBK
RVAxMDZBQiBsaXN0cyBDLVNLWSBNaWNyb3N5c3RlbXMgQ28uLCBMdGQuIGFzIHRoZQptYW51ZmFj
dHVyZXIgYXNzb2NpYXRlZCB3aXRoIElEIDB4NWI3LgoKVGhhdCBpcyB3aHkgdGhlIGNvbW1pdCBt
ZXNzYWdlIGFuZCBLY29uZmlnIGhlbHAgdGV4dCBub3cgc2F5IOKAnEMtU0tZ4oCdLgpUaGUgS2Nv
bmZpZyBzeW1ib2wgaXRzZWxmIHN0YXlzIEVSUkFUQV9USEVBRF9XUklURV9PTkNFIGZvcgpjb25z
aXN0ZW5jeSB3aXRoIHRoZSBleGlzdGluZyBULUhlYWQgZXJyYXRhIGluZnJhc3RydWN0dXJlIChl
LmcuCkVSUkFUQV9USEVBRF9HSE9TVFdSSVRFKS4gSeKAmWxsIHVwZGF0ZSB0aGUgY29tbWl0IGxv
ZyB3aXRoIHRoaXMgYnJpZWYKaGlzdG9yaWNhbCBub3RlIGFuZCB0aWdodGVuIHRoZSBLY29uZmln
IGRlc2NyaXB0aW9uIHRvIG1ha2UgdGhlCkMtU0tZL1h1YW5UaWUgcmVsYXRpb25zaGlwIGV4cGxp
Y2l0LgoKUmVmZXJlbmNlczoKWzFdIGh0dHBzOi8vd3d3Lnhydm0uY29tL3Byb2R1Y3QveHVhbnRp
ZS9DOTMwClsyXSBodHRwczovL3d3dy54cnZtLmNvbS9kZWNsYXJhdGlvbgpbM10gaHR0cHM6Ly93
d3cuamVkZWMub3JnL3N0YW5kYXJkcy1kb2N1bWVudHMvZG9jcy9qZXAtMTA2YWIKCi0tCkJlc3Qg
UmVnYXJkcwogR1VPIFJlbgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KbGludXgtcmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJh
ZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51
eC1yaXNjdgo=
