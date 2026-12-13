Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797150795;
	b=MPXFL3uQCOnygl6a/4fhs0uhP17pWph+kAyeMdvQtvZ4yczroomtN9fx3i6PPZJkoPo0
	 iJ/mQZeOefNSPnNo9rbWGJHsa+9UEF6QcJiGoTQufb/fHA62ypSfH4Csy/ttHWgg3MKfD
	 FHKkBxIJQIqTI448N1ztpjb1oL6n4p8d3Lk3DKhTiXkbpeRw6Bwmu3trYsyJ/2GMBtSGg
	 kteaXK4MuwCOJJrVZLvvjgEsutYUgL5dv9Xv58gEB0j8aU367jP4S3CXt0+z0vllnY02S
	 1I9Rqd3ruH/gCH3NGmIfBKrfFJPYxoaV3Tuy+IJ03qbi/p7X1BEihdm39Dt39tY+4oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150795;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jWaxmM0hw4/zfZRHTRMJdCZ76BWiRNSaZNJaQecU8pU=;
	b=y/PhGqJ+cW8BpRZPMh069JGin/gaGtml9eEOc3K4uz3kDYDu4Ryt9sdsDYeMpHIGNIZ1
	 wnFFskUOI90pd4Gvrczxs+UfX4Y62FsYEiAk+vfE402J11ddb+9gqjQzw0QBDzYXptWPR
	 Y21g1nbDVSPjoej1N5alahIMfJ/61kMlknVHmXM04peLZXjJ92misGD3GPP0ReCiZ+GVy
	 //oXfbDgWqcfmMckNHiONl74O6Z1VF3Nvi+2CcGZY/S/tukieWPUyDXOfL1kgdflEws/M
	 1hYKgOjLGwWzdJT1XZlVO3POIdSulwy5l9npi4FWQ6XsRKicCc68MzOnoRI4KQv7+vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CF26zKg3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95CF960A2605
	for <imx@lists.linux.dev>; Sun, 13 Dec 2026 08:33:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CF26zKg3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CB891F01565;
	Sun, 13 Dec 2026 08:33:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150795;
	bh=jWaxmM0hw4/zfZRHTRMJdCZ76BWiRNSaZNJaQecU8pU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CF26zKg3ZA3dfjjiFtA1fh/HtLA87ieJl2b80vZMOJgzKMlpAOKndswu/wF4XMh7R
	 kGgyLtFlEUepfkSNCxYJ4URgxvArHhAtfhbVTH6vY+qV/PBPAZyPvl/k0V5iy5KS1J
	 25N+nbIRO6pzwIdSd/9GHUUVWkt6bMOb/TV8B89FjqM+7AD5pJ6NB9GH+gATefWVQF
	 DQWtdgLKT+gta+K9e0LtdMHYa/T6aLhj3hoRflA/t5RbK8oc+wNUtYKFVxH4yzrn8J
	 Ua8TmWZm3+r55ub7lRfTi8FT0GGQ0J6psZ70hcqd7wml+49pwpsPgg8/oSJpJLhzsc
	 S2O4y1jF7NTQw==
Message-ID: <sashiko-outbox-266431@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] iio: adc: vf610: fix completion initialization and
 calibration race
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261213-b188-v2-v3-1-1a1887f93b3e@stu.pku.edu.cn>
References: <20261213-b188-v2-v3-1-1a1887f93b3e@stu.pku.edu.cn>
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
Date: Sun, 13 Dec 2026 08:33:14 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] iio: adc: vf610: vf610_adc_calibration() reads ADC_HS instead
  of ADC_R0
- [Low] iio: adc: vf610: commit message misstates prior
  reinit_completion() call
--

commit 457c8e4844dbd21e0001db247f00114f4d6b71e4
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

iio: adc: vf610: fix completion initialization and calibration race

This commit moves init_completion() before devm_request_irq() in
vf610_adc_probe() and disables the ADC interrupt, reads the status
register, calls synchronize_irq(), and reinitializes the completion
before starting calibration in vf610_adc_calibration().

> vf610_adc_probe() requests the interrupt before init_completion(), and
> vf610_adc_calibration() reinitializes the completion without quiescing
> the interrupt, so a stale interrupt can complete the calibration wait
> early.

[Severity: Low]
Is this description of vf610_adc_calibration() accurate?

Before this patch, vf610_adc_calibration() did not call
reinit_completion(); info->completion was only initialized once in
vf610_adc_probe().  The message also states that pending status is
cleared, which reading VF610_REG_ADC_HS below does not do.

> diff --git a/drivers/iio/adc/vf610_adc.c b/drivers/iio/adc/vf610_adc.c
> index bcbeb482e7142..1249a8ecc1edb 100644
> --- a/drivers/iio/adc/vf610_adc.c
> +++ b/drivers/iio/adc/vf610_adc.c

[ ... ]

> @@ -302,6 +303,16 @@ static void vf610_adc_calibration(struct vf610_adc *=
info)
>  	if (!info->adc_feature.calibration)
>  		return;
> =20
> +	/*
> +	 * Disable the interrupt and clear any pending conversion before
> +	 * reinitializing the completion, so a stale interrupt cannot
> +	 * complete the calibration wait early.
> +	 */
> +	writel(VF610_ADC_CONV_DISABLE, info->regs + VF610_REG_ADC_HC0);
> +	readl(info->regs + VF610_REG_ADC_HS);
> +	synchronize_irq(info->irq);
> +	reinit_completion(&info->completion);
> +
>  	/* enable calibration interrupt */
>  	hc_cfg =3D VF610_ADC_AIEN | VF610_ADC_CONV_DISABLE;
>  	writel(hc_cfg, info->regs + VF610_REG_ADC_HC0);

[Severity: Medium]
Does reading VF610_REG_ADC_HS actually clear a pending conversion
interrupt?

On VF610/i.MX6SX/i.MX6UL, VF610_REG_ADC_HS is a read-only status register;
clearing VF610_ADC_HS_COCO0 requires reading VF610_REG_ADC_R0, as
vf610_adc_isr() -> vf610_adc_read_data() does.

Because the ADC interrupt is level-triggered high, a stale COCO0 flag left
latched from before calibration will immediately assert the IRQ when
VF610_ADC_AIEN is re-enabled in VF610_REG_ADC_HC0, completing
info->completion before calibration starts.

Reading VF610_REG_ADC_R0 instead of VF610_REG_ADC_HS would both clear any
latched COCO0 flag and flush the VF610_REG_ADC_HC0 write.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-b188-v2-v3=
-1-1a1887f93b3e@stu.pku.edu.cn?part=3D1
