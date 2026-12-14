Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 174BA606A31D
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 18:53:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bUDarOFJ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=BwXiYlTy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AwGisUOKPutMb62tRvsvBZnc/dFrbu2epRkJHkT2Fiw=; b=bUDarOFJgs57RywHWjnyJaY1vw
	LKh/3ItzPSlHA6AmzFwXeK1ekE4WJiJ9haKz+tF45V8weKsGWNRwJarCzQQDRuzqDx8eb2RaJtRG9
	+Nv3gHC55bdgv92PTyv2nff1sL/rQzFpxojgnQdtpPUqKBM/fa1JX54sksZhBwbUS3zOVI38XjALM
	NhtUR7N4Qi1U2iQ3tPmVisesIk+tKcJ+DAxYx9uRupSWFXlYGkOpu/oGosAo5za4xBbLozVUAiYzb
	4S48AgOoT6C9kaqmncnlleAMWyVlDyxAmrc4tT5y/a+dnaLNjEHaqcdZb2ww2E38O5r6Lz0Ejs2Mk
	uurHGPxg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdBAU-00000008ewh-3ACS;
	Mon, 14 Dec 2026 18:53:02 +0000
Received: from mail-ej1-x62b.google.com ([2a00:1450:4864:20::62b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdBAS-00000008evz-1gWK
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 18:53:01 +0000
Received: by mail-ej1-x62b.google.com with SMTP id a640c23a62f3a-c55ae474103so551079766b.3
        for <linux-riscv@lists.infradead.org>; Mon, 14 Dec 2026 10:52:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797274377; x=1797879177; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/wgbGu5oLbk7ijOiXn0oZFE7R5q/ZEiWC2ywU9tz5CE=;
        b=BwXiYlTySoHVFcgSOPh0amlk3j8+eGnBxtnoHXcMnOF+nQM7b3gIwYwwUfPAi+xfWE
         NtqAmhHZLQNKmPYDDseHnNjaihIpkh/ZyPO0/oRZrJFs/i7/nXTgDEisdlObgx2DDzPz
         32t+fnb6Rnkac6nwRB0ilQx75sR7BHTxNzZfc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274377; x=1797879177;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/wgbGu5oLbk7ijOiXn0oZFE7R5q/ZEiWC2ywU9tz5CE=;
        b=embQDUlk3r1SnJ3Y1tMUmsjiqjaN1q6nk9ADOoTXVlLCm3tOEe+J2oKYwmILLEFkcV
         48YR6epUgEQYipdKBe5JQLYk6+Bc6N2fGDkHX0mbYzxm8z1l0tIzbVNFRK0eil/nDV7I
         3WKpn5kTLsSotnrXN4X5qkKdFUs8QxWlGYOfm1XuzinzFn5VcereinPzjDU6S1E/hsbq
         nsr7REqItQLmtth4pD2JKvNIh1PaDrUKBK7wchWJ75wwczQfMk7zFwF8wcmVjGNx2tuY
         o6LJ6UqzfklXpGktmAZ0gE0rSNy4P9BHXBRyX7JedlWs1GOD1IMt5ZnjkTOsux0waU1D
         TmnQ==
X-Forwarded-Encrypted: i=1; AL+hErF/pyAx4xsp/591BARWX3cu1PqCx0xNI21P6zQdxqk/nO5twqNaEZEmx1UmdMTBT5MAZ0zQTObXpPTSCw==@lists.infradead.org
X-Gm-Message-State: AB4q+uFXZhhNjxuNG5eF9kRLGNbfmx2LYPLSEVXHSMPxM9PE46DwIZ3s
	wJ726+A0DhiDgMvVnkxC0ED2fEZpkktEqiKTNdS2JaS6ewJi9mkw9K1wqK7HKh4WT6bh+BTc338
	x0Yizs4s=
X-Gm-Gg: AZFdTZcHWWnoNSI1buFZcvFlOYLPp3K3gZhKwXH2UaXxO56i2M7UhUEYmJIaIfF+TCa
	1sA1+QrLOiZ0/8FTDH28MjFEYvB5Y1WaB1HwNUQq+eekt4ZSZ41SGBb4jI4hEwI4UfG4d2b+gpQ
	jsZcm2BBby8sO+szYMD5rS4Pt2ndAMOvge4exSHQLiQLg/4AuSEzQLsChyFAEwf15eX1KQAunIW
	4LwV+r+5tLyEdOM2jXUwrqrXSLXgfa0zLr8je7Q9r1CHE2P0i+Tqq28B21QAGkiUD+aYhPM2fek
	I5IUSBPyeBsrdxZRwJlPfALEdg2ZLn7qybKtO5Kr+ycQ5hEqTJdVcIYho5uY7k3xgVSPpbv4rGv
	JDKzjwEUH4YO5mtafgLQk6sLMDueG0CNIl7+5JYe1ndr++F4wj1mD7vzrOsltSOaT2yxB0RoBT2
	MaGs8VCJaS1CkJd3RFGw7BpnKlpANWiWoaL9PcHaAYgWoE8vQ26XR19oMZ1CkNG54Ze/MyHemvs
	ozy+m3d7qq5DfPI4+7jt3hVL3nKTop+FmJJGvxPvqHjidILvYfHhKMmOnUViFxONEYi29JEgGVo
	Li7Ccy3YRsoRw8OgjjqS6TK5zc9WSWucufqbCJzrXN7WmFTpH2/YYd1Y+ppIRRf63fIFZb4rIvK
	jFZY=
X-Received: by 2002:a17:907:c17:b0:c52:58d6:d69d with SMTP id a640c23a62f3a-c55f39839f3mr445815366b.39.1797274377476;
        Mon, 14 Dec 2026 10:52:57 -0800 (PST)
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com. [209.85.218.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b68b5sm215238666b.51.2026.12.14.10.52.56
        for <linux-riscv@lists.infradead.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 10:52:56 -0800 (PST)
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c559930c761so517387866b.2
        for <linux-riscv@lists.infradead.org>; Mon, 14 Dec 2026 10:52:56 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHO3TLhRs29dXKWLgLlQNN0kWzwdLeaIUk1BdCqXAgIUahP71dj7XO4ssP6+kfPG//tiIjd1UpJGQhprw==@lists.infradead.org
X-Received: by 2002:a17:907:c490:b0:c51:ab6:1c73 with SMTP id
 a640c23a62f3a-c55f384cea9mr466715266b.23.1797274376076; Mon, 14 Dec 2026
 10:52:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
In-Reply-To: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Mon, 14 Dec 2026 10:52:39 -0800
X-Gmail-Original-Message-ID: <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
X-Gm-Features: Aa3M54rod09SwOamxAWp4bzvJZxeybNbDfk6rOZy_4JsSLVgURuXPOSHPsjFtSA
Message-ID: <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
Subject: Re: [PATCH RFC 00/10] lockdep: don't allow page faults under marked locks
To: Christian Brauner <brauner@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Josef Bacik <josef@toxicpanda.com>, Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, 
	Thomas Gleixner <tglx@kernel.org>, x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-mm@kvack.org, 
	linux-rt-devel@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_105300_445222_AE284167 
X-CRM114-Status: GOOD (  14.87  )
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 at 10:39, Christian Brauner <brauner@kernel.org> wrote:
>
> I'm not attached to how we solve this. This was the most obvious
> approach to me but I'm not a lockdep expert. So guidance welcome.

Honestly, I'd prefer something that works on a source code level
rather than with lockdep.

Don't get me wrong - lockdep has been an integral part to getting our
lock ordering working at all, but at the same time the whole "test at
runtime" has always been a source of serious holes in the coverage
because it only gets those common paths that actually get test
coverage.

So it would be really nice to have some *static* checks that don't
depend on particular hardware or configurations.

The whole "lockdep didn't know about X" is just one random example of
that kind of lack of coverage.

I wonder if we could have our automated friend simply build a full map
of "this functions XYZZY calls functions A, B and C while holdsing
locks X, Y and Z", and then just generate a complete lock map across
all architectures (and all drivers).

And then statically see "look, function Q  does a user access, and it
was called from P -> R, and P took lock X which you should *not* be
holding over a user access".

It wouldn't have to cover all locks - you wanted to mark the
particular locks you wanted checked anyway.

Hmm? Wouldn't it be nice to also catch those random ioctl calls that
nobody actually tests because they are special cases that are only
used for some odd thing that isn't run on the test servers?

              Linus

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
