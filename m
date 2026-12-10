Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94A10606A31A
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 08:41:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dbPAfLev;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=KB18ZKdo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:In-Reply-To:
	Cc:To:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2EQEdjiZY64PiCSLflr6Pn7nDOrNp8RYctdGANAPXmA=; b=dbPAfLev7OrG+ehvLsiy1TQCu5
	eZMYIjUfO/ABD4cRTfB9tdVH80cmKjD4Y9eJehwAFrwFB6F+HWJmNwyTTFrZsItedw7/jIcPyWFrg
	MeCbFc3VN7cFeLY0fo2kP3OUvAYVaAD55etcIbPASYiL+TCNAn/LuNKr25wQXY+srsCIcB/Ro6UbW
	EWByKphg0gNkmlfk/T++cGiSjDftEH5zlK+AW1MNrGnSjZmIAsjOJTBQPCThehnOQJiRkzQdDHjgg
	qe57dCUxp/8SDm3gcYB/d4vRLd8uxIdZVNG44zJv0+kwdEbcnAKoTbJQfXmx7yprxLdMUQTuFlIH2
	AXqEwBog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZiB-0000000EC9J-0iHA;
	Thu, 10 Dec 2026 08:41:11 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZi7-0000000EC76-2YMM
	for linux-riscv@lists.infradead.org;
	Thu, 10 Dec 2026 08:41:09 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso5254635e9.1
        for <linux-riscv@lists.infradead.org>; Thu, 10 Dec 2026 00:41:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796892064; x=1797496864; darn=lists.infradead.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Uqjyr/NJrZSofmPUe7WFuA0eF9NQHgr/5/JVeQDcl2A=;
        b=KB18ZKdoZRbzop0gzpJokVtLSyECHNVWLuPeWHnl5DjOrc8IxgGTwmvpnqoXuMSrfP
         E+gsalnLrZFTD6Tth25SxST2msO9TThhugtf5NRovszvf93xhyzc7ip+8oTYjSUgQcxU
         vFVQsnMHc42uQ4c7+3m3ScscEElIdmaSFCAmK230wyrp9Zfb8Yg4oieLgJ9LXWr78p4v
         cGMOLuhWcS0V2CO2c6bHOCZoT67z/GERxwYdZ7+uWbOmI0neIE44YHXdWLRtwGT7Ej9M
         Os84/2R1cjzznxQEe3ifeOiYfuWRbQH8Ty448iDZMjpRDSFC11Vj+hlYH0wm9AI4kFjz
         Kn/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796892064; x=1797496864;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Uqjyr/NJrZSofmPUe7WFuA0eF9NQHgr/5/JVeQDcl2A=;
        b=JkskHP7IVTqsvtLIg8gBoSZ4zKtBmiH1/C2cZc91yG1a1oFaK+ObH4JYcFm5rqzx2A
         lN8eDJc68pMqJobZN0jgZr74V3HZn2ZS2AcQmMzX5YKeXQJ5i0BzlER9RRLE7bVtLiFz
         2g7GkqagBjRGjTJwLGN3MNTeWkYsncSxIiYgIPRD+kC9ZtWvcfyCr0/WTP2wjEXLN1ZV
         2GzNZPdxbNqgagpRoCaIvqTfJA3SweDeq77WPw9na7EiFXgmxUnxHOmiuLystMNDvvJq
         Jh0TZkDlYpNhHh4SCEt4hleAisFCGFjvEjkNAEiSlWGx41HimUWt8FR0apGKoq5ClaAA
         MKjw==
X-Forwarded-Encrypted: i=1; AL+hErFTFBT6TuZfLM2VrT9Crn4VFxwFq2R/XHCRrKnm+4jEJsUTzRIfXKzLGFx/wZqANLSxwzYzuAdd8oauOQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z+8mfPv0I3xq4veO2SEgSroYMJOGtyQOg8napLDa8bANT7PUB2f
	ukCNKN8Fy4/s8r/ZbGRJ9Y2dj2JeH5nPSdrl2zQcFW+ZPRSNBM2WCkd0USzl0TKR+5o=
