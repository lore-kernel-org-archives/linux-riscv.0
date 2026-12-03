Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF6E0606A330
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 05:58:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FdakuHlF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=gE4m5CZo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XkGHdmo2V7SC1OJyTskqeYS68BAIk+2oKesxk6ppLcY=; b=FdakuHlF1mTMGEbZ1jjY/fhYTC
	bBzZzYAD/irz1CB1B+YkrC5TBIKvjuFpV7AHJg4wehdB1dJpv/PPtUfFB6Qidux+XeN0SEL4zfBoh
	xQoNdy6ng5kyW6Oqtjru4Q75FgrpMuygu8KC7YOexwbv/Dhx1a8sVOtZzzpzPiT6z1eIWLleAqnIV
	6ZqjLGJEt/qNlCW9CI0OhBAqqWkQ4wde67GHz2h8jzr/CFb7pVSSXUrMBPtOsEJJb/oxmETkznlIN
	MaWmyxejVzcu1Ou2SbDcBvUig6fARKka2Lo9fOFHyYjOtuUipcm0SC6N6BrM5Joi4Jd12OVbs88Sw
	qopFM08A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYzph-0000000Ddlq-3NDn;
	Thu, 03 Dec 2026 05:58:17 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYzpe-0000000DdlJ-2905
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 05:58:17 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so107585355e9.2
        for <linux-riscv@lists.infradead.org>; Wed, 02 Dec 2026 21:58:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796277492; cv=none;
        d=google.com; s=arc-20260327;
        b=YT0KABE4kaw7zC49g6A6/O8/n2yCfd8mpjUKfABz7lpXklWNaBs31G2VEd/KLIJVoG
         IHKCe9Z1WVwnRoBSBdCrGO6WOIAaTpQ3m6RYSWAn1EDJNOFGhg9LdfD9UWmRalD+mZD5
         j05PahtpBFVedzmvT2UY7h05Me6493ie7/HKTK4qG3j51M90Ss4S/Z/wtIcDgx19c7lj
         Zv/hk0Wi3f3PsOOJlbdfoPHPxq2h1+CdwN1ZimdJ1iKAnl50UmbuaZy0YLQ0n8HxwzJN
         o6egG3vZQl3BpuF7xFqee4/1MeSf5HWeLr5YvrnyTrJ2RyOJIPiAnKn9t6VqGcsTHlCr
         YYfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pkJiJ7A1L0ln0kwZMbxTIQ7rjaOi9gry0MVHXS8EWf8=;
        fh=vs9d59Muj6qefAkS7MREYWoNE9YawGNhIkTHgfN9c+s=;
        b=oAP5cpDNpFJdlMyfTFTVvJ+6lvxLaZvV9rT/L4h1hOraqiHz1G76PoGvwJQ+cj2XsR
         HCDJSSUARtbgXGYAElOzOMPbPm/0crEFqLwcm3hsmgsEDvCu4WHJsUUSb3rlLkTNvqaP
         iZaY7rph7lR5uXtks4Lc71EHaVHUmw2486Bhhj0a6OrLDpjeEn0OjK2JkrFeAHK7WSQL
         1CAn9nUD3AdbDTUQspE6erhXdhr3WRmN17KGvg4bwh/lHlG4bZYHR//GiY4RIV6bN5ER
         cWxSurT7h7XzrD9JLIWsYwSA8wtKglk/UM51lvvpj6+ukFl2BJ+H5NmFEHjhsibaJJNz
         d9YA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796277492; x=1796882292; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pkJiJ7A1L0ln0kwZMbxTIQ7rjaOi9gry0MVHXS8EWf8=;
        b=gE4m5CZo6fQQRKX7qsCWNQvnv0Re0aOFalG1kLWKIHo7Mkaua8SAUkcWzqO9TZNPUx
         KtNlfz6i0nxYzyC6XL22+W0pjMqQCV/GahFyB0Y5VQNMDggXTeS/GDSN68sqg+r4BF4V
         BMcNdR87K2AtaYPRzoaPSSqdAdsB3Neg4vZziJYwZysZKWtWY1S/nm4BXmIQf5Su8opV
         EkNPdgNj5gYNnEnxgv8U22KNltwBe1SxF5ZUAy1fFhCly8PvRz6F/vFxWMO59d7PITdJ
         53n/FDYET4ZrmlRd6J73UQGGgZohSp0pKldny2KunepdSBIoqnBpV/02RXrHfnDM7ARg
         HZGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796277492; x=1796882292;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pkJiJ7A1L0ln0kwZMbxTIQ7rjaOi9gry0MVHXS8EWf8=;
        b=mhHEjQyvj+bsCACAWttINT4nOMEHBhwaL5AJoKQUUVU/7QC9cP4yvYAdR/Yd8WuSvQ
         2jU4G7W9KuwQRO5OGaptL1CqB2On59L2r4ZI/fdqA7fWJJDuLCnR7amyoaUhn97ACxbE
         AsOeD8Hx1Kf2XaXZOYV6wxGGepC8xovdWEqfkNJoj6UYvnVVzdyL3zUbWzbX1e7t1Kaq
         bnVbUVFyYHQHnZLfH+mG3nUS91DLwGPfiCK5pXZncN0Q+Y4+VhnkykzK5aOdJy8wvujv
         xUFvf1isq/QD1oybsUVn0OtjK/4qldZ8gkZpe9srvS5cPRKUYpiO9qotaDmdpG2gqAEs
         rrpg==
