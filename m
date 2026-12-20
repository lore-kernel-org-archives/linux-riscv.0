Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD383606A31A
	for <linux-riscv@archiver.kernel.org>; Sun, 20 Dec 2026 07:26:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=boTDsJXT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Go20WbQj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=L0RpjkgsHLqDaV7fnzijyrRgT9CD1nse9OYJeYvQXXk=; b=boTDsJXT/ngUU1euyaaI24XGMd
	TVuDg/q53LrKu0QY5GrimkL+JhELFjyoz3Gxb1eLc7z7bdUgauxSKnIUL2aHDXVU748zyCtrgrSPn
	1FhV/ndI3FUwpyPTeuMzxERfDEr8/xAmtT0ZizzMoMrWoonEeVqSdyGnnAtsHCgTDQnFvCjL1NiBB
	ORpJ+0cmvjBeKsI0HeQFrlp6vY14byUXHJhY0eY5ZIfgRNvsV+QHeaYdbIZiHw+U0M50BVH793O03
	QMZy06rElm+aH4DUlKY6YrXrAF0xdP4R6zM3I+ERo3c+aqVsV3723h9JSkkW3HmD5W3r9ykrValou
	6g5gnV9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfBJb-00000005nwp-4BI3;
	Sun, 20 Dec 2026 07:26:44 +0000
Received: from mail-yx2-x09.google.com ([2607:f8b0:4864:41::9])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfBJa-00000005nwS-0GlC
	for linux-riscv@lists.infradead.org;
	Sun, 20 Dec 2026 07:26:43 +0000
Received: by mail-yx2-x09.google.com with SMTP id 00721157ae682-8b7c62a4bcdso7995937b3.0
        for <linux-riscv@lists.infradead.org>; Sat, 19 Dec 2026 23:26:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797751601; cv=none;
        d=google.com; s=arc-20260327;
        b=IiNkdexNjva298Nvb+YzDrofRjzhz0Dg2mqSVEzuzm/WUY9gCehL+KDpK/Q2ZFoxab
         HF2VCVUzW+YTK5a8sL4aXsrN6Q/i0w7Aehbw4+F3ua5TqvRKTkYVfNkwdWKtN7Ox0iVG
         /Oc2jQm64W9STs4fzxtdbn4KJhsV7ZTjWnpv2xULDCGM1uocTyVnkNI6GYJwBj5NivZd
         uclvZ6RGKOpiAxO/163hwqMVQ41lz5pDVknBz2U1Al02qRdgCnARvAa54trV14vdX3U2
         8/jkf70nK5RzcCRFhJbHk/dYap+HOuBhRbetELbUrw7Kkr5s+BWuN6S4/3GjzI0LjLFJ
         eP/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oftdlMz1NHv7i0OnKOInYMJCU0gnBNSQwhEQqp4k51g=;
        fh=sGasXfAP6aE6TIge23KACqSHmITFSGRwTpSD1JF3UyI=;
        b=DiPCMjWtNA3uz/bPRw5JFiee/GZel1LsOOw3Dy+ZfZSPCD5eJVEI3lRhAfjKniX0YE
         563ihG4zV9HAiOxGX/A/GZxXXtG9K2Lnn1DqXTk8bGMw0aUtzQ+OXs6HOKub6xl7G6Va
         rBcVp7F/SQOUtTn527xQ7a/NRHh3CRlVfkP73zl81iS+fIwktHCGW0LFnRD+d6M9qOLI
         TPK0Um0CPWMI0gvE644pqtNu070pX2h2UzLBYAoQ9rv45wqNigFk/Qj+qB/Uc9twoFFv
         YfSUZYiNgsmlyzcow1yj0BCzJnDaYFWfen4FIdbxSiCLIrEl/eYeRNkivwooobrp4Roe
         whzA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797751601; x=1798356401; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oftdlMz1NHv7i0OnKOInYMJCU0gnBNSQwhEQqp4k51g=;
        b=Go20WbQjveQrgz0UnKpYhX8Wn7ZFZ2NYRJJv3ZG81mnD4qcBRjjZgIqWPgQgkpvf6i
         dZOAeCkV3ykJ9LnFahW5xseOSMMgBjqhO0033XIDwPamd4qK4FZs6KS637bcIinz7SzZ
         I+9Cmdu0s7P1X2WD1MvdNq3E7GdAlyMc4xzt2Gu09XMwD3GkLvth4mxNaICdmMhzsHw1
         SqlYyD1Uzer7NzOhCR6TW/OTeKoql0zklv9OeTko/YIRrGVDNzSaWcMzUSr3CqWMa84S
         Fz2P4w5wq9mM1yOmRPwXNLTV/ZNBMwYMqWxChLEsbBYC2y44LdbibiJXNXL2eDDjSpRA
         Obxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797751601; x=1798356401;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oftdlMz1NHv7i0OnKOInYMJCU0gnBNSQwhEQqp4k51g=;
        b=NY64eS3Mes/9cQVzsWUCd5DTGrFiSLbW5wgNtHNsTNhiXHvBXo/LWeWa832/D3qnx5
         6GKxHbTf7LKTM8pxvqH7xxnIzbHXC7s1yjqnULj1sU4mY28DbADDSImVzB5rqhf62Cz2
         MfXNqoX6O9G6dKd4s/zFxUTETBDQqLOjJywT4OtQesxFDJRpP+u72jeSurQt+Ajeg7Al
         vapAWne5ZRUGQLrnjAQQCJwUGoD1EQrMFIfdtE6qpw51xMoGipDele5BoS5G9btW3BIK
         h73qj5CVMrNbNO+cmFOYv/cI6QFyat338qK3eTgreF/AgRratYmeQ0Kp/afmnZWKrQUm
         uimg==