X-Gm-Gg: AZFdTZerNPEYnq0gzy9I+VXbOdfqUNZHe96JR9nZ9xIxAJQ/4GY6iN5DBHmjNGwnB5d
	bBHX8/NiAtVCGuwDn/h3Kuvt0kIEjQeLAQfzIYapAhyzjWZi6klr554m19JHrhEOFrp1qoPWOs+
	EYb6qNGsKkG2ASupLU9eyFE3Wr43W1KoV5Tvpp/Fq1bOyfQhST41G0GdrVKStTQ0zOdxf9J5rrO
	mKY7hq5skRibn04MyKmhhkUUKETk/YncuBTpai/ApQh5O/X9rOEclLoajDSi3yTbBQ/Zslga89/
	dy0PE7HbHQDOpBw0rA0QeqSgSunzc5NT+cxNkjeMhk/dhLYh5HDtZUKlR3Ygnof+41Z6VZyWj6C
	cc0E8i60CwXHtFrAsxnr4KKSYqpcVdS4Z7Ik8f8sp7BsNZazpKwOua4aLhgSds+z1f7hgLuM4Q4
	bQeXLO5sDGbmCK0UrHa5G2UMeJTR0DiGcT9dAqQ71GBhsvuGjhE6DT+StUe/woCRwfWHRVVKR/c
	q4FLsViVo3cXQe2d0Tfa35gpBOiZhASIMrA6Fe4lprZl5JVb3H2H3bWCt/2wCgMWXGnIwn+pfTY
	+VYfLqCGVu5uEDnZWEW8OyyHNLDd7nonSC/fpnKFBvOdHo96
X-Received: by 2002:a05:600c:c11b:b0:4a4:4d57:8487 with SMTP id 5b1f17b1804b1-4bc0ed2f058mr70225935e9.5.1796892063402;
        Thu, 10 Dec 2026 00:41:03 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc22d52ecbsm6314985e9.3.2026.12.10.00.41.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:41:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH v7 5/5] rust: clk: add `ExclusiveClk`
From: Jerome Brunet <jbrunet@baylibre.com>
To: Daniel Almeida <daniel.almeida@kernel.org>
Cc: Maurice Hieronymus <mhi@mailbox.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, Danilo Krummrich <dakr@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Michal Wilczynski <m.wilczynski@samsung.com>, 
 Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, 
 Fu Wei <wefu@redhat.com>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, linux-pm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-riscv@lists.infradead.org, linux-pwm@vger.kernel.org, 
 linux-clk@vger.kernel.org, rust-for-linux@vger.kernel.org, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <F2AFFAF9-6183-4A25-85D2-D0278241F016@kernel.org>
References: <20261209-clk-type-state-v7-0-98ad23e9dc4d@collabora.com>
 <20261209-clk-type-state-v7-5-98ad23e9dc4d@collabora.com>
 <DNGITYM44AOC.13HRWP5CDE3ZP@mailbox.org>
 <F2AFFAF9-6183-4A25-85D2-D0278241F016@kernel.org>
Date: Thu, 10 Dec 2026 09:40:54 +0100
Message-Id: <179689205427.3916230.10839602287104560653.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=808; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=mRbJQHdN0jYEN+1ouhXtqCbntdwQIegw00FrmEWRbCs=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNlSqdNK4lleWV+aZvlF9E7CNNV9b+KybtyWYVeTOFbKe
 //wrAuCHaUsDGJcDLJiiiw13NXi7yS1vsyarnMbZg4rE8gQBi5OAZiI8H5GhuldJsUXz02Q3ryn
 mu0vv6py5EuWGZs/qG+eZWW7wEwr0o/hf7Tkmjx9jqVlElY1/n8Cd/csK7zzU5edlVWqaRHfQpk
 gTgA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_004107_787003_62A8D87D 
X-CRM114-Status: GOOD (  13.34  )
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-09 18:37 -0300, Daniel Almeida wrote:
> Jerome,
> 
> > On 9 Dec 2026, at 18:31, Maurice Hieronymus <mhi@mailbox.org> wrote:
> > 
> > On Wed Dec 9, 2026 at 7:58 PM CET, Daniel Almeida wrote:
> >> Based on a patch by Maurice Hieronymus.
> > 
> > Sorry, your question on v6 got lost in my inbox. I'm happy with the
> > Co-developed-by, so feel free to restore it:
> > 
> > Co-developed-by: Maurice Hieronymus <mhi@mailbox.org>
> > Signed-off-by: Maurice Hieronymus <mhi@mailbox.org>
> > 
> > If it goes in as is, the "Based on a patch by" line is fine with me too.
> > Thanks for carrying this forward.
> > 
> > Best,
> > Maurice
> > 
> 
> Can you add this on apply? This version came out today, a newer version
> would be spam imho.

no worries, I'll take it

-- 
Jerome


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
