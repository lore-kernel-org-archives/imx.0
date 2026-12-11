Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983806;
	b=gu1SNS7lb5zCahphnU/wxKLvAI1EZV8WI0yW8aI91qnCEU4tfsBT9zaNcoxJBVcrFCMV
	 u4bwb0IJfR2MYCMMekY2NRDyu5NK1LQ8vm2ixFvSofdcxyC/WPdn1CPh9s7XPQmSEi0Sm
	 NYBkoycnhJ0i2nvTp42PpJfSAkq9+PoE4C+4JpCiBGU8TKUFxj48222LkS7ZgS2jXvJRw
	 SacpyyhiP0h10UcZM08Y4x3wdB34YoaVo+OCuumA9ZsWk2edCnvrT08Q+u6LjUuFLCLQ0
	 i2q0trLJGXMuyMvhMCmXXJHxLQ6dpiKAmVkixQV+XkMo0LqRJhSJi1MVn/KCK0af+FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983806;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UtT5p05+MCFu81MTXAbFRkyHd1UAdPXM5pAGMDllEq8=;
	b=DTR4IFffh/brWv4cXn3EzjWTWtnlOvlSt/CrN8R/ThutOF3bvUJjw3+eazBPLkGB8zCw
	 fkwfDrON97QI93GZtUvsqall2bzbCNVG1/Aej5mtdKZ1Q0ikCQ1VIdsHyydm28TznYrI/
	 fiQWMGBues9gvbyzRR6bxW1AnestkXQPMfTv8xo1IIUxaejK1ZbX5pi3zIZ/UUCTUndiY
	 V2o30jKLRy4qioGrVcWoXEUR2pkTYiJk5yqvEhnNDEssoCKT88hfXw2PFuZIHlpIGLjGm
	 RMOCI8Mc05gEMhOCasExGvhW9UG/9ylRLbQ0vw1QSu/Y/CRtEkEaPygwka9c34Uvu4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c5iFLt3y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E1AD606A31A
	for <imx@lists.linux.dev>; Fri, 11 Dec 2026 10:10:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c5iFLt3y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C8B41F0093B;
	Fri, 11 Dec 2026 10:10:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796983805;
	bh=UtT5p05+MCFu81MTXAbFRkyHd1UAdPXM5pAGMDllEq8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c5iFLt3yIwB9i5RAaqP2Ww+HQYw73gtsobsPrLfFVOXooYVDK+tG4qCuhFy7U0yl1
	 XTtyZb6DUs97lJF222xoKqZw0ugCOeWkYhHcCEX15GP/kctHBPwECECCByKV7qWal9
	 jwY8OGHPb3A3zWo5vuLihN4Uh+WIKF5WqcZVobsqLwNmbluT8Yh7hEGHVHw0CC3Tbk
	 5QPVp7fx0glSMMKn8pA+vut59IbONufHIm3RNSK1T4NfCq2IqS+BHU/R3t8+HROWqU
	 Wjff/ANsf9E1CH9kNDZHBMgNHp151TcjsUrCxrhB0VSWUwAQpIvFhDxPubfFngLb04
	 zwfdzF9CPzx0Q==
Message-ID: <sashiko-outbox-263047@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] media: imx-pxp: free the IRQ before releasing m2m_dev
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hao Jiang" <haojiang@stu.pku.edu.cn>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261211090902.2074639-1-haojiang@stu.pku.edu.cn>
References: <20261211090902.2074639-1-haojiang@stu.pku.edu.cn>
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
Date: Fri, 11 Dec 2026 10:10:05 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] media: imx-pxp: devm_free_irq() runs after v4l2_m2m_release()
  in pxp_probe()
- [Medium] media: imx-pxp: unchecked platform_get_irq() passed to
  devm_free_irq()
--

commit 6af668d9cc1b734e9ae7b085a86aaeb36dc53d9e
Author: Hao Jiang <haojiang@stu.pku.edu.cn>

media: imx-pxp: free the IRQ before releasing m2m_dev

This patch adds devm_free_irq() calls to pxp_remove() and to the err_clk
error path in pxp_probe() so the interrupt handler is torn down before
the clock is disabled and dev->m2m_dev is released.

> diff --git a/drivers/media/platform/nxp/imx-pxp.c b/drivers/media/platfor=
m/nxp/imx-pxp.c
> index 740fcd8fb9528..eb45a79288c74 100644
> --- a/drivers/media/platform/nxp/imx-pxp.c
> +++ b/drivers/media/platform/nxp/imx-pxp.c
> @@ -1891,6 +1891,7 @@ static int pxp_probe(struct platform_device *pdev)
>  err_v4l2:
>  	v4l2_device_unregister(&dev->v4l2_dev);
>  err_clk:
> +	devm_free_irq(&pdev->dev, platform_get_irq(pdev, 0), dev);
>  	clk_disable_unprepare(dev->clk);
> =20
>  	return ret;

[Severity: Medium]
Does freeing the IRQ at err_clk still leave dev->m2m_dev open to a
use-after-free on probe failure?

When video_register_device() or media controller registration fails,
err_m2m calls v4l2_m2m_release(dev->m2m_dev) before err_clk runs
devm_free_irq().  An interrupt in that window enters pxp_irq_handler() ->
pxp_job_finish() -> v4l2_m2m_get_curr_priv() on the freed m2m_dev.

Requesting the IRQ after v4l2_m2m_init(), or freeing it before
v4l2_m2m_release(), ensures pxp_irq_handler() cannot run after
dev->m2m_dev is freed.

> @@ -1903,6 +1904,7 @@ static void pxp_remove(struct platform_device *pdev)
>  	pxp_write(dev, HW_PXP_CTRL_SET, BM_PXP_CTRL_CLKGATE);
>  	pxp_write(dev, HW_PXP_CTRL_SET, BM_PXP_CTRL_SFTRST);
> =20
> +	devm_free_irq(&pdev->dev, platform_get_irq(pdev, 0), dev);
>  	clk_disable_unprepare(dev->clk);
> =20
>  	v4l2_info(&dev->v4l2_dev, "Removing " MEM2MEM_NAME);

[Severity: Medium]
Can platform_get_irq() return a negative error code here and get passed
unchecked as an unsigned int to devm_free_irq()?

platform_get_irq() calls dev_err_probe() on error and re-queries the IRQ
mapping, which can fail during teardown if the parent IRQ domain is gone.
A negative errno fails to match the devres entry, triggers WARN_ON(), and
leaves pxp_irq_handler() active across v4l2_m2m_release().

Storing the IRQ number in struct pxp_dev during pxp_probe() (and reusing
the local irq variable at err_clk) avoids calling platform_get_irq() again
and guarantees the requested IRQ is freed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211090902.2074=
639-1-haojiang@stu.pku.edu.cn?part=3D1
