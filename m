Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF179606A684
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 18:06:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MD63nStq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MZI9rLiX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=app4TjBCmR5XEBPmDQ+yyi59UUAd9biriH2APvaMBvs=; b=MD63nStqm7dVL/X+Z479/WPBIo
	JsbF05v1wwB2GRdWplsxJ3BC8IrhIMxudChvMkqs7ksNa1TNZ4FRQTlUyy1T72PwbVqF7ZW/nGSSl
	9FzTFfgKddjt1ZVljsyATObaWkq1xhX4Y7vOEFhvB4TFaozUxI87pNYflrRx185CjMF/jVo5dhoKY
	MnKvgisJnryZM1cFXcPcSC1vJ25ZfJyZ1YzCZvIw88E5Z9qMgHkMEmjF3kEu6MMQsNUpZnTijtyEW
	+172DC7vgCwITRoCf7D81QQgfpHI/Ian5/VZ7KRrCJKSWiayeSA75SWNiwJa5TKcI+D677UII27FT
	JmcWgMyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeFrd-000000001rv-1T49;
	Thu, 17 Dec 2026 18:06:01 +0000
Received: from mail-qt1-x830.google.com ([2607:f8b0:4864:20::830])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeFra-000000001qs-1Dq0
	for linux-riscv@lists.infradead.org;
	Thu, 17 Dec 2026 18:05:59 +0000
Received: by mail-qt1-x830.google.com with SMTP id d75a77b69052e-54492d8a988so61511cf.0
        for <linux-riscv@lists.infradead.org>; Thu, 17 Dec 2026 10:05:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797530757; cv=none;
        d=google.com; s=arc-20260327;
        b=Pey3x1Yfsyb5TSE72zI/qFGqojY5l7Qi/2CgjTIcZ26fYJwQJiZI6T7AHYjhr5/Gj6
         gJ4i5IqcM4vwdJDRpG+fneS/Xw5l2acIs6UmKugC3gKqEMnwMLftK7WiIs8AeX1p/UFL
         GuA1FkL6/Im/0NcHHouyV8ODDObGqV1xaoqZoWUphMS2yNssb50WM3Q6qGhCW3jq/xJY
         qbdWXFfAXkphqegRfW3r7fmMPD4o9iqTpdQzrc1pr+xx83mfdkVxU4SDm70pk/BxsqBy
         4sBR1bjFWKfVkwSIBCC6zgHywgV0/OJSbQv3wsrUozlEVTl67P+QKhJtHarWqGjYw5cG
         JKxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=c7zm67f3jUz24/roys+4WpcD9JHD1m2XEz8oLRMbaTk=;
        fh=c/k2RnMirQKQk/aw6XXdjVrS1iE5RcKoHaq8USVOrEg=;
        b=R3HpzPsnILZ3bVrJMW1CzG3ZsoeabCmxzogS/S0TKzpyrWTFaaEqzPcTDvNv5AbAtZ
         rgJG76Mj5ndMcZ6DmUPkyDXahkJHlqmLqVDipN4F8cjLXy5fM1iHmUesu3E7rszespjn
         PsREVAU3VphnzlpOGof9slyxB3VsGdgylt8G8E/pJzUFRIFoyglHjWWq3hsVTIwQbkAT
         rAioM2IS30IuSR0Sx1Cz/Jndx7B36lLvsMY1Ir+oUApihg3rqSMDuLJr4jpgxjkVW6B4
         6L+fg9x82frNrLX3tI23H7itZ+/twpLnPdeeg1k3FKXr+GEU42OO28Y57PUuXAl8GzBL
         DPfQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797530757; x=1798135557; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c7zm67f3jUz24/roys+4WpcD9JHD1m2XEz8oLRMbaTk=;
        b=MZI9rLiXOoqHCUcZ3exHBLwFyHwTA1M7IJrJdqqtxOrRnd0AzU+6wm+eDgsBOXzKUO
         pCQfJjeUM+iClVZLLk3yhywxs1LkBbp09vU3LgpbEXDeXJIYfYD4OrfxpJggQ9qB5t06
         UHdYWvRsQqVeFpCbVETZqyBQra8TMR8an/CU04UXdTLkNyjh8uvdvAXUYlir+w5IQJf3
         9LgnRYk5xZYXfJ0baaD98cwGXCxsXbFDzr2csdaYTDeEGaOEQ7X/Af16Gj/Oe1v99QZc
         LUmrcKW7bGOCauUhOIwL2EOp89p0ak7jAFnrANQuhWa8XtsU99z5XerbVSTmMuReC9SH
         ib8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530757; x=1798135557;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c7zm67f3jUz24/roys+4WpcD9JHD1m2XEz8oLRMbaTk=;
        b=tsskwe2arTQOwAng67FKPexVxELj4QIs6LDnqb3bQ2vbj8kPbI9Chl0QXxIQoFFUK6
         3dMP9AfvF3kTwNv4U8vab7R1aGyRw8Ar+eI+bsS8UEJC9p8vJcWy8Z3sf1LaITgwysGY
         /ABc4+g1WNF+geI4JF0/mbYeEoS1BP0ygIXU5Y5yRzk6IqtTafs+g7Em3ZNdwCe6o5pS
         tCJ/DpCyBUowjL9ocB2sUtuu/rbEbMsu3n7tjk3J0IjE/esI9GzgKS5DF+KGNvHi29rg
         HqvUBU8IT0mNdlAA481pvAgn03sf48LjovX//PrtN0YqFcxyiV2M5wu6I5Nsk4C9fDJ1
         /d1w==
