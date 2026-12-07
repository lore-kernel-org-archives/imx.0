Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669957;
	b=GR3gnj43TCptiUn1MFAbDEMyyoE0cLTuQhCltkiG5rH0uYUqOQ/CFNepD0RcQXEaIlGF
	 O9W9Na09CuEwhUkeYLmWptPD5yP2wh75zBe/M0FwpZeanQ8NFM/KuGtHzLDvIPpKnr/qj
	 JtjXe5fgn0Ry0jD8eKlWmgRf1NFVLlRMXINs4bE34huiVoftkUIRa42fhi4oTSHSZofgg
	 VSjNNomhhMXpq3Rw+QPM+xlpwztanuZ1WuJflSfJA0jWNYaJfiXF7BB8WPgWaZODTK0YT
	 g64JVDe5qTqh5sW8PexAS+Y6TSDxjgSUM95ZW0uYDMdZnbmrfF3h6SGzeARn0nA8+Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669957;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=TxSchcZ9Q3Pd1a07jc3KesoxLPk0ImRRdVKJ3yhyvV0=;
	b=0no9F1Unlkb1TdopQzmx2jzM3ibYFeWbFjZoEFhyn+VS239FGr9teY8jzzOQUMQ/JPvJ
	 iuDen1GnWkkg8cUFbdx2klWNvdFxyiqXnxAytcYMeqZ1iuAhqiI5QVOggHjVBrl4HizCh
	 nMRnekHzVwjyqao01FOdbo6JbhTT57r54Q2lw9Sl9VO3xdHWFSqOblq3HjFS4EQCNu4iI
	 jg0r0ppAD/2vMdjWTy6YzmOM9PHR5KA6R5jlt71WvA/Uc/0iNyHLTvWOl+NRLboRLlPol
	 9Hjke8EcKWmarMXiI4fkGgQfRY+GOZP7fpT0YDAoRHPBaV2hEJDjdJVn3HCXOMAaQRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NGmJtLSE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A864606A32D
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 18:59:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NGmJtLSE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE6191F00936;
	Mon,  7 Dec 2026 18:59:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796669956;
	bh=TxSchcZ9Q3Pd1a07jc3KesoxLPk0ImRRdVKJ3yhyvV0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NGmJtLSEpwdndyz0lACQVOm0kPf72fw6JFZSJn0Zmc6BIVzloyhUVK+Vu9WC4EmYY
	 TyaeVvcBYWiDb9eBx1L0yxCy5b3UEtnBMl3jdzx6y2YYvmG/2JWrjv0iBEsic9sCTS
	 eGlu+i6oTI68ferLlZqSWwj7uXgxRRO7F+qR6OCohXGJT+HwsBeKv+fyDAZJ6dVdlo
	 AkxBcekwS1TPX5NatBprUDibgJhMGA+KhYGqazkEIHiu4Qi0Zikub+hsfFzp8HeG6J
	 /f7sFLmqHIw6r5F1m2vw+EAinHFjYhQs21ndwdq1xOYNdtxKigpBB1dhyBGkpDpSA8
	 EkM+H/lTNIbAg==
Message-ID: <sashiko-outbox-254808@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/4] i2c: imx: do not carry the interrupt status over
 to the next transfer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mehmet Fide" <mehmet.fide@gmail.com>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261207172344.3616028-2-mehmet.fide@gmail.com>
References: <20261207172344.3616028-1-mehmet.fide@gmail.com>
 <20261207172344.3616028-2-mehmet.fide@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 18:59:16 +0000
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] i2c: imx: i2csr cleared before i2c_imx_start() races with
  i2c_imx_isr()
--

commit 0ddb2ed7c4b0b3f4259d96372902f671a7b7b6b6
Author: Mehmet Fide <mehmet.fide@screeningeagle.com>

i2c: imx: do not carry the interrupt status over to the next transfer

This commit clears i2c_imx->i2csr at the start of i2c_imx_xfer_common()
so that a stale interrupt status from a failed DMA transfer is not seen
by the next transfer.

> diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
> index 89f2b764bbc49..f20727ffb5cec 100644
> --- a/drivers/i2c/busses/i2c-imx.c
> +++ b/drivers/i2c/busses/i2c-imx.c
> @@ -1657,6 +1657,8 @@ static int i2c_imx_xfer_common(struct i2c_adapter *=
adapter,
>  	if (result)
>  		return result;
> =20
> +	i2c_imx->i2csr =3D 0;
> +
>  	/* Start I2C transfer */
>  	result =3D i2c_imx_start(i2c_imx, atomic);
>  	if (result) {

[Severity: Medium]
Can i2c_imx_isr() still repopulate i2c_imx->i2csr with a stale status
after this line clears it?

i2c_imx_stop() disables I2CR_IEN and I2CR_IIEN without calling
synchronize_irq(), and i2c_imx_isr() drops slave_lock before calling
i2c_imx_master_isr(). On SMP systems, an in-flight ISR from a timed-out
DMA transfer can write the old status after the next transfer clears it:

CPU0                              CPU1
i2c_imx_dma_write() (times out)
i2c_imx_stop()
  disable I2CR_IEN / I2CR_IIEN    i2c_imx_isr()
                                    read I2SR (I2SR_IIF set)
i2c_imx_xfer_common()
  i2c_imx->i2csr =3D 0
                                    i2c_imx_master_isr()
                                      i2c_imx->i2csr =3D status
                                        <-- stale I2SR_IIF
i2c_imx_dma_read()
  i2c_imx_trx_complete()  <-- returns early

The next DMA read then returns early in i2c_imx_prepare_read() ->
i2c_imx_trx_complete() and silently returns 0xff bytes without error.

Separately, i2c_imx_isr() is registered with IRQF_SHARED and only
checks I2SR_IIF, not I2CR_IIEN. Because i2c_imx->i2csr is cleared
before i2c_imx_start() clears hardware IMX_I2C_I2SR and before the
bus-recovery retry, a shared IRQ can also repopulate i2c_imx->i2csr.

Clearing i2c_imx->i2csr inside i2c_imx_start() right before enabling
I2CR_IIEN, together with synchronizing against in-flight ISRs in
non-atomic i2c_imx_stop(), would close both windows.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207172344.3616=
028-1-mehmet.fide@gmail.com?part=3D1
