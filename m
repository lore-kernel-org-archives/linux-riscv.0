Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 153D7606A69C
	for <linux-riscv@archiver.kernel.org>; Sun, 20 Dec 2026 17:27:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GSAfP2rt;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=A9UVzu5v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=V/a0Y6WL9iNVPPfx1vygCyKW573HdmgGvM8c8LQ+Vfk=; b=GSAfP2rt1orZoY6KgbojOLNY+L
	OuQF66CluBrGEzqwAfxg+eMc5xmHfvSz2NXyi5elCNL+zbSVgC6yXsuAqzXCpQGc1h8iAlVdpEL5M
	BulxCYy+VS2fO0gZNhJ+VaCOlREIh+Np3qWxxktm8Xsk9XfMqAJEZcZUmp2rGzeVP0Byx8VaB2kCL
	oJ4+9bjnxUnAzTrpSRJPgh9GuEqdB2+r9uIwFYhv1Uc/36An/od2aKa53pi+2hZkG86JcAurmyC4e
	XS9FoTf8fgNT/OyyXLlLIEoO9djJJlXvYZHi4Y3rfyYyjsq0SvGSDywDxLf8wkr4/eD5RCcPym9ut
	du0w5qQA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfKh0-00000006bLJ-3HwF;
	Sun, 20 Dec 2026 17:27:30 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfKgx-00000006bJD-3nml
	for linux-riscv@lists.infradead.org;
	Sun, 20 Dec 2026 17:27:29 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4ed488691d9so1545834f8f.1
        for <linux-riscv@lists.infradead.org>; Sun, 20 Dec 2026 09:27:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797787646; x=1798392446; darn=lists.infradead.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=VWdlb4328dEkcIlNu7azdYKAcaC/TH+DNuXkQ2njj48=;
        b=A9UVzu5v1+5xWbdPZseMUq2O/5bImC1TUouz/i48rUmn02M8oKLv07d4j4XiuRkDbA
         YDjrqGwvfSW/3kSG3E0H+uiOEUneGExtVwVU8P6SpjXxbf98PvlHuc/8+2k9qz7sd099
         7dAK8uEHDcRfwBZ4ruu3Bxv0ZAQDKKqr1YQ0c=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797787646; x=1798392446;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VWdlb4328dEkcIlNu7azdYKAcaC/TH+DNuXkQ2njj48=;
        b=Gnkpb2ksY4hDxf9AP/GGftS4pM+ubnHwrWz8IsUShDTjyolnBZavHKpa8QSKqdGJT6
         wq/qRIrIgZ7SrqF4nv9Uk0DdgZd0nEO6uVXHREivrMkoId6ApA1S8/1lyjUb5tmwl+Wh
         qm4OrPeU4+WZI/j4rI3FLoOifjsRuSQaTJkTYURPLcxAgWy+QPztzwsCIEWK9LO/BLL7
         SF9UR5par1OSRAdDoy6V3zMlYhFA6kcGuC8Dp1rCycjbRk0DcqiXJfA86/2gKTcnpsTK
         /QC1q+68ypDitnkrDnyagTpyo+s4dLTpx9ovqRmxWFCNO+kHSR5t5NuPMjTNzgTJdxPz
         q07w==
X-Forwarded-Encrypted: i=1; AL+hErECZGL45lWZuuWPHACHhzy2nkSopLvn2fDN4UrzMAizOo4pYQdkVIRACcswPCjnfwW3UJGcqhEBjPpoBA==@lists.infradead.org
X-Gm-Message-State: AB4q+uFFT9eexnkJ8uH83dd4qCUBbZvnBTMVG0iMzQU9ZyIqSua0GbA/
	dB8A47ptzrR0ossXs1ocnfJ9ibkfwLMZlul1Yy3+AhEdv0E8SwuhIXDs+blUtBewpg8=
