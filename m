Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A342A606A31A
	for <linux-riscv@archiver.kernel.org>; Thu, 24 Dec 2026 08:59:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SuUcWE0M;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=JMkHCdVu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=iUPXd0omaBjKl2VgC8HYxHCdvsql86/OwTdt+sc/Ons=; b=SuUcWE0Mo0vwWt2uftAr0bFfZs
	o1PAI4CI408X9ndIPMa2lKw4BgZVmlo6PHnIzxkePyOGO6TZXTPEnia3GsZTP/T1Q7bEdY3Lf1yh1
	B5BFtuz+6tXlXTSWh8abJTbgXz+KSfyy0WsjKOrUNa/6/Lodtg+7qnXtI+U8T272AAfCYYeNADa7S
	alayCB8pqtVGsjNhvT1Txc1b9Y4FV94wQVE+zoVshoc9Ls8aIk6L+QDUpH3rDZQeJN2JZLWCH9yhp
	p2+gbRjiPjLNZK9heHFZvN40mvHhFq7LIE586QPBNQImN4Oygy2pAnkBdyExNsGrogn8sFdCpwXvk
	bcQ+LiAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgeez-0000000EimL-47YX;
	Thu, 24 Dec 2026 08:58:53 +0000
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgeew-0000000Eil4-3rVl
	for linux-riscv@lists.infradead.org;
	Thu, 24 Dec 2026 08:58:52 +0000
Received: by mail-dy1-x1329.google.com with SMTP id 5a478bee46e88-387486ad5abso4769455eec.0
        for <linux-riscv@lists.infradead.org>; Thu, 24 Dec 2026 00:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1798102730; x=1798707530; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hIyTetOK/3Hjz2CiMDenH9zDnFNcGBQD/nR5NNwqtf0=;
        b=JMkHCdVut/PXSf28hdzp5tuFy+akTLWzS2DDwBFXtpF5j6qmf2GfclVo2Sjtcy1/68
         d/LIMktuburRuf2gBHzLeVm4EDO05OhSLse/vqz7qwI6bKfnrha2gZHxU2EPNECG0ED4
         XG2L0U/fHheEfg/JOp4jd9ikHpAQSAnAkL+u7S8A8J7lYhtQpAggnpzMRfSIz/4xIlxC
         kEP7gXDodde8X1g6FnZ6iuPsDyIJgYDPIqGzbOatv5dcYFGeKQ7JBvtqTzNkacRdYvQW
         GyoNsSHLPdEnWwA/LV5hEZsRqcUyLKV0yt375i8PAjCI4mI60AfI9pfbsnUAp/idwDtH
         THSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798102730; x=1798707530;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hIyTetOK/3Hjz2CiMDenH9zDnFNcGBQD/nR5NNwqtf0=;
        b=2JjXHMQNbp+HzTAhFFKsjkJ7GkSnEjG9sBcU2Cg1TAd9JqYzpKpQ54jbNaRu5HbCfS
         w00geILFi6zUDYcLTC7Ckl3xSV80JuFT6CAS/FYEcKZdCmn1oVPvPFcacAsyW1YdYenK
         Dmue7BbnN0QcZmQOW8Jnz/TBwR2b4ASNB+z5SgIZwgihlR+ZD7M71JNPO6YPTSnwXkDp
         UTg0xQpRCgOT/gfzyBme1Z+wLgWcZ8qnvDfGw1OM8Jf5hfLIqsBjK646MFsIaehor0TA
         7Qy37+7lJST0FKP8wrrFLqmkAO8/dVyN9nuILMB48GJ1M171tQBWaAoUn0U2IIShzDCp
         lMeA==
X-Gm-Message-State: AB4q+uHfO7a5Ew2iSNfKV7hhc3GI4IvOkBM47hoVAnoAIkKBYC428GrU
	s9iOAwMWe/SCLigaNd+KdvRJepq97bYQ7P+lso414l7WS+NxdH+S8vogrKwGluchSxI=
