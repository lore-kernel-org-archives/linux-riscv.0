Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6130D606A31A
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 19:29:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fumOe4QF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i9js5HMA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IQiFJdPY8U3mtapiiEPJzi6R1RbVgtgtJrPeT70kz4E=; b=fumOe4QFEJcCjlRvZA0HOg/Bcl
	PDLLTKgkhSfQadNmyfGUcxhBpULb2PYGGnd6R4+w8CG3iObn6oyzdg6rp1ZYWSPNUIaGqvZSC5b0v
	y6Rg/JLVMmAnlKeCTdeoZBPrGLwyvBfcXguF0wFonN0mP1L/T9mj7LJ0yVVJaOSmN4jgb2D1i3Xal
	BXrWLFkw/C1iEbthc01rsJzhw3dblp2WHIHEaQKxze+n4lNhRtnV01PUFzPpxtmdg5mU4ShYBQSR2
	vf9p9rpLn+YPg06juD/PX34431Iy+C5rm4m6zxMmEp+vaBytjrqpxcxqz6QO3W5OAOc+iDSbgQd10
	3H6GHJdQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTXO-00000009E7J-08m0;
	Tue, 01 Dec 2026 19:29:14 +0000
Received: from mail-ed1-x531.google.com ([2a00:1450:4864:20::531])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTXJ-00000009E5o-2zgs
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 19:29:12 +0000
Received: by mail-ed1-x531.google.com with SMTP id 4fb4d7f45d1cf-6ba2a448540so1704a12.0
        for <linux-riscv@lists.infradead.org>; Tue, 01 Dec 2026 11:29:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796153347; cv=none;
        d=google.com; s=arc-20260327;
        b=fhd8VKX5IZe5XNvC4nPPgu1aa5o/z9JS7t5Mm6f45OqoeJm/yai3l03KJE8f20O5Rl
         jm4oeovEqixK9oGmTptRS2+iH2sS1DVEpcoXKmw9IHpwN5C0j44h8TrpfOth9Nb1a5QX
         fZPZ2NH+J88EsTsM8a0tCLfF6JVNPhfeoOoHJITA3EZaiypciCbLjvIM282LQCp19WWm
         As+qyWzxryRiusozTfgTlph4z+j1Kra3pr9zZhp1udkdFqx/RWXoa4tm5HiCll7B9vTa
         DCBKGLyMir7cc/6Z/RrHDU8i85i4D61E1pdmSy4xbHTCQS7pkFS8pDBvoa+k9onRzuUn
         VYgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=d/xDY22x6Doe6qo8gFh7IfqqgueR1cYroUFE/zdKOB0=;
        fh=SPXAtDOOT2YdHV4DLHbz+gbemPju2cGP/a5Qm9d1Sgw=;
        b=nMM436nZeLIdAyzhh0w0HRgy9QHkryOo21ptldcWmdXI2cqjnln2Cgoa4rHbfKYzs2
         1NezHXqF8uJB1t7M6VIWZyy8PUm/vZFSFqWSGBu/Ceke97217Yhh+OSi99POFCTLE2oc
         bSIpO3Ig/5Q2LQfc4dGgpvxsk+1pgSkBfrxUnQ37hfVkbB5hmF0CHvzPH7z91EwnmhPQ
         H2gDuhUo+3lx0YdWkdqfTzLXZMyGAJz5MWUszKCKj4EUgdWoA72vptlgVoBzWWCRp3kq
         21iw3kfBrAQnw2EMOjUPDao2X+JC3s7VkxL2wDXE5vfZ8n6qtGb3dOt4dV4KBvNxXvYI
         zKuA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796153347; x=1796758147; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d/xDY22x6Doe6qo8gFh7IfqqgueR1cYroUFE/zdKOB0=;
        b=i9js5HMASBSG2mjnVi126I2sEzbO8cAW1q8r+ltKajae+qJuX2htwdqKiiQkOu4zv3
         TTz7uUG8h41pagvnZoOfqEg/qRYUHRVTH5WKbshx2wrLcdjNZO5xCeHaYqCfw+0OhwmN
         wPbS8PCNX5jIo2FQ7bfyfjVoRttXotj9+1OBzHoVVLNmr2k86CJs/I39j0MvC9WY1LCe
         KLjvO/eJj7yYHWjU2BejK6A756GRaEUCGQZDeeyiZz2jQVtcGbC2gVu3D21BrIhDEvVW
         DMdnlzTc8GnmWugrK3C7WqxkwUk8kVh55ZcwIPAuuBRsYncDugNV1UTqE1Wb1yPzCYhh
         S6VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796153347; x=1796758147;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d/xDY22x6Doe6qo8gFh7IfqqgueR1cYroUFE/zdKOB0=;
        b=j+nxPZwGKBYgNCKb2EyQ/yLlipUahkRkrXqKUbjUlIyg8bbg7aHpY2UpN+vZ+Rg/ZV
         0O3EdOo8iwF5IZNFB5qtsVxxR0z4raecs0qJhGDb/A08sl+maXkXrR2PazCbEV1zYhMk
         2lMMx8vB9zDc24vgo2LAII4Nj+Mr2k5MlYQvulqI6fEVfh5L98bupf9UkfmhOBV4TqGP
         bXYba/e5evgcRzwDvt665TEJKCFH9p5tnkcTFi6r5QkueFG0p3YDSoalRy5E5qi4vcZR
         aE69saJd6fo6i0b8jLwn1vbULSRYB3DRmcKmkAZIJ4WGikruZslF8NAPBVr70sB5OPaQ
         v9oA==
