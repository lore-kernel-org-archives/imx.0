Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798302954;
	b=LWaJLpktQRe9w5qGaOxdk7jiqcnaSRjxCdH7bCiuDM4hYIdKm4tAdFmdFEvzO8PlRFtY
	 IJKi1Hp0haS0hXmOME74cZdZXpNAloiCsXBzJx95paN7YHyw8S0ns7UamdBjUaaiReZaT
	 Dpugr1DjQP8/6XcGiOA/PtQpBdo5rgQFvA/pwbumlOHxzpgjSJ6QKp2y5CX1OtX0vpR6L
	 uWihbIP2jkT5d6sDGdhv1fv796L35eg+tUgX8EyXLiDP+9JzijwvrmHfQ6cmbn6bjcAYy
	 p6NINCjyCEa5O0vkCZtjVEkMchl6zYndj177b8fjUyZKEFPzvhFEyk7KpCnuCbDy2oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798302954;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=erwMdJToM0b2gRSenMvNsODcBgiaCAyhHcftSpjin6M=;
	b=Mlr801PG+tRjb4GzL2ztmQLyN+nY98TQ9MPcpM6nM3Ir9xpEmI++HYKHrFpAupzEoI4E
	 KteD31X28JX+Js9GtQCO1Pk9RcV2zJg2S7vEx8ZtTnVkMZx7bRNXWn8m8sHqC1DecaPle
	 pSBwCf73wxTrcrkfOYu/EiOAxo3tHilKW10uxZnQLI1EpIsXO5mCbyUZTCIuvEMhZFbue
	 9nk29RRTV2k/3tcQClgSBTdMpgoluLPRCTi3HNrcGyr6aSgtE5TNTO811alQS6GI9dhq9
	 gTlhwKa9QwnlwKTgagXgUdiqW/oEDt+LRBHUqZQ/AXgZmpLktMV83Z5vtTlxy4wu48A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TJyAp7nn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BFD6606A31A
	for <imx@lists.linux.dev>; Sat, 26 Dec 2026 16:35:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TJyAp7nn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F2471F000D9;
	Sat, 26 Dec 2026 16:35:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798302954;
	bh=erwMdJToM0b2gRSenMvNsODcBgiaCAyhHcftSpjin6M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TJyAp7nnIBgnl25oQaHe1oZqLwYchOlIZBm/KsK5fS/8UuYaXQzgfZZ0Uj5w+IWhH
	 xFFjYuMG/1Op2ia/6Hg4kEfLbFAXJrArugAtFdRwrTSc/omFALH0qpsgle8EaSfHFJ
	 DFg3vbPZQMW6NIi4AURRF9RxPzfZexCNgQux87DqBiNe9O26pXCwtrUjKoJCDSum6C
	 dgAv3ljWldcG0Dd1Lh+t8doTD2H2no/HZkQRD1/s09e/T9z3/zqm77T9Y9IxEDN2+f
	 8FZnrQJuo8lqqzbDbroLEuz47k4gEWJzXG+wk5/vc5EYisgb+gFnuow482higNYETr
	 eBRUrzDy2wjQw==
Message-ID: <sashiko-outbox-289093@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 2/2] i2c: imx: return -ENXIO at once when a DMA write
 is not acknowledged
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mehmet Fide" <mehmet.fide@gmail.com>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261226162231.1483233-3-mehmet.fide@gmail.com>
References: <20261226162231.1483233-1-mehmet.fide@gmail.com>
 <20261226162231.1483233-3-mehmet.fide@gmail.com>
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
Date: Sat, 26 Dec 2026 16:35:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] i2c: imx: race on stale dma_transfer_dir in
  i2c_imx_master_isr()
--

commit ec1c267fbe3041be4ce1f39fafadfb4aff408b9c
Author: Mehmet Fide <mehmet.fide@screeningeagle.com>

i2c: imx: return -ENXIO at once when a DMA write is not acknowledged

This commit completes the DMA wait from the interrupt handler when a DMA
write gets a NACK, and checks I2SR_RXAK after the DMA transfer finishes
so that i2c_imx_dma_write() returns -ENXIO instead of timing out.

> diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
> index d541c4e4f7cb1..f20f88ab102a6 100644
> --- a/drivers/i2c/busses/i2c-imx.c
> +++ b/drivers/i2c/busses/i2c-imx.c
[ ... ]
> @@ -1150,6 +1156,11 @@ static irqreturn_t i2c_imx_master_isr(struct imx_i=
2c_struct *i2c_imx, unsigned i
> =20
>  	case IMX_I2C_STATE_DMA:
>  		i2c_imx->i2csr =3D status;
> +		if ((status & I2SR_RXAK) && (ctl & I2CR_DMAEN) &&
> +		    i2c_imx->dma->dma_transfer_dir =3D=3D DMA_MEM_TO_DEV) {
> +			i2c_imx->state =3D IMX_I2C_STATE_FAILED;
> +			complete(&i2c_imx->dma->cmd_complete);
> +		}
>  		wake_up(&i2c_imx->queue);
>  		break;

[Severity: Medium]
Can this check read a stale dma->dma_transfer_dir from an earlier DMA
write during a DMA read?

After a DMA write, dma->dma_transfer_dir stays DMA_MEM_TO_DEV.  On a
subsequent i2c_imx_dma_read(), i2c_imx->state is set to IMX_I2C_STATE_DMA
and i2c_imx_prepare_read() enables I2CR_DMAEN and issues the dummy I2DR
read before dma->dma_transfer_dir is updated without holding slave_lock:

CPU0                                 CPU1 (<hardirq>)
i2c_imx_dma_read()
  state =3D IMX_I2C_STATE_DMA
  i2c_imx_prepare_read(..., true)
    write I2CR (I2CR_DMAEN)
    dummy read I2DR
                                     i2c_imx_isr() -> i2c_imx_master_isr()
                                       sees stale DMA_MEM_TO_DEV
  dma_transfer_dir =3D DMA_DEV_TO_MEM
  i2c_imx_dma_xfer()
    reinit_completion(&cmd_complete)
    dma_async_issue_pending()
                                       state =3D IMX_I2C_STATE_FAILED
                                       complete(&cmd_complete)  <-- spurious
  i2c_imx_dma_wait()
    returns 0, dma_unmap_single()    <-- unmaps active RX DMA buffer

If an interrupt with I2SR_RXAK set fires in that window,
i2c_imx_master_isr() marks the state failed and completes cmd_complete.
Since dma_transfer_dir is now DMA_DEV_TO_MEM, i2c_imx_dma_wait() skips
dmaengine_terminate_sync() and unmaps msgs->buf while RX DMA is active.

Checking ctl & I2CR_MTX in i2c_imx_master_isr() (since
i2c_imx_prepare_read() clears I2CR_MTX when enabling I2CR_DMAEN) or
updating dma->dma_transfer_dir before i2c_imx_prepare_read() would avoid
this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226162231.1483=
233-1-mehmet.fide@gmail.com?part=3D2
