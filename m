Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62698606A31A
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 20:37:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VZGkhYwl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=IwVvJa3B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qbWqWibAZ7WeVjBo90GPZc2rJQsJwWUtrQ3TBeXYCrM=; b=VZGkhYwl0ToJlN+NgF3TDvJTQ3
	qQ5Hj39oN9ScW9Qh6Ih234fDgd4x7G3fVOyOURQji76MWkXReAoUDXsZh6TXM0BD46dQC7YPtLHF8
	oDdFJoCPIosKbBC35+FFmgPJcNBSvY3PAcBP55sXUDRChcanauxsJGxUuXAWyZ14XItJT9Sxl3r6E
	rUAcQcgeKS0uxIvhGPGcDq4BcFBURwM61bTQUh4fyJ+EOdSKX2aswwXsEClH+4i5LIYAmULoMGf1J
	ZjhnLxMzkf1zvOue9rIK+Z/S/WRCZ7mV38NWOCBgICIqF3GBOzWnWWFxQPxoWvqAmu69x000Ut76t
	CXsgryoA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbksr-0000000GYD3-3jj1;
	Thu, 10 Dec 2026 20:36:57 +0000
Received: from mail-pg1-x529.google.com ([2607:f8b0:4864:20::529])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbksp-0000000GYCE-0QqA
	for linux-riscv@lists.infradead.org;
	Thu, 10 Dec 2026 20:36:56 +0000
Received: by mail-pg1-x529.google.com with SMTP id 41be03b00d2f7-cc758830601so193595a12.2
        for <linux-riscv@lists.infradead.org>; Thu, 10 Dec 2026 12:36:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796935014; x=1797539814; darn=lists.infradead.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0D9LJks15/rVpCHs7kka1UqcABXXuDzxrmvkfFskTB0=;
        b=IwVvJa3Bpq18PF+QWAhe7xpjQdx2i7m6w5WityI0n4AL5jYhVRZ9tuqZyOEKFJJPVy
         YNW0cmJYOwfgkKhKXNS2z4qM7I+PFS/EJI+46ZfqDqs4tB/boUkGYSOFfpHq4rLMt9rl
         9Tp1FCTSopwLcUrpAVbLnDPkQz8QPd4Sy3dUcdW1Na9jO/zqAoSgjVgmklRaoNgGI4O8
         +wz/h4ZQ6BE8LbWu7DFIbM9CtHuGOqdrB3p8HpW9IpsxB31B6VXTCZMZpq5pK6htizom
         RXLXgXDB4Nr9ZwVsEWBCoNAj0yqVjiLiSmZ5/ATSe+BXdFxoLuJgPQDMxneh3h9lbhZ/
         aXQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796935014; x=1797539814;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0D9LJks15/rVpCHs7kka1UqcABXXuDzxrmvkfFskTB0=;
        b=egUAI6hVtgQkz8hVwvIgDEnuOGxKk5xEOByYFzs/LszOO8WVlwMPOB26S6cGMRyRF+
         wWAsYN05Vm/vZ8/rwiWYbR1PWD173qtLPaERWs+egTDO7MJC52XRcUsL1V70vUpxG4Am
         rP5Mu6uTgKTfYEGMk4OaIcBWy9mhZdS+S+sxoSolQX4DVPpO9NVbSz/ruzmaxoLfvnGu
         0cyWUeIjbr4UKmuSJe8le6SfM2ATnUsnlzKxK19IBl6otGQDR7DEniI3c8kEDKKp4Kqz
         msBexoxc8Uae3D849tliRYHX5U4gJD3jx8f+CMTx46e1ueqI2C22T8ayiy654Bon0mpp
         yNAA==
X-Forwarded-Encrypted: i=1; AL+hErGeZnSbytoJJ/0ZE1pkCk3C+q/RFP98uncfFhUviChCuxb1pcVGMQpgtty50SImCOyzVbfrO0SfGyBqZQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z9bg1vFmBjctC0/n7gExYcWFPKYtd5PfZCeUvWP2gxO41shFqWH
	7AKysn8oGeWQm61LE6cBJSfUJzP2Uh2Wsz/Ou/Y88S0NHfGcZfFyEgB5GpihV8L3lmw=
