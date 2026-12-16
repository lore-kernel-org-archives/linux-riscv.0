Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF086606A327
	for <linux-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 16:13:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4iCgNJIb;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=FVBiKv+l
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=m5lDvRuiatSrMmzm2vXBbIwy404r2K5oEG4RXsS0Faw=; b=4iCgNJIbnueC9Ndh4/1zuP/Hle
	JcNtLqHbhCuSABU3pl9hxUN275luL/3AGi5HPpjzd4uQj6Hn7sYXwDRIJBwC+1QI435b1b5Nwj1x4
	qp4EdNSee0ZaJYv4MFYnZ8V7YkI2yh5j3yji80aUHm/C7YAWb8ZzBBb7T3II/wNdSefe8mCtDOHEs
	Xi/K3rKpdAtLhlikBjuMi4L4lu5EmRP5mqsWEqWEfjMtg1Gh2h1MwmhHRTrr4CbQw9Rir+4tVJCtD
	W4fkdWmhwYTgFJhINBjEKppdWnpEU66md6qFFI3wDRadYy3wgD3aGfJgMRm3vzolAcYZLJGxW6pki
	7zmaO2mA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrdO-0000000EKZV-18wr;
	Wed, 16 Dec 2026 16:13:42 +0000
Received: from mail-ed1-x52d.google.com ([2a00:1450:4864:20::52d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrdK-0000000EKWr-3Uhx
	for linux-riscv@lists.infradead.org;
	Wed, 16 Dec 2026 16:13:40 +0000
Received: by mail-ed1-x52d.google.com with SMTP id 4fb4d7f45d1cf-6c93c3accdaso299553a12.0
        for <linux-riscv@lists.infradead.org>; Wed, 16 Dec 2026 08:13:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797437616; x=1798042416; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=75hSy7FMo/G0jPtGXjoiGtYtCrRD9nfrWMyWSHSUrQo=;
        b=FVBiKv+lbqluXDkDHEIl62eD5ATNXmbkiEVTUwzP5GpdSTBUMB1hBk8jTdK1fdPIBW
         FkT/gGg6UOez/LWVItQC0vwuHjB0g3R/aMELpFlGSZXXQ2+Y1ZUZ+YIVHxCfGgvs3weK
         eSOh9je2vdMR6PfgtaWNGH6sLqa3pYreuGI0U=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437616; x=1798042416;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=75hSy7FMo/G0jPtGXjoiGtYtCrRD9nfrWMyWSHSUrQo=;
        b=Dyxhjtv06L3oFTIWS+ESg64AQoDPlR2kaB+I4AdcdV5qsTsudCC8lb0PE2oQOAkVZZ
         DgErV9i5YwuCoOxV0/vSu0KM4JevaMFBzwbq1vxOzUHndB9ysbn1hUa4cafZp+cmtXwk
         e3C7AMBBlW/RI6xz2fS0I+Hiaj/oOUoYFBZfsP32iLlGi4ra7T6C/95U9oWdICsivDjn
         g1r/ihlI/vs64fQXKUZ+/Wq7TbVoMdrOrBGrOC+2X4l1Pg3OX4oHbBWtpv9i52Tn1tvC
         C+tgGs+kKAeihnwKJHCJfTBA4tYxKPIZevLULyow4IZs19MHpDz8vsujMu8r89yLjWkD
         qgHw==
X-Forwarded-Encrypted: i=1; AL+hErEN/teKBxu8QSdfCdZIzX29piAQgd+vB9iEmyJGC71W8F3oS7QaJ8Fb/W5PQub8Qy9NdMbX7/h59MjuhA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEZqyYwCvSTveI6+S5v3xT9MbYDzmdMlQCnLL6A3AC8+ViCjamh
	IDzIUY8it8G62DckgEmAZiftxnl9zKpRH+0Pbz6gNMA9Veerbmzwyqv5xc+GmfPMSICOdpZFddV
	WKFUUlls=
X-Gm-Gg: AZFdTZeIlqnmUxlu+nFmCxYdQsWP7XMErDbakuCKdYZBrxxmrpoFVIw/hOfaMVGKvwk
	N1xY3EvW8a7NzUJjz3SeWySKtVEv/FyDazVtt+JSP2Z4eUEOiYaZh40aBgXs3XMcwkADIsfjZjb
	8js2yriWyVGU7VpCFboYlqv1qee4i2Wim0I8ZMO6ntJSuH9o+b0hsNy+3W7dXsW3dtipIn1G1P4
	QKWLL43a/8zhHPk9py5C/Dm8ovBgSr3KJCRSVhofJ123fH6OHXrW8/PNyufOOxExbF7iOtTS4/K
	2o4W2AOB9j+9QPTP56zhJOKhaGLt96ShsmM0dGP3gdq8SslfxuoIjOFYqmWqDDLBcGVmdZbBUpQ
	nXPiQ8+YIZUpe1WEGF9XEJ8KotLAMff7vqf8bCW6QF+AgOvagDO0YTiU/+pXHugOK8H8U0+Q1wh
	5NjoaseiFjwbocthyqnhzENDBRYlCehtt6u137fSYhKoPcVdCxhJFK7rgkkwvX4S3NXYxFMPIaA
	/yFBQ4Drs6FWh4Fh5nmdaZYPcrHR5mX5BzdW2dsGa2+K9Sk5GPQgHEaqI0XS9wUWOIb6TkU//UP
	59WYucjB/4q1K9WY7wpMQ8oeqMHsH7XW0q54r2q5haKdwEBiXyC2J3fE1DK4HbZYnhsQbAqNNVT
	boDZl62TDnmDImsLYZe+s1+WH
X-Received: by 2002:a05:6402:f2a:b0:6ca:c338:6f with SMTP id 4fb4d7f45d1cf-6cac3474525mr20909a12.19.1797437615647;
        Wed, 16 Dec 2026 08:13:35 -0800 (PST)
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com. [209.85.218.48])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d7cbasm2042853a12.32.2026.12.16.08.13.35
        for <linux-riscv@lists.infradead.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 08:13:35 -0800 (PST)
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5578d07096so34597466b.1
        for <linux-riscv@lists.infradead.org>; Wed, 16 Dec 2026 08:13:35 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGekXq9SgDEjS8xbuDJry/tpOUnxLeVy4DP7JWs53b+/iyNWFQuHlPOsb8vUuB9H5hptsEnFfg/TG5aOg==@lists.infradead.org
X-Received: by 2002:a17:907:3e25:b0:c52:7629:a9b3 with SMTP id
 a640c23a62f3a-c5691ae254fmr32642266b.25.1797437614863; Wed, 16 Dec 2026
 08:13:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
 <20261214-relikt-mahlt-entzug-3b9aa0297eaf@brauner> <CAHk-=whAPMSs+1E=q4YWuek9JNNgh-ECNT3uV_dve9BuKetqaA@mail.gmail.com>
 <20261214-privat-gepard-beunruhigen-2b625f5924da@brauner> <CAHk-=whxFoJnzA8hTBxYnJ6DAQFz65JjunYQQe1r-rCTyJQzcg@mail.gmail.com>
 <20261215-viermal-tonfolgen-wertbrief-c74089a9b28a@brauner>
 <CAHk-=wiga0c0GSkx4ZEGN86BT=aE-83K9Pyy+u-==MavJuhPtQ@mail.gmail.com>
 <20261215-degradieren-barrikaden-beflissen-1e23cab20140@brauner> <20261216-verbal-kakao-unbefangen-d31537778a62@brauner>
In-Reply-To: <20261216-verbal-kakao-unbefangen-d31537778a62@brauner>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Wed, 16 Dec 2026 08:13:18 -0800
X-Gmail-Original-Message-ID: <CAHk-=wgtQ26wYC8UR2Nd9+C0O16r4Z0Pzbat7kg-MiKnCARvmg@mail.gmail.com>
X-Gm-Features: Aa3M54ojvjAn1nTdVssKOJCjWgulIIGJNQA0YC4CZs8e_JdOIO6txFkY2SB5EqQ
Message-ID: <CAHk-=wgtQ26wYC8UR2Nd9+C0O16r4Z0Pzbat7kg-MiKnCARvmg@mail.gmail.com>
Subject: Re: [PATCH RFC 00/10] lockdep: don't allow page faults under marked locks
To: Christian Brauner <brauner@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Josef Bacik <josef@toxicpanda.com>, Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, 
	Thomas Gleixner <tglx@kernel.org>, x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-mm@kvack.org, 
	linux-rt-devel@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_081339_013612_5CBFCCA9 
X-CRM114-Status: UNSURE (   7.37  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026 at 08:07, Christian Brauner <brauner@kernel.org> wrote:
>
> Fwiw, I've PoCed another approach that allows us to catch this at
> compile time using clang 23's context analysis. It's quite obviously
> limited to one compiler right now and a rather new one at that but it
> does catch it during compilation which I find quite appealing.

Ack. This looks sane to me.

              Linus

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
