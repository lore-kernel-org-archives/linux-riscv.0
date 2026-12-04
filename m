Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FB8C606A322
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 10:58:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jiHhbIEH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=WBZdPVsA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xfaN+qTyQOgR5bVvIveeRLjZxuDnEFxAHmrCoeaJR34=; b=jiHhbIEHMwQusrC4bckREdTMBb
	QGXOBqM2QPtFS5Ye1H0MQFFadybrTg73QrgdEWF5in1Cmye5tE6Oo7EtBoroqeo2yWHNlxJcpm0Je
	/kBHccql4QbhhtQPtgTEiqs+3C7yFXXiZ0ftVWe4gYta6o7+KpSBJqmPkKKs6Sm8iSESKLDwOdtFE
	+zP1ByUBDofOhVodFkR9gImX1hGJMJy2jSIGzq1jZSwXXLqpNmBDX445CyCp1AaGHcAobpWqeQ2Ze
	S9p7LeNIjHhCwhsrXtIGhOq1MLc5FkNg8Fe1bkm11KTShvqa7kMP6Ri8tvIFlUpUTn+JTYa2rjXoC
	xdVgva5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQzv-000000003gN-0bpN;
	Fri, 04 Dec 2026 10:58:39 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQzq-000000003eF-2beV
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 10:58:35 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-48e3b22e971so402801f8f.0
        for <linux-riscv@lists.infradead.org>; Fri, 04 Dec 2026 02:58:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796381912; cv=none;
        d=google.com; s=arc-20260327;
        b=YhQbmigmbfqkHw8TgSkIurDnT9ZiiOMqGPrKH/FTZYcTOo7ZZr9z8r8sxNISBSauFk
         uGE3HJelSbv8dl4u2dATKD6hOQOgCA/QcXl18u6Kg68KFn+UBeOi02uImNPjilUdeIvY
         Gq4nUDFw+6kOjUFDA32SqyCpSDUisKuKawR3qXmfGfHKq6E8fWCNjWijjSGCWbOB65bK
         7+bbWgrgH3PAUTReePisX4IjyYSclX2reXlcO7ytOBGUxpax2cbEcpWS3QcsUywUjjX/
         reN9AkuSRvqfw3o/YWXSSAeABhEBO4WRoMDNdDmUuMkUQx6hgjvLyQUYt/4yuEo2iLvu
         syig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=44eCyfvXO0C1Vob9pYAwxeubSkKR0LvfxGxSMtriSUA=;
        fh=Dhv1juEY3dS0kPh0S9TIKgIaNRd5lJH1rEXEVFUHm5U=;
        b=hsPQh5XyFSO9QqKN51Kv8XVK5Nb2R9ASP9xy33WDtexYx9s2FdjY8dEn5hiihJhGWF
         4D5aNAnwtcOKP7/aII2cPdF82Ospi4l2mAiB+3jGNWZxuvGm/7pgxXE8+qEy8FVmJg0C
         VIVOJRt8y0kYVatUqlk3qAuZZ4qQOQpgCXzVQyMWib1tyr6DLuQ9Qro4uTsB4vD0AhU6
         gyicKL8LeX7+JH0aoHjmaMKvEI0dO2ZdfLRkGHNYCaDz4GkR8hlqDWgidHNqBLqoWhn7
         ARv7ltNhXpTpuh45PPpO+PS/U0xXDApcdf5NjdImrGbAJ2mJxgAJOf0A2xikd3oCUTMy
         zjxw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796381912; x=1796986712; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=44eCyfvXO0C1Vob9pYAwxeubSkKR0LvfxGxSMtriSUA=;
        b=WBZdPVsA3DhlEqSEyu4njUkKljtjOf+UTefABqsjHXlaPVNpE8+bkR3OpXlsKbHw5+
         1eFFPDta8+/250LUWhx0s6qOnLzgZGv/oDEysRSp2kwTUv7tjf+AHoND/x1zpRy9FNr+
         yxKW0t1WGufVIIcsQsEmERZYwhHWQARPdPpXywe212YO0KoJvOa8e2m/GxAq+4c9bDym
         XoBAWlvs5LdWl7uCUMHdiDnDF627iyQTsYy9LdDwpdY/0y4oPlTdNw+X6CGXz8h2h56a
         AKVZBqkBdW5XCf+U7DC2zKHrni99bQxaX7vfUgayY/MyYOUCsDYlEYwkli2rbPyg3k4k
         07iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381912; x=1796986712;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=44eCyfvXO0C1Vob9pYAwxeubSkKR0LvfxGxSMtriSUA=;
        b=TH6lsAGrF6Af24UYW+oVY267intctAM0Spmp0XhkjbJLHlYga82sSwVkpcF4U9Keu6
         C5SoumTTndHe67JMhg8vc1nWID1KcbpSVElaWHodYwq9Jsv7QbWPKqYLl3ryIUlnK4n/
         Av86dFVP0RRwY/T/+2eYeX+L9zKLAV2ops64x7a7DONLD+3siZb5jMFPGNJ82Q8zRBPH
         XoBEmb7G9OinHPSyGIWiThlbp3NApLzn6iFVXoZn3MCRD/DiPNh1KFlU4D0956MTgwNB
         CQMFYX6RD1aUcXn0xHYP8VfQ5GEkPBwPZph6qVNFCr50zasXR4Lsmjjwu4V7VracTi7j
         zcUw==
