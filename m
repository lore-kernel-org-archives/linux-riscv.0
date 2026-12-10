Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E8B5606A31A
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 08:41:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gJ7N5vQ8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=WWqk6Z28
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JqUBqlrHx9ak9yGb+3BTfUstQwZ000S0tl6Ms6D4WwU=; b=gJ7N5vQ8JT2RQkYgruiXU9lwEg
	CFrCUdUfj8jd0z7NVma75ybSNIwjjyMBo5n3NqI4urGNDPDYWoSStuZdPHFW0pqwGc8L0HvKGgY1y
	am25Ik3YmTsHIrjelyPkYBVrQ2IdYPi92Bjcs8EXvBnbJg03vPWutEcnSCtggCF+/i9eW8PtisTmu
	hXQvu3QW/YRczZp9xlpisfnJ3mrcFOeRMUP22HevsoiQvyl1gFPVdJNl94F8LjnepVhHUwngJ7SfZ
	G3FeHPZh4LBrLmSDblWCQQEbfzSMtjHuXkq96vXcp7nIgR8tTVX99bQNq84cOIJ6bD3yqad8iq8i8
	B+T8iFdA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZiI-0000000ECD4-1D4m;
	Thu, 10 Dec 2026 08:41:18 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZiF-0000000ECAc-2Ce5
	for linux-riscv@lists.infradead.org;
	Thu, 10 Dec 2026 08:41:17 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so2162725e9.1
        for <linux-riscv@lists.infradead.org>; Thu, 10 Dec 2026 00:41:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796892073; x=1797496873; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TBZ2gd27lZM1AD+RzorLGvDqqCP+IDBT+xBRqo2eZbA=;
        b=WWqk6Z28z65jQtcEHnBKzesc4t1DgvSd+mvYuNDQ3n47Rc/iWupHZs1UzUwhFNXBUi
         80HJkJVbcnI+/2J/qplNTCzFHh8ENBJmNYzzUB+PV097qZo2dIvp5TW+lPDf+zTJD1oW
         d2IWD3MYWPF58kx/03lr0EFbYvL/q9uX3GNEocrdDbfxPlpo5VPKAa/FMFgzdY31TOCx
         NBhY9o2qG3YkASKsF9we501A9PzoTncVG45rZJdw1TGKQHPsGW6CzeybyXjt9bx4W0nt
         /YES+MJCL3pWhcOFyIeeDY6R05OhZKnMr2q8yjAGhmCOWp++t1RLD1R7A3Z3JCTYSDv/
         5/bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796892073; x=1797496873;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TBZ2gd27lZM1AD+RzorLGvDqqCP+IDBT+xBRqo2eZbA=;
        b=fkYSJORya+M3KTaa8llLgg193RnjyP5G5WUlSa4rJE+Dx6TqWYfr06kHljN+jvcE/T
         8M3nuSMRe9XATV8jOFkacHbINN9kkJ4L5yPoQZSEyoi5nRu7F2mtVh/1K8Gx+bT3raYJ
         weOyOsH66fVUQUDentOoohSJg3Qaj7AAOCqUg9KbWdQObfbkufLTJ7ko6dkxOWiExQQe
         jK6yVsWRsIqwl1cUGiilEDbdlxssAvq2jPVzhPVshOz5Y3TW0TSliHsrsDL0GiShP2wq
         FF89Z3i5ZT6u6NGZsbShH71JicnnLc0yhFNkSow4/37lyBpRJLBYFA5YgsA6v4gu8mPo
         kbHQ==
X-Forwarded-Encrypted: i=1; AL+hErF4OHO6On2pOkBiWcF1MtubxmHDTM/24UPZLrDSu1y5lKKxNfFtteSBh1qvfwR88vFzIjOM4ZOuVK2aqg==@lists.infradead.org
X-Gm-Message-State: APuU4Z9xEypKyUHu/DmYWqBVCMmjZLQgUo9+084n7+yl+4ECIKD8m6Dt
	keEWOHxM9oFUiSidC+0yErVGupS58o5rGgePIoOsXn5UTIeYOePgomfknGcIRUQ87dw=
