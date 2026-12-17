Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1408606A31D
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 01:24:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=duw2SAjq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sgWd/xBJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nXmvRrzPNaYZepQ5vJnVgEO01Q5Ol2dpw1kdYYhHDfk=; b=duw2SAjqVrNj6iVurnrj97P+Or
	sn6YyeDbza1HzSPV/Mr2dasm8plaOPDYYQvgxrFZdWS+HFRCDDMc32d8ojgtDvtDDCogFo0Znf7tG
	RU5ScjrFCumESTnChS9AzEhSbw06sfC9sOPR4wgVAlgngNrG6pW8AbIZzhYlxVdUshY0GbJvpVlRL
	r0KmN20C2bIEHaAfitrPyKSI+xy3CKm8XjDblYYXv7mxPOQgc9U3luRaPnacZ5Cwg9PSyKd3yqqsc
	nWCKCxdveLNNFR5bI/l3/y3PK100Apn8mN8WRLVXdf30WELT5RKw5SQKQQ2vy4ZSOm9Q0J4Cb/Qi/
	95MyPJqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe0Dr-0000000FUAb-3gf4;
	Thu, 17 Dec 2026 01:23:55 +0000
Received: from mail-oa1-x2d.google.com ([2001:4860:4864:20::2d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe0Do-0000000FU8v-0r6M
	for linux-riscv@lists.infradead.org;
	Thu, 17 Dec 2026 01:23:53 +0000
Received: by mail-oa1-x2d.google.com with SMTP id 586e51a60fabf-50b4d20c635so152472fac.2
        for <linux-riscv@lists.infradead.org>; Wed, 16 Dec 2026 17:23:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797470630; cv=none;
        d=google.com; s=arc-20260327;
        b=lp1WeCnLfPNueLbIlvH5eRwT1fKtDnbBCQfThGZLW6cjFcAEE1dq39832Rkqd17G2v
         meLeB7hj0qNlE/vE5sBpVHBZRuD57/Jslrm972hFtuXqyCXqa8xtrgSBs7Mxzh8vc4ie
         53oy+ExP6U4IBpTuOraxQh6p9DQDpDJAiQgcbJdxMGTlFbf8xLah1vDm5NC5Kn9/cbOp
         CHOV6H2WsndRstT7S5Gtc41E9K0xcwF8kLY8UlYf3kU7z70RjpbaWn23hiHut0N0NoYi
         gvUZRnMfDimUM2GkUEnMnhMuIN1JDh1q0grgKCoixcuGM8bD4dl8/j0Qkl0GXFZ8+LVp
         XIpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=C28Nkk4y3GQCSPf4VzDdmPU7X2hYcfZiTmaymgRT9ZY=;
        fh=pk2llHsaQldSf/ODcavt7WpOv+ALlPtnPC1O0+aL/5I=;
        b=o/R8uEESru6aXuAhrCgOs/sKOQS9HWsr5PB29/fwG51Vu0Hpp6JraPbUr2ZpXQ5gps
         k9KXzv0d3/HiMacxmb+ZefpqcxDnhITYjkC+7F/7b+Zpus0weJ2/nivP40AJO13iDsry
         70ouv2SuKgVsjHBUJm5xsFrI4MnAIsqr9S/nnH3FTRKiox7OaFaekugc7PNOeGJYI/fV
         OR4M4RqEpBWmDV5+A/8lbBKvpLUFkAj+g8zRGY4hMdPQARCEvRT2VTLgl5ROD2thbPpg
         wmLnzGtRaCr7FNmE0h1R6yGyinCsZY2v7OjyIdXu9MTqdaKyY5XEwO3/itH9hEpNKROE
         3R1A==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797470630; x=1798075430; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C28Nkk4y3GQCSPf4VzDdmPU7X2hYcfZiTmaymgRT9ZY=;
        b=sgWd/xBJxFn/yIUn0XIXuiZAEg4o38kLIyolyvRQgjI4WIwaPxW+UGaMPOSq4a0Puj
         GpIs9n9FLD/u/di9+OmcmhLufYIshmALrkg39TMPQZvuBqLdQ1JdrWCuUT06laCsdbgJ
         Ehw+hvlEAMZXNfzDGKi57/coDMakLChLb5MOUBmDjDIU2qfVH1GLbQgky5I0KkR/2mbu
         pPD/Xw1MO9PMDayr4HX88ZJZw+OEbPmhvwKKHVPgEkshOgwW0UA7JcT9MIW0t13F9nOM
         mudAWJo4kyCQCF32D2pw9FtjI1Elhb8IsCLoYNqbmaeh4CIjHP5PxtdUpgqGQI3H4fZE
         Zu5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797470630; x=1798075430;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C28Nkk4y3GQCSPf4VzDdmPU7X2hYcfZiTmaymgRT9ZY=;
        b=AnCtep3r6ZKGWluDInFjdfw7wokBdcc9Cx5wpHyiQ5odk1y2b5jcdzJtsmAmfflxPo
         4DlYiii3+JzCitRmAf7bsf6xhVN/dEwkyUpSdfahksYcxZVUBiYPTG4QGYezB9uCohw6
         nci89J9XjzKdRj/mVQXyML7PmgGebL8zwuRlwlc7nipeCW5PzXmvuqBjQtngE+pZWyBs
         TgiXp5FJwNKrUjF6AwcXPSAwWDrVV16jIZ6egF9Yb4ewTak36Gi/MQfnTzMKo5doyAJI
         2R1fjxvkuio/pLwrJTD/2/LeQ/QqbFGO88EwrbRi3h5BPY0ZTq/xeH0iirwr9IkA+B9o
         fJ2A==
X-Forwarded-Encrypted: i=1; AL+hErF85eW+y0WU/k0GMLeSpAhux+Z59gKc2AzK5kfM54gaW+Y8epAIUyRgm3ZYPkOih+UWm2mqVQbAQ5YOQw==@lists.infradead.org
X-Gm-Message-State: AB4q+uFH1z+FbC+bysXjynaY+dRjjX9PvdRm8KPl/mB2kx4D/VoM0S/y
	0RqURUUcWl2eZxlwZZfBCWyZBlTb7+6SlAT7pYdGPnBHHHd8t+yKWVWvnlykratrJhLZkxTvrEJ
	eJZa9VKb0QGReEvvKdqBAEt/bo/1ZHRw=
X-Gm-Gg: AZFdTZc8OXzz3Wcuysufrwp0wGfY1Ecl694cqcKy8IDGCBqMADroy+mwXV2N7AldJBX
	+jUNB8NzxeKdWdarTZ3DWn75tGxBG2axT5pyyh1bihA6ZVRDil9i1A79wQ5GuX6hny8k5Opkr/v
	MQmmvJ2mAv7/5u8RhyDap5L4UwePsvUCWr5mAAi3JrCu/jNSjyWBKGLwE2/s1KBUiXUSqzjX7qg
	+9+fRwp88TrpYDGn1PpECpAqwD+kvSNyMAGUMd0QgxWdB7/r9hQHYLsD1qH5VKdEpHeu3Synf0/
	azEPgfoTQVqcRBITrmrzA2vUXvrdhvBaynXwygAAVoXWHkMSR6P9V9VMzTJCa5PiXX8oH6zhXKR
	bzu1X+xiCvCuI1VCkUxvBpu2sv1OT1J/ZFMP7uHmRWys5OEMx23zr85UNeBlQjUrTNn4jCOjLLE
	j7C9iZlr/55Ts6Fy7oPQ==
X-Received: by 2002:a05:6870:812f:b0:50a:3032:cd70 with SMTP id
 586e51a60fabf-50c8de33828mr158335fac.17.1797470630548; Wed, 16 Dec 2026
 17:23:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204111504.3362889-1-anup.patel@oss.qualcomm.com>
 <CAAhSdy2je4-1+9dyv3CtUjURFXxJbNDmBZAA9j+PkztGDmZ+nw@mail.gmail.com>
 <CABb+yY3z4EcZn8vf5aDNtoOUH-8xmNgg4dhFktDdxdGB99+2UA@mail.gmail.com> <CAAhSdy0-KB=YigZtZE-sQpiOr5RDeVa7PeeF4W2E=MToxke2vw@mail.gmail.com>
In-Reply-To: <CAAhSdy0-KB=YigZtZE-sQpiOr5RDeVa7PeeF4W2E=MToxke2vw@mail.gmail.com>
From: Jassi Brar <jassisinghbrar@gmail.com>
Date: Wed, 16 Dec 2026 20:23:39 -0500
X-Gm-Features: Aa3M54pgeD2pxmL9u9vwLz-EKdbly8IzZY9KqBmMWIWPEMatMnFGKok1Bimmk3k
Message-ID: <CABb+yY0wQpQV19NKatYXRCCzyG24p3WvOTOoFJpXWx8jaAiE_g@mail.gmail.com>
Subject: Re: [PATCH v3 0/5] Parallel message send using SBI MPXY
To: Anup Patel <anup@brainfault.org>
Cc: Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>, 
	Rahul Pathak <rahul@summations.net>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Sunil V L <sunilvl@oss.qualcomm.com>, 
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>, Atish Patra <atish.patra@linux.dev>, 
	Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org, 
	Anup Patel <anup.patel@oss.qualcomm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_172352_253362_6500027E 
X-CRM114-Status: GOOD (  23.86  )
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCBEZWMgMTUsIDIwMjYgYXQgMTE6NDTigK9QTSBBbnVwIFBhdGVsIDxhbnVwQGJyYWlu
ZmF1bHQub3JnPiB3cm90ZToKPgo+IEhpIEphc3NpLAo+Cj4gT24gV2VkLCBEZWMgMTYsIDIwMjYg
YXQgMTo1N+KAr0FNIEphc3NpIEJyYXIgPGphc3Npc2luZ2hicmFyQGdtYWlsLmNvbT4gd3JvdGU6
Cj4gPgo+ID4gT24gVHVlLCBEZWMgMTUsIDIwMjYgYXQgODoxNuKAr0FNIEFudXAgUGF0ZWwgPGFu
dXBAYnJhaW5mYXVsdC5vcmc+IHdyb3RlOgo+ID4gPgo+ID4gPiBIaSBKYXNzaSwKPiA+ID4KPiA+
ID4gT24gRnJpLCBEZWMgNCwgMjAyNiBhdCA0OjQ14oCvUE0gQW51cCBQYXRlbCA8YW51cC5wYXRl
bEBvc3MucXVhbGNvbW0uY29tPiB3cm90ZToKPiA+ID4gPgo+ID4gPiA+IFRoaXMgc2VyaWVzIHBy
aW1hcmlseSBleHRlbmRzIG1haWxib3ggZnJhbWV3b3JrIGFuZCBTQkkgTVBYWSBtYWlsYm94Cj4g
PiA+ID4gZHJpdmVyIHRvIGFsbG93IHNlbmRpbmcgbWVzc2FnZXMgaW4tcGFyYWxsZWwgZnJvbSBt
dWx0aXBsZSBDUFVzLiBJdAo+ID4gPiA+IGFsc28gc2VydmVzIGFzIHBlcnBhcmF0b3J5IHNlcmll
cyBmb3IgdGhlIHVwY29taW5nIFJJU0MtViBBQ1BJIEVJTkoKPiA+ID4gPiBzdXBwb3J0IGFuZCBS
SVNDLVYgVEVFIHN1cHBvcnQuCj4gPiA+ID4KPiA+ID4gPiBUaGVzZSBwYXRjaGVzIGNhbiBhbHNv
IGJlIGZvdW5kIGluIHRoZSByaXNjdl9tcHh5X2ltcF92MyBicmFuY2ggYXQ6Cj4gPiA+ID4gaHR0
cHM6Ly9naXRodWIuY29tL2F2cGF0ZWwvbGludXguZ2l0Cj4gPiA+ID4KPiA+ID4gPiBDaGFuZ2Vz
IHNpbmNlIHYyOgo+ID4gPiA+ICAtIFJlYmFzZSBvbiBMaW51eC03LjQtcmM1Cj4gPiA+ID4gIC0g
QWRkZWQgdHhfbGVuIGNoZWNrcyBpbiBzYmlfbXB4eV9zZW5kX21lc3NhZ2Vfd2l0aF9yZXNwKCkg
YW5kCj4gPiA+ID4gICAgc2JpX21weHlfc2VuZF9tZXNzYWdlX3dpdGhvdXRfcmVzcCgpIGZvciBQ
QVRDSDEKPiA+ID4gPiAgLSBEcm9wcGVkIGxhc3QgcGFyYWdyYXBoIGluIERvY3VtZW50YXRpb24v
ZHJpdmVyLWFwaS9tYWlsYm94LnJzdAo+ID4gPiA+ICAgIGFkZGVkIGJ5IFBBVENINCBzaW5jZSBp
dCB3YXMgY2l0aW5nIGEgbm9uLWV4aXN0ZW50IHNvdXJjZSBmaWxlLgo+ID4gPiA+Cj4gPiA+ID4g
Q2hhbmdlcyBzaW5jZSB2MToKPiA+ID4gPiAgLSBSZWJhc2Ugb24gTGludXgtNy40LXJjMgo+ID4g
PiA+ICAtIFJlcGxhY2UgUEFUQ0gyIHRvIGZhY3Rvci1vdXQgcGVyLWhhcnQgTVBYWSBzaGFyZWQt
bWVtb3J5IGFjcXVpc2l0aW9uCj4gPiA+ID4gICAgd2l0aCBhIG5ldyBwYXRjaCB0byBVc2UgaXJx
c2F2ZSB0byBwcmV2ZW50IGludGVycnVwdCB3aGVuIGFjY2Vzc2luZwo+ID4gPiA+ICAgIE1QWFkg
c2hhcmVkIG1lbW9yeQo+ID4gPiA+ICAtIEFkb3B0IEphc3NpJ3MgaW1wbGVtZW50YXRpb24gb2Yg
bWJveF9zZW5kX21lc3NhZ2Vfc3luYygpIGZyb206Cj4gPiA+ID4gICAgaHR0cHM6Ly9naXQua2Vy
bmVsLm9yZy9wdWIvc2NtL2xpbnV4L2tlcm5lbC9naXQvamFzc2licmFyL21haWxib3guZ2l0L2xv
Zy8/aD1qc2IvcmZjLXN5bmNoLXhmZXIKPiA+ID4gPgo+ID4gPiA+IEFudXAgUGF0ZWwgKDIpOgo+
ID4gPiA+ICAgUklTQy1WOiBNb3ZlIGNvbW1vbiBNUFhZIGhlbHBlciByb3V0aW5lcyB0byBhcmNo
L3Jpc2N2Cj4gPiA+ID4gICBSSVNDLVY6IFByZXZlbnQgaW50ZXJydXB0IHdoZW4gYWNjZXNzaW5n
IE1QWFkgc2hhcmVkIG1lbW9yeQo+ID4gPiA+Cj4gPiA+ID4gSmFzc2kgQnJhciAoMyk6Cj4gPiA+
ID4gICBtYWlsYm94OiBhZGQgZGlyZWN0IHN5bmNocm9ub3VzIHRyYW5zbWl0IEFQSQo+ID4gPiA+
ICAgbWFpbGJveDogZG9jdW1lbnQgZGlyZWN0IHN5bmNocm9ub3VzIHRyYW5zbWl0Cj4gPiA+ID4g
ICBtYWlsYm94OiBjb252ZXJ0IFJJU0MtViBTQkkgTVBYWSB0byBkaXJlY3QgdHJhbnNtaXQKPiA+
ID4gPgo+ID4gPiA+ICBEb2N1bWVudGF0aW9uL2RyaXZlci1hcGkvbWFpbGJveC5yc3QgICAgICAg
ICAgfCAzNDYgKysrKysrKysrKysrKystCj4gPiA+ID4gIGFyY2gvcmlzY3YvaW5jbHVkZS9hc20v
c2JpLmggICAgICAgICAgICAgICAgICB8ICA4NiArKystCj4gPiA+ID4gIGFyY2gvcmlzY3Yva2Vy
bmVsL01ha2VmaWxlICAgICAgICAgICAgICAgICAgICB8ICAgMiArLQo+ID4gPiA+ICBhcmNoL3Jp
c2N2L2tlcm5lbC9zYmlfbXB4eS5jICAgICAgICAgICAgICAgICAgfCAzNDQgKysrKysrKysrKysr
KysrCj4gPiA+ID4gIGRyaXZlcnMvY2xrL2Nsay1ycG1pLmMgICAgICAgICAgICAgICAgICAgICAg
ICB8ICAgMyAtCj4gPiA+ID4gIGRyaXZlcnMvaXJxY2hpcC9pcnEtcmlzY3YtcnBtaS1zeXNtc2ku
YyAgICAgICB8ICAgMyAtCj4gPiA+ID4gIGRyaXZlcnMvbWFpbGJveC9tYWlsYm94LmMgICAgICAg
ICAgICAgICAgICAgICB8IDE0NCArKysrKy0KPiA+ID4gPiAgZHJpdmVycy9tYWlsYm94L3Jpc2N2
LXNiaS1tcHh5LW1ib3guYyAgICAgICAgIHwgNDE1ICsrKy0tLS0tLS0tLS0tLS0tLQo+ID4gPiA+
ICAuLi4vcG1kb21haW4vcmlzY3YvcmlzY3YtcnBtaS1kZXZpY2UtcG93ZXIuYyAgfCAgIDMgLQo+
ID4gPiA+ICBpbmNsdWRlL2xpbnV4L21haWxib3gvcmlzY3YtcnBtaS1tZXNzYWdlLmggICAgfCAg
MTcgKy0KPiA+ID4gPiAgaW5jbHVkZS9saW51eC9tYWlsYm94X2NsaWVudC5oICAgICAgICAgICAg
ICAgIHwgICA5ICstCj4gPiA+ID4gIGluY2x1ZGUvbGludXgvbWFpbGJveF9jb250cm9sbGVyLmgg
ICAgICAgICAgICB8ICAzOCArKwo+ID4gPiA+ICAxMiBmaWxlcyBjaGFuZ2VkLCAxMDA2IGluc2Vy
dGlvbnMoKyksIDQwNCBkZWxldGlvbnMoLSkKPiA+ID4gPiAgY3JlYXRlIG1vZGUgMTAwNjQ0IGFy
Y2gvcmlzY3Yva2VybmVsL3NiaV9tcHh5LmMKPiA+ID4gPgo+ID4gPgo+ID4gPiBDYW4gdGhpcyBz
ZXJpZXMgYmUgY29uc2lkZXJlZCBmb3IgTGludXgtNy41ID8KPiA+ID4KPiA+IEkgd2lsbCBwaWNr
IHAzIGFuZCBwNCwgd2hpbGUgdGhlIHA1IGdvZXMgdmlhIHJpc2Mtdi4gIG9rPwo+ID4KPgo+IEkg
dGhpbmsgeW91IGNhbiBwaWNrIHAzLCBwNCwgYW5kIHA1IHNpbmNlIGFsbCB0aHJlZSBhcmUgaW4K
PiBtYWlsYm94IGNvbnRyb2xsZXIgYW5kIG1haWxib3ggY2xpZW50IHNwYWNlLiBUaGUgcDEgYW5k
IHAyCj4gaGF2ZSBhIGdvb2QgYW1vdW50IG9mIGNoYW5nZXMgaW4gYXJjaC9yaXNjdiBzcGFjZSBz
byBJIHdpbGwKPiBzeW5jLXVwIHdpdGggUGF1bC4KPgo+IFNlcGFyYXRlbHksIEkgZGlkIHRlc3Qg
cDMsIHA0IGFuZCBwNSBpbmRlcGVuZGVudGx5ICh3aXRob3V0Cj4gcDEgYW5kIHAyIGFwcGxpZWQp
IHdoaWNoIHdvcmtlZCBmaW5lIGZvciBtZS4KPgpBcHBsaWVkIHAzLDQsNSB0byBtYWlsYm94OmZv
ci1uZXh0CgpUaGFua3MKSmFzc2kKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5p
bmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8v
bGludXgtcmlzY3YK
