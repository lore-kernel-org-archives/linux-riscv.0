Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 862B8606A335
	for <linux-riscv@archiver.kernel.org>; Wed, 30 Dec 2026 12:03:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dtv+b0qn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wOpOq4Ju
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zeLKLcyagEwL6Tfbb0tWMdZufP4z4XUqkG5a3fuEQbU=; b=dtv+b0qnXvojMx9lHeueUADWVz
	M8JS7k0EVf4/R2v5CaNIK0xmn1yAnkY1k7T+VyctY93qjJomAcZqmqaaxuiGRi7nry/VSG0tuMFgB
	h7x0k34Zw+l92lgOH+TFZ5dvcrVqTTPkKsyPS+0GdMp8pQzHCDUres8fYAZxOOh0O8brfVcsUsgNS
	3A/xls2Rd5xUwzYS2MmFFFjvuRnTyIIsx3uKhTtgndH/Zl1PDCALgcaRQznAgwJuC+1Trxe95lbzT
	bB+WOlXnBh34VqRvHyLWkVMbEdToBcmiECt4qJBLsw7p6HPw3HYhCPewqHlGKg3stkHbAzBS6TIxI
	nRPlHJaA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xisOr-00000005YW9-3X0q;
	Wed, 30 Dec 2026 12:03:26 +0000
