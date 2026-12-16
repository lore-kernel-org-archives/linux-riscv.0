Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7987606A31D
	for <linux-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 03:25:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LRSIiN8E;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Ra/mtWS+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=WkhuaJpC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=66Ni+C61AZSuY31wu9SA7ACdEQes4iKIJRvg2L66dYk=; b=LRSIiN8E3ecZJnr0escqlUOCNh
	r+ifg0ZV05868Pkih+QMOzy9JXMJdscWzSyTz41P1tlTN9O+1+t98vr+8QaCuT7Cr4pV6lIiCP+LQ
	Vw9tMHnnQQVE0wZzyv2R8l74dDuZUKcToPKlcm2/ps7+Hvuzxy06QavCillKRmKjBI2VrK6llPdup
	QNGhwzxivAAiJ/D+78x/ED6heMY8WNM1DB/uEkJEH4qHIi3D9FXgm3KjjKZ3Z+IjW5lb5WTCOkwRH
	4PFd7lG/tm48ijRs8r6c1n+gQldgQbHph9SMqqGDE7iGPdmgoFLXQALq5f7ZuizK/3msjZL1PBdR4
	O0Erbbfw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfdZ-0000000CEkk-0eSX;
	Wed, 16 Dec 2026 03:25:05 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfdX-0000000CEiJ-2Nn1
	for linux-riscv@bombadil.infradead.org;
	Wed, 16 Dec 2026 03:25:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=WLs0LQjCII59FeFSTp99lUmKlThitRYN3TbPbG0KtCk=; b=Ra/mtWS+9Usa01xrHKBk5GNiR0
	8hkk+SBbSN+F+zYJC/stXWdd/6Bv8T476J/fd0pHSv3qi50/kBEkUInbfN9TtCGtmeTtuX/ZGCoDr
	VO/DtdQOpI4fdgRRL44MW7RDgRvS2Um1onToh1PDAIoR2V3O11q+qBFcV5Hi0HX1oeETPRsI5Uq7X
	CAbIPaAeXzgTJfadDNSj8XxEzlBJtyNhMKUbW+CbmSeWP+earPNX4aoL/Q2OsCzp1Ud20Td+qyuv9
	luqP7b80OJSoqGyHAH3yhHjNIy0akEmyhFvzflQ/ybtpqNZZwgai7Kq0/+KtPtNDhF40rpXy7+gCD
	FCPnh9yg==;
Received: from mail-ua1-x934.google.com ([2607:f8b0:4864:20::934])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfdR-000000067v6-0ss1
	for linux-riscv@lists.infradead.org;
	Wed, 16 Dec 2026 03:25:01 +0000
