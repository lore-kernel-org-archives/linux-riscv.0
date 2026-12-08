Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B499F606A31D
	for <linux-riscv@archiver.kernel.org>; Tue,  8 Dec 2026 17:16:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PBNbXP3L;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=openrv64.org header.i=@openrv64.org header.a=rsa-sha256 header.s=mail header.b=qN6QvLhj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MPSPvfcEpszZ176bV8V3DiX/rH+Hg5pCm7ozkqDx/8c=; b=PBNbXP3LXg5CWJBch7deBZsRsO
	fS40/fVWnhH6yuXsxP6Eo3JQ87PgEMvN8s7xEauigFPKwOMTjzpz60oaMrNPtAg0NDTKNu7JglWMx
	Sd3zRERu3kWN39EgIQer0geUnN0AkJYKiEQ51mPbKAPUzs7Xv8DNDZmti6+EIlMIikBZEUIoeXupL
	Q9Q+8R+yCq8914jKN7xtD9fwxl0UmyygweljxTzppW6Q7hyNrwpj2Dm7g/GzHsmoW+IsfhfRmfZft
	vaHcww1HHM/GOnc0QI4TtOrGfGH6nibM9aAszvaBgnBa/nYfs+JvgEXCky10OuSgfVMRJyg4/erl0
	ZU1H3Y7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaynS-00000009nQI-1Tpb;
	Tue, 08 Dec 2026 17:16:10 +0000
Received: from ec2-50-18-237-193.us-west-1.compute.amazonaws.com ([50.18.237.193] helo=mail.321.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaynP-00000009nNK-0AYw
	for linux-riscv@lists.infradead.org;
	Tue, 08 Dec 2026 17:16:08 +0000
Received: from [10.1.8.167] (unknown [147.160.63.21])
	by mail.321.com (Postfix) with ESMTPSA id F28B09D5740;
	Tue,  8 Dec 2026 17:15:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=openrv64.org;
	s=mail; t=1796750159;
	bh=uBDEJhwuDskq++FrjAQjpeoDmBIeewS8LEQTznRstlU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=qN6QvLhjCe1tqH4pk0rlt7zHXr2vjehdNdfR6EqblxacwCqpDahKsUN9jlhpB3lWO
	 vtZXqdxvqhlZSTKOc/EblStzTL2KWL++hAJyJDQxnvgwBM2QQVkmV7edtxzd+1ph1s
	 MCBuuJe3KCWpSK1QZQUp9zebhd53hGsiB4PW9LuFr/PvFllgnuCn3S33vwZ7sBw2eb
	 OdihFP6qE+zFy29OHl6e4npuAzRqcX2EM/lloUz9swXkIAWKCzDskzjm20Lcm1pkJU
	 +9FBQ/aBVB/nguQ4hFUxMqKOVaH/f8ARX1GwFrhtTSXDQ2TLETsmU5XE+2bKaD0gjN
	 Fh2obIAHIErCw==
Message-ID: <dc9197ee-b15d-43b6-95bc-41b6c10c7729@openrv64.org>
Date: Tue, 8 Dec 2026 09:15:58 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 0/4] riscv: ELF affinity for asymmetric F+D systems
To: Conor Dooley <conor@kernel.org>
Cc: linux-riscv@lists.infradead.org, Palmer Dabbelt <palmer@dabbelt.com>,
 =?UTF-8?B?UmFkaW0gS3LEjW3DocWZ?= <radim.krcmar@oss.qualcomm.com>,
 Guodong Xu <guodong.xu@oss.qualcomm.com>, Andy Chiu <tchiu@tenstorrent.com>,
 Troy Mitchell <troy.mitchell@linux.spacemit.com>
References: <20261201-asymmetric-fpu-rfc-0-af15b40d06de@openrv64.org>
 <20261207-thing-override-b86f5450b23b@spud>
Content-Language: en-US
From: Ananth Jasty <ananth@openrv64.org>
In-Reply-To: <20261207-thing-override-b86f5450b23b@spud>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_091607_286700_76D2B163 
X-CRM114-Status: UNSURE (   9.83  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/7/26 5:36 AM, Conor Dooley wrote:
> On Wed, Dec 02, 2026 at 11:06:06AM +0000, Ananth Jasty wrote:
>> This RFC enables hard-float userspace on machines where only a subset of
>> CPUs implement F+D. It keeps the first policy small: with the explicit
>> allow_mismatched_fpu boot option, a single- or double-float executable OR
>> ELF interpreter selects the usable F+D CPUs before entering userspace.
>> Fork inherits the requirement; exec recomputes it. A soft-float exec can
>> restore the saved user affinity. A forbidden affinity request fails with
>> EINVAL. Quad-float is rejected while this policy is active. The longer-term
>> goal includes asymmetric RVV and other extension support.
> FWIW, my vote on this is a no. I do not believe that this kind of
> complication, especially for pretty fundamental extensions, is worth the
> cost of maintaining it.

One detail I left out of my previous reply. Full V requires scalar F and D
on each V-capable hart. Today Linux records ISA extensions per hart, but
enables userspace scalar FP only when F+D is common to all enabled harts.
If some harts lack F+D, scalar FP is unavailable even on the V-capable
harts that implement it.

An RVV series for that topology would therefore need to make scalar FP
usable on the V-capable harts and manage FP state accordingly. That's
the part of this RFC I'd expect to carry forward. The ELF-based affinity
policy can be evaluated separately.

Thanks,
Ananth


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
