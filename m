Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798128322;
	b=1AAWOGz7TIc2/YDXvaDVLcax6sv7HbC7C23VejzHiRHp2mDgJ5CphqDtbm5YgQ/z/bcA
	 k05XGKpBi93g9dCSoCqDxgOUw9fYwP6M01SU4qxupee9jEHXLTsJCUfFUEJd9yK6tuaJI
	 SeY+sskVeJ/DIKlhDESvF8ORBWg8g4zsDMlpyfAAFjhgSGILYi3dgDo+LmcMBro9iPMP9
	 XTN0yjeiAzbxsyKmqxpNnD6wzKg034gskC2NKB9MvLIUdW59AbKqrjVGJT9wTNyNzahp+
	 UGT6oGNSHnStk7mDt8bHRDF2VZ6Q4m1aFie/Aag6kyHuETTMK7xMO+lQNeC7gmoGdQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798128322;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Xy4QnyL1f5uT2QZ7cfLF1i8pySJUbQI+cmBkTpR3irQ=;
	b=Ct2/FgD9YM1e80ah7JAsEIstmJgz7X4HooYbHz+Pbd0J00gTcJhHRmHr/3catCD5iUSI
	 cF1ZZcVGfkAZRGur9egeLcndwZn8ZZ/E1IOhTkAza+nwujPMAA948FpD5JkIAEishzioP
	 yJADbxWFGLO6o/wxsxwqUGQrJmo4loatuB8DgbCnxunKzqy94erI3498LCSt0Kal6HENF
	 fE3/foXU+nWFkaDbwDBo9EbFOZQ456J4tlbOElE2290wpKA9pqJ4fN2rOv9NW62sABHej
	 Lwe1J5wqIYhMKqwf4Iy5WyZOOqmw9YWNEjUbxQgcUoVjmh2ykCairEUFXcip7CafXTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H7RYTGhn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DAA5606A31A
	for <imx@lists.linux.dev>; Thu, 24 Dec 2026 16:05:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H7RYTGhn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B7871F000DA;
	Thu, 24 Dec 2026 16:05:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798128321;
	bh=Xy4QnyL1f5uT2QZ7cfLF1i8pySJUbQI+cmBkTpR3irQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H7RYTGhnOTIrnYTAjT9xGbXAz4k67ajSnCIo6y7PI99EvJqmtVti+kcJA/YHLBkka
	 ijZS8Y/fBPP941pak1R2TbXXFJeNFgoQ9TTbq7QFq5LtsRjmoVq5D0YZccODJFtHhT
	 ppBaEFwbxiTMEkHs4VK9hmGnqhrhZifGC4wHN9z3sK+ExBjTE+tlSu64N4QzJluSNf
	 7U9KzLsBiorKGCklXcjrRlQEt7rtyGAX+LcN8LH8Iv/EeNsy4Aghc291t8MX2+svUh
	 WEqyqzaI5jRE7cssTwWWx3buFf0ayjfgIuZbU6hX6pmDrBsHA1reUlP/bWVfBwcaEU
	 kwIKScrXNK82w==
Message-ID: <sashiko-outbox-287491@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/2] i2c: imx: end a transfer under the lock of the
 interrupt handler
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mehmet Fide" <mehmet.fide@gmail.com>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261224153537.321345-2-mehmet.fide@gmail.com>
References: <20261224153537.321345-1-mehmet.fide@gmail.com>
 <20261224153537.321345-2-mehmet.fide@gmail.com>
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
Date: Thu, 24 Dec 2026 16:05:19 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] i2c: imx: premature IMX_I2C_STATE_DONE in i2c_imx_start()
  poisons i2csr
- [Low] i2c: imx: i2c_imx_end_xfer() leaves I2CR_IIEN set, contradicting
  stop comment
--

commit acfd6d7bda6906220d6d163b5efaf7383d346623
Author: Mehmet Fide <mehmet.fide@screeningeagle.com>

i2c: imx: end a transfer under the lock of the interrupt handler

This commit adds an IMX_I2C_STATE_IDLE state and extends slave_lock in
i2c_imx_isr() to cover i2c_imx_master_isr(), transitioning state in
i2c_imx_start() and ending transfers in i2c_imx_stop() under slave_lock.

> diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
> index fbfabceb29ac5..f7f7f33d92551 100644
> --- a/drivers/i2c/busses/i2c-imx.c
> +++ b/drivers/i2c/busses/i2c-imx.c

[ ... ]

> @@ -733,17 +734,21 @@ static int i2c_imx_start(struct imx_i2c_struct *i2c=
_imx, bool atomic)
>  		return result;
> =20
>  	temp |=3D I2CR_IIEN | I2CR_MTX | I2CR_TXAK;
> -	if (atomic)
> +	if (atomic) {
>  		temp &=3D ~I2CR_IIEN; /* Disable interrupt */
> +	} else {
> +		scoped_guard(spinlock_irqsave, &i2c_imx->slave_lock)
> +			i2c_imx->state =3D IMX_I2C_STATE_DONE;
> +	}
> =20
>  	temp &=3D ~I2CR_DMAEN;
>  	imx_i2c_write_reg(temp, i2c_imx, IMX_I2C_I2CR);
>  	return result;
>  }

[Severity: Medium]
Can setting i2c_imx->state to IMX_I2C_STATE_DONE here poison i2c_imx->i2csr
before the first message starts?

i2c_imx_xfer_common() clears i2c_imx->i2csr before calling i2c_imx_start().
If an interrupt latches before I2CR_IIEN is set (for instance, arbitration
loss after setting I2CR_MSTA), i2c_imx_master_isr() hits its default case
for IMX_I2C_STATE_DONE and writes status with I2SR_IIF into i2c_imx->i2csr.

i2c_imx_dma_read() and i2c_imx_dma_write() then overwrite state with
IMX_I2C_STATE_DMA without clearing i2c_imx->i2csr, so i2c_imx_trx_complete()
returns before the address byte finishes and corrupts the transfer.

Leaving i2c_imx->state at IMX_I2C_STATE_IDLE here and clearing I2SR_IIF
before enabling I2CR_IIEN would close this window.

> -static void i2c_imx_stop(struct imx_i2c_struct *i2c_imx, bool atomic)
> +static void i2c_imx_end_xfer(struct imx_i2c_struct *i2c_imx)
>  {
> -	unsigned int temp =3D 0;
> +	unsigned int temp;
> =20
>  	if (!i2c_imx->stopped) {
>  		/* Stop I2C transaction */
> @@ -755,6 +760,26 @@ static void i2c_imx_stop(struct imx_i2c_struct *i2c_=
imx, bool atomic)
>  			temp &=3D ~I2CR_DMAEN;
>  		imx_i2c_write_reg(temp, i2c_imx, IMX_I2C_I2CR);
>  	}
> +	i2c_imx_clear_irq(i2c_imx, I2SR_IIF);
> +	i2c_imx->state =3D IMX_I2C_STATE_IDLE;
> +}
> +
> +static void i2c_imx_stop(struct imx_i2c_struct *i2c_imx, bool atomic)
> +{
> +	unsigned int temp =3D 0;
> +
> +	if (atomic) {
> +		i2c_imx_end_xfer(i2c_imx);
> +	} else {
> +		/*
> +		 * The interrupt handler runs under this lock: from here on it
> +		 * finds no interrupt of this transfer and an idle controller.
> +		 * An atomic transfer has its interrupt disabled and needs no
> +		 * lock.
> +		 */
> +		scoped_guard(spinlock_irqsave, &i2c_imx->slave_lock)
> +			i2c_imx_end_xfer(i2c_imx);
> +	}

[Severity: Low]
Does i2c_imx_end_xfer() actually prevent further interrupts from this
transfer while I2CR_IIEN remains set?

i2c_imx_end_xfer() clears I2SR_IIF without clearing I2CR_IIEN, so
interrupts remain enabled until i2c_imx_stop() disables the controller
after i2c_imx_bus_busy().  If a timed-out transfer still has a byte
shifting, its completion re-asserts I2SR_IIF and triggers i2c_imx_isr().

When i2c_imx->slave is registered, i2c_imx_isr() also branches into
i2c_imx_slave_handle() on !(ctl & I2CR_MSTA) before checking
IMX_I2C_STATE_IDLE.  Clearing I2CR_IIEN in i2c_imx_end_xfer() would
quiesce transfer interrupts and match the comment.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224153537.3213=
45-1-mehmet.fide@gmail.com?part=3D1
