Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9DFB606A322
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 19:55:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gBVJQci6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KgTLQcBU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I8lCtzfs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aaS9nmyPGn0tOpJ2cgDnQTtAZ8wOxRTev54J8OjT610=; b=gBVJQci65oP6R0NzpA3nl3hDc/
	CUJvoIQ93W/QwLHR77zjgBnAeJPPXc4rwvNfu/LUR9dwPfYNm/U5+QkudwQ0QDOlY2E5F3f+XdtZ4
	4JLmdIVsHYi9hCiWv85466B96XeWbyu0kOV/+SaUo1yjR7qP8VlXk6iczy1h2/TY5y68APcMscttM
	9738kmMuKisb1tevMpBYeILmc/3bPnEZZ5Ukq/iD0sSUu+hAI70Mnt7UB0U/JEnTgtlx5BeBgBlcU
	a7ggKpZJPkp/JVfyTmX1C6YlvJbNjv6byfDRm14NvheNMtiVpcOUA9yHHIOx9N/OcHEtAqioDzmHg
	g0o/30AA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYqPi-0000000CfPH-3QQx;
	Wed, 02 Dec 2026 19:54:50 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYqPg-0000000CfO9-11Of
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 19:54:49 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2Iu7Xw1125526
	for <linux-riscv@lists.infradead.org>; Wed, 2 Dec 2026 19:54:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	u9dDl6dDfHkl3iDhRC+5eIlJ/PY99wEEVgtETV8XrdE=; b=KgTLQcBU1MojGgQL
	Hc1BZjV4Y7AqskLbcSDsV8NW+UtN1HxSp2rvMaGIgvavK1FRUjI8FDiw5+mP/oNI
	kIKZYhUAavd0rwWrfOusSbg9vEV6YawUF5GtTaGj8d5MuMUd5Wq/f1XGTLWvjmwa
	VoqupZoOzXMMlK8oIOdOlQ49uDJAh1XII055A3eaRwjmDGO5S8n1tXVV5eXGUzJj
	Z5XJNB9mTdqAXvn/smJWRas/kGvq9iaoukf8MkUOGJqyxQXqJqDfVeaHAGQLGlV4
	MBqdXrDcJi/W7Kk2Qjm3UJ0PbP+koJ2/+MAyvKX7LuXgC+GfuS0dqwwdLEL9NYOv
	E/JAsg==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamyp9dk5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-riscv@lists.infradead.org>; Wed, 02 Dec 2026 19:54:47 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-139b62317d0so20826019c88.0
        for <linux-riscv@lists.infradead.org>; Wed, 02 Dec 2026 11:54:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796241286; x=1796846086; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=u9dDl6dDfHkl3iDhRC+5eIlJ/PY99wEEVgtETV8XrdE=;
        b=I8lCtzfsfbdv/g6dYVXfbVOv3+o34Km1wkSlw008vs0j6CEeHj/He9Bzmv7p2ulNSA
         g3/IlOW7MFJRGyH99xwvjtzlM3ro40kPwqLrIpKtxB/fNHhm9/vcvGLCxOBAqMAg3Rzw
         e8Hh1kPF02bTTnA0GCNIhqUAZMJRmyQ7//09+Wi/OvLGmKLfuTJ2GQlTv3q2yzbFmayK
         vodoZwyAdwlvdXD1APPS4B8wB8rvaKbm3NkdwEcUbsKk3ll9uVeLkkPsfdIV/2RBYC0/
         dOmcQcjwIjZT+U77SK0B0H2WHm46tfmnWoZfV/3zLcr3ht1tlfELsDZm7HScLClFUMa5
         +kbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796241286; x=1796846086;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u9dDl6dDfHkl3iDhRC+5eIlJ/PY99wEEVgtETV8XrdE=;
        b=GS4l6uOMTE2U6HcUYq/Q72MkrCF8XM9eQXeTbMkXvoJNl1JhBK6tJjH8AmdhlIKD4J
         I0oEvEmjrBIfeFAr6DR7WrDck9v6vvAghT1jDVUKxdwVFwOvKIU4pHcmDZXOIctM6vw7
         o/A9yITzqbgcHJXe0S7a+gJqFAMri7GBzuW52vQbb13Km6y87dMXVUlGvZoaYP12LMu6
         Ch2VwG/jVFo1WkGsXDRU6Zn2QD5iNa4hgyzWNeJwkXfR5rpyfF6FUmLpK5zgZE4H8urD
         h8hc7IJWocgScyhDiZ3emewdsLO2I1ZvvRry1kXSiNcGQ4a20Q5hPwGbs+Acz0WUuc41
         9yCg==