X-Forwarded-Encrypted: i=1; AL+hErE00nobOS1cwkZHDxGvQFueAzZZI84eph5Pj6buKQ7caif5qVgy59nUHJjCdwezD8TlFzirY6BOB+Mu0g==@lists.infradead.org
X-Gm-Message-State: AB4q+uF/Mx61qJY0vM7iytb0WvYLZLA3HR90DeieeTon+UNTMoLocSZU
	jCY6apaJh9D6auaWzHqUv85suLuX/eAZGABUuQqI2vyLElXGO1NsMkDDMC+d4JA3TQol+wSrDi7
	2YwZ1UGSpmAaSRKTnUJifQgtBU/YdRECn13t5/sAK
X-Gm-Gg: AZFdTZenKLWvp4WRZsuuyVcUiAzIOyipJJbZ2OMIap3jrX00Evd8lb0jvE+0BC+Lnjk
	gMnYzCiiNI1cFTUIvDTnba/Ncq/mTOJKFitSSFO5H9Z7GutaIf6LiakN0PqJrSoNHm5YsimU74c
	GkvqqakhvqsIgT5kMf6R+MBif8mVR428SXwUW3DG2GxrDt0sbK4tVMjezDhk67xTFGJtAJgneFX
	SDZKH/MILDc0trRYE9x8cAYZDFGn5C1HApq08e7jHXvDBZwFae5Lq0qs6/X+GqaXLx/0oIN/EN/
	JkTxOR8+VKZIBACpye5PWfPV5kiQadKXDMt9npIOpP9Yu/xFeSA+R0P+2algk4KkkfLGMhW6VNm
	BxZ2zQ6tHBooZhKniXSiNFdqp3NzdXc0Rile5L6sZ8a4KwHJzNTxHmvQupAeqVH7xd7uR7JEd6N
	PTSfQOpuGqyy5S
X-Received: by 2002:a05:622b:3cb:10b0:531:282:6560 with SMTP id
 d75a77b69052e-5605aa5c4f6mr1627751cf.15.1797530756333; Thu, 17 Dec 2026
 10:05:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217054630.1711222-1-irogers@google.com> <20261217055133.GEayN4ZdkTCAC1MWe_@fat_crate.local>
 <CAP-5=fUxp5agPgMuumbrLWMpNMTJ=0ZTpnMgUjajGhr_rXQiBg@mail.gmail.com>
 <ayOpryzAxxqZVnWa@J2N7QTR9R3.cambridge.arm.com> <20261217085607.24ae69f8@gandalf.local.home>
 <20261217105937.13df4392@gandalf.local.home>
In-Reply-To: <20261217105937.13df4392@gandalf.local.home>
From: Ian Rogers <irogers@google.com>
Date: Thu, 17 Dec 2026 10:05:44 -0800
X-Gm-Features: Aa3M54oF9UaPOV2K_ILjc_RhiGFdV9-zZLFpET_u2QDRhJ883n39BTmCWUeo7Ew
Message-ID: <CAP-5=fUD1XVa8s2i5pBSm+n1cjV5cLormcvBYUnUxvazK6PxFw@mail.gmail.com>
Subject: Re: [RFC PATCH v6 00/15] unwind_user: Minimal DWARF CFI user-space unwinding
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Mark Rutland <mark.rutland@arm.com>, Borislav Petkov <bp@alien8.de>, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, jremus@linux.ibm.com, jpoimboe@kernel.org, 
	peterz@infradead.org, mingo@redhat.com, tglx@kernel.org, 
	dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, 
	catalin.marinas@arm.com, will@kernel.org, 
	linux-arm-kernel@lists.infradead.org, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, linux-riscv@lists.infradead.org, 
	hca@linux.ibm.com, gor@linux.ibm.com, agordeev@linux.ibm.com, 
	borntraeger@linux.ibm.com, svens@linux.ibm.com, linux-s390@vger.kernel.org, 
	luis.augenstein@tngtech.com, maximilian.huber@tngtech.com, 
	gregkh@linuxfoundation.org, arnd@arndb.de, linux-arch@vger.kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, acme@kernel.org, 
	namhyung@kernel.org, linux-perf-users@vger.kernel.org, wnliu@google.com, 
	dylanbhatch@google.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_100558_375897_FDD869CE 
