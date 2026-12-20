Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5B68606A31A
	for <linux-riscv@archiver.kernel.org>; Sun, 20 Dec 2026 17:27:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=g5m2IaKl;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=mEz/b9+W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1uhSK894xW9dD3lYV2y/n+oA0sJv6dZO7LdTIxm5Ppg=; b=g5m2IaKlvatnUYsYfbeRuBGS2j
	Tcwe1Lhgw4V9IsGAhVl8XkvLAKhtYs+4w+20iso07x38KvoHTuFUhY3dHHZn2HJKiWR8gXsoFluqP
	RN1shh6c5mEREq62Z55UwCcFfqLbputVWDFwrtFiEzhlo0z0X8W41ib8R2n84zK5UaVoBmEBBjoYt
	xd293X10MrpM/EGWivz0YzrjBYaY0vhzrREpqFwIfAMQwDxQFi8+ERFkqJCdr+RCDGodsSCAU9x7l
	kU3ehnOslB0uuYV8twVvOP1f2qEIDAbkI65nwtm9cf5cCWuSGJdmYvYrihB2KOiitQDYgGVSFqw2T
	SlZ619dA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfKgy-00000006bKI-1vIR;
	Sun, 20 Dec 2026 17:27:28 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfKgv-00000006bHe-1qtx
	for linux-riscv@lists.infradead.org;
	Sun, 20 Dec 2026 17:27:26 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so3288805e9.0
        for <linux-riscv@lists.infradead.org>; Sun, 20 Dec 2026 09:27:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797787643; x=1798392443; darn=lists.infradead.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=LOD5H2VpYNr+hI2kUfNSWY81g8UvspZw/7+vZuLXYd4=;
        b=mEz/b9+W5bX65Z8WcJwzcEL8Rp+DDTu+HH5La7vjVks2AZCK1/f7ZWgiPr24UedDKk
         K7aQOtfCpxaiUV/xalOj/MX1TWlhyln8J6dXSj/wjfo29lBIMQ9+vwGxM99lUx+EDu8f
         zKeskUD/xROjWZfyiH8dYMPq/HGPw0tQ5/DpA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797787643; x=1798392443;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LOD5H2VpYNr+hI2kUfNSWY81g8UvspZw/7+vZuLXYd4=;
        b=nsJflmWItT7ltnnDd0P6cFGyDQtvuW1fWRTQP4DSl5lQ9osCs9jN7yuqy3/s6QYgST
         bcr5uG1e2daWq4RUUklg7CEuqRwVvrzEbsTr8MgXwSyQX9+d3DMQggZkClL9nOgah91c
         IdTE3DzT7cDhaz2awB8FHgQlzeAnP7bV1v4ng2VTycAqr6958VXQg0FGelrtNOSwpek7
         2Vf4yN3jhEwBaJ9zmNp+OSAK636zTBRcyASZ7oNUOVvJvOHgd34enQZckmYYgkjsTKHn
         8Ok6vPMsKb/CvguGSPjDyhB4/C8mPQ7uWyXSHxRiHxSwo5CfV3Bh/2Da84t1+9klTymH
         a/PQ==
X-Forwarded-Encrypted: i=1; AL+hErEYGVFd20uqXwn95E2TrmBmGywWbA7cv5EcEnhzV3FcqhIK840MpdSE2J78NJvBeqnjlyA44mzAXe+e7g==@lists.infradead.org
X-Gm-Message-State: AB4q+uHWid+FjAkM4KmvXGvsv8zmv1fLf/esj75XrU84Wx/uBv77wjdN
	sg6gKDHlEY7lV20oD3mWmf6jJqnK2G/NvPGohJK5Ej3UwRAvcbVsXWteO4O8Gk6fYUM=
X-Gm-Gg: AZFdTZcL+wRBKZxuCcoAILhypg5wlAUONdS34czJ02pBTUM8d5+ynf0CfuKAPoHTK++
	FDXIC5TFkOKG029dov07kjvvWOdlqxMMb4WjJTm6va/5hDjRuizm0mXueQ5plZ4zLslewVBkFD9
	01QvCH6X/eZaCQr6lJEctgx89Al8BLh8UPf3XbgzMoGk3DFKpxO+Q/E3k0IJAs2byD+iiSMVcDx
	ShjdNlBHIvt2+3y3kJmaLug+OaSitY21wNuKC5XU8XAYuX3fI07+cxmYyGuX5iR3HidFn+QvyT2
	q5lAvVRDMoNz1wnf7W7S9qcNawUbM4fo2jGW7dfrmMy3Tr+A54BdBqe5EsdH81LUFQTainJ90uU
	BUU7mQnBCVxe8thTpg0zXfvxkNwnltShiwdJvSEVWNS5WJo4mF5lHSbGJV83a2BYYvD6C1SeByS
	5IoxkFqSFkLhDFC6v0TctiCtqykZWQ1814SdcLEwlF3CnWvN950buwRbOQwdXzCi6B886ROTT9z
	ZuA1x1RizIGBVXFeIMHV3qlveuxRNnT3zLW2YqLstOzqUJyi0vv/F/AlXVTfNYFWakeQpzs6xFJ
	aEpb9geAH5SMWB5cJXLrIw+G54ucd9MNcAqeBYa5CD+xFiytNN3npiMnV9L6e5bxt57QT4MeBrY
	D08OSBVwOovI1d4hxb/1dDwWyXwPe5QAU3EXCo6rS/qv/gnC/qWiSu2wWRZRABNa39qTYUxE/Oo
	Ay2J8K3MCHWRO8fbhTf03bhRIYv5q8EV7R1GIHmMT/exCwAYhFA0tfDyq8wFZwcdYaFl9EivE3U
	6Yck9pX/DKqjeOgJ1WK/gIfhqjbxG77vFgo2uBdYAM=
