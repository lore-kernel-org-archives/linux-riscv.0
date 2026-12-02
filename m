Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72C2F606A33B
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 19:48:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AEmb1VqA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jYYq1S3G;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L/paAbOn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tGB6YD8J+wwvYNeLd8U1BLuW9/eMmqEbd/3q94OHeM0=; b=AEmb1VqAZ7Rq49aF79Tb3O3Ozd
	mb7U5Z3UhegR/JVBq2dvwYohSCl7hSYGyc6qLsxgG9jKfgXeLSGXND4c/lyyQlafLAIEaOgPDz7Tk
	QmyQUqTm7w/F8JoeTtfxL7k6a3/B8RKEfg343W+SIC2nfhwTWmV5arE412LnY1eajXh9+yVwSNNB/
	nhAkbduM0c9UXwb9GHGcM9gZv6/VUGa7yvN9NC7Opq9TgAiNHsF3N/jiUhNTOrhy/9dXuzP8zQRQD
	EWitvuK2Nc6Z3fmXPSrlLNOezlCRx9j9hUWhEt11KITO0nktGMWv7PuGjPkeYkFuqbiMYdokKj+w3
	X/rOxHLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYqJq-0000000Cejs-31fz;
	Wed, 02 Dec 2026 19:48:46 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYqJo-0000000CejE-1DLM
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 19:48:45 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2IuQoE2496676
	for <linux-riscv@lists.infradead.org>; Wed, 2 Dec 2026 19:48:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	76h0XKxypxm3EKnSvrg6vIfd0lYVLzZ4oUu2ZbkvaPg=; b=jYYq1S3GRZHefD5/
	9yzh2DXZhF2f76im/kCz98FBsJ3ARrjJmtNWZbKtsIwnTr7kA/ybgQI/sf4bk45I
	d9h9z55dVmvOD1mR7BJupEaRm8wnU4bUr0gYCYine3aFuqZDeI4Gq/sHtemRHodP
	FGD4WIkEeRAqhYqUBFRPpAuHngvBZsJzp7gcL4XlTlOL9Tyo+kgWoLmZmWFPqqEM
	aRuhbZvHAAJfM8bBObaEWUb9+mXLDt0VPp8eyyWksRHl4PKblUI/IeiaJ5DTXYnq
	1ClPOZQDbkWaTX74W5F5/WmGq63KD6tvfYT+LvY5qXSj3odf56fOVIeaPHPAT0d7
	+ZLVeQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jajuq1xp4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-riscv@lists.infradead.org>; Wed, 02 Dec 2026 19:48:43 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33713e5e6daso19828476eec.0
        for <linux-riscv@lists.infradead.org>; Wed, 02 Dec 2026 11:48:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796240923; x=1796845723; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=76h0XKxypxm3EKnSvrg6vIfd0lYVLzZ4oUu2ZbkvaPg=;
        b=L/paAbOnCZq+yf3TeiN1gbc1S9oiGvvJr/S02UrwmfEkmTnZikLzbfdNaWgvKaF7kz
         LHZG7UiNO82i3MfPiBC8Q8SBoY8P0gqMwVqeSEwJXkH1DKOaqzXKPWTHQA+dbSoonTq0
         3ah57fCas78X8KNFdFkyln90ER9MY+gAzIF2T3LTXXvqaGopWC4MoVit7lKwirijBAo8
         /4V7D9AM4rpMlqAd06RUV/YvoaxPMZUIoibRpd1bwutPXeqaTh9Kx58GW+XgRhIcoIIJ
         jUjel3eZN9gNo4lng+gQyd87lDBBoytwUlwLkOKZemXZmim7ut5PXPml31HHaPv3w8gz
         aT5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796240923; x=1796845723;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=76h0XKxypxm3EKnSvrg6vIfd0lYVLzZ4oUu2ZbkvaPg=;
        b=CL8yBot5z3KhR7IDyACgbnBGtT0k5/kALQlhgDryjxl1KXMFaLulPZkLCchKSOVWPF
         p4edxUfzW3gIRKHs3z43wEXhaPrWx9Y4OxN/NA7MFK05qf5eTnWOverkpxEKBLz4ejKR
         PHnloph9nqS2857IO2DNNNWtT7iVZMIN8JqIdL1+StzsItnJ5KJNbZ4avUURJSWleJJP
         veK0gKYTE03AktQIqkqoZUzJ1qbxtKPeNYvt8SZ1/dthL7jXTYnqrSoEf0wAz8w/ZZ/o
         EBuLR2YWt3WgT3ZAZspTjkYcRc+rxsMUGQRbqFxI/OoG18HpU3hMgTN3mYAMcZRTKF7j
         mw4w==
X-Forwarded-Encrypted: i=1; AL+hErHXCBJdn/k3tahLokClsxxZboFrgs86S0TwPLXdvSbercXV7DpvhztlxqbjHUFcIuyYtC9YOG6RtezKxw==@lists.infradead.org
X-Gm-Message-State: APuU4Z8pda7ag5F3wU/N1G8a8c1g1BUV87Fhutruovgh3f0SDQKjE1kT
	Hg09yodFfiLpEa/TSGzLsRBMP5F8gpo9zDzIXROjgGJBSwa/duMF1A+VQm270hKNcCEOriE3Bh0
	C7GoQvx95Z5svXpWuAG6ho5mRKPjo2R62K8RSVt6P7/OhxE2kuBZKY3MQmSPXM9e0q6epcLU=
