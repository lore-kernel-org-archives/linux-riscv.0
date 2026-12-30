Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9682A606A31F
	for <linux-riscv@archiver.kernel.org>; Wed, 30 Dec 2026 08:42:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JEbNlruF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=UDuz8mLC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=XqeSA2nzX2whutt7wBJR35Htf2B2c1V5XHNnmX7KMS4=; b=JEbNlruFZwXIuxddUHxBu52vf2
	HadST/p25lovielQioYDpEQtTu/kPerbphwyW8E6uFHrySChvD300JHzNNyU1IsYj5OWphxqdepEF
	Do5Lef49rfA/MVXak5H2y6RU88CHwYHBPadFwWaCLofIOgLhxT7LOQ5W8srO4sjgKNes1+2cVqo9L
	G3aJX55BQ3M/mHA5KiJLHbpNwtfcAInNWRvupSqk1eFiHWD9/5lEkI31NAvPaUGFHIuf+tDQJl8gx
	JSmUDTIbHD8c6zFLxe4yvB4KQKA/h6nK9l+9PAoSrb0/PbHZTmZgvUrvQY7ddphHoXmNBfbvFVFcC
	m9KVqAuQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipG6-00000005FEK-0oUP;
	Wed, 30 Dec 2026 08:42:10 +0000
