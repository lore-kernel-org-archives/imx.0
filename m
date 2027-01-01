Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798791373;
	b=OV+Bbf3MeuJyJIaHRDLqzagcakNT3/83bXkzRTvkDyKGiGT7A3ltbUHa29UBZiT9pnIz
	 utjp/Y0Cz8Ek2raEBiBLFwLAfHAJWBlLOQ5NjeIZTPu3Kn1sIVJkWUfOAaSjvsJjDjcIt
	 lgIO3E4bVj8vzGYXjIwbdwjvnBftH0PXmIrAjPiAWLi4Pq3dC1Wrrx+nevsZuPPxmjV0+
	 7uyigXTz5+yPEAY8h06navFzRiM8FDmBh0C3W5B4dwLg0HhB/wo8ai0KxrLTXK61xhAWQ
	 iIr72qjRoAHPhYeMyztH7XaoKZUd5DHyhziDjxxq3KueEn5bRN5i6W96qBMI6OPnJ5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798791373;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZXZak8Fn43I84VpAxQ+W34OHkOkc4ADd6fuctGunqBA=;
	b=Io7yE3mSVlGCWk/J8ugWpa/HDgKmuKUrmwpEshXJU2MJc2WuQ/c6P3KuY70M1DAEm6bz
	 QMP3C/RfVVFa0PXlHA5bKPx38MpZ9leLq2/+/XqoNeE+CzvUS9aqJhKimZQjqxWRaaImS
	 IusC+/yPdjCAGfygL39dvXi7hvsJd1gzkOtPf3VuCd11SQez9A7s2IrselJimncFLmZGG
	 HOmg5/SHL61SLUCbmQ5GNRqvrJfdLGYg0eSF6ers+YvB8DWXPK4KsoIFOQPHmrF/VoMZz
	 Ghm8GqArgLq9ZzVNYGv5KkHOjQdaxclkC7M5hSxWie3csJaKiWdj3RKzrtFw/nVWKyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MvW+7Njp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A05B606A31F
	for <imx@lists.linux.dev>; Fri,  1 Jan 2027 08:16:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MvW+7Njp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 197631F000CA;
	Fri,  1 Jan 2027 08:16:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798791373;
	bh=ZXZak8Fn43I84VpAxQ+W34OHkOkc4ADd6fuctGunqBA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MvW+7NjpJZgm6qHfnML0PqnWpIwx7KyhKzpGglXrRmIfn3mlsnBorVhZ1/doIVFQ7
	 vV5XlZy8tQP7Eqsu2tJtQWctxsl+HYPjvG3WZi4zkY8tIxHIIV9bEXtRI7thayPGt2
	 oNBRSPbhO+heqIS1fIwquwQ9zK+69jFXq/TofeDFMySVQaekQGKUQfYYIQWAeDnNgE
	 OJ3DI3CQlEOAO2rlcTg8yxD5niSBiX05Niub/+Vx7gh5WNih829R8u4IgwZ9SXUHNd
	 tdGbt45IIunT1H0j4NJ0XG6u+t8LuMBQAMdstiu5SC31S/BZBm68m82QGKixgg10/8
	 1lVyzKOPFD1jw==
Message-ID: <sashiko-outbox-294560@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] iio: adc: imx8qxp: handle runtime resume errors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiawen Liu" <liu1298662399@gmail.com>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20270101074555.110-3-liu1298662399@gmail.com>
References: <20270101074555.110-1-liu1298662399@gmail.com>
 <20270101074555.110-3-liu1298662399@gmail.com>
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
Date: Fri, 01 Jan 2027 08:16:12 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] iio: adc: imx8qxp: probe error path races with runtime
  autosuspend
- [Medium] iio: adc: imx8qxp: race in imx8qxp_adc_remove() can skip
  resource teardown
--

commit 8c8b6b1e6b4ded71fe1ab1af8ecc13bb7b3f8ea5
Author: Jiawen Liu <liu1298662399@gmail.com>

iio: adc: imx8qxp: handle runtime resume errors

This commit checks pm_runtime_resume_and_get() errors in the i.MX8QXP ADC
driver before register access and teardown, and moves runtime PM setup
ahead of iio_device_register().

> diff --git a/drivers/iio/adc/imx8qxp-adc.c b/drivers/iio/adc/imx8qxp-adc.c
> index d7cc9774359e3..ef4920abff460 100644
> --- a/drivers/iio/adc/imx8qxp-adc.c
> +++ b/drivers/iio/adc/imx8qxp-adc.c

[ ... ]

> @@ -375,26 +381,34 @@ static int imx8qxp_adc_probe(struct platform_device=
 *pdev)
> =20
>  	imx8qxp_adc_reset(adc);
> =20
> +	ret =3D pm_runtime_set_active(dev);
> +	if (ret)
> +		goto error_adc_disable;
> +	pm_runtime_set_autosuspend_delay(dev, 50);
> +	pm_runtime_use_autosuspend(dev);
> +	pm_runtime_enable(dev);
> +	pm_enabled =3D true;
> +
>  	ret =3D iio_device_register(indio_dev);
>  	if (ret) {
> -		imx8qxp_adc_disable(adc);
>  		dev_err(dev, "Couldn't register the device.\n");
> -		goto error_ipg_clk_disable;
> +		goto error_pm_disable;
>  	}
> =20
> -	pm_runtime_set_active(dev);
> -	pm_runtime_set_autosuspend_delay(dev, 50);
> -	pm_runtime_use_autosuspend(dev);
> -	pm_runtime_enable(dev);
> -
>  	return 0;
> =20
> +error_pm_disable:
> +	pm_runtime_disable(dev);
> +error_adc_disable:
> +	imx8qxp_adc_disable(adc);
>  error_ipg_clk_disable:
>  	clk_disable_unprepare(adc->ipg_clk);
>  error_adc_clk_disable:
>  	clk_disable_unprepare(adc->clk);
>  error_regulator_disable:
>  	regulator_disable(adc->vref);
> +	if (pm_enabled)
> +		pm_runtime_set_suspended(dev);
> =20
>  	return ret;
>  }