X-Gm-Gg: AZFdTZdTkKjTt2Eo5icDggQNKrqiQH2WwdFDrA3exiOKsp9PbqRlgIws68uWH2uwDmr
	wwvIrEAKn4TDAds4G24/tshTuG8Oe8I/nwNTN6P7zRmlKjKze/A2EV0EEQSRecqjoK2nwIHugew
	MkCFxLHJE0gsgvTGi2HrKtiqoOb107GOldShzfdqycV6HrwdDTVdW41PUkacwTcVqzqv2pHklEc
	OoBREyl4lOdbgeQ6BO0e0a4u8LoEyORVDNAYpxKNu/lMd9lomwnlOAowytRo4yTQbM1ZW15AEWu
	NAvY8qseaIEUCu3SOrV1cUo89X34Yz2iPlaKCSjkG+IWG486KKkgstIt1IyWMwGPm9pyMUuRN4T
	FC+7cUQeNI5RwGFcOs/53R/biWbNFwskFlO5ihzcMt3vrj33DJQDVvkuPT3RYifjmB+wfiq7G+h
	Ee0Fm7JQhIfJ9vqbeDEBk0RZ/ctDo=
X-Received: by 2002:a05:7300:bf11:b0:36a:15cb:30bf with SMTP id 5a478bee46e88-3856fe5971amr42823144eec.13.1796240922690;
        Wed, 02 Dec 2026 11:48:42 -0800 (PST)
X-Received: by 2002:a05:7300:bf11:b0:36a:15cb:30bf with SMTP id 5a478bee46e88-3856fe5971amr42823124eec.13.1796240922096;
        Wed, 02 Dec 2026 11:48:42 -0800 (PST)
Received: from localhost (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm83117845eec.17.2026.12.02.11.48.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 11:48:41 -0800 (PST)
Date: Wed, 2 Dec 2026 11:48:37 -0800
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
Subject: Re: [PATCH v3 03/11] efi/libstub: Have efi_kaslr_relocate_kernel()
 handle extra_size
Message-ID: <20261202114837.00004961@oss.qualcomm.com>
In-Reply-To: <3-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
References: <0-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
	<3-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Authority-Analysis: v=2.4 cv=B8QsQ+tM c=1 sm=1 tr=0 ts=6b10761b cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=Ikd4Dj_1AAAA:8 a=EUspDBNiAAAA:8 a=Jw3Q2Ysju7ncA0wcSGUA:9 a=CjuIK1q_8ugA:10
 a=ZXulRonScM0A:10 a=zZCYzV9kfG8A:10 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3OCBTYWx0ZWRfXxgWKv3m7oavv
 qVMQz9VQokq3NP9362JwyjPCGCJaLsxLKMfUjXr6ssEhWlVG1Z8keKRS03KqaYezD434XziNGwZ
 uBK099nO+gvbymHbsdE0r/neBj+EbX8=
X-Proofpoint-ORIG-GUID: ref8HX4iyTFd-pG1mpop-yY6uauNNOrT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3OCBTYWx0ZWRfX4+eDnHntp8WO
 9ocep6x2knTdrprg4xAXtire2lPYzfkULJ+PxFqL13nxNdvNMwFmSPRDP11zO7f90JFgDUC+tbs
 /lYqLd1rj9NV/8l4r87NZU6kbOrwZSxUWO5kh6DGuET5ojUTv8GNVtQxTUhiQkHwqIhBt3htcF5
 +dXU2LvPZbO8uValYCZzH82zXvSOATSPtZuS4ZcEXVoT0X1hWWhBMqgdK0JraUKzaxxVLMrEYOL
 mZyaI7j8czWQy36U2YzNQCxanDHsezj0DUKi5ZFZ2Y3Ph8nOKrrsFzy0Ra29ahJEroeLR2haqoW
 yRy6JwPHHpV/xqOArv8lZQeCTFHF22RtuzyAYDuWkAfwb+lqBKu+tOMJae8aXJQI1L0wxEAhavE
 Y5WZVPANzOGfuc5jit5QWn5SqhW748vrBkvy/3y8KLYcyaam2iobxAZV9bNdec0s6VAEKa9lgt4
 TPqtv6gSgVjBOVKlcQQ==
X-Proofpoint-GUID: ref8HX4iyTFd-pG1mpop-yY6uauNNOrT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_05,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 malwarescore=0 suspectscore=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020078
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_114844_362879_080DE313 
X-CRM114-Status: GOOD (  14.73  )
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_2 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 20 Nov 2026 13:51:56 -0400
Jason Gunthorpe <jgg@nvidia.com> wrote:

> extra_size is additional memory required that must be immediately after
> the image.
> 
> There are three possibilities here, each a little different:
> - relocating for kaslr, just request extra_size like the zboot flow does
>   when allocating the random placement from EFI
> - in place, attempt to allocate from EFI precisely after Image to
>   confirm nothing weird is there, failing that
> - like any other error with the in place EFI location allocate
>   non-randomly with extra_size included
> 
> Adjust things to use a kernel_allocsize which is >= the memsize computed
> from the image_info.
> 
> Signed-off-by: Jason Gunthorpe <jgg@nvidia.com>

Comment on patch 2 follows through.  Assuming you'll either resolve
that or convince me otherwise,

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
