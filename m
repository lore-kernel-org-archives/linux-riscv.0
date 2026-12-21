Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C7F5606A31A
	for <linux-riscv@archiver.kernel.org>; Mon, 21 Dec 2026 02:36:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iru2UGb/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=KlH1R3kX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WSN5H3TuMJaYCiyoxnopVdmKshOtIuXRw9PyV0PCzfM=; b=iru2UGb/cito7Rozeerj/mXvxX
	1Ha+/sZbC5FlxpsVTBsxjxgUdAch7xihf3wSJVRMGI/kd7/61blgSOlSLenckNY0D7ZE7RNBQ3C2T
	nDmZFRolIyMyAg3aJc7oCRRxqXSCEgby92NUTpsQkVwlh/izvkH0dsxDj8PZLL1BOnlVb6ooQSGbU
	2dK6LWwTO6UodQAp5tG2d7bpBin8eGcDq2Wjj63djba9WOQjAlH8BFYFrZ1ALMWihHSoOSu2VbmAn
	h4cga4Uw/T57wQ58+rDcv5PpFiEKkQcGeDTJuqT3CEqfwIdanntbl3g5bkR8qwBgePuu6L9GejAl8
	umF33CZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfTFj-000000075pr-21hu;
	Mon, 21 Dec 2026 02:35:55 +0000
