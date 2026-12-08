Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D240606A684
	for <linux-riscv@archiver.kernel.org>; Tue, 29 Dec 2026 23:36:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=da3O4Owg;
	dkim=permerror header.d=gmail.com header.i=@gmail.com header.a=rsa-sha1 header.s=20260707 header.b=N46CbrtL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=L4PZRx9VIbY8l0Dpwaey3+cyTvCQ33EFvU7CPhpnUvo=; b=da3O4OwghdkdWx1fooDSArYq1p
	h3qGEgFkkmMhuwhgzPSQL14F3ayvIq9UUwtqNsRFlU+K3YGPjWYHrEXOGBYQS/ha+fFg951vJ0++a
	1vvGj8ybBOGM7wKs593UpdL93Z2RhCgiLwkNnbLf0na+xldfbN0Lz3rFFbAwoCn3SOYn8Np8taqul
	BJPbIfFDDe2O92nm6Q8N0Q8LyXS9yDrf9FlxTAkveQfHRRC/pjaQWymyNvxunFuvZMkMT4BeAFs/T
	WoVyRaHZ392GDxj1wLqT9NHfhbI/pLJYIwE3emuI+0A8VuCayNBQVeQ6X/WKJp5rgGInGmhq9aN8/
	2PVLJorA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xigjI-00000004mLt-0z9r;
	Tue, 29 Dec 2026 23:35:44 +0000