X-Forwarded-Encrypted: i=1; AL+hErER3sX1zXL7Zlg8e2zKPD9h9TvRnSF6tszqrw5DBVE5t/dO2PBTlZOJRVoGt7GWmRyWDv1EYcWZO/EKLg==@lists.infradead.org
X-Gm-Message-State: APuU4Z+Ep43W+utN05I5E0/XdFzzv1VKsJeYBn89G+mETQm6JcVapmr6
	69AaRNo/WMw4lQDZBPQlMI0GoQ5dq1KZLX1P+cCCr5eEr/cwzmL9lK2G4bITAavWTNzMS3W/hh8
	i20kYCXTpnaPUof/b4W5oMfq3CqyXYx/X5xl+5ujY
X-Gm-Gg: AZFdTZeL4YFMuOWOsAEuwlqp+44RKA8i1nL4OgtTPNnad6/WevtZ+OEmxVbmYwXtI3W
	n/HU1ygWOzc5dCIUfcB9g7Pzr7+JiWj+3Wnxf+oM20YtdArTFR/wMVqVnAEjLB6ELOFCtQcsNvh
	tl0/+uuVigpFTS5V2V0xGopVcRuYWMn/1T/jb1lv3m1ZCoZw+rsoRL0GMH52bDh35jULboP51J8
	oqNIw30xKYYFcZiaWohXY/a+Ue1bt2TV2Z9wrKdYhelvLdCTopRkOOA9nTu/g2J4j/50j4uZOL5
	+WMm09/JlJY/kJCv9qlK2lUlJ3TIvRtDAal0yEXvnSsdTAHCCCECHfMk3lsxu/b0/Enq2q0Mufl
	+Qs5WpKQkdkufTOXFnWdCSE+TOs4f6M74K/4pXRunTk3jdhiDeNeNS/Mknohljfc67Zb1CG0yrR
	xvWALDdrG/JB/P4C9vezZ+adD7aew=
X-Received: by 2002:aa7:d841:0:b0:6b5:65ef:440e with SMTP id
 4fb4d7f45d1cf-6ba6edd314dmr633772a12.12.1796153346015; Tue, 01 Dec 2026
 11:29:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261129202203.1183277-1-surenb@google.com> <cb268962-c353-4bb8-9f07-7569042a3342@kernel.org>
In-Reply-To: <cb268962-c353-4bb8-9f07-7569042a3342@kernel.org>
From: Suren Baghdasaryan <surenb@google.com>
Date: Tue, 1 Dec 2026 11:28:50 -0800
X-Gm-Features: Aa3M54rUQgmXSqlzzdQy3_By1AolAevrwMKQbYZJlwBZEBAnZOKt3EjOImQmDOc
Message-ID: <CAJuCfpGoBMP_+KyNHmgKWFJnah2_vcE3qAMmoVo3ZGyCcCakwg@mail.gmail.com>
Subject: Re: [RFC PATCH 0/2] mm: separate the fallback to mmap_lock from VM_FAULT_RETRY
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: akpm@linux-foundation.org, willy@infradead.org, ljs@kernel.org, 
	liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, jannh@google.com, 
	ziy@nvidia.com, baolin.wang@linux.alibaba.com, nico.pache@linux.dev, 
	ryan.roberts@arm.com, dev.jain@arm.com, baohua@kernel.org, 
	lance.yang@linux.dev, usama.arif@linux.dev, kas@kernel.org, 
	muchun.song@linux.dev, osalvador@suse.de, dave.hansen@linux.intel.com, 
	luto@kernel.org, peterz@infradead.org, linux@armlinux.org.uk, 
	catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
	chenhuacai@kernel.org, kernel@xen0n.name, maddy@linux.ibm.com, 
	mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, 
	ritesh.list@gmail.com, sshegde@linux.ibm.com, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	agordeev@linux.ibm.com, gerald.schaefer@linux.ibm.com, corbet@lwn.net, 
	skhan@linuxfoundation.org, rdunlap@infradead.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, 
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
	linux-doc@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_112910_218395_C33655E9 
