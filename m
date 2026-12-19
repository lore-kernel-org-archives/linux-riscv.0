Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 432AD606A32F
	for <linux-riscv@archiver.kernel.org>; Sat, 19 Dec 2026 14:26:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w5rDA4Al;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dt6hWV5i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=di+m0vVmKoxE+Ygr2afUPUPrVXMMdLaDWHqSlk8zktg=; b=w5rDA4Al7r/9VKIMjKMncKsGCo
	Wpdrws+S48KG7QumaO/jVi8Ob43dOVZ6feR8qX9OZOtK0eOwwUJGN/WHkz3yTe+m166fXiSkcsUSk
	Iy4DqwV1FDHXnpNLy1hDzJp1s0sCPyK0KxFZdIfZWBzxbfUUW35zPu6jxVjH0x92f5/Bsn0qCt4l4
	eSdDAsFoBNSzRjLzzeCDLZ2Uc3WANwaxWMJebzOG5lPEbHBKe9Af/I1jiFOSDA/58q5vYMkOQNZTc
	syLgMEf+sOO3TG5zyFK/1ytXuvcxpAmitvhSOXQ3XlgPGlXfvgSqxnv0YR/gzXhbysejtuZVmalVj
	a9R0IzHQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xevOY-00000004x9P-25Lt;
	Sat, 19 Dec 2026 14:26:46 +0000