Received: by mail-ua1-x934.google.com with SMTP id a1e0cc1a2514c-9a183bb5d2aso5229241.0
        for <linux-riscv@lists.infradead.org>; Tue, 15 Dec 2026 19:24:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797391490; cv=none;
        d=google.com; s=arc-20260327;
        b=V1Pcp9jQCvKiOjbksuDaD4bfWnHVbMAUB29kyc3lj55zrg554MeEY5AYh8e9T8vL/y
         HktXBRueYDBrBS2+nAKDD2sMPgMJzeKkQwhbKGiFNJocn3C36e6PD13fiaQ0vvEQoK2y
         KZPCfoCictgZDvHbCtNI7yGaDTraaedKl4EbyF9TVQ69SVxZEMUkS1zEg2s+bUEJQPIX
         mFeFfhrPMggp7BjVVqvKdu9JNsTci8nNQoDcvJySgYs3u/Nh8l9r7yUYf7Wd7DNnI/N8
         QJskw8U3O5mKg4mcNr3BzXFdvO9JwBv5X+8qf8YWk+6RSwr8glLtGdSn/6SzvWV3omM8
         /25A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WLs0LQjCII59FeFSTp99lUmKlThitRYN3TbPbG0KtCk=;
        fh=litXMXrAnZ96s36HnuVnEVXNdokh1C3ENXMvPTNHmYU=;
        b=Lchoa18rlH6sYWJrBi1ULJ+HFSwfu4C4CDz8g2POJQPbSvfmKWdeohiDcAgTA6HjAz
         L2PaS38T++uDZ8pSC9HaoWsFn9DDOoH2A+NV7aiKxd1dFzlIR7FmwgJF0oMb5/FCoWNo
         rQpfX3v8MGYjWmNzj06HBWq8tfoUwPYj/1L5w1jnOv9FYzXhIen/KUbz3538gtC/pmrJ
         +eTWfuUqUdTK4SecB+uz3iK7lcB7eUJyORKNDeEC/UmDd1I1hDW+NUI61BkaYyd6QS/s
         Xyeu+A7Nnwy+z467ZUltxoX5pQWFjd65vo/0qdIYVIwwnjN0PLPz+gxcR8lWWFl1FjVN
         oRqQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1797391490; x=1797996290; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WLs0LQjCII59FeFSTp99lUmKlThitRYN3TbPbG0KtCk=;
        b=WkhuaJpCDCR0tRq6/XbhnikylN5YKHXgWpn/pTh7yFHRpN2+z/uU3lGKu6bhUos2eI
         fVX8wEjQwp3XrV5Fc1h1yjRtcfC20L1OG/91R3y1UxT9J3rPBPtOTPZPtUGJ8NjNV2fS
         9v6MDGfGpmcaDcXmQEO00eeI5BJ07dUm+MY/uwLDMJYZdrX2dkMyWE5Ax01ZyNKRfLXU
         MXcyz0SGyMb5XHMLH3UXG2dJEcJ87pdngCHOJQ1sD+05fM2VAcfYjM21WOLA/8dxy3Er
         KPtZ2do6A3QGT0w4mLXe84F1Rg77lO/GTDT9ZIl4pWbSq7NufzuQIq/v+ITkMP39XTG0
         7r+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391490; x=1797996290;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WLs0LQjCII59FeFSTp99lUmKlThitRYN3TbPbG0KtCk=;
        b=qY35g9a6v9wIVfjwwJqiD1DRYH24iEjsePWqh8BZwZNDyPQ+Cr+iTIVX9csJ9Z5/d7
         0m8EIG+2wNorLpmg2eLHpgXGfszY6MXj2tlfxrJSeJRjeZrv9qa5yhzK3q++wYCEOPiU
         QLcur7ZxyL39nCFCmWP5C36gH63kzXk6XNMznOEhXeK7JSyQIojp8sthdcYCruPwKpI1
         udLqjLvd00fJ4A0dQ+5DN2kTK+cVAfUEUbkn4/yawPLIigOJWFqwKEuFrQw9Y+7VWAQs
         GL2WlY7nBOKa+8Zh5dNUaft90hziP5ti7rs+Kji9iegZPU0KudNmbWNY9jVjKfVnU76c
         oyYw==
X-Forwarded-Encrypted: i=1; AL+hErEAh0TI648VqLTdLp+ZpeF3zzuhASVugUd8fdEPwUdHo3hfFPK4o5CURSs4HwIirO8Z8AjR48rB25M8Jg==@lists.infradead.org
X-Gm-Message-State: AB4q+uGpXYGAKYpzglJQVVtwZJXNblGALFF4kdactIz7hV2zS3LChqog
	gTAugZvJxEm1+wHw8OvHVz3wqboWvP+mTtHrwV5hAvFqALVWMEVAlLYBsp0xnHnEa9RUW5ANXos
	1nEN7bBCvg7Pnc73pnnEXqRjI8g616gOj2g2axU88VA==
X-Gm-Gg: AZFdTZcJRpyxNHq71ZcP5SDH5p396qSfqReE/UEvXGnzkpkheHFbK5dJnCZKZqhJ3aj
	wEt2kzc4JjTzESwY/IY+HW+oFP+bB5XZmV8AmlSHjk+Yc56Mp9vIxtQcfdqH5L+TPLuQ4ZadPjJ
	NhXi/cYLSwaWRYcAi+m6YmwHKr6D4M8/i9FNjfsXplyO5HtKcBYhldn5bMjR38LSaRJs18BWpD4
	GlHp65frZ0qfc/4fyl7XqE9Yf6qW4yahVeN7oSb+cQ3ZoBaysdBexeJUptzFVGwCijWirtGQCzo
	Rmwc/7oSrauvOfFCFBwX6UPlVRNteK8cu3gtgbeUpzLX0wOpuoaf9PBBcgq3UcWpvu1WjtIhO1c
	zCAHqlGc5KLazfRJk6ylzMUWDyLXdAKIIq5PrAZWXzOqmYZYFXlIEAan4a3mA
