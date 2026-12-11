Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 466CB606A31A
	for <linux-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 09:14:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vPXDxStJ;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZwGk8PEQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=buSmQJnVwM8IX/saSV2P+t1DXMYmMT40Mu1NgTLWAEg=; b=vPXDxStJFnCU45FETIhfKS1eLp
	SCt5WYMML84aDMapYd7l0qhKFP65xpXcNRPKh3B2RaZtIrnVgsjdiVMBeyqvPZw3BlHUkgy6260LH
	Cvo6SUlKzCaz0lIoI1vPGrsT+X4P2+V9+PMJJCcMJboVt4pUtLx2yyIzjyuensrchu1bgwoJPtl2C
	N3uCzkzTPc4pZA45SjxqvTowKSuPD29HUH3lAfoEqsOC7fqTXI+/aHX6w0kOykxCRpL93zZuwJjwb
	Miwo5CxbqGEgkJnueSt6lHXr9TuH8Nu3RoSbp04axMxW7ijJtlQQNRP/FVAIJ/ebkRpsm7+Hs/Vum
	yZBbDUHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwht-00000000Btr-0qsd;
	Fri, 11 Dec 2026 09:14:25 +0000
Received: from out-5.mta0.migadu.com ([2001:41d0:1004:224b::5] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwhp-00000000Bsm-3kRM
	for linux-riscv@lists.infradead.org;
	Fri, 11 Dec 2026 09:14:24 +0000
X-Envelope-To: linux-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=kV7lUnCPg6NTbUnKYyPTRaDInk//4QR3uGlzvzB/HVw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796980459; v=1; x=1797585259;
 b=ZwGk8PEQrDH48sPurGO8CikKH42kBoB41iEPtcR50Tmkl4J1CEoJlJzdY6lr+IX2T2jmhM6M
 y6BivGTH1NjDmdrU0h8J7zpsdFkrd0+YfdG21yqYc4sTcK2MQSclMfPK7qFCS6jAm7PF6xyIFSC
 S2DBP7XXvaJuoVjgbxdR9RY4=
X-Envelope-To: linux-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 9ccadfe464ea8e47;
	Fri, 11 Dec 2026 09:14:19 +0000
X-Mizu-Trace-ID: 9ccadfe464ea8e47
X-Migadu-Flow: FLOW_OUT
Message-ID: <1a89bc07-b216-4a0b-90cb-2d3275d8a451@linux.dev>
Date: Fri, 11 Dec 2026 01:14:08 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 00/20] Add Counter delegation ISA extension support
To: patchwork-bot+linux-riscv@kernel.org, pjw@kernel.org
Cc: linux-riscv@lists.infradead.org, will@kernel.org, acme@kernel.org,
 anup@brainfault.org, irogers@google.com, robh@kernel.org,
 mark.rutland@arm.com, jolsa@kernel.org, krzk+dt@kernel.org,
 james.clark@linaro.org, namhyung@kernel.org,
 linux-arm-kernel@lists.infradead.org, conor@kernel.org,
 linux-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
 devicetree@vger.kernel.org
References: <20260807-counter_delegation-v9-0-58658104e487@meta.com>
 <179680500590.1711737.8437743032289997375.git-patchwork-notify@kernel.org>
Content-Language: en-US
From: Atish Patra <atish.patra@linux.dev>
In-Reply-To: <179680500590.1711737.8437743032289997375.git-patchwork-notify@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_011422_225786_38B1B66E 
X-CRM114-Status: GOOD (  13.01  )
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
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/9/26 12:30 AM, patchwork-bot+linux-riscv@kernel.org wrote:
> Hello:
>
> This series was applied to riscv/linux.git (for-next)
> by Paul Walmsley <pjw@kernel.org>:
>
> On Fri, 07 Aug 2026 01:08:55 -0700 you wrote:
>> This series adds the counter delegation extension support. It is based on
>> very early PoC work done by Kevin Xue and mostly rewritten after that.
>> The counter delegation ISA extension(Smcdeleg/Ssccfg) actually depends
>> on multiple ISA extensions.
>>
>> 1. S[m|s]csrind : The indirect CSR extension[1] which defines additional
>>     5 ([M|S|VS]IREG2-[M|S|VS]IREG6) register to address size limitation of
>>     RISC-V CSR address space.
>> 2. Smstateen: The stateen bit[60] controls the access to the registers
>>     indirectly via the above indirect registers.
>> 3. Smcdeleg/Ssccfg: The counter delegation extensions[2]
>>
>> [...]
> Here is the summary with links:
>    - [v9,01/20] RISC-V: perf: fix resource cleanup on driver probe failure
>      (no matching commit)
>    - [v9,02/20] RISC-V: Add Smcsrind and Sscsrind ISA extension CSR definitions
>      (no matching commit)
>    - [v9,03/20] RISC-V: Add Smcsrind and Sscsrind ISA extension definition and parsing
>      (no matching commit)
>    - [v9,04/20] dt-bindings: riscv: add Smcsrind and Sscsrind ISA extension descriptions
>      (no matching commit)
>    - [v9,05/20] RISC-V: Define indirect CSR access helpers
>      (no matching commit)
>    - [v9,06/20] RISC-V: Add Smcntrpmf extension parsing
>      (no matching commit)
>    - [v9,07/20] dt-bindings: riscv: add Smcntrpmf ISA extension description
>      (no matching commit)
>    - [v9,08/20] RISC-V: Add Ssccfg extension CSR definition
>      (no matching commit)
>    - [v9,09/20] RISC-V: Add Ssccfg/Smcdeleg ISA extension definition and parsing
>      (no matching commit)
>    - [v9,10/20] dt-bindings: riscv: add Counter delegation ISA extensions description
>      (no matching commit)
>    - [v9,11/20] RISC-V: perf: Restructure the SBI PMU code
>      https://git.kernel.org/riscv/c/2d54bac9e935
>    - [v9,12/20] RISC-V: perf: Modify the counter discovery mechanism
>      https://git.kernel.org/riscv/c/d03059d2681d
>    - [v9,13/20] RISC-V: perf: Add a mechanism to defined legacy event encoding
>      https://git.kernel.org/riscv/c/e0cbd78868fe
>    - [v9,14/20] RISC-V: perf: Implement supervisor counter delegation support
>      https://git.kernel.org/riscv/c/14e7a76e9638
>    - [v9,15/20] RISC-V: perf: Skip PMU SBI extension when not implemented
>      https://git.kernel.org/riscv/c/0a44572cfe1f
>    - [v9,16/20] RISC-V: perf: Use config2/vendor table for event to counter mapping
>      https://git.kernel.org/riscv/c/9ef0496c5dfe
>    - [v9,17/20] RISC-V: perf: Add legacy event encodings via sysfs
>      https://git.kernel.org/riscv/c/b2fb86c9da47
>    - [v9,18/20] RISC-V: perf: Add Qemu virt machine events
>      https://git.kernel.org/riscv/c/8aed2e9fc76e
>    - [v9,19/20] tools/perf: Support event code for arch standard events
>      https://git.kernel.org/riscv/c/13c07cf38645
>    - [v9,20/20] tools/perf: Add RISC-V CounterIDMask event field
>      https://git.kernel.org/riscv/c/b06114f8e746
>
> You are awesome, thank you!


Hi Paul,
I have sent a v10 based on riscv/for-next that you can apply directly 
after dropping the existing patches.
If it is too much hassle, please let me know. I can send the fix commits 
for appropriate original commits that
you can squash as well. Please let me know whatever you prefer.

Thanks for rebase and queuing the patches!


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
