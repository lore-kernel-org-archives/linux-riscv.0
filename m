Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB198606A32D
	for <linux-riscv@archiver.kernel.org>; Tue,  8 Dec 2026 03:45:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1ellFFm5;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=p1RyrOQI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Cc:To:Subject:From:
	Message-ID:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	References:List-Unsubscribe-Post:List-Owner;
	bh=1NxsYlT2ntCnrp191N1IW6Mm+mzt86pf62Ibn+PrUIk=; b=1ellFFm5Ce+1JNvo1R4GyEoK73
	NGbS/gpJC5Rq1Hsh7UPKkGDQ29puWSB6Erf6KzDET35QSjD1TA3Ino2fcTwNyeASBea1aZq9V0kVV
	lPScF4apnhHI/gk87aoxQ1Yi1bc7o/Qm+qk7zjDe4B0giDuOnQ4r+uhNSdSK09QBzzyGJJ7DD47hl
	YePE/jB8LUPiHG0VRr432La6W1HMKZmQu1AWp0JHKIZiIJRWn10D1Ix8O6MwWpZ82bU5f6Lmott24
	fZawugqfRIMN4pzD8IBu6EceEfRL7xzWWxG1iqw52Qbe/oXMJhzDHI56aA+2ZTFx2LCrRY62JMoVu
	2aowLt9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xam95-000000086Kj-3AE5;
	Tue, 08 Dec 2026 03:45:39 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xam8z-000000086Jd-3Ut4
	for linux-riscv@lists.infradead.org;
	Tue, 08 Dec 2026 03:45:37 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so24731655e9.1
        for <linux-riscv@lists.infradead.org>; Mon, 07 Dec 2026 19:45:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796701532; x=1797306332; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LuOa0kdDrHIZ+fL6vHdnXY1XazCAXlfai9ysbQhrU7Y=;
        b=p1RyrOQILp5pA37p9aQZw0pVnoOnz+0bB94q9cVCAVKpAobzh6rCFD3pd/Bt0lOwbx
         XsXLeJnZJITRxyaQIzDrgTimUKW7e4RrcszDe2XeqvG1k9eSSJTCxRTIzZCG+2dasPXk
         FO2jJjCeTm50mp2IlQm2sILYN28jPIM+bnLek=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701532; x=1797306332;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LuOa0kdDrHIZ+fL6vHdnXY1XazCAXlfai9ysbQhrU7Y=;
        b=sWGkAw0QO1ptyAPGejHdKYr96mvl4AiQnkAtFy8/agUKpL2mLPJa6hgWNquxgyCcAx
         JbMD7uZlTSZLCqGJr2f8yQGdrEiYynQ4jqjHjl8EjrABKH4fn/DjFuardEuGNbWN9N8p
         rZm1OiSAO/FOzxEqD+B+KRwTPAGQZ6Jf154657sA4PYeODNa/axDxjJVDKripfKeGjnY
         k8aV0DLH8k1R6mv/2uybZSfGVTZEdmjqTBhyJW7XXX4uQ2sNErFtVarTvAHx669Dos8I
         /KWg7pHaKq4mcxl5e2cppXG4c0NEs3Z9bClNXvFrC2reUH889zQhpdeiuAlw9ce8qbBE
         2KqA==
X-Forwarded-Encrypted: i=1; AL+hErH3PDHhyYxw1eq+v+KID6mK6ADPOeFBbNJioJhtSEYTyH93HhYu5OsAvvTOhifAPNTDJQ9KT2A9uvb3/A==@lists.infradead.org
X-Gm-Message-State: APuU4Z+TxfuD1eR9IjJ4ePusZEQcKid1frTtjo7UK+EU2Lf82fGAyCEG
	JmBlc86xiI61z+pRooCM4shBkmyWqL5Vxra0La3A0TVwEWsuzf10zOJThsst7JkEZHA=
