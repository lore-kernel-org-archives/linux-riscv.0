Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 860E1606A31D
	for <linux-riscv@archiver.kernel.org>; Sun, 13 Dec 2026 13:24:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HSP6wVUF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FiNuzVEj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=w5H6mZxSixIeGlJU30otiGB7a7Js2Yv5rogMoBtFysw=; b=HSP6wVUFJjBEboxHSeWwc7qbsD
	1Uy+Uxjf8DNqpatBkP9akCGetumU49cXK3YUgQ23xnk6oJ86UorDW9UGd9XE0kc7qTDZ44jpO00WH
	NukniD9lpipO0Ucq5nxn07rY0d+zCfY6CNr7K5Z3e9J214S8tiADmQYoORgN/Mf0Ho54juGyC5SvY
	UOE2v0062ITg+iMBsvvVEjF6evU4I3VVobUq8XGEMzzg4aXNj+YFRPQxV8H2bUZzp4ny3rd2hs+0i
	D3bywOs8yA9mogF4RoATIa6J6nLzYm6eiX3KDg615MRDN3fETqwfXDyF3Tu/2WknsZwFAp5I3VyIj
	Dajc2yQQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjYY-00000004ySP-0JTP;
	Sun, 13 Dec 2026 13:24:02 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjYL-00000004y9u-02hq;
	Sun, 13 Dec 2026 13:23:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A845844F8D;
	Sun, 13 Dec 2026 13:23:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C780B1F00936;
	Sun, 13 Dec 2026 13:23:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797168228;
	bh=+qpvaUbU7LbuzCZNBEvVrgTV1EsZ1C+4I6u26mi0kHc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FiNuzVEj3zwIbjjg949r1CyN0Oct4Fzel234TSCpyHNrcgJPxINCBw3boMdL77Oas
	 TnbluMFwtmT1HsLpjF3q9qVsyTUJLuo7EObITBV50+ZswXwpuyJ/O/LHEzrCdCHR7H
	 fL3xDTsT5OA+GpcBAB/5ts4ZbKl0h2a0IuZcc/hfIScfkdCfvV25B1fJOTN5MHXE4P
	 uub1vmi/MLr/ABSu6TCoeidfCE9mJy+K4r3pN0v8CplhHlgIMplCM/kVK55hL3NLwN
	 xmQr5vfV/u1ACzEnD/CoxsnnMmt1GG5mpgijh6BYuKtwLd4rOrMT2JtKaXzcO0UDxB
	 D9tElq6DikSVw==
From: Will Deacon <will@kernel.org>
To: Shuah Khan <shuah@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	linux-doc@vger.kernel.org,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Darren Hart <dvhart@infradead.org>,
	Davidlohr Bueso <dave@stgolabs.net>,
	=?UTF-8?q?Andr=C3=A9=20Almeida?= <andrealmeid@igalia.com>,
	linux-arm-kernel@lists.infradead.org,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-riscv@lists.infradead.org,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	linuxppc-dev@lists.ozlabs.org,
	"David S. Miller" <davem@davemloft.net>,
	Andreas Larsson <andreas@gaisler.com>,
	sparclinux@vger.kernel.org,
	Mark Brown <broonie@kernel.org>,
	=?UTF-8?q?Ricardo=20B=2E=20Marli=C3=A8re?= <rbm@suse.com>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/7] selftests: report per-suite build results without failing the build
Date: Sun, 13 Dec 2026 13:22:48 +0000
Message-ID: <179710071553.2790638.16874321939438298354.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261014200115.1363363-1-sashal@kernel.org>
References: <20261014200115.1363363-1-sashal@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 14 Oct 2026 16:01:08 -0400, Sasha Levin wrote:
> Building the selftests succeeds as long as one target builds, so that a
> single broken suite does not cost CI systems the coverage of all the
> others. Commit cad6f32665cb ("selftests: Deescalate error reporting")
> restored that policy after commit 7e47389142b8 ("selftests: Preserve
> subtarget failures in all/install") had made any failure fatal. The
> other side of the policy is that make cannot say which suites failed,
> and CI systems fall back to guessing from the installed files, which
> misses suites that installed their scripts but failed to compile and
> flags suites that legitimately install nothing.
> 
> [...]

Applied the arm64 Makefile fix to arm64 (for-next/selftests), thanks!

[4/7] kselftest/arm64: keep building and installing after a subdirectory fails
      https://git.kernel.org/arm64/c/e2f9b1b9efc2

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
