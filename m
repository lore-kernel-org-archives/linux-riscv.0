Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73955606A337
	for <linux-riscv@archiver.kernel.org>; Fri, 25 Dec 2026 04:53:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AelnLUHf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=RabUR6hn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=IUs6Z2ptxJ53z3Ms5itZkpyZtWiEH+sXLqa1Gj6+10w=; b=AelnLUHf43L1ZVSvL5H5mFnYFY
	FFC1aTlsg5VwVUdwLUu9qRDogn8nO57W4Ou6gxvWHHvb1zdSXNc0asGd9t56PCu/lqErL/K97lXdo
	zWUWns0vVov/xtJKoJsWbVI/o6jIqShEPLH6cDoO05oHksbcli6DGvcu6SjuK5Q7KjETAJpSrCtrR
	dWrUUinWbR4Ize2maLUS6aCJXnqsztVw+ifAkvhP3nPRfEt+qLhtrnozZPZlxpA4O+xH6c5scqefg
	uM0GJj1uKSuDooy0n8T8T0eE8/9Vc19A29waOdPKb3o2DT8p1ztoCaeUW5smKGjxmmQsAf8Ewy1p+
	g5o2WEqA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgxJ2-0000000G16X-1UyG;
	Fri, 25 Dec 2026 04:53:28 +0000
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgxIz-0000000G16C-1XIa
	for linux-riscv@lists.infradead.org;
	Fri, 25 Dec 2026 04:53:26 +0000
Received: by mail-dy1-x132d.google.com with SMTP id 5a478bee46e88-33fb4680717so4005190eec.1
        for <linux-riscv@lists.infradead.org>; Thu, 24 Dec 2026 20:53:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798174404; x=1798779204; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GWcQQ9HUHv30QwKaZfZwTRgR914+raOkscTPEXqn1ZU=;
        b=RabUR6hnL/ZQ+YxxnfdyqEM1hE4S/1lXcJP9WEaPc2dqHCx2PS4AI292vU6WWd+Gse
         KZS16bPlDEMieFCCW4V8RxVI+1yerbXDzIUi1UWe7mFlaTYS/jh2+hDLJXxS13QegW9t
         JDxVl88Z6OVvGZ6GExwrWe9WicuSbRwSlqWP6uWy4Gx8Xmeej9Yr6GIhPUBcQ/FylG59
         2nBcxky3X6EkmjdhE6ki6heDwBgwiGjjOnaRLwTKdMZBedL8/tnSTqbF8DSOMXQwW3YI
         6+l1p3MMhWWDa5c8TknhYuPoRU1jqAgxMaRxbUSnlh5uGm4UU642IQAMr4zvTQnJJPHM
         O/sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798174404; x=1798779204;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GWcQQ9HUHv30QwKaZfZwTRgR914+raOkscTPEXqn1ZU=;
        b=pFffAQhwdTBsSJWITypv22WIdhKFciEGYdhvqY/nHjx5Rma/HTd4O5SLNz/SRUAzM2
         ZMeJJfN3xYymcJWH99IYMl3Bmfh47tfg4xloCjPl5oQ07XvygUGxw8CZ3wQgdIsWd3+9
         SGAs/CxQSOofkNrKZTnZgAeVuhIf6M+LBCtmwMvqaHyIN6TsU9/FQzqeX0KB7SK0tj/v
         9snpjn+Vb4yoGP4OQk2ZEKGwxMKEadtPVLPNAshw/KZipVW38/2YQjaEc6RPJL1XLjgp
         TyGaqdSpH44OWcmWq5NM1577M9wSW7jSEQQ1joMxAxBSDQbVdr661E+YT5axNg4s1OV0
         wS3A==
X-Forwarded-Encrypted: i=1; AL+hErEdbrc1is2lBQ7NuDMU387ThSS2c9NODbuIqJ2aAsZDiQZ2fJPy++V4N9ucwlY9dL1VPR/4BC3M8sGlkg==@lists.infradead.org
X-Gm-Message-State: AB4q+uGI19aVbRkDl4Kp6NHdobRXXYvgxdeGJOeqfRH2IRBX+Pi1dzGz
	NZQR8qJd0v99rJ5WB7PaNqZbyAUeRaIIyry7lLUGg2tRj32XVtAtR0wuv0Xt8SnNiw0=
