Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8AF1606A322
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 07:17:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yKUPMOQZ;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=dS1TUmg0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Q3Cmk474ODghq+hq41B3Lj10d9zSp7kwMm+kcaXkMSY=; b=yKUPMOQZFMuDBoRB52SWi9Z+uu
	ed4fFT8YB34IJXCgkri/HxiVC0UViqTVB4tWIhTUwpHEtgVDWon8VYoxVP5HjlbWqQu3sQWpEvxaN
	RYEVdle0PwDedlDBrA0dMS8j47kGnBR3aCjnDY+CO6QFmmvF5IHkKoViHId8O6PdWo76YnXtKUHXl
	H3tRmPQqxM4r570+INgOXPVrN/AN1hvOiSpLkOtiE5NeYDO/uTASQraYxSRT4QCuIvUYxcXEsXa+B
	Aazo0KlqdQMcQqUW7BzcQ0rdh8GYcq4tv9shRhnB7YF906zJn8HcxbLh3uV8rYZCstURAHD97rzcF
	m/twQ/Zw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNXP-0000000Gu9a-3mbu;
	Fri, 04 Dec 2026 07:16:59 +0000
Received: from mail-oo1-xc32.google.com ([2607:f8b0:4864:20::c32])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNX1-0000000Gu7P-0wmz
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 07:16:59 +0000
Received: by mail-oo1-xc32.google.com with SMTP id 006d021491bc7-71b30ed75a1so347523eaf.0
        for <linux-riscv@lists.infradead.org>; Thu, 03 Dec 2026 23:16:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796368587; cv=none;
        d=google.com; s=arc-20260327;
        b=CUSfRwKfRO+rUqeI9SJZKTqzAOfUV8whhTQE8ozeqwzTsa3Sz5F8RkGXTc5MR1TdZH
         5woMFFwxw51dylbyLGJtaZHHW/YzVeOyrQygUZkMpsc/GdwcEGJ2FVrh1cdlfTHrwU4q
         tgCKUPMMppr/BWNRuZb4TTrrzgWs9BF3zZ17U95fK7v4+G/cT7hHEo2b/GX1P9KMOKi8
         3Li54xfM1ephOqrrxo+C8kidCTka+O6rMr2IFYHmPqVK0LLHxdXydMVOmlFkkEb4MqUT
         eVtec3wRYQOR6tGcfIwNPz/RS6B5cyi2ipB3O+dR8YA4IfkK109cPRIL/4aMZap4hjzB
         5DCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GPnmuAdZylS42ohBMcewsx8u7DjVo/xs9FIG+rLXhBw=;
        fh=7hrT6gQp4MPIVQtJKqNnng3JP38quyjvS3+nNjJC79M=;
        b=BuGseokKuMYgtlwIGFj8psBF4xP9F5cP2HUwPWXkoUeAtSDRjCj9qdrzD12UZ1iD48
         Ww7N5UQKoSP/kvuFGXXsPOdas/LGQr4VNshVgl04sIXD/y+CFF9VKw+5WS55b//p8xe2
         vbmVyVCa4f58Ql/+5nFtXYonwDleaP7l/pHe0xipU88E67mzz6Um518kiAACRapt//gE
         lINWzg5iWj7h2CKg31nDoac96G1xrln42FENXoH1rh4WJ/BF3tak/q35yIc60RCOUHfS
         i2MQeWDcysefBhlActet6KxtQfopto4lqH20E6d8KWhz+eW+XKjWOq7/D1GsNSt1asP3
         NaAA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796368587; x=1796973387; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GPnmuAdZylS42ohBMcewsx8u7DjVo/xs9FIG+rLXhBw=;
        b=dS1TUmg06GjG9c9kB2AfmKsQOw4K7A0YBYmsRFkbINRbANJM4S9DsRe5Yna3AlTRgR
         CDdxQFaV5vWNHFZ4yLGKhaVngi0fX2wAqbBrvt0V9VyBP/sUBRtLPW4SaiJk9sdneZ7P
         f43sQN+KxgkSwWYN/8i9+23wUsue1qqTvnPIOYEV1IoqEY/mJ0scOt2EoUSQElgjrmEd
         H1bmuSlsZOeBiWNsQsPeDYibmZeUPoTwd3PZeElHAX5xAiEA/PYW/a8BUGA7BIXK0CAS
         Zi5SX8NaSl8Spu+idd1bIwPSglDle4QOSYjNHgYbf8MHU7AkpPpMgZ6nt6K+eGiX/7M/
         aP6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796368587; x=1796973387;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GPnmuAdZylS42ohBMcewsx8u7DjVo/xs9FIG+rLXhBw=;
        b=FXWn5BaJzpMQeJs0NlU70aLgaoAtlWYFadXcXjxdEingsmZXis+/7zDuz04R29oUQe
         ERW8zkIasngYFrVrEl6KCcMQ0TfJF7shqJKmmc4vHwd5zF5s/UBfgNnZISQANXqmTOfW
         Nhpt4nIylStjonJplO5ynY4Ib84glhVPut77jRAMSnPTLxkJJU324lwCzMgBimfVbMkm
         QgtQqjAZPD/ujaQKQEd7gub2TxgzuoeQ3T+s/9tzLk0bNpY860VACjZLZ0S8ESlti3zO
         d84dmH6NH7HDlhEtf1fUM0JFCeKEbMM//klJvaJMJn49ckVKerlDof0BlCgGZtOfoD4Z
         84qQ==
