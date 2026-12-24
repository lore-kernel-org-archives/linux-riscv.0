Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C0BD606A31F
	for <linux-riscv@archiver.kernel.org>; Thu, 24 Dec 2026 09:43:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z53RNM6n;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kav3Y+Bz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=myQd7vw9VBHE07pfRbdhV/ER+ZmZ4pB3MkeT7Tv4NOg=; b=Z53RNM6nKxhlaYr42IM/H15CPe
	AKVqn8Q4CBsfP8KysQeHFhnAwncZ2kGB5DbexUiM/wGa/QGIPHAFqrkZ7ytwP4PzDFwjAvUanhLRZ
	ahe02f5JuMxO9x0CQmfGMxAxmqhNk0DTC4+UlYJ56CKvHSBa8p/meb14qbPp7Q6eqKIPrdW0yuUFn
	nN7uNCgHXWhJKDsZdsjTMkGuGTkSp5jbDIZGE2L7iXUW5uUaVMpGudWMOMs2Smo2CU9ss++QKpRO4
	1kpapyJGGeYLbP2SKyjc8b+fTK05Y6KfV8OFamsqtaBDSuFXQnKwrsVNQ9WNWV5S+v6t3gYHPJt8U
	QHMiDDLA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfM5-0000000EoWF-0BIN;
	Thu, 24 Dec 2026 09:43:25 +0000
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfM3-0000000EoVQ-01p0
	for linux-riscv@lists.infradead.org;
	Thu, 24 Dec 2026 09:43:24 +0000
Received: by mail-pl1-x62f.google.com with SMTP id d9443c01a7336-2f720af013eso18233855ad.2
        for <linux-riscv@lists.infradead.org>; Thu, 24 Dec 2026 01:43:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798105402; x=1798710202; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/70RQZMe7MbLFmDYwKb0NTGR37oHSSdJX8xGnSxcVws=;
        b=kav3Y+BzCM1L3PVZDfrZuh+16iRDhxoUoQX0ecgm8MNgOWCrx15nsCz6RuYtstjocQ
         dxQQS50k/LzyIEmKonJ0PLlodvwkDqFtDs97F2X450L9mFIfApcO3/h6Jv4ZHOx0CUFs
         Z1VtHHVeIxKlOj+1EQ0wS0mSY1jvuxDj9sykN3xsqiFCEqzJfxxpyuT9nFcfH8wEsox+
         RwUnaynz2bwI18L7+7JOS6gMGfD2sRE/hXlw2tNkaPTs348k+hABN+ea1A1UXQsavtny
         hKYPaQrhb74QYlUEuAhdrzb6OJF93VPO6pMdfnvaLXh8OXJrM27WyxFtaB0DvKj8DElf
         BVCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798105402; x=1798710202;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/70RQZMe7MbLFmDYwKb0NTGR37oHSSdJX8xGnSxcVws=;
        b=WRTlL+jzIQgBom3FEgS0uIKxxTa5ZotxgA1qYQlU6VAWo1WTWonp9p3B582qiZTrWu
         oItuGRTc33vqNUoZ9GImQnEN/HC2iVu7lx+YjOX47vrjdkXz+Fq4GovtTCea44v7idNg
         9HkjT9jMyXKjNKN82GZdO4JOTAUJr+N6E8bT8nrxpy5XPzoWUbv3LUVEQJ+KNUd1oepF
         1XR3kHTyUtVMy0d0JhfOjOsC/N3fh1OmAOjNz+U+ycNcxYG6bbVh7QmGHs4Lty/SqlCx
         GFrQM53x14ziGwa0IBwRdKZlA5EEV/ARrPw0yK27wCf22DgVjG6PqYFMZmtB7COVVID5
         abnw==
X-Forwarded-Encrypted: i=1; AL+hErHuoT8V91a6TWG8HhBOj5oVHbGtfX1RHVw57CFZqlnjkbRbNW0ODYIPpLucQbAlPKxVSYruAZ4RyVIgSA==@lists.infradead.org
X-Gm-Message-State: AB4q+uF3s83dc8ukrkT706gh5OFaJCi3dlLiLP0WZe9SYBoffcw/KrE3
	YsZg34CFuQD31vaVr7xIJCYT39xeF30vV91pWfGYt2FIEkpObUBN+XLg
