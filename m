Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672536;
	b=J8WWBh4CABLmtjQzbAe7gVt4pnrj9EjcWoERYdYN7VgvLToKhzRxjENknjJjSR3JX3uu
	 sapdvFgremb23B06eGnR1xpVw8OLK8UDztS078wS9ZP3TmiLH4YscrRxfDAFoY9lrMiUa
	 r88sAvQmBSxaCvhYawW/GCCv0HYYdxIE2rrzExxxSaX0NaKAdtol21FJdGptUUCAaMoE9
	 KQN3FvNhWgg0FG7Hx/IkkgxPCj5Lbbv+s9sKSN9jiqmGC3IMHahkZxvxVsu4aFTxK3e/H
	 xRkg6OkwHK4e4Uiepr35TpdX81cEjjOKqMZd5woxIYVWy3WJgFH0+5gjGROIFCrpBtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672536;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=l5EdBSF8eo2VhAHQt8fF3mE3dDwzpLH7UOLM/mDXjcI=;
	b=hnctPNh/k3bPaQsF3WtreTkgw23T4hSBFJMlzS6LVH5TtrodsbjKQA0nwiyKNMYveyKd
	 rGZg8WHW9ARiQU961/DYYx7cjzN41J36PQgl5MW1ncqiFnblNqHZKCEJ77+4JLMKofzGI
	 g8LxClcEMo8x+n9TKQw+haSa6uWHRAA2ZYmdY/PamdfvSG4pkvBA9YnkYJyb1YJRv15UM
	 dQjN8mrfAb9BmIQFLIkqDMB15Dsi2tcaR4ZLatYT80iBy44cryJ9GhApBAaaxyZJj1a29
	 FxcsaTXyg5wzk+4kzN98itxav1T1PXuXR5pMoDu5N7x1n9gUcXZi7AuDlaP83s7aYEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EQV6rvVh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF38F606A31C
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 19:42:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EQV6rvVh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 300741F0093B;
	Mon,  7 Dec 2026 19:42:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796672536;
	bh=l5EdBSF8eo2VhAHQt8fF3mE3dDwzpLH7UOLM/mDXjcI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EQV6rvVhDZju49u5GpQCf3+TPwDxPHJZiHyUJ6aIqX6wCfp4ZKVRLGDolwFW61ZR7
	 ak6r+IFMa7Voew/Xzwyj87E2NHblgFbFesW2GIoeg2mnASCzYHK2sRuPfX3AN5gRlG
	 M00Ug6us04LVrvnIDBCw5zW4+lTHgge9P/zU472m8AMY5WNivzw1ZfeC+iUBV/Pf/W
	 I4jI2nUsNZeBfd4chiWFXE6LFdSur8HiTN3ZGKx04d6py1aMjD+sgEKnS7f/1ZQJnd
	 D3MzyDm31aGz6xNxquDo/Aq1hVW9yGK5qNyDrxqBYMFbwoFaiMLlmpA7XRFc4ONb6L
	 utQ5q0CSJMZ1g==
Message-ID: <sashiko-outbox-254925@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/4] i2c: imx: return -ENXIO at once when a DMA write
 is not acknowledged
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mehmet Fide" <mehmet.fide@gmail.com>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261207172344.3616028-5-mehmet.fide@gmail.com>
References: <20261207172344.3616028-1-mehmet.fide@gmail.com>
 <20261207172344.3616028-5-mehmet.fide@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:42:15 +0000
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] i2c: imx: polled NACK return in i2c_imx_dma_write() races
  with pending IRQ
- [Medium] i2c: imx: unsynchronized complete() in i2c_imx_master_isr()
  races next DMA
- [Low] i2c: imx: unlocked plain-access race on i2csr in
  i2c_imx_dma_wait()
--

commit 1a866bde390ec9502ed9320528a37fea072e6078
Author: Mehmet Fide <mehmet.fide@screeningeagle.com>

i2c: imx: return -ENXIO at once when a DMA write is not acknowledged

This commit wakes i2c_imx_dma_wait() from i2c_imx_master_isr() when a NACK
occurs during a DMA write and checks I2SR_RXAK both there and after the
last DMA byte finishes shifting out in i2c_imx_dma_write(), returning
-ENXIO instead of waiting for DMA_TIMEOUT.

> diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
> index fbfabceb29ac5..06b082c677a3a 100644
> --- a/drivers/i2c/busses/i2c-imx.c
> +++ b/drivers/i2c/busses/i2c-imx.c
> @@ -480,6 +480,9 @@ static int i2c_imx_dma_wait(struct imx_i2c_struct *i2=
c_imx)
>  	if (!wait_for_completion_timeout(&dma->cmd_complete,
>  					 msecs_to_jiffies(DMA_TIMEOUT)))
>  		result =3D -ETIMEDOUT;
> +	else if (dma->dma_transfer_dir =3D=3D DMA_MEM_TO_DEV &&
> +		 (i2c_imx->i2csr & I2SR_RXAK))
> +		result =3D -ENXIO;

