Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33DDD606A31F
	for <linux-riscv@archiver.kernel.org>; Thu, 31 Dec 2026 06:35:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cvO0/avG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=summations.net header.i=@summations.net header.a=rsa-sha256 header.s=google header.b=S+k7zFpN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Y8PfctgnwGqu7MhHwSXTVfQ4LDlKlCPWCdu5Q4qzlTk=; b=cvO0/avGy/0v1AyPrnS5xdu1/b
	YXfWNHT1vjPmw7qLCiRRfeaQ8xsoXHXwA7ipbpxmZ/M00fYQKQ1AgP1uplJ/osNejBRs+aHRLxU12
	Gl8Mz0WueORbs/E+5+qblJJau1/pd9wlsQLGEBCC8gIrlTG9aVrkJFpc9Kfvg3bRgZ/BNREopUJrb
	jqoK4FrHNFBqRRDsI/wCCzgcn07jMRfKZQ23QYX4xvtoO4hiUQqdJzIFZxP3/Mgytd9KWWUqV4vz6
	jImmWYyvX4r804NMbXmZVqL3kyJd/usu08UwGbrXYS7nV7T8CPFdO5fqeM3FWEUmd6bc7pjzpWf1s
	L9qL0xeg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj9kz-00000006xfw-3IxK;
	Thu, 31 Dec 2026 06:35:25 +0000