X-Gm-Gg: AZFdTZcZO+JvaxRhHZsbtRntlxfCsFaYe3C4Q9EIJgsJmHoSKXFm+tW+eLjf/n1OgMK
	snTL3pPnmk+H+iWHrVyIvBCTXk3d8QlqKsy9JGpmumaV+D2lBELYOlijF9RRvRpWPL5Oh1HILkt
	GuR5MFoYqoUIi5rIbauKTx3QN5JhWqC1Evceu29mOUPXbJXom76bwEc2NGWk86xYNsDPo/Ps5SY
	ByQa/mjLSpJSsSsJbYfwN9RjWNK/nB3KxUK/9iHJ6Fx53aifWHArFYKr9WTtEHqfpwtC12vQ5zY
	r5xwlkrtzfVc5HlnEb/on+E/LB9qG7hx9FQATX533pG7ZOohEA1RN2jnpk7DTDL9Vcm23Pys1d6
	fwo8NrckoItyDOte+xDNfc9bJ/5aucCpZCx9jkh+Y7SXG5wM0OpAPfN66UHCtXgUlmnls3bwgWy
	OyhVrn8Tlk34LlN5Y/voBvMiaEuYUTLma2nyP9Bn0YCjLXc/RWHU/Qo2x6tn4VZmWPjKTmgXvpi
	itpLZEgfsbCRRD7vQSK17rG06PpWYwpLQIUehla998iBcrLKls6RNq/pN5PNKJvm5juZrqnUyqu
	peqat9q6tV7usNQGNAUsmYakvklAPA2m87xswtBPCG1Q2g7PPmoMdlJg0CeRWScQVZMaOz56cfn
	Kk3DfGjt0UDJj6Q==
X-Received: by 2002:a05:7300:434b:b0:386:ad3b:a48a with SMTP id 5a478bee46e88-38b278cf54fmr16757954eec.5.1798174404354;
        Thu, 24 Dec 2026 20:53:24 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a363e7csm56322467eec.17.2026.12.24.20.53.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 20:53:23 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu
Cc: alex@ghiti.fr,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yunhui Cui <cuiyunhui@bytedance.com>
Subject: [PATCH 0/4] riscv: lib: Optimize memory and string routines
Date: Fri, 25 Dec 2026 12:53:05 +0800
Message-Id: <20261225045309.91635-1-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_205325_426775_21597601 
X-CRM114-Status: UNSURE (   5.71  )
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
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add RISC-V assembly implementations of memchr() and RV64 memcmp().
Unroll large memmove() copies and use Zbb to scan aligned words
in strchr() and strrchr().

On RV64, the memcmp() patch reduced BPF hash map lookup time by
about 28% for 1 KiB keys. The memmove(), strchr(), and strrchr()
timings come from direct calls to the RV64 assembly in user space.

Yunhui Cui (4):
  riscv: lib: Implement memchr() with Zbb word scanning
  riscv: lib: Implement memcmp() in RV64 assembly
  riscv: lib: Optimize large memmove() copies
  riscv: lib: Optimize strchr() and strrchr() with Zbb

 arch/riscv/include/asm/string.h |  11 ++++
 arch/riscv/lib/Makefile         |   4 ++
 arch/riscv/lib/memchr.S         |  79 +++++++++++++++++++++++++
 arch/riscv/lib/memcmp.S         | 101 ++++++++++++++++++++++++++++++++
 arch/riscv/lib/memmove.S        |  82 +++++++++++++++++++++++++-
 arch/riscv/lib/strchr.S         |  57 +++++++++++++++++-
 arch/riscv/lib/strrchr.S        |  83 ++++++++++++++++++++++++--
 7 files changed, 408 insertions(+), 9 deletions(-)
 create mode 100644 arch/riscv/lib/memchr.S
 create mode 100644 arch/riscv/lib/memcmp.S


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.39.2 (Apple Git-143)


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
