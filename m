Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798791319;
	b=uAthkdbDKGMtr2+rg2Fh/bmqwkOP2slhX3GVf7GNNEZ4SpeE5vGxdrgEtdG2EtgQh19W
	 hlOTofG4J3sXqzqno7raoK/XPJSeziZlLbUITogn7oIgJUpS/akmAlPxcLPH3ZudZyrBa
	 XNEpMRAcQ5y3QwrH/WQc7jOT73hNnn90Xv/MboX9osFnMLBpPx2Zf9Sda1hvFae1BdObb
	 TlwzID1z8Nyro0VBqwHHcS58MLRQV3Xi99CFwYglWy1udALj8Dd/s7Sght722M1VRdHAm
	 MCWC6lTAt6Fuv/0l4kFI66FDhVlusxSXmKKXZ2sHHVl5GPkfMgXohKR1WCvmOvVKBEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798791319;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wDeyZldigQuRWMUV5AMN9Km71jmATcbHiBop1/pHPZw=;
	b=3CSriEyszhjXwWfWPsuMpCRlz33OlEq1ik98puxxpVTF8zVo0xJL0qZNti4PLHhMPbED
	 IsarAn48rN7dM1iTJEmlB97YmqKZE50QKzSZNufWxcMv5Xuo1mxID+d3/8QXJJfnQswTU
	 xTm/GLP6M7G5lmqlWjn3aMGe9Yo1IFE03ScC3il9ZXvkUYBCJvWu9EKtujAaWR73SFhaf
	 JL6xzXUiJBAMKR9mpOiUXfhujaOIkIdFt/1w6DZTOVc8hST7Al35J19DPzdV5mF4XPDaO
	 eNlcs6Vb4bHRp3n1ApP39jtDZpYRKKFbOAhbpINN8QNC3S+kX0P5VqeEGsY1FOhTO8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XHP9UKrj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34BC1606A31F
	for <imx@lists.linux.dev>; Fri,  1 Jan 2027 08:15:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XHP9UKrj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2AA61F000C4;
	Fri,  1 Jan 2027 08:15:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798791319;
	bh=wDeyZldigQuRWMUV5AMN9Km71jmATcbHiBop1/pHPZw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XHP9UKrjK29p5dxc8BrfV95nCj5ul8l/zkQq6Wr+E9PyqeTZw6f0TYVlKCJVnewqM
	 sEBrNk6hcDjqxp4TrnxJhBfnJnZ7FG7EHbjC5zkz2qrxA9Wo51EmYPTJNgy1bhQ5q6
	 oUPJYjk/QkArU0/Fjgtgnk0ZnyfywY9hYJ2INQ8PHuVRWbD4OuzN6G4x/ez6j8oKyF
	 5CRcABhD+kttWQEUQitwl7sSSDAettIHxswHaGiftbnES8vl4bNfypLt8kmu0QgydE
	 AJHfez5+/xbYWj0wQLcjdsqyuMkPrnntp3nCGkQI7ZKHpW72GOS0KZchnXI2JvzDro
	 5YHXrhRLMH7ng==
Message-ID: <sashiko-outbox-294559@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] iio: adc: imx93: handle runtime resume errors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiawen Liu" <liu1298662399@gmail.com>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20270101074555.110-2-liu1298662399@gmail.com>
References: <20270101074555.110-1-liu1298662399@gmail.com>
 <20270101074555.110-2-liu1298662399@gmail.com>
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
Date: Fri, 01 Jan 2027 08:15:18 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] iio: adc: imx93: imx93_adc_remove() leaks clock and vref when
  resume fails
- [Medium] iio: adc: imx93: probe error path double-disables clock/vref
  after autosuspend
--

commit 8763d09fbe4a504655fcfc7fdf07f7b54a7b6a3a
Author: Jiawen Liu <liu1298662399@gmail.com>

iio: adc: imx93: handle runtime resume errors

This commit enables runtime PM before iio_device_register() in
imx93_adc_probe(), aborts raw reads when pm_runtime_resume_and_get() fails,
and skips powered-resource teardown in imx93_adc_remove() when resume fails.

> diff --git a/drivers/iio/adc/imx93_adc.c b/drivers/iio/adc/imx93_adc.c
> index 1ced0c59609c1..e231da42129e2 100644
> --- a/drivers/iio/adc/imx93_adc.c
> +++ b/drivers/iio/adc/imx93_adc.c

[ ... ]

