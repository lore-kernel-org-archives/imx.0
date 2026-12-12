Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797047856;
	b=Emdus6uhsbBszqS/0NLKxTVXu0nyTpRK5FVWQD3FVlvF5zvQ0FMp4KpurICQ62/CEfl/
	 FxQvBKeRgQO+yqkSXKqRkWswHjWnaIYa6tcs/J3WFlbk5AM1wX6dWmEPUfmuVn0nL1nRc
	 jNnEWiJ4HXre/cuzQQB0OxmMi2dQ0yxLOMJW1IQMTRS+fN9TO+SNqceQz37AbLbso1ou+
	 LEoSsjuE2lTzlhaMFz5gUBnPyAuPQae12hqtAHHv4v+GysSodc2ajDvtQ/BnM9ZWKN57Q
	 /eHTUcGi/6McrhAIRdNY/BQ4tfut12TogXTOuBDTyoKUDNBrKv+GVHbmYor3SV0VOSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047856;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Q2ev34i6e1t5w5+aOauC1Rg+nlX5UpkDvATL8egllMA=;
	b=2kSN1Sz1u/MN7+OkZpAIcqWR2+Wq8tIDL7K3JB8+5GUdayQceesZsjO/O0M+NyK91q8O
	 QlcU09Q15kZRq8gKyJjqRWioxcfhbXHWfpYoqZgI2CkPyVOn8R6LxiX1mgXrakNar1Zwp
	 5TeHaAkxBQH4a/nwScnPmMMMsesZVy5y5QzhrsKUzAH/nmsv+frUgYL3hgwJQhtZlEj/D
	 iNC/GTwt1a6CuHoWSaqd+LFD/VZYuLBEkQzTWTZSKn907dZ0QxZdUsIEnSkld3tqZMjr/
	 cNNPhNoQuwlXbB75SOLP15qU4Z4u+Bvg+GiXUN390jS8EnNUXak792EpMVJA23sRPFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LvLtGxOx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A213C606A31A
	for <imx@lists.linux.dev>; Sat, 12 Dec 2026 03:57:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LvLtGxOx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 300E41F00936;
	Sat, 12 Dec 2026 03:57:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797047856;
	bh=Q2ev34i6e1t5w5+aOauC1Rg+nlX5UpkDvATL8egllMA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LvLtGxOx9CsqzlqwCjwj0iPoPlD75WzhEe7xiL5waJ1UEP7qoX0/cIseuhZGxeSfK
	 J4mNseZpNZbj2cezYKpvAMh0QEXU3KL3QgjPnSctz9Ai7Ez6+17uJhy4NgfMTRBv3W
	 XoY4ct/XjiR/EjjqfRSZnUaHNnWrJPQiKXpcGAmxz6B5rDu9AriJnqhXDodkfsBCbk
	 QCJ+qJkvXmFLNH4b4FepVCtyE58q1s8YGBUxBFw4+YqV5IpPlh+XyRs8K06k/ETJeZ
	 KMuxfQEWg9sVtsxiKI8mxoC2yDos1qJueWQ1IB1zLOe58aXLyqXy8DnX5DFqydzNQY
	 R6Tc9xG5/pngA==
Message-ID: <sashiko-outbox-264970@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] iio: adc: vf610: initialize completion before
 request_irq()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261212034932.2884411-1-yuanfuxie@stu.pku.edu.cn>
References: <20261212034932.2884411-1-yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 03:57:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] iio: adc: vf610: missing reinit_completion() in
  vf610_adc_calibration()
--

commit 1936959e8ee5d5c77ac045efd78be4d864ea5997
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

iio: adc: vf610: initialize completion before request_irq()

This commit moves init_completion(&info->completion) ahead of
devm_request_irq() in vf610_adc_probe() so that an early interrupt cannot
call complete() on an uninitialized completion.

> diff --git a/drivers/iio/adc/vf610_adc.c b/drivers/iio/adc/vf610_adc.c
> index bcbeb482e7142..46599f8f179f9 100644
> --- a/drivers/iio/adc/vf610_adc.c
> +++ b/drivers/iio/adc/vf610_adc.c
> @@ -846,6 +846,8 @@ static int vf610_adc_probe(struct platform_device *pd=
ev)
>  	if (irq < 0)
>  		return irq;
> =20
> +	init_completion(&info->completion);
> +
>  	ret =3D devm_request_irq(info->dev, irq,
>  				vf610_adc_isr, 0,
>  				dev_name(&pdev->dev), indio_dev);
> @@ -877,8 +879,6 @@ static int vf610_adc_probe(struct platform_device *pd=
ev)
> =20
>  	platform_set_drvdata(pdev, indio_dev);
> =20
> -	init_completion(&info->completion);
> -
>  	indio_dev->name =3D dev_name(&pdev->dev);
>  	indio_dev->info =3D &vf610_adc_iio_info;
>  	indio_dev->modes =3D INDIO_DIRECT_MODE;

[Severity: Medium]
Can an early interrupt now leave info->completion signalled and cause
vf610_adc_calibration() to return before calibration finishes?

With init_completion() moved before devm_request_irq(), an early IRQ with
VF610_ADC_HS_COCO0 set calls complete(&info->completion) in
vf610_adc_isr().  Later, vf610_adc_hw_init() calls vf610_adc_calibration(),
which does not call reinit_completion(&info->completion).

wait_for_completion_timeout() then consumes the stale completion and
returns immediately, so vf610_adc_calibration() checks VF610_REG_ADC_GS
prematurely and vf610_adc_hw_init() overwrites VF610_REG_ADC_CFG via
vf610_adc_cfg_set() while calibration is still running.

Calling reinit_completion(&info->completion) in vf610_adc_calibration()
before starting calibration avoids consuming a stale completion.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212034932.2884=
411-1-yuanfuxie@stu.pku.edu.cn?part=3D1
