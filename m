Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF318606A31F
	for <linux-riscv@archiver.kernel.org>; Tue, 29 Dec 2026 15:33:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bPmmOgoC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U+koZIJO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=xaI0gvg9b1o5Rw/dOGbxKWXC3FZ1O7M9UqsdumJUdrE=; b=bPmmOgoCba0fWiycIyXtRr0hP0
	eXU5UYExS958LMLHh5VpuplDId5VyZMnfN/36newEUc2UvCpflIccDgpHg1yfRXWnm6UtVJvrI+Ss
	NdBD3BN/kVV638x+d+dzHO+aJl50vd7K10f3kQik3Eww501wQpUs+ZP+RMko4Btr/v2cft9UERWNT
	oXTNdJh9041K/Sg3TzdPSuZKVcxS3G9dq5e4Xgimye+0/YJo8Ag9cNlKVg7uPODQ+5lsQxky2wf/V
	DNjZzZoh4WJSHerQH0nTcvGGXkuox1weqcz8+o3r3PfPapByj3ejllJemH7ukReqbLMHpdU7LA4hP
	S/yyoVLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiYlS-000000046wU-1ycP;
	Tue, 29 Dec 2026 15:05:26 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiYlL-000000046um-35W6
	for linux-riscv@lists.infradead.org;
	Tue, 29 Dec 2026 15:05:25 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bf3a271d7aso14007885e9.3
        for <linux-riscv@lists.infradead.org>; Tue, 29 Dec 2026 07:05:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556718; x=1799161518; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iZfNsLNtW9YfA7N4CHOsTs82McrnYKYDGmmnMBgJG9o=;
        b=U+koZIJOMb3j+kMFw3HFJBmRlArbrC/mFNq0bPblTkZN4iUYIZHHOnrQ6DDndtY7QS
         tFSQT0qB7xOxeBV3fcx48KQZoTG3N5uKdLAi/2Kj3iFqj+w+bx2yvXRJGFgNrQtoxnTe
         XpJls56m/Y2U4roN1oORAFRYnbHMporBPoGD1HlmVZYXiAFumtzoxKb37ZUPN3NhZva9
         a84amVhxDp4d9BHuFr2U5PZp6eEidftpHUMJT/G2/ZDgAf+RCnY0dyvuYO2HZmZmnNWd
         TvyJXC8kdvxFtqxpbbmNyfCMHyMl+UL7+Zcw0HneJSPGtQXvGnt5yv6KDq5acRdKuaSO
         qYLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556718; x=1799161518;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iZfNsLNtW9YfA7N4CHOsTs82McrnYKYDGmmnMBgJG9o=;
        b=Xky+uVoHVfImZQe+00UuBZByikHd34OmyLIWlrpA5xAc94mcCur51D3d45YJGSuMXl
         o0oYFcAqdMKjH1/IX7bKiAMyNbcwR/jVrg3oaKBm5UTCGVVEh4P9gXWXNpC1ZYKWy5aP
         OOBzy+kEu4gyoyd7EHj587osphroh3fX2wupeC3S7gv4ZxYkxyF8slY+fcQoVyNk+JtP
         ZRBDoiTwzUf8JT0+N73G3LmkptNT5nyGtszVHETCAr4VvjJsT5e2mAv8u+O7LxIjeVjf
         MPH2zNM1TaCbeaTCnNTaNk3/ealJZr4xS3ooIfaCu5n9vOmhCF0XoplAEYXRnIJcuq3J
         TfQw==
X-Forwarded-Encrypted: i=1; AL+hErFGieVd9x1Pxy7cVuf/2cLRjPAhL3dJHO0ULP+cbkSZtt4/xNjY5QD66hQv6Q7dUGuiSDzHACP5xWqN1w==@lists.infradead.org
X-Gm-Message-State: AB4q+uFp+3ZaHH6yG5cDp41r91nTpUpCHUOxpzZnFiFhs6gq8LTRBrc5
	vDRLSuF9Mqs/OlWZusKSCtdi/tqduDbhnajG8nQUlxk/rxubARrs8cFw
