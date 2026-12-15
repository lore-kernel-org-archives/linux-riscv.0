Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66601606A32D
	for <linux-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 12:09:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oqkqu0OA;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QW9k0nWm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=rOnGoYL3JnyK3zUzbbTgaPtLxgwdBPOUWJPRaGC6wSQ=; b=oqkqu0OANy6k4KYg1EfVx3VUI0
	wPSQpn1fQe9L6jof0YOuGf8o+Vi410FCek/4mfsj/Dthj7ErqZfFyfYVGheyZQGhLHSN3dZI/m6wM
	ZXbxLqQSHlSjqdvdvdzc0nip6Q9RSKVRRCbqEX5k0B87W1RxLude2WjXvihOeQArBkOSMeTfdl+cJ
	r21BsIFbh+7tFHY3kMjtaQJk3moCSy/NYxnIuzKdq33QMf7VxrNCfU24kmpFQ3r+/uLIAYhAfxpq6
	C6YZLyNs5DLv4DtDUf8+VHQC0c9mqOsVo4BjFdPNCmCH0JqvvKnroU2wgidnBuHxeqsy+fMGoMNwA
	oZ6su2KA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRLf-0000000AQAl-48Nk;
	Tue, 15 Dec 2026 12:09:39 +0000
Received: from m16.mail.163.com ([220.197.31.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRLa-0000000AQ84-0tes
	for linux-riscv@lists.infradead.org;
	Tue, 15 Dec 2026 12:09:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=h7
	LIlb9iy68MAe2ejfs7ynAkqh01TUu63JBcjHmjj8Q=; b=QW9k0nWm5q92gLGXY0
	8flj8+j+NDQGcO4GM8LSqxmrqN9wir71ojD6Fn0vxuNnCjiTemSKn/3uuxXGc5Wx
	Vez32ztz+US9/jzHV5cIjhU/ScwHy6VHuBs/eKAWKfLSW64em6NBqv50NDF3QCsV
	j4R7qvDKF0iQ5i2WrP80NbOL8=
Received: from atx2 (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD331bALSFri0eJPA--.8413S2;
	Tue, 15 Dec 2026 20:08:44 +0800 (CST)
From: Xionggui Chen <evers_chen@163.com>
To: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Jason Wessel <jason.wessel@windriver.com>,
	Daniel Thompson <danielt@kernel.org>
Cc: Alexandre Ghiti <alex@ghiti.fr>,
	Douglas Anderson <dianders@chromium.org>,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	kgdb-bugreport@lists.sourceforge.net,
	evers_chen@163.com,
	Xionggui Chen <chenxionggui@lanxincomputing.com>
Subject: [RFC PATCH 0/2] riscv: kgdb: Coordinate I-cache synchronization on parked CPUs
Date: Tue, 15 Dec 2026 20:08:27 +0800
Message-ID: <20261215120829.744277-1-evers_chen@163.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wD331bALSFri0eJPA--.8413S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Kw1UJw1DKF13Xr4kAFyDtrb_yoW8WryDpr
	ZxKayjvF4DKF12k3ZrAa10qa4xXFZxZw4UXr48ta4Sv3s8KrnakF4fKFyjva47ur4fW3y2
	9w4Ygrn5Zw4j9rJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRvPfdUUUUU=
X-CM-SenderInfo: xhyh22pbfkv0i6rwjhhfrp/xtbC7Ayhq2shLczDZAAA3m
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_040935_318561_8BB52B77 
X-CRM114-Status: UNSURE (   7.08  )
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Xionggui Chen <chenxionggui@lanxincomputing.com>

Hi all,

Can KGDB use the debugger wait loop to synchronize instruction caches
when a synchronous IPI cannot reach a CPU parked with interrupts off?

On RISC-V, the CPU writing a software breakpoint may wait for an IPI
to complete while the target waits for the debugger to release it.
This is a possible circular wait. I have not established that it
caused the original hang.

Patch 1 gives KGDB its own flush interface and preserves the default
behavior. Patch 2 lets parked CPUs execute a local fence.i and
acknowledge a request. It synchronizes the next KDB CPU before a
handover and the parked CPUs before release. An incomplete roundup
restricts debugger operations that could modify instructions.

Two questions for reviewers:

  - Is the restricted GDB command set appropriate when some CPUs
    have not entered the debugger?
  - How should KGDB handle a CPU that stops acknowledging requests
    after parking? The wait is currently unbounded. Simply timing
    out and resuming could expose stale instructions.

The series was built on Linux 7.4-rc1 for riscv64. QEMU runs with
2 and 4 vCPUs passed kgdbts V1 and KDB CPU handover tests, including
breakpoint changes, rejection of go on CPU1 and resume on CPU0.

These runs do not establish which cache maintenance path an unpatched
kernel would take. The RFC assumes a stable online CPU set. Missing
acknowledgments, incomplete roundup, CPU hotplug and physical hardware
were not tested with this series.

Thanks for reviewing.

base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