X-Gm-Gg: AZFdTZcz3H85dsGEsXjkdgz+TmmCEAqszs1V3V3iwxua+Qe9FVaLsQF4/3/5zVZelqM
	YVRcL/uLrzoKrBiKnSuZcaqtwti3cLZPYAfj0LG5OOt7jtysANtfat3C+75uTHw4JDoYXIAgUQD
	D76NqBUXAhz+j34VaR5zX1NeSbTwao0yHiOF02XJv2T7WG5uvj1/B0ct418Zfyf7EMOcJw/XoBm
	pNU8MXNlu61JKqpXZQWuKpQDsuEY/0HXV6ZgU890YGxI+O6ldSU7BCdEbsq7YY0XNyihFg1R+Cn
	C4j9FbSX2zDaylV5h6n+fJvcP1wtdF9XyH4Z1dm3yJEqqoBtIDRoYd8W0HVQhjB6BpIj4+/Tagp
	QMRQDTwn90JV1jNMnqvJz1tPsM+YwRxzpntIimmYL+z7SLFzw0Nt37zBwxp3UrDdpLipQ+oU1E6
	Msfj0w9FVcdiARzOD4O5QLW3k5rlQZ7ICmtgR3vA/jSVjFVLQkxhVdFd08+ZCsWRrbIpF+aYdRY
	eG48ZfqCaP/RcHg8g/tnyejR71GV3eHe+F+d8Dz2ovl36QxPRw/34OzbIOaKZfiEzXoeK0tvMNx
	lJDPS3Csux3JQZo2H9s1Jk1AsYeYm0sSD16nFFE5xY0L3c4ZELX0/4tnB6IraZN/rrtS2/avQoo
	3+JZpzJYCvtDr8laKP3vc2/vzREck/raqhzLAEEX4lyxOLFEnr7JAd4sZV+wB4qbGWebpoLKDpI
	iGqV6/esrggugvybke6GC8UsfLafsOFBhNYPya66/po7uHJOl3321QpQOdCPhQ
X-Received: by 2002:a05:600c:a318:b0:4bc:696:ee68 with SMTP id 5b1f17b1804b1-4bc0696ef22mr24338425e9.7.1796701531662;
        Mon, 07 Dec 2026 19:45:31 -0800 (PST)
Received: from [172.18.0.2] ([37.120.207.180])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07e58439sm21140115e9.3.2026.12.07.19.45.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:45:31 -0800 (PST)
Date: Mon, 07 Dec 2026 19:45:19 -0800
Message-ID: <cover.1796692823.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 0/4] mseal sysmap: Choose system mapping sealing at boot
To: Andrew Morton <akpm@linux-foundation.org>,
    "Liam R. Howlett" <liam@infradead.org>,
    Lorenzo Stoakes <ljs@kernel.org>
Cc: Jeff Xu <jeffxu@google.com>,
    David Hildenbrand <david@kernel.org>,
    Vlastimil Babka <vbabka@kernel.org>,
    Jann Horn <jannh@google.com>,
    Pedro Falcato <pfalcato@suse.de>,
    Mike Rapoport <rppt@kernel.org>,
    Suren Baghdasaryan <surenb@google.com>,
    Michal Hocko <mhocko@suse.com>,
    Kees Cook <kees@kernel.org>,
    Andrey Vagin <avagin@gmail.com>,
    Alexander Mikhalitsyn <alexander@mihalicyn.com>,
    Shuah Khan <shuah@kernel.org>,
    Oleg Nesterov <oleg@redhat.com>,
    Masami Hiramatsu <mhiramat@kernel.org>,
    Peter Zijlstra <peterz@infradead.org>,
    Jiri Olsa <jolsa@kernel.org>,
    Thomas Gleixner <tglx@kernel.org>,
    Ingo Molnar <mingo@redhat.com>,
    Borislav Petkov <bp@alien8.de>,
    Dave Hansen <dave.hansen@linux.intel.com>,
    "H. Peter Anvin" <hpa@zytor.com>,
    Andy Lutomirski <luto@kernel.org>,
    Catalin Marinas <catalin.marinas@arm.com>,
    Will Deacon <will@kernel.org>,
    Mark Rutland <mark.rutland@arm.com>,
    Huacai Chen <chenhuacai@kernel.org>,
    WANG Xuerui <kernel@xen0n.name>,
    Paul Walmsley <pjw@kernel.org>,
    Palmer Dabbelt <palmer@dabbelt.com>,
    Albert Ou <aou@eecs.berkeley.edu>,
    Alexandre Ghiti <alex@ghiti.fr>,
    Heiko Carstens <hca@linux.ibm.com>,
    Vasily Gorbik <gor@linux.ibm.com>,
    Alexander Gordeev <agordeev@linux.ibm.com>,
    Christian Borntraeger <borntraeger@linux.ibm.com>,
    Sven Schnelle <svens@linux.ibm.com>,
    Vincenzo Frascino <vincenzo.frascino@arm.com>,
    Paul Moore <paul@paul-moore.com>,
    James Morris <jmorris@namei.org>,
    "Serge E. Hallyn" <serge@hallyn.com>,
    Jonathan Corbet <corbet@lwn.net>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-mm@kvack.org,
    linux-hardening@vger.kernel.org,
    linux-kselftest@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-security-module@vger.kernel.org,
    linux-trace-kernel@vger.kernel.org,
    x86@kernel.org,
    linux-arm-kernel@lists.infradead.org,
    loongarch@lists.linux.dev,
    linux-riscv@lists.infradead.org,
    linux-s390@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_194535_010009_1E065C74 
