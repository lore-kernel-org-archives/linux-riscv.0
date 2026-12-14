Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A33A4606A32F
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 22:33:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FhpPjIMw;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=AND7jdL5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wkw7NbHfbTILJeoZOb/yj01R+IElTYFKiLqZN1euzqo=; b=FhpPjIMwWDfYS7zLiNEMT+LzOP
	LUwu3jaULcakoMtrjRZ6ZxswdAyHbKWDmuIWoshHugz5aYTJ/vAZyThaE65b2VwPfp15cL5BYLMzk
	XZlDp8azhujcjTWPbar5V9ZApuQZrMmMp0ffBJN0HKHGhlEKHcRAjGqBRQ7NramVgylz1ANrKw4A2
	+sLVzeUchTihCAAKalNE1rxNCs6V87F0Q2X3LlMbYyfN6ZZI1ap+WSMTXkbG6r7jCArX0/W0QGfZg
	gGExMEmkhWx6PLI3fVLHHiD0BcjYVgsmGIp6qvx5hDXgx1M0fes65KkDfgI1hk6mnJxcL1FAH/4yB
	H+ZRmTrw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdEbw-000000093tE-2vCP;
	Mon, 14 Dec 2026 22:33:36 +0000
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdEbt-000000093s0-1XAg
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 22:33:34 +0000
Received: by mail-ej1-x62e.google.com with SMTP id a640c23a62f3a-c55e785b41fso21308966b.2
        for <linux-riscv@lists.infradead.org>; Mon, 14 Dec 2026 14:33:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797287611; x=1797892411; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yBKZAptKUODIjJYOvXC6O5xqVwdK6ebWvCsU2khR/U4=;
        b=AND7jdL5pKrciz25n2PDxrCHoEyKb3TTHXE/DqIQdNUfMmavDNV3LmnwlKnQ/UWvjz
         AYshBi4/edEvogS0emS+4PEzg0PW+MufuEFm6Z/X9nJUhCWazblt1O2XjnoHB8OpjeLq
         EukGjWSLfpNxIRTDgrPZcKgOHJ74hvKmPhepE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797287611; x=1797892411;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yBKZAptKUODIjJYOvXC6O5xqVwdK6ebWvCsU2khR/U4=;
        b=Mo3CJGmRLLKzOV+m3Y+Vs5zNBt52n9dzNFMuuizHu0JaDUrvMl8B/fyuZt8NnyY0lg
         OKJeHkMt/PHCVnIri/0YwcaDaokJa29FaqZE8oLHQnEbmnaEENrDFi813LbXVaqEyHmN
         9Oi22neF7nux1M9sSOqg6A9UNLqA5tDMjY6hBbF5xk7BloYu2t37cSSMyBylVAOAywGo
         4XJD7jQkR9xRblKwq3e5CWf8FIO2u3EkCIBbROU81rsOfL2VxdbEIKrYFG5CsbAyjxTW
         7puIV4h06zDD5Sjcg7Yyvu3lntGih4uzKrQoBDBUQHYHZUlIvHjSliu4clOZ5dTHD/5+
         NIdg==
X-Forwarded-Encrypted: i=1; AL+hErE915b3uzkMCQLQDoJIvnKFk3S2BTIZ/wpii6yl7mY77B7LQ2fl4j5Uu95kc/WNxJfvQbbR1cjExBSFDQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uFtybw6MDcIMIz8PJoaW8NMIHkv4GOdOKMZo8T8gaPohnl2r4zA
	EhPb5jlVjTHZ7xDxXgvdy34ZXDhQk/QMPqOjz0/eMi82PUn2/A30Q1cozS0HxediEpvlvwS86Ad
	6aFRIqsQ=