X-Forwarded-Encrypted: i=1; AL+hErFs4hdIxVtqGoMaguR+eYCd0Vb4BUeC+Zu89P57pwxkDlcszx2Tx4ooU+vEQO53Z+zy7olRhlkoepuPTg==@lists.infradead.org
X-Gm-Message-State: APuU4Z9WbuXfS1EZJXdi9bED7lRoAD3bBpC80HNijwiJIe9StFNWELgh
	G0abhDFXwv74V+VnQwEr6T2jYZmWtS3HkpBVsE4PtJ0DU/wN0c9xV42qpxUB5Hs1tH3Fh+iO+uH
	tKpnzvdcI+YUtmgQCMT5tW0kOaAtXJXkAVi122RaJaQ==
X-Gm-Gg: AZFdTZdxGicGwc5uybAoFK3+peK3nl+FKsZdD6HKLCMVvLe1Bl2ZLWFuJECmJu4rH8L
	ashg9seupWffk4ALLZLXAwOHeBCiYY+YQR2BUj7czqxaboKoaBuSJcwSYq7vdxp5jZs/DO2VF8W
	tjMZhUjSFBSDWMoQLBGkZBPR3a5kX06gZWXxWsAT4EH25NRicBtTv+ZTIFQrAlFE2NvadI/+Uv6
	sNkAQk9vkL52jwGYzMEICMTjRRtHMJzsB1I9cKXSIBx0zXdtlP0dmP8jN45oJr45ZBUCPR4cbrB
	O7T7M8q0fbvx9TQ9eI+Y6VMIsfhkWO0wNcdA/1dNdJSohYEJoNvI+iBTm/LNaxyem7/OXhTd9FJ
	5ddAj65kz//KezJoX7u907DZsOA0gbFAHmtmLLdAgWIA=
X-Received: by 2002:a05:6820:3512:10b0:71a:d99b:e879 with SMTP id
 006d021491bc7-71bf2071de4mr615455eaf.29.1796368586848; Thu, 03 Dec 2026
 23:16:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202141826.45757-1-yang.yicong@picoheart.com> <20261202141826.45757-3-yang.yicong@picoheart.com>
In-Reply-To: <20261202141826.45757-3-yang.yicong@picoheart.com>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Fri, 4 Dec 2026 15:16:13 +0800
X-Gm-Features: Aa3M54qregGMxNpxJW0vDsJU6BGM_2QxfnRBFFXG403QURB9S-Ifa98RIHUs4bs
Message-ID: <CAEEQ3w=Tk3gSRiCUKJ+Km95=wE1od4LTsr_j3XExxNfyxYiFoQ@mail.gmail.com>
Subject: Re: [External] [PATCH v7 2/5] riscv: insn: Support decoding of CBO instructions
To: Yicong Yang <yang.yicong@picoheart.com>
Cc: pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, 
	linux-riscv@lists.infradead.org, conor@kernel.org, wangruikang@iscas.ac.cn, 
	ganboing@gmail.com, alex@ghiti.fr, cleger@meta.com, geshijian@picoheart.com, 
	niehaitao@picoheart.com, gaohan@iscas.ac.cn, jszhang@kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_231635_301673_68BF6C15 