X-Forwarded-Encrypted: i=1; AL+hErFhKlhFZ4+xrhOvGj3o5xhKhkFiEtPjdCYXV1xvAbK+qNUWVaGgxgf7a1qoKRc4GFRiK8Ysnt2UVyfBjw==@lists.infradead.org
X-Gm-Message-State: APuU4Z/5u5g6du23ywfoCEDeJRrjIQTKhQAo7ULjuyFDMkTR3ZmLS0wl
	Vblje5OEU94RC0cuVcp4KZv7Zv25gyor4wS8OnQ4gED6dueUcyFKF4OsZqNnsiEVwhfQdSfheqO
	rOrFqk2WgTBw5SNHzz6V9mHVaJlUn37h6RgO9eTgBaMhF5RBsEvptIYiebE7fdnMNrdie1OY=
X-Gm-Gg: AZFdTZfXUOgdQEVbCQ3Pq1rM7/Jpy/hx1tDuOSA3dK1GHOVrSRj1oqPHOUtGQ63DLUZ
	PzptO99RIPPHTbhzQACj4OKC+mVEWN4D84LFbIvOjXnr2GJk1AUMeey4lLA3+M19Rt0Wir7Sy+2
	ocfXGOauBR/BHvOWcrJriKIp/HF/7RbNhCO3xo7HmEqdfIAt2YAETXmzYt2CDlC2MxKuy8KXGyc
	5KZuiBzWnpZ8/xL2miypNJlGOGG2REGzKfX589GqUEXUamWGmTUehjnPFjJpuiAO/hFhhl43Wed
	wnmrAXrfcVbtzZI1nCrO51offJ9V7h0SXPesvVw4HBUxPwuPxgVeXebp2Vv+Z8Q7JKSBCEGOdhp
	Vb/LOBSs6o5d1WgXsot+vvkpFFclgmng65hU/M6NNRhp+WcW+873vEHmpmRc67NWNoOrtg5Kr2+
	U92ngq552KKbZG5ftk5HVKpVo1wxA=
X-Received: by 2002:a05:701a:ccc8:20b0:196:e254:db24 with SMTP id a92af1059eb24-1b5568d32bdmr41046107c88.21.1796241280927;
        Wed, 02 Dec 2026 11:54:40 -0800 (PST)
X-Received: by 2002:a05:701a:ccc8:20b0:196:e254:db24 with SMTP id a92af1059eb24-1b5568d32bdmr41046067c88.21.1796241280113;
        Wed, 02 Dec 2026 11:54:40 -0800 (PST)
