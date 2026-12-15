Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360320;
	b=STnsJpXhMYP2ZtOh7qn4AKcm7ReoYLu5hHDtmvlXZLU25+zEAWi5HTBa23aeyaoa9D13
	 WZsaqApGmqHlDVZdZPi7Eg0ta3uAtBBSFtE3luFOtxaLi4Rp3h1nMOH0ghkDhA6j/2ZC+
	 GJpk43ChSuq+rBHKtAGKuEC94wVKq8y0HuVqUOkMBh1ebOZhOrLrIyBn04Y801L3+DjIh
	 T2UY9xOmQF3Ambfta/t51q4MCjZGkh8aeERQWS7tk/TWyfP0/Vj+J8xC5MoCbu9unXgui
	 +M1CyIm5UF5RyldAt9yoU7rzS+3QSlaoXAaR0aJzIIkzL3YA5009bY/GOijHYlV3uog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360320;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xOHfdvRmnSCP6c6FCG2u1CfAzsVG2He6m6puqOqwAz0=;
	b=vEJldl0v/rQTbB+fn61h/h0P22Gtq1QrQcdLmNLwaUPpX57/xQZe8uOedDNmbSGks6Rl
	 a1VLSOR6tnkn3l1YURYEna0xYzoQVvJPy7XB1qeaUaDKw83e2+alj2nruyJhqQfgC+UOZ
	 hY6s06Loj3HEFiHsLhBHTd95hC9lsUY048cVQtOBt2iMIIsDhBe54n7Ta4Kp6FfNgcJSd
	 HhFpYAsv97xSk+XhLoBsJuwmpwO083LNIBcAqTe8a3ghrbMs2FOkeOBWzfBM3wwzDKmx4
	 3h3mCclD8cwM+loax35drD7q8XdRZnAw9IYyM0Z++DW+SGdK19XCJp+GOtDqV3KDmBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oGKkgXKE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40C40606A32C
	for <imx@lists.linux.dev>; Tue, 15 Dec 2026 18:45:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oGKkgXKE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B22761F01569;
	Tue, 15 Dec 2026 18:45:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797360319;
	bh=xOHfdvRmnSCP6c6FCG2u1CfAzsVG2He6m6puqOqwAz0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oGKkgXKEh/FQRER2d1a+XHgTzHHteZnaS7tP07qnaqJzHLzRgajddIWV+m9vn4ovv
	 NoDpmtXKvvm+19vv57s3of57LZF+KahaDCfP+I1VbN73iWQSvySARG6L7stE1PQWt4
	 /tHJlwsom3PkCZLw79U8PDB5+Mr1SBjssYNcRO6IkBgrtDMYvCkrPCEFkQTGdpToxC
	 NVnUqgK6rj08Hzybt4+J7zTQKGIUcHQUXcm4CBda9tUBV1LufvgYbc6gteFbmIk0m9
	 yndEYUZM1rCrMNZUaef1XrHbvNbooXfHeKkHJfFtxZs8jd0a2O8a4vZA/l4IPnlhbW
	 QDIoodl1G2KWw==
Message-ID: <sashiko-outbox-271251@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/2] i2c: imx: wait for the interrupt handler when a
 transfer stops
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mehmet Fide" <mehmet.fide@gmail.com>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261215182952.2883404-2-mehmet.fide@gmail.com>
References: <20261215182952.2883404-1-mehmet.fide@gmail.com>
 <20261215182952.2883404-2-mehmet.fide@gmail.com>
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
Date: Tue, 15 Dec 2026 18:45:19 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] i2c: imx: unconditional synchronize_irq() in i2c_imx_stop()
  stalls shared IRQs
- [Low] i2c: imx: missing MMIO readback before synchronize_irq() in
  i2c_imx_stop()
--

commit eecd69aebdf8d246eaa0db17500539cd9af6dd96
Author: Mehmet Fide <mehmet.fide@screeningeagle.com>

i2c: imx: wait for the interrupt handler when a transfer stops

This commit stores the platform IRQ number in struct imx_i2c_struct and
calls synchronize_irq() at the end of i2c_imx_stop() for non-atomic
transfers.

> diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
> index fbfabceb29ac5..ae2ff8689435c 100644
> --- a/drivers/i2c/busses/i2c-imx.c
> +++ b/drivers/i2c/busses/i2c-imx.c

[ ... ]

> @@ -769,6 +770,9 @@ static void i2c_imx_stop(struct imx_i2c_struct *i2c_i=
mx, bool atomic)
>  	/* Disable I2C controller */
>  	temp =3D i2c_imx->hwdata->i2cr_ien_opcode ^ I2CR_IEN;
>  	imx_i2c_write_reg(temp, i2c_imx, IMX_I2C_I2CR);
> +
> +	if (!atomic)
> +		synchronize_irq(i2c_imx->irq);
>  }

[Severity: Medium]
Can calling synchronize_irq() unconditionally in i2c_imx_stop() stall
sibling controllers that share the same IRQ line?

i2c_imx_stop() runs at the end of every non-atomic transfer in
i2c_imx_xfer_common(), including successful PIO transfers.  i2c_imx_probe()
registers the IRQ with IRQF_SHARED, and Layerscape SoCs like LS1028A wire
pairs of i2c-imx controllers to a single GIC SPI.

Because synchronize_irq() synchronizes the whole shared irq_desc, every
transfer contends on desc->lock with IRQs disabled, spins while a sibling
hardirq is active, and under PREEMPT_RT or threadirqs waits for unrelated
threaded handlers to finish.

Synchronizing per-controller state under a per-controller lock such as
i2c_imx->slave_lock, or restricting synchronize_irq() to DMA or error
paths, would avoid stalling normal transfers and sibling controllers.

[Severity: Low]
Does synchronize_irq() need an MMIO readback of IMX_I2C_I2CR first to
flush the posted write?

imx_i2c_write_reg() uses writeb(), which on ARM64 Device-nGnRE mappings
is a posted write that can still be in flight when synchronize_irq()
checks the GIC.  If i2c_imx_bus_busy() times out or is skipped, I2CR_IIEN
stays enabled until that write lands at the controller.

The controller can then assert an interrupt just before the disable
arrives, letting i2c_imx_isr() run after synchronize_irq() returns and
overwrite i2c_imx->i2csr on the next transfer.

Calling imx_i2c_read_reg(i2c_imx, IMX_I2C_I2CR) before synchronize_irq()
flushes the posted write.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215182952.2883=
404-1-mehmet.fide@gmail.com?part=3D1