X-CRM114-Status: GOOD (  15.98  )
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCBEZWMgMSwgMjAyNiBhdCAzOjA44oCvQU0gRGF2aWQgSGlsZGVuYnJhbmQgKEFybSkg
PGRhdmlkQGtlcm5lbC5vcmc+IHdyb3RlOgo+Cj4gT24gMTEvMjkvMjYgMjE6MjIsIFN1cmVuIEJh
Z2hkYXNhcnlhbiB3cm90ZToKPiA+IFZNX0ZBVUxUX1JFVFJZIGlzIHJldHVybmVkIGZyb20gdGhl
IHBhZ2UgZmF1bHQgcGF0aCBmb3IgdHdvIGRpZmZlcmVudAo+ID4gcmVhc29ucy4gIFVzdWFsbHkg
aXQgbWVhbnMgdGhhdCB0aGUgZmF1bHQgaGFuZGxlciBoYWQgdG8gZHJvcCBpdHMgbG9jaywKPiA+
IHR5cGljYWxseSB0byB3YWl0IGZvciBzb21ldGhpbmcsIGFuZCB0aGUgZmF1bHQgaGFzIHRvIGJl
IGhhbmRsZWQgYWdhaW4uCj4gPiBXaXRoIHBlci1WTUEgbG9ja3MgaXQgaXMgYWxzbyByZXR1cm5l
ZCB3aGVuIHRoZSBmYXVsdCBjYW4gbm90IGJlIGhhbmRsZWQKPiA+IHVuZGVyIHRoZSBwZXItVk1B
IGxvY2sgYXQgYWxsIGFuZCBoYXMgdG8gYmUgaGFuZGxlZCB1bmRlciBtbWFwX2xvY2suIFRoZQo+
ID4gYXJjaGl0ZWN0dXJlIGZhdWx0IGhhbmRsZXJzIGNhbiBub3QgdGVsbCB0aGVzZSB0d28gY2Fz
ZXMgYXBhcnQsIHNvIGV2ZXJ5Cj4gPiBWTV9GQVVMVF9SRVRSWSBmcm9tIGEgZmF1bHQgaGFuZGxl
ZCB1bmRlciB0aGUgcGVyLVZNQSBsb2NrIHJlc3VsdHMgaW4gYQo+ID4gcmV0cnkgdW5kZXIgbW1h
cF9sb2NrLgo+Cj4gSSB0aGluayBoYXZpbmcgYSBzZXBhcmF0ZSByZXR1cm4gdmFsdWUgbWFrZXMg
c2Vuc2UuCj4KPiBqdXN0IHdvbmRlcmluZywgd2hldGhlciBzb21ldGhpbmcgbGlrZQo+Cj4gVk1f
RkFVTFRfTkVFRF9NTV9MT0NLCj4KPiB3b3VsZCBiZSBjbGVhcmVyIHdoaWxlIHdlIGFyZSBhdCBp
dC4KCkknbSBvcGVuIHRvIHN1Z2dlc3Rpb25zLCBoZW5jZSBtYXJrZWQgaXQgYXMgUkZDLiBUbyBi
ZSBjbGVhciwgdGhpcyBpcwpub3QgdXJnZW50IG9yIGNyaXRpY2FsLiBJIGp1c3Qgd2FudGVkIHRv
IHBvc3QgaXQgZWFybHkgdG8gZ2V0IHNvbWUKZmVlZGJhY2suClRoYW5rcyEKCj4KPiAtLQo+IENo
ZWVycywKPgo+IERhdmlkCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpsaW51eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFk
ZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4
LXJpc2N2Cg==
