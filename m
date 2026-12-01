Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133368;
	b=C7lfSfypFB/XKp+TrDDxM+0k26Chc0VAd+Kk5MCq6H0G2L8R0MSSP3EwMauqh1lnZ+0o
	 MEdKFNDgxt/+u+bBzWTMvKzsR0UtnbjRTGKByuPOtlnxnjLxD8lam7j5yw9hBMuO7G9Pc
	 y6jGNaWq5Ic9T6PPi+4aju3G3YQ46U1n5uQQB+Za4soGfWn1+MkOuhWnMLkYl7hxfjqqD
	 rwFGZZmb0+tazgA+NoIDDuO9YP7P8rYM/EdXWI53Rv4KsTuJCcrybINnwH+ZbIuH7VPHH
	 Gj/7ZapwL0LtjgByalIy/n0+TsTWCmPO9nKZFEZgDfc1mZnMeLNCyWteSDnOTy1v5lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133368;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=3VzO8Un3SZGsdrYQnhnZW2Nk4ExUIYRq7Q06hh6q+co=;
	b=iedLOPvEpm56A2KFcZqXRzzpkGjpOSJ5tdOTvsa5N1xhWLxMI+F0KBmHLDmTk7NgfR97
	 kKI2nV/IJQK3TdWufFQgtuW5WO6R1aoQKaAfzpyFV20dmaycGUHIlDChuKA+nXxKMY324
	 HRa0ZQy3ORJ+bBBEfcD1OMxgMiajqayDpafaj8Vyw9R7hOuv43Txa3su7GeYnQcrf23NR
	 0O6ZoQk+kVwwMccmEWZdEEZSAb0Mijnl4TRGwapXt4rQD8XAAfj9PKxtte6ECEB6omnLP
	 mCQufRLv8pQuWoOBjGFeJ7ftTg7wwMCNeU2zP0P9yOGOXzoGd62LdlFSp3hdqd56pMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E7BRsQKa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D9CB606A31A
	for <imx@lists.linux.dev>; Tue,  1 Dec 2026 13:56:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E7BRsQKa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 400571F0092C;
	Tue,  1 Dec 2026 13:56:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796133367;
	bh=3VzO8Un3SZGsdrYQnhnZW2Nk4ExUIYRq7Q06hh6q+co=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=E7BRsQKaK5ii2nj0Q1QpwU/4zEw600P5XrVvzMZ2IPYv2Eg7zPBlk2/njGmOozP+l
	 j9AG/XmvNoW/Wyn6OthNs6CKjwrSJMQhCGNddYfbtMcqO/OkvtoBsRoQQ8KkITyuHP
	 PoeK02eme8CX2FU8L4u/Qkpbsg9AtzGPwRNGUwW7xPL592qnhrbsfi5mKFtpAHjSfn
	 /Mkkkt0UHFcc/4VV7sjqVnAnM/4E+i+deWcHdphhzAja6/jG4BHfxuK2yUeQmGnb9y
	 4ad2UhG7CszM1QttMy67YsjE6T+CAxXwv0/fs6SmFm3QfDcvbpEhpCgELmcDaY+ho1
	 3oW0xvJ56H9GA==
Message-ID: <38c28f74-9653-46b1-944f-6ae5dfb6f51e@kernel.org>
Date: Tue, 1 Dec 2026 13:56:05 +0000
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] nvmem: imx-ocotp: Propagate clock setup errors from probe
To: Jiawen Liu <liu1298662399@gmail.com>,
 Srinivas Kandagatla <srini@kernel.org>, Frank Li <Frank.Li@nxp.com>,
 Sascha Hauer <s.hauer@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>, imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org
References: <179598034049.2.7027133837868788777.pattern-ext-112.17@gmail.com>
From: Srinivas Kandagatla <srini@kernel.org>
Content-Language: en-US
In-Reply-To: <179598034049.2.7027133837868788777.pattern-ext-112.17@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 11/29/26 7:25 PM, Jiawen Liu wrote:
> imx_ocotp_probe() ignores the return value of clk_prepare_enable().
> On i.MX6SL, preparing the OCOTP clock can propagate a PLL2 lock timeout
> if PLL2 is selected and the shared clock chain is unprepared. The clock
> provider can still publish the OCOTP gate if registration of the critical
> MMDC IPG gate fails to prepare that chain.
> 
> Probe then accesses the OCOTP registers without acquiring the clock,
> attempts an unmatched clk_disable_unprepare(), and can report success
> if NVMEM registration succeeds.
> 
> Return the original clock error before clearing the OCOTP status or
> registering NVMEM. On success, release the clock after clearing the
> status, before registering NVMEM.
> 
> Verified the probe and devres paths
> by source inspection, ran git diff --check and checkpatch.pl, and built
> imx-ocotp.o with Clang 19 using the ARM imx_v6_v7_defconfig.
> Runtime and hardware reproduction were not performed.
> 
> Fixes: c33c585f1b3a ("nvmem: imx-ocotp: reset error status on probe")
CC stable missing.

--srini
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
> ---
>  drivers/nvmem/imx-ocotp.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/nvmem/imx-ocotp.c b/drivers/nvmem/imx-ocotp.c
> index 55e07fd919a21..ecc085bb39e31 100644
> --- a/drivers/nvmem/imx-ocotp.c
> +++ b/drivers/nvmem/imx-ocotp.c
> @@ -598,6 +598,7 @@ static int imx_ocotp_probe(struct platform_device *pdev)
>  	struct device *dev = &pdev->dev;
>  	struct ocotp_priv *priv;
>  	struct nvmem_device *nvmem;
> +	int ret;
>  
>  	priv = devm_kzalloc_obj(dev, *priv);
>  	if (!priv)
> @@ -622,7 +623,10 @@ static int imx_ocotp_probe(struct platform_device *pdev)
>  
>  	priv->config = &imx_ocotp_nvmem_config;
>  
> -	clk_prepare_enable(priv->clk);
> +	ret = clk_prepare_enable(priv->clk);
> +	if (ret)
> +		return ret;
> +
>  	imx_ocotp_clr_err_if_set(priv);
>  	clk_disable_unprepare(priv->clk);
>  