X-Gm-Gg: AZFdTZeSe9kqWTdlUecCnO0/xhl5ATjRTtmpaK63vA2Cp1YNenZODiRmQdyWgv1SM6M
	cgW1+ArmhKlUzR8KqTgWLbHpjw8WvGvyL7GeY15TyqZXBte9kBmfu7cf2UzFncAsYho2hAv/q/Z
	WZRDd4zrTA3J3219irCszSxTMJ2ZqgI12YBe+gRM+YibeinwxRh6yA4195ovAliOuseyXhdYEpj
	JYYoTSCU+/CQpiJI/XWTK2xIg4PSPj6E2tN4jUiOp7IZCH/PLETiRhX1mp4ZvLKRZ3IVGKOWc/A
	oBz4yhuKPrs8SA4EyFPs+xFfOvZfBgqjmD7R5BpnFJ7hxkP8wzooo9mAV/QxKlna5vll7OZTC+T
	D3o5nZHKj5jE8dZ/bq0jq/nWnOfrWbXvUxk+hempcBvapVav4+9zMyS5K84ZahLKl8wy9lyfFjc
	06tZjyFUfcJPlfEcqGX6eS5YBpjT9Eg2TZHGIbRbop6jRQ3JIGUDKlohZlCHls1PQZ8jNJ3FuLs
	1g6MtZlh/HwO+HTv8ZZeicrv4NMS6Lz6/+AZUyUMUNjre7It4Gbs3+gPsSJ3BRIu48LKfwfDKCC
	9EkIjePG51owG7rCOdumHZiQ5sQuzNYoA4cJE3/DR6QF1I1n9/lC0GR2rzpEGFx+QClY9+HyLzY
	eIGj1vC6laawM5qHc9O+TlO0I1iWmgg==
X-Received: by 2002:a17:902:e5cd:b0:2f7:13f7:52b5 with SMTP id d9443c01a7336-2f771d443e7mr70402005ad.5.1798105401966;
        Thu, 24 Dec 2026 01:43:21 -0800 (PST)
Received: from a-virtual-machine.localdomain ([218.194.32.161])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75509fb9bsm78859135ad.34.2026.12.24.01.43.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:43:21 -0800 (PST)
From: "Yuhang.chen" <yhchen312@gmail.com>
To: anup@brainfault.org
Cc: atish.patra@linux.dev,
	palmer@dabbelt.com,
	pjw@kernel.org,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	pbonzini@redhat.com,
	shuah@kernel.org,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	zhouquan@iscas.ac.cn,
	"Yuhang.chen" <yhchen312@gmail.com>
Subject: [PATCH v3 0/2] RISC-V: KVM: Add PMU event filter support
Date: Thu, 24 Dec 2026 17:43:09 +0800
Message-Id: <20261224094311.1032167-1-yhchen312@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_014323_041924_6C9E3700 
X-CRM114-Status: UNSURE (   6.01  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds VM-scoped SBI PMU event filtering to RISC-V KVM.  The
filter lets a userspace VMM restrict the SBI PMU events a guest may
configure.

The v3 UAPI stores event_idx and event_data together in each filter entry,
following Anup Patel's review that the v2 event-index-only representation
could not distinguish SBI RAW and RAWv2 events.  RAW and RAWv2 entries
require an event code of zero and compare their valid event_data bits.
Hardware, cache, firmware, and reserved event encodings are validated on
both the ioctl and Guest SBI request paths.

Firmware event handling follows the SBI PMU event table.  Codes 0-21 are
standard events, 22-255 are reserved, and 256-65534 are
implementation-specific.  Code 65535 is the platform event.  Non-platform
firmware event_data must be zero.  Legal implementation-specific and
platform encodings may be stored in the filter.  The current KVM
firmware-counter implementation returns SBI_ERR_NOT_SUPPORTED for Guest
requests it cannot execute, before filter matching.

Changes since v2:
- Store event_idx and event_data together in each filter entry.
- Validate complete SBI event encodings, including RAW/RAWv2 and firmware
  ranges, on both host and Guest paths.
- Add SRCU-protected VM filter replacement and preserve ALLOW/DENY
  semantics.
- Extend the selftest for Instructions, RAW/RAWv2 identity, firmware
  ranges, invalid inputs, and failed filter replacement state preservation.

Testing:
- W=1 CONFIG_KVM=y Image build passed.
- W=1 CONFIG_KVM=m Image/modules, modpost, Module.symvers, and kvm.ko
  passed.
- RISC-V KVM selftest built with the cross compiler and ran statically in
  QEMU 10.1.5 TCG with both built-in and module KVM.
- Instructions, RAW, RAWv2, and Standard Firmware Event ALLOW/DENY tests
  passed.  Firmware boundary and invalid Guest request tests passed.
- RV32 and RV64 UAPI layout static assertions passed.

Tool-use disclosure:

The original v2 implementation included assistance from
YuanSheng:deepseek-v4-pro.

For this v3 revision, Codex was used to assist with kernel implementation
changes and KVM selftest development.  ChatGPT was used for design
discussions, technical review, and test planning.

The submitter is responsible for reviewing the resulting changes, ensuring
their correctness, and taking full responsibility for the submitted patch
series.

Based on 4f069ab1ec243e6b60dc438772905855c60774e8.

Co-developed-by: Quan Zhou <zhouquan@iscas.ac.cn>
Signed-off-by: Quan Zhou <zhouquan@iscas.ac.cn>
Signed-off-by: Yuhang.chen <yhchen312@gmail.com>

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