X-Received: by 2002:a05:600d:2:b0:4bd:bc2e:8bcd with SMTP id 5b1f17b1804b1-4bdbc3dd15dmr26898835e9.11.1797787643438;
        Sun, 20 Dec 2026 09:27:23 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm64234695e9.1.2026.12.20.09.27.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:27:22 -0800 (PST)
Date: Sun, 20 Dec 2026 09:27:20 -0800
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
Subject: [PATCH v5 1/5] mm/mseal: move MSEAL_SYSTEM_MAPPINGS to mm/Kconfig
Message-ID: <bf54fdd073a21193179849c7d952830960c993dc.1797787473.git.chris@chrisdown.name>
References: <cover.1797787473.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <cover.1797787473.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_092725_512925_691725B8 
X-CRM114-Status: GOOD (  15.59  )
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

MSEAL_SYSTEM_MAPPINGS is in security/Kconfig, but it's an mm feature,
it's implemented in mm, and changes to it need to go past mm.

Let's move it to mm/Kconfig, next to the other VMA features. No
functional change.

Suggested-by: Lorenzo Stoakes <ljs@kernel.org>
Reviewed-by: Jeff Xu <jeffxu@google.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/Kconfig       | 21 +++++++++++++++++++++
 security/Kconfig | 21 ---------------------
 2 files changed, 21 insertions(+), 21 deletions(-)

diff --git a/mm/Kconfig b/mm/Kconfig
index b0b8bbf8d9b6..ceee5d051882 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -1346,6 +1346,27 @@ config ANON_VMA_NAME
 	  area from being merged with adjacent virtual memory areas due to the
 	  difference in their name.
 
+config MSEAL_SYSTEM_MAPPINGS
+	bool "mseal system mappings"
+	depends on 64BIT
+	depends on ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS
+	depends on !CHECKPOINT_RESTORE
+	help
+	  Apply mseal on system mappings.
+	  The system mappings includes vdso, vvar, vvar_vclock,
+	  vectors (arm compat-mode), sigpage (arm compat-mode), uprobes.
+
+	  A 64-bit kernel is required for the memory sealing feature.
+	  No specific hardware features from the CPU are needed.
+
+	  WARNING: This feature breaks programs which rely on relocating
+	  or unmapping system mappings. Known broken software at the time
+	  of writing includes CHECKPOINT_RESTORE, UML, gVisor, rr. Therefore
+	  this config can't be enabled universally.
+
+	  For complete descriptions of memory sealing, please see
+	  Documentation/userspace-api/mseal.rst
+
 config HAVE_ARCH_USERFAULTFD_WP
 	bool
 	depends on 64BIT
diff --git a/security/Kconfig b/security/Kconfig
index f7bf6cdc6229..1679e8d009c3 100644
--- a/security/Kconfig
+++ b/security/Kconfig
@@ -49,27 +49,6 @@ config PROC_MEM_NO_FORCE
 
 endchoice
 
-config MSEAL_SYSTEM_MAPPINGS
-	bool "mseal system mappings"
-	depends on 64BIT
-	depends on ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS
-	depends on !CHECKPOINT_RESTORE
-	help
-	  Apply mseal on system mappings.
-	  The system mappings includes vdso, vvar, vvar_vclock,
-	  vectors (arm compat-mode), sigpage (arm compat-mode), uprobes.
-
-	  A 64-bit kernel is required for the memory sealing feature.
-	  No specific hardware features from the CPU are needed.
-
-	  WARNING: This feature breaks programs which rely on relocating
-	  or unmapping system mappings. Known broken software at the time
-	  of writing includes CHECKPOINT_RESTORE, UML, gVisor, rr. Therefore
-	  this config can't be enabled universally.
-
-	  For complete descriptions of memory sealing, please see
-	  Documentation/userspace-api/mseal.rst
-
 config SECURITY
 	bool "Enable different security models"
 	depends on SYSFS
-- 
2.56.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
