Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3910606A325
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 02:43:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VIwd+CPu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k54lcUv5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BXZq/w6ljMkg9vbNVcLTgQD+xvE9xfY2Vh7U8HQO4js=; b=VIwd+CPuf7iIo3Ri92Llp0cqJJ
	DYnhubHj1/K304qZwWnxOr+Ll6LUMgsUQ0n5jz5oy6x6zTe0yDGW4eXcS7FZgtsmO4Ibia1FRJsuV
	TUgJ/Lm5t0PZCFDSMEdZ8bOvCKwNBh9LZagvgZqZwxb3m2d3pG7SQuokfqU8ecqQa338iCCJNLRlj
	RMvW5eLYOIEf7IiFlmMzGm0EV+LFUitV6ueklCuDNluizd/bElNsYh2DCxZBqh+7yCNWJSYNeNI+g
	/Up6ZQTBFJky3xsMoq1Y7STV4arhULsKFgfO5yQHOHvVSMBBYKg1Fysp21L5zczurLqzDKBviwjCr
	t7EO97HA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDqR-00000006Lyh-2lQ0;
	Tue, 01 Dec 2026 02:43:52 +0000
Received: from mail-dl1-x1235.google.com ([2607:f8b0:4864:20::1235])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDqM-00000006Ly3-2vWZ
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 02:43:50 +0000
Received: by mail-dl1-x1235.google.com with SMTP id a92af1059eb24-1b563e32936so6826813c88.1
        for <linux-riscv@lists.infradead.org>; Mon, 30 Nov 2026 18:43:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796093025; cv=none;
        d=google.com; s=arc-20260327;
        b=pCc8DviZMvwUsthX3lhDAToTOEsfO7IcqjRRSuCRsm7TGLCS9xB4O5ILph4LM5SffG
         He83axx4Vr5cS9UferjLIRusFGmGPGD6QCEnZLwLzVcDIQK+uW1seyepjxvBUp7v17An
         TmkpJvZzzXDkldHsOYyrCPiiiOBHyGTTCWqxQLSGazAQOMGuTOB4gmjWBGEMkTgQKG8r
         +ljN/d2m+mObGJs+7dSYpCi8M+nhLVka8ayx7Z83mSlylIQ3Vv1pLPC/9TY9ZFQnRchE
         oY7z62j+PkZeekrevGiDDkX4jbSAzGs4rAOV0SdowQOCFLiYMVXhrxnfys/chXc8okJK
         /KUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=R4S06EuehDcgUGdCPDUxXvi5to4OIoRyq1HD8ROmoL0=;
        fh=x8gSJ+JFpW/qktKnTNUEvB6xkL4YsIDTiXqLmp8kajk=;
        b=Mr53YBO1HhLrSdnL28CVZ1EkAqPGsrT0d3fTKW1D1GSgaCSxMcjMKg00D2hj5puIQw
         QTqhK53XsQ18pprZboHn6HRXcsBjdwbRv+AacPhi5sBLi9VhiHandKKCQTyo+azOHEq6
         Kg5E9lwhEe5lsK7I07DAvkqC+xfhjxoIRIwVFb4y9+Wp77gEsBdlUzDbWTxiblwtIDXq
         FYK5N8dEVgK8QLFPDEA3y1c/NGOYxtVAVc5iUq7+FdSOi8bkDLRpgUlLE16Hg07Agcq4
         mUp+Ha2FGJOWSylPLl1xXCW5AM1+8RKKo5jGywz+74e9Y1YU/IMbLy2qI6u8fV7Wawvv
         wPaw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796093025; x=1796697825; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=R4S06EuehDcgUGdCPDUxXvi5to4OIoRyq1HD8ROmoL0=;
        b=k54lcUv5MvCf5EWrx5RJVqXPZxmj/I9v4Y3FItgOYXR4kAsaB77yP87P78XgzzKA1c
         jgrFhTNJXH3Qd2aKrNu4KOok6ZQyyZlDs1Ecc53Rv+G2GWeoMONLTFiDmwLJ9t+oZ+27
         XxqcXd/mF/gAxnwrahlAAvy6bRQNix/kKlE7hsCa9N7hTzxzcGrKRKUxJ19Rml0hLe5N
         GlLk7+rFJcOzQ+HimxMpsaZRVN9myzZ7bUiUEn4A7yizC/8dFdS3gMzZVo4MslcmngcD
         nd+/tc4s5sK5AqopiEJcGaKmQV7hc70f+sEo/m/9y8JCU9VjYwaqyWPAPlmDMs4G9zNH
         ikMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796093025; x=1796697825;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R4S06EuehDcgUGdCPDUxXvi5to4OIoRyq1HD8ROmoL0=;
        b=i/ua8Fou325qXZrsIPn8kmrf+sMVKc5upWexlutqRu940GuGQC46RrmrrgsvRxi5Hv
         lHisfeKCmtl930euFcqui0gHE6T8/XiA/TYBoY9iEenFBJ5PwWy16NilSa9iXpFyRpe3
         UcsNsU8kGDd4RyLs8U0cblfJ1tg6bEXxRzYHnuxM97hQ4XjOzbtBMeMg2wfp/EBMQ1fv
         o5bjIz3h58kiNw118B7T0A2KgtTw73DGA93038jhRBhhFH3XnIGKgF926UIQQiiiCwPD
         AbATpJjDnl2f/xiutYVFKFAeZ3ZK5SD3zv4ccIZSRVXVysAMf16f/zLYdAmqVmebNigX
         3EOw==
