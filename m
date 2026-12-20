Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF50F606A31A
	for <linux-riscv@archiver.kernel.org>; Sun, 20 Dec 2026 16:06:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yiQ4vS3m;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=MS/aQQ6R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DsuUZ5rw2QIYRGowymK6dALUxyfj+un9eVI1TKRW3Aw=; b=yiQ4vS3mMHdBa0SPUALG6KN9lz
	lxD50M/qRv/XNiacjc30ZG6OgnG/3HQxaNM362xJ0CCnKdE5WFafl+A6V6Y6UDJ8TiCo2a3xDX/LJ
	L3LfBOJVp1ZKkaPAU2cc3KCC7okPyXjTP9Qo+mQBHNXDvzL6C42jZ45cCIKAcmh3cRksZlzZ+Nz8T
	HuivuOKia8NgjpV90qIJEyklHacpxjlkwkqymdFWJombhxd4kPSjqLwIl21gWSd6T606ubpclXXbc
	9XTtXlanybs60MXhJQ5UjLIWgKNQiW5FO8W79V9iz9KvbMeg6MvCLhiv7z6j+8i5VVafa9rJVFbtC
	ttV3BLWg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJQT-00000006Wc6-1th9;
	Sun, 20 Dec 2026 16:06:21 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJQP-00000006WZH-1V2j
	for linux-riscv@lists.infradead.org;
	Sun, 20 Dec 2026 16:06:19 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so30755155e9.2
        for <linux-riscv@lists.infradead.org>; Sun, 20 Dec 2026 08:06:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782775; x=1798387575; darn=lists.infradead.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=PYjZMC/foKP+FBeM34ABs9aonOhtqNcc5LR3zr0/sVg=;
        b=MS/aQQ6RCpvT6x3abnYABX5PgPLe4/8HhV6HFXe6UgGNqM5aM28tJ9Qit5L3ST96q3
         ZHTFCjdlfpHRFugmlD8Po39jR5r047hQpMsJ92tGsbv6l308qLMI3iwrEO7p+yEtToYn
         fijmdjANAF1V8NjLqFEwF9SjVRzjp7/vnLqqI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782775; x=1798387575;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PYjZMC/foKP+FBeM34ABs9aonOhtqNcc5LR3zr0/sVg=;
        b=SjulsZvuarNxd/uGpzzKTrLtV+9G+22SKY5qSapm7iL+NBDED796cUAqvx8k3PzunU
         1ldqdpgTuHgJ2CkTXo7mpAMO8zRERDC73q10CltJF8dN2pm6dwtXbSIb/erBB/s7s6qU
         0KV2iAs6/7fAYDsGDkP+I30rSlfzg19d3u9r0TEB9++JwGqe0NRNgYKpIjQwQ9b0VQVy
         Tr98UO+moO+Zz8HfX0RXAigJh52tN7gEheqOKVUjX05VJL2cms1B+gWrrx3qBhUW72Qb
         OCe856/yLyNfv97RE1N7AtiPpD+2aJeTwWva30gF3SoTuoZBJbwCoFq6bnpc+bC6I2hn
         Sk3g==
X-Forwarded-Encrypted: i=1; AL+hErHjOBLo/NRhcAajHvjBpHWjRFSZfzc3hSDeGJ1NW9acKpegxX9RNm1SNKrJIsBjPg0Sjjs3243h+qFbwQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uF1u5twqrPKoMk86WiTJBmmhUf/iDJrTAKFG96ZOC/BN4eXKBlP
	uPkR48zc07qIt+iaxRiZRzelppmNWtXlsaBprun9iLferabN/DzFUqwluJYl4HZnVSE=
X-Gm-Gg: AZFdTZdcQgDfx4NFbIFE9qzrJ/kad+/ZbT/qfxysWM1cEILq49tqz9tum5JBk4mty1P
	h+DtPtZNRvPOthESgkv3eQ0oBQIiBero+e/AW/SeoIdD5EQ6HD36MtPFGcHYz0pbDAnfa3z5Vp0
	T7RNoF1g7dw5+rCIkNUI5TLGaJm4M9O9KL11DH7B0lTVKZIB1KC1yRhwrxCgch8z0QhWWw8BUR9
	oXWdq9EBHVWQ73AEylJIF0czTO5RykGidKWfMmKleuDCUoBcyzF5BJK37gRuSM0VxgpmGACpi/I
	Zk80YW7uDyWyFTWcY9OPLScdwA7CyMx9AUTKiB7SxGzhY7jZXXYxesmOeF24C5ANXk3RSwPOWIu
	xcs+DZsAsVv9LOX2Qj/EK/DPDNeOFOzQYOtUHUytjYv71WF4VHNuREOMYfFJ4I/eM2K6t+W+76/
	VAMyQjRAghphKu4IbWhBIIPrSdGMM8YiMvo86OrCEtLwhCqj2YSPJF3M0lhHSLhkqwbWqhqvlqb
	oY9oAY9kHwTcmNaPRiXMDc1AoxOjS7gKpVQidzrHg9/qKQ61tUCscSRqml2pRwKPeuRbptdCibF
	KNZiowhvlgYEaca3668g0UkpV0Xwl5i2E4+ytexPojzhtkPy36bjSq/rloYgiZzpllhmLB2V+p2
	142b8QcrFNpxQj0wsG7ZShzFuAc7vT66Ojz/TW0NYkSzAytGKl0czYYufTk9P0ZSXdiPFQRgXD9
	z115Np00A/WS9DmanovKZYNaC23931Wb4TQp7HvJJmjw3JLoW3cLiHJB4Mgrvg4kdReMYFjwfhQ
	Cwqzy+DI5VoQIUBP1KtrznpWakIWiVXJq5TcQSAi6OfNsGcJ0j6+FzSnieJasX4fg==
X-Received: by 2002:a05:600c:4e91:b0:4bd:bf11:c3cf with SMTP id 5b1f17b1804b1-4bdbf11cab5mr28171825e9.16.1797782774562;
        Sun, 20 Dec 2026 08:06:14 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056841sm117593885e9.13.2026.12.20.08.06.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:13 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:10 -0800
From: Chris Down <chris@chrisdown.name>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>, Jeff Xu <jeffxu@google.com>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
	linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, x86@kernel.org,
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com,
	sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at
 boot
Message-ID: <ayf88sLKTwsm7NuD@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <axrTVeU4vOf4hM33@gremlin>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <axrTVeU4vOf4hM33@gremlin>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_080617_409846_0847AB68 
X-CRM114-Status: UNSURE (   8.13  )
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lorenzo,

Thanks for the review!

Lorenzo Stoakes (ARM) writes:
>Andrew? :) I don't see anything on-list about this, so presumably an off-list
>request.

Yes, that one was off-list, sorry for the confusion.

>Can we not just have that change be part of this series?

Sure, I'll put the move back in for v5.

Thanks!

Chris

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
