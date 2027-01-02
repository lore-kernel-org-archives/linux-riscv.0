Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE452606A683
	for <linux-riscv@archiver.kernel.org>; Sat,  2 Jan 2027 10:17:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cy8wyw3Q;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hj31cX2T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UZ1F6d7SaFzhD0p9HhkQCLAX6c/7wsJ1PmwgvXQKxG0=; b=cy8wyw3QKXfJ8gNYCJJN1RbRbF
	yB2PVHapRo4jx78aSxqvMYxGvK6uLvBTdfwSFNG1TU4ricene4tvqfC6zNTwQKLpJRlIDdC+utQ+z
	PP8NBhei3oP4Iu8z+Dn1bx1dX3PhTCf+4X/dIDamk97DJRyFK65QYul6yHh6HJPKzlI96+DS3Zmsa
	wg41OYej+vM5aBfI4zljATEWh8LAF0UAWDChmCkw1XhErWN6aXzwe96AEA0m634WWaz0Gr58SQYm/
	nxmOZaF/HAF6JS2IPhfBvuTkfJpvNXcquTlRtso71SvNbA/XTrtm5OmnpQMOTDmkEQIQru27L0OnA
	lkKlCC2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjwAl-00000002Mq6-48Wr;
	Sat, 02 Jan 2027 10:17:16 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjwAh-00000002MlP-2ECZ
	for linux-riscv@lists.infradead.org;
	Sat, 02 Jan 2027 10:17:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 4CB2543E8E;
	Sat,  2 Jan 2027 10:17:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id AAF681F000CA;
	Sat,  2 Jan 2027 10:17:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798885031;
	bh=DOGuqc1DDWt73xRa3VdbyDAf8tlUS4jOpr8MFmgc6Ek=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Hj31cX2T2FpfJjVVjf2lgVtQ2sG+AmVe0kA6q4swo5ywKEFnhc/UMFTNXRBjQca4O
	 5K6xU1/x/MHOjnpezZoSHC7XRRv8J6WYoCsFu5FDJEPKgT3rQTPYFv08tve9HQ7WcR
	 l1LJPMV3FUOdGGiBTY5HkfEj06GhStKvI/MRKnXVl4CnByHUbrxKa2kgcuMqJx4WsF
	 1iVQCIlP87zsfIwneptO7Xg/ae+Gtm1hS7nit1c3qzW3ntDPJ4R4lNOXEu+6+ZBhwT
	 bhO5xaGS47bPZKgeq4Hc/tYns4wzwc67A0q0/7Ibl9PawhmkSYc4z2kJfEVe+6qdPy
	 i1+YhBrzYu5Mw==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	linux-doc@vger.kernel.org,
	linux-efi@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	x86@kernel.org,
	Ard Biesheuvel <ardb@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Stefan Berger <stefanb@linux.ibm.com>
Subject: [PATCH RFC v5 09/10] x86/efi: Reserve the pages allocated by efi_vtpm_proxy_load()
Date: Sat,  2 Jan 2027 12:16:26 +0200
Message-ID: <20270102101627.2103016-10-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20270102101627.2103016-1-jarkko@kernel.org>
References: <20270102101627.2103016-1-jarkko@kernel.org>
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

Call memblock_reserve_kern() in reserve_vtpm_proxy() to reserve the pages
containing struct linux_efi_vtpm_proxy and its data.

Refuse the table when SME is active. The EFI stub writes it before memory
encryption is enabled, so the kernel would read garbage through its
encrypted mappings.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 arch/x86/platform/efi/efi.c | 75 +++++++++++++++++++++++++++++++++++++
 include/linux/efi.h         |  7 ++++
 2 files changed, 82 insertions(+)

diff --git a/arch/x86/platform/efi/efi.c b/arch/x86/platform/efi/efi.c
index fd4a5b35d249..8ba19573a0bf 100644
--- a/arch/x86/platform/efi/efi.c
+++ b/arch/x86/platform/efi/efi.c
@@ -32,6 +32,7 @@
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
 #include <linux/kernel.h>
+#include <linux/cc_platform.h>
 #include <linux/init.h>
 #include <linux/efi.h>
 #include <linux/efi-bgrt.h>
@@ -58,7 +59,68 @@ static unsigned long efi_runtime, efi_nr_tables;
 
 unsigned long efi_fw_vendor, efi_config_table;
 