X-Forwarded-Encrypted: i=1; AL+hErHiVJB9ei6XaWQhJK7sKHrMRXRoVoGA0fWwAgi0LpeHC1xx/iG1ebyXgC3yGQBtSoU0IPMIdPwKC0AiGw==@lists.infradead.org
X-Gm-Message-State: APuU4Z93ioVM4fUoWzO7vq7C+1rMeN0ebSMkENCZHzArTZOfk5yszKxk
	hBXIOzzTtqQVefjV6wPpC+Pzy3goEr5/29yEEdiQcA4S0h+BUExdvHmwUwj2cli3kBzF+uv2nci
	d/43H8QFCdg9NsL7eUpQ9YyH8lHWazodmaHeONAewmw==
X-Gm-Gg: AZFdTZfJu2TMlfIoVBuj3EmcZy5xrB9laHxIihd8p+/GPLjtRR0kFKIuTc0aaZ6jr11
	a1hihLqc+0QosTIeV54535yFPpK1TvGcYw9MLW0FvVm0drVRpGFzwx9Vppvkt/2M12XqhuKB+iN
	Y7tuCan/iXpzlqlLo7+NCqwQUlw+o8tvjPa4SLBQ74k3k1y8Ri5YmxzDLcUBt4QdReR65nvpmnG
	xjLeDO96RwqNEORWSK4l3vfrkXrNTXXs3HNeCjbLzTEdpWMlvT7BK3x4NtRMx5OaEwAiGufg7BJ
	TPfeB29oOgsmYGvbL04sfrFavhkggO2VCL6uK9tLvkRAdusweXcdYVOtcBTd0cLP3r4EuDQ8uzn
	wkqNPkOTurChgNexV++e9ETMSINhjCncgWAOoOqCpchm4GzHYpAdNiW046lkG6X1AYrpoSNLiAN
	dy4eFpR9uZk59+0NDK+qB5tR+enTxdumpeFnU++9R6UgSrKMWcun90szKsRNzFHg9AsTzHmJiWr
	Jno
X-Received: by 2002:a05:6000:2012:b0:4af:e519:ccd1 with SMTP id
 ffacd0b85a97d-4d1eae45707mr3357678f8f.49.1796381911249; Fri, 04 Dec 2026
 02:58:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261116040049.1795610-1-anup.patel@oss.qualcomm.com>
 <20261116040049.1795610-2-anup.patel@oss.qualcomm.com> <a6ed6fbe-8248-4e91-a321-2ef629aa11db@oss.qualcomm.com>
In-Reply-To: <a6ed6fbe-8248-4e91-a321-2ef629aa11db@oss.qualcomm.com>
From: Anup Patel <anup@brainfault.org>
Date: Fri, 4 Dec 2026 16:28:19 +0530
X-Gm-Features: Aa3M54rXgUk0Yl6jBsyPAT2fZy1gPuxeqnpB0FdDUzKQEnGcOYsBn6O3M5sWXLI
Message-ID: <CAAhSdy3sKA2RE=4i0TQWUvK6iqQBizUmTVE3YF30RvbW9skmgg@mail.gmail.com>
Subject: Re: [PATCH v2 1/5] RISC-V: Move common MPXY helper routines to arch/riscv
To: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>
Cc: Anup Patel <anup.patel@oss.qualcomm.com>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Paul Walmsley <pjw@kernel.org>, Rahul Pathak <rahul@summations.net>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Jassi Brar <jassisinghbrar@gmail.com>, 
	Sunil V L <sunilvl@oss.qualcomm.com>, 
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>, Atish Patra <atish.patra@linux.dev>, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-clk@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_025834_681277_3E231F11 
X-CRM114-Status: GOOD (  13.29  )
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