X-Gm-Gg: AZFdTZeZFd0ePbVSdTzc7nJwhVUx0tOM9mGTPZs7zJsk2dn0ZmI4/pHlhTfBni732C9
	B0Se7ZBdqZlUAOv9/rTvr+zV9QXcloNermlylKDdS6TvhJEZAusxbNWGBCpjD+oYX6+70AAON6D
	2jgwPes0C1WbV7C70Dj7+vVrLa9K+VnytwOYPL97XhqPzdZuUovv40IxUoJnM53ZcxkisjmhtpV
	UXF28W8APLEeupPuVZTnsUBw47WCRhQXCtN4m2vZc/RDns5BQlktgNqW9eFpWsFpj/QW9rkV69j
	ZSxlH0oN2lZqVcCBhewYDpS9e2NbfGUfhBJZ/zfVWpgCHFirT3CDPLBBohXsYf3e1PKlDL5fDC5
	TV1Rg/cc2+y/dkN9lif1yX20pBmGaEmkDsXhvCMfyNAxjYYMchVddNNxUklNSEMm7iewmiK0rOV
	D6u/nYCxFyHM9tUca/jx8h/YGto/HL3y7SRacmlhifIYPKPlB3mOctboEtAt/3c6LRtdiqf4P75
	dryf/LO2+/re6YRA7OCiFFcYNYiUdGCFk4D7qPIolHqo0mAryBCyvzo8SciKMURBUdsER1wZA/m
	p7zShjLkTL85PQXJpQlJwLjIjaj8hi9osdoUGcgSdf5wJy/Y5GnPbgbic6Gtf9shQK7BEg==
X-Received: by 2002:a05:600c:19d0:b0:4bb:7347:d5df with SMTP id 5b1f17b1804b1-4bc0ed48247mr90358925e9.13.1796892072770;
        Thu, 10 Dec 2026 00:41:12 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1aadaca9sm24040965e9.2.2026.12.10.00.41.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:41:12 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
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
 Alexandre Courbot <acourbot@nvidia.com>, 
 Daniel Almeida <daniel.almeida@collabora.com>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-riscv@lists.infradead.org, 
 linux-pwm@vger.kernel.org, linux-clk@vger.kernel.org, 
 rust-for-linux@vger.kernel.org, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Maurice Hieronymus <mhi@mailbox.org>
In-Reply-To: <20261209-clk-type-state-v7-0-98ad23e9dc4d@collabora.com>
References: <20261209-clk-type-state-v7-0-98ad23e9dc4d@collabora.com>
Subject: Re: [PATCH v7 0/5] Clk improvements
Message-Id: <179689206833.3916230.5467822246621413030.b4-ty@b4>
Date: Thu, 10 Dec 2026 09:41:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=620; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=MjAZ3QUqTWas0uKaYMv/9oO/5KmWv+fNCm9uHpu3gpM=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNlSqcsVy65Xe89trJv0+NzWJYKW3g8Y+ZZMLlzmN7s/6
 9YN7gczO0pZGMS4GGTFFFlquKvF30lqfZk1Xec2zBxWJpAhDFycAjCRvxWMDE33Fn3flGXhPFfh
 7L53NryeXMfqhTQ+3zfdeHOjXpXMdzZGhsn7Ga8wdGqWJs+vXBb59XxWjU11TLWwyO0KUbMyq1V
 F/AA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_004115_619546_4A26CB35 
X-CRM114-Status: UNSURE (   3.82  )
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
X-Spam-Status: No, score=-7.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Applied to local tree (clk-rust), thanks!

[1/5] rust: clk: use 'kernel vertical style' for imports
      commit: d38f232f0dc16793b1d488dd4685b9aa885e5614
[2/5] rust: clk: replace `OptionalClk` with `Clk::get_optional()`
      commit: 6d35c16abd7a64a1a15d0bd717b7858f076bf186
[3/5] rust: clk: use the type-state pattern
      commit: 7bafe7b3dad6425c81d6f61627105c615dc208f0
[4/5] rust: clk: add guards for scoped prepare and enable
      commit: 0ec8e432ccec5494d6f4b04e5f67e843a9f815b1
[5/5] rust: clk: add `ExclusiveClk`
      commit: e27093f7c6374debc9a282c32d711391166dbfd4

Best regards,
--
Jerome


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
