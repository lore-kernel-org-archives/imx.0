Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796399899;
	b=qD2KKr9ru+kaYjtgcglT3T6tPuDgv3dGYCVxbYYpdZlGiGhrB8mL4UhojIo+O8VDScTP
	 MgRbJ5CzFt52fejMT6S8c1zqxCv5PrdODQfp87iy34/tRBSeZ2X/qX2JbMfcIFmeO0Q4k
	 cypZiaoXURi2tB8v3IkSTbhdDFznxdkTlpzla7KNV8MfvKt1YeJ62Ef07gMrRTGHhmsVU
	 q3cwkb1kADNEqR4IswcCsF3Bsz5i58cCYEqSopHoNQBI/yGNM/h6W4wYgn4tkCcJ1zJkk
	 ibzYeMzuG3Z//b89Xu+I1Eei6f9dzkUXiQEMAMcohnHgvqXz+tgmnLV8D4et8fMHczA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=h73f9aEw+lLquwUtAZ2q9x/SMIeJ6lNhk+S3JtxMcSw=;
	b=FxTmEbyuiLm5hg7EXJwTBaIIyVUDz+m8nDGllZoln15tNgakj5kLWQIrO54oCTgIt5Eh
	 jXJukP3DF0aTkqKwoCkD99v7N9V7okD7VpNR4Se7xqeGzplG2YQgBmJ3qsO8lO/FOJmOY
	 H0LetF7GZ+GwA1A+vt6KyWDVx3fg9YmozEZUTFDjgjoy8OUXI1ytqV/MS5+HEmUT89BMN
	 Ndyg3b5FCEoWBo/LDgDmxe95DB54/7yILBqgvljl3sIjEv5vFju43v2SuExh93e7FE7LT
	 2v7p+odbJ/pRpbweUFnLWjctMpQgBEiHv3sQp9kaQqMIBIMue7GfCpVfX0dILabPPiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=tomeuvizoso.net;
	spf=pass smtp.mailfrom=tomeuvizoso.net;
	dkim=pass header.d=tomeuvizoso.net header.i=@tomeuvizoso.net header.a=rsa-sha256 header.s=google header.b=a+7zC84K;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D8A4606A322
	for <imx@lists.linux.dev>; Fri,  4 Dec 2026 15:58:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D8A4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso.net header.i=@tomeuvizoso.net header.a=rsa-sha256 header.s=google header.b=a+7zC84K
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55e18e70eb3so16288121cf.2
        for <imx@lists.linux.dev>; Fri, 04 Dec 2026 07:58:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796399897; cv=none;
        d=google.com; s=arc-20260327;
        b=SJ9PVowXg012v4fzGPKWLovd1Aw5PP7DNKViecEIxx0OoOMC2a2aadRReIm/2MNY5m
         ompKw4u+J5wITj69qOnweQgt4SqiMVodB1r+wwtrrLN8gG74A70IU/dltadXa+wRiXSZ
         vMaQ1lJ7PXVmv7z3Y7vkltG56CbuvHH4VGJnJW1roEbPP18tvBSzJkCCNXb1fXvYKxCL
         +igZovEG/KKRc1gYy7tUaFkEk65406LnlM1RM2NZvM7YcCTRmQ7OI3a5QsVqabroPnfl
         jzZRwk8i5HKS6GSfqrxPAYoSweyd3BDO3pDJVv6ezlSTcE4sAr0FWGwEQlSK3UWK4KH3
         bXEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=h73f9aEw+lLquwUtAZ2q9x/SMIeJ6lNhk+S3JtxMcSw=;
        fh=gfpFrEuSF/yQ5NcZcTXGMhR1qMfi048+x2UW3+uieuM=;
        b=CkRKJZWmIyh6nTsXP53b+h143H7Xa+zk/IdN74rOpMWx8uVmbnSg8mW6zYnnZnmGWK
         dU+BCOaOuKFrBApqXjpqerrbbvt+NpdU5dmLDkwSdCJW0kXA9tPuYS6goGrfgN3QnMZd
         0NT9k1EtZ4ATrnlXRElyBg1wBX9bzhpg0ujyg95zvqSn1cuHBMISf/qg0rt5tOPlmDuf
         PGYAa+ouuwjUKblV9ZsNtSa0SId8uif1w2rzaIg06EeK0SboX6ZoE2Ik9DiU/pEIq0WQ
         RJ6wIvHZJRDburAsOB1agMsh5Cx8XUftiHQiCaitj9W0MXrB+XtSDL8OiWKPIMGJMWEL
         tm4g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso.net; s=google; t=1796399897; x=1797004697; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=h73f9aEw+lLquwUtAZ2q9x/SMIeJ6lNhk+S3JtxMcSw=;
        b=a+7zC84KeHBciJMXM/TCRMObRn5Dqe3ZTAiI3BEii4RrBkP0wW8Agp/Al8c2pHXktJ
         FlZTNqyYknjEB40act932uKfunRSq8zMNzjylkXZ+Y3gAJrtsV4BamyVjOOahZmIlmYO
         CeHJqnwQT08LYZ//U/jzHg5IIqdSgrsgOljaGd7iN78Q4CQUxuRwBDgvlfxKfdPDcExl
         4MOdD/Ae/2+YTWBUUTqOfTh+O0+/N3HCIXpVxy7R8UGmhUPtogj2fA3NbXzzdPHICF31
         wpAPRGOh14TrPRg7+B34lOUSCf6Vg8iFdNUUUUxAdD4CXQMis67ROWU7CxwTLP8Y+bre
         5wjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399897; x=1797004697;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h73f9aEw+lLquwUtAZ2q9x/SMIeJ6lNhk+S3JtxMcSw=;
        b=dSzfbM9HaUBXsrrW/WHDt9nRHcwMczAc9E7ZFGz3Y1BEhNxq3/wJ0T/2hKc75lbmt2
         nrTfimwU3IFMm0AertDAL6RSbd5+GDVAx5jRlPwVl6KMzhNuFIl+Zd93LDsuss73xeKj
         4kVQYiAdi/c0tWIPdzdeWwVRVtkzPl/u+SLhg1Woc0HoOY9AHUsH5oYPhvJJbf9aR0xx
         1Pe5xhX/90C+/rL0XvotBCK9WMrjei5r4xb+wEx+OyIOjx0IeG2ZscoI/tEL6L4DxjdV
         xkkndOsL8Tj4uj5kgbNghMsIFIhynb1bymyRz+51f33Ys20eJLrN6wfBI5spW/qNJzoN
         QdwQ==
