Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360445;
	b=SJb+tLuKxLq/E+Z0agxgHBwx0hMYiU3F/jb5a3ge49+xsoO9AJLmpPTE17KTfYlxO2tA
	 BnUEsXdvi5zrKKmBPheo+Msgtq4C11yQp7e9bOIKfXnLY4cVhk798yKN7AkXzWgdEVUPz
	 /ZbGLaGQG+VUSAlPGfXlj2Y4G5m/PDgmLIba7DJ5uoVnV1IfOcPzUcjR/ZmyDMonwOeZx
	 iODCNrMUSzYybH8uvheFP0He1R/UdAvNKdHTZwucBpuEcf1MSwaMWaV947/FWBRGZj0tc
	 /aZRFbTETF/lMChD/nYKCRMBpJ7d/yUmckSwtgpEGVW80zbgRi6/pBhCAaOtMm0uiWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360445;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gE26mzyF4pufnSvLJy4RWUCbFgZIbeElfcMlgq64TnM=;
	b=Ds5HXl7GQc12w82EPQbIBTxAs6hfTYOxHLn7qH/bTeuPM1WBgka09mqP07lXySELvQE+
	 Hqgqh9oulqvvifEW4eNl1VA3BVZ2j++nh1qO+LYnlZA/iaU6K/IKLNE3pTlG0S3KXr2zW
	 K9C6NBMkybEAij6A9PB1+weCp1oGQ/q5WmyryskiCKiiPbty8wxaf/KieQru81CLY5eGY
	 CXHnXFirCioSDCSRNR9c/+/BJbygF8dRrrV1narJF7z3dWn5+LBIH5Pfbz2fKoTS/I/dK
	 +4K0yues2w/D8a2ATyDxqucXbz4bZ1PSQ4rcrvIDMG3b4s3d/b+CZwgoxCU0gmNahDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eEFga7x8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B206606A31D
	for <imx@lists.linux.dev>; Tue, 15 Dec 2026 18:47:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eEFga7x8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E00C1F00936;
	Tue, 15 Dec 2026 18:47:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797360445;
	bh=gE26mzyF4pufnSvLJy4RWUCbFgZIbeElfcMlgq64TnM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eEFga7x8t/SX1dvXWy9B7owMN/sMUrtFi3/zUWHZvC1ASMrsr5Dy7BkTQCKdIC7VX
	 IKlnfFq5ukxDz0cGdEaP9oImO/qYasQhczhBqcUwg9Kounk870JJsXTUDiThq2uTaQ
	 qpYxTRPgRCtX/DAwIzxc3pZghH8WEJtj0jXLbCknU2DNx4Sq/qwDW9i7KZ9VlZfYck
	 CgpbLZYgwH+HO+bx4cXbTmF3oPHdo9M6g+l2tOKBGzBbdwA5SRtiwP4Dzr456u8sYi
	 BYz+rlaO+b+s+Q7bvi2gyGMUXf0U4ZOSBOtjxExcI0EJ26DLQqFAlKfE/f6DNjY83o
	 4Zc8fpog8n8Xw==
Message-ID: <sashiko-outbox-271258@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/2] i2c: imx: return -ENXIO at once when a DMA write
 is not acknowledged
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mehmet Fide" <mehmet.fide@gmail.com>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261215182952.2883404-3-mehmet.fide@gmail.com>
References: <20261215182952.2883404-1-mehmet.fide@gmail.com>
 <20261215182952.2883404-3-mehmet.fide@gmail.com>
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
Date: Tue, 15 Dec 2026 18:47:24 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] i2c: imx: polled NACK return in i2c_imx_dma_write() races
  with pending IRQ
- [Low] i2c: imx: unlocked data race on i2csr in i2c_imx_dma_wait()
--

commit 8f8a839a48ce472f9b54d42907dd3bbf2d9e7127
Author: Mehmet Fide <mehmet.fide@screeningeagle.com>

i2c: imx: return -ENXIO at once when a DMA write is not acknowledged

This commit wakes i2c_imx_dma_wait() from i2c_imx_master_isr() when a DMA
write is NACKed so it returns -ENXIO instead of timing out, and checks
I2SR_RXAK after the last DMA byte finishes transferring.

> diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
> index ae2ff8689435c..aed079f776f39 100644
> --- a/drivers/i2c/busses/i2c-imx.c
> +++ b/drivers/i2c/busses/i2c-imx.c
> @@ -481,6 +481,9 @@ static int i2c_imx_dma_wait(struct imx_i2c_struct *i2=
c_imx)
>  	if (!wait_for_completion_timeout(&dma->cmd_complete,
>  					 msecs_to_jiffies(DMA_TIMEOUT)))
>  		result =3D -ETIMEDOUT;
> +	else if (dma->dma_transfer_dir =3D=3D DMA_MEM_TO_DEV &&
> +		 (i2c_imx->i2csr & I2SR_RXAK))
> +		result =3D -ENXIO;
> =20
>  	if (result)
>  		dmaengine_terminate_sync(dma->chan_using);

[Severity: Low]
Can this read of i2c_imx->i2csr race with i2c_imx_master_isr()?

When DMA writes the penultimate byte to IMX_I2C_I2DR, i2c_imx_dma_callback()
completes dma->cmd_complete while that byte is still shifting out on the bu=
s.
If the slave NACKs it, i2c_imx_dma_wait() and i2c_imx_master_isr() access
i2c_imx->i2csr concurrently without a shared lock or ordering:

CPU0                              CPU1
i2c_imx_dma_wait()
  wait_for_completion_timeout(...)
                                  i2c_imx_dma_callback()
                                    complete(&dma->cmd_complete)
                                  i2c_imx_master_isr()
  i2c_imx->i2csr & I2SR_RXAK        i2c_imx->i2csr =3D status
    <-- data race on i2c_imx->i2csr

This triggers a KCSAN data race report, even though both outcomes still
return -ENXIO (either here or in i2c_imx_dma_write()).  Using
READ_ONCE()/WRITE_ONCE() on i2c_imx->i2csr would avoid the unmarked race.

[ ... ]

> @@ -1252,6 +1259,9 @@ static int i2c_imx_dma_write(struct imx_i2c_struct =
*i2c_imx,
>  		schedule();
>  	}
> =20
> +	if (temp & I2SR_RXAK)
> +		return -ENXIO;
> +
>  	temp =3D imx_i2c_read_reg(i2c_imx, IMX_I2C_I2CR);
>  	temp &=3D ~I2CR_DMAEN;
>  	imx_i2c_write_reg(temp, i2c_imx, IMX_I2C_I2CR);

[Severity: Medium]
Does returning -ENXIO directly from the polling loop leave the NACK interru=
pt
(I2SR_IIF) pending while entering i2c_imx_stop()?

Before this change, i2c_imx_dma_write() always sent the final byte and wait=
ed
in i2c_imx_trx_complete() for the ISR to clear I2SR_IIF.  Now, when the
penultimate byte is NACKed, i2c_imx_stop() clears I2CR_MSTA and I2CR_MTX and
waits in i2c_imx_bus_busy() before calling synchronize_irq():

CPU0                              CPU1
i2c_imx_dma_write()
  temp & I2SR_ICF && I2SR_RXAK
  return -ENXIO
i2c_imx_stop()
  clear I2CR_MSTA | I2CR_MTX
  i2c_imx_bus_busy()
                                  i2c_imx_isr()
                                    !(ctl & I2CR_MSTA)
                                    i2c_imx_slave_handle()
                                      I2C_SLAVE_WRITE_RECEIVED
                                        <-- spurious slave event
  synchronize_irq()

On an adapter with a registered I2C slave, a pending master NACK IRQ servic=
ed
in that window sees I2CR_MSTA clear, delivers a spurious
I2C_SLAVE_WRITE_RECEIVED event, and arms i2c_imx->slave_timer.

Separately, on a shared IRQ line without a slave, i2c_imx_stop() disables
I2CR_IEN and I2CR_IIEN without clearing I2SR_IIF, so a later shared interru=
pt
can read the latched I2SR_IIF | I2SR_RXAK into i2c_imx->i2csr and spuriously
fail the next DMA write with -ENXIO.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215182952.2883=
404-1-mehmet.fide@gmail.com?part=3D2
