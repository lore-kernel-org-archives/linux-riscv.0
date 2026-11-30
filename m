Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C80D4606A339
	for <linux-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 17:21:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yqG9ACEr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FNWNS1X/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PL3BvhWSv+gtmlLi+RPElDLYWBOxBMBBj2jyZi/mDQQ=; b=yqG9ACErtMWltSNt/meHjs7js2
	KslbQmpMqjuo5EAIOSS0dRBkfhvM3AtY4wrpMQMAPD4lk6YrsqV8nzsU3Tuzh39tlEEW2+NubDY4u
	Ya65E0GH6bksdwBBU6QssIvvB4H28NKby91pcr01Xa+y0v4xmInsnUjI2umXwQK3Iet/hyl6Xxqzh
	L0PANnAiJyLj1R4w5Ldy7c9X2oeTfLxznFmjevN+fO1YHZbu8ZnUNjp3kw42sd5z+XbjiDsbuwlUh
	mkkSFx3xTurWbU9LxtZ9srqAv30n47LN6D4L+HiewwwLzrLVnVzMtlz8lKmvIfvTv6e/137sUYwX+
	fLaPXGFQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY544-00000005PF7-0NfG;
	Mon, 30 Nov 2026 17:21:27 +0000
Received: from mail-lj1-x22c.google.com ([2a00:1450:4864:20::22c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY53w-00000005P3u-33KQ
	for linux-riscv@lists.infradead.org;
	Mon, 30 Nov 2026 17:21:18 +0000
Received: by mail-lj1-x22c.google.com with SMTP id 38308e7fff4ca-3af959b569aso6060311fa.1
        for <linux-riscv@lists.infradead.org>; Mon, 30 Nov 2026 09:21:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796059270; cv=none;
        d=google.com; s=arc-20260327;
        b=HX76LR/XxaLfMAiwStyJSoY1PUYgIF0O7r4B+eGyJe/oD+65AFzsoHb8le+qU3DwbM
         BHIk2ZErF/2xLKfj2G6KRL1V8myZ8lKhb+rZR9G9NVE9f21TbgyGh0xYSxoRGsnAzBXZ
         C2bGOXfQpRpXXdal7qkUmJNoPcXByiAiPbOgw5K/RFwRidKTLw1NCfBv8SIm20HR+HNu
         nwLo4oks2nEZ7MrxSZl2qJ5ELihlVcimct2Yr/K1KTUvfJYvR3lRZlJuDSbQe5hQYDnt
         bN1mkTw1hwWvZITi+4WtEFkCNLZFO9c/ibFYjHT4m6qNMMs8r5BmIUlM1DNG1ZawKn59
         dpPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KSYTYH3tkLt8G3nZq97pKfYCz6FYb/XsSwKqoTGDV5I=;
        fh=V+shZydinc+xEDITRZCkfgaEzEqaylBtp/pDhPGQtSQ=;
        b=bY3yuuagpNLU8H68Z5/uswiz/Tn0jSAvwj8zy9ULQeHQzMYBUQw5aD5bRiy+aPoodQ
         WZNin321sy7DiyKR1dxel/FEn7tDpJGTw94DQRSFhU22oJm/SPFEKq+9sYYX2kYfAzOu
         r8E5ywoWN72iFOkaE6fxh9Ze/H7FvoIKL0eevueqv/UKG77O8ihyB3PCdbMt+79C1f0B
         BP/VKsRfH6XXRhHS49hTa3itC3SEhP81FggrgyuxqVk4xg3ceRAQlIKmYCjQMWmoIoD/
         svJGX7549p+LgiVRZwm31ET1H4irBdYwYCSC0GZBL+nA7bHKS4ItF8vINcLrKgwuCMkl
         wYuQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796059270; x=1796664070; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KSYTYH3tkLt8G3nZq97pKfYCz6FYb/XsSwKqoTGDV5I=;
        b=FNWNS1X/3zrbJts4lAwTnQmYosL1htQ4J1gTQIFuciA4xXAUqChZF4VJNVF3amrulD
         +hmePi9/4LT1j2yws/bJFQouyxwkREA2Z6NaEdqdC42hWlgA2542WZfjjaNK2Z5xKIds
         Pb4b4/qU/Z9iplDc1YZQdtw+ENpOx4LgWOCVLKE2nh4ROd710/SZqjZL3AM1QkN01eBp
         fBLzCCxrTQAlTkMV8sPmonjToE4qxJRCpznCn0E8B0wMkJOhWBSvlxuCEnOj1CE7VSYv
         FDBJnDDPwIqK28VMJeK868zXsFjgV3+8PoiNGxaclDsTYEWRXLXQ7j5UK7HYt1CkM9Yi
         0TgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796059270; x=1796664070;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KSYTYH3tkLt8G3nZq97pKfYCz6FYb/XsSwKqoTGDV5I=;
        b=yMuomiZSFh8wqx9n6SObewioDKOCKqLmeWiGxXIjiR9XlOoSAdjbt6+xIcstJnfC4l
         AIJcaKri70t0PKGYd35WmEZBEuZqIsTBnUa9NUL0Y2Y2qQonxvsR4sw31bi0TSWFZ/js
         7wMy4U0hy8vBhKVoSR3O/RTTOxfxuOS6m/VbjYSP37BPaXBoSgv2RkR3aohXj88bl2Dh
         5Diq8NNbq9hZqZN29tt76FlgZ0/D/oj8Rbm4T9yMw0Xj0xN2sx5LvEGhqC6liMCf+Kx1
         BiADAGR5/jKlhGvCTWCtmmSRb1W/QbsnhAJzNWxRo4y+xEg1gB2WDo1xfFXanQDLDAP6
         DukA==
X-Forwarded-Encrypted: i=1; AL+hErEnHLNfQ28T8YoQm6SRdB+OffD0N172btYsxJuwqukClqsmpd9Q2FtXbOS0m6yfP5qv3isbyD/LbWKUwA==@lists.infradead.org
X-Gm-Message-State: APuU4Z8DIRm2ZnQku3HQkdo2v5kbIAcB9BMzjeTzFygNV9ogbantve7E
	fN+OabVueD2Hyvnh3Ps8zbG3HDlRTEt1p909/O3GFFahshDYgfBs3bGIfuVZduxFI278KE8E0Ei
	QuHc6Yfhcykyx5dbCZaVqO3p+LhrsSxg=
X-Gm-Gg: AZFdTZcLAMBog6/kPhz2sgUgLHHWh5iKFJqtXksjvHvCkqXD8EH0DK+PmovYVZM261a
	7djzF3T/r6eK1x/3mAuXFwn7wPPWlugy/HBdpTnpvAc3TaVH/5ExR8B+TIGGxYwRzQQbz09wJUM
	oFYU98cajh0cG9kZfavZvg+wtaHksePRhmR3/UGtkSLI9PSHESwRtrUrxhxqbZ8jjPrf8WHvY5O
	pq76PO4njq0vaqaqjMhvZ4i/cKHbr7IyozdqKrsWEdvhgmQHe/6V+Jbk7OJIlQhBszilJtMdsnH
	obn7FxXqex3p/gykpL1vTGPP+0vOTagbMJVtPjrR6BzD+0HrQQc1/78URzOEpSbXHIT4Kx4c/gE
	UuaMR/UWL2Qyk0ueKylTilt/msW7JFC+9C2NxDkbmWy8BmDOS17flYt4DpeMPEAJ8sG9KIVhoOO
	HHMZ0VIJGpTkaIBKaE3RIgAUukZt27EgeiKCewK5IA2JGLuL40nRWbVkGg86yBwaP2ro9O9yWpo
	Es29tOofKE/0TxYQNnfVvlY4FkwQLb2hSZ6GK/7ExsNrkkDjWCo4fAqYxYMURlZ1m35qz0w
X-Received: by 2002:a05:6512:b9a:b0:5c1:7a17:6f69 with SMTP id
 2adb3069b0e04-5c1bc7deba9mr13757639e87.6.1796059269296; Mon, 30 Nov 2026
 09:21:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261118224826.2491684-1-tomo@flapping.org> <20261118224826.2491684-2-tomo@flapping.org>
In-Reply-To: <20261118224826.2491684-2-tomo@flapping.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Mon, 30 Nov 2026 18:20:57 +0100
X-Gm-Features: Aa3M54q54dxZd1_eha5WmtLvg4FTVY7QtROYHYqC57ZbkcpG-qObxHDcE5hb3vU
Message-ID: <CANiq72=6ZPFC_01p=+jZY7nX0qouNA+k+GP6VBNXtQiR2=HcPw@mail.gmail.com>
Subject: Re: [PATCH v4 1/2] rust: math: add div64_u64() and div64_u64_round_up()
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
X-CRM114-CacheID: sfid-20261130_092112_791575_52445BBD 
X-CRM114-Status: UNSURE (   8.69  )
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
ZmxhcHBpbmcub3JnPiB3cm90ZToKPgo+IC0gZGl2NjRfdTY0X3JvdW5kX3VwKCksIHRoZSBzYW1l
IGFzIERJVjY0X1U2NF9ST1VORF9VUCgpIGluIEMuCgpJIGd1ZXNzIHRoaXMgaXNuJ3QgbWVhbnQg
dG8gbWVhbiAiZXhhY3RseSB0aGUgc2FtZSIsIGdpdmVuIHRoZQp3cmFwcGluZyBkaWZmZXJlbmNl
IGJldHdlZW4gdGhlIHR3bywgcmlnaHQ/IFNpbmNlIGFueXdheSB0aGUgYWN0dWFsCmRvY3MgZG9u
J3Qgc2F5IGl0IGFuZCB3ZSBoYXZlIGEgZG9jdGVzdCBmb3IgdGhhdCAoYDEgPDwgNjNgKSwgSSB3
aWxsCmFzc3VtZSBpdCBpcyBleHBlY3RlZC4KCkNoZWVycywKTWlndWVsCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1yaXNjdiBtYWlsaW5nIGxp
c3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFk
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
