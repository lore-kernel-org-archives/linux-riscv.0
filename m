Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8572C606A32C
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 21:48:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mXS7Q1/C;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QL43UagP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OqmU2KkaGtIXwGmiArDyo/h2O6yNuWKkacP7e7ESWDE=; b=mXS7Q1/CLdBlE+NUT59TVwk+Kn
	9TWqlMSx1R0uIAh3UtzuVU54C0KLo3iFWoQmoe5B70r/i4VelJiAomhHgNEP8XGVVtZ/9BHUQxaS8
	atK6eiWGBVGFD3dnolfqpnwNXDQ07zlR0jpUsZP/AUpluU93rO6nEPwBrK7ZGaCm+PGUmhokirCYC
	qMboxEZL/oMnli4RSobbU6uFHTTL1s6VaorPhSLuO3ypiYeRs14i+TLcMN32bTTWjDGNdQJf9w3lg
	e0ExNZVplW0zL9jpbJBcSkJOqLCgW92JYyvRwdNby2ZDf7lLBT+sqiH9Tj6oFhY++ikh0AUBjBW/8
	ufg8ksaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZEew-0000000G27t-0ZiM;
	Thu, 03 Dec 2026 21:48:10 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZEet-0000000G27W-2Axb
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 21:48:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B6A77618D6;
	Thu,  3 Dec 2026 21:48:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 637E11F000C2;
	Thu,  3 Dec 2026 21:48:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796334486;
	bh=W0Fsa9Eeu337l51cV5nHmzvq/8r7kFkhXtTOWfhjHA0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QL43UagPVc6C4nxnqFCsII93JQWAAVlwDuANa8JH/QVqNNINxlgcGqq208mI9lDCk
	 WsplSexjOl5SJBOa3F93+xnJbf+KZTG0zyg+je3UN6s64nzXW+b0DIztVRLI+yHLrA
	 FrStqcw+zcNGc8XB+loSkuD5gsT+JYwBZN+dg4b0ANs6y0L3Axi9QIzsRd5CNm412N
	 Atf9ycBYVrWfaxVchlr28YZTgj10U7zA13v2Pdfj1vjcoQ46oUJiAlDDoB1ih6LlKV
	 o8HR26EPqjt+uEJS4kYCy4WBoVFg8+AXtxXyhjIM7cJDW6CqvqceoFkdWvmeDAwxsS
	 e8Be3N1qoFcRQ==
Date: Thu, 3 Dec 2026 13:48:05 -0800
From: Drew Fustini <fustini@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org
Subject: Re: [PATCH v13 2/5] riscv_cbqri: resctrl: Add cache allocation via
 capacity block mask
Message-ID: <axHjlU_vABwrv6OJ@thelio>
References: <20261203-dfustini-atl-sc-cbqri-dt-v13-0-eaa688b1624c@kernel.org>
 <20261203-dfustini-atl-sc-cbqri-dt-v13-2-eaa688b1624c@kernel.org>
 <sashiko-outbox-247572@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-247572@kernel.org>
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 10:27:02AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] riscv_cbqri: data race on cpu_srmcfg_default in
>   __switch_to_srmcfg()
> - [Medium] riscv_cbqri: uncached MMIO polling in
>   resctrl_arch_get_config()
> - [Low] riscv_cbqri: include asm/cpufeature.h instead of empty
>   linux/cpufeature.h
> --
> 
> commit 21e413228d8cd3e68495d3d480940fdf4b9ecd1e
> Author: Drew Fustini <fustini@kernel.org>
> 
> riscv_cbqri: resctrl: Add cache allocation via capacity block mask
> 
> This commit wires RISC-V CBQRI capacity controllers into resctrl as L2
> and L3 cache allocation resources and creates control domains via CPU
> hotplug callbacks.
> 
> > diff --git a/drivers/resctrl/cbqri_resctrl.c b/drivers/resctrl/cbqri_resctrl.c
> > new file mode 100644
> > index 0000000000000..997dcb0a85766
> > --- /dev/null
> > +++ b/drivers/resctrl/cbqri_resctrl.c
> > @@ -0,0 +1,873 @@
> 
> [ ... ]
> 
> > +#include <linux/cpu.h>
> > +#include <linux/cpufeature.h>
> > +#include <linux/cpuhotplug.h>
> 
> [Severity: Low]
> Should this include asm/cpufeature.h instead of linux/cpufeature.h?
> 
> Everything in include/linux/cpufeature.h is guarded by
> CONFIG_GENERIC_CPU_AUTOPROBE, which RISC-V does not select, so this
> include expands to nothing.  cbqri_arch_late_init() currently sees
> riscv_isa_extension_available() only through an accidental transitive
> include via asm/cmpxchg.h, which could break if those headers change.

This is valid. I will use asm/cpufeature.h in next rev.

