Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798196363;
	b=WTULZx/XHdi3HFTVnqo2Xj52FRNxghLxmmIuPeBMwJoSFpQPR4YUwz7XliaX/RuupLal
	 7p44KVDixEZX38XK+e/RmdudmbjMl5pz/swF8i8YFnc/nfMv7Y3G+P3xu8Z/reeVWAPTb
	 sPzddzuYBJLgPG3g0DEdi2nSc/QbZ+y+D19+weYV3/6kX9xax3Nh8vp3q4uykCLJ8AN5F
	 NuAbmpm4jha+ZoOMSQWtVyOj8lqrzH9uZNtyYC+pwECiy6i9s8nZb8YGQ8yIjOgKbUDXi
	 +vP0BaLhxZ5IE2r+3lTtKF2woRRTHUp+OpTaBB7BWquKvOSAnWvPtoWpDt6GlghH3Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798196363;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IDVWTAmSKKY86fGj1S1D1kCIqenKsDBW2NeocYcONvs=;
	b=2EBshWx7Gtssu9ydk1xYjfFGpEiLjGevzTu2dxMdVeVeAjCL7HQU/cSi/zraeMvoHBAX
	 CZN1BColgc03NU7TOdbgq6HsDcRaByHa91cQlM/Hf52vowV0NkuKK4AOLis5ND5i6JluK
	 4MmY89LF/Zn5wpbLlfcfRT0X5o0/DKaPrpLCnyIjjtJzIrzYvDL5M+B8KZpd3jb7nGP81
	 qLtulD8oFH/5DvJKO6MoUU8lYbjWJjvo/IsHV3iBZKSasq7vHl5gO+0p6Q1LHOUEIIVRe
	 Ar3Q2zan8U1nKDLFAKqoQ2L1C33IH8jtaiZobvZn+apb21NNdZhqwKjwKvKcft7ZvVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WQrhyDio;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45FB2606A31A
	for <imx@lists.linux.dev>; Fri, 25 Dec 2026 10:59:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WQrhyDio
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A84B11F000D9;
	Fri, 25 Dec 2026 10:59:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798196362;
	bh=IDVWTAmSKKY86fGj1S1D1kCIqenKsDBW2NeocYcONvs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WQrhyDiokRuFZaQCafPU6mHrdplSHouHx/L7SO1k2oavBz8LEqNofUqDQLl12lfYF
	 9RQDDQdXEUCCUctIwwEqz+/7iaAvR7tLVLE40f0pW98GoLjOGDnAhePcGtOaZ8B1YB
	 NdgEXirTYJR/01LviaMex9jAA9Nrc1XWFANqC3rZsizJ1f6U9ewE6WpdjPCPdYROxz
	 Kuw+8MBe5NJcf9vK7b7EqZzpDld3+mTyzYqE5138hIAELcoMIxVejfdqqThRRtUKH3
	 XTZUmIrXuzTTA+xcXNi7smlGF+kNGxn0eQRVN9AQGTIFMPrRygZ1GY+Kauk1I7EQgL
	 NlP76zlPDDfSA==
Message-ID: <sashiko-outbox-288174@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 1/2] i2c: imx: end a transfer under the lock of the
 interrupt handler
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mehmet Fide" <mehmet.fide@gmail.com>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261225104133.1249134-2-mehmet.fide@gmail.com>
References: <20261225104133.1249134-1-mehmet.fide@gmail.com>
 <20261225104133.1249134-2-mehmet.fide@gmail.com>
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
Date: Fri, 25 Dec 2026 10:59:22 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] i2c: imx: i2c_imx_stop() leaves I2CR_IIEN enabled across
  unlocked disable
- [Low] i2c: imx: Fixes tag cites incomplete fix ddee1e5c8c39 instead of
  origin
--

commit 86f2ce0216d208a979429df323d5878c779dbc67
Author: Mehmet Fide <mehmet.fide@screeningeagle.com>

> i2c: imx: end a transfer under the lock of the interrupt handler
>
> An interrupt handler that runs late, as a thread or on another CPU, can
> set i2c_imx->i2csr after the next transfer has cleared it. That transfer
> then finds IIF set and returns before its byte is sent.
>
> End a transfer under the handler's lock, with the interrupt cleared and
> the controller marked idle, so that a late handler does nothing.
>
> Fixes: ddee1e5c8c39 ("i2c: imx: do not carry the interrupt status over to=
 the next transfer")
> Cc: stable@vger.kernel.org
> Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>

[Severity: Low]
Does this Fixes: tag point to the commit that introduced the race?

Commit ddee1e5c8c39 ("i2c: imx: do not carry the interrupt status over to
the next transfer") only added i2c_imx->i2csr =3D 0 in i2c_imx_xfer_common()
as a partial fix; it did not introduce the unsynchronized ISR/stop path.
Should this instead cite ce1a78840ff7 ("i2c: imx: add DMA support for
freescale i2c driver") or aa11e38ce6fe ("i2c: iMX/MXC support")?

> diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
> index fbfabceb29ac5..d0e2b5d2edbf8 100644
> --- a/drivers/i2c/busses/i2c-imx.c
> +++ b/drivers/i2c/busses/i2c-imx.c

[ ... ]

> @@ -755,6 +757,27 @@ static void i2c_imx_stop(struct imx_i2c_struct *i2c_=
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
> +		 * finds the pending interrupt of this transfer gone and an
> +		 * idle controller. The interrupt stays enabled: a registered
> +		 * slave can be addressed as soon as the bus is free. An atomic
> +		 * transfer has its interrupt disabled and needs no lock.
> +		 */
> +		scoped_guard(spinlock_irqsave, &i2c_imx->slave_lock)
> +			i2c_imx_end_xfer(i2c_imx);
> +	}
>  	if (is_imx1_i2c(i2c_imx)) {
>  		/*
>  		 * This delay caused by an i.MXL hardware bug.

[Severity: Medium]
Does leaving I2CR_IIEN enabled in i2c_imx_end_xfer() race with disabling
the controller at the end of i2c_imx_stop()?

Right after releasing slave_lock and waiting in i2c_imx_bus_busy(),
i2c_imx_stop() writes i2cr_ien_opcode ^ I2CR_IEN to IMX_I2C_I2CR unlocked,
disabling both the controller and I2CR_IIEN.  This contradicts the new
comment; slave mode is only re-enabled later by i2c_imx_slave_init().

CPU0                              CPU1 (IRQ)
i2c_imx_stop()
  lock(&slave_lock)
  i2c_imx_end_xfer()
    clear I2CR_MSTA | I2CR_MTX
    (I2CR_IIEN still set)
  unlock(&slave_lock)
                                  i2c_imx_isr()
                                    lock(&slave_lock)
                                    i2c_imx_slave_handle()
                                      starts slave transfer
                                      arms slave_timer
                                    unlock(&slave_lock)
  i2c_imx_bus_busy()
  write I2CR (clears IEN & IIEN)  <-- disables controller mid-transfer

If another master addresses the slave in this window, i2c_imx_stop()
disables the controller and i2c_imx_slave_init() resets the registers
mid-transfer while slave_timer stays armed.

A lingering master byte completion before I2SR_IBB clears can also enter
i2c_imx_slave_handle() and deliver a bogus I2C_SLAVE_WRITE_RECEIVED event.

Clearing I2CR_IIEN inside i2c_imx_end_xfer() under slave_lock and updating
the comment would prevent slave interrupts until i2c_imx_slave_init()
re-enables slave mode.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225104133.1249=
134-1-mehmet.fide@gmail.com?part=3D1