Received: from mail-pj1-x102b.google.com ([2607:f8b0:4864:20::102b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xisOo-00000005YUs-3sQ4
	for linux-riscv@lists.infradead.org;
	Wed, 30 Dec 2026 12:03:24 +0000
Received: by mail-pj1-x102b.google.com with SMTP id 98e67ed59e1d1-3bb812cb6deso3204399a91.2
        for <linux-riscv@lists.infradead.org>; Wed, 30 Dec 2026 04:03:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798632202; x=1799237002; darn=lists.infradead.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UQFKdP9iFW+A60qTTTz77/PzMW9kclyv749AkotQiNc=;
        b=wOpOq4Jus2rkBbDiiEJgZx6yL4qbrc6NJkHsE3pessaHIg77c2Du0kfif3i7g+P241
         vZ76zN1uYMadyQV8U0Se9Tvl8cHoahnG0i2PCLAJ6/ZdJtSAU02QKunLtXjoF49kciBU
         BYiUAH1dpuY4MpC70GTao0qm4yoteT2mNhRdyaLARpnoGLa52lon2jQF980IPX3yNE2z
         X4KEFm8m4i2Ct3UfOvB86W9v2MNpcVtbd4TGoCTPR6cG0oKXmlPKGgn9/jwiGsPe9SQu
         QED9sYoi3skaL0E5FUded33kFJbNBxW0kdYGkLik7L2dC/GQJoakOtdgU7Ul0J/v/WAr
         b0Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798632202; x=1799237002;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UQFKdP9iFW+A60qTTTz77/PzMW9kclyv749AkotQiNc=;
        b=mZpv4TOU1qQ8/s9l9qg+wO9tsxOMx4iCD+febKUEDwA93cw9wo/I3kKkIsPPmVDk+N
         Va53EWdJVhAI+Bp/OAA9QiUKKWT/h4DWA6530gbYkIbgOFB8qbhJwSiQhPq/gVVi3M1p
         IfA+au1/Y1+j6cnUNKEc52Jg3dczwa3l3ShyuwwZrBVUf21Psbe0gqrAZ4FzYZVJm5TX
         4hiWbpzKt8EDtYyIN2ZxIV9nVw88TWSlRYmJ0pGB0eXl3F+qXpeJbj1z7Xbpt3gKjhb9
         8F8RoSxI5xtHr51XYmZQ/lQJy0HoThLpn0bK8gMBbCNziMnRaF0ckhZjjlASPVb1IZcb
         jCJQ==
X-Forwarded-Encrypted: i=1; AL+hErFWPgo+e5RF7KTzTKSCvpah4v1fxCkIASl4ABnEBgCCMi+wMFThglzXwD3tqv1jAOoZf0KTdWggnIas1Q==@lists.infradead.org
X-Gm-Message-State: AB4q+uEpoMtG4QjuIwI4j734KfRSEQgFczdJJsvQjtB/unQFFiKek9HL
	H5vtYjFWEDk2R4ou9mmNKuexibmVGR4PD5/YMRh75gHp/NEOtapyy1D3
X-Gm-Gg: AZFdTZeXmK3vAL+0phJ6HvdxmPDC5ACO+P6N4hJlfJ2vQ37TDGyv7lDviOOkDO62SY1
	+YJ1BKjFsltIDPEk62j+WwLSbqpOeOjBcOyANTD2SzUYTe0HIyv4FOrxz2M/N8q/ztGErKLhecM
	GQayjQF87jkUPdyeGGlUK0TMTQgHM15e+zqdsAOEV33bQL7PQrsEpsMMpCwe+9jswLyy8ix9rIg
	ON/VLvjdGf4wO0y2R4JyhwGspzMf1Swg8JytjYM6KgZFL8+AHyklJKFdcs6zqrcyc4fRBzS/Ybw
	osyJGEwc/ouNBEgDcKxwTY3fHzcGPPM9Fa7HWLkoSNTXBdKGi5xzOIsSWSAK7HSVCGlc9kBaoZn
	LSrw7euDWbEyJP5OITGkHsqb2cuhIthSLEKKFbi5fJpcTISyN8D3khJCldRq4OQfod4EacAfHER
	L/TaTnJfJH9fNlmQ99CPlwenQv31P4IR+XpoPSaG4nPbS6XnTL5vuTaae3GmS+Z7qXERWR6qbB5
	ktmXLNGWh31Cv07RD3ay6qRnH4EB+XjOKLMx47c4Xzva3tdBLkjuzcoT+e5R2suxNIDQEvPNmVS
	VQZI+qkq5XwB5WYXKP0B3CgDJ/fQb+KXOXYvhFKX9nv64G+wOg==
X-Received: by 2002:a17:90b:2749:b0:3b3:c00e:56a7 with SMTP id 98e67ed59e1d1-3bbbb7d5318mr17049803a91.42.1798632201681;
        Wed, 30 Dec 2026 04:03:21 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcaa9cb2bfsm12038823a91.3.2026.12.30.04.03.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:03:21 -0800 (PST)
Date: Wed, 30 Dec 2026 20:02:44 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Iker Pedrosa <ipedrosa@redhat.com>, 
	Inochi Amaoto <inochiama@gmail.com>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>
Cc: Junzhong Pan <junzhong.pan@spacemit.com>, 
	Chunyan Zhang <chunyan.zhang@linux.spacemit.com>, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/5] phy: spacemit: add K3 USB3 Port A PHY driver
Message-ID: <azTyEARkeDs4jrC9@inochi.infowork>
References: <20261228-usb3-phy-driver-v1-0-afedf9d632da@redhat.com>
 <20261228-usb3-phy-driver-v1-3-afedf9d632da@redhat.com>
 <azLf3PPkPsRtY9p5@inochi.infowork>
 <918fcadf-53c3-4558-945f-4f38d5c26225@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <918fcadf-53c3-4558-945f-4f38d5c26225@redhat.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_040322_963701_FA6D721B 
X-CRM114-Status: GOOD (  16.08  )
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
X-Spam-Status: No, score=-1.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCBEZWMgMzAsIDIwMjYgYXQgMTE6MjY6MjRBTSArMDEwMCwgSWtlciBQZWRyb3NhIHdy
b3RlOgo+IE9uIDI4LzEyLzI2IDIzOjE3LCBJbm9jaGkgQW1hb3RvIHdyb3RlOgo+ID4+ICtzdGF0
aWMgY29uc3Qgc3RydWN0IHBoeV9vcHMgazNfdXNiM19wb3J0YV9waHlfb3BzID0gewo+ID4+ICsJ
LmluaXQJCT0gazNfdXNiM19waHlfaW5pdCwKPiA+PiArCS5leGl0CQk9IGszX3VzYjNfcGh5X2V4
aXQsCj4gPj4gKwkucG93ZXJfb24JPSBrM191c2IzX3BoeV9wb3dlcl9vbiwKPiA+PiArCS5wb3dl
cl9vZmYJPSBrM191c2IzX3BoeV9wb3dlcl9vZmYsCj4gPj4gKwkub3duZXIJCT0gVEhJU19NT0RV
TEUsCj4gPj4gK307Cj4gPj4gKwo+ID4gCj4gPiBTaGFsbCB3ZSB1c2UgazNfcGNpZV9waHlfb3Bz
IGluIHBoeS1rMy1jb21tb24uYz8KPiA+IAo+ID4gSUlSQyB0aGUgdHlwZSBDIHBoeSBhbmQgdGhl
IG5vcm1hbCBwaHkgc2hhcmUgdGhlIHNhbWUgYmFja2VuZAo+IAo+IEhpIElub2NoaSwKPiAKPiBU
aGUgYmFja2VuZCByZWdpc3RlciBpbml0IHNlcXVlbmNlIGlzIGluZGVlZCBzaGFyZWTigJR0aGlz
IGRyaXZlciBjYWxscwo+IGszX3VzYjNwaHlfaW5pdF9wb3J0KCkgb24gYm90aCByZWdpc3RlciBj
b3BpZXMuCj4gCj4gVGhlIHBoeV9vcHMgdGhlbXNlbHZlcyBjYW5ub3QgYmUgcmV1c2VkIGRpcmVj
dGx5LCB0aG91Z2guIFRoZSBjb21tb24gb3BzCj4gb3BlcmF0ZSBvbiBhIGxhbmUgZ3JvdXAgKG9u
ZSBtYXBwZWQgYmFzZSB3aXRoIGxhbmUgb2Zmc2V0cyBpbnNpZGUgdGhlIHNhbWUKPiByZWdpb24p
LCB3aGVyZWFzIFBvcnQgQSBoYXMgdHdvIGluZGVwZW5kZW50IHJlZ2lzdGVyIHJlZ2lvbnMgKHR3
byByZWcKPiBlbnRyaWVzIDB4MTAwMDAgYXBhcnQsIDB4MjAwIGxvbmcgZWFjaCkuIAoKSUlSQywg
SSBoYXZlIGxlZnQgdGhlIHJvb20gZm9yIGluaXRpbmcgdGhlIHR5cGUtQyBwaHkgYnkgcmVnaXN0
ZXJpbmcKdHdvIGdyb3Vwcy4gSXMgdGhhdCBwb3NzaWJsZSBmb3IgeW91PwoKPiBBZGRpdGlvbmFs
bHksIHRoZSBjb21tb24gb3BzIG9ubHkKPiBpbXBsZW1lbnQgLmluaXQsIHdoaWxlIFBvcnQgQSBh
bHNvIG5lZWRzIC5leGl0IGFuZCAucG93ZXJfb24vLnBvd2VyX29mZgo+IHRvIG1hbmFnZSB0aGUg
cG93ZXItZG93biBvdmVycmlkZSBhbmQgdGhlIExGUFMgUlggZmlsdGVyIHZpYSByZWdpc3RlcnMK
PiB0aGUgY29tYm8gZHJpdmVyIG5ldmVyIHRvdWNoZXMuCj4gCj4gQmVjYXVzZSBvZiB0aGF0LCB0
aGUgZHJpdmVyIGtlZXBzIGl0cyBvd24gb3BzIHdyYXBwaW5nIHRoZSBzaGFyZWQgaW5pdAo+IHNl
cXVlbmNlLgo+IAoKR29vZCwgdGhpcyBpcyBmaW5lIGZvciBtZS4gQWNjb3JkaW5nIHRvIG15IGtu
b3dsZWRnZSwgdGhlIGNvbWJvIHBoeSBhbmQKdGhlIHR5cGUtQyBwaHkgc2hhcmUgdGhlIGJhc2Ug
dGhpbmdzLCBtYXliZSB5b3UgY29kZSBjYW4gZ28gZGlyZWN0bHkgdG8KdGhlIGNvbW1vbiBvcHM/
IFNvIHRoZSBjb21tb24gdGhpbmcgY2FuIGFsc28gaGF2ZSB0aGlzIGZlYXR1cmUgY29udHJvbC4K
ClJlZ2FyZHMsCklub2NoaQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KbGludXgtcmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJh
ZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51
eC1yaXNjdgo=