Received: from mail-pf1-x436.google.com ([2607:f8b0:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj9kw-00000006xfX-42oe
	for linux-riscv@lists.infradead.org;
	Thu, 31 Dec 2026 06:35:24 +0000
Received: by mail-pf1-x436.google.com with SMTP id d2e1a72fcca58-8f242854902so5483002b3a.1
        for <linux-riscv@lists.infradead.org>; Wed, 30 Dec 2026 22:35:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798698922; cv=none;
        d=google.com; s=arc-20260327;
        b=XmThPDFa3XmiRXMd/DZjR1mjNykmSktqjUJ9Ge1aa+b3N2EBbw9F7h3yUUxA4oVlpB
         dnx5yqeyzfimxuRD1k325gdt0KVvCKlIVFtqKNqP0dDjO14umwdvk+0Tdxy9LYl6dE4v
         tDZAbl7IsSZdQ9LYIzlxYGzsQOT5PVT4/u+q/mQNomDwJE3e4YTwFpPGF+JFYt+JuXNZ
         K+GvwmXHCJtWme333R0m712UHUZte4oZizU8NAYFT2bQcNdCC93p7nKh0ED34v9qmykN
         k2632ZKGCJh5YrCHjSDT/adRzHbO8I1F89blHWuGI6aOxkVmTbEjM/kgmhF91iPo5r3p
         nBcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=x4NG7vQNvDxU/6WpVU1kGX5ANxuruZLorMwXdfOOHBQ=;
        fh=8gTcwRkzfiT6w0YnDmhiUe46B8psxw/4iPPTLF0XoCo=;
        b=kuHnoT+0HJsQzmL47iTpztbDJx8NlamOejit1hzUDI/Rr38/vzIuPmHul4uFwvObpP
         I9F7G1OsJ+S75bHmu/Rha6I1NboE6K2D341lpTv8WFIyHnoMYJz/I4F7Fxgga846+TcM
         BmQuN013AFFV01RD8Tm45GVjK/x5UPW1Zqq06a0KKmGDTsUTuUW7uTICGGeI4pyg9vzl
         fa3RmzSwCH0GsXgzyxuKBxyRkyUf63yRbwil+KVxWFz+4mzkrVz1GMDdNMNSj/7RCbSF
         yfubiyzU94M6YQwZamp5RJaDLklQlbGGNPTtfbiiwFAYRp0c/uAdQac587rRwdTpUS3F
         sBUw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=summations.net; s=google; t=1798698922; x=1799303722; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x4NG7vQNvDxU/6WpVU1kGX5ANxuruZLorMwXdfOOHBQ=;
        b=S+k7zFpNwQRw4NtqKUq3i53vmGGaIF+QTmmf270tGvT3TnVE3hHv5i8fetej7qhdCs
         sE7S6Wpj0HOe/r3cB8iEnRoJTsXoRY9h/kTFnq1adwmXQEkb+khMxt4s7BswXRt57dOS
         D/oj4IvGYbIMJl2bo7EjkLGvgSOEIcgyDxDekRk0YcNo1wgib0R0++sS5Lo2mnEKQFaf
         gyCAmA0huxL+WElmqWvZiQBHRCF1hH6ix3nMOYwGVxmwHIC6kKieuvU0kwvxeO7uBoTd
         NFFGfI8bGWaurDRVQ2mXdNUTP2ziCiSi1MuSC+tYx+HY12EuR4pIDdx1xWK6gC9jws1T
         qhKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798698922; x=1799303722;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x4NG7vQNvDxU/6WpVU1kGX5ANxuruZLorMwXdfOOHBQ=;
        b=eVZ87GwJ6r2rAmukPXOlbfvsu9eVIoWkjYAEkTtzoURgHY5luTkww8nkitQL5PXuO7
         ZCJDnvl+KdDtou7KmhgR/NkIxhIvaD42AwnZlNX8Y2zSTQ5xZoFJQ0/gH/xOsh0Nilxd
         fwPHKih/f+OgJaEb3EW91ix5fOgxIp+hT3SjskocfPWftzf4qk+EUWiqK5FWE93NRM+V
         IfxQ70kDMX7QXkIYOM9s/kctNGbkn7tOtsBDOLk9M2W2bp42q9xYueGjAeS2er/rXi02
         h7MCyUHkEVgduIWbq158HUM77RGCPHXAHAtUMzqG8fgxp6s3Wc7obsOKnYT0QPWh8mzp
         FRNw==
X-Forwarded-Encrypted: i=1; AL+hErEbPpbNnMwaA+xhha+GzJPucv4CdVJnsPjdHsx5Je0JhXkHJKixOFSkAtgWqaSFrSfw9l8G0a1gGdQ6Sw==@lists.infradead.org
X-Gm-Message-State: AB4q+uGIIqptG3m4HkCVZ1nbZmomhIvKWxH/tS0b19fh69x63TXTZ1cw
	Vdy2FkGoTuEB2lAuF8tqeOa/zexVUIiCMS1BpWfVlgAr1Z/gNOU9lSUFII6kf/+TEigoR+fBzNZ
	RgNlZFH0GeCBodGd3cn9Hdqlq3etY4ymDdt7JrUL7IQE=
X-Gm-Gg: AZFdTZc+3jEy7SZ6O0XR/N/rujGGHP+n2ALemb3I35gaFc+RL2Y1U46+PKcB+u6IxKk
	0YXKA5/O53dGN6xUQ3SffHvHYYSj5HBKqTBcZz/bGJPqs5JSr210Qs+HJRgXSV0rKzh7uTxY8NP
	YbHaD0dXjt2QkkmvUIR78fgtTMRtoUxPEQRU0qbbivphn3fYFYhjHiTkMmlqhaF7aFjGgsENRTn
	ts6qjCDqMol7hWUKu1LdPwjerit/2RLZURA6cP3dr++8RaVhfjxC+Wt7efs4X4PEstL2sCEvCJG
	oI11gBub/x7He2qd8XFSIZ3mX8hp8riB/qldv7OX9km6AxdJDZmjKvd+QMjq7J/TgEscJCMe9Kj
	eBJo3noAeqozkjUU0rmTTX8Z0xSizWeVrSnNDmM6oxj0Ix9Hyy6ad7cKIG15XCwaotndzwo8Hgo
	MKMPPZHUGrYHOL9XMtTqbFIlMTHoAJt05pZblMjxQGhorYEUw=
X-Received: by 2002:a05:6a00:84c:b0:8e4:4784:d8bd with SMTP id
 d2e1a72fcca58-8f274c6bd08mr24642209b3a.14.1798698921725; Wed, 30 Dec 2026
 22:35:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261219111841.3283114-1-liuc63@xiaopeng.com>
In-Reply-To: <20261219111841.3283114-1-liuc63@xiaopeng.com>
From: Rahul Pathak <rahul@summations.net>
Date: Thu, 31 Dec 2026 12:05:10 +0530
X-Gm-Features: Aa3M54rabZn7KqwKL7ayfDQErt0J5Qc2GEZQUy3ewojfXmkC8BzxZGil-V2MNAc
Message-ID: <CABdD5xmXPuu7ppQXTJE+HWTZVCqdQ=CGQs9vUfTqT=8NBzC11A@mail.gmail.com>
Subject: Re: [PATCH] clk: rpmi: keep the number of discrete rates within the array
To: Liu Chao <liuc63@xiaopeng.com>
Cc: Anup Patel <anup@brainfault.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Lin Qiaojie <linqj@xiaopeng.com>, Paul Walmsley <pjw@kernel.org>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, linux-riscv@lists.infradead.org, 
	linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_223523_029435_0673E178 
X-CRM114-Status: GOOD (  18.40  )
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gU2F0LCBEZWMgMTksIDIwMjYgYXQgNDo0OOKAr1BNIExpdSBDaGFvIDxsaXVjNjNAeGlhb3Bl
bmcuY29tPiB3cm90ZToKPgo+IFRoZSBkaXNjcmV0ZSByYXRlIGxpc3QgcmV0dXJuZWQgYnkgdGhl
IGZpcm13YXJlIGlzIHN0b3JlZCBpbiB0aGUKPiBycG1pX2Nsa19yYXRlcyB1bmlvbiwgd2hvc2Ug
ZGlzY3JldGUgYXJyYXkgaG9sZHMKPiBSUE1JX0NMS19ESVNDUkVURV9NQVhfTlVNX1JBVEVTIGVu
dHJpZXMsIGFuZCBib3RoIHRoZSBmaXJzdCByZXBseSBhbmQKPiB0aGUgZm9sbG93IHVwIHJlcGxp
ZXMgYXJlIGNvcGllZCB3aXRob3V0IGNvbXBhcmluZyB0aGVpciBjb3VudHMgd2l0aCB0aGF0Cj4g
c2l6ZS4gIEEgZmlybXdhcmUgdGhhdCByZXBvcnRzIG1vcmUgcmF0ZXMgdGhhbiB0aGUgYXJyYXkg
aG9sZHMgbWFrZXMgdGhlCj4gZHJpdmVyIHdyaXRlIHBhc3QgdGhlIGVuZCBvZiBpdC4KPgo+IFJl
ZnVzZSByYXRlIGxpc3RzIHRoYXQgZG8gbm90IGZpdCBpbnRvIHRoZSBhcnJheS4KPgo+IEZpeGVz
OiA1YmE5ZjUyMGY0MWEgKCJjbGs6IEFkZCBjbG9jayBkcml2ZXIgZm9yIHRoZSBSSVNDLVYgUlBN
SSBjbG9jayBzZXJ2aWNlIGdyb3VwIikKPiBDYzogc3RhYmxlQHZnZXIua2VybmVsLm9yZwo+IFNp
Z25lZC1vZmYtYnk6IExpdSBDaGFvIDxsaXVjNjNAeGlhb3BlbmcuY29tPgo+IFJldmlld2VkLWJ5
OiBMaW4gUWlhb2ppZSA8bGlucWpAeGlhb3BlbmcuY29tPgo+IC0tLQo+ICBkcml2ZXJzL2Nsay9j
bGstcnBtaS5jIHwgNyArKysrKysrCj4gIDEgZmlsZSBjaGFuZ2VkLCA3IGluc2VydGlvbnMoKykK
Pgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2Nsay9jbGstcnBtaS5jIGIvZHJpdmVycy9jbGsvY2xr
LXJwbWkuYwo+IGluZGV4IDkyMTI5NmFhZmE2OC4uYTFiZWQ4MzRkOTI3IDEwMDY0NAo+IC0tLSBh
L2RyaXZlcnMvY2xrL2Nsay1ycG1pLmMKPiArKysgYi9kcml2ZXJzL2Nsay9jbGstcnBtaS5jCj4g
QEAgLTI0Myw2ICsyNDMsOSBAQCBzdGF0aWMgaW50IHJwbWlfY2xrX2dldF9zdXBwb3J0ZWRfcmF0
ZXModTMyIGNsa2lkLCBzdHJ1Y3QgcnBtaV9jbGsgKnJwbWlfY2xrKQo+ICAgICAgICAgaWYgKHJw
bWlfY2xrLT50eXBlID09IFJQTUlfQ0xLX0RJU0NSRVRFKSB7Cj4gICAgICAgICAgICAgICAgIHJh
dGVfZGlzY3JldGUgPSAoc3RydWN0IHJwbWlfY2xrX3JhdGVfZGlzY3JldGUgKilyZXNwLT5yYXRl
czsKPgo+ICsgICAgICAgICAgICAgICBpZiAobGUzMl90b19jcHUocmVzcC0+cmV0dXJuZWQpID4g
UlBNSV9DTEtfRElTQ1JFVEVfTUFYX05VTV9SQVRFUykKPiArICAgICAgICAgICAgICAgICAgICAg
ICByZXR1cm4gLUVJTlZBTDsKPiArCj4gICAgICAgICAgICAgICAgIGZvciAocmF0ZWlkeCA9IDA7
IHJhdGVpZHggPCBsZTMyX3RvX2NwdShyZXNwLT5yZXR1cm5lZCk7IHJhdGVpZHgrKykgewo+ICAg
ICAgICAgICAgICAgICAgICAgICAgIHJwbWlfY2xrLT5yYXRlcy0+ZGlzY3JldGVbcmF0ZWlkeF0g
PQo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgcnBtaV9jbGtyYXRlX3U2NChsZTMy
X3RvX2NwdShyYXRlX2Rpc2NyZXRlW3JhdGVpZHhdLmhpKSwKPiBAQCAtMjc1LDYgKzI3OCwxMCBA
QCBzdGF0aWMgaW50IHJwbWlfY2xrX2dldF9zdXBwb3J0ZWRfcmF0ZXModTMyIGNsa2lkLCBzdHJ1
Y3QgcnBtaV9jbGsgKnJwbWlfY2xrKQo+ICAgICAgICAgICAgICAgICAgICAgICAgIGlmICghbGUz
Ml90b19jcHUocmVzcC0+cmV0dXJuZWQpKQo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgcmV0dXJuIC1FSU5WQUw7Cj4KPiArICAgICAgICAgICAgICAgICAgICAgICBpZiAoY2xrX3Jh
dGVfaWR4ICsgbGUzMl90b19jcHUocmVzcC0+cmV0dXJuZWQpID4KPiArICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgIFJQTUlfQ0xLX0RJU0NSRVRFX01BWF9OVU1fUkFURVMpCj4gKyAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICByZXR1cm4gLUVJTlZBTDsKCllvdSBjYW4gcmVhcnJh
bmdlIHRoaXMgY2hlY2sgbGlrZSB0aGlzIC0KbGUzMl90b19jcHUocmVzcC0+cmV0dXJuZWQpID4g
UlBNSV9DTEtfRElTQ1JFVEVfTUFYX05VTV9SQVRFUyAtIGNsa19yYXRlX2lkeAp0byBhdm9pZCBw
b3RlbnRpYWwgd3JhcCBhcm91bmQgb24gUlYzMi4KCj4gKwo+ICAgICAgICAgICAgICAgICAgICAg
ICAgIGZvciAoaiA9IDA7IGogPCBsZTMyX3RvX2NwdShyZXNwLT5yZXR1cm5lZCk7IGorKykgewo+
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgaWYgKHJhdGVpZHggPj0gY2xrX3JhdGVf
aWR4ICsgbGUzMl90b19jcHUocmVzcC0+cmV0dXJuZWQpKQo+ICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICBicmVhazsKPiAtLQo+IDIuNTAuMQo+CgpXaXRoIGFib3ZlIG1p
bm9yIGNvbW1lbnQgLQoKUmV2aWV3ZWQtYnk6IFJhaHVsIFBhdGhhayA8cmFodWxAc3VtbWF0aW9u
cy5uZXQ+CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwps
aW51eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpo
dHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
