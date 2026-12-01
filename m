Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B5F8606A31A
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 16:48:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z8aO58bB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yQja9es9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uyyysMfYscUsW/dyuotLzy20UznBlSC3AzXGCAnvhgo=; b=z8aO58bBWa+9075LZOEoiMneDE
	J1o25chxHhXuZadMUSn5DX1VliCybBPLmLvq70x5iKB28WbRxgyfyWnFxVrgdQvsHHaP0d9T6nI1O
	9RojM13evGELSd8lxed4jPOlaZAnF9esbFjW9rUNnJhV7T9a0HCGxzjfI+8R6Za2iuf/296phSgg8
	zXaPJfV3vsue+dzcDE5ybKzFm9iNPNxDlr11F1Ikj8y3bTusjsA6zZLZaUMC4UONyeYz3fYwzfP7F
	qr4z/UBMtYgMeSFybhJ3idpA/W09iDlkpeT2TX7E6x7XjxIRX8bHkbOB5QZRYSPcAm9cAJeTJAkxa
	a5h0NuOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYR24-00000008mUX-3SO4;
	Tue, 01 Dec 2026 16:48:44 +0000
Received: from mail-lf1-x12c.google.com ([2a00:1450:4864:20::12c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYR21-00000008mTd-3jjR
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 16:48:43 +0000
Received: by mail-lf1-x12c.google.com with SMTP id 2adb3069b0e04-5c154a41f8aso1002637e87.2
        for <linux-riscv@lists.infradead.org>; Tue, 01 Dec 2026 08:48:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796143720; cv=none;
        d=google.com; s=arc-20260327;
        b=OSwx1fNmbTM99lgDOj+VcP7u8wUxSBFD2kAT3mj5i3xdQn+POhtDWWSu68Pf/Id+bs
         pT39qBJv36cCuDEuG4+5GvvDyWRHZUMfNCIMvFeveAVjj2HPnfAPLO7qSdh3Vp4ckD1q
         ToGwZrVs8gbrhsMrQ2z6SeeVd86qd5UFZRSK8VgIKNF8wXHx4ame/d29JW71SiSrR7n8
         Zb+3/LjSq0YGca+Fof5FTJ+v2SyW83+PTX81/XZdoFa3mTBbptMBy2BZ9mc0CXY7aGzf
         eMA7cj6X1vC/dOSFHRVCQjrerR4IjDTZawFB12R0kvNbsFDqlJvlkqAPklZARpXTK36F
         IpSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rAVSAi7UG+TP0OaawkfNrZ35SQr4J5kijprbRaEfZXM=;
        fh=0Z0KIUiLZ0dMiSSqRsZWnCX/9B49bNbuEsJnEvW2ZwU=;
        b=m6khuqtpf22vlDVGV/CtMPIfien76Z7Gvp9lyzPAdf5TgqXG4d9ZIJBTktIPpNn3qP
         9uIAJEYb/jKzmzbKhzGNolTIpUePc6YR/Tqz685N9PpJnve7BrprOmK16ykgvNcrzF1p
         b5O2IcaIYXjGVEtlriD+I79+ufzSPgli3G0WZAJGLsYVUgsBtjXHcbOEpLcIxsYNSPG8
         hfuzNLhxqyFqrZJmDHV/2H2BSzBnv7LJrbqPfJwh4Egvh8mtGqlKa8aZrZQzc1Ark5pC
         5is15UYQMPDJw9PmEvyV7i4IGg6H9c9Cw/pD2G02yAORJiRv2laGg4ef9mwPkAYgKFz3
         2wDw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796143720; x=1796748520; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rAVSAi7UG+TP0OaawkfNrZ35SQr4J5kijprbRaEfZXM=;
        b=yQja9es9e545UktqN10ZMmPMsuhuIKUWm8raEA+AcIKgtRswhuq2GmFRHElrU/II5J
         y+ymFYiznkTzI7Nxif/5dfZFMZTwKq2ZnXW9LjwxxDFGb0jAH7LnR5GnaVh+G0axbFCU
         gSB1wlGQvxr9NnrvepjiLlS8DxT3gas6Hs52w5pUsCVNN4rAjFhzUDCemgBMq1tWcd6h
         QMvgHuNOfG6A77X2EqtA1HYrUxqgrYUW8ZNUx4n6OHLz7i+DxJc91qO9XL5JGY4x6VJW
         z1+aKYAcfyYL8bhtNxq1r/trEi37vunBs8sN8N9eyoqHLpcs51i0urIZ9ScBs9mfwNHs
         3bwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143720; x=1796748520;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rAVSAi7UG+TP0OaawkfNrZ35SQr4J5kijprbRaEfZXM=;
        b=VrupkXLYzAvP282tAta36zb/+wZCcl+6tB3289TE5aOlLKt3tTrHjNny5NLFM4Taia
         EXtHnv3NpxZ48JUQNIxDqM8eHKFFU1jhTuJd5G4ekqGsMySbAHpn61A642jKlLcy1qU7
         irvKqvxiQfdyc7892ynYoFO7rM82JWMbWreRf7yfj1Yjsqe+LEm7Uk+cKQ4422d0I4OM
         kXrcqSPVp0DdPfktRwhHajb5eQjhp+fTPWOlkIsQuL4YC0XlJ6lrp//g0jHS2FAGLjgA
         WyUrdT3cpdouMicWJZIY9v5PsjeDvSympOWYBLwOs8CXJ1iQNKuwIW8KI3H1jN6SnLT/
         I4ug==
X-Forwarded-Encrypted: i=1; AL+hErFN1Hp5JKfrysljtrkqKkeBn28Kirce1YgzfL2OOiJq5uCe97oYdAn0Im9zgOAjEf5lL3/dI/ADlGsFrA==@lists.infradead.org
X-Gm-Message-State: APuU4Z+3kzn9Whz3/a7pLdwEVZXH7ff0if4Gu4z+gs1SDzvDgjsz2pGz
	HE7OhcDCJW+QMavF0pJvNLht+IYODW6nKc0Q5F3oTW58N84TxuHIj4jmpmvgTnRUbqVjcUnVcAf
	bocLPSEvpGAlTZFgDSAPDjvTTsMlfkok=
X-Gm-Gg: AZFdTZfza5OnKhaxgMFvR/KspBQ3zI+QI6KopJpavENL2+VOS5mM9KV8Ys5XLUUJoxv
	fexpy9qKlSmk7IRAPhxgvLvgEpWvdfjqfY5YIPMCRO816R57BTTPqS36RW5lap8Vtnd37H/cb6d
	ZwxHSDnhvTA4abSKSm/iW1U31DbFoQU/+m7Tj3ROGEwV1Uly7szWMD5dS1+3NVs2UYP5wXjoLTZ
	rOl7L/rtU6wj2Xpu7UGiFLdSxCq83RW7g4w5UrDzCrXpLnhxln5dp+xHLpw+GMDQrMMycjo4jKx
	789VezMQydtAyw2aVyUTZ4XAYJOhgO010aczY9X+DyOPeiepNcPBCiKdrRcWlfeIV8WuuKTlzux
	34FVZd31y3iQDBIEQz4U6MtZbffkh9+bb2N4PQySeswDHJyGu59AnDgWO11+rzLZ8ramWxamsKQ
	CLss7EEwbkXnsgoCR/LcxpppcN7pabdpnl5zECj52bNKZ+q0OQ5BYIw2SKDexK5e1WJ4u0f7GZj
	02luO1sBPyLTiscI0MgdAY1miBVDamuy6NPNYYBTUy0WKhShXp1R5pE0bdQBmywB/ITMvZ9
X-Received: by 2002:a05:6512:2381:b0:5c0:b5c:4084 with SMTP id
 2adb3069b0e04-5c1bc69bf21mr13478938e87.1.1796143719634; Tue, 01 Dec 2026
 08:48:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261118224826.2491684-1-tomo@flapping.org>
In-Reply-To: <20261118224826.2491684-1-tomo@flapping.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 1 Dec 2026 17:48:28 +0100
X-Gm-Features: Aa3M54ohX3bgTgCZ3-LLUD3PcjNNf1H54j1YtsyaN6ElAwcTxlv5yrwmnpupDAE
Message-ID: <CANiq72mxSiFycWHoBxvPPkn232TSanBxzC0KuozprUG2bmaBSA@mail.gmail.com>
Subject: Re: [PATCH v4 0/2] rust: add u64 division helpers and fix the
 pwm_th1520 32-bit build
To: FUJITA Tomonori <tomo@flapping.org>
Cc: fustini@kernel.org, guoren@kernel.org, ojeda@kernel.org, 
	ukleinek@kernel.org, wefu@redhat.com, a.hindborg@kernel.org, 
	acourbot@nvidia.com, aliceryhl@google.com, bjorn3_gh@protonmail.com, 
	boqun@kernel.org, chenhan0017.work@gmail.com, dakr@kernel.org, 
	daniel.almeida@collabora.com, gary@garyguo.net, 
	linux-riscv@lists.infradead.org, lossin@kernel.org, m.wilczynski@samsung.com, 
	tamird@kernel.org, tmgross@umich.edu, work@onurozkan.dev, 
	linux-pwm@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	FUJITA Tomonori <fujita.tomonori@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_084842_292129_3E92E009 
X-CRM114-Status: UNSURE (   9.84  )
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
X-Spam-Status: No, score=-0.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCBOb3YgMTgsIDIwMjYgYXQgMTE6NTHigK9QTSBGVUpJVEEgVG9tb25vcmkgPHRvbW9A
ZmxhcHBpbmcub3JnPiB3cm90ZToKPgo+IEZyb206IEZVSklUQSBUb21vbm9yaSA8ZnVqaXRhLnRv
bW9ub3JpQGdtYWlsLmNvbT4KPgo+IFRoaXMgc2VyaWVzIGZpeGVzIHRoZSAzMi1iaXQgYnVpbGQg
b2YgdGhlIFRIMTUyMCBQV00gZHJpdmVyIHdpdGgKPiBDT01QSUxFX1RFU1QuCj4KPiBQYXRjaCAx
IGFkZHMgYSBtYXRoIG1vZHVsZSB0byB0aGUga2VybmVsIGNyYXRlIHdpdGggUnVzdCB2ZXJzaW9u
cyBvZgo+IGRpdjY0X3U2NCgpIGFuZCBESVY2NF9VNjRfUk9VTkRfVVAoKS4gUGF0Y2ggMiB1c2Vz
IHRoZW0gaW4gdGhlIGRyaXZlci4KCkFwcGxpZWQgYm90aCB0byBgcnVzdC1uZXh0YCAtLSB0aGFu
a3MgZXZlcnlvbmUhCgpDaGVlcnMsCk1pZ3VlbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2
QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9s
aXN0aW5mby9saW51eC1yaXNjdgo=
