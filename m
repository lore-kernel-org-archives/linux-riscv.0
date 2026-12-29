Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47AAA606A31F
	for <linux-riscv@archiver.kernel.org>; Tue, 29 Dec 2026 02:49:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=C/zhbSnO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=R8RZcA/O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:
	References:Mime-Version:From:In-Reply-To:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=K25Uo+sa3oGLENc5BWgm42HsGsM1SHAPvIGarYpVslc=; b=C/zhbSnOZgp95UWJbQK6zz9yRO
	uXYHafHvw2GgfUxzwLtucnZxHAwMJZELXonibwFcbHJ1WOh6CTfk28HzjeO2cMFLfJIWztE4akM07
	hf2fNUWekYlG/pcs22CAHmRaB9BMXKRz6nqBcNag9EhsTrONNurxgkDf5YYNcG5eVXtEEkU1Vt5sB
	IvF+CemgOZtIvdBujT2MJQ/35JfocW3iq0R3W7SH8Dsm6/s3qf+O0e85QMYlCpFQogo6v8bgtG2En
	u+0ncmtL0Ce3jrkZMt0keGUVVY2LI2ipRqXyjbGI9p24G9mOGxavgN8OU9X4CnqmPjdznvKJAmAcz
	7kvqkD8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiNGu-00000003KCA-04JE;
	Tue, 29 Dec 2026 02:49:08 +0000
Received: from mail-yw1-x1134.google.com ([2607:f8b0:4864:20::1134])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiNGq-00000003KBl-3kzS
	for linux-riscv@lists.infradead.org;
	Tue, 29 Dec 2026 02:49:06 +0000
Received: by mail-yw1-x1134.google.com with SMTP id 00721157ae682-8b8fc7740fcso52478387b3.2
        for <linux-riscv@lists.infradead.org>; Mon, 28 Dec 2026 18:49:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798512541; cv=none;
        d=google.com; s=arc-20260327;
        b=eW3N3ODKmHq8FAcBmJxZmVWGHBButORQTrmAMZieopWH/yZa6t3OmMt3lOjByGX4PR
         lbL+sCg6LGtiMea7zlBo85sC8GBUQqnCBjKH+5Gz6Z6uOoctThZK0g1Exad5YGzcm2UM
         c7CI6JxSXf3tQnY9b5iHquDpOc22GUwa1hLgeSdobk0tQdoIYq95z01DPujf8i3AxkG4
         bP4Rpn4cAphdRR57sszCQrH1HVQ0zFCU83nX9PvEc3F8rDStLWQg39XC1jyRMFTsbTfh
         GhYhltVpHbG0zdtuMppGAw5rukVtZOLhowWeRHt2HtSg4TJ3yLkM+XSDR6O2s6INVXet
         p0Yg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :mime-version:from:in-reply-to:dkim-signature;
        bh=088Lun1C9egGX8/k6nOT/gn1DOcz2MUvPcp2STqAol8=;
        fh=YvSs7HRAOfmrRt0PnGmqG1HdLisyFHxThIUW+3351g8=;
        b=A+riNRH93Bp6pz2kSBiNGGOAgnWxlHqVp1Q1ftez8L+f+bxUgAECIblTWwcwzjvZpT
         82+lTbI4H0aEelvPpQCrrujkcU/zzlPIE2F2PkFCjS8F1lboVJhseG4AarA9k4h43UQ6
         hr+sQduVNrMFi0m9wYZ0y0u8BlIwKC++Ju9r4GaQQGl+FjlS2Ektz7uy/ITeib+KEdp3
         T1CUV/+9kBT1SpN9MSd28RRJXi41kSp67jJF98zyDFnisYJaPbpIW0rPtqwfSD+cwlLZ
         KTkmuLmoUsybUkz3wx13U89GbT4Q8bDMrgGj3eIVNfulcjZCKqH68xiX8GkYlmrl3Fv/
         g9Uw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798512541; x=1799117341; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:mime-version:from:in-reply-to:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=088Lun1C9egGX8/k6nOT/gn1DOcz2MUvPcp2STqAol8=;
        b=R8RZcA/OCdaZkbqnP3woc+yOjtVliHnVXytbltwW6XE1MpsAv0rMOTyxTQu4qkpkYm
         o3fiGd78PCAuD8qJFrC7RXQ4P/9ba+2VJa/2lWn5i2ZhDxRzWKwXm7XdLeVaBbciwG3J
         Ik9CUBCiy+IhPfduGDsmksNisNUgR7Lh0PKqh3aPKgwdRterPJ7SULrs22VZcryr9LO6
         b0kErtcMcooBmFwLiRT8S6IsuzGNK1yCHRviwZR8sfWSzRRFaxZlgewmUfu2nKcrgx/W
         zkoFL3bjAgO4SsoDbE+UQKLiZkQgOaAVoEjPPSCoxBAu6R9cb6AP0+Iyqxi93b93IfaZ
         gQjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798512541; x=1799117341;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:mime-version:from:in-reply-to:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=088Lun1C9egGX8/k6nOT/gn1DOcz2MUvPcp2STqAol8=;
        b=Zm6Uqdv8ygHXGZTWMbJ2FToe3/f/NSHwrM2mBk7QTdQfKvAOgj1eQmtW5wmtCHHjmM
         oTt1CBPJI5oa0ivuMrgaTLvSld6dS5RbGesd8XBc5tlsyzS1p1afvz1N/DUWmVs9oDRn
         10ASLe0Al4fmtqS1Fu4tWvMUDW+NdXKWK5TPKGSBIwUsPQ28LRcEBBJVYqroBzlX2KQ8
         aQ/UdbX1Cvv24puo60zxrJGCqxOEqZgih3EyF/Z9D3oZIs/ObLb+ubbtTcAm6geljbPm
         Q1xfE9G7YnrqTT2ItcxmF9P1OuB55N5FD5QVpZV/suMjJJILXnMYPZfjZ3/1wBRBbH1B
         jxwg==
