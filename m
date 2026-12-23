Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C5AE606A31A
	for <linux-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 05:48:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cYxvHN1C;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b30d52y7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=wvtNLXyM9rDoq3q+BgKjFyYa3cTUGmk9Cuf395IaFlo=; b=cYxvHN1CnmrYl2e+lSVfIHKtox
	+Wj+1LcAvnPTp/E/qpUwjoZJalLb4Du15sgHQEgXdfsCs1wXKIC2GEA0JnAzBLztW73ozi6b52CXf
	Zzq8S18r0gfrIdyfiJ6svt6CdSrT6uzjzX2XQuhBTgaLRQ4b8tQcjSw7Po/pjKEcz9HwnFHmUU/X6
	zh0VmLjUbQBYMRikAdCSU29gPxVCKZEMm2H/dxfY1DVkKEU0McJlGdAGbO8sAnnnMWTRrIhpXGqkD
	nAy74ibZbfGSspFlbhqca037YuiJwPKcc4mW7HaD6UtlB4WiIqkoYVTk5+eTLr2GRfxDzV6A985qO
	H+TEfXdg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFCN-0000000CUe6-3qfK;
	Wed, 23 Dec 2026 05:47:40 +0000
Received: from mail-dl2-x0b.google.com ([2607:f8b0:4864:38::b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFCK-0000000CUdW-45A4
	for linux-riscv@lists.infradead.org;
	Wed, 23 Dec 2026 05:47:38 +0000
Received: by mail-dl2-x0b.google.com with SMTP id a92af1059eb24-1c06e85a231so27610c88.1
        for <linux-riscv@lists.infradead.org>; Tue, 22 Dec 2026 21:47:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798004855; x=1798609655; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EjkOVQdAFY4WnVx5x/gcFupr9leBTuQCPmMK3EdVtN8=;
        b=b30d52y7B4HGV5hBnDBoa99yKWYeOBZ/Bpw8pkMcajAA+5mIjW0IntttixAP0kJu37
         tiLvtpmdo4dVC0kxAoVUzRsb3evrfZRsIj9fUxq3w5l8ySXWG7TjzczJKK433iZVROMx
         gLez+3TGVZJ1+ICPQTc4BnBaeuN538h74ORUgeczK2H9XPvQBe/kbE/viauiusbtI7kc
         O1mP9Hnkhtpezez+mF5t7g3SyPtHbmRy9m20Ok7HbIIKuc5RCv9JSa4/qqCeY2X/tbSp
         nmCVrc+qo9SlxL40r1O66IFw1JvybKt2JEFPc2WwXGb+Lf6102vaagD5EgOY8B9CoDlP
         9PWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004855; x=1798609655;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EjkOVQdAFY4WnVx5x/gcFupr9leBTuQCPmMK3EdVtN8=;
        b=ZFGy/1sP6cceHFguSLKI5GNCqyMEEoevUxvKmriKpR1c7GbM8Ma/zE2jl/tvF8nLQu
         17oZ8dwBZRlHwvKzXMG526VZoFZsFwDcCH26g3vDFduwts5OrqV7o+FD4g6N0zAKdlJM
         Q7tzsX7UWbEjWUgKU6adbRV4yCGDFc7CGPWEYnZD4Nq8GeLIejSV9zy4LQp8r/hs2p0d
         30S7UixCPib0vNlF237VkvslNfZ95ivbEQhlOqvRp+DRN3EfglQn3Qm/KDnP4DA2KKNQ
         0tz7yMzVp8eynzm0dvHMFvLRBgbpsY2hBPvqAURrSMwT9qA42/MeruRCjao4LvGZrbny
         0+3Q==
X-Forwarded-Encrypted: i=1; AL+hErHIqPsZ6dm2eIh8Bkx/EfCHDozwtM5OfA2EQdxuppq0AlOGL5RfEY3XsACPPottlNXFp2Ijmfx0JkK68w==@lists.infradead.org
X-Gm-Message-State: AB4q+uFOTSgxx6swhAX4XGRhVrNLAL/ztSnDAYv7pJ1hjzeMroZQi87q
	b8e4nymyV6pKkGi2a+bgQAywYqHIaAOtZctdshH64JvwJaUERBQEdv8M
X-Gm-Gg: AZFdTZcWk6l8xUdphUVGTpsgxAHGlmVIdIo1yOaDJRTTzdXcgUhoyUhoOEl+uoCJVDW
	/ljVsjBWro/rfusoizwnRka5DaaqoStaBoWTJzj6jlmWmzRQ/AYtQeWDa2vHx1PxxBeyJFxpqlQ
	sNMcYEgKMe51BYjBB/PfT6FZn1cNDZkBrA/NMlKBevpDscY0agRnnTcdPkMxCZ87BZ5eQdQp0H3
	7cr4hqDnfxcW4mEnvPa02r3ru65jDwvq8nlPGeywBjmn+552Om+wuz24la39q4AZDBpF2KlyGJZ
	ZnCqLgwyKurM9efl8DBjdYZLNJCMbbCXuKu+CclINA32M0mPrf5GBkRAwE+VWfJadthmcCdbbnG
	aJLL/0h10FXaI6OgSF8ilDUMyxFHIZJ9YhufMuOpyrmueRlmQgJQ3+XPFCYU9eP1MIzKuegZgwG
	T1i1zuF9P5BE/QFf90yGNnqQVSJJiPOw0JHvs0C3ve16KGSvQlxyMSBqP07qeSnQgJRHzTzDQ/H
	DMJMflecskhnAaLbjZi5lmx3+EvgP22F6KTNU84wlNmBCjodqkJOOX25q4GbLwaRvJcKkOB9E9k
	CmZFyQQnEXcnLM+Ar2Hc6o2qlbeMVsQgzTJNfVAdU56lLrUOjLY=
X-Received: by 2002:a05:701b:4582:20b0:1b5:aa3f:5eda with SMTP id a92af1059eb24-1c9bbc5bb1emr4017465c88.13.1798004855407;
        Tue, 22 Dec 2026 21:47:35 -0800 (PST)
Received: from [127.0.1.1] ([38.71.27.225])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm38065383c88.14.2026.12.22.21.47.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:47:35 -0800 (PST)
From: Li Ruijian <li.richking@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	=?utf-8?b?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>,
	Pu Lehui <pulehui@huawei.com>,
	Tiezhu Yang <yangtiezhu@loongson.cn>,
	Huacai Chen <chenhuacai@kernel.org>
Cc: Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Puranjay Mohan <puranjay@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Hengqi Chen <hengqi.chen@gmail.com>,
	WANG Xuerui <kernel@xen0n.name>,
	Shuah Khan <shuah@kernel.org>,
	bpf@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	loongarch@lists.linux.dev,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf v2 0/3] bpf: Fix bpf_strrchr() char handling and RV64/LoongArch64 narrow unsigned kfunc args
Date: Wed, 23 Dec 2026 13:47:12 +0800
Message-ID: <20261223054712.3047320-1-li.richking@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_214737_010709_28B7DC9B 
X-CRM114-Status: UNSURE (   8.08  )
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

v1 of "bpf: Take a char in bpf_strrchr()" changed bpf_strrchr()'s second
parameter from int to char to match bpf_strchr(), bpf_strnchr() and
bpf_strchrnul(), and added a selftest with a byte >= 0x80 ('\xe9').

As Sashiko pointed out on v1, changing c to char fixes x86_64 and arm64,
but the new high-bit selftest (as well as existing bpf_strchr(),
bpf_strnchr() and bpf_strchrnul() calls with bytes >= 0x80) still fails
on RV64 and LoongArch64:

- The kernel builds with -funsigned-char, so BTF encodes char as an
  unsigned 1-byte scalar (BTF_FMODEL_SIGNED_ARG unset).
- Both the RISC-V LP64 and LoongArch LP64D ABIs require callers to
  zero-extend unsigned 8-bit and 16-bit arguments to 64 bits, so C
  callees compare the register without masking upper bits.
- Both BPF JITs skipped unsigned 1-byte and 2-byte kfunc arguments,
  leaving sign-extended upper bits in the argument register when a BPF
  program passes a signed char >= 0x80.

Fix the RV64 and LoongArch64 BPF JITs first (patches 1 and 2) so narrow
unsigned kfunc arguments are properly zero-extended, then switch
bpf_strrchr() to char and enable the high-bit selftest (patch 3).

Verified under QEMU across x86_64, arm64, riscv64 (both Zbb and non-Zbb)
and loongarch64. AI tooling assisted with the cross-architecture JIT
audit, patch preparation and QEMU test automation.

Changes in v2:
- Prepend patch 1/3 (RV64 BPF JIT narrow unsigned kfunc zero-extension)
  and patch 2/3 (LoongArch64 BPF JIT narrow unsigned kfunc
  zero-extension) as reported by Sashiko on v1.
- Shorten test_strrchr_hi() within 80 columns in patch 3/3.

Link to v1: https://lore.kernel.org/r/20261221065554.10647-1-li.richking@gmail.com

Li Ruijian (3):
  riscv, bpf: Zero-extend narrow unsigned kfunc arguments on RV64
  LoongArch: BPF: Zero-extend narrow unsigned kfunc arguments
  bpf: Take a char in bpf_strrchr()

 arch/loongarch/net/bpf_jit.h                              | 14 +++++---
 arch/riscv/net/bpf_jit_comp64.c                           | 45 ++++++++++++---------
 kernel/bpf/helpers.c                                      |  2 +-
 tools/testing/selftests/bpf/progs/string_kfuncs_success.c |  2 ++
 4 files changed, 38 insertions(+), 25 deletions(-)


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.43.0

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
