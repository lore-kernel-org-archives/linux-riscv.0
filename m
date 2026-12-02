Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C96EA606A31A
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 04:03:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YCEL0WMc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NCjkkwsO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=fZpzD7+SSZAT4zT6AXyA7V7OzRa79sT/Lq4JvG+VoLM=; b=YCEL0WMcMeYCYNqooDMdEjt9eO
	8VC9Hc3JABJzEvp/ZA3fvjBITg0/mK2qtNW2gd4C0RqYmQ0rfNv/FVAaZpMPWrgwrlJYtasqR4oDI
	n13HRXINDIWfJb9MU5hpaSwFYatw8ObwAttH/SApG06LRasjI4GlLQK8/Kfg1sQAAyfuHsAMcnvkf
	+VAA9xD3T7dWsv2JlE0extKlLUXEZZuinNQ8EpfhpO6BU8DDbO/5YKPErWgkEsT0NwFnf+nYRFoxA
	2K8nQOLPdKYk04uvFKbMdNkqchHY6BW0RXzxIYypysGxYvV+gVkWVnzxXjraZnVLgROvSlU9NPDYn
	PNhuQmkA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYbZP-0000000AAAl-1my8;
	Wed, 02 Dec 2026 04:03:51 +0000
Received: from mail-dl1-x1236.google.com ([2607:f8b0:4864:20::1236])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYbZM-0000000AA9G-2gMo
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 04:03:50 +0000
Received: by mail-dl1-x1236.google.com with SMTP id a92af1059eb24-1b546061d58so4582064c88.1
        for <linux-riscv@lists.infradead.org>; Tue, 01 Dec 2026 20:03:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796184227; x=1796789027; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+NZS89a1fhawTTZCO0zoA0QNNxAXGNW0sPDYKGr7USg=;
        b=NCjkkwsOlXPn5bAB+WqRYwwun1VDtsX2y6qcYwJ/Sqcdh4xIfCueDjkhS72nhy9t3d
         nhhX5TOnWb1R6WBBP9k5lZQnKXWrNhgzFEsdwgDGbdmoSwNiaq/IZ4nsKg2uccRsrG1w
         7+jKbhfVayG9iE1nOKLYadO4qFC+y4rhF+jfe/A4huSfl1D92W04xs+XW7sBIsG+xm6Z
         400+f+K5W4E0p29kYSmEdIGDWj1/yxyl3NbxwG557y6cAaT2DYl+V1Gk9IEgzWOYAZq4
         w0toPgXGJQMX/LaX+LSjdBiiVT1YqIph8csou17WYoDuvpP8at5eJ2D8kIGsW7Q9xcGw
         s99Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796184227; x=1796789027;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+NZS89a1fhawTTZCO0zoA0QNNxAXGNW0sPDYKGr7USg=;
        b=IdZhfml+L3FsDvBIRbLQZjpb73oxp2P4zxqqnVRZ2KA8NTsAfXyeKLme+mW9Y/+AdO
         8ErZL/hfYapmh/yEdpO3ohtyjkjP0YWLqbzOu7wdlHdghJErW5YQFbXyDoo7ESOx6A1y
         1tdU49GJtBCNBE/ySl7b0kcZSzjF1L9VGHcwlvMs60yJ9tdC7UIlUr312E7/BqYUAV9w
         pGg7OdR5jrMNAU+242eFMtHWYIbZBolEWfa1/pGNExWMCbBB9GcbAiKCcOU6Cp02Tj5i
         GtI1CEF711uIsc6DmaXweOAmW3VdPTvufR/bbrq0fswfFkcdOjdGZOPuMVRL60ND2FWm
         Dg9A==
X-Forwarded-Encrypted: i=1; AL+hErEG5OeoEwoUkyHBcXcRw8sxPK/qaWSS1HB6CMBXlJJPsX5FfUnaNECUt4kpFasPOEJ5xmgdzxY2IZQiVw==@lists.infradead.org
X-Gm-Message-State: APuU4Z8zShvLK05GwV+BQ7T6hkkSH/CNxrPX/Ecoeb+LPqQkL92lHZx2
	rvkwQ8GDNqdrdJ45c6pfCSUkf7doOFyLnW0FBZXmbc8Qr0UGgmx4mFjt