X-Forwarded-Encrypted: i=1; AL+hErGTYqlIwoz3quHL0ifF9qGCbX7ZLDM8/Y44WZSEh+TZZWEJRy5Y5iY9LXfgIbJ2E6axjoE/q+R+f+UHEA==@lists.infradead.org
X-Gm-Message-State: AB4q+uFSl2KLrbebaSzLkhpj8iiMzjnFMbK3HFHMy8Eo6OA7wNsiYAln
	WMbO2IZAbbSbXgoG1EVsi1sRY69UAQXSRlOo/Lt4lldKeC5+boh+6aC6p5Wwd//OmPWF7iulgI0
	L10eNFzGp5Ye6Or5lDjHj6xvo+WQYd/ikvefuuvCmhQ==
X-Gm-Gg: AZFdTZfGuv69Ka0v/JciZW4qmgsOjt+fGyjq2jJq78GFyoyxCrOKb3R5XvuqWRYyNvd
	JgLzNIXtzLdJ9vK7ngP3Zc8qA2qZcnwpmnfrp9sITbUE/qiwa/V3+fDAaJ0txsiELabZ13cBoMi
	FcCcnuejRPljOA249Q7f8oSmGF3y+SUCgplsewCxZhaNoti8ZratuOAlx1rw9BvZtvGsWHrsyX1
	TsN1dmhfOsO/ZEWNdiCkJCQeaj61cs9UYd/K4Rf7/KMwK5bACJGWFKEnfxQdlSTaPg0qtOrgLy6
	erA1pI+K1ps2RHrRGCFCwWtdnQ51pudFynxdESeEuu0UeaRMln6m1SylrgvHKnVUtbpR3rGihU2
	NwEEk3o+HzPUiUCxFSyScgfSKCfsFNmNIJacT3CF2Pbhnd3BTI8JZ3munFPs=
X-Received: by 2002:a05:690c:a85c:20b0:8b8:d680:ffbe with SMTP id
 00721157ae682-8b919399903mr43621647b3.68.1798512540930; Mon, 28 Dec 2026
 18:49:00 -0800 (PST)
Received: from 44278815321 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 29 Dec 2026 02:48:58 +0000
In-Reply-To: <20261228192412.GJ2550@sol>
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261228085016.2822-7-zhangzhanpeng.jasper@bytedance.com>
 <20261228085016.2822-9-zhangzhanpeng.jasper@bytedance.com>
 <20261228184053.GG2550@sol> <20261228185941.GH2550@sol> <20261228192412.GJ2550@sol>
Date: Tue, 29 Dec 2026 02:48:58 +0000
X-Gm-Features: Aa3M54rIQj4gguLLRIC9fOCTw5dRJHhSIVqSBFQ39_vl6A5SBNtbFw-0GlddaZw
Message-ID: <CACnXVnc6VkKjKYSsR=rB==dqgiYWhzMr60MjwZf2Nu32PiCsog@mail.gmail.com>
Subject: Re: [RFC PATCH 2/5] lib/crypto: riscv/chacha: Use Zbb for
 single-block ChaCha20
To: Eric Biggers <ebiggers@kernel.org>
Cc: linux-crypto <linux-crypto@vger.kernel.org>, Jason@zx2c4.com, ardb <ardb@kernel.org>, 
	linux-riscv <linux-riscv@lists.infradead.org>, 
	linux-kernel <linux-kernel@vger.kernel.org>, pjw <pjw@kernel.org>, 
	palmer <palmer@dabbelt.com>, aou <aou@eecs.berkeley.edu>, alex <alex@ghiti.fr>, 
	tytso <tytso@mit.edu>, herbert <herbert@gondor.apana.org.au>, yuanzhu@bytedance.com, 
	cuiyunhui@bytedance.com, davem <davem@davemloft.net>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_184904_941523_408C3209 
X-CRM114-Status: UNSURE (   5.82  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-5.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgRXJpYywKCj4gTG9va3MgbGlrZSB0aGlzIGlzIGFscmVhZHkgYmVpbmcgd29ya2VkIG9uIGF0
Cj4gaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvbGludXgtcmlzY3YvMjAyNTEyMTAtcHJvZmlsZXMt
djEtMC0zMTVhNmZmMmNhNWFAZ21haWwuY29tLwo+IFNlZSBwYXRjaGVzIDYgYW5kIDEwIGluIHBh
cnRpY3VsYXIuCj4KPiBQbGVhc2UgaGVscCB3aXRoIHRoYXQuIMKgSXQgaXMgbm90IHdvcnRoIGNv
bnNpZGVyaW5nIHRlbXBvcmFyeQo+IHdvcmthcm91bmRzLgoKVGhhbmtzIGZvciB5b3VyIGFkdmlj
ZSBhbmQgcG9pbnRpbmcgbWUgdG8gQ2hhcmxpZSdzIHNlcmllcy4KSSBtaXNzZWQgaXQgd2hlbiBw
cmVwYXJpbmcgdGhpcyBSRkMuCgpJIGFncmVlIHRoYXQgZW5hYmxpbmcgWmJiIGluIC1tYXJjaCBp
cyBhIGJldHRlciBhcHByb2FjaC4gVGhlCmJlbmVmaXRzIHdvdWxkIGV4dGVuZCB3ZWxsIGJleW9u
ZCB0aGUgY3J5cHRvIGNvZGUuCgpSZWdhcmRzLApaaGFucGVuZwoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGluZyBsaXN0Cmxp
bnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcv
bWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
