Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20FE3606A31C
	for <linux-riscv@archiver.kernel.org>; Sun, 29 Nov 2026 05:22:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ABaVMA5Y;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=LQe+5F0U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+YFvJRykYLsK4diTIgnyNfv8FaeWwwgKpKomLOusFTo=; b=ABaVMA5Ybw1o92mi8SuRa7JMIq
	+ZJ2/kSBgedZd4/FtCteJ2DPKYBfKh2vsm1av2pbBdC7d9CsHRMiEfvdVIwLaVvWfBEI3YmkmXsZT
	vDNgoLKY1LnFlYS7nEKCcXtpL0AaHiDWaEYSMkWq4w8iURVF1v5WowbMsdarMCiEP1LkEWBj7eFIH
	TKpfSp1mIXgs3pEsMimUvsGRNO934hsdFqZbcEVXr/nxYu9dlp/qHqI/5PJj/+ZRFC088+meswP7h
	L+iK7d8340S5/8LaHQuI7IMtfucJqk19wQ2StQ4QsMXBcnwpVG1mkop+xp9c3ACxG/uSOq8tE2fFI
	McfEzQIQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXXMY-00000001arJ-3nr8;
	Sun, 29 Nov 2026 05:22:10 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXXMV-00000001aqN-1MxW
	for linux-riscv@lists.infradead.org;
	Sun, 29 Nov 2026 05:22:09 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso115397905e9.1
        for <linux-riscv@lists.infradead.org>; Sat, 28 Nov 2026 21:22:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795929725; cv=none;
        d=google.com; s=arc-20260327;
        b=U6uvj5qZwZ5EgmnqmEowSGBEPOd8AYTNJMq7VfqviWnIhfcq9d8GGEowB5xqNCCcO7
         G7FpDUmCNJwfASLmtv0cGDZBP89gendKj1dDr3023JgvqQx1fYr/XUG2xnKs2ot8i/Lu
         59zQl/jI0rDg76QK8Q1lJFnA9CTLiWkjG5l/Cvk1xvVk3DlHgyRlbJDS0a1n4za/AOi6
         FR5XtD/1itn12TUAj7ljYlowL9AqocC9oD1yaDxFGGJoKotzj2JTdvVDDreZDL3LBCIg
         Lix8FbKa5uN2DDQZ0n3++Il4seHMTrE2PoyRjM1V8H+kxU0ENrE/hgHoH7An4Wc7PVuQ
         Y/DA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ca7M54+LgHshmEDLUkHGMbyRBHFh/g0Gh/T0KKq2WR4=;
        fh=evtrm/W5HK8CuwuflyiQh524gM9z+VDG3fjoG+Prlcg=;
        b=ZT3ZMj9lGYAATZiPpLm4TyUGD+obwhvREszqAKPau6PO0MX0qFvsgCmw+IB3HlM/1B
         rQZ6qbHf/JaDw0/CrjRUAccEgAlPMfLl2jqWi1Z7XUsG482Q8lHBr4UQfQW5f0GHeDYI
         Nbzyv1rsARnEveC3xu1UeBA04mwpJT2KEyAWO0eMKPLO7RU64YurxM9icSgjeAY+4+P2
         R+yis3qs2iXXRrDC8HPetedh83hJEPHPsKWbieE+epc3TvHjKJqLlYDAe54j9FwfQ++o
         6uFcXL9hxCtU2AH2TXnM711VK9RH+iTRU1r5KaShjgmRXezRKxYSqvG0+IQOTbNt6AaY
         nwCQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1795929725; x=1796534525; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ca7M54+LgHshmEDLUkHGMbyRBHFh/g0Gh/T0KKq2WR4=;
        b=LQe+5F0U3uh0Z+IyT7Lq6dGpCUfDGJgU8VuJUgpOb6l/8Stq4UE+nDVRhLQU+CimGh
         s9zpJUWPOH+w4GNMS66xE3kX7pugRj/4gdm3lBwVN53I7aRfUViJNiBTtnjheKBAVVqT
         kCecBWwieng3MWrFtDiaPUyWgN9214LcAxecvmahlxnNkPuvFGYJi99hdiGGfU1XjDrp
         vXrWcCAUXcFD2owq9U+CjHKRlycIdEoefgFrFbrI36beNTDvtDI0OvsJGzl6dfr3XoSo
         u9Zu05C+2FFwwx3tTonrmuh0cL+kdWKZ46WUQhd8PU/ftcjM5VfrbTCgDhph5E8LiQVR
         A2NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795929725; x=1796534525;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ca7M54+LgHshmEDLUkHGMbyRBHFh/g0Gh/T0KKq2WR4=;
        b=y4gaE3OrRhT/0AdjoTpO6YooCalIzDRtWqJlYOuazqtERmv51ebvPwsUcvj377ZI3H
         ard+C2V68fMV9WnwyKHGZbgf9D3LA1i+jmEbP+GwnKhgsmnopyEOd+n6TPb+qTYq9tOj
         TrlXaNUW9WUgO7ZCad7SkPJLuK68828ZlhGlLJhaF12CFf/ofzw/RNSBe9P28/rmyAU6
         YOMxi3HLMQTadl/MyOJcldiv7E2KaZ35OSS4T+I6J+E0XNWMAv2VSjKYMi0ugqN+Q1iu
         3XbfpqRl4mK7kho+NoxSEiH7a7GmmeGsGv22+WDul6vnnwKlgR6MJ4hfHxguKmaYvoUk
         hc5w==