X-Forwarded-Encrypted: i=1; AL+hErEPmMIfGNaepqJc9gRXwaJK2L9j3aJb7rQr+PWrZnK7KqqPf2yx90hfIC+sQG6cdGkZBQQ=@lists.linux.dev
X-Gm-Message-State: APuU4Z+oE9mzjqh5fgFPb+uQKEjSgKYn5bIPr0yi16QY65UAnYaziQ0J
	g5Xdqld9IWWK92nQLbVjVoKzXMoRS+YruIFEMQMt8NsBHaGhdrfG5UoRsDWZy/MRpmQOIzsgYvA
	zfVaPA90SUG5799EJn9ABhh07cPfn+AmMvAIPZhGFqTkkL9/DB5nShRARk3aI
X-Gm-Gg: AZFdTZf0WX5mvkMt8oAMHSCHyZB7FTpb1DQZKfP4stCQGq6XT7mW/e6eQoGnCJbFRE/
	BB4St1tn9YORgN5qqMsq+p8caDqGWdMGE8u7HKJDwUnhT3I0OSx+UfMoO/rXGXv3+4W3TLZJop0
	X+bd3abr6zl1e2L+fJ1oE0/vcWU/QCr0obBglz5HnI4KV919CQTehcZoP/fnl7qvZHJJ28lvHtd
	gIbmCo9hibFa6t5Xiuf+bW+mgFdjDZy5iOgloctLpINfrIpij/N+twAfiosVuFYyw4Rz1JAWT5K
	uileu64rF0YxchV8JX/X09ym0jAPvfcDbOnAeXtjzwjtZntT8B4EMQNQ0NcaRvv4BxB8sJZBhQ1
	IoSkGC/gWA5kVsY70Y8LuXg+JfawGSl5SdX5JY9Gj9aoXHsWh+XKkd+1mxFrmnnPaQ5pTcqjSQn
	eudo3AAeXH0HS4G2bPza4=