X-Gm-Gg: AZFdTZef1UpBy1a0K07vFTMKyTc3bvGe7E3xWne1R+cyqZYGOquPUUPNvAbGrb8F0gt
	pxA46qousVCPMYkzJrnj5UsSHt8rBhzbS40LI+pZdeCDLuTSVmK0OY+7sNVHUGW4oJ2OM6hxa/4
	VnENqk81aOt6/D7/PSmMlY5Pw7ojN3VhK8mgDrmb4h69u3c31BJZtMyXre3iuUdlepN1SouoYvG
	bEJijg3FgnLhu/E7J2cXwmyqlAnoijvmIc9g9R6+gM0cc3aqYA00gJxJDGboEjfsIHX2mNyRI6C
	1eqCdZoSuLA2DfyVwAJkVLA+++IzCjq8vHN+1YJJymiklCBWg8ytFNMaxXKImbxeOY0ugg8wLpm
	ka6xs+cHXXzXGq67xcS2vHiK0CLHdhNdCOyz9tNkhcPzFuKvpDSFN7LeDUwgYgdYP1+hierJal2
	D6gnIreU8dJm7Uk9FvKXSybeQjuxPmZBZWEG/by6RIyYi+rRMHwWIaRGdkJp2ioOCf0Wg1I4gC6
	a+LiAPKnG7odoyixwXQ7NDF/udwYB4e2gLKqeINkue4nH3vyjLleHIOBae7nVOIncxBw/Qv1UxV
	pEbvt4cTgIk112OA3AsOmLqvDFu8TgaFX2aa5kNOgvpJL0Y4V2Vcn3hbtXK0HUbHeoasCgRVzZg
	YkMKXBUIx4Jse
X-Received: by 2002:a05:7300:5b83:b0:36e:b3e6:ebe7 with SMTP id 5a478bee46e88-38b2787add3mr11142547eec.26.1798102729752;
        Thu, 24 Dec 2026 00:58:49 -0800 (PST)
Received: from sw07.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366873sm49602768eec.18.2026.12.24.00.58.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:58:49 -0800 (PST)
From: Nylon Chen <nylon.chen@sifive.com>
Subject: [PATCH v3 0/3] riscv: Add support for vector misaligned load/store
Date: Thu, 24 Dec 2026 00:58:44 -0800
Message-Id: <20261224-riscv-vector-misaligned-v3-0-ccfa4e10bff0@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAMTeLGsC/3XNTQ6CMBCG4auQrq3pDxRx5T2MC2gHGKNgOtpoC
 He3RRe6YPklM887MQKPQGyfTcxDQMJxiENvMmb7euiAo4ubKaGMlKLiHskGHsDeR8+vSPUFuwE
 cL/Ky1O1O2No0LH7fPLT4XOTj6bPp0ZzjX+LSRY8UjdeSDjLdfSvSrFaC5IIbm7vYqUTRlAfCF
 gNs7XhlKRPUL1SuQypCQhrtqlxHTP5B8zy/AWj83CQaAQAA
X-Change-ID: 20261109-riscv-vector-misaligned-54773f80ca6b
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org, 
 David Laight <david.laight.linux@gmail.com>, 
 Nylon Chen <nylon.chen@sifive.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798102729; l=4254;
 i=nylon.chen@sifive.com; s=20260310; h=from:subject:message-id;
 bh=BSuv1yHNY0kT6oEQr07I0gQSCpRqKm8nfo5fA4PJ/Rc=;
 b=IZgzm/WW9qfhBTPXUCb71J82shCIEoeLnGNAmbNStaEtITBRRfvoC4rfaGshWE6ir7Tj47ywV
 Bcr4CVDXyAqBOs0X3j8S0cAKwozSdBDAcQPYTPZFPI1mhtkE7fnhnw4
X-Developer-Key: i=nylon.chen@sifive.com; a=ed25519;
 pk=+xtFLLbXfGd50d5UhR9oBzLTh+JLft7T60t3u7YMZPI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_005850_981627_3F52EDE3 
X-CRM114-Status: GOOD (  16.90  )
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
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If the hardware does not support misaligned vector accesses and the
firmware delegates the exception to S-mode instead of emulating the
access, Linux has no fallback and the task receives SIGBUS. This series
adds an opt-in emulation of misaligned vector loads and stores issued by
userspace.

Patch 1 adds the emulation behind a new Kconfig option, which is disabled
by default and separate from the speed probing. Misaligned vector accesses
issued by the kernel itself are not emulated.