Received: from mail-dl1-x122c.google.com ([2607:f8b0:4864:20::122c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipG3-00000005FCl-2xbo
	for linux-riscv@lists.infradead.org;
	Wed, 30 Dec 2026 08:42:09 +0000
Received: by mail-dl1-x122c.google.com with SMTP id a92af1059eb24-1c00498b978so3973969c88.0
        for <linux-riscv@lists.infradead.org>; Wed, 30 Dec 2026 00:42:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798620124; x=1799224924; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZGpDSUsmYjVW9u6aurWdA8j1CYFr0cWJ92RCeNM8/lQ=;
        b=UDuz8mLCqKJPxl52TJObcL6t4MxuxwCra9RiRiGhwLrNfOzgOaGXhANTycjPPvhhRz
         bhmJV36y87jmGwjzChknBFh+DWrFyxGSZrXT8aDJmGykY7QCQ9mytd5Jkf1W3cvFeIn5
         CFry9PAkkxeqozjFb3h7vMJHHcpLAbcpee8+1EhJNT6sltJrNmf06XX45y4iqwDDMkzx
         /RtPLEfOuMoY4aIihXu2AbFUaXFLq/S2YdJXy+0nRb93npP4zqSo41vVjwMnhm//dbaa
         89LavyCY2FqdH1CkvCYCjFgpXqYBEYCeFlEDECsr7XqGIm3NEO6xxQjwPqqu3gOE3XfM
         VmqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798620124; x=1799224924;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZGpDSUsmYjVW9u6aurWdA8j1CYFr0cWJ92RCeNM8/lQ=;
        b=ptO/dpaT09fmFQrTIgJQHxJusKv+LqUl4OTsNj9eAJdXiEo3yhsaokPrVP1ERCO5AF
         PbzyAFwqGCfd4Lx1MUte8PAtsHaGP3KBpWjQZCWY+kHA6PbIVE2RNHuvxlYz5R8Tn+PU
         scp1J/ZSkXiNEoqHACnr//hbQE9zzld64vqMDrX0WuIpi2mwSf+ssn1Oxdn3aqPtoQNS
         qaKQMqieybnoznoZGn8vr4ySmHGBhU9Ld+d4V0vHgJJ/E35RHcRSRdGO2of/LzGDKiss
         TEhQECRxFvF1ev6fd9oNARhL3Sd8ymFxTaesI06QCbAj1uN19QgjvFRrQ9vGlQq9OlcN
         DayA==
X-Forwarded-Encrypted: i=1; AL+hErHvqlTHWIyGKM7YaNkx7isBZVz5znjcwaPM+07k94Zes8JEDRJbmQpLmwr7HVgRlbdjVapDUsvIIlcF6A==@lists.infradead.org
X-Gm-Message-State: AB4q+uHpfP+eKdwCcYEoDnRkZCnbry4d4flH5TpAXxES6lu5Xw0Fc62i
	GIxLu9Xe3M5aKWMkM0k62iHd5bTlj8eXI2CW0XBZMW45ZYf2pXbIU2kLCppmyvrBz/E=
X-Gm-Gg: AZFdTZfffs86qjxvJz80KOpKVLIoK048NvzXRbmRlitsKV2YctUh5yvv0sgs+o2YMRY
	VShtQpPsAHytEzc+b0/EagAKqk8krrWuBxpMzPdEWwd3GgvUgHUNFaiutCZrZ6EZWy9XG4GhTKk
	OM24JiXLUtgOHfvF2rVzmTUOmpNYz0j3QQuhde+/nAICGglhQLJdILKbYjxSdQtR2U5yxOMsAgu
	OyUl6QKmRrTiNdHxveNnbazANuCeaGhKmGxOjBpWTKcGWpEOhB2F+cJv+KEsvajV6DHnolhDuzt
	atpcF1r1/tawSqKMAknUh44qAoeowC482Pw3VOqeR4A2Et0plPQhBD3vyiWQDAeY4mN8YIkSWJY
	hROUciEuBs32SYKN3OfqXeyoELwBg9kFGUlnZDBi7SRYAt2HcuicFGW5ScS1YDr/BBVUQhjuJny
	G8rg8BmhGlAHzwBXftXS4OMOXBR471jIgyenrf7T+Z9+29ot0jfpUwiT9+xWPVa2+5XuRX8/taz
	JijTtIxZ1cAfdfHgJ11ntEEEqjyqic+IgRVdUqpWMqnJqJjTXoClAfeBN0SDl0U5Spt+yuNzevv
	296d2LR3QS5YI/ZXjd4dfMoXCkaHv6q2JsgbGx7g4a+UqI5nvROtbgaXl6KPjwnyjct64bmSSCW
	77/kiX0a596swgKZF89+aaMVIkHX7
X-Received: by 2002:a05:701a:cb8b:20b0:190:716:4822 with SMTP id a92af1059eb24-1c9ba53f205mr27315188c88.8.1798620124188;
        Wed, 30 Dec 2026 00:42:04 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm97647824c88.1.2026.12.30.00.41.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 00:42:03 -0800 (PST)
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
To: Atish Patra <atish.patra@linux.dev>,
	Anup Patel <anup@brainfault.org>
Cc: cuiyunhui@bytedance.com,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-riscv@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/6] drivers/perf: riscv: Fix PMU counter restarts after overflow and CPU PM
Date: Wed, 30 Dec 2026 16:41:54 +0800
Message-ID: <20261230084153.81032-8-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_004207_750972_7AD5AACB 
X-CRM114-Status: GOOD (  11.82  )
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes how the RISC-V PMU driver decides which counters
to restart after an overflow or a CPU PM transition.

  - A counter can remain allocated while stopped. This happens
    when perf throttles an event.
  - An SBI START request can fail. The event must then remain
    marked as stopped.
  - An overflow callback can change which counters are running.
    perf can throttle a whole group, and KVM can restart a counter.
  - CPU PM should restart only the events it stopped on entry.

Routine perf stat and perf record runs can easily miss these
combinations. We ran into them while working on RISC-V PMU overflow
delivery through Supervisor Software Events (SSE). They also affect
ordinary IRQ delivery.

This series applies on top of Atish Patra's v2 counter delegation
fixes [1] on riscv/for-next at 5789f030ad97. Patches 3 and 6 build
on the changes to overflow handling and CPU PM in that series.

Patch 1 is liutong's fix for the counter base passed to SBI when
restoring a snapshot [2]. Patch 2 restores the stopped state if an
individual SBI START fails, so later reads use the saved count.

Suppose two events in the same group, A and B, overflow together.
When the handler finishes processing A, A is due for a reload.
Processing B can then throttle the whole group, including A.
Patch 3 extends my earlier throttling fix [3] to check event state
after all callbacks have run. Patch 4 skips counters that KVM has
already restarted.

An event can be scheduled out while its overflow IRQ is pending.
By the time the handler finds the overflow mask empty, it has
already paused the other counters. Patch 5 resumes them from their
current values. This preserves the counts even if KVM stopped the
counters but failed to write the snapshot to guest memory.

Atish's series restores the configuration of all delegated events
on resume. Patch 6 limits the restart to events that CPU PM stopped
on entry. Throttled events retain their configuration for perf to
restart them later.

[1] https://lore.kernel.org/r/20261228-riscv-pmu-cdeleg-fixes-v2-0-b89216655b07@meta.com
[2] https://lore.kernel.org/r/20260823044337.517125-1-liutong@iscas.ac.cn
[3] https://lore.kernel.org/r/20260415032017.10712-1-zhangzhanpeng.jasper@bytedance.com

Zhanpeng Zhang (5):
  drivers/perf: riscv: Restore event state on SBI START failure
  drivers/perf: riscv: Keep throttled events stopped after overflow
  drivers/perf: riscv: Track counters rearmed by overflow callbacks
  drivers/perf: riscv: Resume counters on an empty overflow interrupt
  drivers/perf: riscv: Restart only counters stopped for CPU PM

liutong (1):
  perf: riscv: Fix counter_idx_base in PMU snapshot restart

 drivers/perf/riscv_pmu_sbi.c | 156 ++++++++++++++++++++++-------------
 1 file changed, 100 insertions(+), 56 deletions(-)


base-commit: 5789f030ad976beaa78f5231fca6a6c0409853ea
prerequisite-patch-id: 204b27315907f20b7380e5114406663192939df0
prerequisite-patch-id: 137c0d6208e22ce0edb7d613e99ab54b5c54a14c
prerequisite-patch-id: 27bdac83efaabbee0fc856ad6cc1457acd5ab903
prerequisite-patch-id: a2b4c648d13ec9ff8208ec0abb66286456e91852
prerequisite-patch-id: 002ee57a7f276b240d7f00f2ccd86365e10a4eec
prerequisite-patch-id: 7c863ef7eb6a5f453a978b8eb72bccfbb0004ee7
prerequisite-patch-id: e65c1846e277f31ac06ea99917b0f028c85d6807
prerequisite-patch-id: 450c9714708f8e12bcff85f12f501f3d9b259f15

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
