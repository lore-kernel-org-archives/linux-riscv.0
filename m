Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4246606A320
	for <linux-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 12:09:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dxiC4ULm;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=oo25y3R4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=IzGZudnJuKKznSXljtFIM4yop/OgU/aW2XMbH0bkGgU=; b=dxiC4ULmNxGLzHTAWhl/fq5jH4
	E1UULZXl4x6qzFjMYZG6LXoFkbtwJwrBKAxfeEp0/kN07IDiO/4WCGCZx+qcm5VXS5D2pQ1f8iTxU
	tFJ3E0H1zVvUD3QvMKJaJ66PcF8kTP2uIJ9yYgLh4kx67ZrkG7m4NLPsNhTqvf0s6IHk0FJdTJ4BO
	y8rjsKiYFIno1bcviqaKoA4dIHu8IjAnWoxdN2Hicz7zKyVBj9itPAI7G0nAIOH9HGBzmPMcdUusc
	LkO2Z0anI4/MqPy3MNISNFeknLRR7YmgyghOh8LDDX292i8Zhm0OTwWnZLzWb1TXvNX6qvx+vqg+C
	OVDxDlCw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnov-0000000DfbU-3wiV;
	Wed, 16 Dec 2026 12:09:21 +0000
Received: from m16.mail.163.com ([117.135.210.3])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnor-0000000DfZg-3GpF
	for linux-riscv@lists.infradead.org;
	Wed, 16 Dec 2026 12:09:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=bK
	iTAdss/J2Qk0uJVbH9Huo4c/Oml29ia7h+wV64O/8=; b=oo25y3R4ofoSCzZIM7
	kx1tP6ZKvmM/L3rETWBcqk+ckQ7SErsSWTsGXnNE5vFASPu/slrVJzlO9Fn4QCX8
	zKfU9G69J84BOmLjcwF4itUSR7nsqo3XaZig+Hxr2NKXDWSfyRQF4WXC8Qez9nUl
	ihe4OB90B89gF/6Qv77Iu2qMw=
Received: from atx2 (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgDnpDs7fyJrSwQ5MQ--.48211S2;
	Wed, 16 Dec 2026 20:08:37 +0800 (CST)
From: Xionggui Chen <evers_chen@163.com>
To: jason.wessel@windriver.com,
	danielt@kernel.org,
	gregkh@linuxfoundation.org,
	jirislaby@kernel.org
Cc: dianders@chromium.org,
	kgdb-bugreport@lists.sourceforge.net,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	chenxionggui@lanxincomputing.com,
	evers_chen@163.com
Subject: [BUG] kgdboc: Intermittent GDB connection failures with nokgdbroundup
Date: Wed, 16 Dec 2026 20:08:25 +0800
Message-ID: <20261216120825.1396323-1-evers_chen@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: PigvCgDnpDs7fyJrSwQ5MQ--.48211S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tF47Aw4xXw1UCFW5XFW5ZFb_yoW8tFy5pF
	Z3Kr4Iyr1DJr4rXFy2kw4qgFZ8JFy8JFW7tF1DWFWFvas8CFW8u3s5tFy0qay7GrWvqa1S
	qFs0qr1rAF15AFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pio5l5UUUUU=
X-CM-SenderInfo: xhyh22pbfkv0i6rwjhhfrp/xtbC7AVUXmsif0VVEQAA3U
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_040918_301252_8B57F12F 
X-CRM114-Status: UNSURE (   6.27  )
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
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi KGDB and serial maintainers,

I see intermittent GDB connection failures on unmodified Linux
7.4-rc1 (6628e7d4c6b2) when ttyS0 is shared by the console and
kgdboc. With nokgdbroundup, the outcome appears to depend on which
CPU handles the UART interrupt relative to the CPU entering KGDB.

Environment
-----------

QEMU 10.2.1, virt,aia=aplic-imsic, TCG, four RV64 CPUs, GDB 17.1.
CONFIG_SMP, CONFIG_KGDB, CONFIG_KGDB_KDB, CONFIG_KGDB_SERIAL_CONSOLE
and CONFIG_SERIAL_8250_CONSOLE are enabled. The host connects to the
guest's 8250 UART through a Unix socket.

Reproduction
------------

1. Boot with console=ttyS0 kgdboc=ttyS0,115200 nokgdbroundup.
2. Find the ttyS0 IRQ in /proc/interrupts. In the guest, with IRQ
   set to that number, run:

       echo 0 > /proc/irq/$IRQ/smp_affinity_list
       cat /proc/irq/$IRQ/effective_affinity_list
       taskset 2 sh -c 'echo g > /proc/sysrq-trigger'

3. Disconnect the serial client and attach GDB to the same UART:

       set architecture riscv:rv64
       set remotetimeout 3
       set debug remote on
       target remote /path/to/guest-serial.sock
       p/x $pc
       detach

4. Repeat with the IRQ on CPU1 and taskset mask 1 (CPU0).
   For controls, use the same CPU for both, or omit nokgdbroundup.

Results
-------

Four fresh boots per configuration, including the initial run.
A pass required a clean handshake, a successful PC read, detach
and a responsive guest shell.

    Roundup   IRQ CPU   SysRq CPU   Failures / boots
    disabled     0         1           3/4
    disabled     1         0           4/4
    disabled     0         0           0/4
    disabled     1         1           0/4
    enabled      0         1           0/4
    enabled      1         0           0/4

Some failing sessions showed unexpected characters during RSP
negotiation. Examples include a bad checksum and a timeout followed
by a register reply length mismatch (expected 264, got 288 bytes).

The comment above kgdb_do_roundup warns of interference from other
CPUs. The exact cause of the packet corruption is unconfirmed.
These tests deliberately disabled roundup or used normal roundup.
They did not simulate a CPU failing to respond to a roundup request.

Is this an expected limitation of nokgdbroundup? Would it help to
document the shared-console behavior and CPU affinity workaround,
or should kgdboc provide exclusive access to the receive path while
polling?

Thanks,
Xionggui Chen


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
