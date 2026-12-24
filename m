Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37746606A31A
	for <linux-riscv@archiver.kernel.org>; Thu, 24 Dec 2026 12:25:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ynqxl9kl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DP+Wvtn7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mFyIjx6gBvuY6zTBD2QlDQ7zearfuiA4F5hA3VuIFQw=; b=Ynqxl9klPXBeqv2LWdkl674X4f
	Jr6V4aW173YkcC6TSo9uQgqRLm6qWMR5BlY0B4FoyXSq9Rg5Gls2/WnW444DeXTI+T4/40LHDI7OT
	yCVSnVvtSpCbDpq2CrSC36tEg3xCDxH1CesSQGjNd4dJIYHbnNXmL20Rez+E6KF6MHSbPoyA2Ujv9
	8h3QhUjScRP9L5AA9JxsdgBxO7WNtRjNRlskWOjdtB4jHIvZoKTD7BINGdScjM9JGEsWx6iM6xxY7
	UhaaJR4P3rCfty6PdHXYGiZrTCvSCubPGqJIKp2t3Y0W4K4qWEDVCuens4wfGCo+89NZsnZ0BmxdM
	remsehWg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xghtE-0000000F3Wu-04uN;
	Thu, 24 Dec 2026 12:25:48 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xghtB-0000000F3T1-1AOY
	for linux-riscv@lists.infradead.org;
	Thu, 24 Dec 2026 12:25:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 0D39643FDF;
	Thu, 24 Dec 2026 12:25:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 631731F000DD;
	Thu, 24 Dec 2026 12:25:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798115144;
	bh=unIBVR/xwmyemwiGgSBFEtEfO6e0qx6Z3DtNxfPtGGk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DP+Wvtn7H13rD5Cz75KJYixortrVn3zXPBDS8rH6AMLx5MWpOv/7/dhqVyWSelf4V
	 0WH/FR/qgtj8IlYlDe7KGmQv7Vi7yWy6VL/yCCLcr1Fv6VXVTuaLVlSWT0XPiH+3ve
	 AYgECfN9TcVykbowmMo4Ss0rKuxmerrDNXK72WfA6gmT9VWgYZ2F+wNXiopwC5PqyH
	 3O49kr7MOIBz05WuqGsUI58orVh7mbcschXS3nF25/wUZlNY/rqqNKGkrXhhX0ZbYC
	 SI8LcyzE05DITWAn4RprBprvjvWCse6xR7TN9/dHgkiyQBqe2sxkCxSbosPTQ5ZRsc
	 su5tbKfzsCLrw==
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
Subject: [PATCH RFC v4 10/10] tpm: vtpm_proxy: Register tpm0 synchronously in vtpm_module_init()
Date: Thu, 24 Dec 2026 14:25:00 +0200
Message-ID: <20261224122500.2024904-11-jarkko@kernel.org>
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

Queuing proxy_dev->work from vtpm_module_init() would allow ima_init()
to call tpm_default_chip() before tpm_chip_register() finishes.

Copy the statically linked 64-bit ELF executable from table->data to
/vtpm on ramfs. Start the TPM 2.0 emulator with the file descriptor
from vtpm_proxy_create_device() as fd 0. Call tpm_chip_register()
synchronously.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 Documentation/admin-guide/efi-stub.rst |  29 ++++-
 drivers/char/tpm/Kconfig               |  14 +++
 drivers/char/tpm/tpm_vtpm_proxy.c      | 154 ++++++++++++++++++++++++-
 3 files changed, 193 insertions(+), 4 deletions(-)

diff --git a/Documentation/admin-guide/efi-stub.rst b/Documentation/admin-guide/efi-stub.rst
index f8e7407698bd..5208bf3c088c 100644
--- a/Documentation/admin-guide/efi-stub.rst
+++ b/Documentation/admin-guide/efi-stub.rst
@@ -51,9 +51,7 @@ The "initrd=" option
 --------------------
 
 Like most boot loaders, the EFI stub allows the user to specify
-multiple initrd files using the "initrd=" option. This is the only EFI
-stub-specific command line parameter, everything else is passed to the
-kernel when it boots.
+multiple initrd files using the "initrd=" option.
 
 The path to the initrd file must be an absolute path from the
 beginning of the ESP, relative path names do not work. Also, the path
@@ -83,6 +81,31 @@ is passed to bzImage.efi.
    It is also possible to provide an initrd using a Linux-specific UEFI
    protocol at boot time. See :ref:`pe-coff-entry-point` for details.
 
