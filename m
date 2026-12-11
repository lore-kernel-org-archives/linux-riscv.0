Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EED6B606A31D
	for <linux-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 03:23:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GNVvxTh2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=PTtuexfC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rT4JmMqFtp9NI4i4KFdTcpHtyUqWutNc2g82NmrzVeg=; b=GNVvxTh2Ysn4BaPf6V6y95NrMo
	sjJwrtd1gMW/k9Nnl+ciJkJUtYS64Ppyf4J0Jw6adwxlohgvXDawCSja8y1NcQ2Aii1XLI67IUADr
	JvTwFz6+G9/NtOOGJjsZeZBjIUH9OqQKpU+AetIjz/+c5SFbfZ6kA5UOeAUK1aCEiBL9cU8VoBSA0
	TPmopV9IWpsn7+KZJZIg3BLra6LW8vBd7Os3C236nlvDh4s8P8Sxw/WoL1W9hX/y6lK78mFabaVJ4
	u+fJVVY5zBGTxtxzCHOs7k48RbCGrhqwNCVvCx/OAVQgpA3hhPC/WSsEGNSknOkhMWgs3JKzKEosJ
	43AICKZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbrEG-0000000HB9W-1WCF;
	Fri, 11 Dec 2026 03:23:28 +0000
Received: from mail-oo1-xc2a.google.com ([2607:f8b0:4864:20::c2a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbrED-0000000HB8y-0rC0
	for linux-riscv@lists.infradead.org;
	Fri, 11 Dec 2026 03:23:27 +0000
Received: by mail-oo1-xc2a.google.com with SMTP id 006d021491bc7-70b875f6f13so450249eaf.0
        for <linux-riscv@lists.infradead.org>; Thu, 10 Dec 2026 19:23:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796959404; cv=none;
        d=google.com; s=arc-20260327;
        b=B8Z8uGP9LzPpDhIZke64FTQThM9CEK/LxTK+/TveKX6DctacWsimnhult8sHKbgSGa
         /dZGmUQOn9qWgY2YWI0IQbf++S5QskxTBL//kw6KIGk7d7LhOEbu0ZNfu+0ngDED8Cyw
         6f547G/4Lpz6jnR0BTgSvOG3IDHBjTkxfY4KEQH4MBddGFLjCSyopD6zQQ0BFt7qhmL7
         RB55R2vpgWdar5Z0HN+6cZvEDfC32fOCBANW5F3/iwpuq3sdw9ITyEvWkLtHSd1bXngI
         Mfgj33+bgIEnVLpgVnt9IQxqBaQnMI+TElZezM2pYl5Gs6bwKXERVLO9Cc5GZDttcGOo
         zn+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=937HmHsyHmzaNqPBnVDAX3jaag/s19s3L+Iz9Tvc7K4=;
        fh=WheiU09uuQnduziBxJ56csT989YsXImwkfb14THsnmE=;
        b=gpWF87lylMzsc4au4Zm1f3oiZ2o4nwG6xbIytJ68zBb56SatCRD4SG/gGlsuzmv4m4
         nm0ddYU1O28tZfYJ82xCE3J4jO3rVm22d6QG1lwUHQGB8g4R+KDa6fG4+m0JDUxiWYuw
         MzrKqRwD+l5Hg1yLOvns91KvINBPCktE27SKO2RKPfJb/Pyh3d0IM7rk71NYCPZb+NE3
         HJujIf3FYgdqU65BbwhrDTFY5u1Yi6MWWTqafA+l/47smWIwVE6RENWh5qid2UJGczxv
         y2ieLXiJSzJfVXQsoflKksMZyDHNK0fz/FVDaaDhgFc2qhc3pCnozqqu/63FDQCMIdZb
         LLKg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796959404; x=1797564204; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=937HmHsyHmzaNqPBnVDAX3jaag/s19s3L+Iz9Tvc7K4=;
        b=PTtuexfCXwl+dtc0Wnud84HFZ7IFWODhrmRkFzCaIjwG0M0/Ga8myeOIE7MJP0Cu5D
         uWDhdbuXqIUViHRw4Y6XLvAMuj2cDaBQrriLX4bKRzI4GdVf+8ohQZ3GdLmmAzdp5lig
         FSAyw1JHDSiGxUQVDTzm0+MX3PL1eBDvWksewtOBe+2Db8IZdv70ML6JhPEUy+8OmqlS
         u2FR6lNRWwbH8P95ZNVsPwjeSV/trX2sgPsu0CmDbQYpxWT5XLGY11uyJVmAw4/u+AgG
         bmKK22YctiIcnU1FML8oF8gcuEMbllICVTwfKuxMuIxJTE3gfW6s6v3KutHUiYe/SWMF
         Lswg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796959404; x=1797564204;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=937HmHsyHmzaNqPBnVDAX3jaag/s19s3L+Iz9Tvc7K4=;
        b=PcWNXOG4hepvvlu6l3ai5LnDUbkQi817tEa4sexwzoRBPaVk3yRQiz2BChxzUU4aJt
         ebtnm17GW+oTHLCI6ze6240feeyZakQLCTmmIfdRetx+W3LMW+NbRDQ/X4FOCwl2ZFeI
         4u+oG8AE9MrmH2c8TGCB2rW8Mu+Wy2Id2WxP6sIUygcjFBezrxpUOrhrpPmv3TgRnOyH
         FIQ3zoXCqJ/xcyfpumnRErYgd/jBejkmEtsGkpSAm013o7A0j69wuaPFs55n6TAbnZaT
         M1WYSUC/llpm6yY4YQGNCMut3chiiqOFvU2ptZJyZwI3KBHcu8uoO/st+Q01/DjgeVB4
         e8xw==
X-Forwarded-Encrypted: i=1; AL+hErF3R3kkHs6A7xBAtFmYuDH1FcziSo8410crWREDuLYGa9U1Epygq/nqiBRuwaQQxGqzzVsJ/RLJJFOccQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z+JULJMZ6GcZdDax7VMWEnKes3mkjL02Ylw2q/cpEVF2uAkbrpV
	hJWK4Vh9yPSIaJuNzcPoUOL5wfrDuJVYVU/yA+nHuGJXZzPVK5ta8TiU389/zfXMNkamM2wBfZO
	tUbGjuxWAgF4deTiGH0HaBhQbY98wWnQo1xxOux2SqA==
X-Gm-Gg: AZFdTZdN47EY0iBzTh/MD70Z0G1ASnDnCEstcIFE8/LcLIzeSTrr5X5dck0BavDarUk
	7V/iFB3MMYWu6FwT/na7j3JvAXEAlt59+QNzOl4Aap8Z9npgK8+gZNmYMUjqRa4gh3BV+zki8wh
	+ADOvlxi4bVaDU2fiTDYCcbUpdPknJd43PiUdfFbvbN+oaFvrPJkeAgod/sXEqjSH/Q9XZSebBb
	vq7eHSGNkoOEyea+SSe8T7xf4XJVKYvf6ltarm83sutPnUmJhuO05CLPr914bmcpXBPZvNmeTFw
	5ZayC8WoeoohgWRPjL6BCn5UpyOv8t727S9w9tQSROCe9Mk6I4JaKWaTwKutZd3NkPnZ0YJtCs5
	peMrBro6RN/wOevB/kPh9EgjXzqD8Gs6EdR4ijcr8Re51/HlDrE49HMU4hTaT
X-Received: by 2002:a05:6820:209:b0:71b:8a74:fc30 with SMTP id
 006d021491bc7-71c4cfe0db8mr857246eaf.89.1796959403744; Thu, 10 Dec 2026
 19:23:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAJh9TS+k9P7bpa5gW+XV_da6JvA6TOGFJEdmsEmAULNAiZTBaQ@mail.gmail.com>
 <CAJh9TSJWr8eLG=9_UjwdOqwUqfsCxaAJb8NUUJ9NKjnmPcLSPA@mail.gmail.com>
 <CAPx+jO9x304geo422e6PGNGPNsgSPAKcqUUyX244jOwy7fNw3w@mail.gmail.com>
 <CAJh9TSK0CJPWGFQYFcWmA4TqcZuDTdrmOduBzZHVgSQVomCZeg@mail.gmail.com> <CAPx+jO89BqvJuoYUddKvbgsuOeJEft5cFp8HnS=04-Y6uASi3g@mail.gmail.com>
In-Reply-To: <CAPx+jO89BqvJuoYUddKvbgsuOeJEft5cFp8HnS=04-Y6uASi3g@mail.gmail.com>
From: Jimmy Ho <jimmy.ho@sifive.com>
Date: Fri, 11 Dec 2026 11:23:12 +0800
X-Gm-Features: Aa3M54pFeY_cDYeeZR5D_D1RLteUDwWW0tv6Ef-pdGyrGVJYf5vd5Nw9L7UDuAg
Message-ID: <CAJh9TSKsMf7FGkCvX9riuLWHo+uqLpg_1Z5aX5spE+euLz3USw@mail.gmail.com>
Subject: Re: RISC-V genpd race in OSI mode (genpd domain power_off vs firmware
 suspend call)
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: linux-pm@vger.kernel.org, linux-riscv@lists.infradead.org, 
	Anup Patel <anup@brainfault.org>, rafael@kernel.org, daniel.lezcano@linaro.org, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Samuel Holland <samuel.holland@sifive.com>, Nick Hu <nick.hu@sifive.com>, 
	ulfh@kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_192325_279094_FB286B7C 
X-CRM114-Status: GOOD (  46.79  )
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SSdtIGNvbmZ1c2VkIGFib3V0ICJ0aGUgRlcga25vd3MgYWJvdXQgdGhpcyBhbmQgc2hvdWxkIHBy
ZXZlbnQgdGhlIGluaXRpYWwKY29yZSBmcm9tIGJlaW5nIHN1c3BlbmRlZC4iCkNhbiB5b3UgZ2l2
ZSBtZSBhbiBleGFtcGxlIG9mIGhvdyB0aGUgRlcgY2FuIHByZXZlbnQgdGhhdD8Kc3lzdGVtIHN1
c3BlbmQgaXMgaXNzdWVkIGluIGxpbnV4LCBob3cgY2FuIGZ3IGtub3cgImNvcmUxIHdha2V1cCAt
Pgpjb3JlMSBoYXJ0IHN1c3BlbmQgaXMgaGFwcGVuIGFmdGVyICBjb3JlMCBpc3N1aW5nIHN5c3Rl
bSBzdXNwZW5kIgplLmcuCnRoZSBjYXNlIHdpbGwgbm90IGNhdXNlIHJhY2UgY29uZGl0aW9uIDog
Y29yZTAgaXNzdWUgc3lzdGVtIHN1c3BlbmQgLT4KY29yZTEgd2FrZSB1cCAtPiBjb3JlMCBmdyBk
ZXRlY3QgY29yZTEgd2FrZXVwIGFuZCByZWplY3QgY29yZTAgc3lzdGVtCnN1c3BlbmQKcmFjZSBj
b25kaXRpb24gY2FzZTogIGNvcmUwIGlzc3VlIHN5c3RlbSBzdXNwZW5kIC0+IGNvcmUxIHdha2Ug
dXAgLT4KY29yZTEgaGFydCBzdXNwZW5kIGFsdGhvdWdoIHN5c3RlbSBsZXZlbCBnZW5wZCByZW1h
aW5pbmcgb24gLT4gY29yZTAKZncgZG9uJ3Qga25vdyB0aGVyZSBpcyBhIGNvcmUgd2FrZXVwIGFu
ZCBzdXNwZW5kIGFmdGVyIGNvcmUwIGlzc3VlCnN5c3RlbSBzdXNwZW5kCktpbmQgcmVnYXJkcwoK
T24gVHVlLCBPY3QgMjAsIDIwMjYgYXQgNjozOOKAr1BNIFVsZiBIYW5zc29uCjx1bGYuaGFuc3Nv
bkBvc3MucXVhbGNvbW0uY29tPiB3cm90ZToKPgo+IE9uIE1vbiwgQXVnIDMxLCAyMDI2IGF0IDM6
NTPigK9BTSBKaW1teSBIbyA8amltbXkuaG9Ac2lmaXZlLmNvbT4gd3JvdGU6Cj4gPgo+ID4gSWYg
SSB1bmRlcnN0YW5kIGNvcnJlY3RseSwgeW91IGFyZSByZWZlcnJpbmcgdG8gYSBtZWNoYW5pc20g
c2ltaWxhciB0bwo+ID4gcHNjaV92YWxpZGF0ZV9zdGF0ZV9jb29yZGluYXRpb24gaW4gUFNDSS4K
PiA+IEhvd2V2ZXIsIHRoZXJlIGlzIGEgdGltZSB3aW5kb3cgYmV0d2VlbiB0aGUgZ2VucGQgY2Fs
bGluZyB0aGUKPiA+IHBvd2VyX29mZiBjYWxsYmFjayBhbmQgdGhlIGFjdHVhbCBleGVjdXRpb24g
b2YKPiA+IHBzY2lfdmFsaWRhdGVfc3RhdGVfY29vcmRpbmF0aW9uLgo+ID4gRHVyaW5nIHRoaXMg
d2luZG93LCBhbm90aGVyIGNvcmUgY291bGQgd2FrZSB1cCwgZW50ZXIgTGludXgsIHR1cm4gdGhl
Cj4gPiBjbHVzdGVyIGdlbnBkIGJhY2sgb24sCj4gPiBhbmQgY29tcGxldGUgaXRzIG93biBzdXNw
ZW5kIHNlcXVlbmNlIGJlZm9yZSB0aGUgaW5pdGlhbCBjb3JlIGZpbmlzaGVzCj4gPiBzdXNwZW5k
aW5nLgo+ID4gQ29uc2VxdWVudGx5LCB0aGUgaW5pdGlhbCBjb3JlIHJlbWFpbnMgdW5hd2FyZSB0
aGF0IGFub3RoZXIgY29yZSBoYWQKPiA+IHdva2VuIHVwIGR1cmluZyB0aGF0IGludGVydmFsLgo+
Cj4gUmlnaHQuIFN0aWxsLCB0aGUgRlcga25vd3MgYWJvdXQgdGhpcyBhbmQgc2hvdWxkIHByZXZl
bnQgdGhlIGluaXRpYWwKPiBjb3JlIGZyb20gYmVpbmcgc3VzcGVuZGVkLiBJbnN0ZWFkIHRoZSBG
VyBzaG91bGQgcmV0dXJuIGFuIGVycm9yIGNvZGUKPiBmb3IgdGhlc2Ugc2l0dWF0aW9ucy4KPgo+
IEtpbmQgcmVnYXJkcwo+IFVmZmUKPgo+ID4KPiA+IEJlc3QgcmVnYXJkcwo+ID4gSmltbXkgSG8K
PiA+Cj4gPiBPbiBGcmksIEF1ZyAyOCwgMjAyNiBhdCA4OjU14oCvUE0gVWxmIEhhbnNzb24KPiA+
IDx1bGYuaGFuc3NvbkBvc3MucXVhbGNvbW0uY29tPiB3cm90ZToKPiA+ID4KPiA+ID4gT24gRnJp
LCBBdWcgMjgsIDIwMjYgYXQgNzowM+KAr0FNIEppbW15IEhvIDxqaW1teS5ob0BzaWZpdmUuY29t
PiB3cm90ZToKPiA+ID4gPgo+ID4gPiA+IFJlc2VuZGluZyB0aGlzIGZvbGxvdy11cCB0byBVbGbi
gJlzIGN1cnJlbnQgYWRkcmVzcwo+ID4gPiA+Cj4gPiA+ID4gT24gRnJpLCBBdWcgMjgsIDIwMjYg
YXQgMTI6NTbigK9QTSBKaW1teSBIbyA8amltbXkuaG9Ac2lmaXZlLmNvbT4gd3JvdGU6Cj4gPiA+
ID4gPgo+ID4gPiA+ID4gSGkgbGludXgtcG0sCj4gPiA+ID4gPgo+ID4gPiA+ID4gV2UgaGl0IGEg
cmFjZSBjb25kaXRpb24gaW52b2x2aW5nIGdlbnBkJ3MgQ1BVIFBNIGRvbWFpbiAoT1NJLW1vZGUK
PiA+ID4gPiA+IGhpZXJhcmNoaWNhbCBjcHVpZGxlLCBzaW1pbGFyIHRvIHRoZSBBUk0gUFNDSSBP
U0kgbW9kZWwpIG9uIGEgUklTQy1WCj4gPiA+ID4gPiBwbGF0Zm9ybSwgYW5kIHdvdWxkIGxpa2Ug
dG8gZ2V0IHlvdXIgb3BpbmlvbiBvbiB3aGV0aGVyIHRoaXMgaXMgYQo+ID4gPiA+ID4gZ2VucGQt
bGV2ZWwgaXNzdWUgYW5kIHdoYXQgdGhlIHByZWZlcnJlZCBnZW5lcmljIGZpeCB3b3VsZCBsb29r
IGxpa2UuCj4gPiA+ID4gPgo+ID4gPiA+ID4gQmFja2dyb3VuZAo+ID4gPiA+ID4gLS0tLS0tLS0t
LQo+ID4gPiA+ID4gT2JzZXJ2ZWQgdGhpcyBpc3N1ZSBvbiBxZW11IHBsYXRmb3JtCj4gPiA+ID4g
PiBPbiBvdXIgU29DLCBkcml2ZXJzL2lycWNoaXAvaXJxLXJpc2N2LWFwbGljLW1haW4uYyByZWdp
c3RlcnMgYSBnZW5wZAo+ID4gPiA+ID4gbm90aWZpZXIgdG8gc2F2ZS9yZXN0b3JlIHRoZSBTLW1v
ZGUgQVBMSUMgY29udGV4dDoKPiA+ID4gPiA+Cj4gPiA+ID4gPiAgIGFwbGljX25vdGlmaWVyKCkK
PiA+ID4gPiA+ICAgICBHRU5QRF9OT1RJRllfUFJFX09GRiAtPiBhcGxpY19zYXZlKCkKPiA+ID4g
PiA+ICAgICBHRU5QRF9OT1RJRllfT04gICAgICAtPiBhcGxpY19yZXN0b3JlKCkKPiA+ID4gPiA+
Cj4gPiA+ID4gPiBDUFVzIGFyZSBhdHRhY2hlZCB0byB0aGlzIGdlbnBkIHZpYSBkdF9pZGxlX2F0
dGFjaF9jcHUoKSAoYXMgaW4KPiA+ID4gPiA+IGRyaXZlcnMvY3B1aWRsZS9jcHVpZGxlLXJpc2N2
LXNiaS5jLCBtaXJyb3JpbmcgY3B1aWRsZS1wc2NpLmMpLiBXaGVuCj4gPiA+ID4gPiB0aGUgbGFz
dCBDUFUgaW4gdGhlIGRvbWFpbiBnb2VzIGlkbGUsIGdlbnBkX3Bvd2VyX29mZigpIGRlY2lkZXMg
dGhlCj4gPiA+ID4gPiBkb21haW4gY2FuIGJlIHR1cm5lZCBvZmYgKGJhc2VkIG9uIHRoZSAibm90
X3N1c3BlbmRlZCIgY291bnQgY29tcHV0ZWQKPiA+ID4gPiA+IHVuZGVyIGdlbnBkX2xvY2spLiBX
aGVuIHRoZSBmaXJzdCBDUFUKPiA+ID4gPiA+IHJlc3VtZXMsIGdlbnBkX3Bvd2VyX29uKCkgZGVj
aWRlcyB0byB0dXJuIHRoZSBkb21haW4gYmFjayBvbiBhbmQgZmlyZXMKPiA+ID4gPiA+IEdFTlBE
X05PVElGWV9PTiwgd2hpY2ggdHJpZ2dlcnMgYXBsaWNfcmVzdG9yZSgpLgo+ID4gPiA+ID4KPiA+
ID4gPiA+IEhvd2V2ZXIsIHRoZSBhY3R1YWwgU0JJIEhTTSBzdXNwZW5kIGNhbGwgKHJpc2N2X3Ni
aV9oYXJ0X3N1c3BlbmQoKSwKPiA+ID4gPiA+IHNpbWlsYXIgdG8gYSBQU0NJIENQVV9TVVNQRU5E
IGNhbGwpIGlzICpub3QqIGlzc3VlZCBpbnNpZGUKPiA+ID4gPiA+IGdlbnBkX2xvY2suIGdlbnBk
J3MgcG93ZXJfb2ZmKCkgY2FsbGJhY2sgb25seSByZWNvcmRzIHdoaWNoIGRvbWFpbgo+ID4gPiA+
ID4gaWRsZSBzdGF0ZSB3YXMgc2VsZWN0ZWQ7IHRoZSByZWFsIGZpcm13YXJlIHN1c3BlbmQgY2Fs
bCBoYXBwZW5zIGxhdGVyLAo+ID4gPiA+ID4gYXN5bmNocm9ub3VzbHksIG9uIGVhY2ggQ1BVJ3Mg
b3duIGNwdWlkbGUgZW50ZXIgcGF0aAo+ID4gPiA+ID4gKF9fc2JpX2VudGVyX2RvbWFpbl9pZGxl
X3N0YXRlKCkpLgo+ID4gPiA+ID4KPiA+ID4gPiA+IFRoZSByYWNlCj4gPiA+ID4gPiAtLS0tLS0t
LQo+ID4gPiA+ID4gQmVjYXVzZSBvZiB0aGlzIGdhcCBiZXR3ZWVuICJnZW5wZCdzIHNvZnR3YXJl
IGRlY2lzaW9uIHRoYXQgdGhpcyBDUFUKPiA+ID4gPiA+IGlzIGxhc3QtbWFuIC8gZmlyc3QtbWFu
IiBhbmQgInRoZSBDUFUgYWN0dWFsbHkgaXNzdWluZyB0aGUgZmlybXdhcmUKPiA+ID4gPiA+IHN1
c3BlbmQvcmVzdW1lIGNhbGwiLCB3ZSBvYnNlcnZlZCB0aGUgZm9sbG93aW5nIHNlcXVlbmNlCj4g
PiA+ID4gPgo+ID4gPiA+ID4gMS4gQ1BVMCByZXF1ZXN0cyBhIHN5c3RlbSBkb21haW4tbGV2ZWwg
cG93ZXItZ2F0ZSAoZGVlcCBzbGVlcCwgdGVhcnMgZG93biB0aGUKPiA+ID4gPiA+ICAgIHNoYXJl
ZCBTLW1vZGUgQVBMSUMgY29udGV4dCkgYW5kIGhhbmRzIG9mZiB0byBmaXJtd2FyZS4KPiA+ID4g
PiA+IDIuIEJlZm9yZSBDUFUwJ3MgcmVxdWVzdCBpcyBwaHlzaWNhbGx5IGNvbXBsZXRlZCwgQ1BV
MSB3YWtlcyB1cCwKPiA+ID4gPiA+ICAgIGdlbnBkX3Bvd2VyX29uKCkgcnVucywgR0VOUERfTk9U
SUZZX09OIGZpcmVzLCBhcGxpY19yZXN0b3JlKCkgcnVucy4KPiA+ID4gPiA+IDMuIENQVTEgZ29l
cyBpZGxlIGFnYWluLCBidXQgdGhpcyB0aW1lIHN5c3RlbSBkb21haW4tbGV2ZWwgZ2VucGQgcmVq
ZWN0Cj4gPiA+ID4gPiAgICByZXF1ZXN0LCBzbyBpdCBmYWxsYmFjayB0byBjb3JlIGxldmVsIHBv
d2VyLWdhdGUKPiA+ID4gPiA+IDQuIENQVTAncyBvcmlnaW5hbCBzeXN0ZW0gZGVlcCBwb3dlci1n
YXRlIHJlcXVlc3QgZXZlbnR1YWxseSBjb21wbGV0ZXMgYXQgdGhlCj4gPiA+ID4gPiAgICBmaXJt
d2FyZSBsZXZlbCAtLSBwaHlzaWNhbGx5IGNvbGxhcHNpbmcgdGhlIHN5c3RlbSBkb21haW4sIGlu
Y2x1ZGluZyB0aGUKPiA+ID4gPiA+ICAgIFMtbW9kZSBBUExJQyBjb250ZXh0LCBzYXZlZCBlYXJs
aWVyIGJ5IGFwbGljX3NhdmUoKQo+ID4gPiA+ID4gNS4gQ1BVMCB3YWtlcyB1cCAoZS5nLiBVQVJU
IGludGVycnVwdCksIGVudGVycyBMaW51eCwgYnV0IHN5c3RlbSBnZW5wZCdzCj4gPiA+ID4gPiAg
ICBzb2Z0d2FyZSBzdGF0ZSBzdGlsbCBzYXlzIHRoZSBkb21haW4gaXMgIm9uIiAoZnJvbSBzdGVw
IDIpLCBzbyBzeXN0ZW0gZG9tYWluCj4gPiA+ID4gPiAgICBHRU5QRF9OT1RJRllfT04gd2lsbCBu
b3QgYmUgZmlyZWQgYWdhaW4gYW5kIGFwbGljX3Jlc3RvcmUoKSB3aWxsIG5vdCBiZQo+ID4gPiA+
ID4gICAgY2FsbGVkCj4gPiA+ID4gPgo+ID4gPiA+ID4gVGhpcyBsb29rcyBzdHJ1Y3R1cmFsbHkg
aWRlbnRpY2FsIHRvIHRoZSByYWNlIFRGLUEncyBQU0NJIE9TLWluaXRpYXRlZAo+ID4gPiA+ID4g
bW9kZSBkb2N1bWVudGF0aW9uIGRlc2NyaWJlczoKPiA+ID4gPiA+IGh0dHBzOi8vdHJ1c3RlZGZp
cm13YXJlLWEucmVhZHRoZWRvY3MuaW8vZW4vbGF0ZXN0L2Rlc2lnbl9kb2N1bWVudHMvcHNjaV9v
c2lfbW9kZS5odG1sI3JhY2VzLWluLW9zLWluaXRpYXRlZC1tb2RlCj4gPiA+ID4gPgo+ID4gPiA+
ID4KPiA+ID4gPiA+ICAgIkluIE9TLWluaXRpYXRlZCBtb2RlLCB0aGVyZSBhcmUgcmFjZSB3aW5k
b3dzIHdoZXJlIHRoZSBPUydzIHZpZXcKPiA+ID4gPiA+ICAgYW5kIGltcGxlbWVudGF0aW9uJ3Mg
dmlldyBvZiB0aGUgc3lzdGVtJ3Mgc3RhdGUgZGlmZmVyLi4uIHRoZSBPUwo+ID4gPiA+ID4gICBt
aWdodCByZXF1ZXN0IGEgcG93ZXJkb3duIHN0YXRlIGZvciBhIG5vZGUgZnJvbSBvbmUgY29yZSwg
d2hpbGUgYXQKPiA+ID4gPiA+ICAgdGhlIHNhbWUgdGltZSwgdGhlIGltcGxlbWVudGF0aW9uIG9i
c2VydmVzIHRoYXQgYW5vdGhlciBjb3JlIGluCj4gPiA+ID4gPiAgIHRoYXQgbm9kZSBpcyBwb3dl
cmluZyB1cC4iCj4gPiA+ID4gPgo+ID4gPiA+ID4gVEYtQSdzIGFuc3dlciBpcyB0byByZXF1aXJl
IHRoZSBPUyB0byBlbmNvZGUgYSAibGFzdF9hdF9wd3JsdmwiIGZpZWxkCj4gPiA+ID4gPiBpbnRv
IHRoZSBTdGF0ZUlEIHBhc3NlZCB0byBDUFVfU1VTUEVORCwgd2hpY2ggZmlybXdhcmUgdmFsaWRh
dGVzCj4gPiA+ID4gPiBhZ2FpbnN0IGl0cyBvd24gdmlldyBvZiBzeXN0ZW0gc3RhdGUgYmVmb3Jl
IGhvbm9yaW5nIGEgcG93ZXJkb3duCj4gPiA+ID4gPiByZXF1ZXN0LiBXZSBjb3VsZCBub3QgZmlu
ZCBhbnkgY29kZSBpbiBjdXJyZW50IG1haW5saW5lIExpbnV4Cj4gPiA+ID4gPiAoY3B1aWRsZS1w
c2NpLmMgb3IgZ2VuZXJpYyBjcHVpZGxlL2dlbnBkIGNvZGUpIHRoYXQgYWN0dWFsbHkgY29tcHV0
ZXMKPiA+ID4gPiA+IGFuZCBlbmNvZGVzIHRoaXMgZmllbGQgZHluYW1pY2FsbHkgcGVyIHN1c3Bl
bmQgY2FsbCwgc28gYXMgZmFyIGFzIHdlCj4gPiA+ID4gPiBjYW4gdGVsbCB0aGlzIHJhY2UgaXMg
dW5oYW5kbGVkIGdlbmVyaWNhbGx5IHRvZGF5LCBvbiBib3RoIGFybS9wc2NpCj4gPiA+ID4gPiBh
bmQgcmlzY3Yvc2JpIGJhY2tlbmRzLgo+ID4gPiA+ID4KPiA+ID4gPiA+IE9wdGlvbnMgd2UgY29u
c2lkZXJlZAo+ID4gPiA+ID4gLS0tLS0tLS0tLS0tLS0tLS0tLS0tLQo+ID4gPiA+ID4gMS4gSW1w
bGVtZW50IHNvbWV0aGluZyBsaWtlIFBTQ0kncyBsYXN0X2F0X3B3cmx2bCBnZW5lcmljYWxseTog
ZXhwb3NlCj4gPiA+ID4gPiAgICBnZW5wZCdzIGFscmVhZHktY29tcHV0ZWQgImFtIEkgdGhlIGxh
c3QgQ1BVIGluIHRoaXMgZG9tYWluIgo+ID4gPiA+ID4gICAgaW5mb3JtYXRpb24gdGhyb3VnaCB0
aGUgcG93ZXJfb2ZmKCkgY2FsbGJhY2sgQVBJLCBzbwo+ID4gPiA+ID4gICAgYmFja2VuZHMgY2Fu
IHBhc3MgaXQgZG93biB0byBmaXJtd2FyZSwgYW5kIGhhdmUgZmlybXdhcmUgdmFsaWRhdGUvCj4g
PiA+ID4gPiAgICByZWplY3Qgc3RhbGUgcmVxdWVzdHMuCj4gPiA+ID4gPiAgICAtIFBybzogbWF0
Y2hlcyB0aGUgZG9jdW1lbnRlZCBQU0NJIE9TSSBhcHByb2FjaC4KPiA+ID4gPiA+ICAgIC0gQ29u
OiBXZSBkb24ndCBrbm93IGhvdyB0byBzZXQgdGhpcyBmbGFnIHByb3Blcmx5IGluIGEgZ2VuZXJp
YyB3YXkuCj4gPiA+ID4gPiAgICAgIGxhc3RfYXRfcHdybHZsIGlzIG9ubHkgbWVhbmluZ2Z1bCBv
biByaXNjdi9hcm0sIHNvIHdlIGNhbid0IGp1c3QKPiA+ID4gPiA+ICAgICAgYWRkIGl0IHRvIGdl
bnBkJ3MgZ2VuZXJpYyBjb2RlIHBhdGguIGdlbnBkIGFsc28gZG9lc24ndCBrZWVwIGEKPiA+ID4g
PiA+ICAgICAgY291bnRlciBvZiBob3cgbWFueSBDUFVzIGluIGEgZG9tYWluIGFyZSBzdGlsbCBh
bGl2ZSwgc28gdGhlcmUncwo+ID4gPiA+ID4gICAgICBubyBleGlzdGluZyBzdGF0ZSBpbiBnZW5w
ZCdzIHBvd2VyX29mZigpIGNhbGxiYWNrIHdlIGNvdWxkIHJlYWQKPiA+ID4gPiA+ICAgICAgdG8g
ZGVyaXZlIHRoZSBmbGFnLiBPbmUgaWRlYSB3b3VsZCBiZSB0byB3YWxrIHRoZSBnZW5wZCBoaWVy
YXJjaHkKPiA+ID4gPiA+ICAgICAgZnJvbSB3aXRoaW4gdGhlIHBvd2VyX29mZigpIGNhbGxiYWNr
IGFuZCBjaGVjayB0aGUgcnVudGltZV9zdGF0dXMKPiA+ID4gPiA+ICAgICAgb2YgZWFjaCBDUFUg
ZGV2aWNlIGluIHRoZSBzYW1lIGRvbWFpbiAoZ2VucGQgZG9tYWlucyBhbHJlYWR5IGNhcnJ5Cj4g
PiA+ID4gPiAgICAgIGEgQ1BVIG1hc2ssIGFuZCBnZXRfY3B1X2RldmljZSgpIGNhbiBiZSB1c2Vk
IHRvIGxvb2sgdXAgdGhlCj4gPiA+ID4gPiAgICAgIGNvcnJlc3BvbmRpbmcgQ1BVIGRldmljZSkK
PiA+ID4gPiA+Cj4gPiA+ID4gPiAyLiBEbyB0aGUgcG93ZXItZG9tYWluIGNvbnRyb2wgZGlyZWN0
bHkgZnJvbSB0aGUgcG93ZXJfb2ZmKCkvcG93ZXJfb24oKQo+ID4gPiA+ID4gICAgZ2VucGQgY2Fs
bGJhY2tzIChlLmcuIGhhdmUgdGhlbSBwb2tlIHRoZSBTb0MncyBwb3dlciBjb250cm9sbGVyCj4g
PiA+ID4gPiAgICByZWdpc3RlcnMgdmlhIGFuIFNCSSBjYWxsLCBpbnN0ZWFkIG9mIHJlbHlpbmcg
b24gZWFjaCBDUFUncyBvd24KPiA+ID4gPiA+ICAgIGlkbGUtZW50cnkgcGF0aCB0byB0cmlnZ2Vy
IHRoZSBkZWVwZXN0IHN0YXRlKS4KPiA+ID4gPiA+ICAgIGl0IGNyZWF0ZXMgdHdvIGluZGVwZW5k
ZW50IGRyaXZlciB0aGF0IHdpbGwgdG91Y2ggcG93ZXIgY29udHJvbGxlcgo+ID4gPiA+ID4gICAg
KG9wZW5zYmkgdnMgbGludXgpCj4gPiA+ID4gPgo+ID4gPiA+ID4gMy4gSGF2ZSBlYWNoIENQVSBw
YXNzIGEgbW9ub3RvbmljYWxseSBpbmNyZWFzaW5nIHNlcXVlbmNlIG51bWJlcgo+ID4gPiA+ID4g
ICAgYWxvbmdzaWRlIGl0cyBzdXNwZW5kIHJlcXVlc3QgdG8gZmlybXdhcmUsIGFuZCBoYXZlIGZp
cm13YXJlCj4gPiA+ID4gPiAgICBpdHNlbGYgZGV0ZWN0IGFuZCByZWplY3QvZG93bmdyYWRlIGEg
ZGVlcCBwb3dlci1kb3duIHJlcXVlc3QgaWYgYQo+ID4gPiA+ID4gICAgKm5ld2VyKiBzZXF1ZW5j
ZSBudW1iZXIgZnJvbSBhIHNoYWxsb3dlciAoaS5lLiAic29tZSBDUFUgYmVjYW1lCj4gPiA+ID4g
PiAgICBhY3RpdmUgYWdhaW4iKSByZXF1ZXN0IGhhcyBiZWVuIG9ic2VydmVkIGZvciB0aGUgc2Ft
ZSBkb21haW4gc2luY2UuCj4gPiA+ID4gPiAgICBUaGlzIGlzIGEgZmlybXdhcmUtc2lkZSBzdGFs
ZW5lc3MgY2hlY2ssIGVudGlyZWx5IGJlbG93IHRoZSBTQkkKPiA+ID4gPiA+ICAgIGNhbGwgYm91
bmRhcnkKPiA+ID4gPiA+ICAgIHRoaXMgc2VxIG51bWJlciBjYW4gYmUgbWFpbnRhaW5lZCBpbiBn
ZW5kcGQgZ2VuZXJpYyBjb2RlCj4gPiA+ID4gPiAgICBvciByaXNjdiBwb3dlcl9vZmYoKSBjYWxs
YmFjaywgd2hlcmUgZG8geW91IHN1Z2dlc3QgdGhpcyB0byBiZQo+ID4gPiA+ID4gICAgYWRkZWQ/
Cj4gPiA+ID4gPgo+ID4gPiA+ID4gRG8geW91IGhhdmUgYW55IHN1Z2dlc3Rpb24gdG8gc29sdmlu
ZyB0aGlzIGlzc3VlPwo+ID4gPiA+ID4gVGhhbmtzLAo+ID4gPiA+ID4gSmltbXkgSG8KPiA+ID4K
PiA+ID4gVGhlIHByb2JsZW0gc2VlbXMgdmVyeSBzaW1pbGFyIHRvIHRoZSByYWNlIGNvbmRpdGlv
biB3ZSBoYXZlIGZvciB0aGUKPiA+ID4gUFNDSSBPU0kgbW9kZS4gVGhpcyByYWNlIGNvbmRpdGlv
biBuZWVkcyB0byBiZSBtYW5hZ2VkIGluIHRoZSBGVy4KPiA+ID4KPiA+ID4gSWYgdGhlIGxhc3Qg
Q1BVIGluIGEgY2x1c3RlciBpcyBhYm91dCB0byBlbnRlciBpZGxlLCB0aGUgRlcgc2ltcGx5Cj4g
PiA+IG5lZWRzIHRvIGFib3J0IHRoZSByZXF1ZXN0IGZvciBpdCwgaWYgdGhlcmUgaXMgYW5vdGhl
ciBDUFUgaW4gdGhlIHNhbWUKPiA+ID4gY2x1c3RlciB0aGF0IGlzIGFib3V0IHRvIHdha2UgdXAu
Cj4gPiA+Cj4gPiA+IEtpbmQgcmVnYXJkcwo+ID4gPiBVZmZlCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGlu
dXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