Received: from mail-oo1-xc2f.google.com ([2607:f8b0:4864:20::c2f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb17w-0000000ABYt-04wc
	for linux-riscv@lists.infradead.org;
	Tue, 08 Dec 2026 19:45:31 +0000
Received: by mail-oo1-xc2f.google.com with SMTP id 006d021491bc7-71ab5e64742so58610eaf.3
        for <linux-riscv@lists.infradead.org>; Tue, 08 Dec 2026 11:45:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796759123; cv=none;
        d=google.com; s=arc-20260327;
        b=QXpfQThts6tdFk3sK9GpChD0LVu9RbJQjyAHCc+af4oQGSmZ9N6pJrUoJQffTuuZer
         xgSSI25MCbtmLLqCsdbc5Um5RZxpgFm1Jk/O0s4Eop4peMfLDcEL3CA6HUbyUt6TXvvY
         p3wUMQqnizvUpPSS5Yk/ZrpCbUO6/ugf8PRjQBrU07J6RTX3tsGDG1FLHNuGLozNJsmh
         ClFbXum974HNbx2Vxoh6TBqCdnk2BTauGiyQAHU6xjkanmlNZ3XbtbdqyYR3PM2J0GJ7
         yOotUZcP5qY9NsJGG0RI5Nj1FAgptrw1szAdhDknYkmDzkjZtKAYeosHmVmoYQyMbhUI
         7DYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=ZnTKfTKb9uXOzv7jvTfH7BS8RHaIBIv7wXBRdiqddDI=;
        fh=SJXjoBFTYV4sPUjsbtDYJwCOjNoTsHxJZiqU82DaQak=;
        b=jTL/pw4K7Ae8yodw/H6rV2R6Bxf+/EVA39wlKn9XKS9cbZMO2fmFX3tOMrgaVrFeMG
         5IBUbYNp1YPF46NJtR0Gg+E424FBS6+IvRGjXgngOEqSlvUU2fdCME2zDUQYL1U+EWmc
         WJNIlyBEx9rA2j9t1c2B7XxBf+oojQO4EKdaWb+EwPKzLHXFvW2u5qDRB4P/prhuSJ26
         ZBgwSsC+yxkT263fCV/Vy0lq7LPnniuJx1j2ID77lvaJbN/eNthVgLwIXcSoY8MEw2YX
         JVuLBGmItdVzC1eyVVlJJR+F/nN8nJJSym0BVtoBCW6U8GpXpB8OFowIOHjcum8FFy0T
         vcQQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796759123; x=1797363923; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZnTKfTKb9uXOzv7jvTfH7BS8RHaIBIv7wXBRdiqddDI=;
        b=N46CbrtLLnoaw5I85CU6A/PZ/3b3KnCbo2Qvc0WXb5kDYKq7oNkN6Z1pz7fL+uMemw
         JX/9iY4q5Wit8sijWyC5f2xxyi3EJPt+IismwVH5u0UNwn6paBR/xDi5Q+ef+MS92l0D
         h6s75qqMWtn1GkzOb+tbeWFRvgx2ysO6UskUz2+TE6hxFn1JeGlOGjnfTCUguK0iSQ6w
         +fYLY5Wxk2j/difGgx13ac0rTEnZQhn/OLtRNo5FtxQZyNAoZbzs6D5QewfevQkCrm8z
         cqW7q4Y7DfUt5rGMYP7Sb3haeuFZOPjWFLFgk2c2zmZXVcCY+LptAEwct3ZXFDfBTLcT
         cUUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796759123; x=1797363923;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZnTKfTKb9uXOzv7jvTfH7BS8RHaIBIv7wXBRdiqddDI=;
        b=Xw0sCEE0QaPPlZCoKBjetcyV9GMyoENOnWjHb8QpzfXMlTAmoKSDHpZcnVixfyb83C
         g8U3VTA80pVlTDKoPJZzIKhIeEKlzk5k4qNd+sxJ3x7q34IdCHqi5UDJjoEhn/1OwMYo
         Pnv4VSv8Vu1NZv95l2WAGjL2dkhk/VqP1NtL9dLRbFZfN6GgPBQvkng0WRtXWGJRxFek
         62x2hhXRqPvh/TskqTISns+4A109BIy28Ksdr5VX+46yLhM0NKy/Haw1oWyf1G+/B0Zb
         61TqC4X3g+8t1wbSbLsHgqzHRPwawkBhpv5J/fLxKhfme15R/PCRmzCUHrlFRnRE2eK8
         GndA==
X-Forwarded-Encrypted: i=1; AL+hErE3DJ7Q7Wbw5/AvnTiqMXPiAAMJGGZwd98kwP3f46CY2uThyUsBoTFeXYEQ/GR+yCMOZwX1WLkcW/2NuA==@lists.infradead.org
X-Gm-Message-State: APuU4Z+9BEVMSuVGYiy3DoXTnU8fqDA5BdVkQdV6+cnZ0o4OmZLuhnrn
	F07cZ5pJln6XBONUcT+N8CLL95Zhy6f6/PuzJilXTchbQNZne8Kelc+48keKWyfGBZ3VSTLTmfH
	1talhPLvXbTLA80whBW1hhdXlEe/S67Q=
X-Gm-Gg: AZFdTZekHIdyCa0+IIT9yqfQw+gXZuGk3roq4ccyiuOODGU6R9ZCXNCdNAc4uE+ZLS/
	EdUinIWFmIPXDeo/2KWaZ4qXZrEpQcj9rKpf45buDfySFJh/O+KDOM6K7laz9AUZW3lzSteGVae
	/iGHLqpB1TqUNewHWUXBymBAe8gZj7G/Htir14gfdoWE4/vtUdWWWGeF5x0/r9OhuHNjTw7Qusv
	RN7xwJ8ZCl43zVee13gr3Sl8aUKfv1AcokKMij7eaq3VTrfiGKdUoml5Hr+7M5g4WlN4dvfi+ER
	x+9oJ1xJ3hd5k6sKxT4sQY/lg6Ip9MGZjEwJi/bsyzoY/nA6n0lgL2Vt/wcem5N18YzG60RdZla
	2kZtNJwxuRBlzZXkpxi5Ro8Zonnv2G8m8Hy8vD6Z2zNqzTbmD7OU3hNZTSLqY23V5ktXFVWl+ul
	2fTX27vgIs1ZA1aU8=
X-Received: by 2002:a05:6820:1c89:b0:71b:123b:9ac8 with SMTP id
 006d021491bc7-71c29c977fcmr452038eaf.84.1796759123469; Tue, 08 Dec 2026
 11:45:23 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 8 Dec 2026 11:45:23 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Christian Sagstetter <christian.sagstetter@gmail.com>
Date: Tue, 8 Dec 2026 11:45:23 -0800
X-Gm-Features: Aa3M54obobvlu_SbGWvaM6X10LrAnpC7cP_K-GbPMw4VjBla6s_B3EPOlMvpcyU
Message-ID: <CAFsHQ-ZDK_kK7WFdNdSHO+FqM9LnfejKNHJ70rmV2JGodkGVhw@mail.gmail.com>
Subject: Re: [PATCH 5/7] selftests/riscv: keep building and installing after a
 subdirectory fails
To: Sasha Levin <sashal@kernel.org>
Cc: Shuah Khan <shuah@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-riscv@lists.infradead.org, 
	Mark Brown <broonie@kernel.org>, =?UTF-8?Q?Ricardo_B=2E_Marli=C3=A8re?= <rbm@suse.com>, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
X-Bad-Reply: 'Re:' in Subject but no References or In-Reply-To headers
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_114530_102060_65F16039 
X-CRM114-Status: UNSURE (   5.08  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-Mailman-Approved-At: Tue, 29 Dec 2026 15:35:42 -0800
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
X-Spam-Status: No, score=-1.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sasha,

Codex tested this patch on v7.4-rc5 (fe6ff8d5d675) with riscv64 GCC
14.3.0 and GNU Make 4.4.1. With a deliberate #error in hwprobe.c and
fresh output directories, the patched default build and install kept
mm in both subdirectory orders. With FORCE_TARGETS=1, both targets
returned 2 in either order. The clean controls built and installed both
suites.

One detail showed up in the default partial install. With
RISCV_SUBTARGETS="hwprobe mm", the install directory contained
run_mmap.sh, mmap_default and mmap_bottomup. kselftest-list.txt also
listed riscv:hwprobe, riscv:cbo and riscv:which-cpus. Selecting
`./run_kselftest.sh -t riscv:hwprobe` reported "file hwprobe is
missing!" and exited 1. The unpatched tree already listed the missing
binaries when hwprobe came first.

With the patch, KSFT_BUILD_REPORT recorded both of these rows, in order
(tab-separated in the file):

    install  riscv/hwprobe  2
    install  riscv/hwprobe  0

The second row comes from emit_tests, which successfully prints the
names even though the binaries are absent. Could emit_tests limit the
list to installed tests and keep that step's status distinct from the
install result?

Thanks,
Christian

Link: https://lore.kernel.org/r/20261014200115.1363363-6-sashal@kernel.org

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