> > +void resctrl_arch_set_cpu_default_closid_rmid(int cpu, u32 closid, u32 rmid)
> > +{
> > +	u32 srmcfg = FIELD_PREP(SRMCFG_RCID_MASK, closid) |
> > +		     FIELD_PREP(SRMCFG_MCID_MASK, rmid);
> > +
> > +	WRITE_ONCE(per_cpu(cpu_srmcfg_default, cpu), srmcfg);
> > +}
> 
> [Severity: Medium]
> Can this WRITE_ONCE() to cpu_srmcfg_default race with the plain read in
> __switch_to_srmcfg()?
> 
> When a resctrl group is removed, rdtgroup_rmdir_ctrl() calls
> resctrl_arch_set_cpu_default_closid_rmid() remotely for each CPU in
> rdtgrp->cpu_mask before sending the synchronizing IPI:
> 
> CPU0                                CPU1
> rdtgroup_rmdir_ctrl()
>   resctrl_arch_set_cpu_default_closid_rmid(1, ...)
>     WRITE_ONCE(cpu_srmcfg_default)
>                                     switch_to()
>                                       __switch_to_srmcfg()
>                                         __this_cpu_read(cpu_srmcfg_default)
>                                           <-- data race
> 
> On RISC-V, __this_cpu_read() expands via raw_cpu_generic_read() to a plain
> dereference without READ_ONCE().  Beyond triggering KCSAN, the compiler may
> reload default_srmcfg between updating cpu_srmcfg and writing CSR_SRMCFG,
> leaving the cached CSR value out of sync with hardware.
> 
> Reading cpu_srmcfg_default with READ_ONCE(*this_cpu_ptr(&cpu_srmcfg_default))
> in __switch_to_srmcfg() would pair properly with this WRITE_ONCE().

This is not a problem in practice because update_closid_rmid() runs
resctrl_arch_sched_in() on those cpus right after the write. However, it
wouldn't hurt to use READ_ONCE() in the next revision so that it pairs
with the WRITE_ONCE() as x86 does.
 
> > +int resctrl_arch_update_domains(struct rdt_resource *r, u32 closid)
> > +{
> > +	struct resctrl_staged_config *cfg;
> > +	enum resctrl_conf_type t;
> > +	struct rdt_ctrl_domain *d;
> > +	int err = 0;
> > +
> > +	/* Walking r->ctrl_domains, ensure it can't race with cpuhp */
> > +	lockdep_assert_cpus_held();
> > +
> > +	list_for_each_entry(d, &r->ctrl_domains, hdr.list) {
> > +		for (t = 0; t < CDP_NUM_TYPES; t++) {
> > +			cfg = &d->staged_config[t];
> > +			if (!cfg->have_new_ctrl)
> > +				continue;
> > +			err = resctrl_arch_update_one(r, d, closid, t, cfg->new_ctrl);
> > +			if (err)
> > +				return err;
> > +		}
> > +	}
> > +	return err;
> > +}
> > +
> > +u32 resctrl_arch_get_config(struct rdt_resource *r, struct rdt_ctrl_domain *d,
> > +			    u32 closid, enum resctrl_conf_type type)
> > +{
> > +	struct cbqri_resctrl_dom *hw_dom;
> > +	struct cbqri_controller *ctrl;
> > +	u32 at;
> > +	u32 val;
> > +	int err;
> > +
> > +	hw_dom = container_of(d, struct cbqri_resctrl_dom, resctrl_ctrl_dom);
> > +	ctrl = hw_dom->hw_ctrl;
> > +	val = resctrl_get_default_ctrl(r);
> > +
> > +	if (!r->alloc_capable)
> > +		return val;
> > +
> > +	switch (r->rid) {
> > +	case RDT_RESOURCE_L2:
> > +	case RDT_RESOURCE_L3:
> > +		at = (type == CDP_CODE) ? CBQRI_CONTROL_REGISTERS_AT_CODE :
> > +					  CBQRI_CONTROL_REGISTERS_AT_DATA;
> > +		err = cbqri_read_cache_config(ctrl, closid, at, &val);
> > +		if (err < 0)
> > +			val = resctrl_get_default_ctrl(r);
> > +		break;
> > +	default:
> > +		break;
> > +	}
> > +
> > +	return val;
> > +}
> 
> [Severity: Medium]
> Will calling cbqri_read_cache_config() on every resctrl_arch_get_config()
> cause severe latency spikes under cpus_read_lock() and rdtgroup_mutex?
> 
> Every schemata write holds cpus_read_lock() and rdtgroup_mutex while
> parse_cbm() calls rdtgroup_cbm_overlaps() twice per domain.  Inside
> __rdtgroup_cbm_overlaps(), resctrl_arch_get_config() is called for every
> CLOSID up to closids_supported() (up to 4096 RCIDs) before checking whether
> the CLOSID is allocated.
> 
> Because each call runs a mutex-serialized synchronous MMIO READ_LIMIT
> command with busy polling instead of an O(1) memory lookup, a single
> schemata write can issue thousands of MMIO round-trips and stall CPU
> hotplug and concurrent resctrl operations.  Without a per-domain shadow
> cache, resctrl_arch_update_domains() also unconditionally reprograms
> hardware even when cfg->new_ctrl is unchanged.
> 
> Caching the configured CBM per domain and RCID in cbqri_resctrl_dom would
> make resctrl_arch_get_config() an in-memory lookup and let
> resctrl_arch_update_domains() skip unchanged domains.

I don't think this is a practical issue. Ascalon has only 16 RCIDs. I
don't expect there to be any platform with more than 100. If there ever
is such a system, then we could implement an optimization at that point.

Drew

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
