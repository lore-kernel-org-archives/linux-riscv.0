Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80F8C606A31A
	for <linux-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 13:23:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Bqqe1NUP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=B6syt4ST
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NBzw8tnEwOh3LSs/cRZsr0dSNqz3lcBM97YG+5WRAl8=; b=Bqqe1NUPWg3QuEFD/lPkCU5ZpU
	QQuBbhRosWSCExp64bahzv4TAVPlzlhzYEOJPCrKoJM71tXtCSGZ2blUjDvz54NCwbWTufPw+LvvV
	6fGpCIeSztsZ5Vlg5WIIomb0/55houf+n6v0o+0aVqn7uIF42xFgf/qM6SfhpqKvYCVa1JUDnyFO3
	aDD0MZZT+ESM9kQBQiz0DhQgkCk947BCe7znV2QESn8ybWeXqWjfODd6HlR0XasXs+UPNgaFslgTu
	KthDioaw0Y4zoxnhCrXyYRuqjU3QL0Rf9JFv2ZQ/sAB1orqdvGGS+kkrvu/haxqT9YTIfeYgn+GxI
	bdL3/puA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMJF-0000000DSmN-2mUu;
	Wed, 23 Dec 2026 13:23:13 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMJE-0000000DSlr-07EN
	for linux-riscv@bombadil.infradead.org;
	Wed, 23 Dec 2026 13:23:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Cc:To:Subject:Message-ID:
	Date:From:In-Reply-To:References:MIME-Version:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=OlwJyUVXg8+canGSu1k9dL2l9qo/5oejJ9Bdtj4RgtM=; b=B6syt4ST8CUiTqJXgXevbYYrlk
	j8dARZKNXKnXBMvMpsuT8/Z7XezrmRdyW8KGV6tmyW66jHJ5S8o1YS4wCwQKRP7e5Dn95WWp0jTt7
	qqBS5FZxXeIkfajP773OOL2eYPQNnAgVGd1+66m8rwekBhNJKmeo4eqp//hrccGroWtACZS/tFGoI
	9sNGh+ejPXUTUiWoALtkuFaAj84qZEf0f2tc2nlNDCIqPPV1NuDID41zNJEP8orpYEY9f02t56DcF
	iG3ArzSSwCg5IE+ESwc0MexSpFkcRHbimTq2m6DKbLL3AmveesoFxyMSzFODPeYlhZQPoYiGJs/2A
	tFKFDOQA==;
Received: from mail-vs1-f48.google.com ([209.85.217.48])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMJ8-0000000CHNX-0USx
	for linux-riscv@lists.infradead.org;
	Wed, 23 Dec 2026 13:23:10 +0000
Received: by mail-vs1-f48.google.com with SMTP id ada2fe7eead31-78fb1fb9508so1599577137.1
        for <linux-riscv@lists.infradead.org>; Wed, 23 Dec 2026 05:23:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032182; x=1798636982;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OlwJyUVXg8+canGSu1k9dL2l9qo/5oejJ9Bdtj4RgtM=;
        b=mjuo8hMma87O5wr1YYE4PDhYbDR/RlO6nCWiYO/l+APNjDQwC9p2jF8LLFzousVv1j
         blgQbobTcDzY4dOuK/v8yX1ELTloi2yKtHU5bVmp44383amSaOYq9jke/1OmBGikWQ1O
         lL4gSasSAfskeQJrBtccY9htSgvbw7+5q/gJHZ792D7lLkiK9PfG4ap0MMMVB3bZnFIl
         tJO5qdCXUCst/sliGBhkK7Cz2a5CwfaT7leVffPvMwARH/YBjNPjrg9d9T3I/LoWHuxk
         /aHnVaMMwT8bTi6sVrtMtAycdnMtI00X4eAYsu3QbVWOoiCj1uGPsoh2OPRpbLUHA4mY
         AxcA==
X-Forwarded-Encrypted: i=1; AL+hErEYc2GM0TLUV/zn5RjeKsVITpzjHybFi/stIYNfuO6qPtN5qj+lKfEXx/JmeGR82pJghDDs0QdInXnodg==@lists.infradead.org
X-Gm-Message-State: AB4q+uGOjWwouQ2DQhz3MHLb9K+APWGEJ4E7c1MHGd4VYdb2oOnS67eK
	3nALTTqnU54xPVz9gKt1o/lWLjZqmLA29PQGl7geGZ2c63A1Bz9wUpGG169mBxi+
