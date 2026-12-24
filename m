Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798128212;
	b=pTzc55hxBoJrEV3sRgeEdihftydSg6zUc3s6+BKzhDXUwa0btW3hZVo/HIXk+2fL3rU9
	 5WYkuVLs6R5WlcqAAZ4htzYnxImtRpweYcagcCVA66pFK1QSxMdjrmIPc1tFMbELn+AXM
	 ODayo0FHRqZOjkpBIrXM2axFmgpFCtKpic3xoZTOqJOrEoIXBKoZ0mp91oeCcq5TyXAap
	 R9kUq31yjDY+x08tJ/ktWz+4sQLgR/01oKxdyn6AKFsqRGRgwDe+jPiaKp7iawtfdjx75
	 rAz+XVk0b6IiPjkeLT03MtyIttk3PxrEHx6iA9diLeOEtFyppIy82ujrZ1iGCeOB6ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798128212;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=a6AOgkIdkZH0jO1PogAPqFIjapnizXBOQz3+ZndEQ2o=;
	b=wtMAX0YLpTEzyF8hVGTstcCoW73jj1lZ9dzAF33nK12WJlgv/4VQ7GDr9uSYsKZirE3c
	 PSIgyqIk4LFLRcuxxnjvlnAV/BPiWSJ1oCvN5mb+PzhQtTMaG/XdpizFrtbx10C7E90nv
	 6E7zvZjr6QarwPLmiGT1d1/hfQsj0reG+MRceMpRG3vkEjHQ3vIyBJ0vu1hZ2ZgHqHqlf
	 RSrYcxYVxrLscYks8/9HwDZmfDqUIuShRObkAt0jFfl1dWbgeoX/vtRZCU5k/Xg1q+8tQ
	 wGrIpuRnu2yMdGVypHC7Q0jd6VY0Cjvcp7D1fIhsehL9zYuIdul6WznleInU3vFRbYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cu2ZU+bb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 093E9606A31F
	for <imx@lists.linux.dev>; Thu, 24 Dec 2026 16:03:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cu2ZU+bb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B67F81F000DA;
	Thu, 24 Dec 2026 16:03:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798128211;
	bh=a6AOgkIdkZH0jO1PogAPqFIjapnizXBOQz3+ZndEQ2o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Cu2ZU+bb3f+/NNmtq3Esr2cFXVyo7avDHPKd1qV8LE/BC7cM+CGbny16w31Y92N+S
	 Iu+b+/7QDVgj0fTtSaV60NS/fBEY5O7/Rht5gloyXazLjSCcqGmS/9jx3qnDnF6hUf
	 O/hAgfrNuByUaMp0vTwkJbo4lf3zG8gZQV5qaWqd2f0raQRvM5+3qvo2NuJ1X/4bCU
	 Q81z+J+8PqhwMV64CP9PmbuA3YgAdEeDoAfWD9kEjJ+C3UBtM1fw94gar7yoS1aC5I
	 1Zq4OD28GsMpG54TgoLXzf2jb+og/HHSC9KIoQZEJ2zUiFa5QtpbTWEfD56G45Q80l
	 N1CiTXGB6KmNw==
Message-ID: <sashiko-outbox-287488@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/2] i2c: imx: return -ENXIO at once when a DMA write
 is not acknowledged
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mehmet Fide" <mehmet.fide@gmail.com>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261224153537.321345-3-mehmet.fide@gmail.com>
References: <20261224153537.321345-1-mehmet.fide@gmail.com>
 <20261224153537.321345-3-mehmet.fide@gmail.com>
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
Date: Thu, 24 Dec 2026 16:03:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] i2c: imx: i2csr overwrite in i2c_imx_master_isr() can skip
  DMA termination
--

commit cb74b17e27da495b790be11263130bfff5f8f0a5
Author: Mehmet Fide <mehmet.fide@screeningeagle.com>

i2c: imx: return -ENXIO at once when a DMA write is not acknowledged