[Severity: Medium]
Can error_pm_disable perform unpowered MMIO access and double-disable the
clocks and adc->vref if runtime autosuspend runs before
iio_device_register() fails?

The driver core does not hold a runtime PM usage count on dev during
probe, so usage_count is zero when pm_runtime_enable(dev) runs.
__iio_device_register() publishes debugfs direct_reg_access before later
fallible steps such as sysfs and cdev registration:

CPU0                              CPU1
imx8qxp_adc_probe()
  pm_runtime_enable(dev)
  iio_device_register()
    iio_device_register_debugfs()
                                  imx8qxp_adc_reg_access()
                                    pm_runtime_resume_and_get(dev)
                                    pm_runtime_put_sync_autosuspend(dev)
                                  ... 50 ms autosuspend timer fires ...
                                  imx8qxp_adc_runtime_suspend()
                                    imx8qxp_adc_disable(adc)
                                    clk_disable_unprepare(...)
                                    regulator_disable(adc->vref)
    ... later step fails ...
error_pm_disable:
  pm_runtime_disable(dev)
  imx8qxp_adc_disable(adc)        <-- unclocked/unpowered MMIO access
  clk_disable_unprepare(...)      <-- double disable
  regulator_disable(adc->vref)    <-- double disable

pm_runtime_disable(dev) does not resume a suspended device, so falling
through into imx8qxp_adc_disable() accesses MMIO with the clocks gated and
the SCU power domain off (triggering a bus access error on i.MX8QXP) and
then disables both clocks and adc->vref a second time.

Holding pm_runtime_get_noresume(dev) across iio_device_register() (or
gating the teardown on !pm_runtime_status_suspended(dev) after
pm_runtime_disable()) would avoid this.

> @@ -404,19 +418,25 @@ static void imx8qxp_adc_remove(struct platform_devi=
ce *pdev)
>  	struct iio_dev *indio_dev =3D platform_get_drvdata(pdev);
>  	struct imx8qxp_adc *adc =3D iio_priv(indio_dev);
>  	struct device *dev =3D adc->dev;
> +	int ret;
> =20
> -	pm_runtime_get_sync(dev);
> +	ret =3D pm_runtime_resume_and_get(dev);
> +	if (ret < 0)
> +		dev_warn(dev, "Failed to resume ADC for removal: %d\n", ret);
> =20
>  	iio_device_unregister(indio_dev);
> =20
> -	imx8qxp_adc_disable(adc);
> +	if (ret >=3D 0) {
> +		imx8qxp_adc_disable(adc);
> =20
> -	clk_disable_unprepare(adc->clk);
> -	clk_disable_unprepare(adc->ipg_clk);
> -	regulator_disable(adc->vref);
> +		clk_disable_unprepare(adc->clk);
> +		clk_disable_unprepare(adc->ipg_clk);
> +		regulator_disable(adc->vref);
> +	}
> =20
>  	pm_runtime_disable(dev);
> -	pm_runtime_put_noidle(dev);
> +	if (ret >=3D 0)
> +		pm_runtime_put_noidle(dev);
>  }

[Severity: Medium]
Can imx8qxp_adc_remove() leak the clock and adc->vref enable counts if a
concurrent reader resumes the device after the initial
pm_runtime_resume_and_get() fails?

When rpm_resume() fails, it restores RPM_SUSPENDED without setting
runtime_error, so runtime PM remains enabled while iio_device_unregister()
drains concurrent sysfs and debugfs readers:

CPU0                              CPU1
imx8qxp_adc_remove()
  pm_runtime_resume_and_get(dev)
    ... transient error -> ret < 0
  iio_device_unregister(indio_dev)
                                  imx8qxp_adc_read_raw()
                                    pm_runtime_resume_and_get(dev) -> 0
                                    pm_runtime_put_sync_autosuspend(dev)
  if (ret >=3D 0)                   <-- false; skips teardown
  pm_runtime_disable(dev)         <-- cancels pending autosuspend timer

If the transient error clears, the concurrent reader leaves dev active
with a pending 50 ms autosuspend timer.  Because teardown is gated on the
stale ret from before iio_device_unregister(), imx8qxp_adc_remove() skips
disabling the ADC, clocks, and adc->vref.

pm_runtime_disable() then cancels the autosuspend timer in
__pm_runtime_barrier(), so imx8qxp_adc_runtime_suspend() never runs.
Devres teardown hits WARN_ON(regulator->enable_count) in _regulator_put()
and leaves the clocks enabled.

Unregistering the IIO device first, calling pm_runtime_disable(dev), and
running the teardown when !pm_runtime_status_suspended(dev) would close
this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101074555.110-=
1-liu1298662399@gmail.com?part=3D2
