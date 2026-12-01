Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98205606A320
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 11:05:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TOxa6w1h;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uYlD3gEe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=be4dISKxUB6EmSoTemF5mbpE9ZOt+yKjuO6EgesAWAY=; b=TOxa6w1hF34yxyr3bppCk9wzxp
	74bbNDU9tgSDCcCmP5dIePQ6VftbPDnU7WzV2zp9dpjE/Mxj3WPy+IqO9LNNHupGfIG9xuRgCnN1l
	V+whS4OZ1VeZs/QA/NVqfv4hUxkBXi7WXADHEY0P7XmuP+JGszB6S7qI5Do4kBHQy8iyfXQesD4tZ
	piy+FU0rklnJdFAgtQR0URjXmXFRyb7iJHPutQrxC6I1ZrtBVaKKuVyS4b5CK+/ZDy7x8MCEJRd11
	qZe+ygp0gKqcUts6emJDABlDmeJuq1jWCC76Dl1s0HNOAFJco8se6lzyDk1w+i+w6iU22rnI6kGgt
	laVkQ1+A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLfS-00000007VDq-21VF;
	Tue, 01 Dec 2026 11:05:02 +0000
Received: from mail-lf1-x12b.google.com ([2a00:1450:4864:20::12b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLfH-00000007V9z-3so0
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 11:04:54 +0000
Received: by mail-lf1-x12b.google.com with SMTP id 2adb3069b0e04-5c154a41f8aso961180e87.2
        for <linux-riscv@lists.infradead.org>; Tue, 01 Dec 2026 03:04:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796123090; cv=none;
        d=google.com; s=arc-20260327;
        b=P6SCixr0d4a9LSki1t4qporYerxNcRakBlNaJG5fIZDmgS6BgZUs0rRDx0rep3mp8I
         j2FSGOwxHh8ar36e5azMiq2NXs4fhWQNQR3bsnkPwbEMbhk9RJuqyFbDRCVXUH9DwJZo
         pzbf0I5UDCRLL2LhWmOfbAybMocxwGb+k/s3VMhNUoanBzJ6iFbVxcbs4DeLVduDYP0l
         yaXPSvUNrcx591aJJzDSB+muEA8jHKSxYEJepvVDsEnA4yJn2qzQPyo+I1hwiZNJkKA5
         uOfza3IV7Q4N3+RO8sBVdjAm9SbHnnYODHD7ttsUo4aoWfVm0eQOGXNqt6ymu61ylM2n
         fIag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zwOhsBNNkbBcGI2eUOxS4qjg2dhhOP5D2xs7WepUNzI=;
        fh=EtKIaLUzJeWZk1GpeT4mWGrtPa8vYnq1Z/nAelrtv6E=;
        b=lvdQrRzeoIdcLD9DnK3sD1cnlIyxWrRTgHc5uYUX0wrQlgR7WRy3YRvjqZzl27sOKl
         Yc/JXPG750FsCNJao0e7wUHCneT6HY/5xYQSduzzvSpmWd+r02q7ItX0SWgLk8ISL/Qm
         GeERXt8w81IXkqll7k0rMi/SaWkED6LtnCZC12+ecsJLeIzrDe29gicLD1O6/4K7YNmv
         w9cAQzo1mxSmEVaY9Z3KVuU69FLKJ0CPY3NkmM3l7il5jW7i5kQs/BKaIsJUe9AST/Dt
         D+rEsfYvVMw8oVHXQ8tw2x6YiRGhU5A7QI8vaDq2a9ZWKiNZsvMrF5hwgobndqvfHJNq
         EbJw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796123090; x=1796727890; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zwOhsBNNkbBcGI2eUOxS4qjg2dhhOP5D2xs7WepUNzI=;
        b=uYlD3gEeFTk/Oov7jk66kBD5yyqCvxTM/mUAImmsaeZ8Qbl9GsWth4+kKoJIyromI4
         59xAnTZTm/kfEoM7I7n2hu1ebmCakpBQGbsD56damzRwretBmBKopyzzNtWsMUl544P9
         8tQOCBl+0wPFaI8ITC3IUiAcUlazwCODlwMhFMwBEYZVlMe6l71+qw2J8D2jZVXUKa6b
         9nAlFvyBTPsYX1jS+ZdhjTp4l9I/Go70QqC/jE5Ug8uSQ1CEyvoTiKRue824kyHXM2Kv
         KzooL7iO7IJIqcFtlRDDiWxyAyZHLaWvkUaVyhG985auT86UR80U6L6HcWfJgyNXIGnT
         KgRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796123090; x=1796727890;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zwOhsBNNkbBcGI2eUOxS4qjg2dhhOP5D2xs7WepUNzI=;
        b=YJdu4FOEQotIsAsGtD2qXRfLVhKw3fMr1mNZqNgqD3AU1LyJ7HdWY1On7yeUPbBi3d
         Ec1E90fI2Voch9MeDFIY2YCfkUw/A3s7T1CBFGHF05RnoBUyo1uFdeJP6bPyHSgnAi7R
         rRmP6Fi2Ad9970GXXg+KHmI0lIE25Kf8TcadkV17zsiXP/68zd7M9hDgKClT+Meygxv8
         6huP/M5OzbsFs2KcJTLgYk/YIhjuK8Ha4hQuJcEU+5wC/zlv88sOXfgy8hl6yJWt7PIY
         FwiTivQpSMVXgxKO90XrgD7pleGg+8v/aL7Oy3S8VraIfKT95gaJyr8O21/Z/DfD+Ahd
         mHbg==
X-Forwarded-Encrypted: i=1; AL+hErHt7wzDy+qtOrGM9kAczdIw75ttfdjb8mhbC1UHwM44ApjAGNPYYYMjlN9Hw43fDlJ+z+oRZRnSD8pgqg==@lists.infradead.org
X-Gm-Message-State: APuU4Z9RMLisRxHHTj8UOqIgZ6gfPQqmsy+a5YCvUxKdh0msOm3qRYLf
	tdUMJVdUtJ0l5nq7hGUgL7CS8s7w8gpjImioAlqwvgA7QCvZVGhM31Y05JsuN8SZOffmah85nsk
	QZ2gdcuFpae1HYGprv2jFa5QnMXo6E0s=
X-Gm-Gg: AZFdTZcHXBCVhezxxZMYgPhu3A6GmHETN5g7klX4798MjciIbYmALhSiNg1wN8fyw3z
	sGKTSN7bP7kFXrTJLyN2vjycrvsRXq4QWxwWzPJmLPT6aa4JoF53KJxIpWz1A5XRIuhvECKPJrL
	aK834PTfb9jQHlVGEFrjFaqBCcdcfTXJSVNjDbv0brOLncwfQpyYWq384TO/mMI3CMpprcp7mYN
	gw1IXj41z6rnpcwj8+YCLOqI7s/u4gK+un2mGokvqJbpLA78RnyEDzNrduWpsbwa40mZSJCMFg5
	KnOPgVV/YqT+dOaQXjr8r0TaPawOnKhaAB9yjJcYumRF9yXnsz/Baab71vmBnT3rq3xF1BN3KHi
	BNuQGfaMKf8MJdvVDMdrChzCxTb3lxCCvDrRcR1ZRPEwbAygMe0gzLZctfmnAj9PT6iC2QWB1Ub
	uN8xcMvZsOsxTb9pVEQJ72VPGGj07tSxCHv9yFRCSYi+hS2RLlYBfAsZUbG+EPL7JGwBl1PdZCt
	51SF7qepVeyGTGot1k6kvxUsgxD4jfLbUyL9hVwtcitVDqoqG+hhY8lwmC3EH5JpDNGycRj
X-Received: by 2002:a05:6512:318d:b0:5bf:d00a:b6c0 with SMTP id
 2adb3069b0e04-5c1bc78eb99mr14314954e87.3.1796123089349; Tue, 01 Dec 2026
 03:04:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201042201.3199928-1-song@kernel.org> <20261201042201.3199928-23-song@kernel.org>
In-Reply-To: <20261201042201.3199928-23-song@kernel.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 1 Dec 2026 12:04:38 +0100
X-Gm-Features: Aa3M54p7tteeQlmj0a3cSz_K8javV2rt3HujXKL8GOv6GvzWiTCBXxm-Y2L0tzg
Message-ID: <CANiq72=aHwWOMrve4AOH4Xef_fRbozuSxr+i6cpukX32ia7ahw@mail.gmail.com>
Subject: Re: [PATCH v3 22/22] compiler_types: Move notrace from inline to __always_inline
To: Song Liu <song@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	live-patching@vger.kernel.org, linux-arch@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, 
	linux-riscv@lists.infradead.org, bpf@vger.kernel.org, rostedt@goodmis.org, 
	mhiramat@kernel.org, mark.rutland@arm.com, peterz@infradead.org, 
	tglx@kernel.org, frederic@kernel.org, paulmck@kernel.org, 
	catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com, 
	mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, ojeda@kernel.org, 
	kernel-team@meta.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_030452_487710_E6940CEB 
X-CRM114-Status: UNSURE (   7.74  )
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

T24gVHVlLCBEZWMgMSwgMjAyNiBhdCA1OjI54oCvQU0gU29uZyBMaXUgPHNvbmdAa2VybmVsLm9y
Zz4gd3JvdGU6Cj4KPiAtI2RlZmluZSBfX2Fsd2F5c19pbmxpbmUgICAgICAgICAgICAgICAgIGlu
bGluZSBfX2F0dHJpYnV0ZV9fKChfX2Fsd2F5c19pbmxpbmVfXykpCj4gKyNkZWZpbmUgX19hbHdh
eXNfaW5saW5lICAgICAgICAgICAgICAgICBpbmxpbmUgX19hdHRyaWJ1dGVfXygoX19hbHdheXNf
aW5saW5lX18pKSBub3RyYWNlCgpUaGUgTExNcyBwb2ludCBvdXQgdGhhdCB0aGlzIHdvdWxkIGJy
ZWFrLCBhbmQgeWVhaDogdGhpcyBoZWFkZXIgaXMKc3VwcG9zZWQgdG8gc3RhbmQgb24gaXRzIG93
biAocGxlYXNlIHNlZSB0aGUgY29tbWVudCBhdCB0aGUgdG9wIG9mIHRoZQpmaWxlKSwgc28gaWYg
dGhpcyB3b3VsZCBuZWVkIHRvIGRvIHNvbWV0aGluZyBlbHNlIChsaWtlIG1vdmluZwpgX19hbHdh
eXNfaW5saW5lYCBvdXQgb2YgdGhlIGZpbGUsIGxpa2UgYF9fcHJlc2VydmVfbW9zdGAgd2hpY2gg
YWxzbwp1c2VzIGBub3RyYWNlYCkuCgpUaGFua3MhCgpDaGVlcnMsCk1pZ3VlbAoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGlu
ZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJh
ZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
