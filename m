Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797084553;
	b=N3gyoIoqyayZkWji7QczazvJ/Q1kLYtiEOre+9uCweE9qGhOh4hPJCubISoznhvNJkRy
	 mkmgd974y/FhL3UGzZgyQenfBFKmV5+J6nbR8652nOMqOPAwqnZEu62qftec09rBaZ9y7
	 +tcZUVO5rDA4qcSY0oWpNAZ0OQaaZEcUjPQ4+uuJMcbtyIl8D1OimsqQ+laxivANxcpFa
	 Ueqz8+0Fah8rukhsOysCS47GcDCs1s/ESibrWuhC99H4QWgPGpbHAPkNY346EcUo191Wf
	 F7/dB0UZNqbWdMXgaLA5QlIR+GMiFIDDwJMMqdXPllcYT+YIw7zJmctPG/5JWETxqjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797084553;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PG9wuaxBRgee/8ndpi+HQF6Dx6l75dnr8hsVUlml9dU=;
	b=J4XYK8nDKja9NywxSlpvuFLeODQZBFIcMuWZCL58kWmsn/+HwL1KN5SxO8sbgeFCGyk/
	 vvMGz9AE+96uTMyFoCNy0N90RUwRZlgr9xOpL8qg7HVto46BivMJsAy5ilFoKnCRTeAQ9
	 DyffFgZnggc//uU1R440N9rrt8WNYMexB5fuCOflEYWJmeI/RRtr2cYOVPNsGQUYXHyHp
	 SQ+cI0MHtc8+VOlHXeH6/HS/An5vKZqaoC3haUaPaX7NFoZzcRrvxOvP9cJsTc0XPbVQB
	 uU/0C7ghY4JIII3GqGoeRto2BD599iBod2EkBuAxZP057NcH2iqy2jMxbdYGNyXFE1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AUsaSut1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53FA7606A31A
	for <imx@lists.linux.dev>; Sat, 12 Dec 2026 14:09:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AUsaSut1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5F7C1F01562;
	Sat, 12 Dec 2026 14:09:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797084553;
	bh=PG9wuaxBRgee/8ndpi+HQF6Dx6l75dnr8hsVUlml9dU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AUsaSut1HTl+qJJXvGkhoXiNYppxBoDXzy5oEwcm862EcmSXHksTcIbcksgQqlED/
	 jspJAaJy9wMY7fAHFHLMxbJVTqxoUmdRYILStfZ0Tf87nU09ulwjH1VYOd8jlAaemj
	 Nfuro+pEk4Dw7bbZXD7eyaPdKA3nSPA1bQ5hcxUyWq2ih9V5ckrz3aWYtnbFzzNwDg
	 MvVSVgCMdc2o8diLfojhrVVuWDDVKnlUNiv6IXfDg+0kaStT8cDnjZYi7q9tyKpl1z
	 mYLPtSHZsCk6e0DNSotIkpTtFUkPyNe8fOg3Zx8SVSK6uBI4Bu196ppirDX/daLDwN
	 uVMIE+WNEnIIg==
Message-ID: <sashiko-outbox-265635@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] iio: adc: vf610: initialize completion before
 request_irq()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261212-b188-v2-v2-1-93da167e98b3@stu.pku.edu.cn>
References: <20261212034932.2884411-1-yuanfuxie@stu.pku.edu.cn>
 <20261212-b188-v2-v2-1-93da167e98b3@stu.pku.edu.cn>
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
Date: Sat, 12 Dec 2026 14:09:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] iio: adc: vf610: reinit_completion() in
  vf610_adc_calibration() races with ISR
--

commit 985b91dcaf9e2d773678eec7ae75d9452277f3d4
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

iio: adc: vf610: initialize completion before request_irq()

This commit moves init_completion(&info->completion) before
devm_request_irq() in vf610_adc_probe() and adds
reinit_completion(&info->completion) in vf610_adc_calibration() before
enabling the calibration interrupt.

> diff --git a/drivers/iio/adc/vf610_adc.c b/drivers/iio/adc/vf610_adc.c
> index bcbeb482e7142..ce22e00df2445 100644
> --- a/drivers/iio/adc/vf610_adc.c
> +++ b/drivers/iio/adc/vf610_adc.c
> @@ -302,6 +302,8 @@ static void vf610_adc_calibration(struct vf610_adc *i=
nfo)
>  	if (!info->adc_feature.calibration)
>  		return;
> =20
> +	reinit_completion(&info->completion);
> +
>  	/* enable calibration interrupt */
>  	hc_cfg =3D VF610_ADC_AIEN | VF610_ADC_CONV_DISABLE;
>  	writel(hc_cfg, info->regs + VF610_REG_ADC_HC0);

[Severity: Medium]
Can reinit_completion(&info->completion) race with an already-active
vf610_adc_isr()?

Nothing in vf610_adc_probe() or vf610_adc_hw_init() quiesces
VF610_REG_ADC_HC0 or synchronizes the interrupt before calibration.
reinit_completion() does an unlocked write to info->completion.done,
racing with complete() in vf610_adc_isr() updating it under x->wait.lock.

Even without overlapping on done, an in-flight or pre-existing interrupt
can still complete info->completion right after reinit_completion():

CPU0                              CPU1
vf610_adc_calibration()
  reinit_completion(&info->completion)
                                  vf610_adc_isr()
                                    complete(&info->completion)
  writel(hc_cfg, ... + VF610_REG_ADC_HC0)
  writel(adc_gc | VF610_ADC_CAL, ...)
  wait_for_completion_timeout(...)  <-- returns early on stale completion
vf610_adc_hw_init()
  vf610_adc_cfg_set()             <-- writes VF610_REG_ADC_CFG during cal

wait_for_completion_timeout() then consumes the stale completion before
calibration finishes, so vf610_adc_calibration() reads VF610_REG_ADC_GS
early and vf610_adc_hw_init() immediately calls vf610_adc_cfg_set(),
modifying VF610_REG_ADC_CFG while hardware calibration is still running.

Quiescing VF610_REG_ADC_HC0 (writing VF610_ADC_CONV_DISABLE with
VF610_ADC_AIEN cleared) before requesting the interrupt, or before
synchronize_irq() and reinit_completion(), would close both the data race
and the stale-completion window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-b188-v2-v2=
-1-93da167e98b3@stu.pku.edu.cn?part=3D1
