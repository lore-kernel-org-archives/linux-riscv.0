Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D11D606A31F
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 21:18:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=g4ViH3E0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vfrII2jS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=08ARDch4agVbymk2dFDWyNFwLBdLv9w4+HcnZ8rg60A=; b=g4ViH3E05yq8W3S8B3O7VJk7Jb
	GrnFO4lXp8z0QTB5KOJW7TFJPGJFuDTsNoNgo85aYtMW/PIme0MrFqY7Uuce41/QsRj6JC4hyYiQC
	ul0xrXa/nGoQSea6hl/B0qgvgC1YrURiSMDCUV2EVTkpKitaiySRAH6OJOahYSZMH5vzZg95APz9r
	2Ea9WG60NqaJhgZkI6bxov9JqyB4BOKXfj0gzk/qOlq/BZMxie+Dv/NH5mAfNdtwV/ZDx8YQdc11D
	UtuIvaJnP3H33p7iGhc+P2JJnCZ5XlY1heY+vyiE/V5hHOPCTME/0cNlUpVBtbKl5k35hlmodTKu2
	8v9lpNlg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiI6c-00000002tQM-0tX9;
	Mon, 28 Dec 2026 21:18:10 +0000
Received: from mail-wm2-x07.google.com ([2a00:1450:4864:31::7])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiI6X-00000002tOh-0Pmr
	for linux-riscv@lists.infradead.org;
	Mon, 28 Dec 2026 21:18:08 +0000
Received: by mail-wm2-x07.google.com with SMTP id 5b1f17b1804b1-4bdd39802fbso13472755e9.1
        for <linux-riscv@lists.infradead.org>; Mon, 28 Dec 2026 13:18:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492683; x=1799097483; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VRMrkDAp+z4/R81cFHQJ3IXlltfQLlgvlnokBGsHQJM=;
        b=vfrII2jSgWkFr2boINb0KPCjDFCssiCxLh33PracYs14wf8jOgPDgE7r6Zi26TAo+J
         MD10hd+3DZ7F8kjuA7fiW+o2mqvzLuYUQzlvDLInR5vjo4A5b9/fevceE1wh2xWAStMB
         jcnztCd/CiiDIQWtnlVHpKmulUkobGZkXHq5pRfC5t7x99R+bq7hjUwm8p31Z03VasdV
         WlZ//gVZkNpnDx8xMFQrCKXlLNr5BhgjSMYdYeRH37EIzubSm8r8yYn9+MN9Cezhi2rq
         JtvH+EiIEM/rqSyd4gv/uc3rh0/3j2uI/+Ird1a7kAdvZRzZ10NUOvS24YWzhnOiC5JN
         OXLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492683; x=1799097483;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VRMrkDAp+z4/R81cFHQJ3IXlltfQLlgvlnokBGsHQJM=;
        b=rwJd1jPOY4HJJt4OqWAQ+uarybI6CrkuqmuzH/JDiVyv0zWr3kxkJNhySZpwWQo16j
         BPsmHkPM9ysodB6Pg8CT952cmqj5YwximRwxXYW6fus+0Wa6UzYk4UxQhEI6cWk2y39f
         Jth1Ff2PCiHCi37j5q4fTF9lMKkYrg9qB1bJVYsaM92XmMtSmyNQ3D/+tD0VxfATm/3C
         KPpGwiweAjhpQJhCbgZ973GwwWlCVam36TCo8ZLk2kNIvrEsx+R1kH6Fg22OfMb8fnZo
         6I3/kll/7Wz9bubIMB2WRsUPJ4HQC38nmx/cOb597nyUw1B/gO8ypCwY/+ezATKmlN4T
         33PQ==
