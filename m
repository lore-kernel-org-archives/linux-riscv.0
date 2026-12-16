Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 046C6606A321
	for <linux-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 16:35:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Cr9wh/zp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WLTycQyz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Zj+Cz8r58wI6NC/qHAfHeZLgI9kDZPFxwSZ8g/eqNQU=; b=Cr9wh/zp8w6KhENK3SjVTVII4O
	jPcbiXeV+MyB8hf9UgyHtA4ZGbdDL3+DXRDnnT934DPU+i/+DUbaEo0htOwaXPDXNyTOvuSAfQ+W3
	JjHDXyrr5DyNUHiNm+CFfflyxowtHUw79UGf30rcTf5WwLrDlWi3WolUup3QYtw45alWWR0VJ5l2e
	4W4ntcFtGgBNjhNiE0s0djhDHHMBS+FPcMcZoBra1AwBP/TCiab4ziAeeTSPXCHL6QZC5nTv+5ur5
	JvhQXwkKqxVhx7F3ZOzeztFczro8hdZPLQzhvaWcl5a5ySPZEnkDji1k6kUes77Wtuw/wZ9L1Eqf4
	cW21nBAQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdryB-0000000EPvc-1oQy;
	Wed, 16 Dec 2026 16:35:11 +0000
Received: from mail-lj1-x22b.google.com ([2a00:1450:4864:20::22b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdry4-0000000EPr8-3qN3
	for linux-riscv@lists.infradead.org;
	Wed, 16 Dec 2026 16:35:09 +0000
Received: by mail-lj1-x22b.google.com with SMTP id 38308e7fff4ca-3b01d6c2194so1639371fa.3
        for <linux-riscv@lists.infradead.org>; Wed, 16 Dec 2026 08:35:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797438902; cv=none;
        d=google.com; s=arc-20260327;
        b=oIzxh8XJC9+XvryKWAiKLOMx9xpq74avZHjZkHXBqgHFtTPYFgq9byG1iFBYTifsGt
         X9P+FERrp9jc1VRlM/Vz+iMaRh/QST6nFJxwLprcdjMbgcBy+PlR9O/RNf24eNX2NXal
         L1GSsuAxaaxt/6PU332ZvcydJHdWpcQ8+YRxBAS/bgWeY1Ew01nmQQjhNUjWQ5AvMA0U
         sV9fXpU2DtZvNSFxQlxWdoCVHzu2E0f0lCoEY1yIZMlrDL528/oTepgZyG/e6GWf9qsQ
         MTV2hIYIluel63J7LS9gGBcd6mZdXWwZsxhzjSvAb3JySMTXJw2T8VRvvwL/ASFFpuxR
         7JPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=l1KRK4Ws332wgG4tUophZTI35BfxvwtGQBqmkWFSZK8=;
        fh=QPTYGjBV9tjQQCthh/NA8lYkd3DwuKydQ+OIJkbsv84=;
        b=eANT6PJPZMR76uRwQx2paxGpYxRZTDdhAX2BvRow8/Ei6LkmVGV3R+zthulHHlK9cx
         CVUZdxtWym3eVju6bHIb5e4jz4vWujDUOexMZsKWnVcXAxGFSOsu7XxEuY29NrT5avwj
         WIKTGt6pgoPvfG/30KqRCYuZrcdjg3ZVde6FnLzXC/bcdAt7byqZi0k4flZBTtq8DKYG
         Umtxa9vuO1QmlkjW78+u0TIXgPjgb8FY6IPACfQkUbopmzgJO8P6gHvNc0to1V/xQMlF
         IkKit3uPV+Z/b8TNHJAB1gLOz4xqyTtBaOx/TRLtaNPrigliU7nP7IEura/JAD0bCnWF
         /eTw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797438902; x=1798043702; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l1KRK4Ws332wgG4tUophZTI35BfxvwtGQBqmkWFSZK8=;
        b=WLTycQyzoQTqmvun75hdxoouYKZQjfBTRwxz+R4F9spvTqqf4AeqQYe0oaDEiOB81F
         0WNRQ76b2wWR8id7deAXbCGqL+B6yzosn+VcBED8iPKNCYmvqT0Qk+aO5GnRTOURSxhh
         fYhoqzIEv9p7e49Iv2rAwsnxxxtHRFCFr/MUSvyZUQX+7XaBodbiqI+C0sVc3XGK3Bom
         V8PIh49JRGjFJ9Zl1CKzwzcr//jHoJb13rFojTLiQTtF6pT+ZJ6+xMnBVBQDHUwZuGyV
         tPczUQnADxRPLpoEd4kVji6JXxhUAM2MluTo5UYtkc63Fe9hdPT+/SOuz6uovyYmE2em
         G/XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438902; x=1798043702;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l1KRK4Ws332wgG4tUophZTI35BfxvwtGQBqmkWFSZK8=;
        b=yJpUDNPOLSJX0ms4PGQFZqCKgWX6Ux+JLneBJ6Kqx/96T9U6DiZBKOYgTcSJQ64c8y
         Z9s+BbwJ1NvSR/ezhHq8WbZiRoenz+FGk8FlH1TkAp701Z0268F6K2T5aq/rFYAirqrv
         Nh2GuPsFHnibty1GNV/wYTDOlwiTZYM80KMiLcStYyLeWk86s5OquBbNdeDXdEGGLbQH
         F9ARnuRZF/BZYgljfQU8EvdNocaUQFlj7zGCmn6DiftcQ9i9AH2gbX1uJb9QBbL5cn0W
         7YSSNT5Equ8uH/PFk/U31Bx0TK+GeefJ6JXb6SOtbKhDfgpaA/MlrPNnJ7tj2p+7IfQf
         hfTA==
X-Forwarded-Encrypted: i=1; AL+hErHAoWeOqzvqtau0mQVNt2RHsviO6eqG5A6fg5d9QHKIAy+j7O9XoNqxKoJYgtWrr0xVJamWGhTgXIl74A==@lists.infradead.org
X-Gm-Message-State: AB4q+uFq6CTMSbBIX4542/lq2ece5vny8KIeHYYkbNGWREL8kxH3QlY/
	V1GJr2YKd0Wb1g5scqOL1G8rSCHzl1adYnnQfcbUhdKrB5l2bAjCsqZgIml2YsRL9ZxNqawxKC0
	omLbolmrfWoukxJd16Oo8xz3YQ4B/lfc=
X-Gm-Gg: AZFdTZdZg7pTXsSF50ULvmbRr1nAKDNy+HetvJfKN/8zA5Q8rkYuI2REUMgMPhsk9AD
	KfQth6Hds7Sw8ort3Cj8WkYxaK3jOoSr157as61zEBUu/8ikv+EWWfgxZ8cTP6ar8rjf5MWJTYP
	2IMnojAXqEiyTpJehqICaZ8Dnm/TesQIEUImw/CFXOJv4dBZL94VJHdEHRzwvpgMr346kcPK/y9
	aN3ozRbBzAWZhjLjVzVrNH8e73OVgh1kINO59Cv3RwCkuYaEZwJ6tc3YMINGoXRD6Ws63KPRYBf
	hC+s5mCyJ7r1Zttex3jGpiExLguS7DvgtIIrlDYu4mOVpx8nL+VUR3s3kZFWI9fhELcPQSyUBGM
	TLHNiiZ/T1CpjFhNc1+b59EKgM/8o2pJ3F+et7HSlqBxXGJY7ynOaZdC4iwFY66tdG0ehgIJuDi
	Kh6G8eMrnuKbMoD06NDpZblLufzIXowvb9LpHlOxdz8vAL5AEXJ2jOtmeREHqaVVt5GtCUOr+yc
	V9hs91tnt4kEo+khBNlf4h6gcbRRVWi9Cije1PLK7J+FOiO/nbPZ69FzpsaFXGE6VUD2L0yANf7
	zasgTjK2SlmxuBJh4w==
X-Received: by 2002:a2e:680f:0:b0:3af:ed23:fb2 with SMTP id
 38308e7fff4ca-3b9c39345d6mr9328361fa.0.1797438901822; Wed, 16 Dec 2026
 08:35:01 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216160537.12916-1-ayush25khanna@gmail.com>
In-Reply-To: <20261216160537.12916-1-ayush25khanna@gmail.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Wed, 16 Dec 2026 17:34:50 +0100
X-Gm-Features: Aa3M54qztovDj8emQRtZU79QyvprVZ-VXAEpIzOvaHwqbdY7n7GFD-k7b4D-aRA
Message-ID: <CANiq72=iaY+oD5thB9mOJ5EGvDOE=xwvGKRBOACm7S48dHs-CA@mail.gmail.com>
Subject: Re: [PATCH] pwm: th1520: Add missing newlines to waveform debug messages
To: Aayush Khanna <ayush25khanna@gmail.com>
Cc: =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <ukleinek@kernel.org>, 
	linux-pwm@vger.kernel.org, Michal Wilczynski <m.wilczynski@samsung.com>, 
	Miguel Ojeda <ojeda@kernel.org>, Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, 
	Fu Wei <wefu@redhat.com>, linux-riscv@lists.infradead.org, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_083504_974301_21CBD1F0 
X-CRM114-Status: GOOD (  11.12  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-0.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCBEZWMgMTYsIDIwMjYgYXQgNTowNeKAr1BNIEFheXVzaCBLaGFubmEgPGF5dXNoMjVr
aGFubmFAZ21haWwuY29tPiB3cm90ZToKPgo+IEhpLCB0aGlzIGlzIG15IGZpcnN0IGtlcm5lbCBw
YXRjaC4gSSdkIGFwcHJlY2lhdGUgYW55IGZlZWRiYWNrLgo+Cj4gQ2hlY2tzOiBjaGVja3BhdGNo
LnBsIGFuZCBydXN0Zm10IHBhc3NlZC4gQSBzdGFuZGFsb25lIFJ1c3QgY2hlY2sKPiBjb25maXJt
ZWQgdGhhdCB0aGUgdHdvIGZvcm1hdCBzdHJpbmdzIGFkZCBleGFjdGx5IG9uZSB0cmFpbGluZyBu
ZXdsaW5lCj4gd2l0aG91dCBjaGFuZ2luZyB0aGUgcmVzdCBvZiB0aGUgbWVzc2FnZS4gTm8ga2Vy
bmVsIGJ1aWxkIG9yIGhhcmR3YXJlCj4gcnVuLgoKVGhhbmtzIGZvciB0aGUgcGF0Y2ghCgpFdmVu
IGlmIGEgY29kZSBjaGFuZ2UgaXMgdHJpdmlhbCwgcGxlYXNlIGRvIGJ1aWxkIHlvdXIgcGF0Y2gg
YmVmb3JlCnN1Ym1pdHRpbmcgaXQgLS0gdGhhdCBpcyBwYXJ0IG9mIHRoZSB2YWx1ZSBvZiBhIHBh
dGNoIHN1Ym1pc3Npb24hIDopCgogIGh0dHBzOi8vcnVzdC1mb3ItbGludXguY29tL2NvbnRyaWJ1
dGluZyNzdWJtaXQtY2hlY2tsaXN0LWFkZGVuZHVtCgpDaGVlcnMsCk1pZ3VlbAoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGlu
ZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJh
ZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
