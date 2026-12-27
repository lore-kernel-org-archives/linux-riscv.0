Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 545B9606A31A
	for <linux-riscv@archiver.kernel.org>; Sun, 27 Dec 2026 20:31:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q5Ks9NsA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KIDdb6H1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=UaToDJvTm883yM0tgpN4tOwJd9L0DIimaPJ4YsF4lA0=; b=Q5Ks9NsAVncX4XKOnoZkH+lsM7
	CQ0NLZfsAWUGnTR3u0NB8F3GbghIqLgg67pIQf42JCEKUTf5A5Pm30mRtfrw2KQdSrypCgdDVQDMn
	0Qn7OKQGAVKh0nZ5i2U+sMVK7ktorsXDbskzflkXjnNNUIT0AbM2iPz0oJasvViatb6Tr2BEUHJnq
	jJgupL1+r+SQXxzdjnviO0Fd0gxziFvp+RljAVWg5mU10kRBqgsQy/+MQuWXd3nRMfJCGr2//0m4W
	qCYClAR9qOCcYfqZSItJ4zZtKpJkwGwRmflOAs2L+nPwdLdI4TAlgLAOTeZ1TDCNVJO4SmfLtcamt
	TSYThv6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhute-00000001HGW-1F1Q;
	Sun, 27 Dec 2026 20:31:14 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhutb-00000001HG8-3g4R
	for linux-riscv@lists.infradead.org;
	Sun, 27 Dec 2026 20:31:13 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4f1507310a7so1467798f8f.0
        for <linux-riscv@lists.infradead.org>; Sun, 27 Dec 2026 12:31:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798403469; x=1799008269; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JrBrOrm19QrTr1nOcYguH2dch8AC5DsjX2xKI4zHbYw=;
        b=KIDdb6H1SzuyaClszGnl7DcO3+IufWdUdBHT4osm45YvEdwtbIO8phuKKQN4Pdrz6C
         QPlqwwqr4VnQHcNHimQidC32nc/PuZfboBqipum19K8ZAvOmSxiLBN8SAp7EWF69UR1s
         J08DFQKGa3BQfFdlVFY11muSvVEnohqEVW6ZTMJnIyeUF2m/I0WBdPggN3VcFzg3Plma
         32lWRLMl6ycLszJpYxojuwHDts5yFwOFmSNVwy+eWLdhDBchxKvFCAGLwUdytuY+fDnj
         ufTAvrG3VrRETHJQF/NXzXWItHtxLqh5Qoj122c0BA3CEDtuuEPLoItoH2ay1AEvNn5A
         D7lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798403469; x=1799008269;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JrBrOrm19QrTr1nOcYguH2dch8AC5DsjX2xKI4zHbYw=;
        b=PmK5euM+rozu6hAtkAm9CJ1FXRZ8Q1GQYaIia+0Q0PJV9NpuHx+QSuBSibCnsb92Ko
         iiKxYHslmkHtKotNNu4dtxjqvmjb/Z1oLyYCZtrXkYyNy8zE7RrkUx+0G2P0rgdTJ0bF
         9WvHSdL9mplNOBh1S9QIOlRbXneG+Dw3XxzpkKK+PEqk4+Pvk3zLVRmfRthkZh5CIShQ
         coEi+Cv9h/5zEhSMKEa+Hhghsk4+5OML96//Rk6zVnJ+hyHcd74tjQFaLzMR85a6gO1c
         Jw6NbyHccZV9sLsdQ6XPIA1cvw9EF4HipSp8PfHV1CGvp0zipwkL1fH92VC34UYwfNyZ
         eYCg==
X-Forwarded-Encrypted: i=1; AL+hErHloTqegSGe+Ttqf5V++CYtDgUlMo+tk32BXVGeS5ULAhTjpVpHlNvRwVaq6gLJhqsCvG30faQGGbefpQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uHmtjhezG6bJIC9XThIbTeGbyG9ZQv74/CCoAoZsQWqxirhiuRp
	LAkG9/TkqT7STSwkDI5GXmsGAWnpc7ppC+JL2tzlpsf24QL3XW9Hx6hv/IuhNby9IngxFg==
