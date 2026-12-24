Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2424606A31A
	for <linux-riscv@archiver.kernel.org>; Thu, 24 Dec 2026 11:42:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PSk+Wskc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=I63bH3bp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FX+2qGhy7BQlvx1fXgLH4CxQrdK/t+40c/6qH2B2yYs=; b=PSk+WskcrnfdnM9+S4B7QxC8dE
	x2rb0gLomg3dzYfW/CgBVElmvI4hF4qYePrKRq+CXg8tTBqlrPOL3nrjDXHdwNI//bc4Hj6nr9OMg
	rWt7T1j6AcwvE6rz8oiTKWRhKK5buReAUxuD+/ITObhcgKF2Er02CUUUoUR9uP1Ql+hAEo9oKG1hV
	xLZDDp0lIAaV9VJLxNR5mVx8mIbJ85WlWQdW/Sx4DOkDA1u3BuvEqqZYG6iDsrgM0KgJ3mhpce0B8
	6l8PT6Vatq5oMvJHIvbzMUufCckKP0wocTb/jyRQTb68z+OCacBdTMeANF9LyfRag0D7o5+aLBAX7
	vWNCrabQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xghD0-0000000F0TS-0WMt;
	Thu, 24 Dec 2026 11:42:10 +0000
Received: from mail-ot1-x336.google.com ([2607:f8b0:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xghCy-0000000F0So-1qxv
	for linux-riscv@lists.infradead.org;
	Thu, 24 Dec 2026 11:42:09 +0000
Received: by mail-ot1-x336.google.com with SMTP id 46e09a7af769-86579a5c818so1818098a34.2
        for <linux-riscv@lists.infradead.org>; Thu, 24 Dec 2026 03:42:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798112527; cv=none;
        d=google.com; s=arc-20260327;
        b=l/mrDnmEiD60z9VBa0oO1LCZrD4Hs3KEfh66GRE+nkchkRzr4l+YqHhrQQD2lelDI/
         w0mZzgibZ4G0okmkrN4Ewm3RAi5VEo4fiOdFe01MpyibSvSSSjEBMJS9ZV0vZwBH9Q4j
         tDGxzxJUanAdQIsmhgQ+TfdL7fJmcOjiqmv2wxYIludbKEc1uGAgxsZwDgABTJwzMQw1
         skL79RqBDhwlGqzTOwyiCtKBNfo9GA+oB91Uu2BOHjUETdev2PmqQyYV2HCngmQkWqtl
         mFjLsLpURG+ZY1lCTj9WKxDtwPW3LQ/oU+QbXcSsqAFDJU+qnHly9QBMozVZsGcWHzKB
         D/lQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ax0OAIDmxtQqfBNfYoOlPzcnROOrFTr9D5V1YlsS5V8=;
        fh=EuAlUEWx5VShK8EhuyP/Y6JwGa70kYiWU1SQXYw9VHA=;
        b=aUhJpEjicQYy9rDT4c85dhKdhNdzIxWh4utPheUpv6RryavIN2GwZK1oIv0K+n97t2
         BIm5ZxaU3/VOkffV5gYkFAAusV2s3KQpoAIulkIQHZ4j5BXsHLUxVpZgthg6IIYDIO5l
         vUFvlS9AzjnFWCJRGWnZ1igmT+cwnNeok5C/l+09lxTVoVxMfcJ4xG4eyQYvOQ+IdKTQ
         bXXvmoN31TwyQn6nrw7vvTn6NJ5VFafRkv1s0adQ3hQ6UAQKQW/iz3YhDmEh/sBBa5rJ
         dZGeLBTuo/6crknRGTmfydxsEaA6Aqx9nn6Vr3bSOlmFfTup15JqyNzSDreEtyLUMQ8t
         2z8A==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798112527; x=1798717327; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ax0OAIDmxtQqfBNfYoOlPzcnROOrFTr9D5V1YlsS5V8=;
        b=I63bH3bpzx/K002qGqY0bRTQJqKEAYQ65rnramLlCLzi8oGie20ezk/r6B7P5zeN8L
         O8PN9eXbAiEQ/xOVGbakdocuYhxIk9g2HEl7S3TUIK9LQD/0WuKFqYbUj92sV3dfOIkC
         GDqgBpIMM2PRB01hyU+YYBNDi4zQTjyBgbCsKWNbM1QDS/y3tyfvjh3xypuzKy9Coyy6
         SdMU1Mb/NG7Cf2f+eC62XX6jjwVHV5KU1upndBLUxpaImQ4UaVVfy9xmE+pN9ev0sY0k
         vn+64Z2Aahy5bWHywii5N20OCJFYJSBuiccMEcMCS4dmX67+O6Fkm/TOjJ/z4nGEeawp
         PvMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798112527; x=1798717327;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ax0OAIDmxtQqfBNfYoOlPzcnROOrFTr9D5V1YlsS5V8=;
        b=2Nx5eOCxHq2d7UukJoH1Sly8NbFIz9Xqn1tb6yens7BfEgfdoqd7NLmcCp6n/Lngp8
         JvcufUMuqHIkOLm+yPF3l2B9tQSDA18uJcCtGG4PAfUpvB8qeTyLKEn936iIuKmwSuRJ
         4FDOKDJiiwDBG/u8Vq+f6TPysGNnCTjnPGnXraN549V8JUGCLShJuCvxjNx2dLe2OYzV
         bmh6Ss0TJluhT8rfxtotIg7rpzCc6CZF7yh+6rQDEsZW8DgGVnRdkikGmtT4vjWz5ldR
         N8vVMmt5083Cpd9J+75a3OigYtcoSbXsXXNT1OYHLX2dC20YFD39RXiPA+BQewl0pRRX
         Ev9w==
X-Forwarded-Encrypted: i=1; AL+hErF2EgTM9F0m8sxsF2R1SKkKztHYtpV8Dlf5Q/2FBpZDUjarBkCwFl9Ffs0N0dgvrLBUBZ6+MFcAQ87vIA==@lists.infradead.org
X-Gm-Message-State: AB4q+uFRXY/siI3WQj2fSselWNqasFwFA8sGd2QQlZ8Nhld41xYyvnkV
	46nMSPSiD+wkAUdJXTdTUgKozccMrKowdUbWs4T0VC9/NRGAOP8YVT35Re96ijNVW3hInkj7JJC
	gDQa1H/ccT9eL78T0PajP0XrdMNitNbGIfHFVeO1yoQ==
X-Gm-Gg: AZFdTZePwml4pRVcwyI3sri5APOJksIzBXOOB7/emyzgrUSXC0vTVKDE63oxoXJXDTD
	UI6xdeFMt3vaHcnnLqsQY4UIIPCkdVdeg1xAN0bL4W7ey6hjByLZizVHVhuvyt1pj8zSZe2rUrx
	cVD7/EESTtCl/h0tI4bsq1q8tL8YoT8sJa9ryjEGRAErhS9ivyIMy5RV7kaPNYl4iJaHsmRIFX0
	kt88JxN/axV2mIBBKofl1Xua0rJ+StEb/Xl69EhAik5o7Cbr5/qefcH6wr+soIdOGcwjp3bBWsN
	H0SlZ5GltVN++oqPyD6247sD5Vv8pFEIBHhCZUEQHA9r3DL32ZawpDoYoKXbGNEAiC/AMbWHUgl
	rgNhC6beRJAXZQAqSU0Keo6dF2FUHmmTOI8W8UhZD+1NsPi0yZHyt4ILnu6BMYjMaZMQtmjNdta
	cmkvl34g==
X-Received: by 2002:a05:6820:c746:b0:71b:817f:63aa with SMTP id
 006d021491bc7-73ac49a2a2dmr5769812eaf.30.1798112527165; Thu, 24 Dec 2026
 03:42:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207150604.44872-1-yang.yicong@picoheart.com> <20261207150604.44872-4-yang.yicong@picoheart.com>
In-Reply-To: <20261207150604.44872-4-yang.yicong@picoheart.com>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Thu, 24 Dec 2026 19:41:56 +0800
X-Gm-Features: Aa3M54qFwigSyi37oCQ65V3qR5mJ_RxHQ4O2aLb8fZosrpkWtsHd9z2aAvEqLXU
Message-ID: <CAEEQ3wk8Y=eg+ms257G8Rvqfnej=PoNcVdXt00-_j08k07GZTA@mail.gmail.com>
Subject: Re: [External] [PATCH v8 3/4] riscv: errata: Add init framework for
 picoheart errata
To: Yicong Yang <yang.yicong@picoheart.com>
Cc: pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, 
	linux-riscv@lists.infradead.org, conor@kernel.org, wangruikang@iscas.ac.cn, 
	ganboing@gmail.com, alex@ghiti.fr, cleger@meta.com, geshijian@picoheart.com, 
	niehaitao@picoheart.com, gaohan@iscas.ac.cn, jszhang@kernel.org, 
	linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_034208_519272_9ED8DBF9 
X-CRM114-Status: GOOD (  22.53  )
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgWWljb25nLAoKT24gTW9uLCBEZWMgNywgMjAyNiBhdCAxMTowNuKAr1BNIFlpY29uZyBZYW5n
IDx5YW5nLnlpY29uZ0BwaWNvaGVhcnQuY29tPiB3cm90ZToKPgo+IEFkZCBpbml0IGZyYW1ld29y
ayBmb3IgaGFuZGxpbmcgdXBjb21pbmcgcGljb2hlYXJ0IGVycmF0YXMuCj4KPiBUZXN0ZWQtYnk6
IEhhbiBHYW8gPGdhb2hhbkBpc2Nhcy5hYy5jbj4KPiBTaWduZWQtb2ZmLWJ5OiBZaWNvbmcgWWFu
ZyA8eWFuZy55aWNvbmdAcGljb2hlYXJ0LmNvbT4KPiAtLS0KPiAgYXJjaC9yaXNjdi9LY29uZmln
LmVycmF0YSAgICAgICAgICAgICAgICAgICAgfCAxMCArKysrCj4gIGFyY2gvcmlzY3YvZXJyYXRh
L01ha2VmaWxlICAgICAgICAgICAgICAgICAgIHwgIDEgKwo+ICBhcmNoL3Jpc2N2L2VycmF0YS9w
aWNvaGVhcnQvTWFrZWZpbGUgICAgICAgICB8IDE1ICsrKysrKwo+ICBhcmNoL3Jpc2N2L2VycmF0
YS9waWNvaGVhcnQvZXJyYXRhLmMgICAgICAgICB8IDU0ICsrKysrKysrKysrKysrKysrKysrCj4g
IGFyY2gvcmlzY3YvaW5jbHVkZS9hc20vYWx0ZXJuYXRpdmUuaCAgICAgICAgIHwgIDMgKysKPiAg
YXJjaC9yaXNjdi9pbmNsdWRlL2FzbS9lcnJhdGFfbGlzdF92ZW5kb3JzLmggfCAgNCArKwo+ICBh
cmNoL3Jpc2N2L2luY2x1ZGUvYXNtL3ZlbmRvcmlkX2xpc3QuaCAgICAgICB8ICAxICsKPiAgYXJj
aC9yaXNjdi9rZXJuZWwvYWx0ZXJuYXRpdmUuYyAgICAgICAgICAgICAgfCAgNSArKwo+ICA4IGZp
bGVzIGNoYW5nZWQsIDkzIGluc2VydGlvbnMoKykKPiAgY3JlYXRlIG1vZGUgMTAwNjQ0IGFyY2gv
cmlzY3YvZXJyYXRhL3BpY29oZWFydC9NYWtlZmlsZQo+ICBjcmVhdGUgbW9kZSAxMDA2NDQgYXJj
aC9yaXNjdi9lcnJhdGEvcGljb2hlYXJ0L2VycmF0YS5jCj4KPiBkaWZmIC0tZ2l0IGEvYXJjaC9y
aXNjdi9LY29uZmlnLmVycmF0YSBiL2FyY2gvcmlzY3YvS2NvbmZpZy5lcnJhdGEKPiBpbmRleCA0
Zjc3YjNjNmQ3ZmQuLjM3MTNlODhiYjQ0NiAxMDA2NDQKPiAtLS0gYS9hcmNoL3Jpc2N2L0tjb25m
aWcuZXJyYXRhCj4gKysrIGIvYXJjaC9yaXNjdi9LY29uZmlnLmVycmF0YQo+IEBAIC0xNzksNCAr
MTc5LDE0IEBAIGNvbmZpZyBFUlJBVEFfVEhFQURfR0hPU1RXUklURQo+Cj4gICAgICAgICAgIElm
IHlvdSBkb24ndCBrbm93IHdoYXQgdG8gZG8gaGVyZSwgc2F5ICJZIi4KPgo+ICtjb25maWcgRVJS
QVRBX1BJQ09IRUFSVAo+ICsgICAgICAgYm9vbCAiUGljb2hlYXJ0IGVycmF0YSIKPiArICAgICAg
IGRlcGVuZHMgb24gNjRCSVQKPiArICAgICAgIGhlbHAKPiArICAgICAgICAgQWxsIFBpY29oZWFy
dCBlcnJhdGEgS2NvbmZpZyBkZXBlbmQgb24gdGhpcyBLY29uZmlnLiBEaXNhYmxpbmcKPiArICAg
ICAgICAgdGhpcyBLY29uZmlnIHdpbGwgZGlzYWJsZSBhbGwgUGljb2hlYXJ0IGVycmF0YS4gUGxl
YXNlIHNheSAiWSIKPiArICAgICAgICAgaGVyZSBpZiB5b3VyIHBsYXRmb3JtIHVzZXMgUGljb2hl
YXJ0IENQVSBjb3Jlcy4KPiArCj4gKyAgICAgICAgIE90aGVyd2lzZSwgcGxlYXNlIHNheSAiTiIg
aGVyZSB0byBhdm9pZCB1bm5lY2Vzc2FyeSBvdmVyaGVhZC4KPiArCj4gIGVuZG1lbnUgIyAiQ1BV
IGVycmF0YSBzZWxlY3Rpb24iCj4gZGlmZiAtLWdpdCBhL2FyY2gvcmlzY3YvZXJyYXRhL01ha2Vm
aWxlIGIvYXJjaC9yaXNjdi9lcnJhdGEvTWFrZWZpbGUKPiBpbmRleCAwMmE3YTMzMzViMWQuLmEz
NmM1Y2UxY2U3YiAxMDA2NDQKPiAtLS0gYS9hcmNoL3Jpc2N2L2VycmF0YS9NYWtlZmlsZQo+ICsr
KyBiL2FyY2gvcmlzY3YvZXJyYXRhL01ha2VmaWxlCj4gQEAgLTE2LDMgKzE2LDQgQEAgb2JqLSQo
Q09ORklHX0VSUkFUQV9BTkRFUykgKz0gYW5kZXMvCj4gIG9iai0kKENPTkZJR19FUlJBVEFfTUlQ
UykgKz0gbWlwcy8KPiAgb2JqLSQoQ09ORklHX0VSUkFUQV9TSUZJVkUpICs9IHNpZml2ZS8KPiAg
b2JqLSQoQ09ORklHX0VSUkFUQV9USEVBRCkgKz0gdGhlYWQvCj4gK29iai0kKENPTkZJR19FUlJB
VEFfUElDT0hFQVJUKSArPSBwaWNvaGVhcnQvCj4gZGlmZiAtLWdpdCBhL2FyY2gvcmlzY3YvZXJy
YXRhL3BpY29oZWFydC9NYWtlZmlsZSBiL2FyY2gvcmlzY3YvZXJyYXRhL3BpY29oZWFydC9NYWtl
ZmlsZQo+IG5ldyBmaWxlIG1vZGUgMTAwNjQ0Cj4gaW5kZXggMDAwMDAwMDAwMDAwLi4xYTc4MGM0
N2Y3YTkKPiAtLS0gL2Rldi9udWxsCj4gKysrIGIvYXJjaC9yaXNjdi9lcnJhdGEvcGljb2hlYXJ0
L01ha2VmaWxlCj4gQEAgLTAsMCArMSwxNSBAQAo+ICsjIFNQRFgtTGljZW5zZS1JZGVudGlmaWVy
OiBHUEwtMi4wCj4gKwo+ICtpZmRlZiBDT05GSUdfUklTQ1ZfQUxURVJOQVRJVkVfRUFSTFkKPiAr
Q0ZMQUdTX2VycmF0YS5vIDo9IC1tY21vZGVsPW1lZGFueQo+ICsKPiAraWZkZWYgQ09ORklHX0ZU
UkFDRQo+ICtDRkxBR1NfUkVNT1ZFX2VycmF0YS5vID0gJChDQ19GTEFHU19GVFJBQ0UpCj4gK2Vu
ZGlmCj4gK2lmZGVmIENPTkZJR19LQVNBTgo+ICtLQVNBTl9TQU5JVElaRV9lcnJhdGEubyA6PSBu
Cj4gK2VuZGlmCj4gKwo+ICtlbmRpZgo+ICsKPiArb2JqLXkgKz0gZXJyYXRhLm8KPiBkaWZmIC0t
Z2l0IGEvYXJjaC9yaXNjdi9lcnJhdGEvcGljb2hlYXJ0L2VycmF0YS5jIGIvYXJjaC9yaXNjdi9l
cnJhdGEvcGljb2hlYXJ0L2VycmF0YS5jCj4gbmV3IGZpbGUgbW9kZSAxMDA2NDQKPiBpbmRleCAw
MDAwMDAwMDAwMDAuLjI5MDg0YmIxODZmMwo+IC0tLSAvZGV2L251bGwKPiArKysgYi9hcmNoL3Jp
c2N2L2VycmF0YS9waWNvaGVhcnQvZXJyYXRhLmMKPiBAQCAtMCwwICsxLDU0IEBACj4gKy8vIFNQ
RFgtTGljZW5zZS1JZGVudGlmaWVyOiBHUEwtMi4wLW9ubHkKPiArLyoKPiArICogQ29weXJpZ2h0
IChjKSAyMDI2IFBpY29oZWFydCAoU0cpIFB0ZS4gTHRkLgo+ICsgKgo+ICsgKiBBdXRob3I6IFlp
Y29uZyBZYW5nIDx5YW5nLnlpY29uZ0BwaWNvaGVhcnQuY29tPgo+ICsgKi8KPiArCj4gKyNpbmNs
dWRlIDxsaW51eC9jYWNoZWZsdXNoLmg+Cj4gKyNpbmNsdWRlIDxsaW51eC9jbGVhbnVwLmg+Cj4g
KyNpbmNsdWRlIDxsaW51eC9rZXJuZWwuaD4KPiArI2luY2x1ZGUgPGxpbnV4L21lbW9yeS5oPgo+
ICsjaW5jbHVkZSA8bGludXgvc3RyaW5nLmg+Cj4gKyNpbmNsdWRlIDxhc20vYWx0ZXJuYXRpdmUu
aD4KPiArI2luY2x1ZGUgPGFzbS9lcnJhdGFfbGlzdC5oPgo+ICsjaW5jbHVkZSA8YXNtL3RleHQt
cGF0Y2hpbmcuaD4KPiArI2luY2x1ZGUgPGFzbS92ZW5kb3JfZXh0ZW5zaW9ucy5oPgo+ICsjaW5j
bHVkZSA8YXNtL3ZlbmRvcmlkX2xpc3QuaD4KPiArCj4gK3N0YXRpYyB1MzIgcGljb2hlYXJ0X2Vy
cmF0YV9wcm9iZSh1bnNpZ25lZCBpbnQgc3RhZ2UsIHVuc2lnbmVkIGxvbmcgYXJjaGlkLAo+ICsg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICB1bnNpZ25lZCBsb25nIGltcGlkKQo+ICt7
Cj4gKyAgICAgICByZXR1cm4gMDsKPiArfQo+ICsKPiArdm9pZCBwaWNvaGVhcnRfZXJyYXRhX3Bh
dGNoX2Z1bmMoc3RydWN0IGFsdF9lbnRyeSAqYmVnaW4sIHN0cnVjdCBhbHRfZW50cnkgKmVuZCwK
PiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICB1bnNpZ25lZCBsb25nIGFyY2hpZCwg
dW5zaWduZWQgbG9uZyBpbXBpZCwKPiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICB1
bnNpZ25lZCBpbnQgc3RhZ2UpCj4gK3sKPiArICAgICAgIHN0cnVjdCBhbHRfZW50cnkgKmFsdDsK
PiArICAgICAgIHZvaWQgKm9sZHB0ciwgKmFsdHB0cjsKPiArICAgICAgIHUzMiBjcHVfcmVxX2Vy
cmF0YTsKPiArICAgICAgIHUzMiB0bXA7Cj4gKwo+ICsgICAgICAgQlVJTERfQlVHX09OKEVSUkFU
QV9QSUNPSEVBUlRfTlVNQkVSID49IFJJU0NWX1ZFTkRPUl9FWFRfQUxURVJOQVRJVkVTX0JBU0Up
Owo+ICsKPiArICAgICAgIGlmIChzdGFnZSA9PSBSSVNDVl9BTFRFUk5BVElWRVNfRUFSTFlfQk9P
VCkKPiArICAgICAgICAgICAgICAgcmV0dXJuOwo+ICsKPiArICAgICAgIGNwdV9yZXFfZXJyYXRh
ID0gcGljb2hlYXJ0X2VycmF0YV9wcm9iZShzdGFnZSwgYXJjaGlkLCBpbXBpZCk7Cj4gKyAgICAg
ICBmb3IgKGFsdCA9IGJlZ2luOyBhbHQgPCBlbmQ7IGFsdCsrKSB7Cj4gKyAgICAgICAgICAgICAg
IGlmIChhbHQtPnZlbmRvcl9pZCAhPSBQSUNPSEVBUlRfVkVORE9SX0lEIHx8Cj4gKyAgICAgICAg
ICAgICAgICAgICBhbHQtPnBhdGNoX2lkID49IEVSUkFUQV9QSUNPSEVBUlRfTlVNQkVSKQo+ICsg
ICAgICAgICAgICAgICAgICAgICAgIGNvbnRpbnVlOwo+ICsKPiArICAgICAgICAgICAgICAgdG1w
ID0gKDFVIDw8IGFsdC0+cGF0Y2hfaWQpOwo+ICsgICAgICAgICAgICAgICBpZiAoY3B1X3JlcV9l
cnJhdGEgJiB0bXApIHsKPiArICAgICAgICAgICAgICAgICAgICAgICBvbGRwdHIgPSBBTFRfT0xE
X1BUUihhbHQpOwo+ICsgICAgICAgICAgICAgICAgICAgICAgIGFsdHB0ciA9IEFMVF9BTFRfUFRS
KGFsdCk7Cj4gKwo+ICsgICAgICAgICAgICAgICAgICAgICAgIGd1YXJkKG11dGV4KSgmdGV4dF9t
dXRleCk7Cj4gKyAgICAgICAgICAgICAgICAgICAgICAgcGF0Y2hfdGV4dF9ub3N5bmMob2xkcHRy
LCBhbHRwdHIsIGFsdC0+YWx0X2xlbik7Cj4gKyAgICAgICAgICAgICAgIH0KPiArICAgICAgIH0K
PiArfQo+IGRpZmYgLS1naXQgYS9hcmNoL3Jpc2N2L2luY2x1ZGUvYXNtL2FsdGVybmF0aXZlLmgg
Yi9hcmNoL3Jpc2N2L2luY2x1ZGUvYXNtL2FsdGVybmF0aXZlLmgKPiBpbmRleCA2YmU3YjJiNmFk
ZTkuLmI3MjdlNzQ2MDZiZiAxMDA2NDQKPiAtLS0gYS9hcmNoL3Jpc2N2L2luY2x1ZGUvYXNtL2Fs
dGVybmF0aXZlLmgKPiArKysgYi9hcmNoL3Jpc2N2L2luY2x1ZGUvYXNtL2FsdGVybmF0aXZlLmgK
PiBAQCAtNTUsNiArNTUsOSBAQCB2b2lkIHNpZml2ZV9lcnJhdGFfcGF0Y2hfZnVuYyhzdHJ1Y3Qg
YWx0X2VudHJ5ICpiZWdpbiwgc3RydWN0IGFsdF9lbnRyeSAqZW5kLAo+ICB2b2lkIHRoZWFkX2Vy
cmF0YV9wYXRjaF9mdW5jKHN0cnVjdCBhbHRfZW50cnkgKmJlZ2luLCBzdHJ1Y3QgYWx0X2VudHJ5
ICplbmQsCj4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICB1bnNpZ25lZCBsb25nIGFyY2hp
ZCwgdW5zaWduZWQgbG9uZyBpbXBpZCwKPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHVu
c2lnbmVkIGludCBzdGFnZSk7Cj4gK3ZvaWQgcGljb2hlYXJ0X2VycmF0YV9wYXRjaF9mdW5jKHN0
cnVjdCBhbHRfZW50cnkgKmJlZ2luLCBzdHJ1Y3QgYWx0X2VudHJ5ICplbmQsCj4gKyAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgdW5zaWduZWQgbG9uZyBhcmNoaWQsIHVuc2lnbmVkIGxv
bmcgaW1waWQsCj4gKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgdW5zaWduZWQgaW50
IHN0YWdlKTsKPgo+ICB2b2lkIHJpc2N2X2NwdWZlYXR1cmVfcGF0Y2hfZnVuYyhzdHJ1Y3QgYWx0
X2VudHJ5ICpiZWdpbiwgc3RydWN0IGFsdF9lbnRyeSAqZW5kLAo+ICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgIHVuc2lnbmVkIGludCBzdGFnZSk7Cj4gZGlmZiAtLWdpdCBhL2FyY2gv
cmlzY3YvaW5jbHVkZS9hc20vZXJyYXRhX2xpc3RfdmVuZG9ycy5oIGIvYXJjaC9yaXNjdi9pbmNs
dWRlL2FzbS9lcnJhdGFfbGlzdF92ZW5kb3JzLmgKPiBpbmRleCAwMmI1YWIwZDIzYTguLjgxNjBh
ZmVkOGQyMSAxMDA2NDQKPiAtLS0gYS9hcmNoL3Jpc2N2L2luY2x1ZGUvYXNtL2VycmF0YV9saXN0
X3ZlbmRvcnMuaAo+ICsrKyBiL2FyY2gvcmlzY3YvaW5jbHVkZS9hc20vZXJyYXRhX2xpc3RfdmVu
ZG9ycy5oCj4gQEAgLTI4LDQgKzI4LDggQEAKPiAgI2RlZmluZSBFUlJBVEFfTUlQU19OVU1CRVIg
Mgo+ICAjZW5kaWYKPgo+ICsjaWZkZWYgQ09ORklHX0VSUkFUQV9QSUNPSEVBUlQKPiArI2RlZmlu
ZSBFUlJBVEFfUElDT0hFQVJUX05VTUJFUiAgICAgICAgMAo+ICsjZW5kaWYKPiArCj4gICNlbmRp
ZiAvKiBBU01fRVJSQVRBX0xJU1RfVkVORE9SU19IICovCj4gZGlmZiAtLWdpdCBhL2FyY2gvcmlz
Y3YvaW5jbHVkZS9hc20vdmVuZG9yaWRfbGlzdC5oIGIvYXJjaC9yaXNjdi9pbmNsdWRlL2FzbS92
ZW5kb3JpZF9saXN0LmgKPiBpbmRleCA3ZjUwMzBlZTFmY2YuLjFlYTZkMDBlYjYxYSAxMDA2NDQK
PiAtLS0gYS9hcmNoL3Jpc2N2L2luY2x1ZGUvYXNtL3ZlbmRvcmlkX2xpc3QuaAo+ICsrKyBiL2Fy
Y2gvcmlzY3YvaW5jbHVkZS9hc20vdmVuZG9yaWRfbGlzdC5oCj4gQEAgLTEwLDUgKzEwLDYgQEAK
PiAgI2RlZmluZSBNSVBTX1ZFTkRPUl9JRCAgICAgICAgIDB4MTI3Cj4gICNkZWZpbmUgU0lGSVZF
X1ZFTkRPUl9JRCAgICAgICAweDQ4OQo+ICAjZGVmaW5lIFRIRUFEX1ZFTkRPUl9JRCAgICAgICAg
ICAgICAgICAweDViNwo+ICsjZGVmaW5lIFBJQ09IRUFSVF9WRU5ET1JfSUQgICAgIDB4NzdkCj4K
PiAgI2VuZGlmCj4gZGlmZiAtLWdpdCBhL2FyY2gvcmlzY3Yva2VybmVsL2FsdGVybmF0aXZlLmMg
Yi9hcmNoL3Jpc2N2L2tlcm5lbC9hbHRlcm5hdGl2ZS5jCj4gaW5kZXggYmJiMjE1MzQ5NDUyLi5k
OWUwZTk2MzIzN2MgMTAwNjQ0Cj4gLS0tIGEvYXJjaC9yaXNjdi9rZXJuZWwvYWx0ZXJuYXRpdmUu
Ywo+ICsrKyBiL2FyY2gvcmlzY3Yva2VybmVsL2FsdGVybmF0aXZlLmMKPiBAQCAtNjEsNiArNjEs
MTEgQEAgc3RhdGljIHZvaWQgcmlzY3ZfZmlsbF9jcHVfbWZyX2luZm8oc3RydWN0IGNwdV9tYW51
ZmFjdHVyZXJfaW5mb190ICpjcHVfbWZyX2luZm8KPiAgICAgICAgIGNhc2UgVEhFQURfVkVORE9S
X0lEOgo+ICAgICAgICAgICAgICAgICBjcHVfbWZyX2luZm8tPnBhdGNoX2Z1bmMgPSB0aGVhZF9l
cnJhdGFfcGF0Y2hfZnVuYzsKPiAgICAgICAgICAgICAgICAgYnJlYWs7Cj4gKyNlbmRpZgo+ICsj
aWZkZWYgQ09ORklHX0VSUkFUQV9QSUNPSEVBUlQKPiArICAgICAgIGNhc2UgUElDT0hFQVJUX1ZF
TkRPUl9JRDoKPiArICAgICAgICAgICAgICAgY3B1X21mcl9pbmZvLT5wYXRjaF9mdW5jID0gcGlj
b2hlYXJ0X2VycmF0YV9wYXRjaF9mdW5jOwo+ICsgICAgICAgICAgICAgICBicmVhazsKPiAgI2Vu
ZGlmCj4gICAgICAgICBkZWZhdWx0Ogo+ICAgICAgICAgICAgICAgICBjcHVfbWZyX2luZm8tPnBh
dGNoX2Z1bmMgPSBOVUxMOwo+IC0tCj4gMi41NC4wIChBcHBsZSBHaXQtMTU3KQoKUmV2aWV3ZWQt
Ynk6IFl1bmh1aSBDdWkgPGN1aXl1bmh1aUBieXRlZGFuY2UuY29tPgoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGluZyBsaXN0
CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5v
cmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