T24gTW9uLCBOb3YgMzAsIDIwMjYgYXQgNToxN+KAr0FNIEFtaXJyZXphIFphcnJhYmkKPGFtaXJy
ZXphLnphcnJhYmlAb3NzLnF1YWxjb21tLmNvbT4gd3JvdGU6Cj4KPiBIaSBBbnVwLAo+Cj4gT24g
MTEvMTYvMjAyNiAzOjAwIFBNLCBBbnVwIFBhdGVsIHdyb3RlOgo+ID4gK2ludCBzYmlfbXB4eV9z
ZW5kX21lc3NhZ2Vfd2l0aF9yZXNwKHUzMiBjaGFubmVsX2lkLCB1MzIgbXNnX2lkLAo+ID4gKyAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHZvaWQgKnR4LCB1bnNpZ25lZCBsb25nIHR4
X2xlbiwKPiA+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICB2b2lkICpyeCwgdW5z
aWduZWQgbG9uZyBtYXhfcnhfbGVuLAo+ID4gKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgIHVuc2lnbmVkIGxvbmcgKnJ4X2xlbikKPiA+ICt7Cj4gPiArICAgICBzdHJ1Y3QgbXB4eV9s
b2NhbCAqbXB4eSA9IHRoaXNfY3B1X3B0cigmbXB4eV9sb2NhbCk7Cj4gPiArICAgICB1bnNpZ25l
ZCBsb25nIHJ4X2J5dGVzOwo+ID4gKyAgICAgc3RydWN0IHNiaXJldCBzcmV0Owo+ID4gKwo+ID4g
KyAgICAgaWYgKCFtcHh5LT5zaG1lbV9hY3RpdmUpCj4gPiArICAgICAgICAgICAgIHJldHVybiAt
RU5PREVWOwo+ID4gKyAgICAgaWYgKCF0eCAmJiB0eF9sZW4pCj4gPiArICAgICAgICAgICAgIHJl
dHVybiAtRUlOVkFMOwo+ID4gKwo+ID4gKyAgICAgZ2V0X2NwdSgpOwo+ID4gKwo+ID4gKyAgICAg
LyogTWVzc2FnZSBwcm90b2NvbHMgYWxsb3dlZCB0byBoYXZlIG5vIGRhdGEgaW4gbWVzc2FnZXMg
Ki8KPiA+ICsgICAgIGlmICh0eF9sZW4pCj4gPiArICAgICAgICAgICAgIG1lbWNweShtcHh5LT5z
aG1lbSwgdHgsIHR4X2xlbik7Cj4KPiBCZWZvcmUgdGhpcyBwYXRjaCwgYm90aCBzZW5kIGhlbHBl
cnMgd2VyZSBwcml2YXRlIHRvIHRoZSBtYWlsYm94IGRyaXZlci4KPiBUaGVpciBjYWxsZXIsIG1w
eHlfbWJveF9zZW5kX3JwbWlfZGF0YSgpLCBjaGVja3MgcmVxdWVzdF9sZW4gYWdhaW5zdAo+IG1j
aGFuLT5tYXhfeGZlcl9sZW4uIFRoYXQgbGltaXQgaXMgdGhlIHNtYWxsZXIgb2YgdGhlIE1QWFkg
c2hhcmVkLW1lbW9yeQo+IHNpemUgYW5kIHRoZSBjaGFubmVsJ3MgbWF4aW11bSBtZXNzYWdlIGxl
bmd0aC4KPgo+IE5vdyB0aGF0IGNhbGxlcnMgY2FuIHVzZSB0aGVzZSBoZWxwZXJzIGRpcmVjdGx5
LCBzaG91bGQgbm90IGJvdGggaGVscGVycwo+IGNoZWNrIHR4X2xlbiBhZ2FpbnN0IG1weHlfc2ht
ZW1fc2l6ZSBiZWZvcmUgdGhlIG1lbWNweSgpPwoKSSBhZ3JlZS4gU2luY2UsIGJvdGggc2JpX21w
eHlfc2VuZF9tZXNzYWdlX3dpdGhfcmVzcCgpIGFuZApzYmlfbXB4eV9zZW5kX21lc3NhZ2Vfd2l0
aG91dF9yZXNwKCkgYXJlIGNvcHlpbmcgVHggZGF0YSB0bwpNUFhZIHNoYXJlZCBtZW1vcnksIHdl
IHNob3VsZCBjaGVjayB0eF9sZXggYWdhaW5zdCB0aGUgTVBYWQpzaGFyZWQgbWVtb3J5IHNpemUu
CgpJIHdpbGwgdXBkYXRlIGluIHRoZSBuZXh0IHJldmlzaW9uLgoKUmVnYXJkcywKQW51cAoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3Yg
bWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3Rz
LmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