X-Forwarded-Encrypted: i=1; AL+hErEUBVO0+TuKzK0APE/vv2nX/9kfpYlZozoauDJWBN2gfwzqj6SPZeu8ZC/cvD48T+i+gAiYsR3KeDWW8A==@lists.infradead.org
X-Gm-Message-State: APuU4Z/YLU5LJtNBD6Kt65xSerRxK51tsHK2r1XYNH/Fzw2zKf8joW0J
	qDP3SH4Cfn2i7OOVAJS4/CYFymuMt5cC2OV/Vapztj0lyIRizpuSuAHTnJ4nXftvw8KGB21EQxJ
	8Dyl6BWmXBEP4TWVPUEnyxSBBl/opEiGt+jhudHfFCA==
X-Gm-Gg: AZFdTZeypI2+CqtAHfZR+3GsLvzhKjpsP2A0pUUgdgT24036jIcsw20nDsFKRF0aPD1
	vQQQXQdE+NqVVslCjVWb4ZFdvZxLxfBjquNFuzHUAtCWQpTuwIJAHan5KhsBfMSvoaGOWnVqpse
	2luzUaMNfk6osrcv37ThttXJnosMlmfEBTiZ+c0wsfvvIugMt6RUGbnhzxHx2hwihAYu21xfh9d
	Mmc7+Z7uS3A5vgenOAd8CIbeeiFj/ZG8xGTfz3IX4LzJUKq+2gx+3urSxHVy7LGbgomcwc8TDfw
	lkODb+B/6DuCQ3gbc4xvtCYai7gIFdtz2Riumdt9x3y5ILa51DZKDxjzoh2+khp/QeimoktLmFW
	w9yg6ArjXLcDgbDGIIQNiKBHRgOdPd5yJUuO1STPicwdMVsmW2U9V7g9hoOsDlgDhwz6ab9dVlC
	/YPDPIIvR0TgZ3rTFHi5BwnnZUsJ2crcZWU2/cmAmpdwc+WNgE50FEFwY=
X-Received: by 2002:a05:600c:638e:b0:4bb:6c5e:b006 with SMTP id
 5b1f17b1804b1-4bb887e265fmr794460805e9.3.1796277492076; Wed, 02 Dec 2026
 21:58:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202114905.1357-2-zhangzhanpeng.jasper@bytedance.com>