Patch 2 lets hwprobe report that the accesses are emulated, so that
userspace can find out why they are slow and avoid them. It adds a new
UAPI value and can be dropped without affecting the emulation, but then
patch 3 skips its tests on systems relying on the emulation.

Patch 3 adds a kselftest.

Known limitations:
- PR_SET_UNALIGN is available only if scalar misaligned accesses are
  emulated on all CPUs. PR_UNALIGN_SIGBUS is honored for vector accesses
  in that case. Should its availability be generalized?
- Documentation/arch/riscv/uabi.rst still states that misaligned vector
  accesses are only supported with Zicclsm.
- M-mode/no-MMU kernels have only been build tested.

Tested on QEMU only, not on real hardware: with Zicclsm disabled, so that
misaligned vector accesses trap, and enabled; with VLEN 128, 256 and 1024;
with and without RISCV_ISA_V_PREEMPTIVE; and with KASAN.

Signed-off-by: Nylon Chen <nylon.chen@sifive.com>
---
Changes in v3:
- Only emulate accesses from userspace, drop the kernel mode emulation
  (David).
- Add RISCV_EMULATED_VECTOR_UNALIGNED_ACCESS, disabled by default and
  separate from the speed probing.
- Honor PR_UNALIGN_SIGBUS and the unaligned-trap sysctl, and count
  alignment faults for perf.
- Report the emulation through hwprobe (new patch).
- Decode the instruction fields instead of matching every encoding. This
  fixes indexed accesses with 8-bit indexes.
- Fix strided accesses using x0 as stride.
- Reset vstart after emulating an instruction, and update vl when a
  fault-only-first load is trimmed.
- Fix out-of-bounds accesses to the saved vector registers if the
  instruction is modified after the trap.
- Do not access user memory in atomic context, which caused spurious
  SIGBUS without RISCV_ISA_V_PREEMPTIVE.
- selftests: Skip if misaligned accesses do not work, survive unexpected
  signals, and cover the issues above.
- Link to v2: https://patch.msgid.link/20261117-riscv-vector-misaligned-v2-0-0163d9430ca1@sifive.com

Changes in v2:
- Fix riscv-allnoconfig build failure reported by the kernel test
  robot: build traps_v_misaligned.o under CONFIG_RISCV_VECTOR_MISALIGNED
  instead of CONFIG_RISCV_MISALIGNED, since the former already depends
  on CONFIG_RISCV_ISA_V, which declares the kernel_vector_begin()/
  kernel_vector_end()/riscv_v_enable()/riscv_v_disable() helpers the
  file uses.
- Link to v1: https://patch.msgid.link/20261116-riscv-vector-misaligned-v1-0-6c4d0ca905b7@sifive.com

---
Nylon Chen (3):
      riscv: traps: Add support for vector misalignment handler
      riscv: hwprobe: Report emulated misaligned vector accesses
      selftests/riscv: Add vector misaligned load/store tests

 Documentation/arch/riscv/hwprobe.rst               |   4 +
 arch/riscv/Kconfig                                 |  29 +-
 arch/riscv/include/asm/vector.h                    |   2 +
 arch/riscv/include/uapi/asm/hwprobe.h              |   1 +
 arch/riscv/kernel/Makefile                         |   1 +
 arch/riscv/kernel/sys_hwprobe.c                    |  30 +-
 arch/riscv/kernel/traps_misaligned.c               |  75 ++-
 arch/riscv/kernel/traps_v_misaligned.c             | 318 ++++++++++++
 tools/testing/selftests/riscv/vector/.gitignore    |   1 +
 tools/testing/selftests/riscv/vector/Makefile      |   5 +-
 .../testing/selftests/riscv/vector/v_misaligned.c  | 424 ++++++++++++++++
 .../testing/selftests/riscv/vector/v_misaligned.h  | 550 +++++++++++++++++++++
 12 files changed, 1411 insertions(+), 29 deletions(-)
---
base-commit: 05441d697f7f9a927264f4058cbbc6a03dfcac9d
change-id: 20261109-riscv-vector-misaligned-54773f80ca6b

Best regards,
-- 
Nylon Chen <nylon.chen@sifive.com>


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