X-Gm-Gg: AZFdTZdBlLBAcs3FSrjf9NbCHOXBuD0P/H0MoA44/belp8x42Us2Y7OL/ykAIV7suQm
	iCrs4LtyF3SRLuLUP5r2zs1rrZBpATh60LjlRK53kwoxXXzNUMWt60aPcGf2Gt8DEXAyDcrI9WZ
	Tw6y6LDV0eXIWDMX2AqeU7DVkadKt1OIL6+by2Ailn1U3XZjKSc12C4KHWwU4v+g8U+hRxa5tP/
	alI1m7srMMf51zBT64P5548R/IKrbgfjHhFhgjvAcefKkeKCz6qE2nsNVFAw72DMvLG3ZRrLYYe
	m9EbmL1FXzTlLCyT0RoxFJmM2Guac4Kq9jRiCsxJvBj4ZbpHYt3iZCF5Rv1OI6Ne8M/sq7jGubg
	eqX9v8Uve2c3RUGHPHZOIYa03VMTu4OVeOhU7TBmmb0cMH6w5PyLrTBDjS9AgPJlSBfBX3LnUH3
	0gPYrkDlhe4ClwnHrWtOc4dZF35J98ePPAwKs1BvBpij1QGmegYz0VxFcB30Ec8ECFNyEBoYDKj
	sNcSn94j0wHIRSri395v2zrlYRaMA6Gnclusx71s7xAe6OoICmyQHWfkMEUGIdD4ZPHLR4sPZym
	j3TH47pLRT2PbkgCnwJHC2MACQ==
X-Received: by 2002:a05:6a20:c903:b0:400:3d5a:46c3 with SMTP id adf61e73a8af0-41f336cdbe8mr375392637.70.1796935014126;
        Thu, 10 Dec 2026 12:36:54 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 41be03b00d2f7-ce195be3b29sm98336a12.3.2026.12.10.12.36.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:36:53 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Yao Zi <me@ziyao.cc>
Cc: Han Gao <rabenda.cn@gmail.com>,
	Han Gao <gaohan@iscas.ac.cn>,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	llvm@lists.linux.dev,
	kexec@lists.infradead.org
Subject: Re: [PATCH 0/5] riscv: kexec: fix kexec_file with CMA-backed segments
In-Reply-To: <7ho6asnbpj.fsf@baylibre.com>
References: <20261023-riscv-kexec-cma-fixes-v1-0-825b90ea23c4@iscas.ac.cn>
	<7ho6asnbpj.fsf@baylibre.com>
X-Rvlab-Draft: True
Date: Thu, 10 Dec 2026 12:36:53 -0800
Message-ID: <7hik10na8q.fsf@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_123655_142311_7E98E508 
X-CRM114-Status: UNSURE (   8.00  )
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Kevin Hilman <khilman@baylibre.com> writes:

[...]

> A SiFive HiFive Unleashed A00 still hangs the same way with the series
> when built with clang, but works with GCC, and also works with the
> clang-built kernel when its purgatory.ro is swapped for the GCC-built
> one.  So there's something else in the clang-built purgatory that the
> FU540 doesn't like; still looking into that one.

Correction: it's not a hang.  The clang-built purgatory on the HiFive
Unleashed is just very slow: verifying the sha256 of the ~42 MB of
segments takes about 3.5 minutes, vs. under 15 seconds with a
GCC-built purgatory

It looked like a hang because my boot test was only waiting 60 sec.
With a longer timeout, kexec_file works there too with patches 1-4, so
add the SiFive HiFive Unleashed A00 to the list of boards tested.

The slowness is unrelated to this series.

Why the clang-built sha256 is so slow on the FU540 needs further
investigation.

Kevin



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