[Severity: Low]
Is there a data race on i2c_imx->i2csr here under CONFIG_KCSAN?

When DMA writes msgs->buf[msgs->len - 2] to I2DR, i2c_imx_dma_callback()
completes dma->cmd_complete while the byte is still shifting out.  This
load then runs without a lock or ordering against i2c_imx_master_isr(),
which can concurrently store i2c_imx->i2csr =3D status on a NACK.

Marking the store with WRITE_ONCE() in i2c_imx_master_isr() and this load
with READ_ONCE() would avoid the KCSAN data race.

[ ... ]

> @@ -1123,6 +1126,9 @@ static irqreturn_t i2c_imx_master_isr(struct imx_i2=
c_struct *i2c_imx, unsigned i
>  	switch (i2c_imx->state) {
>  	case IMX_I2C_STATE_DMA:
>  		i2c_imx->i2csr =3D status;
> +		if ((status & I2SR_RXAK) &&
> +		    i2c_imx->dma->dma_transfer_dir =3D=3D DMA_MEM_TO_DEV)
> +			complete(&i2c_imx->dma->cmd_complete);
>  		wake_up(&i2c_imx->queue);
>  		break;

[Severity: Medium]
Can this complete() fire after a transfer has already ended and wake the
next DMA transfer prematurely, unmapping an active DMA buffer?

This runs whenever IMX_I2C_STATE_DMA, I2SR_RXAK, and DMA_MEM_TO_DEV hold,
even outside i2c_imx_dma_wait().  When the final CPU-driven byte in
i2c_imx_dma_write() is NACKed, i2c_imx_trx_complete() can return as soon
as i2c_imx->i2csr is written, before complete() runs.

Because i2c_imx_probe() requests the IRQ without IRQF_NO_THREAD and
i2c_imx_stop() does not synchronize the IRQ, a preempted IRQ thread under
CONFIG_PREEMPT_RT or threadirqs can run complete() during the next DMA
transfer:

CPU0 (transfer)                     CPU1 (i2c_imx_isr)
i2c_imx_dma_write()
  write buf[len - 1] to I2DR
  i2c_imx_trx_complete()
    wait_event_timeout(...)
                                    i2c_imx_master_isr()
                                      i2c_imx->i2csr =3D status
  /* sees I2SR_IIF, returns */
  i2c_imx_acked() -> -ENXIO
i2c_imx_stop()
... next DMA transfer ...
i2c_imx_xfer_common()
  i2c_imx->i2csr =3D 0
i2c_imx_dma_xfer()
  reinit_completion(...)
  /* starts DMA */
i2c_imx_dma_wait()
  wait_for_completion_timeout(...)
                                      complete(&dma->cmd_complete)
  /* result =3D=3D 0 */
  dma_unmap_single(...)             <-- unmaps active DMA buffer

The late complete() can also race with the unlocked reinit_completion()
in i2c_imx_dma_xfer().  Because result stays 0 in i2c_imx_dma_wait(), it
skips dmaengine_terminate_sync() and unmaps the buffer while DMA is still
active, risking IOMMU faults or memory corruption.

[ ... ]

> @@ -1248,6 +1254,9 @@ static int i2c_imx_dma_write(struct imx_i2c_struct =
*i2c_imx,
>  		schedule();
>  	}
> =20
> +	if (temp & I2SR_RXAK)
> +		return -ENXIO;

[Severity: Medium]
Does returning -ENXIO directly from the polling loop leave the NACK
interrupt pending and unsynchronized with i2c_imx_stop()?

When msgs->buf[msgs->len - 2] is NACKed, the controller raises its IRQ
with I2SR_ICF, I2SR_RXAK, and I2SR_IIF set.  Returning here jumps to
i2c_imx_stop(), which clears I2CR_MSTA while I2SR_IIF is pending and then
disables I2CR_IEN without clearing I2SR_IIF or synchronizing the IRQ:

CPU0                                CPU1 (i2c_imx_isr)
i2c_imx_dma_write()
  /* buf[len - 2] NACKed, IRQ up */
  reads I2SR (I2SR_ICF | I2SR_RXAK)
  returns -ENXIO
i2c_imx_stop()
  clears I2CR_MSTA, I2CR_MTX
                                    reads I2SR (I2SR_IIF) & I2CR
                                    /* !(ctl & I2CR_MSTA) */
                                    i2c_imx_slave_handle() <-- misrouted

With a registered I2C slave, that pending IRQ is misrouted into
i2c_imx_slave_handle(), delivering a bogus slave event.  Without a slave,
a delayed or shared IRQ can run i2c_imx_master_isr() with stale I2SR_RXAK
during a later transfer, as i2c_imx_isr() checks I2SR_IIF but not I2CR_IIEN.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207172344.3616=
028-1-mehmet.fide@gmail.com?part=3D4