X-Received: by 2002:a05:620a:2b8f:b0:93f:365b:42bc with SMTP id
 af79cd13be357-94a82809139mr350989885a.52.1796399897218; Fri, 04 Dec 2026
 07:58:17 -0800 (PST)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261204133116.22874-1-tanaselorena3@gmail.com>
In-Reply-To: <20261204133116.22874-1-tanaselorena3@gmail.com>
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Fri, 4 Dec 2026 16:58:05 +0100
X-Gm-Features: Aa3M54o1fTYB8sTwoUSkHsnZWyWatqCl0JZA3jlPmtjr-Xc3J7nOfS8MPqEp8xs
Message-ID: <CAPsqS2SmDa4Ps5AqkMyJUZi8HYn-vrxUA93M50cYb3REq-1j=w@mail.gmail.com>
Subject: Re: [RFC PATCH] arm64: defconfig: Enable Arm Ethos-U NPU driver
To: Lorena Tanase <tanaselorena3@gmail.com>
Cc: bjorn.andersson@oss.qualcomm.com, dmitry.baryshkov@oss.qualcomm.com, 
	konrad.dybcio@oss.qualcomm.com, linusw@kernel.org, arnd@arndb.de, 
	luca.weiss@fairphone.com, ebiggers@kernel.org, michal.simek@amd.com, 
	sven@kernel.org, linux-kernel@vger.kernel.org, imx@lists.linux.dev, 
	Frank.li@nxp.com, daniel.baluta@nxp.com, linux-arm-kernel@lists.infradead.org, 
	Rob Herring <robh@kernel.org>, dri-devel <dri-devel@lists.freedesktop.org>, 
	s.hauer@pengutronix.de, kernel@pengutronix.de, festevam@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Lorena,

[added i.MX and Ethos-U maintainers to CC]

On Fri, Dec 4, 2026 at 2:31=E2=80=AFPM Lorena Tanase <tanaselorena3@gmail.c=
om> wrote:
>
> Enable the DRM accel framework and the Arm Ethos-U65/U85 NPU driver
> as a module, used on the NXP i.MX93 board.

Guess you mean the FRDM i.MX 93 board? Please name it in the commit
message when you resend.

> Signed-off-by: Lorena Tanase <tanaselorena3@gmail.com>

Thank you. I think you can drop the RFC tag.

This will make it easier to test the driver, especially in DRM CI and
Mesa CI, which use this defconfig.

Acked-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>

Regards,

Tomeu

> ---
>  arch/arm64/configs/defconfig | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
> index 331ff5827dd6..0565af5624e4 100644
> --- a/arch/arm64/configs/defconfig
> +++ b/arch/arm64/configs/defconfig
> @@ -1089,6 +1089,8 @@ CONFIG_BACKLIGHT_GPIO=3Dm
>  CONFIG_LOGO=3Dy
>  # CONFIG_LOGO_LINUX_MONO is not set
>  # CONFIG_LOGO_LINUX_VGA16 is not set
> +CONFIG_DRM_ACCEL=3Dy
> +CONFIG_DRM_ACCEL_ARM_ETHOSU=3Dm
>  CONFIG_SOUND=3Dm
>  CONFIG_SND=3Dm
>  CONFIG_SND_ALOOP=3Dm
> --
> 2.43.0
>