> @@ -379,20 +383,25 @@ static int imx93_adc_probe(struct platform_device *=
pdev)
> =20
>  	imx93_adc_config_ad_clk(adc);
> =20
> +	ret =3D pm_runtime_set_active(dev);
> +	if (ret)
> +		goto error_adc_power_down;
> +	pm_active =3D true;
> +	pm_runtime_set_autosuspend_delay(dev, 50);
> +	pm_runtime_use_autosuspend(dev);
> +	pm_runtime_enable(dev);
> +
>  	ret =3D iio_device_register(indio_dev);
>  	if (ret) {
>  		dev_err_probe(dev, ret,
>  			      "Failed to register this iio device.\n");
> -		goto error_adc_power_down;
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
>  error_adc_power_down:
>  	imx93_adc_power_down(adc);
>  error_free_adc_irq:
> @@ -401,6 +410,8 @@ static int imx93_adc_probe(struct platform_device *pd=
ev)
>  	clk_disable_unprepare(adc->ipg_clk);
>  error_regulator_disable:
>  	regulator_disable(adc->vref);
> +	if (pm_active)
> +		pm_runtime_set_suspended(dev);
> =20
>  	return ret;
>  }

[Severity: Medium]
Can error_pm_disable double-disable adc->ipg_clk and adc->vref if the device
autosuspends while iio_device_register() fails?

pm_runtime_enable(dev) runs with usage_count at zero, and device_add() insi=
de
iio_device_register() publishes the IIO sysfs attributes before later
fallible steps such as bus_add_device():

CPU0                              CPU1
imx93_adc_probe()
  pm_runtime_enable(dev)
  iio_device_register()
    device_add_attrs()
                                  imx93_adc_read_raw()
                                    pm_runtime_resume_and_get(dev)
                                    pm_runtime_put_sync_autosuspend(dev)
    bus_add_device() -> error
                                  /* 50 ms autosuspend timer */
                                  imx93_adc_runtime_suspend()
  pm_runtime_disable(dev)
  imx93_adc_power_down(adc)       <-- unclocked MMIO, double disable

Once imx93_adc_runtime_suspend() has run, error_pm_disable falls through in=
to
unclocked register accesses in imx93_adc_power_down() and unbalanced disabl=
es
of adc->ipg_clk and adc->vref.  Holding pm_runtime_get_noresume(dev) across
iio_device_register() (or checking !pm_runtime_status_suspended(dev) after
pm_runtime_disable(dev)) would prevent this.

> @@ -410,18 +421,25 @@ static void imx93_adc_remove(struct platform_device=
 *pdev)
>  	struct iio_dev *indio_dev =3D platform_get_drvdata(pdev);
>  	struct imx93_adc *adc =3D iio_priv(indio_dev);
>  	struct device *dev =3D adc->dev;
> +	int ret;
> =20
>  	/* adc power down need clock on */
> -	pm_runtime_get_sync(dev);
> +	ret =3D pm_runtime_resume_and_get(dev);
> +	if (ret < 0)
> +		dev_warn(dev, "Failed to resume ADC for removal: %d\n", ret);
> =20
>  	pm_runtime_disable(dev);
> -	pm_runtime_put_noidle(dev);
> +	if (ret >=3D 0)
> +		pm_runtime_put_noidle(dev);
> =20
>  	iio_device_unregister(indio_dev);
> -	imx93_adc_power_down(adc);
> +	if (ret >=3D 0)
> +		imx93_adc_power_down(adc);
>  	free_irq(adc->irq, adc);
> -	clk_disable_unprepare(adc->ipg_clk);
> -	regulator_disable(adc->vref);
> +	if (ret >=3D 0) {
> +		clk_disable_unprepare(adc->ipg_clk);
> +		regulator_disable(adc->vref);
> +	}
>  }

[Severity: Medium]
Can gating teardown on ret >=3D 0 leave the ADC powered on and leak adc->ip=
g_clk
and adc->vref?

Because iio_device_unregister() runs after pm_runtime_disable() and a failed
resume leaves runtime PM enabled, a concurrent reader can resume the device
between pm_runtime_resume_and_get() and pm_runtime_disable():

CPU0                              CPU1
imx93_adc_remove()
  pm_runtime_resume_and_get(dev)
    -> transient error (ret < 0)
                                  imx93_adc_read_raw()
                                    pm_runtime_resume_and_get(dev) -> 0
  pm_runtime_disable(dev)
                                    pm_runtime_put_sync_autosuspend(dev)
  iio_device_unregister()
  if (ret >=3D 0)                   <-- false: skips teardown while active

The ADC then stays active, the clock and regulator enable counts leak, and
_regulator_put() triggers WARN_ON(regulator->enable_count) on unbind.
Calling iio_device_unregister(indio_dev) first, then pm_runtime_disable(dev=
),
and gating the teardown on !pm_runtime_status_suspended(dev) avoids both th=
is
race and waking an already-suspended ADC just to power it back down.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101074555.110-=
1-liu1298662399@gmail.com?part=3D1
