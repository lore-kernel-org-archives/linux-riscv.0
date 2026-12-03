Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C59BF606A32D
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 09:36:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pFBnQzAI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=abRTn0rX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=G/2In4nfjwZfCKCzjVzBCFtjWmjlvCUh40SDv5TXrNg=; b=pFBnQzAI3mfl7X3DqOzsaet/94
	hzhSqCFM9sUKElKYDgSxfl7JPH9Xm/k8i7l6kaATnLhdcwh25pfUpdTuh3F5Pjb7WAJbdOzlvS+vs
	bgDGjADK2TbeDFBBXtSL1/iEZZmN9lc4EfKRQdVRRMq8dKFa3ve1t7RZoiOxqWw6UuhXdumjZB7J6
	5LI4eTGZyg5mPIUxYqGhBRolWK6rKM8VlBgmF6sENsuHgdPFxkGDkE76kQScpwv17IJjLGFuQQFcd
	wAObaOQV14ZL3uqE2dOWzvv9B4hX9LG9KNypq58GkR2077OwWXroVa90CE5Q4cvgHfA2eiwWox2uh
	Ue2qVtfQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ3F5-0000000E1Fd-23k7;
	Thu, 03 Dec 2026 09:36:43 +0000
Received: from mail-dl1-x122c.google.com ([2607:f8b0:4864:20::122c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ3F1-0000000E1F8-34c3
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 09:36:42 +0000
Received: by mail-dl1-x122c.google.com with SMTP id a92af1059eb24-1b5bbedcdbeso4618588c88.0
        for <linux-riscv@lists.infradead.org>; Thu, 03 Dec 2026 01:36:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796290597; cv=none;
        d=google.com; s=arc-20260327;
        b=Yo2DBqAefSoR+H5RojISwEt9wvoJPwlO3+hxT6iQHyIMHl+iCB5xIMtgdkbKVY5QvT
         OFMVK6CK8moEIFJg8PnEygJSbbIU5h0ZOqxztEpjFCiSAHd7yfjsg5aWGQTFnVuFTw2I
         hjW9J6cboydFsD9hQGq2YOZI/opyz8C5UoFqddsqa/mY8xFpZV5QvESJAqVniFzOtlld
         GLVcsuutdjLWHglGWkPjbUZaGD0N1lBArsn0CwP1RP4Za/E6EJ3D9ENUyE0FlJnIE0B9
         q8noNWOpht24kCjpUkGJgoKpXrjNZB4hA7KMHQKaJ4BxMyZsgowppLWn/Ym81cZ0yYNX
         TVrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/HMWM03HLviqgWtxXd848u0XPRr4QRylqhvIL3tzeAU=;
        fh=RXJzcVf+MoMSI5l/fAu38H23/5qerUE0+Ee4Ej/a+sw=;
        b=A7EO4GmjW+vk5CSGXkN6TPnLwH3vneYmZaSKjdddSZf0dkQdG5Q4J764ebjD1vFnYu
         GJ0woEk/EJOf98QvCByJner1KJ9zrXtk0xLDpNQxB/QB3lWVHk06YDqYI+Dwf6BdxQvw
         eUm+cuLp2XT0B1eLvRsoKiPyUnNv31NZGToVAonCocBetOzknrn6TPG1NqxpQpL4ScBJ
         SNpKbMLcfo84m0TRjPFhtPYDUmW2oOGo1fahL9tceVqdlpwFra1DFh/q89Q2jC/s0hAh
         6KsFMzl+ihONXBXxkEbWpLzfUpC38RrqYrNA+/WthYW1wquBV76duaPFd0EP29mvy5cR
         Rjfg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796290597; x=1796895397; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/HMWM03HLviqgWtxXd848u0XPRr4QRylqhvIL3tzeAU=;
        b=abRTn0rX6Jxfh+2rziEPGeP9MK3rJ4TBeSN51dxpa0DDZ+4yncBxfpfBovkjvrY6tH
         08WlZMeSssOzkwr4q4PurxAW7LwkkZw8V5gDK6OgrQZy4jDfeoDTfB/G3aOGiFuBC9FL
         v6G1bnDYSJxvImiOP4nSZ1Xgwj4cpKhTDORDzBZrPBWDPK7sH/TWq3nxa7tKE6A06O/p
         WXFJYwoh44IOSWXcOYhw9mhDlhSOt3S2Ex4CQtTJOFeYBAz61UaPp+4P2motyudkY5Mz
         MjMz6gNTw1iV+w77kUKbMRBvwCxn+6jDn6PKdQFOBh+QMSFyotnF58PZuaOIALlzqf4V
         DEzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796290597; x=1796895397;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/HMWM03HLviqgWtxXd848u0XPRr4QRylqhvIL3tzeAU=;
        b=CaaFw98E2P4XxP36J9+EgBlHXsHBzj7So6eT+CTb3OGm0VrjJjN282Q18lBWOzp3+X
         F9KSPclVGdCkWAZihiNt4fRMY29xpc0Znjf6wtqNF+lbGW06EJI88pWSDjNWcTvkmgUI
         7Nu+AmmGoMWS3SOUoE+6jzkJoc6DPfsYlQKDwWeW5YFLKoUN0EsIzs0sOPbSyiDQBdtv
         RiFONuNVa842fMDnQV6PD+FvZd4j02RroYReSYPtk9gv0g22Wq65Qb4sXfgZhad9mQtu
         IsSlz5cwa0Kr7vs9D5pQgZ/KXFoyaJYt477eM9NxKPvAFYNMBaLeqFO4JmuMrb1i5sHb
         jCBg==
X-Forwarded-Encrypted: i=1; AL+hErFz4MwGYCJkezTMrfZjs56BYLmdNC3fLE8Qovd5vyL3vvoHTuhrYGyCVBey0qY++pwdF0fuxzjAl5CLZQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z/UlkCWRwMk58mdU8bwq9cBRQxGBhMxY+0+2Jl7CZTzHFAr3q3j
	FIGBWvdNVMl0NYvyhKHLYgzpUb++W3RuoARVCnTk2Jh1oZkenEcKGQl/r5WWBIdvaLDC3DfwJRl
	oX+JuTbmB/pmcO+f+PbjrysJDhj/9E6ooA570Sp0lMutKB0zuK/52N2J7
X-Gm-Gg: AZFdTZeiopGelzfAhI6BGGfZX18CUcHmqZ7J72PgVvDaOb/6kC982fLlKUXlwx5ZKFT
	EJ7BPWAF6tmW4qaVGSvwZ78zSyS1VXj8r5zZTuhTaTj3T6pMVJGFGV3kk0rQWJMOW/Noz2aNbwF
	oiNhrTAlBStdeL25bKVAaYAlOYFHq8BKlojTvKkieBddQNr62KUP6AgvlbSRWkVhAaFUIObMm7L
	AXjg2fI8/G0UdYNKkbeqHf+7SpW/LpQF1LMbE1423EaQrfdm789ExKJs6Lx6YmxmVlIxLZMJYay
	miRVcvHAaw+PxgNx8ye142YnVSnu8Wuq6xOeCblDULU2Xy/+moR7FHvJxzCF/8a/Ips86gSsQjk
	0PnyD5qZv9e31LJ3cEG6yGo+0XX4aiUGvq2skGtSZiz+kzNmUB64kr6rFYeg3714r7g==
X-Received: by 2002:a05:7022:7f01:b0:1b5:1a6c:af64 with SMTP id
 a92af1059eb24-1b5568c0fa1mr41351636c88.17.1796290596641; Thu, 03 Dec 2026
 01:36:36 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261125033635.3990-1-evers_chen@163.com>
In-Reply-To: <20261125033635.3990-1-evers_chen@163.com>
From: Alexander Potapenko <glider@google.com>
Date: Thu, 3 Dec 2026 10:36:00 +0100
X-Gm-Features: Aa3M54qovHatZoQka41gOKKaSUoYDnBbaCphxBe56tkNDAgYxB5ymkHTtGnmy_k
Message-ID: <CAG_fn=VW8a9dwSp=TS=pZo+4r5OeYGPimrV80V1C0TNF=nOt9g@mail.gmail.com>
Subject: Re: [PATCH] kcov: Defer PC canonicalization until tracing is enabled
To: Xionggui Chen <evers_chen@163.com>
Cc: Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, kasan-dev@googlegroups.com, 
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
	Xionggui Chen <chenxionggui@lanxincomputing.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_013639_806083_B9CBBC4F 
X-CRM114-Status: GOOD (  14.59  )
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCBOb3YgMjUsIDIwMjYgYXQgNDozNuKAr0FNIFhpb25nZ3VpIENoZW4gPGV2ZXJzX2No
ZW5AMTYzLmNvbT4gd3JvdGU6Cj4KPiBGcm9tOiBYaW9uZ2d1aSBDaGVuIDxjaGVueGlvbmdndWlA
bGFueGluY29tcHV0aW5nLmNvbT4KPgo+IFdoZW4gQ09ORklHX0tDT1ZfSU5TVFJVTUVOVF9BTEwg
YW5kIENPTkZJR19SQU5ET01JWkVfQkFTRSBhcmUKPiBlbmFibGVkLCBfX3Nhbml0aXplcl9jb3Zf
dHJhY2VfcGMoKSBtYXkgYmUgY2FsbGVkIGR1cmluZyBlYXJseQo+IGJvb3QgYmVmb3JlIHRoZSBr
ZXJuZWwncyB2aXJ0dWFsIG1lbW9yeSBtYXBwaW5ncyBhcmUgZnVsbHkKPiBpbml0aWFsaXplZC4K
Pgo+IEN1cnJlbnRseSwgY2Fub25pY2FsaXplX2lwKCkgaXMgY2FsbGVkIGJlZm9yZSBjaGVja2lu
ZyB3aGV0aGVyCj4gS0NPViB0cmFjaW5nIGlzIGVuYWJsZWQuIE9uIFJJU0MtViwgY2Fub25pY2Fs
aXplX2lwKCkgY2FsbHMKPiBrYXNscl9vZmZzZXQoKSwgd2hpY2ggYWNjZXNzZXMga2VybmVsIG1h
cHBpbmcgaW5mb3JtYXRpb24gdGhhdAo+IG1heSBub3QgeWV0IGJlIGFjY2Vzc2libGUuCj4KPiBU
aGlzIGNhdXNlcyBhbiBlYXJseSBib290IGxvYWQgYWNjZXNzIGZhdWx0IGV2ZW4gd2hlbiBLQ09W
Cj4gdHJhY2luZyBpcyBkaXNhYmxlZC4KPgo+IE1vdmUgY2Fub25pY2FsaXplX2lwKCkgYWZ0ZXIg
Y2hlY2tfa2Nvdl9tb2RlKCkgdG8gYXZvaWQgYWNjZXNzaW5nCj4gdGhlIEtBU0xSIG9mZnNldCB3
aGVuIEtDT1YgdHJhY2luZyBpcyBkaXNhYmxlZC4KPgo+IFRoZSBjb21wYXJpc29uIHRyYWNpbmcg
cGF0aCBhbHJlYWR5IHBlcmZvcm1zIHRoaXMgY2hlY2sgYmVmb3JlCj4gY2Fub25pY2FsaXppbmcg
dGhlIGluc3RydWN0aW9uIHBvaW50ZXIuCj4KPiBUaGUgaXNzdWUgd2FzIHJlcHJvZHVjZWQgb24g
UklTQy1WIHdpdGggTGludXggNy40LXJjMSB1c2luZwo+IENPTkZJR19LQ09WX0lOU1RSVU1FTlRf
QUxMPXkgYW5kIENPTkZJR19SQU5ET01JWkVfQkFTRT15Lgo+Cj4gVGhlIGZpeCB3YXMgdmVyaWZp
ZWQgb24gUUVNVSBhbmQgUklTQy1WIGhhcmR3YXJlLiBLQ09WIFBDCj4gdHJhY2luZyBjb2xsZWN0
ZWQgMTI0IGVudHJpZXMsIGFuZCBjb21wYXJpc29uIHRyYWNpbmcgY29sbGVjdGVkCj4gNjMgZW50
cmllcyBvbiB0aGUgUklTQy1WIGhhcmR3YXJlLgo+Cj4gRml4ZXM6IGRlZDk3ZDJjMmIyYyAoImtj
b3Y6IHN1cHBvcnQgY29tcGFyaXNvbiBvcGVyYW5kcyBjb2xsZWN0aW9uIikKPiBTaWduZWQtb2Zm
LWJ5OiBYaW9uZ2d1aSBDaGVuIDxjaGVueGlvbmdndWlAbGFueGluY29tcHV0aW5nLmNvbT4KUmV2
aWV3ZWQtYnk6IEFsZXhhbmRlciBQb3RhcGVua28gPGdsaWRlckBnb29nbGUuY29tPgoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFp
bGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmlu
ZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