+#ifdef CONFIG_TCG_VTPM_PROXY_EFI
+static unsigned long vtpm_proxy_phys __initdata = EFI_INVALID_TABLE_ADDR;
+static bool vtpm_proxy_requested __initdata;
+struct efi_vtpm_proxy_image efi_vtpm_proxy __initdata;
+
+static int __init parse_vtpm_proxy(char *arg)
+{
+	vtpm_proxy_requested = arg && *arg;
+	return 0;
+}
+early_param("vtpm_proxy_elf", parse_vtpm_proxy);
+
+static int __init reserve_vtpm_proxy(void)
+{
+	struct linux_efi_vtpm_proxy *table;
+	efi_memory_desc_t md;
+	size_t size, len;
+	int rc;
+
+	/*
+	 * The EFI stub runs before SME is enabled. The kernel would read the
+	 * table through encrypted mappings and see garbage.
+	 */
+	if (cc_platform_has(CC_ATTR_HOST_MEM_ENCRYPT))
+		return -EOPNOTSUPP;
+
+	if (boot_params.secure_boot != efi_secureboot_mode_disabled ||
+	    !PAGE_ALIGNED(vtpm_proxy_phys) ||
+	    efi_mem_desc_lookup(vtpm_proxy_phys, &md) ||
+	    md.type != EFI_LOADER_DATA)
+		return -EINVAL;
+
+	table = early_memremap(vtpm_proxy_phys, sizeof(*table));
+	if (!table)
+		return -ENOMEM;
+	size = table->size;
+	early_memunmap(table, sizeof(*table));
+	if (!size || size > EFI_VTPM_PROXY_MAX_SIZE)
+		return -EINVAL;
+
+	len = PAGE_ALIGN(struct_size_t(struct linux_efi_vtpm_proxy, data,
+				       size));
+	if (len > efi_mem_desc_end(&md) - vtpm_proxy_phys ||
+	    !e820__mapped_all(vtpm_proxy_phys, vtpm_proxy_phys + len,
+			      E820_TYPE_RAM) ||
+	    memblock_is_region_reserved(vtpm_proxy_phys, len))
+		return -EINVAL;
+
+	rc = memblock_reserve_kern(vtpm_proxy_phys, len);
+	if (rc)
+		return rc;
+
+	efi_vtpm_proxy.base = vtpm_proxy_phys;
+	efi_vtpm_proxy.size = size;
+	return 0;
+}
+#endif
+
 static const efi_config_table_type_t arch_tables[] __initconst = {
+#ifdef CONFIG_TCG_VTPM_PROXY_EFI
+	{LINUX_EFI_VTPM_PROXY_GUID,	&vtpm_proxy_phys,	"vTPMProxy"	},
+#endif
 #ifdef CONFIG_X86_UV
 	{UV_SYSTEM_TABLE_GUID,		&uv_systab_phys,	"UVsystab"	},
 #endif
@@ -448,6 +510,9 @@ static int __init efi_systab_init(unsigned long phys)
  *   data, which is released to the page allocator once the kernel is up and
  *   running, and so the table is stale by the time kexec boots the next kernel.
  *
+ * - The vTPM proxy table holds the executable itself. The driver frees the
+ *   pages after copying it to ramfs.
+ *
  * - The TPM event log table is installed by the EFI stub too. It is allocated
  *   from EFI loader data rather than ACPI reclaim memory, as the latter would
  *   create an E820 entry that may move around between boots, which breaks
@@ -469,6 +534,7 @@ bool __init x86_efi_config_table_is_usable(const efi_guid_t *guid,
 
 	return efi_guidcmp(*guid, LINUX_EFI_INITRD_MEDIA_GUID) &&
 	       efi_guidcmp(*guid, LINUX_EFI_TPM_EVENT_LOG_GUID) &&
+	       efi_guidcmp(*guid, LINUX_EFI_VTPM_PROXY_GUID) &&
 	       efi_guidcmp(*guid, EFI_MEMORY_ATTRIBUTES_TABLE_GUID);
 }
 
@@ -522,6 +588,15 @@ void __init efi_init(void)
 	if (efi_config_init(arch_tables))
 		return;
 
+#ifdef CONFIG_TCG_VTPM_PROXY_EFI
+	if (vtpm_proxy_requested) {
+		int rc = reserve_vtpm_proxy();
+
+		if (rc)
+			pr_err("Cannot reserve vTPM proxy emulator: %d\n", rc);
+	}
+#endif
+
 	/*
 	 * Note: We currently don't support runtime services on an EFI
 	 * that doesn't match the kernel 32/64-bit mode.
diff --git a/include/linux/efi.h b/include/linux/efi.h
index 01617830f0e3..81aa2416c922 100644
--- a/include/linux/efi.h
+++ b/include/linux/efi.h
@@ -1368,6 +1368,13 @@ struct linux_efi_vtpm_proxy {
 	u64 size;
 	u8 data[] __counted_by(size);
 };
+
+struct efi_vtpm_proxy_image {
+	phys_addr_t base;
+	size_t size;
+};
+
+extern struct efi_vtpm_proxy_image efi_vtpm_proxy;
 #endif
 
 /* Header of a populated EFI secret area */
-- 
2.47.3


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
