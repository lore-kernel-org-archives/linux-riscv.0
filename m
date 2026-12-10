Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B3ED606A323
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 00:33:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bC02b6ve;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=X0ieWz/b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Cc:To:Subject:From:
	Message-ID:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	References:List-Unsubscribe-Post:List-Owner;
	bh=wWTeIX0aiMrtWT4GP7KfBjM2uRVciRI0aDl28h24LcY=; b=bC02b6ve+ln95TTS1AfOIuvoaW
	e125Q27tBZtoZAkUlabdQbWFoBVueYS7ERnaZPZNbeoaaEqS5o9jr7pZ0LFiFeNzJi0K37zKcuSCQ
	XuWsYXrfVkAhUyWDF8WzxhM0dLdLEpR6Qx8yK3XMqR2Dqm65jdiQhS4dvLNtQ01zeT4btxL56oys6
	EcXBhJO1kJwiq+lA6NiwooAQBrY7dbp5pC+0EatlrxyC90RiKCMNega/6nPo5fGETKhXnNPFf/pm+
	jGKCS1zx8mtsRpobSkaZh5Nh5KOhAsi0sNCmZakwOPb23ZEjUwU/fzUBok0HNU/sij2Y6Sc7ePOmt
	ekQvbXLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbS5j-0000000DXy8-1KrD;
	Thu, 10 Dec 2026 00:32:59 +0000
Received: from mail-yx1-xb134.google.com ([2607:f8b0:4864:20::b134])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbS5h-0000000DXwr-0PIv
	for linux-riscv@lists.infradead.org;
	Thu, 10 Dec 2026 00:32:58 +0000
Received: by mail-yx1-xb134.google.com with SMTP id 956f58d0204a3-67db8985419so1988974d50.1
        for <linux-riscv@lists.infradead.org>; Wed, 09 Dec 2026 16:32:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796862775; x=1797467575; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZDQdt/19bZUSFszwfgW4HNINUJumP1Qauoc+qZHKtcc=;
        b=X0ieWz/biM1Le+LP6HKq7w9axr/8mDuw+CCyU4aMfPP7E2DFiDcwWu4YdkWA7aIMGD
         hfneYrvxeLe+MZpdGkhqz8PLuGITv5Ltz7jEdFr7pJ2H+r80jsC4S7Pi99uxAJxSqPYI
         6ffmI5/RvMiAfV48qCH92IJ4eWcgncjj1c23Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862775; x=1797467575;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZDQdt/19bZUSFszwfgW4HNINUJumP1Qauoc+qZHKtcc=;
        b=qKMghIQqqzDLh0fCw+H0FTWEOyjAR5TuDHY+bSdQWnP425QwroqdUBGmEu3mwoEleH
         r/jec9TpCuoeBX5KXickQb0f8EMxjZxjffhbgbAKoME2p6IuRkIHsh/52Oze9odXxD8K
         v+jhr404VwE6RhNbU7/0tN4LZ3lmUMeuCsJzXCZdl++v/uLwry6QxRGXztQw9a0vI+NY
         1LRYxqMxIxaQbLGoGTgnpbgab5ppjc9uOBeUjanxF6E4bOoECSnCZl0UF5a8Ipp7TdgA
         eCmYVHIvoaFn1CzqzXEhXMoAOCT6PHjbQmIEAvZf+2OF/junnP8MguIATO6jl5ZtBaQG
         MW3A==
X-Forwarded-Encrypted: i=1; AL+hErFEwpIEBOaQE355/2vL4vtu+0A+gKG6ll5kAcJqFSr/JMaGuOws8j9YSAy7Xlg4uDZFFAW4c8EbYKnSgA==@lists.infradead.org
X-Gm-Message-State: APuU4Z+CrmBPjDi73JR3xCQCyaDhe6fnXEuyGwWvySsVhTZKAONQ+I6Y
	5ywgwIu82JJ6FJa/mSvyQSrTG+1N7HxKuciQtA4tR6QzVi2L6Fl0t7N7btcQbstrYs0=
X-Gm-Gg: AZFdTZdYMEdz2+AK4X6iPWz4og0kOg0fvSq8ofLaMP8IqklqqfQBDSmKP0LkersUwW5
	IK5o6k26JOoaRhkyQpm4VQJnZ5Stj+DVuQxyjbiPCz10spzvARXneILeLbX0ye7xc9pYdynGDwF
	HeW+cwtw4InEleABy4v/doe/8epzYJbjfkMdgvbVVz01kfgWOJDBaKVE9qDEvMuxwei7O7J6GTJ
	ddKNjXH/RZrUH2Rr+8Jz/rG2zTamggnDJX7peqN8d4AC6LPmD/xH8TCdJoYL/no6jMY2D1WFmwW
	4RVRw5D6wzO5XQxnoluEvHBMVKtr7bxsl+zebl4krK8Ro7XCV6n1t6gUIS4QN1kciYYDeV1uKbq
	jhuP7wFhogl26gyvUtXGa0miepq6je0Wj0GIG3Ax6ZCWXszXytRTUJaFQUrh9DJ7fi8tZpR9BMs
	bgEwkQHFPfO7yna3SDRPq8/DfdPKHDK6CTYSsJpLpv7AS9UjeQjQafYZ86D3b9ydb7FVDScdRaH
	1jVc4YnhLHYOKVVBDxsFkz5BmVhHYtkr+gUE61rzDkrGjsU+s55cGarA55gslDPFbmEaidK5czY
	VS1X62pCRRZZzI9r3ZQ2pwyqDWcIoAkFagasAxohvlL12fNy6k9URqPx23opc5kCQI6QVBY80YJ
	pKUuGcoWEyDwHcFc4gFSZK5sSNNvNKtqTj81bOu5LyY/dpB4QMS70frtQT1s8XM0Q1OYaN48KYv
	nQaFzwtzgpHJqPX5P60FS6v0SJQ2CQ8oTvjt+iF3WK9KmPoL13iiLJApK+BX8R4B5llxNJbqUjS
	678jiV5K1LjAE9vj5nU
X-Received: by 2002:a53:ac99:0:b0:67d:be3c:9582 with SMTP id 956f58d0204a3-6802db043f1mr1819086d50.74.1796862775179;
        Wed, 09 Dec 2026 16:32:55 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cadb6b9sm2143769d50.12.2026.12.09.16.32.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:32:54 -0800 (PST)
Date: Wed, 09 Dec 2026 19:32:52 -0500
Message-ID: <cover.1796862702.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at boot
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
    kernel-team@meta.com,
    sashiko-bot@kernel.org,
    Jiri Olsa <olsajiri@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_163257_159241_41002131 
X-CRM114-Status: GOOD (  14.57  )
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

System mapping sealing is currently a build time choice. Hosts which
want it and hosts which need to move or unmap these mappings therefore
need separate kernels, which is not ideal. Let's allow the administrator
to choose at boot time.

v4:

- Drop the warning on unmapping the uprobe trampoline instead of checking
  whether it's sealed (Oleg, Jiri)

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

v3: https://lore.kernel.org/r/cover.1796692823.git.chris@chrisdown.name
v2: https://lore.kernel.org/r/cover.1793718940.git.chris@chrisdown.name
v1: https://lore.kernel.org/r/cover.1793094611.git.chris@chrisdown.name

Chris Down (4):
  uprobes/x86: Don't warn if the new trampoline can't be unmapped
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


base-commit: 5de611897f30f5c33d3bc62b67a5c51c225917b4
-- 
2.56.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
