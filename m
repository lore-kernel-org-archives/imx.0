Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701223;
	b=lScRVelGr5CFT7MTp3EouxDa/deoM5YTeLJoVauFaNZSaO9AVdJW22JbkHdGFHqJ2pcU
	 TnBJCjKh6359xtJaOz/V/y175DCEWTksABzlY8JS6WZdUCj0z/tT+EtqdI1iVZucTtu+b
	 vqlZEcQPS62lt3Fz4gQCKAYr5aLYD7jndLA2peUFYBSkeLV9csA2g+IIrl2YSWEoVs9Nn
	 /uj/d89U38YrnH+8KT7pfsQd9OyxbXNvdO5mr5OuRX6IabuTcwpKiuFHwU/fGVVNXRlza
	 mvUYdO3Qwi2szf+OwbCDkf5eNFpfD3/xKBU+2FPr1y3MgVrXtvFmX+nmN14Fm+G284g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701223;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9RfdnlsG9pmcAcdZANV1+gzk0L/U+EK8N++AAxMFltU=;
	b=YbINEEutf8fS2gpy1ZBUokL7gtwp5V+W3rSv1KR96ocjPxiVEo6FQtbFgSIxK3nQWCP4
	 +hrjlj6Ru1VsuDF+ZFqW1gbvX7gl5gsgIkhxD9aP6E/WWguNykn7zgmJ7We10qjTFC6gH
	 5KgBhsNk1KUurNpBKTN7uQq1fT/NSfdmveY3VdaPxi72Jbw7aGsRFMczZ+j6MxRnXRNd4
	 UsAdvqvvYq+F3BejqqhgYZ46BXp6taF1F8r65KYVYaQ4I96gCCsbwtc5OHWvQQRRc8QE9
	 JaKT3xjyOeeJ6fQ5lCPG8kt1uEIuH9tkpZqwu5XtoxY/hCpcg7yM9GGrCaASMvfj4LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m4OJ6V+q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58F0F606A31D;
	Tue,  8 Dec 2026 03:40:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m4OJ6V+q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE9211F00936;
	Tue,  8 Dec 2026 03:40:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796701223;
	bh=9RfdnlsG9pmcAcdZANV1+gzk0L/U+EK8N++AAxMFltU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m4OJ6V+qzCXDYcgPlR6lspPNDJbimVmIYvs1S0SbnCbfFNBOEqzAZcDaA6GJ2GPE/
	 CSWdpNQGQu3t3MgZmDJlCP+C1WeqDJRlfIGWIhm6oMEWWYuK3ywXkOr7RLHgBdSt40
	 sLsVpSFItGpSz/ZKAjgDaScdev+mA8rxYEAHqBx04XzStM47nCw9DpXmIIDGvgr9D0
	 ubiu/jPA2LFOOOcq3mgusyTUwApmjL+pV3KHyf1w5oA43bJ5YB95ACgIES2/YOo1AG
	 GXSw+NCuD1QfiEYwu8hiDormNDVXIRCgmqHFnP8yr5Gvx5uOJiL89VggznFJeX9NM4
	 sV17cPm9hlXHQ==
Message-ID: <sashiko-outbox-255699@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 09/11] media: chips-media: wave6: Add Wave6 thermal
 cooling device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nas Chung" <nas.chung@chipsnmedia.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org, media-ci@linuxtv.org
In-Reply-To: <f3ab8eea516504ab9e527ce22ef8ba812f2ecb8a.1796632836.git.nas.chung@chipsnmedia.com>
References: <cover.1796632836.git.nas.chung@chipsnmedia.com>
 <f3ab8eea516504ab9e527ce22ef8ba812f2ecb8a.1796632836.git.nas.chung@chipsnmedia.com>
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
Date: Tue, 08 Dec 2026 03:40:22 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] media: wave6: missing state bounds check in
  wave6_vpu_cooling_set_cur_state()
- [Low] media: wave6: unconditional thermal cooling init without Kconfig
  guards
- [Low] media: wave6: incomplete cleanup on non-fatal
  wave6_vpu_cooling_init() errors
- [Low] media: wave6: unsynchronized thermal_event access in cooling
  state ops
--

commit caba4a0363b46d6bedd2bf3f6c44cc3790dd6316
Author: Nas Chung <nas.chung@chipsnmedia.com>

media: chips-media: wave6: Add Wave6 thermal cooling device

This commit adds a thermal cooling device for the Wave6 VPU using the OPP
table of the "perf" power domain, and registers it from wave6_vpu_probe().

> diff --git a/drivers/media/platform/chips-media/wave6/wave6-vpu-thermal.c=
 b/drivers/media/platform/chips-media/wave6/wave6-vpu-thermal.c
> new file mode 100644
> index 0000000000000..a952fbfdfdf7a
> --- /dev/null
> +++ b/drivers/media/platform/chips-media/wave6/wave6-vpu-thermal.c
> @@ -0,0 +1,133 @@

[ ... ]