Received: from mail-oa1-x2c.google.com ([2001:4860:4864:20::2c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xevOV-00000004x8T-2h6D
	for linux-riscv@lists.infradead.org;
	Sat, 19 Dec 2026 14:26:44 +0000
Received: by mail-oa1-x2c.google.com with SMTP id 586e51a60fabf-4877837890fso1701555fac.2
        for <linux-riscv@lists.infradead.org>; Sat, 19 Dec 2026 06:26:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797690402; cv=none;
        d=google.com; s=arc-20260327;
        b=HhQcARchVPJSWpLEJQ8onkBSH5K7TTAPUeLDY6mjd3iL1O+ufc2EeEVe2yfVBe2YEz
         Gj4AYf26t6CsLqVE68yTWSqsP0MuSCtkHzoB3egfKaFdc5g8vqDfC8C4p28eC12BfOkY
         oBKU0AYJhIW5l7pK7g6lj1GlllYdcfRNm4BCobhF4HAzon/eb1dWVMgctsxLCEPMNpLB
         /jXIT1E6X1a3em8h2o9wzdjGQw/zZJK0qCQQOpYNj0H5NUA9SPWy11tPklWKttqw5u0R
         R/izhA+SBByFfa731eerp4W4vMu5dVtXaHHZ9gUDuolLVgzfkOBKesOETIiaf6SmLr3E
         Oqyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dspkqYpy8wmCATkWWqGCkc6VYPpNUqhTm/VuTTTILWY=;
        fh=PNiXok2Tn8e+MoY0LWL9ZNanFNbQNiD+8dHw3b+b5+E=;
        b=PZv4wyzI/UkKFjqD+c1iZWgiWGbh3ZcjskL1ZGY/4E9lRnyr3BiihJI4eoTo4rokBC
         cN1lic77RV75K7y/FubfkoWfNE83MondLjbmP6LM/USqA01mHS5cXaPSReC8Rnu/l8Nh
         b5Gj5vfLmT+SH1Z2xlYJgrdn75VcZ0NmF2EQlb4NYOUZzzvn7TtEHqx6IOrR2vBbCom5
         MwZ4XWMY0F8A/sYYqXsf6VycgViw/2WMolcWHH4P+DK3Pps4sKXONCDqsW+mchtrUgvP
         TMkWgqgX3bLjThqWQWj32wIv8AwIBox63EOqtgry1cS+QQcKTeO0kIhfYWd8171iSzcJ
         qDNQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797690402; x=1798295202; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dspkqYpy8wmCATkWWqGCkc6VYPpNUqhTm/VuTTTILWY=;
        b=Dt6hWV5i+YJpDuDxsAvStjW4FRyuUegT8qvYLt7lmH/GxR2YZG7lrup9FcdBMswXb5
         4eDhXeWvrcuBM/r2RUHC/xy/cA7oZodjdSP+15QRKzb8i1iFVOCS0xv79zvR4Zg3jzIJ
         qboPimuhepOvLbjEjZJ7Au6iyp/+CWh/o1xzyLzpnPu0o5mfM0iD+lywGyCd3QtqdZYB
         LvUSBJbC0lppc1fpSCc8Lxb0udqQSuQ6gvuy4wZMLZhiyUk6vL1UJgLNpacEOOOFNIZn
         XnlF4/om1CwjdDoB9bLfgCAd99xKQQoeV+uGXlpwOow0LcIf2jkoLBFit8k4ptMwsNhA
         q5rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797690402; x=1798295202;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dspkqYpy8wmCATkWWqGCkc6VYPpNUqhTm/VuTTTILWY=;
        b=Atc2GtSpSoT5CkJ6SZs5ZDFtWeU8BCEfbelTOI/6VkWb6p443mqMcLxe5RcXOlQ5RQ
         lkGTUPfcUrusJCO+E0f3PQXkhLAmDa3t7fd1Q552Jm8UxpLTdWduaA/H0Ddy8UWhb3xv
         VlYeLqbRjvrlMBoSsDsc6zJc6zHj2h3BVybtoAYDHUNP845gFFGLL3xbUWprpr/Pxutr
         qY+Ow48+ZFD7vFfotkWcKvtZuc1ztKPR/x91mXlS2Zm98lgx3id01HAtqMvNBszRvNrF
         9xIecbogQkqJgCptMdY01EzdStZPBMTFasE1MauQF29aKBF7rDtmowwpNasDEdTbBUw2
         RkOg==
X-Forwarded-Encrypted: i=1; AL+hErG6CaAlVfHd2k4nunmv7W/KaGJxZKWFcU5E/BqJLmYweP7xydED0Ed1I147xmy2CnRQJyNKmO0/P/9kJw==@lists.infradead.org
X-Gm-Message-State: AB4q+uEJ4SF4fWPT9iWwq3qjOMalidBHfUNeuNFpdDoxzWkGVxa+O7Sn
	mr/LLennoAz8QWRCvabUytafiDBseHNekhvm4mgGMd8/KfoDJxjdd4OjM3mNRJ7lLTKom7jyeQj
	h2UpTpoyZjKVsASYiIxUi8fcp+l99YOw=
X-Gm-Gg: AZFdTZdooch6bykuojmbAn1YSoNPD6rAi4UqX+qW1wlqEff0KCccVPH1zGDob0GsnPb
	QRQIeiubXY6tMrunGv60IpWn8aWigZM31MXW6+A97blX/+wxUov2hq5pSI0cu99iNJGEvG6cbtx
	lpBAilCj7JhjRy+OnFFTOjKgmxkTJZOAVBpcoZOfUzZ5RYQViYBthXcLQfKyUxYzwmxLEUTVpOR
	9kXtBdQE0Ixia9uIVIOWa3ur5kXg/rE5AZ9TOD9XnTlFDlP1FCgV5hFL6ZujxymkWymD04+jWLb
	+UThkVRH3lT+ezvKSBILOIXwRvSzOV2VW6KjRXkW1JUGCZHlbuGjGiFbV5NDiyu0Ziz9+fLglCf
	n0k5+oB3zjFHtqc1Wiv8l8Dct9XzC3wQNdbGNdi+ecYznY8qc4oPQ0mA55mBq
X-Received: by 2002:a05:6809:20c:20b0:57e:78df:c210 with SMTP id
 5614622812f47-585429f24b7mr1014810b6e.29.1797690402145; Sat, 19 Dec 2026
 06:26:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1796862702.git.chris@chrisdown.name> <ac6cca360e06ffbe462ea94e26b8acd32bcef4e1.1796862702.git.chris@chrisdown.name>
In-Reply-To: <ac6cca360e06ffbe462ea94e26b8acd32bcef4e1.1796862702.git.chris@chrisdown.name>
From: Andrei Vagin <avagin@gmail.com>
Date: Sat, 19 Dec 2026 06:26:27 -0800
X-Gm-Features: Aa3M54oF53VOT94qogUKbY8b1PyMaclSa4TflS0HHn0lBwsuB_TVCv24L1K6SAs
Message-ID: <CANaxB-wLb6LLNz6rhTRVdr6bSVCNX6uxfyzsydOqyQ_MA-jLMA@mail.gmail.com>
Subject: Re: [PATCH v4 4/4] mm/mseal: add no_mseal_sys_mappings boot parameter
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Jeff Xu <jeffxu@google.com>, David Hildenbrand <david@kernel.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Kees Cook <kees@kernel.org>, Alexander Mikhalitsyn <alexander@mihalicyn.com>, Shuah Khan <shuah@kernel.org>, 
	Oleg Nesterov <oleg@redhat.com>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, 
	Andy Lutomirski <luto@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Huacai Chen <chenhuacai@kernel.org>, 
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, 
	Alexander Gordeev <agordeev@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>, 
	Sven Schnelle <svens@linux.ibm.com>, Vincenzo Frascino <vincenzo.frascino@arm.com>, 
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
	"Serge E. Hallyn" <serge@hallyn.com>, Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-mm@kvack.org, linux-hardening@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-security-module@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	loongarch@lists.linux.dev, linux-riscv@lists.infradead.org, 
	linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org, 
	kernel-team@meta.com, sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_062643_692900_3C10F523 
X-CRM114-Status: GOOD (  25.08  )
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
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCBEZWMgOSwgMjAyNiBhdCA0OjMz4oCvUE0gQ2hyaXMgRG93biA8Y2hyaXNAY2hyaXNk
b3duLm5hbWU+IHdyb3RlOgo+Cj4gQ09ORklHX01TRUFMX1NZU1RFTV9NQVBQSU5HUyBzZWFscyBl
YWNoIHByb2Nlc3MnIHN5c3RlbSBtYXBwaW5ncywgc3VjaAo+IGFzIHRoZSB2RFNPLCB3aGVuIHRo
ZXkgYXJlIGNyZWF0ZWQuIFRoZXNlIGFyZSByZWFkLW9ubHkgb3IgZXhlY3V0ZS1vbmx5Cj4gbWFw
cGluZ3Mgd2hpY2ggZXZlcnkgcHJvY2VzcyB0cnVzdHMsIHNvIHNlYWxpbmcgdGhlbSBtZWFucyB0
aGF0IGEgbWVtb3J5Cj4gY29ycnVwdGlvbiBidWcgd2hpY2ggY2FuIHBhc3MgYSBiYWQgcG9pbnRl
ciB0byBtcHJvdGVjdCgpLCBtcmVtYXAoKSBvcgo+IG11bm1hcCgpIGNhbid0IGJlIHVzZWQgdG8g
bWFrZSB0aGVtIHdyaXRhYmxlLCBvciB0byBtb3ZlIG9yIHJlcGxhY2UKPiB0aGVtLgo+Cj4gSG93
ZXZlciwgc2VhbGluZyBjYW4gb25seSBiZSBjaG9zZW4gYXQgYnVpbGQgdGltZSwgYW5kIGl0IGJy
ZWFrcwo+IHNvZnR3YXJlIHdoaWNoIG1vdmVzIG9yIG1vZGlmaWVzIHRoZXNlIG1hcHBpbmdzLiBU
aGlzIGlzIG5vdCBpZGVhbCwKPiBzaW5jZSBob3N0cyB3aGljaCB3YW50IHNlYWxpbmcgYW5kIGhv
c3RzIHdoaWNoIHJ1biBzdWNoIHNvZnR3YXJlIHRoZW4KPiBjYW4ndCBzaGFyZSBhIGtlcm5lbC4K
Pgo+IEZvciBleGFtcGxlLCBhdCBNZXRhLCB3ZSBidWlsZCBzZWFsaW5nIGludG8gdGhlIGtlcm5l
bCBmb3Igb3VyIFZNIGhvc3RzLAo+IGFuZCB3ZSdkIGxpa2UgaXQgb24gYXMgbXVjaCBvZiB0aGUg
cmVzdCBvZiB0aGUgZmxlZXQgYXMgcG9zc2libGUuIFRoZQo+IHByb2JsZW0gaXMgdGhhdCB0aGUg
cmVzdCBvZiB0aGUgZmxlZXQgYWxzbyBydW5zIHRoaW5ncyB3aGljaCBpdCBicmVha3MuCj4gQXMg
b25lIGV4YW1wbGUgYW1vbmcgbWFueSwgUmV2ZXJpZSAod2hpY2ggb3VyIGRldGVybWluaXN0aWMg
ZXhlY3V0aW9uCj4gdG9vbCwgSGVybWl0LCBpcyBidWlsdCBvbikgcGF0Y2hlcyB0aGUgdkRTTyBv
ZiB0aGUgcHJvY2Vzc2VzIGl0IHRyYWNlcwo+IGJ5IGluamVjdGluZyBhbiBtcHJvdGVjdCgpIFsw
XS4gU28gcmlnaHQgbm93IHRoZSBob3N0cyB3aGljaCB3YW50Cj4gc2VhbGluZyBuZWVkIHRoZWly
IG93biBrZXJuZWwgaW1hZ2UsIGFuZCB0aGlzIG9wdGlvbiBpcyBvbmUgb2YgdGhlCj4gdGhpbmdz
IHdoaWNoIGZvcmNlcyB0aGF0Lgo+Cj4gU28sIHRvIGltcHJvdmUgdGhpcywgbGV0J3MgYWRkIG5v
X21zZWFsX3N5c19tYXBwaW5ncy4gVGhhdCB3YXkgb25lCj4ga2VybmVsIGNhbiBiZSBidWlsdCB3
aXRoIENPTkZJR19NU0VBTF9TWVNURU1fTUFQUElOR1M9eSwga2VlcCBzZWFsaW5nIG9uCj4gYnkg
ZGVmYXVsdCwgYW5kIHR1cm4gaXQgb2ZmIG9ubHkgb24gdGhlIGhvc3RzIHdoaWNoIG5lZWQgaXQu
IEtlcm5lbHMKPiBidWlsdCB3aXRob3V0IHRoZSBvcHRpb24gYXJlIHVuY2hhbmdlZC4KPgo+IFNp
bmNlIHNlYWxpbmcgY2FuIG5vdyBiZSB0dXJuZWQgb2ZmIGF0IGJvb3QsIE1TRUFMX1NZU1RFTV9N
QVBQSU5HUyBhbHNvCj4gbm8gbG9uZ2VyIG5lZWRzIHRvIGRlcGVuZCBvbiAhQ0hFQ0tQT0lOVF9S
RVNUT1JFLiBUaGUgb3B0aW9uIGlzIG9mZiBieQo+IGRlZmF1bHQgYW5kIGFscmVhZHkgZG9jdW1l
bnRzIHRoYXQgaXQgYnJlYWtzIENSSVUsIHNvIGxldCdzIGRyb3AgdGhlCj4gZGVwZW5kZW5jeS4g
Rm9yIHRoZSBzYW1lIHJlYXNvbiwgdGhlIGRvY3VtZW50YXRpb24gbm8gbG9uZ2VyIG5lZWRzIHRv
Cj4gc2F5IHRoYXQgaXQgY2FuJ3QgYmUgZW5hYmxlZCB1bml2ZXJzYWxseS4KCklmIENPTkZJR19N
U0VBTF9TWVNURU1fTUFQUElOR1M9eSBkZWZhdWx0cyB0byBlbmFibGVkIGF0IGJvb3QgKHdpdGgg
b25seQphbiBvcHQtb3V0IHZpYSBub19tc2VhbF9zeXNfbWFwcGluZ3MpLCBtYWpvciBkaXN0cmli
dXRpb25zIHdpbGwgbm90IGJlCmFibGUgdG8gZW5hYmxlIGl0IGluIHRoZWlyIGtlcm5lbHMsIGJl
Y2F1c2UgdGhleSBjYW4ndCBicmVhayBleGlzdGluZwp1c2Vyc3BhY2UgdG9vbHMgKENSSVUsIGdW
aXNvciwgVU1MLCByciwgZXRjLikuCgpJIHRoaW5rIHlvdSBuZWVkIHRvIGFkZCBhbm90aGVyIGNv
bmZpZyBvcHRpb24gdG8gc3BlY2lmeSB3aGV0aGVyIHN5c21hcApzZWFsaW5nIGlzIGVuYWJsZWQg
b3IgZGlzYWJsZWQgYnkgZGVmYXVsdC4gVGhlIGRlZmF1bHQgdmFsdWUgb2YgdGhpcwpvcHRpb24g
c2hvdWxkIGJlICduJy4gSW4gdGhhdCBjYXNlLCB3ZSBjb3VsZCBldmVuIGNoYW5nZSB0aGUgZGVm
YXVsdCBmb3IKQ09ORklHX01TRUFMX1NZU1RFTV9NQVBQSU5HUyB0byB5IG9yIHJlbW92ZSBpdCBj
b21wbGV0ZWx5LgoKbm9fbXNlYWxfc3lzX21hcHBpbmcgc2hvdWxkIGJlIGNvbnZlcnRlZCB0byBh
IGJvb2xlYW4gb3B0aW9uCm1zZWFsX3N5c19tYXBwaW5nPVt5bl0uCgpUaGFua3MsCkFuZHJlaQoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlz
Y3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xp
c3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