In-Reply-To: <20261202114905.1357-2-zhangzhanpeng.jasper@bytedance.com>
From: Anup Patel <anup@brainfault.org>
Date: Thu, 3 Dec 2026 11:28:00 +0530
X-Gm-Features: Aa3M54pJRqWJrjVTbxoCeczmFxPYPZcKiXYnWTJOG45xCGpZmtpcWZ0EfNcg2O8
Message-ID: <CAAhSdy3TNzj83ENiMFzx59yvrucXQE4uAAc=QKbMbLq0DxeDQQ@mail.gmail.com>
Subject: Re: [PATCH] irqchip/riscv-imsic: Fix vector lifetime during IRQ migration
To: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_215815_870099_A2350185 
X-CRM114-Status: GOOD (  15.96  )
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCBEZWMgMiwgMjAyNiBhdCA1OjE54oCvUE0gWmhhbnBlbmcgWmhhbmcKPHpoYW5nemhh
bnBlbmcuamFzcGVyQGJ5dGVkYW5jZS5jb20+IHdyb3RlOgo+Cj4gV2hlbiBmaW8gcnVucyBpbiBh
IGd1ZXN0IHdpdGggb3ZlcnN1YnNjcmliZWQgdkNQVXMgYW5kIGEgVkZJTwo+IHBhc3N0aHJvdWdo
IGRldmljZSwgdGhlIGhvc3QgY2FuIHBhbmljIG9uIGEgTlVMTCBwb2ludGVyIGRlcmVmZXJlbmNl
IGluCj4gaXJxX2Nhbl9tb3ZlX2luX3Byb2Nlc3NfY29udGV4dCgpIGR1ZSB0byBhIHJhY2UgYmV0
d2VlbiBJUlEtZG9tYWluCj4gdGVhcmRvd24gYW5kIElNU0lDIHZlY3RvciBtb3ZlIGNvbXBsZXRp
b24uCj4KPiBUZWFyZG93biBjYW4gZnJlZSB0aGUgSVJRIGRlc2NyaXB0b3IgYW5kIHJlbGVhc2Ug
dGhlIGRlc3RpbmF0aW9uIHZlY3Rvcgo+IHdoaWxlIHRoZSBvbGQgQ1BVIHN0aWxsIGhhcyBhIG1v
dmUgdG8gY29tcGxldGUuIFRoZSBvbGQgQ1BVIGNhbiB0aGVuCj4gbG9vayB1cCBhbiBJUlEgbnVt
YmVyIHdpdGggbm8gZGVzY3JpcHRvciBvciBmb3J3YXJkIGEgcGVuZGluZyBNU0kgdG8gYQo+IHZl
Y3RvciB0aGF0IGFub3RoZXIgSVJRIGhhcyBhbHJlYWR5IHRha2VuIG92ZXIuCj4KPiBTYXZlIHRo
ZSB0ZW1wb3JhcnkgTVNJIElEIHdoZW4gc2V0dGluZyBhZmZpbml0eSBzbyBtb3ZlIGNvbXBsZXRp
b24gY2FuCj4gdXNlIGl0IHdpdGhvdXQgbG9va2luZyB1cCBpcnFfZGF0YS4gRHVyaW5nIHRlYXJk
b3duLCB2YWxpZGF0ZSBhbmQKPiBjYW5jZWwgdGhlIG1vdmUgdW5kZXIgdGhlIG9sZCBDUFUncyBs
b2NrLiBDbGVhciB0aGUgcmV0aXJpbmcgdmVjdG9ycycKPiBlbmFibGUgYW5kIHBlbmRpbmcgYml0
cyBiZWZvcmUgcmV0dXJuaW5nIHRoZWlyIElEcyB0byB0aGUgbWF0cml4Lgo+IENsZWFyIHRoZSB0
ZW1wb3JhcnkgcGVuZGluZyBiaXQgaWYgbm8gb3RoZXIgSVJRIG9yIG1vdmUgdXNlcyB0aGF0IElE
Lgo+Cj4gV2FpdCBmb3IgdGhlIG9ubGluZSB2ZWN0b3Igb3duZXJzIGJlZm9yZSByZXR1cm5pbmcg
ZnJvbSB0aGUgSVJRLWRvbWFpbgo+IGZyZWUgY2FsbGJhY2suIFRoaXMgYWxzbyBsZXRzIGFueSBj
aGFpbmVkIGhhbmRsZXIgdGhhdCBoYXMgcmVhZCB0aGUgb2xkCj4gSVJRIG51bWJlciBmaW5pc2gg
ZGlzcGF0Y2hpbmcgaXQgYmVmb3JlIHRoZSBJUlEgY29yZSBjYW4gcmV1c2UgdGhlCj4gbnVtYmVy
LiBPZmZsaW5lIENQVXMgZmluaXNoIGNsZWFudXAgd2hlbiB0aGV5IGNvbWUgb25saW5lLgo+Cj4g
RHVyaW5nIENQVSBvZmZsaW5pbmcsIGNvbXBsZXRlIHRoZSBtb3ZlIG9uIHRoZSBvdXRnb2luZyBD
UFUgYmVmb3JlCj4gY2xlYXJpbmcgdGhlIHJldmVyc2UgbGluayBzbyBwZW5kaW5nIE1TSXMgY2Fu
IHJlYWNoIHRoZSBhY3RpdmUgdmVjdG9yLgoKQ2xlYXJseSBiYXNlZCBvbiB0aGUgYWJvdmUgY29t
bWl0IGRlc2NyaXB0aW9uLCBtdWx0aXBsZSBjaGFuZ2VzCmFyZSBiZWluZyBkb25lIGluIGEgc2lu
Z2xlIHBhdGNoIHdpdGhvdXQgY2xlYXIgZXhwbGFuYXRpb24gYWJvdXQKZXhhY3RseSB3aHkgZWFj
aCBjaGFuZ2UgaXMgcmVxdWlyZWQuCgpUaGUgY29tbWl0IGRlc2NyaXB0aW9uIGFsc28gZG9lcyBu
b3QgZXhwbGFpbiB0aGUgZmFpbHVyZSBzY2VuYXJpbwppbiBkZXRhaWwuCgpCcmVhayBkb3duIHRo
aXMgcGF0Y2ggaW50byBzbWFsbCBpbmNyZW1lbnRhbCBwYXRjaGVzIHdpdGhvdXQKYnJlYWtpbmcg
Z2l0IGJpc2VjdGFiaWxpdHkgd2hlcmUgY29tbWl0IGRlc2NyaXB0aW9uIG9mIGVhY2gKcGF0Y2gg
Y2xlYXJseSBleHBsYWluaW5nIHdoeSB0aGUgaXMgY2hhbmdlIHJlcXVpcmVkLiBUaGUKY292ZXIt
bGV0dGVyIHNob3VsZCBjbGVhcmx5IGV4cGxhaW4gdGhlIGZhaWx1cmUgc2NlbmFyaW8gdGhhdAp5
b3UgYXJlIHRyeWluZyB0byBhZGRyZXNzLgoKUmVnYXJkcywKQW51cAoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGluZyBsaXN0
CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5v
cmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