+The "vtpm_proxy_elf=" option
+----------------------------
+
+On x86-64, a test kernel built with ``CONFIG_TCG_VTPM_PROXY_EFI=y`` can
+start a TPM 2.0 emulator before IMA looks up the default TPM. Boot the
+kernel through its EFI PE entry point with Secure Boot disabled and no
+other TPM. For example::
+
+    fs0:\> bzImage.efi vtpm_proxy_elf=\EFI\Linux\vtpm
+
+Supply one absolute ASCII path on the same volume as the kernel. The
+emulator must be a statically linked 64-bit ELF executable for x86-64
+no larger than 16 MiB. It runs with a private ramfs root and receives
+the read/write vTPM proxy server file descriptor as fd 0. It must handle
+SetLocality and TPM 2.0 commands without opening ``/dev/vtpmx``. No
+initramfs is required.
+
+Use a trusted emulator and boot volume. IMA cannot measure the emulator
+before it starts. Its PCRs do not reflect firmware measurements. Check
+that the emulator registered as ``tpm0`` before using the IMA results.
+
+The EFI stub stops the boot if it cannot load the file. If the kernel
+cannot execute the emulator or register the TPM within ten seconds,
+boot continues without the emulator.
+
 The "dtb=" option
 -----------------
 
diff --git a/drivers/char/tpm/Kconfig b/drivers/char/tpm/Kconfig
index 35aff3003a32..cdbd4ab8f1ae 100644
--- a/drivers/char/tpm/Kconfig
+++ b/drivers/char/tpm/Kconfig
@@ -237,6 +237,20 @@ config TCG_VTPM_PROXY
 	  /dev/vtpmX and a server-side file descriptor on which the vTPM
 	  can receive commands.
 
+config TCG_VTPM_PROXY_EFI
+	bool "Start a vTPM emulator from the EFI System Partition for testing"
+	depends on TCG_VTPM_PROXY=y && X86_64 && EFI_STUB && DEBUG_KERNEL
+	depends on BINFMT_ELF && !STATIC_USERMODEHELPER
+	help
+	  Use vtpm_proxy_elf= to specify the path to a TPM 2.0 emulator on
+	  the kernel's EFI volume. Supply a statically linked 64-bit ELF
+	  executable for x86-64. The emulator inherits the server file
+	  descriptor as fd 0 and starts before IMA initializes.
+
+	  Use only on test systems with a trusted boot volume and Secure
+	  Boot disabled. The emulator controls the TPM responses and is
+	  not measured by IMA. If unsure, say N.
+
 config TCG_FTPM_TEE
 	tristate "TEE based fTPM Interface"
 	depends on TEE && OPTEE
diff --git a/drivers/char/tpm/tpm_vtpm_proxy.c b/drivers/char/tpm/tpm_vtpm_proxy.c
index fddc79e917fb..b4515d11f217 100644
--- a/drivers/char/tpm/tpm_vtpm_proxy.c
+++ b/drivers/char/tpm/tpm_vtpm_proxy.c
@@ -21,6 +21,12 @@
 #include <linux/anon_inodes.h>
 #include <linux/poll.h>
 #include <linux/compat.h>
+#include <linux/efi.h>
+#include <linux/fs_struct.h>
+#include <linux/init_syscalls.h>
+#include <linux/major.h>
+#include <linux/mount.h>
+#include <linux/umh.h>
 
 #include "tpm.h"
 
@@ -612,6 +618,132 @@ static struct miscdevice vtpmx_miscdev = {
 	.fops = &vtpmx_fops,
 };
 