X-Gm-Gg: AZFdTZeFk+kAd4eYqAOrzrbTu+WS+iZs1J2q9UgoZrGUjHVQkLAgeMqOf4W0gBie+LX
	iPY40Pdh60OOcTIeDYwlmzn4jn8XhwOg3yhz0mEbUx8l2lsFOA0RsqPNNQQdKcFxjYLDuYEqGl2
	RZA2pO9An35QmrzqWo/wutYCer8tIljut9lW/hoI7DPZRG7CcW96KT3CVDszoj7Cx9luOT+F1hD
	xESMWrRna1IPidTN86K3IeAMdP31sIT9XSDIJc9/RVhDtOkHFI70a2Cj2y43Y33R1YfR4Ozx49v
	VY24xPI5uhDpUOwxdWitttOE3zxOY5l6IHPOm0ZF4CvlBvZNgHvNMC2jbTDycpIkyN6+uUS5LHg
	aoXezR8CQbeYvBOjyEmRLPZzzEB2i4bSVZcZZQbZrnuRfgDzZKAoyggErGE5CT0XIOLGBFBOYXk
	C5ahm9qovmM9DXLPA+2eG7Qwh1flR17fljdCbU2fi3MR98xmqisSaP9U03nPxPIjEKfpWFukr2J
	oc6knkJA/FrEt5s78zREjJYty+oXKUFwTBQmP72xoB2P2yray2h32zj40N0iQiEKiD6C+Z9ssUe
	95VkdZ6SvG1319ceEkl+rohLEEcnjDSEmlLGcLe4Q/8zV1+NhtnNX/BFyoiBLBTZwBTlWs8+Pvg
	4dKhPYUJK36hInJyjWBvArZAkLFMZuHgYCZJ8ofLOkUqn7W97wQ4MZMnrZ8AqJ3GGSEEXIsHJTg
	==
X-Received: by 2002:a05:600c:474a:b0:4bd:c09f:8d95 with SMTP id 5b1f17b1804b1-4bdcf891592mr403181775e9.8.1798556717541;
        Tue, 29 Dec 2026 07:05:17 -0800 (PST)
Received: from Developer ([216.234.217.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm845813615e9.13.2026.12.29.07.05.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:05:17 -0800 (PST)
From: Seke Kazuru <kazuruuni@gmail.com>
To: Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <tatashin@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	liveupdate@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	regressions@lists.linux.dev,
	Chen Pei <cp0613@linux.alibaba.com>
Subject: [PATCH v2 0/2] kho: compatible string and warning for the bootmem rename
Date: Tue, 29 Dec 2026 17:05:03 +0200
Message-ID: <20261229150506.1644-1-kazuruuni@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_070519_812750_CE9EF8E1 
X-CRM114-Status: GOOD (  11.66  )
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

v1 restored the old property name. Mike pointed out that the rename
should have changed the compatible string, so v2 does that and keeps
the new name.

Patch 1 changes KHO_FDT_COMPATIBLE to "kho-v5".
Patch 2 prints a warning when linux,kho-fdt is present without
linux,kho-bootmem. On arm64 that case returns before the compatible
string is checked.

v7.4 was released with "kho-v4". With patch 1, a live update between
v7.4 and a patched kernel is refused in both directions, although the
two use the same property name. The same is true on x86 between v7.3
and a patched kernel, which works today.

Tested on v7.4 with the liveupdate selftest luo_kexec_simple, on QEMU
arm64 (virt, TCG) and x86_64 (KVM), three runs each:

  arm64   v7.4 + v2 -> v7.4 + v2   state retrieved
  arm64   v7.3.8    -> v7.4 + v2   not retrieved, new warning
  arm64   v7.4 + v2 -> v7.3.8      not retrieved, no message
  arm64   v7.4      -> v7.4 + v2   refused, "incompatible with 'kho-v5'"
  arm64   v7.4 + v2 -> v7.4        refused, "incompatible with 'kho-v4'"
  x86_64  v7.4 + v2 -> v7.4 + v2   state retrieved
  x86_64  v7.3.9    -> v7.4 + v2   refused, "incompatible with 'kho-v5'"
  x86_64  v7.4 + v2 -> v7.3.9      refused, "incompatible with 'kho-v4'"
  x86_64  v7.4      -> v7.4 + v2   refused, "incompatible with 'kho-v5'"
  x86_64  v7.4 + v2 -> v7.4        refused, "incompatible with 'kho-v4'"

Both patches also apply to mainline ec4bfec84a86 and build there without
warnings. Patched mainline to itself, and v7.4 to patched mainline, give
the same results on both architectures, as does v7.3.8 to patched
mainline on arm64. Not tested on real hardware or riscv.

v7.3 itself is unchanged, so an update from a patched kernel back to
v7.3 on arm64 still loses the state without a message.

v1: https://lore.kernel.org/all/20261216102159.1434-1-kazuruuni@gmail.com/

Seke Kazuru (2):
  kho: bump the compatible string for the bootmem rename
  of/fdt: warn when KHO data comes without its boot memory range

 include/linux/kho/abi/kexec_handover.h | 6 +++---
 drivers/of/fdt.c                       | 4 +++-
 2 files changed, 6 insertions(+), 4 deletions(-)

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