X-Gm-Gg: AZFdTZdk1r2HKpQAkAkN4jajOnXHdEGFkilThtzKm9qSC7BpBtAdV62hW0dNxSM4Agh
	Rfx/jtOczVh6wzrRfgm5Li5aQZVRGgHOnODIhGfKSeBUrzP8I/w+NCS6grNimCJ10jZqx0yVhIh
	XK+3/cbJj6uXZ4ghnJT5Yxrr9gl6HJHUUpI65UZv7f3hQwQDcnmbaDHtSYz2tlLs2AeFGeMfvfB
	6v3eW3Mhcik6n9yaQY1L3tDunWNoxardNTtwdWviwYhxL3IerGcw5JPeh1U1msp+2N2Dc2CTrFL
	z/hfj1XxoB4x6ZQ9voCUHMafbpsSd9wjfG5NFTYJ/OfzBOe7neVwWzhoYsyFss0veb8+39jdzk8
	9W2ZQdubkn0hAOg8SF30zlYfIYoJJ6kkW8pjJI4TF+NDQkBwAJF17YXu2251qfvr7PANrWpkQxm
	ro1vOkNL1ynalTWFLMY1gEbrOpKZoFxY3Gi/mLepOg7JZN2vlGoERMwz75ruC5jgFUq+3ESGA+V
	EGvqrJs9mBxiLRgHJ3erz7COt/OF++8BtU0Jaz+alHs8N9tGkh6kn9GzqdVlNTwkeRtF2USb1Ot
	LhmVKTSKZSEJgwAp8HFBtIzbA4TdPgHd+WCE/Tc8pCLw291DKEhdAibc22CfgT5iCgpbTyvHh9v
	UhAt3p5DgLROtD2gLZSKNQroBPDwRPC3ZSIFA8xRPZprKaFek1e4i36n1jP+pn8J6RIFJj+PMY1
	lUsGIqcou28n96pqrbBFHrnmDqcj+sAG69TPRmf8Ix4m4rL91AymtuSY7UQZipAI7ZTAkpgeuID
	hKS6GXADJCAAdXdjm//JRm1ETp4QEcaHBts0klaP08=
X-Received: by 2002:a05:6000:178a:b0:4e2:b959:d45 with SMTP id ffacd0b85a97d-4eee3c8d27amr8443178f8f.29.1797787646205;
        Sun, 20 Dec 2026 09:27:26 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419f78sm11749159f8f.31.2026.12.20.09.27.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:27:25 -0800 (PST)
Date: Sun, 20 Dec 2026 09:27:23 -0800
From: Chris Down <chris@chrisdown.name>
To: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>
Cc: Jeff Xu <jeffxu@google.com>, David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
	linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, x86@kernel.org,
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com,
	sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mark Brown <broonie@kernel.org>
Subject: [PATCH v5 2/5] mm/mseal: make MSEAL_SYSTEM_MAPPINGS depend on
 !COMPILE_TEST
Message-ID: <f928c05b51f1398bb9160b55aeef4388482847f7.1797787473.git.chris@chrisdown.name>
References: <cover.1797787473.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <cover.1797787473.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_092727_982684_714B1F83 
X-CRM114-Status: GOOD (  11.36  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

allmodconfig and allyesconfig turn on everything they can, and a kernel
which seals system mappings breaks software which moves or unmaps them.
Those configs can't select MSEAL_SYSTEM_MAPPINGS today, but only because
they also set CHECKPOINT_RESTORE.

Let's make that explicit with a dependency on !COMPILE_TEST, instead of
relying on what else those configs happen to set.

Suggested-by: Lorenzo Stoakes <ljs@kernel.org>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/mm/Kconfig b/mm/Kconfig
index ceee5d051882..09b0c26a05eb 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -1351,6 +1351,7 @@ config MSEAL_SYSTEM_MAPPINGS
 	depends on 64BIT
 	depends on ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS
 	depends on !CHECKPOINT_RESTORE
+	depends on !COMPILE_TEST
 	help
 	  Apply mseal on system mappings.
 	  The system mappings includes vdso, vvar, vvar_vclock,
-- 
2.56.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