X-Received: by 2002:a05:6102:4248:b0:7d2:d194:3dd7 with SMTP id
 ada2fe7eead31-7dbd03a6f85mr722409137.36.1797391490123; Tue, 15 Dec 2026
 19:24:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261116-riscv-vector-misaligned-v1-0-6c4d0ca905b7@sifive.com> <20261117131227.3919c5bd@pumpkin>
In-Reply-To: <20261117131227.3919c5bd@pumpkin>
From: Nylon Chen <nylon.chen@sifive.com>
Date: Wed, 16 Dec 2026 11:24:38 +0800
X-Gm-Features: Aa3M54q4z37xJGlC0jAouxe1Am-EdtSGJgDiXAKnT2pFxmbFwGDg5hmqw_vfeHE
Message-ID: <CAHh=Yk9G-FcYkLP7RKjK9sEh=S5nsGHZHrjPTW=agMHNCXX0kQ@mail.gmail.com>
Subject: Re: [PATCH 0/2] riscv: Add support for vector misaligned load/store
To: David Laight <david.laight.linux@gmail.com>
Cc: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Shuah Khan <shuah@kernel.org>, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, Zong Li <zong.li@sifive.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_032500_217573_03301BCD 
X-CRM114-Status: GOOD (  18.28  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RGF2aWQgTGFpZ2h0IDxkYXZpZC5sYWlnaHQubGludXhAZ21haWwuY29tPiDmlrwgMjAyNuW5tDEx
5pyIMTfml6XpgLHkuowg5LiL5Y2IOToxMuWvq+mBk++8mgo+Cj4gT24gTW9uLCAxNiBOb3YgMjAy
NiAyMzozODozNiAtMDgwMAo+IE55bG9uIENoZW4gPG55bG9uLmNoZW5Ac2lmaXZlLmNvbT4gd3Jv
dGU6Cj4KPiA+IFRoaXMgc2VyaWVzIGFkZHMgZW11bGF0aW9uIHN1cHBvcnQgZm9yIG1pc2FsaWdu
ZWQgUklTQy1WIHZlY3Rvcgo+ID4gbG9hZC9zdG9yZSBpbnN0cnVjdGlvbnMsIHdoaWNoIG1heSBj
dXJyZW50bHkgZmF1bHQvdHJhcCB3aXRob3V0IGJlaW5nCj4gPiBoYW5kbGVkIG9uIGhhcmR3YXJl
IHRoYXQgZG9lcyBub3QgcHJvdmlkZSBtaXNhbGlnbmVkIHZlY3RvciBtZW1vcnkKPiA+IGFjY2Vz
cyBzdXBwb3J0Lgo+ID4KPiA+IFBhdGNoIDEgaW1wbGVtZW50cyB0aGUgdHJhcCBoYW5kbGVyLCB3
aXRoIGVtdWxhdG9ycyBmb3IgdmVjdG9yCj4gPiBsb2FkL3N0b3JlIGNvdmVyaW5nIHVuaXQtc3Ry
aWRlLCBzdHJpZGVkLCBpbmRleGVkIChvcmRlcmVkIGFuZAo+ID4gdW5vcmRlcmVkKSwgc2VnbWVu
dCwgd2hvbGUtcmVnaXN0ZXIsIGFuZCBmYXVsdC1vbmx5LWZpcnN0IGZvcm1zLCBmb3IKPiA+IGJv
dGggdXNlciBhbmQga2VybmVsIG1vZGUgdHJhcHMuCj4KPiBJJ2QgaGF2ZSB0aG91Z2h0IHRoYXQg
dGhlIGNvc3Qgb2YgZW11bGF0aW9uIHdvdWxkIHNvIGhpZ2ggdGhhdCB5b3UKPiByZWFsbHkgZG9u
J3Qgd2FudCB0byBiZSBkb2luZyBpdCBhdCBhbGwuCj4gSSBndWVzcyB5b3UgY2FuJ3Qgc3RvcCB1
c2Vyc3BhY2UgKHRoZXknbGwganVzdCB3b25kZXIgd2h5IHRoZWlyIG9wdGltaXNlZAo+IHZlY3Rv
ciBmdW5jdGlvbnMgcGVyZm9ybSBzbyBiYWRseSksIGJ1dCBJIGNhbnQgc2VlIGFueSByZWFzb24g
Zm9yIGZpeGluZwo+IHVwIGZhdWx0cyBpbiBrZXJuZWwgc3BhY2UuCj4KPiBEYXZpZApIaSBEYXZp
ZCwKCkZhaXIgcG9pbnQuIEknbGwgcmVtb3ZlIGdlbmVyYWwga2VybmVsLW1vZGUgZW11bGF0aW9u
IGluIHRoZSBuZXh0CnJldmlzaW9uIGFuZCByZXN0cmljdCBmaXh1cHMgdG8gdHJhcHMgb3JpZ2lu
YXRpbmcgZnJvbSB1c2Vyc3BhY2UuClRoZSBib290LXRpbWUgdmVjdG9yIG1pc2FsaWdubWVudCBw
cm9iZSdzIHNwZWNpYWwga2VybmVsIHRyYXAgcGF0aCB3aWxsIHJlbWFpbi4KCldpdGhvdXQgdGhp
cyBwYXRjaCwgaWYgaGFyZHdhcmUgZG9lcyBub3QgaGFuZGxlIHZlY3RvciBtaXNhbGlnbmVkCmFj
Y2Vzc2VzIGFuZCBmaXJtd2FyZSBkZWxlZ2F0ZXMgdGhlIHRyYXAgdG8gUy1tb2RlIHJhdGhlciB0
aGFuCmVtdWxhdGluZyBpdCwgTGludXggaGFzIG5vIHZlY3RvciBmaXh1cCBwYXRoIGFuZCB0aGUg
dGFzayBtYXkgcmVjZWl2ZQpTSUdCVVMuIFRoZSBTLW1vZGUgaGFuZGxlciB3b3VsZCBiZSBhbiBv
cHQtaW4gZmFsbGJhY2suCgpJJ2xsIGFkZCBhIHVzZXItdmlzaWJsZSBLY29uZmlnIG9wdGlvbiwg
c2VwYXJhdGUgZnJvbSBzcGVlZCBwcm9iaW5nCmFuZCBkaXNhYmxlZCBieSBkZWZhdWx0LgpJJ2xs
IGludmVzdGlnYXRlIHdoZXRoZXIgUFJfU0VUX1VOQUxJR04oUFJfVU5BTElHTl9TSUdCVVMpIHNo
b3VsZAphcHBseSB0byB2ZWN0b3IgZmF1bHRzOyB0b2RheSB0aGVzZSBjb250cm9scyBhcmUgYXZh
aWxhYmxlIG9ubHkgd2hlbgpzY2FsYXIgbWlzYWxpZ25lZCBhY2Nlc3NlcyBhcmUgZW11bGF0ZWQg
b24gYWxsIENQVXMsIHNvIEknbGwgY2hlY2sKd2hldGhlciB2ZWN0b3Igc3VwcG9ydCBzaG91bGQg
YmUgZ2VuZXJhbGl6ZWQgb3IgZG9jdW1lbnRlZCBhcyBhCmxpbWl0YXRpb24uCgpPbmUgS2NvbmZp
ZyBxdWVzdGlvbjogc2hvdWxkIHRoaXMgb3B0aW9uIHJlbWFpbiBhdmFpbGFibGUgd2l0aApSSVND
Vl9NX01PREU/IEluIE0tbW9kZS9uby1NTVUgY29uZmlndXJhdGlvbnMsIExpbnV4IG1heSBiZSB0
aGUgZmlyc3QKc29mdHdhcmUgbGF5ZXIgdG8gcmVjZWl2ZSB0aGUgdHJhcCByYXRoZXIgdGhhbiBy
ZWx5aW5nIG9uIGFuIE0tbW9kZQpmaXJtd2FyZSBoYW5kbGVyLiBJIGhhdmUgbm90IHRlc3RlZCB0
aGF0IGNvbmZpZ3VyYXRpb24uIFNob3VsZCB0aGUKb3B0aW9uIHJlbWFpbiBhdmFpbGFibGUgdGhl
cmUsIG9yIHNob3VsZCB0aGUgaW5pdGlhbCBzZXJpZXMgdGFyZ2V0ClMtbW9kZSBvbmx5Pwo+Cj4g
Pgo+ID4gUGF0Y2ggMiBhZGRzIGEga3NlbGZ0ZXN0IGV4ZXJjaXNpbmcgdGhlc2UgY29kZSBwYXRo
cyBhY3Jvc3MgdGhlCj4gPiB2YXJpb3VzIHZlY3RvciBpbnN0cnVjdGlvbiBmb3JtcyBhbmQgZWxl
bWVudCB3aWR0aHMuCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpsaW51eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFk
Lm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJp
c2N2Cg==