X-Forwarded-Encrypted: i=1; AL+hErGrkMaU6OldEuacSKRXINQxKu6OCE2dSyopdQnudWkGE2VcbIQc+b9qoLgAHBpqMaq8V4I5yZpIXczuRg==@lists.infradead.org
X-Gm-Message-State: AB4q+uGQRlGEexHB0/f7su6ZcHwHsrO5la6cjdLjaJ1ibgMF5IDfdl4k
	RaoDAsoZlAckygAnd+ja6lB33YRtvqIurTIDq7oBpQN/3B203wwxUXOsrnKCJXxovDZ9g0jqrOv
	iPODeLDMZY05XCjLScm08PyTtza7o6Zs=
X-Gm-Gg: AZFdTZeqEN6eTnhIAqlf4p1uxHyyWud6yomiSo5q71AoTnbdR5J9i8E2HZrhdlcnHCo
	lfTxopUz2QZi9CHRqy6sqc/zvBrm5HGAuoHm2wN5k3YrYTy4WDKTNOcxCqjwwlEQRsAkAnzbuHt
	Dm9+z1N/AYiRgZ9uCWasVzQnnZRXYPfz096VLxi2SkKFY0Ge5tdLGadcD+NrfYC2YpV0i5vg4XT
	m263vEqzkZBeAYY67shJ6Wv44AJrekD2DycUmfWentlbQcCCbksrSwKieMgZvxXJ9nk8ddLc+EM
	jta+Ae/+AkEpDWkCm9YjRO/5+45ajB9sH2WXZH2rWVNiH7guEGnjA4rBIjkJZw1cmFiGQ76fp08
	BpCJ1F97kvFYarWd5WBkbRXJkYkvHL+COI6/D7jO0W0VkAZoS3LmhF3UP6DbWZe3GmNBriB5RhG
	CEitgP
X-Received: by 2002:a05:690c:c95:b0:8b3:17fc:1066 with SMTP id
 00721157ae682-8b8e3397bf9mr13246667b3.44.1797751600728; Sat, 19 Dec 2026
 23:26:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261219131959.2165831-1-l1za0.sec@gmail.com>
In-Reply-To: <20261219131959.2165831-1-l1za0.sec@gmail.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 15:26:28 +0800
X-Gm-Features: Aa3M54oADdE6wKOb4ATTFjmmcLlJT26H4sVhBByA1gXW46ZA68kg0QWJ0iYUixE
Message-ID: <CAAwbnpf9kyVgF7OAZGQ1e=ikq_15_RQjaDtvgLiyKJXRBs2nKg@mail.gmail.com>
Subject: Re: [PATCH] spi: microchip-core-qspi: honor chip select level
To: conor.dooley@microchip.com
Cc: daire.mcnamara@microchip.com, broonie@kernel.org, 
	linux-riscv@lists.infradead.org, linux-spi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_232642_120496_3C123600 