X-Gm-Gg: AZFdTZe1ltc/llVeoZly3QlpklkDf1OWvRDnXgbgK1lz+fuJan3g1BuCBPXUg6EinaE
	WQixr/Baxj3bKZiiaJ5KQNUKWlOf7ANBhSRbj/4r+1nUiStEI1f0nu5z5uR/kLlSi0ehCJjPsuf
	nNmKRvDkK5OEsWgTRkWtTMnMT15mCuwar+e6txwiOGk1MXcubrfooKnLUuH1HNGOA2M4xy14Lc9
	7lNN3gyPw7SRFQ4Yo4brPDUBh4LxWHtoF9S9GIiuaUoyCw7Eg9BrkkD9lLX7+qrZ90oSBf0r6rZ
	BJU24wVML5A+ueVteSuNLytKE58CCcKJz+zWwcyHcQ7iMqFrTeRwcODhdB1Ag/iMh7lhE6/DJrR
	JcpIhjX9uMYvw8Pnl3cxzMTxaOFpf0m++Cn7odXA0SyLgjRwLvamMnbeKgarB2HnxT+cMi/j04v
	NDu/vkdTUC1HARunfiurmTSZMu19vvejtVAinX4psiDzA4tDLHlXplKZA/4aEuLmG3IgRmt2J43
	eGb/PDWjnodPZHv9qhbHgo4egu5q+T4SmsPz/o1gqV6lYF4xq0z/i5sH9sp/aGjO9KZ4xuZtti+
	hyM1thT43s4/7AoDpo79FWNzL7R4oPxm9TH1Qq/42DJDO1j5CTq2ex1qpaluPRag0XZ4EzKv7wW
	2TtoXORiQnCRJDg==
X-Received: by 2002:a05:6102:5681:b0:7db:383a:a9ae with SMTP id ada2fe7eead31-7ddbc09aaf7mr1668608137.15.1798032182497;
        Wed, 23 Dec 2026 05:23:02 -0800 (PST)
Received: from mail-vs1-f45.google.com (mail-vs1-f45.google.com. [209.85.217.45])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a35922cfb5sm3470641241.4.2026.12.23.05.23.01
        for <linux-riscv@lists.infradead.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 05:23:01 -0800 (PST)
Received: by mail-vs1-f45.google.com with SMTP id ada2fe7eead31-78fb1fb9508so1599556137.1
        for <linux-riscv@lists.infradead.org>; Wed, 23 Dec 2026 05:23:01 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEsQVnk7fkIw4dBV0yiZvna5ksFaLrgTRNipdT2OAinSXzkx8B/Zq7KXYpHKmNfB0mdsByw9xtHp6H6hA==@lists.infradead.org
X-Received: by 2002:a05:6102:2914:b0:7b1:3ecd:3d8d with SMTP id
 ada2fe7eead31-7ddbc09a726mr1553632137.7.1798032181136; Wed, 23 Dec 2026
 05:23:01 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260818231646.804507-1-wfelipe@google.com> <20260818231646.804507-2-wfelipe@google.com>
In-Reply-To: <20260818231646.804507-2-wfelipe@google.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Wed, 23 Dec 2026 14:22:50 +0100
X-Gmail-Original-Message-ID: <CAMuHMdVTqmXLZ-Qa=2Tt0kOgf=M1QO+MLfCgzTEf9esZoO8vOQ@mail.gmail.com>
X-Gm-Features: Aa3M54qW2PKIq8X1gOX_bMMwu8uH8L3GvzEJLg8Kf0z8UDOK2nk44wanzzIIVJE
Message-ID: <CAMuHMdVTqmXLZ-Qa=2Tt0kOgf=M1QO+MLfCgzTEf9esZoO8vOQ@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] init, arch: make CONFIG_COMMAND_LINE_SIZE globally configurable
To: Wilson Felipe Pereira <wfelipe@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Arnd Bergmann <arnd@arndb.de>, 
	=?UTF-8?Q?Maciej_=C5=BBenczykowski?= <maze@google.com>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, 
	Alexander Gordeev <agordeev@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>, 
	Sven Schnelle <svens@linux.ibm.com>, linux-arch@vger.kernel.org, 
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
	linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_132308_944599_DFBB1263 
X-CRM114-Status: GOOD (  20.42  )
X-Spam-Score: 0.9 (/)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Wilson,

On Wed, 19 Aug 2026 at 01:17, Wilson Felipe Pereira <wfelipe@google.com> wrote:
> Currently, s390 has the ability to configure the maximum kernel command
> line size via Kconfig (CONFIG_COMMAND_LINE_SIZE). Other architectures
> define a hardcoded COMMAND_LINE_SIZE macro in their setup.h headers.
>
> In some use cases, such as netboot kernels, rootfs configurations, or
> larger initramfs setups, a larger command line size is required. While
> for embedded workloads, it can be reduced to save memory.
>
> Move CONFIG_COMMAND_LINE_SIZE out of arch/s390/Kconfig and into
> init/Kconfig under General setup, and update every architecture's setup.h
> header to define COMMAND_LINE_SIZE as CONFIG_COMMAND_LINE_SIZE.

Thanks for your patch, which is now commit 1187dd34054e6815 ("init,
arch: make CONFIG_COMMAND_LINE_SIZE globally configurable")
upstream.

> For user-space API (uapi) headers, wrap the definition in an
> `#ifdef __KERNEL__` guard and retain the historical hardcoded default in
> the `#else` block. When user-space headers are installed via
> `make headers_install`, unifdef strips out the kernel section, ensuring
> the same value as before for user-space applications including
> `<asm/setup.h>`.

Just wondering[1], what happened to "[PATCH v5 00/26] Remove
COMMAND_LINE_SIZE from uapi"[2]?  It seems all parties involved in
that series were CCed here, too, but no one spoke up?

Thanks!

[1] I still have an earlier version of [2] in my local tree, so I saw conflicts
[2] https://lore.kernel.org/20230306100508.1171812-1-alexghiti@rivosinc.com/

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