X-Forwarded-Encrypted: i=1; AL+hErEwQKYvRm4QBfpuUtpLs383Uj/6ti5svBEHTG94Tt9rfVP3+aF0JnVfR+2LfkwU5upQDGvjik2nPB+v2A==@lists.infradead.org
X-Gm-Message-State: APuU4Z8qauKZspEZ0yBu+iJY/l22wLyYv5KIMOY4t4L4NRkaHPrTL5m2
	YV1rHWfpXb126PCTR6M5nNoMWSK3hSRHERf59g2iCJhaNe3Qbp6zERSAz4qs2zXFHyggTP69H6d
	Py8aCnlPUROwEdkS5mW9CZz2GLb8pjSkO0UMbYokOQw==
X-Gm-Gg: AZFdTZdN3CBrxyLDEpt5id/WpxdyC5vTZ3GBO2PQk6L3hIjK4IY8zoeY0XEXqjtfMiQ
	FrZ6srjMiPR4ngynYSw2NGeRo2u745RAFK8uq73pif6ez5+Y5gJn1WJZyxMCxl7DSmtbmMEwMEV
	+l+4lg7JKlk0zteaqsTE+ebh7V0p4G5kHgFVQPV99xOb97ECFapdEW3gtj1D6Wc6V+6lI6X4doN
	NAAjdhr5q4xaIM7X5A7L1yeiLZppzBYj2PZe4f3YNd7T28WCrMI+oboSu+9TiMZoizpbrLASHN2
	24mPgjaSEKVJozq5CgHTnmtxr2mdEzRMye5vIz6jq9sr0e7Em6aJ59biA4juqQdZ19pMMcBVTYU
	0Ntiq9UyhO/2uKaaPpK+FNgHNZD1mLl66AK/bnQoDbj0v4QvDPtssiSjGPNkJyocNwGva/UYWUi
	vO4bbNj6cKbB8MxFkYyonBDVsNhjHgPevQgkJCtjFzA62xfNUxl0CPFx6J
X-Received: by 2002:a05:600c:4f50:b0:4a2:1612:637a with SMTP id
 5b1f17b1804b1-4bb888063f3mr737052625e9.16.1795929725074; Sat, 28 Nov 2026
 21:22:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1793223506.git.paul.white.kernel@gmail.com>
In-Reply-To: <cover.1793223506.git.paul.white.kernel@gmail.com>
From: Anup Patel <anup@brainfault.org>
Date: Sun, 29 Nov 2026 10:51:53 +0530
X-Gm-Features: Aa3M54rZmdp5O_393g5YQlFhDseiS4kUgOBO2uGcepqUIEob0SgM0e9kU_HRdfk
Message-ID: <CAAhSdy2Kk_Wn6gYU+rzYkS-XzZPbFU7PTP1QyC9S-g4yH4kOgw@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] KVM: riscv: Unify and optimize FP register loops
To: Paul White <paul.white.kernel@gmail.com>
Cc: atish.patra@linux.dev, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, kvm@vger.kernel.org, 
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_212207_397828_BFE8C4F7 
X-CRM114-Status: GOOD (  27.10  )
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