X-Gm-Gg: AZFdTZeyB8aAG5ysFlgKZrGvlaoDhYSr+OedaEb6M/m2tE775KsvTSoM2stXMG2BtR1
	jF1jqS7VRwoTlmlxHlGzSXNZlmJfbl75gcVaK5GPsGsz/55Cc6aL0ygfJw0mIAd9/PUP2X4t5ht
	9jC33S7emTrQbtnFekPU8TbLMeFqGeo82AML/qGARlErmJg1oU2ysilH0X2sbmcAq1LvfTr6m54
	NlFE1eK/E5+5hRzK8CvRGdFmipBVrrpOfAxzoWPe/hNuiTfLEITAVhWcxv3qqW/VkLmZbEfOYAA
	fa4H9OVlYpGacCFPMCugjWPKcYUhZ1ADLnT+y6OFG6H660tNYYn+ufZtc0Sview+JtH/9KGRcrE
	xTxFrAzsT9xMQyuU2QMkyhpPQ1jpZZiC/gRBIaBNabQQD8PpYx6rinqXnmZ50U51XxBeFY6JEA7
	v5k8V+gwQv94sU+9pXwQqfRDJ6BPHnNFj8KjAengmPjqPXZ5V7t6FrMl+86QijK15A3GUcY8gdi
	bhp3whRESIMX2nBiJ0Byg2LeMAZsq777+sVEGpoKXVINfS1ss6sB4ZC+EMTejCIdmBwkCyMO3q0
	+rhdowQiwZIdnzIEEjXtkMQVNVEOIYFZizj/Z10ji36ItBOlsOW6EmoDcU2LEPuGuXoErfgtlG8
	h+VI=
X-Received: by 2002:a17:907:60ce:b0:c52:71dc:62f7 with SMTP id a640c23a62f3a-c564b34f744mr27082866b.19.1797287610745;
        Mon, 14 Dec 2026 14:33:30 -0800 (PST)
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com. [209.85.208.47])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017f82c4sm231812466b.64.2026.12.14.14.33.30
        for <linux-riscv@lists.infradead.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 14:33:30 -0800 (PST)
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6c413d329b5so16496a12.0
        for <linux-riscv@lists.infradead.org>; Mon, 14 Dec 2026 14:33:30 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFZl3a0kqj5hDsyBb3HIRcydY+0rK8BLaK02s5QF4gHQlQ0ecxQKwX2VI51W9Y+fWCW4TSegH7auWWYHQ==@lists.infradead.org
X-Received: by 2002:a05:6402:1951:b0:6bd:304b:8cbe with SMTP id
 4fb4d7f45d1cf-6c7fa0b31a9mr33197a12.22.1797287219724; Mon, 14 Dec 2026
 14:26:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com> <20261214-relikt-mahlt-entzug-3b9aa0297eaf@brauner>
In-Reply-To: <20261214-relikt-mahlt-entzug-3b9aa0297eaf@brauner>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Mon, 14 Dec 2026 14:26:43 -0800
X-Gmail-Original-Message-ID: <CAHk-=whAPMSs+1E=q4YWuek9JNNgh-ECNT3uV_dve9BuKetqaA@mail.gmail.com>
X-Gm-Features: Aa3M54pZPBhSkGwSiRWJA-OiIimz5LoQfy7cPs-pdhNU1cGf-yN56xeBODGFOg0
Message-ID: <CAHk-=whAPMSs+1E=q4YWuek9JNNgh-ECNT3uV_dve9BuKetqaA@mail.gmail.com>
Subject: Re: [PATCH RFC 00/10] lockdep: don't allow page faults under marked locks
To: Christian Brauner <brauner@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Josef Bacik <josef@toxicpanda.com>, Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, 
	Thomas Gleixner <tglx@kernel.org>, x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-mm@kvack.org, 
	linux-rt-devel@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_143333_486413_AF8D5733 
X-CRM114-Status: GOOD (  13.42  )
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

On Mon, 14 Dec 2026 at 12:53, Christian Brauner <brauner@kernel.org> wrote:
>
> It would be great if we could get this. But I have zero idea how likely
> it is that this gets done in a workable state in a reasonable amount of
> time and I'm swamped enough as it is.

I've wanted a "specialized cscope for the kernel that knows to follow
indirect branches" anyway.

Something that is more of a text grepping tool than a compiler, so
that it generates call chain graphs that are independent of
architecture and config options.

I asked claude to prototype something, with your "user copies under
namespace_sem" as a first hacky trial.

I'm expressly limiting it to our normal "operation structures" kind of
model for indirect branches: not trying to do anything truly generic,
but something that recognizes our common "VFS function pointer" kind
of patterns.

No guarantees. But I feel this is the perfect kind of thing for our
automated overlords to help with before they kill us all.

           Linus

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