X-Forwarded-Encrypted: i=1; AL+hErH3ChL4MPvLd5A24HjxOCOuinTyTxt8Vjhurj24xa4hpCp+sLNyh6l/GhpYfA920BrdnnulRYct9Jd+bA==@lists.infradead.org
X-Gm-Message-State: AB4q+uFo3ffdQsV6S0g8kZyHPOFpyu+SvoQcXUtUXsTaK87tkxzOGgmH
	Z5M/Oey/k4sU9jsJ5fMa5qlh0NovnjRBy79DNAP9kFyKln3SbdIkbuK5
X-Gm-Gg: AZFdTZd25DXZRndxh5veQrctHGS68l5nOygIbJAcQVd/Y2EIQ8zeYsYew9Io90zgM3y
	Y72PgPYOGc1OikVguwQbcx4hM6HcP/97I2ha/78KFaTOO/f8GRCAMCvYtjAR6n1cJlGVzypjuhG
	rYRDedU7ld1vNQeoH3MEA3ESCHc62fw1P685HXvuqLXH7Scdjoijv/ZcMy0o7xHk6lr+fNckVWY
	xAe7PeFh6Hx63ptU4RwQRtoxsIu38RzW0A3E89iJsBqwx802gTMwtGtm5pZetaPiyuxCXoQnmat
	pa44D5xbPaiXz11ai27nYl4Hf0HMlhTfzOhk0FWpSPjTmKgmtMAa/aRwuFQhThRdZOJWFQ3TYyp
	vQYaoqwcc1yhsxTrJebb6H+OLcWXuEWGJOvaUZ5UQm/bzjF4YFJGuOKeN+nW9Vo6wOi6nYdD+Ck
	ewBbf55JtF0iHqoFUpwrdTUQTYc8yhWmo25M2szA8F5cvny4m0mY7VXnYkdxCiclASm4cDuKevY
	SLKblW+r9LQpVtxBs6KklfMuio29YEFdEq/ZhXgXeXkZ9hnmqw6y1/yfCdRXEO/w1WDvAwJUeBJ
	KxyJgpNJHqAKHrQGTm6Dowu5gZlduoQrZNCeard0W6dq0EpPRuAT9R44o1PE6p8pzQx8l8BFLOF
	SiPJFM3IhE6ndwm0GhZUTve0CFJvRhUqU6PaBpW8j8SXZUjqvYdAIDA==
X-Received: by 2002:a05:600c:6610:b0:4bd:c1d2:ef1c with SMTP id 5b1f17b1804b1-4bdcf8c0573mr310945735e9.32.1798492683080;
        Mon, 28 Dec 2026 13:18:03 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdd83888d2sm394346515e9.4.2026.12.28.13.18.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:18:02 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: tien.nguyenminh@embeddedlinux.blog
Cc: wilken.gottwalt@posteo.net,
	andersson@kernel.org,
	baolin.wang@linux.alibaba.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	p.zabel@pengutronix.de,
	andre.przywara@arm.com,
	bage@debian.org,
	linux-remoteproc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] hwspinlock: sun6i: Get the clock and the reset without names
Date: Mon, 28 Dec 2026 23:17:59 +0200
Message-ID: <20261228211759.467573-1-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260927025626.69614-2-tien.nguyenminh@embeddedlinux.blog>
References: <20260927025626.69614-2-tien.nguyenminh@embeddedlinux.blog>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_131807_047201_09062F27 
X-CRM114-Status: UNSURE (   8.30  )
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

this is needed and works on the Allwinner A733 too (Orange Pi 4 Pro). I had
made the same two-line change there, the patch id is identical to yours. The
node is in my local device tree, the A733 isn't described in mainline yet.

The driver probes and finds 32 locks. On each of them a lock taken through the
hwspinlock API reads back as taken and shows up in the status register, and one
taken directly in the register is refused by hwspin_trylock().

The API also takes a software lock, so for contention I used the lock register
directly: all eight cores (A55 and A76) added 1 to a shared counter 200000
times each. With the lock the total was exact, without it over 80% of the
updates were lost. I didn't test against the other processors on the chip.

Tested-by: Alexander Grec <alex092lap@gmail.com> # Orange Pi 4 Pro

Thanks,
Alexander

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