X-CRM114-Status: GOOD (  15.67  )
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBEZWMgMTcsIDIwMjYgYXQgNzo1OeKAr0FNIFN0ZXZlbiBSb3N0ZWR0IDxyb3N0ZWR0
QGdvb2RtaXMub3JnPiB3cm90ZToKPgo+IE9uIFRodSwgMTcgRGVjIDIwMjYgMDg6NTY6MDcgLTA1
MDAKPiBTdGV2ZW4gUm9zdGVkdCA8cm9zdGVkdEBnb29kbWlzLm9yZz4gd3JvdGU6Cj4KPiA+IElh
biwKPiA+Cj4gPiBJZiB5b3UgZG8gaGF2ZSBjaGFuZ2VzIGJlZm9yZSBDaHJpc3RtYXMsIEknZCBs
aWtlIHlvdSB0byBzZW5kIGFub3RoZXIKPiA+IHJldmlzaW9uLiBCdXQgcGVyaGFwcyB0cmltIHRo
ZSBDYyBsaXN0Lgo+Cj4gSWYgeW91IHdhbnQsIGp1c3Qgc2VuZCB0aGVtIHRvIExLTUwgYW5kIGxp
bnV4LXRyYWNlLWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmcKPiBhbmQgbGVhdmUgb2ZmIGV2ZXJ5b25l
IGVsc2UgdG8gbm90IGJvdGhlciB0aGVtLiBUaGF0IHdheSB0aGV5IHdpbGwgc3RpbGwgZ2V0Cj4g
cmV2aWV3ZWQgYnkgc2FzaGlrbyBhbmQgSSdsbCBoYXZlIGVhc3kgYWNjZXNzIHRvIHRoZW0gdmlh
IHBhdGNod29yay4KPgo+IEknbSBzdXJwcmlzZWQgdGhhdCB0aGUgeDg2IG1haWxpbmcgbGlzdCBk
b2Vzbid0IGhhdmUgYSBwYXRjaHdvcmsgY29tcG9uZW50Lgo+IFdlbGwsIEknbSBub3QgcmVhbGx5
IHN1cnByaXNlZCwgYXMgSSBrbm93IHRoZSB4ODYgbWFpbnRhaW5lcnMgaGF0ZSB3ZWIKPiBpbnRl
cmZhY2VzIDstKQo+Cj4gQnV0IHdoYXQgaXMgcmVhbGx5IG5pY2UgYWJvdXQgcGF0Y2h3b3JrLCBp
cyB0aGF0IGl0IG9ubHkgZGlzcGxheXMgdGhlIGxhc3QKPiB2ZXJzaW9uLCBzbyBpZiBzb21lb25l
IGRvZXMgc2VuZCAxMCB2ZXJzaW9ucyBpbiBvbmUgZGF5LCBvbmx5IHRoZSBsYXN0IG9uZQo+IGlz
IGRpc3BsYXllZC4gSGVuY2UsIEknbSBtb3JlIGltbXVuZSB0byB0aGUgbXVsdGktc2VuZHMgdGhh
biBvdGhlcnMgYXJlLiA6LSkKCkFjay4gSSB3aWxsIGRyb3AgZXZlcnl0aGluZyBvdGhlciB0aGFu
IGxpbnV4LXRyYWNlLWtlcm5lbEAgYW5kCmxpbnV4LXBlcmYtdXNlcnNALiBPZnRlbiB0aW1lcyBp
dCBpcyBoYXJkIHRvIGtub3cgd2hpY2ggZXhhY3QgbGlzdApzb21lb25lIGlzIHN1YnNjcmliZWQg
dG8gd2hlbiB0aGV5IGNvbXBsYWluIGFib3V0IHZvbHVtZS4gSSdtIG5vdAp0cnlpbmcgdG8gZmxv
b2QgYW55b25lJ3MgaW5ib3ggYW5kIGNhcmUgbW9yZSBhYm91dCB0aGUgY29udGVudCBvZiB0aGUK
cGF0Y2hlcyB0aGFuIHRoZWlyIGRlbGl2ZXJ5IG1lY2hhbmlzbS4KClRoYW5rcywKSWFuCgo+IC0t
IFN0ZXZlCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwps
aW51eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpo
dHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