X-Gm-Gg: AZFdTZfCkXL6FGjp++XMAze8lVyCco0S6Ej5Qa3CS7SqmxW3bwKj/6pAXFsZeh1ZsOI
	ggNy737DYVt0EG1o9oFIVJMGCumVrVL+r2ygPFumap7IFohlh7DeHxzWc9ZsBcamNSUazO4zmmz
	WNh9Jon34VzmM6jmyz+30CjchOO3fVp3h39yWDgiPCzZX6JiN044ZgHbS4JnQ+bsM/gjX78Gd6x
	pL30keH4QadkeHX1Bbawj7y6c1DHuCv2Gs3OdiePhUL1F6VOcv16w5y6cHWVCGX11ilI8KZwx5w
	DhW0nEfDoDIfJv27vWiRPqFz3+3Lc6uR6CG/pwOqlmCGAnSBGJQsC4QDl7wsXE5I2I2pP07MqLR
	dK0jZrtuL1mOxF9EcLj1M3EoLa6YbdifYSA9SAgMjWvMZLheqqBiBIgrEW/GSFyH8Gt+v+XKyS/
	U0c9FyTbTzO1GyD2sx7ovRnomTXKrUXnpMrSf2GiXFRdLBkHk1+oISpn3ant25Vb8HhA+RKqMWL
	Yt9kPfymHAtN/CBYeAhGX30Y9wiUuE6jNC8Tyf3uA6y+iTk3sVQqL6vJORHUHmmAtnaLBezU19m
	NiIDk3zyxh3pvrt7zlLvkhqkjo2NkrDxjqJLJUB9Ktw4Yag3Wxa5YxUvqldyLf4B/dayTJtkhwS
	elGFJ9w==
X-Received: by 2002:a05:6000:40e1:b0:4ef:dfb5:d65b with SMTP id ffacd0b85a97d-4effe8b93cemr28791463f8f.4.1798403469293;
        Sun, 27 Dec 2026 12:31:09 -0800 (PST)
Received: from uwuputer.fritz.box ([2001:a61:25a8:4e01:89df:a57d:564f:f507])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effb00e476sm35081358f8f.41.2026.12.27.12.31.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 12:31:08 -0800 (PST)
From: Artem Siryk <artemsiryk9@gmail.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu
Cc: alex@ghiti.fr,
	rppt@kernel.org,
	bjorn@kernel.org,
	linux-riscv@lists.infradead.org,
	bpf@vger.kernel.org,
	Artem Siryk <artemsiryk9@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] riscv: mm: Pre-allocate the bpf/modules PGD entries with CONFIG_EXECMEM
Date: Sun, 27 Dec 2026 21:30:39 +0100
Message-ID: <20261227203039.15575-1-artemsiryk9@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_123111_937107_640FAB01 
X-CRM114-Status: GOOD (  12.22  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The BPF JIT allocates its memory between BPF_JIT_REGION_START and
MODULES_END. pgtable_cache_init() pre-allocates the PGD entries of this
area only if CONFIG_MODULES is set. That was enough while CONFIG_BPF_JIT
depended on CONFIG_MODULES, but it no longer does.

With CONFIG_BPF_JIT=y, CONFIG_MODULES=n and Sv39, the entry can be
missing. It is then created in init_mm alone, and the process that loads
the first program faults on the new memory:

  Unable to handle kernel paging request at virtual address ffffffff78000000
  [ffffffff78000000] pgd=0000000000000000, p4d=0000000000000000, pud=0000000000000000
  epc : __memset+0x60/0xfe
  [<ffffffff803152d0>] __memset+0x60/0xfe
  [<ffffffff80067fd4>] bpf_prog_pack_alloc+0x256/0x2ba
  [<ffffffff80069456>] bpf_jit_binary_pack_alloc+0x68/0x108
  [<ffffffff8000e84a>] bpf_int_jit_compile+0x2fe/0x3d6
  Kernel panic - not syncing: Fatal exception

Check CONFIG_EXECMEM instead, which both modules and the BPF JIT select.

Found while fuzzing the BPF JIT in QEMU. The analysis, the change and this
message were drafted with an AI assistant (Claude); I reviewed them and
tested the change in QEMU. Maintainers can get a reproducer from me.

Fixes: 2c9e5d4a0082 ("bpf: remove CONFIG_BPF_JIT dependency on CONFIG_MODULES of")
Cc: stable@vger.kernel.org
Signed-off-by: Artem Siryk <artemsiryk9@gmail.com>
---
 arch/riscv/mm/init.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/riscv/mm/init.c b/arch/riscv/mm/init.c
index 3d4b5ebd89aa..3cb354143d9d 100644
--- a/arch/riscv/mm/init.c
+++ b/arch/riscv/mm/init.c
@@ -1452,7 +1452,7 @@ static void __init preallocate_pgd_pages_range(unsigned long start, unsigned lon
 void __init pgtable_cache_init(void)
 {
 	preallocate_pgd_pages_range(VMALLOC_START, VMALLOC_END, "vmalloc");
-	if (IS_ENABLED(CONFIG_MODULES))
+	if (IS_ENABLED(CONFIG_EXECMEM))
 		preallocate_pgd_pages_range(MODULES_VADDR, MODULES_END, "bpf/modules");
 	if (IS_ENABLED(CONFIG_MEMORY_HOTPLUG)) {
 		preallocate_pgd_pages_range(VMEMMAP_START, VMEMMAP_END, "vmemmap");
-- 
2.56.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
