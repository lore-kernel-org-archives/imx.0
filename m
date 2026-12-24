Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798132780;
	b=AVlwcsTK2cZ5LZrVA2JT1B/oKi4XTKalnoEKNzKALVjgBRvPwWKf5LAGrxAvrgyFSYVs
	 A4PrdccnacisF26YCdTIvBntKrETB+MAPnPOgb/h4/MBGTAv0t8Zn8Dm4lmGZe5aaZeqt
	 YpX2x5VznR27nz8s3KAfbyXQoOsvJU7VWjgQqkrS7Gk5qVtSnOcP/rPdd0lzND7yZBGwB
	 5ucLtu4+aAlfVzrSm+E0Dlf9oPON2eG2L8shLom+pDPnteq/Lx6C5MJO3pRqVCMSu/y2v
	 jg12xRliDS8jwhFW4veHVAv8p9YCvi0eRxKDBkAERA2UNSYoG09G/TiA6Mbz1JBc3GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798132780;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=drF41dfGkCxRldJOV8gibBSDAQQdRsPi1FXF8/dj2nU=;
	b=5TdDjMBzG+IgwBnoHOpfJqECVYq/j6LE8leZgiWYGpJ2yYEj7UZrGQwztvHrI6k0Cs6P
	 h9pHyDR/9ulL6dmk/ogDmic+ioTbNDa8X8M3oVC3ZNiCICQ5R1oMknw2OWWD1UtLWFpYp
	 UObFD351ezBZSU95EDuciBvhIuDyFW5PS/kMAzY8B1XnpVMCFZEIPwhFd4ZXQMcDN7FLz
	 Qx+HzLvUB6RZ9/JEMf4w9MNfhnLfNZBBZ2t7XpPQ6v09HEyiCo+5j84Fdppis1jP/vPIP
	 ych7VjXcDqFXr7zids064sPzw1Pgy1Z08DWXaE6klUixnCSPjEN95bU17OoIKju8ZOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IAepOW6E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 833C7606A31A
	for <imx@lists.linux.dev>; Thu, 24 Dec 2026 17:19:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IAepOW6E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 044A31F000D9;
	Thu, 24 Dec 2026 17:19:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798132780;
	bh=drF41dfGkCxRldJOV8gibBSDAQQdRsPi1FXF8/dj2nU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IAepOW6EH6+0AFpfM7mJQhdEUbcrt5/bjFfXETgoWRc+ScKHczygOC7AmEnOGw5u2
	 f3uusW6BeEpmk43JXOJ8Eh+PoNXvWhCMV+qfBUt2PzMiJRDUCSsh5eHKc7G3yY555b
	 3WjYBqUclCjTlY0w55SOSJczO69aY/CXJ+CGQDBxaGVDoB3VY/1sk4usme1argNLrM
	 34R4rf8VyU5He3k4uPdzLv5IZFPgZFiCxUwONP8ocXCNAcBcBNedi42J+hpl383UiO
	 UYm/EwojAet/8Bof5wA5oAI9ExjcQASMKtbDLMOgdKYUU3+wXyQ0z25I/+ch2PXa0Z
	 6Q8HF+TJ42JVw==
Message-ID: <sashiko-outbox-287561@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] thermal/drivers/imx91: resume device before devm clock
 teardown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cong Nguyen" <congnt264@gmail.com>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261224170934.1874273-1-congnt264@gmail.com>
References: <20261224170934.1874273-1-congnt264@gmail.com>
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
Date: Thu, 24 Dec 2026 17:19:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] thermal: imx91_tmu_pm_runtime_resume() re-suspends before clock
  teardown
--

commit 1c713fe445fc0eef5f3317133dd1c64d4b4b7cfa
Author: Cong Nguyen <congnt264@gmail.com>

thermal/drivers/imx91: resume device before devm clock teardown

This commit registers a devm action right after devm_pm_runtime_enable()
to resume the i.MX91 TMU device on unbind before runtime PM is disabled
and devm clock teardown runs.

> diff --git a/drivers/thermal/imx91_thermal.c b/drivers/thermal/imx91_ther=
mal.c
> index 081e9f8128868..4f14c1b9685d4 100644
> --- a/drivers/thermal/imx91_thermal.c
> +++ b/drivers/thermal/imx91_thermal.c
> @@ -172,6 +172,18 @@ static void imx91_tmu_action_remove(void *data)
>  	imx91_tmu_enable(tmu, false);
>  }
> =20
> +static void imx91_tmu_pm_runtime_resume(void *data)
> +{
> +	struct device *dev =3D data;
> +	int ret;
> +
> +	ret =3D pm_runtime_get_sync(dev);
> +	if (ret < 0)
> +		dev_err(dev, "Failed to resume device (%pe)\n", ERR_PTR(ret));
> +
> +	pm_runtime_put_noidle(dev);
> +}

[Severity: High]
Does calling pm_runtime_put_noidle() here allow devm_pm_runtime_enable()
teardown to synchronously runtime-suspend the device again?

Because imx91_tmu_pm_runtime_resume() runs right before
pm_runtime_disable_action() on unbind, dropping usage_count back to 0
while runtime PM is still enabled lets pm_runtime_disable_action()
trigger a synchronous suspend:

  pm_runtime_disable_action()
    -> pm_runtime_dont_use_autosuspend()
      -> update_autosuspend()
        -> rpm_idle(dev, RPM_AUTO)
          -> rpm_suspend()
            -> imx91_tmu_runtime_suspend()

With no runtime_idle callback, rpm_idle() invokes rpm_suspend()
directly, so imx91_tmu_runtime_suspend() disables tmu->clk before
imx91_tmu_action_remove() writes IMX91_TMU_CTRL1 and before
devm_clk_get_enabled() disables the clock again, defeating the fix.

Also, if pm_runtime_get_sync() fails, continuing after dev_err() still
lets imx91_tmu_action_remove() and clock teardown run with tmu->clk off.

Holding the runtime PM reference across pm_runtime_disable() in a single
devm action (pm_runtime_get_sync(), pm_runtime_disable(), then
pm_runtime_put_noidle()) would prevent the re-suspend.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224170934.1874=
273-1-congnt264@gmail.com?part=3D1