X-Forwarded-Encrypted: i=1; AL+hErGOXffb+BGvMOSFoiANTPL7xtCmWhGOCWOi+1XXvXYbjr7SUR9IUXNIOa/JcuYVFWwUBTSoY+mQbKzTOQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z81rwYvEAD0ycLA3JShU3wjq2IlEzxSQu6AC5tx3C/EvfGC7Fej
	3Tatvx3b4IstRVFmn4M6shKaAonhv/1B0lhJJpzbNXfsrBZ8IlsLDc51UulUoYQN9BK0gxa9e7O
	w1IWVyLdZSO7mdCtn6Aqiy1MzRv8474s=
X-Gm-Gg: AZFdTZf9zGzhidrK7WYUngTWE+FdGZhuBouCkBp4+1Q6vi/HhMkwcjmk3gYpaUQe5UU
	9kgsl2/B4fcVGSE48Rk30PzXIkZeC0zwEYEt06DktW7ikXkFkbcK/a2LcngZxQ9Gs8bt8kTFrwl
	Q3babwUmdRGwrX0/at08qkbVVPbi4q0+2POkdmqTXOx2aDA+RS2d+RZnLkBmZCvXfWiYNByL2WY
	w84rljd5hsFE4srqqp60+yK1L9tL6HGiLt+60uSImJY0JjPQ7z5D3ihCyS7a6ZMofmZoK2j/CeL
	6K2PPNOYiC4FLUhCWJlLqwvM8j9Pm4SesAbOQwUYFtcUTxR6sXBI749PhiuDDauUIjglmd9Bj4v
	8L+ISi+4JiMEMbBry8a59UqQqP604ByeWHgQ=
X-Received: by 2002:a05:701b:291b:b0:1b5:3878:a9d2 with SMTP id
 a92af1059eb24-1b5568e950amr29158549c88.20.1796093023368; Mon, 30 Nov 2026
 18:43:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261123-fix-bpf3-eeprom-v1-1-df8cce6ef2b5@gmail.com> <DN89FVSURM42.1ZYQK1K2T0CAN@pigmoral.tech>