X-CRM114-Status: GOOD (  17.37  )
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gU2F0LCBEZWMgMTksIDIwMjYgYXQgOToyMOKAr1BNIDxsMXphMC5zZWNAZ21haWwuY29tPiB3
cm90ZToKPgo+IEZyb206IEhhb2NoZW5nIFl1IDxsMXphMC5zZWNAZ21haWwuY29tPgo+Cj4gVGhl
IFNQSSBjb3JlIHBhc3NlcyBhIGxpbmUgbGV2ZWwgdG8gc2V0X2NzKCkuIEludmVydGluZyBpdCBs
ZWF2ZXMgdGhlCj4gYnVpbHQtaW4gY2hpcCBzZWxlY3QgaW5hY3RpdmUgZHVyaW5nIHRyYW5zZmVy
cyBhbmQgYXNzZXJ0ZWQgYXQgaWRsZS4KPiBVc2UgdGhlIHJlcXVlc3RlZCBsZXZlbCBhbmQgYWRq
dXN0IHRoZSBzcGktbWVtIGNhbGxlcnMgYWNjb3JkaW5nbHkuCj4KPiBUaGlzIGlzc3VlIHdhcyBp
ZGVudGlmaWVkIGJ5IGEgdG9vbCBkZXZlbG9wZWQgYnkgb3VyIHJlc2VhcmNoIGdyb3VwLAo+IHdo
aWNoIGNvbWJpbmVzIHN0YXRpYyBhbmFseXNpcyB3aXRoIExMTS1iYXNlZCBhbmFseXNpcyB0byBp
ZGVudGlmeQo+IHBvdGVudGlhbCBidWdzIGluIHRoZSBMaW51eCBrZXJuZWwuCj4KPiBUaGUgaXNz
dWUgd2FzIGlkZW50aWZpZWQgdGhyb3VnaCBhbmFseXNpcyBvbmx5IGFuZCBoYXMgbm90IGJlZW4K
PiB0cmlnZ2VyZWQgb3IgcmVwcm9kdWNlZCBhdCBydW50aW1lLiBUaGUgZGVzY3JpYmVkIGZhaWx1
cmUgc2NlbmFyaW8KPiBhbmQgaW1wYWN0IGFyZSB0aGVvcmV0aWNhbDsgd2UgaGF2ZSBubyBvYnNl
cnZlZCBydW50aW1lIHN5bXB0b21zIG9yCj4gY29ycmVzcG9uZGluZyBrZXJuZWwgbG9ncyB0byBy
ZXBvcnQuCj4KPiBSZXBvcnRlZC1ieTogWWloZSBaaGFuZyA8bDF6YW9Aemp1LmVkdS5jbj4KPiBG
aXhlczogNzY3Mjc0OWUxNDk2ICgic3BpOiBtaWNyb2NoaXAtY29yZS1xc3BpOiBjb250cm9sIGJ1
aWx0LWluIGNzIG1hbnVhbGx5IikKPiBDYzogc3RhYmxlQHZnZXIua2VybmVsLm9yZwo+IFNpZ25l
ZC1vZmYtYnk6IEhhb2NoZW5nIFl1IDxsMXphMC5zZWNAZ21haWwuY29tPgo+IC0tLQo+Cj4gZGlm
ZiAtLWdpdCBhL2RyaXZlcnMvc3BpL3NwaS1taWNyb2NoaXAtY29yZS1xc3BpLmMgYi9kcml2ZXJz
L3NwaS9zcGktbWljcm9jaGlwLWNvcmUtcXNwaS5jCj4gLS0tIGEvZHJpdmVycy9zcGkvc3BpLW1p
Y3JvY2hpcC1jb3JlLXFzcGkuYwo+ICsrKyBiL2RyaXZlcnMvc3BpL3NwaS1taWNyb2NoaXAtY29y
ZS1xc3BpLmMKPiBAQCAtMTY0LDcgKzE2NCw3IEBACj4gICAgICAgICByZXR1cm4gMDsKPiAgfQo+
Cj4gLXN0YXRpYyB2b2lkIG1jaHBfY29yZXFzcGlfc2V0X2NzKHN0cnVjdCBzcGlfZGV2aWNlICpz
cGksIGJvb2wgZW5hYmxlKQo+ICtzdGF0aWMgdm9pZCBtY2hwX2NvcmVxc3BpX3NldF9jcyhzdHJ1
Y3Qgc3BpX2RldmljZSAqc3BpLCBib29sIGxldmVsKQo+ICB7Cj4gICAgICAgICBzdHJ1Y3QgbWNo
cF9jb3JlcXNwaSAqcXNwaSA9IHNwaV9jb250cm9sbGVyX2dldF9kZXZkYXRhKHNwaS0+Y29udHJv
bGxlcik7Cj4gICAgICAgICB1MzIgdmFsOwo+IEBAIC0xNzIsNyArMTcyLDcgQEAKPiAgICAgICAg
IHZhbCA9IHJlYWRsKHFzcGktPnJlZ3MgKyBSRUdfRElSRUNUX0FDQ0VTUyk7Cj4KPiAgICAgICAg
IHZhbCAmPSB+RElSRUNUX0FDQ0VTU19PUF9TU0VMOwo+IC0gICAgICAgdmFsIHw9ICFlbmFibGUg
PDwgRElSRUNUX0FDQ0VTU19PUF9TU0VMX1NISUZUOwo+ICsgICAgICAgdmFsIHw9IGxldmVsIDw8
IERJUkVDVF9BQ0NFU1NfT1BfU1NFTF9TSElGVDsKPgo+ICAgICAgICAgd3JpdGVsKHZhbCwgcXNw
aS0+cmVncyArIFJFR19ESVJFQ1RfQUNDRVNTKTsKPiAgfQo+IEBAIC01MDgsNyArNTA4LDcgQEAK
Pgo+ICAgICAgICAgcmVpbml0X2NvbXBsZXRpb24oJnFzcGktPmRhdGFfY29tcGxldGlvbik7Cj4g
ICAgICAgICBtY2hwX2NvcmVxc3BpX2NvbmZpZ19vcChxc3BpLCBvcCk7Cj4gLSAgICAgICBtY2hw
X2NvcmVxc3BpX3NldF9jcyhtZW0tPnNwaSwgdHJ1ZSk7Cj4gKyAgICAgICBtY2hwX2NvcmVxc3Bp
X3NldF9jcyhtZW0tPnNwaSwgZmFsc2UpOwo+ICAgICAgICAgaWYgKG9wLT5jbWQub3Bjb2RlKSB7
Cj4gICAgICAgICAgICAgICAgIHFzcGktPnR4YnVmID0gJm9wY29kZTsKPiAgICAgICAgICAgICAg
ICAgcXNwaS0+cnhidWYgPSBOVUxMOwo+IEBAIC01NDksNyArNTQ5LDcgQEAKPiAgICAgICAgICAg
ICAgICAgZXJyID0gLUVUSU1FRE9VVDsKPgo+ICBlcnJvcjoKPiAtICAgICAgIG1jaHBfY29yZXFz
cGlfc2V0X2NzKG1lbS0+c3BpLCBmYWxzZSk7Cj4gKyAgICAgICBtY2hwX2NvcmVxc3BpX3NldF9j
cyhtZW0tPnNwaSwgdHJ1ZSk7Cj4gICAgICAgICBtdXRleF91bmxvY2soJnFzcGktPm9wX2xvY2sp
Owo+ICAgICAgICAgbWNocF9jb3JlcXNwaV9kaXNhYmxlX2ludHMocXNwaSk7Cj4KPgo+IGJhc2Ut
Y29tbWl0OiA5ZTc0MzcyZjJkNWQ1MzcwMzAxOGVhOTM4MDVmMGYzMzE1Mzk5MTkzCj4gLS0KPiAy
LjQzLjAKClBsZWFzZSBob2xkIG9mZiBvbiBhcHBseWluZyB0aGlzIHBhdGNoIGZvciBub3cuIEkg
bmVlZCB0byBwcm9wZXJseSByZXByb2R1Y2UKYW5kIHZlcmlmeSB0aGUgaXNzdWUgYmVmb3JlIHJl
c2VuZGluZyBpdC4KClNvcnJ5IGZvciB0aGUgaW5jb252ZW5pZW5jZS4KCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlz
dApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQu
b3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