+#ifdef CONFIG_TCG_VTPM_PROXY_EFI
+struct vtpm_proxy_helper {
+	struct file *server;
+	struct pid *pid;
+	struct delayed_work timeout;
+};
+
+static int __init vtpm_proxy_prepare_root(const char *path)
+{
+	const struct linux_efi_vtpm *table = __va(efi_vtpm.base);
+	struct file_system_type *type;
+	struct path root;
+	struct file *file;
+	loff_t pos = 0;
+	ssize_t len;
+	int rc;
+
+	type = get_fs_type("ramfs");
+	if (!type)
+		return -ENODEV;
+	root.mnt = vfs_kern_mount(type, SB_KERNMOUNT, "ramfs", NULL);
+	put_filesystem(type);
+	if (IS_ERR(root.mnt))
+		return PTR_ERR(root.mnt);
+	root.dentry = root.mnt->mnt_root;
+	set_fs_root(current->fs, &root);
+	set_fs_pwd(current->fs, &root);
+	mntput(root.mnt);
+
+	rc = init_mkdir("/dev", 0755);
+	if (rc)
+		return rc;
+	rc = init_mknod("/dev/null", S_IFCHR | 0666,
+			new_encode_dev(MKDEV(MEM_MAJOR, 3)));
+	if (rc)
+		return rc;
+
+	file = filp_open(path, O_WRONLY | O_CREAT | O_EXCL, 0500);
+	if (IS_ERR(file))
+		return PTR_ERR(file);
+	len = kernel_write(file, table->data, efi_vtpm.size, &pos);
+	/* Drop write access before kernel_execve() opens the executable. */
+	__fput_sync(file);
+	if (len < 0)
+		return len;
+	return len == efi_vtpm.size ? 0 : -EIO;
+}
+
+static int __init vtpm_proxy_init_helper(struct subprocess_info *info,
+					 struct cred *cred)
+{
+	struct vtpm_proxy_new_dev dev = { .flags = VTPM_PROXY_FLAG_TPM2 };
+	struct vtpm_proxy_helper *helper = info->data;
+	struct file *file;
+	int rc;
+
+	rc = vtpm_proxy_prepare_root(info->path);
+	if (rc)
+		return rc;
+
+	file = vtpm_proxy_create_device(&dev);
+	if (IS_ERR(file))
+		return PTR_ERR(file);
+	if (dev.fd || dev.tpm_num) {
+		put_unused_fd(dev.fd);
+		fput(file);
+		return -EBUSY;
+	}
+
+	/* Pin the proxy until registration finishes even if the helper exits. */
+	helper->server = get_file(file);
+	fd_install(dev.fd, file);
+	cred->cap_bset = CAP_EMPTY_SET;
+	cred->cap_inheritable = CAP_EMPTY_SET;
+	helper->pid = get_task_pid(current, PIDTYPE_PID);
+	return 0;
+}
+
+static void __init vtpm_proxy_timeout(struct work_struct *work)
+{
+	struct vtpm_proxy_helper *helper = container_of(to_delayed_work(work),
+						       struct vtpm_proxy_helper, timeout);
+
+	vtpm_proxy_fops_undo_open(helper->server->private_data);
+}
+
+static int __init vtpm_proxy_register_efi_chip(struct vtpm_proxy_helper *helper)
+{
+	struct proxy_dev *proxy_dev = helper->server->private_data;
+	struct tpm_chip *chip = proxy_dev->chip;
+	bool timed_out;
+	int rc;
+
+	INIT_DELAYED_WORK_ONSTACK(&helper->timeout, vtpm_proxy_timeout);
+	schedule_delayed_work(&helper->timeout, 10 * HZ);
+	rc = tpm_chip_register(chip);
+	timed_out = !cancel_delayed_work_sync(&helper->timeout);
+	destroy_delayed_work_on_stack(&helper->timeout);
+	if (!rc && !timed_out && chip->nr_allocated_banks) {
+		set_bit(STATE_REGISTERED_FLAG, &proxy_dev->state);
+		dev_info(&chip->dev, "Registered EFI vTPM emulator\n");
+		return 0;
+	}
+
+	vtpm_proxy_fops_undo_open(proxy_dev);
+	if (!rc)
+		tpm_chip_unregister(chip);
+	kill_pid(helper->pid, SIGKILL, 1);
+	if (timed_out)
+		return -ETIMEDOUT;
+	return rc ?: -ENODEV;
+}
+
+static int __init vtpm_proxy_start_helper(struct vtpm_proxy_helper *helper)
+{
+	static char *argv[] __initdata = { "/vtpm", NULL };
+	struct subprocess_info *info;
+
+	info = call_usermodehelper_setup(argv[0], argv, NULL, GFP_KERNEL,
+					 vtpm_proxy_init_helper, NULL, helper);
+	if (!info)
+		return -ENOMEM;
+	return call_usermodehelper_exec(info, UMH_WAIT_EXEC);
+}
+#endif
+
 static int __init vtpm_module_init(void)
 {
 	int rc;
@@ -619,7 +751,8 @@ static int __init vtpm_module_init(void)
 	workqueue = create_workqueue("tpm-vtpm");
 	if (!workqueue) {
 		pr_err("couldn't create workqueue\n");
-		return -ENOMEM;
+		rc = -ENOMEM;
+		goto out;
 	}
 
 	rc = misc_register(&vtpmx_miscdev);
@@ -627,6 +760,25 @@ static int __init vtpm_module_init(void)
 		pr_err("couldn't create vtpmx device\n");
 		destroy_workqueue(workqueue);
 	}
+out:
+#ifdef CONFIG_TCG_VTPM_PROXY_EFI
+	if (efi_vtpm.size) {
+		struct linux_efi_vtpm *table = __va(efi_vtpm.base);
+		size_t len = PAGE_ALIGN(struct_size(table, data, efi_vtpm.size));
+		struct vtpm_proxy_helper helper = {};
+		int err = rc ?: vtpm_proxy_start_helper(&helper);
+
+		/* UMH_WAIT_EXEC has finished copying the executable to ramfs. */
+		free_reserved_area(table, (void *)table + len, -1, "vTPM");
+		if (!err)
+			err = vtpm_proxy_register_efi_chip(&helper);
+		if (err)
+			pr_err("Cannot start EFI vTPM emulator: %d\n", err);
+		if (helper.server)
+			fput(helper.server);
+		put_pid(helper.pid);
+	}
+#endif
 
 	return rc;
 }
-- 
2.47.3


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