X-CRM114-Status: GOOD (  13.74  )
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

System mapping sealing is currently a build time choice. Hosts which
want it and hosts which need to move or unmap these mappings therefore
need separate kernels, which is not ideal. Let's allow the administrator
to choose at boot time.

v3:

- Trim the series to the boot parameter (and mandatory infrastructure for
  that), with the move of MSEAL_SYSTEM_MAPPINGS to mm/Kconfig and the
  selftest changes to follow separately in order to make it easier to
  review (Andrew)
- Split the removal of VM_SEALED_SYSMAP into its own patch

v2:

- Skip destructive vDSO tests on unsealed 32-bit x86 mappings
- Move the sysmap tests into selftests/mm (Lorenzo)
- Use shared vm_util helpers in the sysmap tests (Lorenzo)
- Use PROCMAP_QUERY for the vDSO lookup (Lorenzo)
- Keep test changes in separate patches (Lorenzo)
- Put the enforcement tests before the kernel changes (Lorenzo)
- Move MSEAL_SYSTEM_MAPPINGS to mm/Kconfig (Lorenzo)
- Remove VM_SEALED_SYSMAP (Lorenzo)
- Seal mappings in __install_special_mapping() (Lorenzo)
- Leave a sealed uprobe trampoline mapped if optimisation fails
- Replace the boolean parameter with no_mseal_sys_mappings (Lorenzo)
- Drop MSEAL_SYSTEM_MAPPINGS_DEFAULT_ON (Lorenzo)
- Drop the CHECKPOINT_RESTORE dependency (Lorenzo)
- Document the software which sealing breaks (Lorenzo)
- Keep Kconfig default-n regardless of CHECKPOINT_RESTORE (Andrei)
- Retain sealing by default when built in, with no_mseal_sys_mappings as
  the boot-time opt-out (Lorenzo)
- Explain the security rationale (Lorenzo)
- Describe the Meta/Reverie use case (Lorenzo)
- Skip general checks on unsealed kernels (Lorenzo)
- Add expect_sealed for strict CI checks (Jeff)
- Use the existing -T filter to exclude strict checks when needed (Jeff)
- Test that no_mseal_sys_mappings leaves mappings unsealed (Jeff)
- Add the vDSO mprotect() enforcement test (Jeff)

v2: https://lore.kernel.org/r/cover.1793718940.git.chris@chrisdown.name
v1: https://lore.kernel.org/r/cover.1793094611.git.chris@chrisdown.name

Chris Down (4):
  uprobes/x86: Leave sealed trampolines in place on optimisation failure
  mm/mseal: seal system mappings in __install_special_mapping()
  mm/mseal: remove VM_SEALED_SYSMAP
  mm/mseal: add no_mseal_sys_mappings boot parameter

 Documentation/admin-guide/kernel-parameters.txt |  7 +++++++
 Documentation/userspace-api/mseal.rst           | 12 +++++++-----
 arch/arm64/kernel/vdso.c                        |  9 +++------
 arch/loongarch/kernel/vdso.c                    |  3 +--
 arch/riscv/kernel/vdso.c                        |  2 +-
 arch/s390/kernel/vdso.c                         |  2 +-
 arch/x86/entry/vdso/vma.c                       |  5 ++---
 arch/x86/kernel/uprobes.c                       |  2 +-
 include/linux/mm.h                              |  6 ------
 init/Kconfig                                    |  5 ++---
 kernel/events/uprobes.c                         |  2 +-
 lib/vdso/datastore.c                            |  2 +-
 mm/mseal.c                                      | 12 ++++++++++++
 mm/vma.c                                        |  2 ++
 mm/vma.h                                        |  8 ++++++++
 security/Kconfig                                | 15 ++++++++++-----
 16 files changed, 59 insertions(+), 35 deletions(-)


base-commit: c3d678a97d8033920cf1ce048dc5aea22c9c81ea
-- 
2.56.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