T24gVGh1LCBPY3QgMjksIDIwMjYgYXQgNDoxM+KAr0FNIFBhdWwgV2hpdGUgPHBhdWwud2hpdGUu
a2VybmVsQGdtYWlsLmNvbT4gd3JvdGU6Cj4KPiBUaGUgY2hhbmdlIHRvIGJvdGggcGF0Y2hlcyBp
biB0aGlzIHNlcmllcyBpcyBhCj4gc3RydWN0dXJhbC9hcmNoaXRlY3R1cmFsIG9uZS4gQm90aCBm
dW5jdGlvbnMgc2V0X3JlZyBhbmQgZ2V0X3JlZyB1c2UKPiBpZGVudGljYWwgY29kZSB0byBsb2Nh
dGUgdGhlIHJlZ2lzdGVyIHRoZSBhcHBsaWNhdGlvbiBzcGVjaWZpZWQgaW4gdGhlCj4gdG9rZW4g
ZXZlbiB0aG91Z2ggdGhleSBkbyBkaWZmZXJlbnQgdGhpbmdzIHdpdGggdGhhdCBsb2NhdGlvbgo+
IGluZm9ybWF0aW9uOiB0aGUgc2V0X3JlZyBmdW5jdGlvbiBhZGRzIGRhdGEgdGhlIGFwcGxpY2F0
aW9uIHJlcXVlc3RlZAo+IHRvIHNlbmQgdG8gdGhhdCBpZGVudGlmaWVkIGxvY2F0aW9uICAoaW4g
dGhlIGNvcHlfZnJvbV91c2VyIGZ1bmN0aW9uKQo+IHdoaWxlIHRoZSBnZXRfcmVnIGZ1bmN0aW9u
IHJldHJpZXZlcyB3aGF0IGRhdGEgaXMgYXQgdGhhdCBpZGVudGlmaWVkCj4gbG9jYXRpb24gYW5k
IHNlbmRzIGl0IHRvIHRoZSBhcHBsaWNhdGlvbiAodXNpbmcgdGhlIGNvcHlfdG9fdXNlcgo+IGZ1
bmN0aW9uKS4gRXZlcnl0aGluZyBlbHNlIGlzIHRoZSBzYW1lLiBUaGF0IGlzIHRoZSBvbmx5IGRp
ZmZlcmVuY2UKPiBiZXR3ZWVuIHRoZSBjb2RlLgo+Cj4gVGhlcmVmb3JlIEkgd2FzIGFibGUgdG8g
YXBwbHkgdGhlIHNhbWUgc29sdXRpb24gdG8gYm90aCBvZiB0aGUKPiBmdW5jdGlvbidzIGZpbmRp
bmctdGhlLXJlcXVlc3RlZC1yZWdpc3RlciBwYXJ0cyAod2hpY2ggaXMgZXZlcnl0aGluZwo+IHVw
IHVudGlsIHRoZSBmaW5hbCBpZiBzdGF0ZW1lbnQpIHdoaWNoIHdlcmUgZmlsbGVkIHdpdGggcmVk
dW5kYW5jeS4KPiBUaGUgc29sdXRpb24gSSBjYW1lIHVwIHdpdGggaXMgdG8gY3JlYXRlIGxvY2Fs
IHZhcmlhYmxlcyBmb3IgdGhlCj4gZW50aXJlIGZ1bmN0aW9uIGZvciBhbGwgdGhlIHZhcmlhYmxl
cyBvZiB0aGUgb3JpZ2luYWwgY29kZSB0aGF0IHdvdWxkCj4gYmUgZGlmZmVyZW50LCBkZXBlbmRp
bmcgb24gdGhlIGZsb2F0aW5nIHBvaW50IHR5cGUuIFRoZW4gb25jZSBJIGFzawo+IHdoZXRoZXIg
aXQgaXMgYSBkb3VibGUgZmxvYXRpbmcgcG9pbnQgb3Igc2luZ2xlIGZsb2F0aW5nIHBvaW50IG1v
ZGUsIEkKPiBhc3NpZ24gdGhlIGFmb3JlbWVudGlvbmVkIHZhcmlhYmxlcyB0byB0aGUgdmFsdWVz
IHRoZXkgc2hvdWxkIGhhdmUgZm9yCj4gdGhhdCBtb2RlIHNvIHRoYXQgd2hlbiBJIGdvIHRocm91
Z2ggdGhlIGlmIHN0YXRlbWVudHMgdGhhdCBhc2sgd2hldGhlcgo+IHRoZSByZXF1ZXN0ZWQgcmVn
aXN0ZXIgbnVtYmVyIGlzIGEgc3RhdHVzIGNvbnRyb2wgcmVnaXN0ZXIgb3IgZGF0YQo+IHJlZ2lz
dGVyLCBJIG9ubHkgaGF2ZSB0byBnbyB0aHJvdWdoIGl0IG9uY2UgYmVjYXVzZSB0aGUgcmVzcGVj
dGl2ZQo+IGZsb2F0aW5nIHBvaW50IHZhbHVlcy9hZGRyZXNzZXMgd291bGQgaGF2ZSBiZWVuIGFz
c2lnbmVkIHRvIHRoZQo+IGFmb3JlbWVudGlvbmVkIGxvY2FsIHZhcmlhYmxlcywgc28gdGhlIHdo
b2xlIGNvZGUga2luZCBvZiBjaGFuZ2VzIG9yCj4gaXMgdGFpbG9yZWQgdG8gdGhlIGZsb2F0aW5n
IHBvaW50IHR5cGUuCj4KPiBUaGlzIGFyY2hpdGVjdHVyYWwgY2hhbmdlL3NvbHV0aW9uIHdpbGwg
bWFrZSB0aGUgY3B1IGV4ZWN1dGUgdGhlIGNvZGUKPiBmYXN0ZXIgKGFzIHRoZSBjcHUgd2lsbCBo
YXZlIGxlc3MgZGVjaXNpb25zIHRvIG1ha2UgYW5kIHRoZSBiYXJlLW1ldGFsCj4gbWF0aCB1c2Vk
IHRvIGZpZ3VyZSBvdXQgdGhlIGFkZHJlc3Mgb2YgdGhlIHJlZ2lzdGVyIGlzIGV4ZWN1dGVkIGZh
c3Rlcgo+IGJ5IHRoZSBjcHUgdGhhbiBsb29raW5nIHVwIG9iamVjdCBwcm9wZXJ0aWVzIGFuZCBh
cnJheSBpbmRleGVzKSwgaXMKPiBtb3JlIG1haW50YWluYWJsZSwgYW5kIGlzIG1vcmUgcmVhZGFi
bGUuCj4KPiAtLS0KPiB2MjoKPiAgIC0gQm90aCBwYXRjaGVzIGhhZCB0aGUgc2FtZSBmbGF3ZWQg
bGluZSBvZiBjb2RlLiBUaGUgY2hlY2tpbmcgaWYgdGhlCj4gICAgIHRva2VuJ3Mgc2l6ZSB3YXMg
MzIgb3IgNjQgYml0cyBsaW5lIGFsbG93ZWQgdG9rZW4ncyB3aXRoIG1pc21hdGNoZWQKPiAgICAg
c2l6ZXMgJiB0eXBlcyB0byBwYXNzLiBJIGZpeGVkIHRoaXMgYnkgY2hlY2tpbmcgaXQgaGFkIHRo
ZSByaWdodAo+ICAgICBzaXplIGZvciBpdHMgdHlwZSBieSByZXBsYWNpbmcgdGhlIHUzMi91NjQg
cGFydHMgd2l0aCBhCj4gICAgIG1vZGUtZGVwZW5kZW50IGxvY2FsIHZhcmlhYmxlLCBieXRlX29m
ZnNldC4KPgo+IFBhdWwgV2hpdGUgKDIpOgo+ICAgS1ZNOiByaXNjdjogRWxpbWluYXRlIHJlZHVu
ZGFuY3kgaW4gZ2V0X3JlZyBmdW5jdGlvbiB2aWEgcG9pbnRlcnMKPiAgIEtWTTogcmlzY3Y6IEVs
aW1pbmF0ZSByZWR1bmRhbmN5IGluIHNldF9yZWcgZnVuY3Rpb24gdmlhIHBvaW50ZXJzCgpObyBu
ZWVkIHRvIGhhdmUgc2VwYXJhdGUgcGF0Y2ggZm9yIGdldF9yZWcgYW5kIHNldF9yZWcgZnVuY3Rp
b24KYmVjYXVzZSB0aGUgb3ZlcmFsbCBpZGVhIGFuZCBhcHByb2FjaCBpcyBzYW1lIHdoaWNoIGlz
IGFsc28gcmVmbGVjdGVkCmluIHRoZSBjb21taXQgZGVzY3JpcHRpb24uCgpDcmVhdGUgYSBzaW5n
bGUgcGF0Y2ggd2l0aCB0aGUgZm9sbG93aW5nIHN1YmplY3Q6CiJLVk06IHJpc2N2OiBFbGltaW5h
dGUgcmVkdW5kYW5jeSBpbiBnZXQvc2V0X3JlZ19mcCBmdW5jdGlvbnMiCgpQbGVhc2UgYWxzbyBh
ZGRyZXNzIGlzc3VlIHBvaW50ZWQgYnkgc2FzaGlrby1ib3QgaW4gUEFUQ0gyCgpSZWdhcmRzLApB
bnVwCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51
eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRw
Oi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