This commit wakes up i2c_imx_dma_wait() from i2c_imx_master_isr() when a DMA
write sees I2SR_RXAK so it can terminate the transfer and return -ENXIO
immediately instead of timing out.  It also checks I2SR_RXAK after the last
DMA byte before sending the final byte by CPU.

> diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
> index f7f7f33d92551..2918851ff8f47 100644
> --- a/drivers/i2c/busses/i2c-imx.c
> +++ b/drivers/i2c/busses/i2c-imx.c
> @@ -479,8 +479,13 @@ static int i2c_imx_dma_wait(struct imx_i2c_struct *i=
2c_imx)
>  	int result =3D 0;
> =20
>  	if (!wait_for_completion_timeout(&dma->cmd_complete,
> -					 msecs_to_jiffies(DMA_TIMEOUT)))
> +					 msecs_to_jiffies(DMA_TIMEOUT))) {
>  		result =3D -ETIMEDOUT;
> +	} else if (dma->dma_transfer_dir =3D=3D DMA_MEM_TO_DEV) {
> +		guard(spinlock_irqsave)(&i2c_imx->slave_lock);
> +		if (i2c_imx->i2csr & I2SR_RXAK)
> +			result =3D -ENXIO;
> +	}
> =20
>  	if (result)
>  		dmaengine_terminate_sync(dma->chan_using);

[ ... ]

> @@ -1151,6 +1157,9 @@ static irqreturn_t i2c_imx_master_isr(struct imx_i2=
c_struct *i2c_imx, unsigned i
> =20
>  	case IMX_I2C_STATE_DMA:
>  		i2c_imx->i2csr =3D status;
> +		if ((status & I2SR_RXAK) && (ctl & I2CR_DMAEN) &&
> +		    i2c_imx->dma->dma_transfer_dir =3D=3D DMA_MEM_TO_DEV)
> +			complete(&i2c_imx->dma->cmd_complete);
>  		wake_up(&i2c_imx->queue);
>  		break;

[Severity: Medium]
Can a second interrupt overwrite i2c_imx->i2csr and cause i2c_imx_dma_wait()
to skip dmaengine_terminate_sync() while dma->chan_tx is still active?

In multi-master mode with !i2c_imx->slave, losing arbitration while I2SR_RX=
AK
is set clears I2CR_MSTA but leaves I2CR_DMAEN enabled.  i2c_imx_isr() still
calls i2c_imx_master_isr(), which completes cmd_complete without leaving
IMX_I2C_STATE_DMA, so another master's interrupt can overwrite i2c_imx->i2c=
sr:

CPU0                              CPU1 (<hardirq>)
i2c_imx_dma_wait()
  wait_for_completion_timeout()
                                  i2c_imx_isr()
                                    lock(&slave_lock)
                                    i2c_imx_master_isr()
                                      i2c_imx->i2csr =3D status (RXAK)
                                      complete(&dma->cmd_complete)
                                    unlock(&slave_lock)
  [woken, before lock]
                                  i2c_imx_isr()  /* bus addr match */
                                    lock(&slave_lock)
                                    i2c_imx_master_isr()
                                      i2c_imx->i2csr =3D status (!RXAK)
                                    unlock(&slave_lock)
  lock(&slave_lock)
  if (i2c_imx->i2csr & I2SR_RXAK) /* false, result stays 0 */
  unlock(&slave_lock)
  dma_unmap_single(...)           <-- unmaps active TX DMA buffer

Because result stays 0, i2c_imx_dma_wait() skips dmaengine_terminate_sync()
and unmaps dma->dma_buf while dma->chan_tx still holds an active descriptor.
Once i2c_transfer() returns, callers such as i2cdev_ioctl_rdwr() free
msgs[i].buf, resulting in a DMA use-after-free.

Recording the abort in a sticky flag or moving i2c_imx->state out of
IMX_I2C_STATE_DMA before calling complete() would prevent a subsequent
interrupt from hiding the error.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224153537.3213=
45-1-mehmet.fide@gmail.com?part=3D2