> +static int wave6_vpu_thermal_cooling_update(struct vpu_thermal_cooling *=
thermal,
> +					    int state)
> +{
> +	unsigned int level;
> +	int ret;
> +
> +	level =3D thermal->level_table[state];

[ ... ]

> +static int wave6_vpu_cooling_get_cur_state(struct thermal_cooling_device=
 *cdev,
> +					   unsigned long *state)
> +{
> +	struct vpu_thermal_cooling *thermal =3D cdev->devdata;
> +
> +	*state =3D thermal->thermal_event;
> +
> +	return 0;
> +}
> +
> +static int wave6_vpu_cooling_set_cur_state(struct thermal_cooling_device=
 *cdev,
> +					   unsigned long state)
> +{
> +	struct vpu_thermal_cooling *thermal =3D cdev->devdata;
> +	int ret;
> +
> +	ret =3D wave6_vpu_thermal_cooling_update(thermal, state);

[Severity: Medium]
Can this read out of bounds on thermal->level_table?

wave6_vpu_cooling_set_cur_state() passes state straight to
wave6_vpu_thermal_cooling_update(), which narrows it to int and indexes
thermal->level_table[state] without checking state > thermal->thermal_max.

The thermal core does not clamp state on every path.  With the fair_share
governor, fair_share_throttle() computes instance->target without clamping
to cdev->max_state, and a large or negative weight from weight_store() can
wrap its 32-bit divisor.

That target reaches set_cur_state() via thermal_cdev_update_nocheck() ->
thermal_cdev_set_cur_state(), where an out-of-range or negative index can
oops or pass a bogus performance level to
dev_pm_genpd_set_performance_state().

Checking state > thermal->thermal_max (returning -EINVAL) and taking
unsigned long state in wave6_vpu_thermal_cooling_update() would prevent
this.

> +	if (ret)
> +		return ret;
> +
> +	thermal->thermal_event =3D state;
> +
> +	return 0;
> +}

[Severity: Low]
Is there a data race on thermal->thermal_event between
wave6_vpu_cooling_set_cur_state() and wave6_vpu_cooling_get_cur_state()?

The thermal core holds cdev->lock when calling set_cur_state(), but
cur_state_show() calls get_cur_state() without cdev->lock:

CPU0                                CPU1
cur_state_store()                   cur_state_show()
  guard(cooling_dev)(cdev)
  wave6_vpu_cooling_set_cur_state()   wave6_vpu_cooling_get_cur_state()
    thermal->thermal_event =3D state;     *state =3D thermal->thermal_event;
                                          <-- data race

Both plain accesses are unmarked, which KCSAN will flag as a data race.
Using READ_ONCE()/WRITE_ONCE() (or a mutex) would serialize the access.

[ ... ]

> +	thermal->level_table =3D devm_kcalloc(dev, num_opps,
> +					    sizeof(*thermal->level_table),
> +					    GFP_KERNEL);
> +	if (!thermal->level_table)
> +		return -ENOMEM;

[ ... ]

> +	if (!thermal->thermal_max)
> +		return -EINVAL;
> +
> +	thermal->thermal_event =3D 0;
> +	thermal->cooling =3D devm_thermal_of_child_cooling_device_register(dev,
> +									 dev->of_node,
> +									 dev_name(thermal->dev),
> +									 thermal,
> +									 &wave6_cooling_ops);
> +	if (IS_ERR(thermal->cooling))
> +		return dev_err_probe(dev, PTR_ERR(thermal->cooling),
> +				     "register cooling device failed\n");

[Severity: Low]
Should these error paths free thermal->level_table and clear partial state?

Because wave6_vpu_probe() ignores errors from wave6_vpu_cooling_init() and
keeps the device bound, devres will not reclaim thermal->level_table until
driver unbind unless it is freed with devm_kfree() here.

Leaving the error return as-is also stores an ERR_PTR in thermal->cooling
alongside a populated thermal->thermal_max.  In addition, dev_err_probe()
is intended for errors propagated out of probe(), and wave6_vpu_probe()
already logs a second dev_err() on failure.

[ ... ]

> diff --git a/drivers/media/platform/chips-media/wave6/wave6-vpu.c b/drive=
rs/media/platform/chips-media/wave6/wave6-vpu.c
> index 42b14772bcb49..7666e8dfa12d7 100644
> --- a/drivers/media/platform/chips-media/wave6/wave6-vpu.c
> +++ b/drivers/media/platform/chips-media/wave6/wave6-vpu.c

[ ... ]

> @@ -691,6 +706,13 @@ static int wave6_vpu_probe(struct platform_device *p=
dev)
>  		}
>  	}
> =20
> +	vpu->thermal.dev =3D wave6_vpu_get_performance_dev(vpu);
> +	if (vpu->thermal.dev) {
> +		ret =3D wave6_vpu_cooling_init(vpu->dev, &vpu->thermal);
> +		if (ret)
> +			dev_err(&pdev->dev, "failed to initialize thermal cooling, %d\n", ret=
);
> +	}

[Severity: Low]
Should wave6_vpu_cooling_init() be gated on CONFIG_THERMAL_OF and
CONFIG_PM_OPP?

VIDEO_WAVE6_VPU in Kconfig does not depend on THERMAL_OF or PM_OPP.  With
CONFIG_PM_OPP=3Dy and CONFIG_THERMAL_OF=3Dn, wave6_vpu_cooling_init() alloc=
ates
level_table and hits the -ENODEV stub, logging two errors on every boot and
retaining the unused allocation.

When CONFIG_PM_OPP=3Dn (or when optional #cooling-cells or OPP entries are
absent), dev_pm_opp_get_opp_count() returns 0 and logs the same pair of
errors on every probe.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796632836.gi=
t.nas.chung@chipsnmedia.com?part=3D9