Received: from mail-ot1-x32d.google.com ([2607:f8b0:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfTFg-000000075pH-09Ec
	for linux-riscv@lists.infradead.org;
	Mon, 21 Dec 2026 02:35:53 +0000
Received: by mail-ot1-x32d.google.com with SMTP id 46e09a7af769-866668b9765so222655a34.3
        for <linux-riscv@lists.infradead.org>; Sun, 20 Dec 2026 18:35:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797820548; cv=none;
        d=google.com; s=arc-20260327;
        b=E/JLW1F6pineNHdh45DfAnAwuHzS3aXEvaRtuzzU44OI5tHA7iRWnd/KRGwUk6qKKv
         y1uXbCb4EF0ug0L530G8BNCdMZKQG1zf/Ls+yMnDFkyW01+7JvL65aKGAKuNRvjR4pfp
         DF1++Q+4aZSUbwkYNjvPG0BN/PWl4tJEOzmeI5XzPEdK6LyLaH+XZQjflfg66q7ewG4H
         CVCwzfIQ62nVuRQ+0pHrfGcdfesc6qj2LD68T5j6I+JyeSo9cwS44PRUoUk5SDLHIcDd
         Hvk2mLXaLk2gSRrhLn+0XwBkwstSnkKXUUfPF1rvR6GkFBR+gPR5AulNvyvrtvF72wa5
         IJ/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Rc1JbGkHotFo1QYLVmTvf/6B9qJBCsQ0eQfuccjkfpk=;
        fh=TP40xz9hnL96SFFS+Llepl0Ef07Hxm9R2T98ordVn6s=;
        b=Wb3+BupyiAhxAv9tG1oGfr4PizlmA6qgDeg9iTsVRM6DO/ltI4mcA0fSMMRIqnBt8t
         gQuR4GeCnEpXmdNLhaBpzF3qwOoYxgLZs5gpfUyBAYCaE54/+/CoR5Btz70ocTC7m+76
         AGYe5oQNIbaedH1coZkCHk33s+f/ktILnLLGqtcAtwf8E+J71HETjAvZcxSUT4SCKr1k
         tZyNQ4c3ptu4ausFsn3sjTnB3agON4OY6dtWflc7aQNq6F7TEyt6xVilHCvq8BYgrJRl
         fHYAOWobT5jZULPajXsBdUeYyGhGiEX46Um99izw4h9Wyc9BZHX0R4Op+ftCZIbu+Las
         GdUQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797820548; x=1798425348; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Rc1JbGkHotFo1QYLVmTvf/6B9qJBCsQ0eQfuccjkfpk=;
        b=KlH1R3kXn9G96lMbsNsMeK1MCtdkui8hwml7Z6Os3KquLVofP8NzYzxaagxttXVRtA
         0rcJopmU7Df9DUyPVqYgff7aIj/kDPBANZdcce955oET/ZgTi3PB5LDaAuD+fKMbuPO9
         R8bu0CltMQw5X0lXqwQ+1AO4g2Hg4RHQfJOLkhcd0VZ/hjVzIKMyCestOU1cZqWfrr/b
         0aDO50W7rD4ZdGmXK6DnxeGP92fkaNhLic+9c7Su4Duz0iOCH+1q2Tl6YxpmFCTBkhSv
         GSKCMyT1wcR9MRemvEwfw5VflDzuJXgsohpNlD73vQWl5k4BYItWzDC9Tcwi1aJfNUcZ
         /p6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797820548; x=1798425348;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rc1JbGkHotFo1QYLVmTvf/6B9qJBCsQ0eQfuccjkfpk=;
        b=xT8+4p5o8TJgB79bes6vsM7QQZyKKDIqq3vptbhZqCnSE58+zdMRWkMix0HMzESK7J
         weWj5Dc57udbepDUPZ328dHdHGZ9rcZFLiJ/7dQk8q/4BTkeLIcttIUxyQCJlUi+VWOC
         jbBLTy8Yemwi1PmFvZ8+6vTk6xuvUjCWSRBoGY3OJjRkBHj+vACXnHSeP8qWSIK/KZw2
         jKYnHnbnbAGtQpU+ExfZbAZFeLiz4dBckX6tER089irM8DCjB+xQQ1agV6s2CVJGPoJn
         7EgGol516sxDvma6zXjdGOc2861zFxL98caLH9y4Oa1cNg7NBvwi1+O9/f+L7Kiqsx2o
         gKTA==
X-Forwarded-Encrypted: i=1; AL+hErG0+IQmsbuAqb8HVy8q650fLtrNftofuz+O2VKhKZLguaRdaJQIMZc24jVBUlh0eGUnvsrvtiERkOobAQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uHwHGU9a+9AOfrdroJ5HfJgtHzsbWesAZHbuWsJdUg14fSBzz/f
	UMnjAnePYXj4tAa0pZtuaSXzEPieZsguur5KRkvYWd801gvKpjzheo3nhIfy201C17FPbWRW2b8
	u1y+EhjzSJCpL4nchd/QOjT+p/DwfSAnUtKCSgQS1zg==
X-Gm-Gg: AZFdTZdj8JZOovbIRqXAt/xO9Sl6N+yG25uNp7SMSIF25sEM9X/NjFnV3Wi+G9S3Veu
	ki7iwY+7Q+aUgwiWny842+76m+bzjtZPDPXVE8B6ictCHjZy9Wb4SVRIVsi2JcKU/8FF6159DjA
	4YUWakMNRXhhjfknmQxYMv8RaGSqafs1gQJIMpAe7NRkMQ6ahYx13a7EWYQxR4Xuk2exP6VynB8
	WY3/CWazZwAoVHJUVj5UW+bpPCC2m/1XG49CNLOFb5A0TIV0UjeUvg7JWrUgvcFrbFgUmcC7TPd
	GWhjFnYeZuFRbkWvFNYb9zoXy/Vt8y1pFG6HgQ/E2hNIJSclaiQ4utAI0xr+hRvLGUVR8YhQSY5
	RT9FVJfRpgv9Jw9tR6p957y1xhKve07ZeTjONXWOLKPkDhjdQ+MIBenDjR0YUbVql
X-Received: by 2002:a05:6830:310a:b0:866:723e:356a with SMTP id
 46e09a7af769-866723e408emr15403a34.24.1797820547546; Sun, 20 Dec 2026
 18:35:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261117-acpi-rqsc-v1-0-381ce645751e@kernel.org>
 <20261117-acpi-rqsc-v1-2-381ce645751e@kernel.org> <CAEEQ3w=C=kY4k+m5GTGDYFw6u6H5cLM7t_-E4R9aYhbytD2SJg@mail.gmail.com>
 <aybhoC6MfQpqwMP0@x1>
In-Reply-To: <aybhoC6MfQpqwMP0@x1>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Mon, 21 Dec 2026 10:35:35 +0800
X-Gm-Features: Aa3M54ogzHENENPbw35k-GWIKymJwDWmLcnAl8tRF7zBsRFSPzGBguFFCyepK1U
Message-ID: <CAEEQ3wnvyObfg6qSOkXAeD5YEz8L31phxngfuKz8Cju175nt3w@mail.gmail.com>
Subject: Re: [External] Re: [PATCH 2/3] ACPI: RISC-V: Enumerate CBQRI
 controllers from the RQSC table
To: Drew Fustini <fustini@kernel.org>
Cc: Sunil V L <sunilvl@oss.qualcomm.com>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Len Brown <lenb@kernel.org>, Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Atish Patra <atish.patra@linux.dev>, Anup Patel <anup.patel@oss.qualcomm.com>, 
	Chen Pei <cp0613@linux.alibaba.com>, Reinette Chatre <reinette.chatre@intel.com>, 
	=?UTF-8?B?UmFkaW0gS3LEjW3DocWZ?= <radim.krcmar@oss.qualcomm.com>, 
	Zeng Heng <zengheng@picoheart.com>, Conor Dooley <conor.dooley@microchip.com>, 
	Ben Horgan <ben.horgan@arm.com>, James Morse <james.morse@arm.com>, 
	Tony Luck <tony.luck@intel.com>, Adrien Ricciardi <aricciardi@baylibre.com>, 
	Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>, 
	Gong Shuai <gong.shuai@sanechips.com.cn>, Gong Shuai <gsh517@gmail.com>, 
	Weiwei Li <liwei1518@gmail.com>, Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, 
	=?UTF-8?Q?Kornel_Dul=C4=99ba?= <mindal@semihalf.com>, 
	Samuel Holland <samuel.holland@sifive.com>, guo.wenjia23@zte.com.cn, 
	liu.qingtao2@zte.com.cn, Dave Martin <Dave.Martin@arm.com>, 
	Babu Moger <babu.moger@amd.com>, Fenghua Yu <fenghuay@nvidia.com>, 
	Peter Newman <peternewman@google.com>, Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>, 
	Jonathan Cameron <jic23@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, linux-acpi@vger.kernel.org, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_183552_093143_5919B5E7 
X-CRM114-Status: GOOD (  28.82  )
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
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgRHJldywKCk9uIFN1biwgRGVjIDIwLCAyMDI2IGF0IDM6NTfigK9BTSBEcmV3IEZ1c3Rpbmkg
PGZ1c3RpbmlAa2VybmVsLm9yZz4gd3JvdGU6Cj4KPiBPbiBUaHUsIERlYyAwMywgMjAyNiBhdCAx
MTo1MToxMkFNICswODAwLCB5dW5odWkgY3VpIHdyb3RlOgo+ID4gSGkgRHJldywKPiA+Cj4gPiBP
biBXZWQsIE5vdiAxOCwgMjAyNiBhdCA2OjEx4oCvQU0gRHJldyBGdXN0aW5pIChUZW5zdG9ycmVu
dCkKPiA+IDxmdXN0aW5pQGtlcm5lbC5vcmc+IHdyb3RlOgo+ID4gPgo+ID4gPiBXYWxrIHRoZSBS
UVNDIHRhYmxlIGF0IEFDUEkgaW5pdCBhbmQgY3JlYXRlIGEgcGxhdGZvcm0gZGV2aWNlIGZvciBl
YWNoCj4gPiA+IENCUVJJIGNvbnRyb2xsZXIsIHNvIG9uZSBwbGF0Zm9ybSBkcml2ZXIgY2FuIHNl
cnZlIGRldmljZSB0cmVlIGFuZCBBQ1BJCj4gPiA+IHN5c3RlbXMuIE5vdGhpbmcgc2VsZWN0cyBB
Q1BJX1JRU0MgdW50aWwgdGhlIENCUVJJIGRyaXZlciBjYW4gYmluZCB0bwo+ID4gPiB0aGVzZSBk
ZXZpY2VzLgo+IFsuLl0KPiA+ID4gK3N0YXRpYyBzdHJ1Y3QgcGxhdGZvcm1fZGV2aWNlICogX19p
bml0Cj4gPiA+ICtycXNjX2FkZF9kZXZpY2UodW5zaWduZWQgaW50IGlkeCwgY29uc3Qgc3RydWN0
IGFjcGlfcnFzY19jb250cm9sbGVyICpjdHJsLAo+ID4gPiArICAgICAgICAgICAgICAgY29uc3Qg
c3RydWN0IGFjcGlfcnFzY19yZXNvdXJjZSAqcmVzKQo+ID4gPiArewo+ID4gPiArICAgICAgIGJv
b2wgaXNfY2MgPSBjdHJsLT50eXBlID09IEFDUElfUlFTQ19DT05UUk9MTEVSX1RZUEVfQ0FQQUNJ
VFk7Cj4gPiA+ICsgICAgICAgc3RydWN0IHBsYXRmb3JtX2RldmljZSAqcGRldiBfX2ZyZWUocGxh
dGZvcm1fZGV2aWNlX3B1dCkgPQo+ID4gPiArICAgICAgICAgICAgICAgcGxhdGZvcm1fZGV2aWNl
X2FsbG9jKGlzX2NjID8gImNicXJpLWNhcGFjaXR5IiA6ICJjYnFyaS1iYW5kd2lkdGgiLAo+ID4g
PiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGlkeCk7Cj4gPiA+ICsgICAg
ICAgcGh5c19hZGRyX3QgYWRkciA9IGN0cmwtPmFkZHJlc3MuYWRkcmVzczsKPiA+ID4gKyAgICAg
ICAvKiBUaGUgR0FTIGNhcnJpZXMgbm8gbGVuZ3RoLCBzbyBjbGFpbSB1cCB0byB0aGUgZW5kIG9m
IHRoZSBwYWdlLiAqLwo+ID4gPiArICAgICAgIHN0cnVjdCByZXNvdXJjZSBtZW0gPSBERUZJTkVf
UkVTX01FTShhZGRyLCBQQUdFX1NJWkUgLSBvZmZzZXRfaW5fcGFnZShhZGRyKSk7Cj4gPgo+ID4g
SW4gdGhlIFFFTVUgdGVzdCBzaG93biBpbiB0aGUgY292ZXIgbGV0dGVyLCB0aGUgY29udHJvbGxl
ciBiYXNlCj4gPiBhZGRyZXNzZXMgYXJlIHBhZ2UtYWxpZ25lZCBhbmQgbGllIGluIHNlcGFyYXRl
IHBhZ2VzLCBzbyB0aGUgcmVzb3VyY2VzCj4gPiBkbyBub3Qgb3ZlcmxhcC4gSG93ZXZlciwgaWYg
dHdvIG5vbi1vdmVybGFwcGluZyA0OC1ieXRlIHJlZ2lzdGVyIGJsb2Nrcwo+ID4gYXJlIGxvY2F0
ZWQgYXQgMHg0ODIwMDAwIGFuZCAweDQ4MjAwNDAsIHRoZWlyIHJlc291cmNlcyB3b3VsZCBib3Ro
IGV4dGVuZAo+ID4gdG8gMHg0ODIwZmZmLCBjYXVzaW5nIG9uZSBjb250cm9sbGVyJ3MgcHJvYmUg
dG8gZmFpbCB3aXRoIC1FQlVTWSB3aGVuCj4gPiByZXF1ZXN0aW5nIHRoZSBNTUlPIHJlZ2lvbi4K
Pgo+IFRoYW5rcyBmb3IgcmV2aWV3aW5nIGFuZCBzb3JyeSBmb3IgdGhlIGRlbGF5IGluIG15IHJl
cGx5LiBZb3UgbWFrZSBhCj4gZ29vZCBwb2ludCB0aGF0IGl0IGlzIHdyb25nIHRvIGNsYWltIHRo
ZSByZW1haW5kZXIgb2YgdGhlIHBhZ2UuCj4KPiA+IFNpbmNlIFJRU0MgcHJvdmlkZXMgdGhlIGJh
c2UgYWRkcmVzcyBidXQgZG9lcyBub3QgZGVmaW5lIHRoZSBNTUlPIHNpemUsCj4gPiBjb3VsZCB3
ZSBmaXJzdCByZXF1ZXN0IGFuZCBtYXAgdGhlIGZpeGVkIDgtYnl0ZSBjY19jYXBhYmlsaXRpZXMg
cmVnaXN0ZXIKPiA+IHRvIHJlYWQgTkNCTEtTLCB0aGVuIHJlbGVhc2UgdGhlIHRlbXBvcmFyeSBt
YXBwaW5nIGFuZCByZXNlcnZhdGlvbiwKPiA+IHVwZGF0ZSB0aGUgcGxhdGZvcm0gcmVzb3VyY2Us
IGFuZCByZXF1ZXN0L21hcCB0aGUgY2FsY3VsYXRlZCByZWdpc3Rlcgo+ID4gc3Bhbj8KPiA+Cj4g
PiBGb3IgYSBjYXBhY2l0eSBjb250cm9sbGVyLCBjY19ibG9ja19tYXNrIHN0YXJ0cyBhdCBvZmZz
ZXQgMHgyMCBhbmQgaXRzCj4gPiBzaXplIGlzIHJvdW5kdXAoTkNCTEtTLCA2NCkgLyA4IGJ5dGVz
LiBXaXRoIGNjX2N1bml0cyBmb2xsb3dpbmcgaXQsIHRoZQo+ID4gc3BhbiBjYW4gYmUgY2FsY3Vs
YXRlZCBhczoKPiA+Cj4gPiBzcGFuID0gMHgyMCArIHJvdW5kdXAoTkNCTEtTLCA2NCkgLyA4ICsg
ODsKPiA+Cj4gPiBUaGlzIHdvdWxkIG1ha2UgdGhlIE1NSU8gcmVzb3VyY2UgZm9sbG93IHRoZSBD
QlFSSSByZWdpc3RlciBsYXlvdXQKPiA+IHdpdGhvdXQgZGVwZW5kaW5nIG9uIHRoZSBrZXJuZWwg
cGFnZSBib3VuZGFyeS4KPgo+IFlvdXIgY2FsY3VsYXRpb24gbG9va3MgY29ycmVjdCBidXQgSSB0
aGluayBhIGZpeGVkIHNpemUgaXMgZW5vdWdoIGZvcgo+IG5vdy4KPgo+IGNicXJpX3Byb2JlX2Nj
KCkgcmVqZWN0cyBhIGNhcGFjaXR5IGNvbnRyb2xsZXIgd2l0aCBOQ0JMS1MgPiAzMiBiZWNhdXNl
Cj4gcmVzY3RybCB1c2VzIGEgdTMyIGZvciB0aGUgY2FjaGUgYml0bWFzay4gSSB0aGluayBjaGFu
Z2luZyB0aGF0IHdvdWxkCj4gbmVlZCBhIHNlcGFyYXRlIGVmZm9ydCBhbmQgcHJvYmFibHkgcmVh
bCBzaWxpY29uIHRvIGp1c3RpZnkgdGhlIGNoYW5nZXMuCj4KPiBXaXRoIE5DQkxLUyA8PSAzMiwg
Y2NfYmxvY2tfbWFzayBpcyA4IGJ5dGVzLCBhbmQgeW91ciBmb3JtdWxhIGdpdmVzIDQ4Lgo+IEkg
d2lsbCBjaGFuZ2UgcnFzY19hZGRfZGV2aWNlKCkgdG8gc2l6ZSB0aGUgcmVzb3VyY2UgdG8gNDgg
Ynl0ZXMgZm9yIGEKPiBjYXBhY2l0eSBjb250cm9sbGVyIGFuZCA0MCBieXRlcyBmb3IgYSBiYW5k
d2lkdGggY29udHJvbGxlci4KClNvdW5kcyBnb29kLiBGaXhlZCA0OC80MCBieXRlcyBpcyBmaW5l
IGdpdmVuIE5DQkxLUyA8PSAzMi4KClRoYW5rcywKWXVuaHVpCgo+Cj4gVGhhbmtzLAo+IERyZXcK
PgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgt
cmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDov
L2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
