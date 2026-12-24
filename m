Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0E53606A31A
	for <linux-riscv@archiver.kernel.org>; Thu, 24 Dec 2026 12:25:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MNg3Kqzj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jFbH9uBJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zQw2fVOc7XNrpeUJ9N09y9dz1LZUU5lzp0AwgGguphc=; b=MNg3KqzjjoNwekv3asW+J8gj4/
	/DBjtxeyHkKVp3KZrf9VuZChJ6zNd5+FAAcSHXhikhxIBdB7fduJ4U1oavjOHVZuKA9nMSYbuYEng
	ST1pYbbliMBNvW6ZziOptOI/LZ8O8xb/4KYEQvveytFZAFIetsCkOQ2fsQILCNklR/rR7Pq1flVGD
	zB7koNMuuROQnDqR/hvfn2euYDIQU1Xz4gNmUxj2jjH0IkonSAt6tJazLOFJi/6J4gZUiWW6+Rvb/
	I+BssOHsr+j3YqK0AmsF2v7Be1VqAZRkpZ+VWmL+o+SleXI2EkOc57Vhj5vIJclJqIf69cujz08fO
	HiHZhTxQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xght9-0000000F3Qq-3HcG;
	Thu, 24 Dec 2026 12:25:43 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xght7-0000000F3Nl-3yNA
	for linux-riscv@lists.infradead.org;
	Thu, 24 Dec 2026 12:25:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 66DE761130;
	Thu, 24 Dec 2026 12:25:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 8D7F71F008B5;
	Thu, 24 Dec 2026 12:25:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798115141;
	bh=+e8Q1l9bG/aA0/4WkbvjDJXOPmwF3B8YTSduPajbay0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jFbH9uBJQXgh/b4Y1YpN1VqxDw/Z8GOob8pnR6ioirVTZHCZpBNp/qvFNjtYgiw7t
	 lGfaJT6m7/slBG/m0RhyEMY9zg+snea0OMBJmvAb0nXXJKET+AUpYxR6C0omErLe1l
	 qGwAucMpkX8V9NtQEn7qrHekGAo+oUoC1WsQqn2V2KNGXQal1wJRmbJkW2XKBPx4b4
	 s05Xa/gI+7iqrKmBuTr6g7bfZN2bCvf27SteTELD2Rj/bjzl5DIApm5OG47CJSGMDg
	 gaFh8hkaizSRvqiKNNByUkyWYZRUsjJH3pvZ3a3r0l+opsbLYsTDfSWBJK1+OyhW/v
	 NyApxbIbkDYvg==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Eric Biggers <ebiggers@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Stefan Berger <stefanb@linux.ibm.com>,
	linux-doc@vger.kernel.org,
	linux-efi@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	x86@kernel.org
Subject: [PATCH RFC v4 09/10] x86/efi: Reserve the pages allocated by efi_vtpm_proxy_load()
Date: Thu, 24 Dec 2026 14:24:59 +0200
Message-ID: <20261224122500.2024904-10-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261224122500.2024904-1-jarkko@kernel.org>
References: <20261224122500.2024904-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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

The kernel can reuse EFI_LOADER_DATA pages before vtpm_module_init()
runs. These pages hold the TPM 2.0 emulator, a statically linked 64-bit
ELF executable.

Call memblock_reserve_kern() in reserve_vtpm() to reserve the pages
containing struct linux_efi_vtpm and its data.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 arch/x86/platform/efi/efi.c | 64 +++++++++++++++++++++++++++++++++++++
 include/linux/efi.h         |  7 ++++
 2 files changed, 71 insertions(+)

diff --git a/arch/x86/platform/efi/efi.c b/arch/x86/platform/efi/efi.c
index fd4a5b35d249..f7d08b5d826c 100644
--- a/arch/x86/platform/efi/efi.c
+++ b/arch/x86/platform/efi/efi.c
@@ -58,7 +58,58 @@ static unsigned long efi_runtime, efi_nr_tables;
 
 unsigned long efi_fw_vendor, efi_config_table;
 