Received: from localhost (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm150370677c88.14.2026.12.02.11.54.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 11:54:39 -0800 (PST)
Date: Wed, 2 Dec 2026 11:54:35 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Jason Gunthorpe <jgg@nvidia.com>
Cc: Alexandre Ghiti <alex@ghiti.fr>, Albert Ou <aou@eecs.berkeley.edu>,
        Ard
 Biesheuvel <ardb@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Jonathan Corbet <corbet@lwn.net>,
        Ilias Apalodimas
 <ilias.apalodimas@linaro.org>,
        Justin Stitt <justinstitt@google.com>,
        linux-arm-kernel@lists.infradead.org, linux-doc@vger.kernel.org,
        linux-efi@vger.kernel.org, linux-riscv@lists.infradead.org,
        llvm@lists.linux.dev, Mark Rutland <mark.rutland@arm.com>,
        Bill Wendling
 <morbo@google.com>,
        Nathan Chancellor <nathan@kernel.org>,
        Nick Desaulniers
 <ndesaulniers@google.com>,
        Palmer Dabbelt <palmer@dabbelt.com>, Paul
 Walmsley <pjw@kernel.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan
 <skhan@linuxfoundation.org>, Will Deacon <will@kernel.org>,
        linux-integrity@vger.kernel.org, patches@lists.linux.dev,
        Piotr
 =?ISO-8859-1?Q?Kr=F3l?= <piotr.krol@3mdeb.com>,
        Ross Philipson
 <ross.philipson@gmail.com>
Subject: Re: [PATCH v3 09/11] arm64: drtm: Call UNPROTECT_MEMORY
Message-ID: <20261202115435.0000430c@oss.qualcomm.com>
In-Reply-To: <9-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
References: <0-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
	<9-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3OSBTYWx0ZWRfX0Rb7HtgZ8pkS
 5XIzKreaCyicTaRLfeGEFfj58aa6KZnMoLjP4S9t97vAn41AXpU5wpc2IeDUhviSXypTpDI/KcF
 00/tl106zrMTlk7xze8/mE6AaXPcnFk=
X-Proofpoint-GUID: jpTghgu842H6gi_VBvxi2T8WsIWm--RM
X-Authority-Analysis: v=2.4 cv=U/8Hnuru c=1 sm=1 tr=0 ts=6b107787 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=Ikd4Dj_1AAAA:8 a=EUspDBNiAAAA:8 a=mMb7A8rjthaqvPkL_QoA:9 a=CjuIK1q_8ugA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-ORIG-GUID: jpTghgu842H6gi_VBvxi2T8WsIWm--RM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3OSBTYWx0ZWRfX6eKLcGhmk/hf
 XfzOkCgmQLFHFiTbxGLgOakd8IqhgW9QUfdvhpEDlHXN3EF0vwslFJHMOOuxtIK1uoZP/+981DV
 s2p9qxAJuC7DTXRIQdfRtQI3dN8lrpUgXBQvJJ7AWWLoLisiLo4UH/U8FIXGXrBDBl2xk9t2vsD
 irslQYtO3jxx+CAnJLuAtUUaU0L6PQWgf1UgtMC8yOicA1p0j7uiCXKQynRwADYZU1brzRM0aNE
 fmshOmcdaJ1i5l+Y8U7Y97LCMrLiUS/zNnXFaDjQJ0W5PKUy/cqR9BMMWkX5qocxUdUUx3Po9S9
 6X0+lu7AhBomDH4YXCgxhHQIY9ZpaYL7Kgvnn4M/ezTofSACiob32I1fxjJIAY572ndJgPceoyw
 ix5AKfHY72ZgTyrbifg3gFaPkHJus+6PGZjrDKfUpLDlTRsXqxTki3JNtP58h3t15OGJ4/Ega1b
 YKsaUkblUU9yVeNuyww==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_05,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020079
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_115448_401775_AFF3ED55 
X-CRM114-Status: GOOD (  35.14  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 20 Nov 2026 13:52:02 -0400
Jason Gunthorpe <jgg@nvidia.com> wrote:

> The stub always requests ARM_DRTM_LAUNCH_DMA_COMPLETE. On a system
> with an SMMU the COMPLETE option is sanely implemented using the SMMU
> global abort register. DMA_COMPLETE should be mostly a no-op. It
> seems to be designed for the region protection mode that Linux does
> not use.
> 
> However, the FW can still do something interesting under it and we
> should call it. Choose late_initcall as we know the SMMU drivers are
> loaded by then. If some platform does actually block DMA beyond the
> SMMU, then this would result in a noisy failure of built-in driver
> DMA, not a silent security gap.
> 
> The platforms I'm aware of are OK with this placement, and it is a
> reasonable place to start.
> 
> Signed-off-by: Jason Gunthorpe <jgg@nvidia.com>

I didn't comment on 4-8. Whilst they look fine to me, they sit out of
my normal playground so I don't feel tagging would be appropriate.

Given the essay below on when this works and when it doesn't this seems
as good as it can be for now.

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

> ---
>  drivers/firmware/drtm/arm64.c | 39 +++++++++++++++++++++++++++++++++++
>  1 file changed, 39 insertions(+)
> 
> diff --git a/drivers/firmware/drtm/arm64.c b/drivers/firmware/drtm/arm64.c
> index bf736ceb7f0368..07783d55275fd0 100644
> --- a/drivers/firmware/drtm/arm64.c
> +++ b/drivers/firmware/drtm/arm64.c
> @@ -3,8 +3,47 @@
>   *
>   * Support functions for ARM DEN 0113 "DRTM Architecture for Arm"
>   */
> +#include <linux/bug.h>
>  #include <linux/efi.h>
> +#include <linux/init.h>
> +#include <linux/printk.h>
>  
>  #include <asm/drtm.h>
>  
>  struct arm64_drtm_handoff drtm_handoff __efi_data_handoff;
> +
> +static int __init arm64_drtm_unprotect_memory(void)
> +{
> +	s64 status;
> +
> +	if (!drtm_handoff.drtm_enabled)
> +		return 0;
> +
> +	/*
> +	 * Currently Linux can only fully support a DRTM implementation that
> +	 * relies only on the SMMU. This should be called directly after
> +	 * attaching a driver to every SMMU but before binding any drivers that
> +	 * want to use devices attached to the SMMU. Our boot flow does not have
> +	 * a way to do that, so for now call it here.
> +	 *
> +	 * For SMMU based implementations their UNPROTECT_MEMORY is probably a
> +	 * NOP since touching the SMMU here is forbidden by spec, but they may
> +	 * still do something interesting so be sure to still call it.
> +	 *
> +	 * The stub excludes the most likely case of non-SMMU by only using
> +	 * ARM_DRTM_DMA_PROTECTION_COMPLETE, which is defined as:
> +	 *    Complete DMA protection is hardware-based enforcement at the SMMU
> +	 *    that blocks all DMA from Non- secure devices."
> +	 *
> +	 * For now if people have such systems they cannot include built-in
> +	 * drivers for any DMA devices, those have to be modules to be ordered
> +	 * after this.
> +	 */
> +	status = arm_drtm_unprotect_memory();
> +	WARN(status != ARM_DRTM_SUCCESS,
> +	     "DRTM: failed to unprotect memory (x0=%lld)", status);
> +	if (status == ARM_DRTM_SUCCESS)
> +		pr_info("DRTM: launch completed\n");
> +	return 0;
> +}
> +late_initcall_sync(arm64_drtm_unprotect_memory);


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