X-Gm-Gg: AZFdTZcKCjVxk8hGFkx0EnwhW9BOtmrluLKLRp3AQB+O8Eu/Mhuc+sfdDd7dXs4QxNX
	Rm1cEXNsno6aYRIFSuF5f1PyL297EhSoxLxZW8qulwaqJG5nFqbnyt2ISflNCwe1QDf0ZvZDksj
	uuEHDgY9PS4/OzX5WIvH7os5wdckW3WeAiElC2atzCbCjlQ3jywNIUQIMZ3hrg2BLAAGufrOdRv
	/7mPzDPNuRNyZ6YGRLSJlclGhA/g2trYX7aCUrt6TU+bxPAdnebMaOS7EjpSkJF705o9XKstITL
	BACTrsx+XdCWJlKAb3HHM71bAX+7Ks0RGP1pZn/PT3hb6xY2YEy4wFsAqiAxetsSlAb3emT7jO5
	uGmK5w/d6382d/JZmlZXfIbSg2l7U1n/6h85ceusoRma7Y88fcTk5VZWjRzEHoDgth77rMSDnG1
	dLcVhBnn2PF/dXzmGSbkQJ2YpEyIXE0QZVZnTOb83FcxqBo5UE98t6X0KM5cx0GU0L+6LYE41rs
	nweBa5gYa3XXmCovEGBHqWmOJB3M/hoDUorMQj5n7tKgS+iw1iY+DglxZBeXzoOuLWWbbCALGda
	XVzwfcTiBolP/OZ5D6NplmVCnHTss+Us1AMIeoUBQF91LjQRT8Zhjibb+nCozRAnUaKHeR0wtYc
	/6dWq0JBW8m31
X-Received: by 2002:a05:7022:f907:b0:1b3:a8a3:c6de with SMTP id a92af1059eb24-1b5567f6835mr36369709c88.5.1796184227077;
        Tue, 01 Dec 2026 20:03:47 -0800 (PST)
Received: from pop-os.tail4adac7.ts.net ([2601:647:4080:d44b:ad52:d54f:afd9:833a])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm140420321c88.14.2026.12.01.20.03.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 20:03:46 -0800 (PST)
From: Cong Wang <xiyou.wangcong@gmail.com>
To: linux-kernel@vger.kernel.org,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>
Cc: Andy Chiu <tchiu@tenstorrent.com>,
	daichengrong <daichengrong@iscas.ac.cn>,
	Troy Mitchell <troy@kernel.org>,
	linux-riscv@lists.infradead.org,
	Cong Wang <cwang@multikernel.io>
Subject: [RFC PATCH 0/2] riscv: Use the vector registers for large memcpy()
Date: Tue,  1 Dec 2026 20:03:42 -0800
Message-ID: <20261202040344.1259264-1-xiyou.wangcong@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_200348_682195_B8D76A9D 
X-CRM114-Status: GOOD (  15.91  )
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Cong Wang <cwang@multikernel.io>

Vectorized mem* routines were part of the kernel-mode vector series in
2023 and were dropped in v9 [1], because kernel_vector_begin() changes
state in the task struct and a memcpy() of that task struct (fork) then
copied the changed state. This series brings memcpy() back with a check
for that case: a copy that overlaps what a vector section writes to
stays scalar. memmove() and memset() are not touched.

Patch 1 gives the scalar memcpy() body its own symbol. Patch 2 adds the
entry sequence, the helper that decides, and the vector loop.

On a SpacemiT A100 core (1024-bit vectors) the vector copy is 1.3 times
faster at 8 KB and 3 times faster from 64 KB up. On a SpacemiT X100 core
(256-bit vectors) it gains much less: nothing below 16 KB, 1.3 times at
256 KB and above. Both tables are in patch 2.

Dependencies: the series applies on top of the first three patches of
"riscv: optimize mode switch latency for Vector" v7 [2]. The second
threshold in patch 2, for user vector state that is live in the
registers, relies on a system call leaving that state discarded, which
is what patch 3 of that series provides.

Testing: on a SpacemiT K3 board, with a backport of this series and of
its dependencies to 7.0, on both core types. The A100 cores are not
brought up by mainline and ran a kernel of their own, started with
out-of-tree patches. The kernel's riscv vector and sigreturn self tests
show no change. A test module, not part of this series, checks the data
of copies of 0 to 600 bytes and of larger sizes at all alignments,
that a copy at the threshold takes the vector path, and that a copy
stays scalar in each case where it has to.

[1] https://lore.kernel.org/linux-riscv/20231229143627.22898-1-andy.chiu@sifive.com/
[2] https://lore.kernel.org/linux-riscv/20261111184359.1239821-1-tchiu@tenstorrent.com/

---
Cong Wang (2):
  riscv: lib: Give the scalar memcpy() body a symbol of its own
  riscv: lib: Use the vector registers for large memcpy()

 arch/riscv/Kconfig                      |  10 +++
 arch/riscv/include/asm/asm-prototypes.h |   4 +
 arch/riscv/lib/Makefile                 |   1 +
 arch/riscv/lib/memcpy.S                 |  19 ++++-
 arch/riscv/lib/memcpy_vector.S          |  17 ++++
 arch/riscv/lib/riscv_v_helpers.c        | 102 ++++++++++++++++++++++--
 arch/riscv/purgatory/Makefile           |   2 +
 7 files changed, 147 insertions(+), 8 deletions(-)
 create mode 100644 arch/riscv/lib/memcpy_vector.S

-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