In-Reply-To: <DN89FVSURM42.1ZYQK1K2T0CAN@pigmoral.tech>
From: Zixian Zeng <sycamoremoon376@gmail.com>
Date: Tue, 1 Dec 2026 10:43:30 +0800
X-Gm-Features: Aa3M54pGPmcUWivSlHOnkLk8_GU4NEIvXfAO5UfcUMlAb8PEsCayltL5JZv8lEY
Message-ID: <CAKyUbwWZbbecQwqVO4u_m2zjrDXxuRjNjj-5d9bKjTUubATwGA@mail.gmail.com>
Subject: Re: [PATCH] riscv: dts: spacemit: k1: fix the EEPROM page size
To: Junhui Liu <junhui.liu@pigmoral.tech>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Aurelien Jarno <aurelien@aurel32.net>, 
	Vivian Wang <wangruikang@iscas.ac.cn>, 
	Michael Opdenacker <michael.opdenacker@rootcommit.com>, devicetree@vger.kernel.org, 
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_184346_775404_B109B4FF 
X-CRM114-Status: GOOD (  28.13  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgSnVuaHVpLAoKT24gTW9uLCBOb3YgMzAsIDIwMjYgYXQgMTI6MjnigK9QTSBKdW5odWkgTGl1
IDxqdW5odWkubGl1QHBpZ21vcmFsLnRlY2g+IHdyb3RlOgo+Cj4gSGkgWml4aWFuLAo+Cj4gT24g
TW9uIE5vdiAyMywgMjAyNiBhdCAxMjo0MSBQTSBDU1QsIFppeGlhbiBaZW5nIHdyb3RlOgo+ID4g
VGhlIGJhbmFuYXBpLWYzIGNhcnJpZXMgYW4gQVQyNEMwMiBjb21wYXRpYmxlIEVFUFJPTSBHVDI0
QzAyQiBbMV06Cj4gPiAyNTYgYnl0ZXMgd2l0aCBhbiA4LWJ5dGUgd3JpdGUgcGFnZSwgd2hpY2gg
Y2FuIGJlIGZvdW5kIGluIHNjaGVtYXRpY1syXS4KPiA+IFRoZSBkZXZpY2UgdHJlZSBkZWNsYXJl
cyBwYWdlc2l6ZSA9IDwxNj4sIHdoaWNoIGRvZXMgbm90IG1hdGNoIHRoZQo+ID4gZWVwcm9tIGNo
aXAgZGF0YXNoZWV0IHdoaWNoIGRlY2xhcmVzIHBhZ2VzaXplIDggYnl0ZXMuCj4gPiBFRVBST00g
cGFnZXNpemUgb2YgazEtYmFuYW5hcGktY202LWlvWzNdIGFuZCBrMS1vcmFuZ2VwaS1ydjJbNF0g
Y2hhbmdlZAo+ID4gdG9nZXRoZXIsIGJhc2VkIG9uIHRoZSBjaGlwIG1vZGVsIHNob3duIGluIHRo
ZSBzY2hlbWF0aWMgZGlhZ3JhbS4KPiA+Cj4gPiBUaGUgVExWIEVFUFJPTSBvbiB0aGlzIGJvYXJk
IGhvbGRzIHRoZSBiYXNlIE1BQyBhZGRyZXNzIGFuZCB0aGUgTUFDIGNvdW50LAo+ID4gc28gYSBj
b3JydXB0ZWQgd3JpdGUgbGVhdmVzIGJvdGggRXRoZXJuZXQgcG9ydHMgd2l0aG91dCBhIE1BQyBh
ZGRyZXNzLAo+ID4gd2hpY2ggaXMgaG93IHRoaXMgd2FzIGZvdW5kLgo+ID4KPiA+IExpbms6IGh0
dHBzOi8vd3d3LmdpYW50ZWMtc2VtaS5jb20vdXBsb2Fkcy8yMDIzMDQxNC9HVDI0QzAyQi5wZGYg
WzFdCj4gPiBMaW5rOiBodHRwczovL2RyaXZlLmdvb2dsZS5jb20vZmlsZS9kLzE5aUxKNXhuQ0Jf
b0s4VmVRamtQR2p6QW4zOVdZeXlsdi92aWV3P3VzcD1zaGFyaW5nIFsyXQo+ID4gTGluazogaHR0
cHM6Ly9wYW4uYmFpZHUuY29tL3MvMTNVVFlfcU00Z0d1VnhzWjlVN19YcHc/cHdkPTg4ODggWzNd
Cj4gPiBMaW5rOiBodHRwczovL2RyaXZlLmdvb2dsZS5jb20vZHJpdmUvZm9sZGVycy8xcGNJX1Uw
QzNWSktUQ2c4QTF6ajA4Q3dOYm9obk9OU1I/dXNwPXNoYXJpbmcgWzRdCj4gPiBGaXhlczogYmZj
ZTc1ZTIzNDVmICgicmlzY3Y6IGR0czogc3BhY2VtaXQ6IGFkZCAyNGMwMiBlZXByb20gb24gQlBJ
LUYzIikKPiA+IEZpeGVzOiA0NmE4YzAxNzAwYWMgKCJyaXNjdjogZHRzOiBzcGFjZW1pdDogazE6
IEFkZCBCYW5hbmEgUGkgQlBJLUNNNiBJTyBib2FyZCIpCj4gPiBGaXhlczogYWM0MzZlNjg3OWY1
ICgicmlzY3Y6IGR0czogc3BhY2VtaXQ6IGVuYWJsZSBvbmJvYXJkIGVlcHJvbSBmb3IgT3Jhbmdl
UGkiKQo+ID4gU2lnbmVkLW9mZi1ieTogWml4aWFuIFplbmcgPHN5Y2Ftb3JlbW9vbjM3NkBnbWFp
bC5jb20+Cj4gPiAtLS0KPiA+IEEgVExWIHdyaXRlIHRocm91Z2ggdS1ib290J3MgaTJjX2VlcHJv
bSBkcml2ZXIgc2NyYW1ibGVkIHRoZSBFRVBST00KPiA+IGNvbnRlbnRzIGFuZCBsZWZ0IGJvdGgg
cG9ydHMgd2l0aG91dCBhIE1BQyBhZGRyZXNzIG9uIGJhbmFuYXBpLWYzLgo+ID4gSSBjaGVja2Vk
IGJvYXJkcyBzY2hlbWF0aWMgYW5kIGVlcHJvbSBjaGlwIGRhdGFzaGVldCBvZiBiYW5hbmFwaS1m
MywKPiA+IHdob3NlIGxpbmtzIGNhbiBiZSBmb3VuZCBpbiBjb21taXQgbWVzc2FnZS4gQWZ0ZXIg
Y2hhbmdpbmcgcGFnZXNpemUKPiA+IHRvIDgsIFRMViB3cml0ZSBhbmQgcmVhZCB3b3JrcyBhcyBl
eHBlY3RlZC4KPiA+Cj4gPiBPdGhlciBrMSBib2FyZHMgd2hpY2ggaW5jbHVkZXMgazEtYmFuYW5h
cGktY202LWlvIGFuZCBrMS1vcmFuZ2VwaS1ydjIKPiA+IGNoYW5nZWQgdG9nZXRoZXIuIEhvd2V2
ZXIsIEkgZG9u4oCZdCBoYXZlIHRoZXNlIHR3byBib2FyZC4gQmUgZ3JhdGVmdWwKPiA+IGlmIHNv
bWVvbmUgY291bGQgdGVzdCBpdC4gU2NoZW1hdGljIG9mIGsxLW9yYW5nZXBpLXIycyBub3QgZm91
bmQsCj4gPiBzbyBrZWVwIGl0IGFzIGl0IGlzLCBidXQgdHJ1ZSBrbm93bGVkZ2UgY29tZXMgZnJv
bSBwcmFjdGljZS4KPiA+IC0tLQo+ID4gIGFyY2gvcmlzY3YvYm9vdC9kdHMvc3BhY2VtaXQvazEt
YmFuYW5hcGktY202LWlvLmR0cyB8IDIgKy0KPiA+ICBhcmNoL3Jpc2N2L2Jvb3QvZHRzL3NwYWNl
bWl0L2sxLWJhbmFuYXBpLWYzLmR0cyAgICAgfCAyICstCj4gPiAgYXJjaC9yaXNjdi9ib290L2R0
cy9zcGFjZW1pdC9rMS1vcmFuZ2VwaS1ydjIuZHRzICAgIHwgMiArLQo+ID4gIDMgZmlsZXMgY2hh
bmdlZCwgMyBpbnNlcnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQo+ID4KPiA+IGRpZmYgLS1naXQg
YS9hcmNoL3Jpc2N2L2Jvb3QvZHRzL3NwYWNlbWl0L2sxLWJhbmFuYXBpLWNtNi1pby5kdHMgYi9h
cmNoL3Jpc2N2L2Jvb3QvZHRzL3NwYWNlbWl0L2sxLWJhbmFuYXBpLWNtNi1pby5kdHMKPiA+IGlu
ZGV4IDJjMmQ3OGFlZTk4YS4uMjNhMTMyM2RmMzBkIDEwMDY0NAo+ID4gLS0tIGEvYXJjaC9yaXNj
di9ib290L2R0cy9zcGFjZW1pdC9rMS1iYW5hbmFwaS1jbTYtaW8uZHRzCj4gPiArKysgYi9hcmNo
L3Jpc2N2L2Jvb3QvZHRzL3NwYWNlbWl0L2sxLWJhbmFuYXBpLWNtNi1pby5kdHMKPiA+IEBAIC0x
MDEsNyArMTAxLDcgQEAgZWVwcm9tQDU0IHsKPiA+ICAgICAgICAgICAgICAgY29tcGF0aWJsZSA9
ICJhdG1lbCwyNGMwOCI7Cj4gPiAgICAgICAgICAgICAgIHJlZyA9IDwweDU0PjsKPiA+ICAgICAg
ICAgICAgICAgdmNjLXN1cHBseSA9IDwmYnVjazNfMXY4PjsKPiA+IC0gICAgICAgICAgICAgcGFn
ZXNpemUgPSA8MTY+Owo+ID4gKyAgICAgICAgICAgICBwYWdlc2l6ZSA9IDw4PjsKPiA+ICAgICAg
ICAgICAgICAgc2l6ZSA9IDwxMDI0PjsKPiA+ICAgICAgIH07Cj4gPiAgfTsKPgo+IFRoZSBCYW5h
bmEgUGkgQ002IGhhcyB0d28gRUVQUk9NczogZWVwcm9tQDUwIG9uIHRoZSBjb3JlIGJvYXJkIGFu
ZAo+IGVlcHJvbUA1NCBvbiB0aGUgSU8gYm9hcmQuIEkgY2hlY2tlZCB0aGUgc2NoZW1hdGljLCB0
aGUgRUVQUk9NIG9uIHRoZQo+IGNvcmUgYm9hcmQgc2hvdWxkIGhhdmUgcGFnZXNpemUgPSA8OD4s
IHdoaWxlIHRoZSBFRVBST00gb24gdGhlIElPIGJvYXJkCj4gc2hvdWxkIGhhdmUgcGFnZXNpemUg
PSA8MTY+LiBNeSBhY3R1YWwgd3JpdGUvcmVhZCB0ZXN0cyBhbHNvIGNvbmZpcm1lZAo+IHRoaXMu
Cj4KPiBUaGVyZWZvcmUsIHRoZSBDTTYgY2hhbmdlIHNob3VsZCBiZWxvbmcgdG8gazEtYmFuYW5h
cGktY202LmR0c2ksIG5vdAo+IGsxLWJhbmFuYXBpLWNtNi1pby5kdHMuCj4KPiBCZXN0IHJlZ2Fy
ZHMsCj4gSnVuaHVpIExpdQoKVGhhbmtzIGZvciB5b3VyIHRlc3RpbmcgYW5kIGNvcnJlY3Rpbmcu
IEknbGwgZml4IHRoaXMgaW4gdGhlIG5leHQgcmV2aXNpb24uCgpCZXN0IHJlZ2FyZHMsClppeGlh
bgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgt
cmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDov
L2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