X-CRM114-Status: GOOD (  11.94  )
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgWWljb25nLAoKT24gV2VkLCBEZWMgMiwgMjAyNiBhdCAxMDoxOOKAr1BNIFlpY29uZyBZYW5n
IDx5YW5nLnlpY29uZ0BwaWNvaGVhcnQuY29tPiB3cm90ZToKPgo+IEFkZCBkZWZpbml0aW9ucyBm
b3IgZGVjb2RpbmcgQ0JPIGluc3RydWN0aW9ucy4gUmVuYW1lCj4gUlZHX09QQ09ERV9GRU5DRSB0
byBSVkdfT1BDT0RFX01JU0NfTUVNIGFzIHNwZWMgZGVmaW5lcwo+IGl0IGFzIE1JU0MtTUVNIGFu
ZCBpdCdzIGFsc28gdXNlZCBieSBDQk8gaW5zdHJ1Y3Rpb25zLgo+Cj4gVGVzdGVkLWJ5OiBIYW4g
R2FvIDxnYW9oYW5AaXNjYXMuYWMuY24+Cj4gU2lnbmVkLW9mZi1ieTogWWljb25nIFlhbmcgPHlh
bmcueWljb25nQHBpY29oZWFydC5jb20+Cj4gLS0tCj4gIGFyY2gvcmlzY3YvaW5jbHVkZS9hc20v
aW5zbi5oIHwgOCArKysrKystLQo+ICAxIGZpbGUgY2hhbmdlZCwgNiBpbnNlcnRpb25zKCspLCAy
IGRlbGV0aW9ucygtKQo+Cj4gZGlmZiAtLWdpdCBhL2FyY2gvcmlzY3YvaW5jbHVkZS9hc20vaW5z
bi5oIGIvYXJjaC9yaXNjdi9pbmNsdWRlL2FzbS9pbnNuLmgKPiBpbmRleCA2ZmU1ZWI0ODdjNDUu
LjBmZTgxYTRjYTA2MiAxMDA2NDQKPiAtLS0gYS9hcmNoL3Jpc2N2L2luY2x1ZGUvYXNtL2luc24u
aAo+ICsrKyBiL2FyY2gvcmlzY3YvaW5jbHVkZS9hc20vaW5zbi5oCj4gQEAgLTEyLDYgKzEyLDcg
QEAKPiAgI2RlZmluZSBSVl9JTlNOX0ZVTkNUM19PUE9GRiAgIDEyCj4gICNkZWZpbmUgUlZfSU5T
Tl9PUENPREVfTUFTSyAgICBHRU5NQVNLKDYsIDApCj4gICNkZWZpbmUgUlZfSU5TTl9PUENPREVf
T1BPRkYgICAwCj4gKyNkZWZpbmUgUlZfSU5TTl9GVU5DVDEyX01BU0sgICBHRU5NQVNLKDMxLCAy
MCkKPiAgI2RlZmluZSBSVl9JTlNOX0ZVTkNUMTJfT1BPRkYgIDIwCj4KPiAgI2RlZmluZSBSVl9F
TkNPREVfRlVOQ1QzKGZfKSAgIChSVkdfRlVOQ1QzXyMjZl8gPDwgUlZfSU5TTl9GVU5DVDNfT1BP
RkYpCj4gQEAgLTEzNSw3ICsxMzYsNyBAQAo+ICAjZGVmaW5lIFJWQ19DMl9SUzFfTUFTSyAgICAg
ICAgICAgICAgICBHRU5NQVNLKDQsIDApCj4KPiAgLyogcGFydHMgb2Ygb3Bjb2RlIGZvciBSVkcq
Lwo+IC0jZGVmaW5lIFJWR19PUENPREVfRkVOQ0UgICAgICAgMHgwZgo+ICsjZGVmaW5lIFJWR19P
UENPREVfTUlTQ19NRU0gICAgMHgwZgo+ICAjZGVmaW5lIFJWR19PUENPREVfQVVJUEMgICAgICAg
MHgxNwo+ICAjZGVmaW5lIFJWR19PUENPREVfQlJBTkNIICAgICAgMHg2Mwo+ICAjZGVmaW5lIFJW
R19PUENPREVfSkFMUiAgICAgICAgICAgICAgICAweDY3Cj4gQEAgLTE3MSw2ICsxNzIsNyBAQAo+
ICAjZGVmaW5lIFJWR19GVU5DVDNfSkFMUiAgICAgICAgICAgICAgICAweDAKPiAgI2RlZmluZSBS
VkdfRlVOQ1QzX0JFUSAgICAgICAgIDB4MAo+ICAjZGVmaW5lIFJWR19GVU5DVDNfQk5FICAgICAg
ICAgMHgxCj4gKyNkZWZpbmUgUlZHX0ZVTkNUM19DQk8gICAgICAgICAweDIKPiAgI2RlZmluZSBS
VkdfRlVOQ1QzX0JMVCAgICAgICAgIDB4NAo+ICAjZGVmaW5lIFJWR19GVU5DVDNfQkdFICAgICAg
ICAgMHg1Cj4gICNkZWZpbmUgUlZHX0ZVTkNUM19CTFRVICAgICAgICAgICAgICAgIDB4Ngo+IEBA
IC0xODYsMTIgKzE4OCwxNCBAQAo+ICAjZGVmaW5lIFJWQ19GVU5DVDRfQ19FQlJFQUsgICAgMHg5
Cj4KPiAgI2RlZmluZSBSVkdfRlVOQ1QxMl9FQlJFQUsgICAgIDB4MQo+ICsjZGVmaW5lIFJWR19G
VU5DVDEyX0NCT19DTEVBTiAgMHgxCj4gKyNkZWZpbmUgUlZHX0ZVTkNUMTJfQ0JPX0ZMVVNIICAw
eDIKPiAgI2RlZmluZSBSVkdfRlVOQ1QxMl9TUkVUICAgICAgIDB4MTAyCj4KPiAgI2RlZmluZSBS
VkdfTUFUQ0hfQVVJUEMgICAgICAgICAgICAgICAgKFJWR19PUENPREVfQVVJUEMpCj4gICNkZWZp
bmUgUlZHX01BVENIX0pBTFIgICAgICAgICAoUlZfRU5DT0RFX0ZVTkNUMyhKQUxSKSB8IFJWR19P
UENPREVfSkFMUikKPiAgI2RlZmluZSBSVkdfTUFUQ0hfSkFMICAgICAgICAgIChSVkdfT1BDT0RF
X0pBTCkKPiAtI2RlZmluZSBSVkdfTUFUQ0hfRkVOQ0UgICAgICAgICAgICAgICAgKFJWR19PUENP
REVfRkVOQ0UpCj4gKyNkZWZpbmUgUlZHX01BVENIX0ZFTkNFICAgICAgICAgICAgICAgIChSVkdf
T1BDT0RFX01JU0NfTUVNKQo+ICAjZGVmaW5lIFJWR19NQVRDSF9CRVEgICAgICAgICAgKFJWX0VO
Q09ERV9GVU5DVDMoQkVRKSB8IFJWR19PUENPREVfQlJBTkNIKQo+ICAjZGVmaW5lIFJWR19NQVRD
SF9CTkUgICAgICAgICAgKFJWX0VOQ09ERV9GVU5DVDMoQk5FKSB8IFJWR19PUENPREVfQlJBTkNI
KQo+ICAjZGVmaW5lIFJWR19NQVRDSF9CTFQgICAgICAgICAgKFJWX0VOQ09ERV9GVU5DVDMoQkxU
KSB8IFJWR19PUENPREVfQlJBTkNIKQo+IC0tCj4gMi41NC4wIChBcHBsZSBHaXQtMTU3KQoKUmV2
aWV3ZWQtYnk6IFl1bmh1aSBDdWkgPGN1aXl1bmh1aUBieXRlZGFuY2UuY29tPgoKVGhhbmtzLApZ
dW5odWkKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxp
bnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0
dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