+#ifdef CONFIG_TCG_VTPM_PROXY_EFI
+static unsigned long vtpm_phys __initdata = EFI_INVALID_TABLE_ADDR;
+static bool vtpm_requested __initdata;
+struct efi_vtpm_image efi_vtpm __initdata;
+
+static int __init parse_vtpm(char *arg)
+{
+	vtpm_requested = arg && *arg;
+	return 0;
+}
+early_param("vtpm_proxy_elf", parse_vtpm);
+
+static int __init reserve_vtpm(void)
+{
+	struct linux_efi_vtpm *table;
+	efi_memory_desc_t md;
+	size_t size, len;
+	int rc;
+
+	if (boot_params.secure_boot != efi_secureboot_mode_disabled ||
+	    !PAGE_ALIGNED(vtpm_phys) || efi_mem_desc_lookup(vtpm_phys, &md) ||
+	    md.type != EFI_LOADER_DATA)
+		return -EINVAL;
+
+	table = early_memremap(vtpm_phys, sizeof(*table));
+	if (!table)
+		return -ENOMEM;
+	size = table->size;
+	early_memunmap(table, sizeof(*table));
+	if (!size || size > EFI_VTPM_MAX_SIZE)
+		return -EINVAL;
+
+	len = PAGE_ALIGN(struct_size_t(struct linux_efi_vtpm, data, size));
+	if (len > efi_mem_desc_end(&md) - vtpm_phys ||
+	    !e820__mapped_all(vtpm_phys, vtpm_phys + len, E820_TYPE_RAM) ||
+	    memblock_is_region_reserved(vtpm_phys, len))
+		return -EINVAL;
+
+	rc = memblock_reserve_kern(vtpm_phys, len);
+	if (rc)
+		return rc;
+
+	efi_vtpm.base = vtpm_phys;
+	efi_vtpm.size = size;
+	return 0;
+}
+#endif
+
 static const efi_config_table_type_t arch_tables[] __initconst = {
+#ifdef CONFIG_TCG_VTPM_PROXY_EFI
+	{LINUX_EFI_VTPM_GUID,		&vtpm_phys,		"vTPM"		},
+#endif
 #ifdef CONFIG_X86_UV
 	{UV_SYSTEM_TABLE_GUID,		&uv_systab_phys,	"UVsystab"	},
 #endif
@@ -448,6 +499,9 @@ static int __init efi_systab_init(unsigned long phys)
  *   data, which is released to the page allocator once the kernel is up and
  *   running, and so the table is stale by the time kexec boots the next kernel.
  *
+ * - The vTPM table holds the executable itself. The proxy driver frees
+ *   the pages after copying it to ramfs.
+ *
  * - The TPM event log table is installed by the EFI stub too. It is allocated
  *   from EFI loader data rather than ACPI reclaim memory, as the latter would
  *   create an E820 entry that may move around between boots, which breaks
@@ -469,6 +523,7 @@ bool __init x86_efi_config_table_is_usable(const efi_guid_t *guid,
 
 	return efi_guidcmp(*guid, LINUX_EFI_INITRD_MEDIA_GUID) &&
 	       efi_guidcmp(*guid, LINUX_EFI_TPM_EVENT_LOG_GUID) &&
+	       efi_guidcmp(*guid, LINUX_EFI_VTPM_GUID) &&
 	       efi_guidcmp(*guid, EFI_MEMORY_ATTRIBUTES_TABLE_GUID);
 }
 
@@ -522,6 +577,15 @@ void __init efi_init(void)
 	if (efi_config_init(arch_tables))
 		return;
 
+#ifdef CONFIG_TCG_VTPM_PROXY_EFI
+	if (vtpm_requested) {
+		int rc = reserve_vtpm();
+
+		if (rc)
+			pr_err("Cannot reserve vTPM emulator: %d\n", rc);
+	}
+#endif
+
 	/*
 	 * Note: We currently don't support runtime services on an EFI
 	 * that doesn't match the kernel 32/64-bit mode.
diff --git a/include/linux/efi.h b/include/linux/efi.h
index bae1e76ad287..5eeeebd3a44e 100644
--- a/include/linux/efi.h
+++ b/include/linux/efi.h
@@ -1368,6 +1368,13 @@ struct linux_efi_vtpm {
 	u64 size;
 	u8 data[] __counted_by(size);
 };
+
+struct efi_vtpm_image {
+	phys_addr_t base;
+	size_t size;
+};
+
+extern struct efi_vtpm_image efi_vtpm;
 #endif
 
 /* Header of a populated EFI secret area */
-- 
2.47.3


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
