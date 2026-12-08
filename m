Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796754656;
	b=is3QkiyLPicKqUF/hpNw50TthQ83Em7PGgBLk+RXEja1lhu8Jd3GjLVboqlU0FGOHnKV
	 MH5cklJAVsAS4hU9rFYRG13wgO5I/WQ4k/tEKqe0baKhsTgWBckbfhDod8DY1gX+F0CjF
	 3VrBgX/DC3hpz8+Tfb3FdaHY6Lw3F2vn5CB8dfXk6mPSM8r8icg6j/EsGMhsVbORJKpU3
	 0Nr6W0g+92efMu8gzu/IRy1NPFbIhi3NpA+fTJrmLYFO3MhGSRRfJzQVPJHVvm5IKJrwI
	 1k0S+B9dtLPP6UaHLXiPkjbutWaNy2AZ6zlw2Uy7gwy6oK+5GZu8XcNtHe/tWkUtgZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754656;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0HrbrZfb19mSB36yHn2FuAP4Yj1r0cOkP6f8xLtjI+w=;
	b=2ZCzVzxDlyY9ijB/Ox2bvgHs6AUMTeA40ahfnRP/Htm9qUqo+54ayFSY2+FiTwrVMTcu
	 vHgDaHt7Uo8RrM+HVGj9qnu7vJscqc8doOXdapLSGXZbL5gwNLejYEh7CUOlG/tY5xww3
	 Lk9ezHURFkKKjUdZmTLfruG82vt/x7U4wrSKjAHJKND7gOohWzSe3ZigbqCiIG8U1BgUf
	 5wi3JNIQrrYCTleg3qykpV6hGZ+FAsuzioQ8Fi5fQKhOokMJZz+YF3PwncwDx030mBKV+
	 6IHO3gRHBEHnx6vJOWy5qkucjtdNHHr8NU3qzkbIjXBpzO/Ho+2PoxQ/qbSX/bfNDbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lEunwwLq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0451606A31D
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 18:30:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lEunwwLq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BFFD1F0092B;
	Tue,  8 Dec 2026 18:30:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796754656;
	bh=0HrbrZfb19mSB36yHn2FuAP4Yj1r0cOkP6f8xLtjI+w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lEunwwLqRSExjLZb9bWgTDNpfxbResGLUgZ3JyKDMjtL7ghp24ONu9BJ+yCQD0ZSX
	 XXMDRDNeGp9+9J2ZgM3AcQZvjmJt8Gx1ksTEAl0cg84kRG/hO2WFh9eH5SXmPPxD+G
	 7PouoOp2wBLDU4s3UcgWO4hrGEHHIRCfisX8BSFqFgLEMtXWdt1FOWnUw4R6fihsXv
	 JqQu6/IBGqrvumU4AV0ZjoEta79eIYkFHHiqcLjEL/QnpH1S98psEVmO1Osdbegb9S
	 xURVkh5dtteWpPBhAOar7Sevb8jDz9dWz3M3SO4K3TIg0MTrhSqV8L7HFpohPsD9mO
	 R6VZyUwwFH/Wg==
Message-ID: <sashiko-outbox-257254@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/4] i2c: imx: return -ENXIO at once when a DMA write
 is not acknowledged
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mehmet Fide" <mehmet.fide@gmail.com>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261208181036.1795541-5-mehmet.fide@gmail.com>
References: <20261208181036.1795541-1-mehmet.fide@gmail.com>
 <20261208181036.1795541-5-mehmet.fide@gmail.com>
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
Date: Tue, 08 Dec 2026 18:30:55 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] i2c: imx: unsynchronized complete() in i2c_imx_master_isr()
  races next DMA
- [Medium] i2c: imx: polled NACK return in i2c_imx_dma_write() races
  with pending IRQ
- [Low] i2c: imx: unlocked data race on i2csr in i2c_imx_dma_wait()
--

commit 73d88eace5c248e19f788fd0a066e34419c443fd
Author: Mehmet Fide <mehmet.fide@screeningeagle.com>

i2c: imx: return -ENXIO at once when a DMA write is not acknowledged

This commit completes the DMA wait from i2c_imx_master_isr() when a NACK
occurs during a DMA write so i2c_imx_dma_wait() returns -ENXIO instead of
timing out, and checks I2SR_RXAK after the last DMA byte before sending
the final byte via the CPU.

> diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
> index fbfabceb29ac5..59aa9240eee5e 100644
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
> =20
>  	if (result)
>  		dmaengine_terminate_sync(dma->chan_using);

[Severity: Low]
Is this unlocked read of i2c_imx->i2csr safe against a concurrent write
in i2c_imx_master_isr()?

When the penultimate byte (msgs->buf[msgs->len - 2]) is NACKed,
i2c_imx_dma_callback() calls complete(&dma->cmd_complete) as soon as DMA
writes that byte to IMX_I2C_I2DR, waking i2c_imx_dma_wait() with no
happens-before ordering against i2c_imx_master_isr().

Concurrently on another CPU, the controller finishes shifting the byte
out, raises the NACK interrupt, and i2c_imx_master_isr() performs an
unmarked store to i2c_imx->i2csr outside slave_lock.  Both outcomes still
return -ENXIO, but this introduces a KCSAN data race; using
READ_ONCE()/WRITE_ONCE() or a shared lock avoids it.

[ ... ]

> @@ -1123,6 +1127,9 @@ static irqreturn_t i2c_imx_master_isr(struct imx_i2=
c_struct *i2c_imx, unsigned i
>  	switch (i2c_imx->state) {
>  	case IMX_I2C_STATE_DMA:
>  		i2c_imx->i2csr =3D status;
> +		if ((status & I2SR_RXAK) && (ctl & I2CR_DMAEN) &&
> +		    i2c_imx->dma->dma_transfer_dir =3D=3D DMA_MEM_TO_DEV)
> +			complete(&i2c_imx->dma->cmd_complete);
>  		wake_up(&i2c_imx->queue);
>  		break;
> =20

[Severity: Medium]
Can a delayed or preempted i2c_imx_master_isr() call
complete(&i2c_imx->dma->cmd_complete) during the next DMA transfer?

i2c_imx_probe() requests the IRQ without IRQF_NO_THREAD, so under
CONFIG_PREEMPT_RT or threadirqs it runs as a preemptible IRQ thread, and
neither i2c_imx_dma_wait() nor i2c_imx_stop() calls synchronize_irq().
Because I2CR_DMAEN is still set when msgs->buf[msgs->len - 2] is NACKed,
i2c_imx_dma_write() can return early while i2c_imx_master_isr() is still
in flight with (ctl & I2CR_DMAEN) true:

CPU0                                    CPU1 (i2c_imx_isr thread)
----                                    -------------------------
i2c_imx_dma_write()
  i2c_imx_dma_wait() -> 0
                                        i2c_imx_isr()
                                          reads status (I2SR_RXAK),
                                          ctl (I2CR_DMAEN)
                                          i2c_imx_master_isr()
                                            i2c_imx->i2csr =3D status
                                            <preempted>
  polls I2SR_RXAK -> returns -ENXIO
i2c_imx_stop()
  disables controller (no sync_irq)
/* next DMA transfer starts */
i2c_imx_xfer_common()
  i2c_imx->i2csr =3D 0
i2c_imx_dma_xfer()
  reinit_completion(&dma->cmd_complete)
  starts TX DMA
i2c_imx_dma_wait()
  wait_for_completion_timeout(...)
                                        <resumes>
                                            complete(&dma->cmd_complete)
  wakes with i2c_imx->i2csr =3D=3D 0
  skips dmaengine_terminate_sync()
  dma_unmap_single(...)                 <-- unmaps active DMA buffer

Because i2c_imx->i2csr was already cleared to 0 for the new transfer,
i2c_imx_dma_wait() leaves result at 0, skips dmaengine_terminate_sync(),
and unmaps the DMA buffer while TX DMA is still running, risking DMA
use-after-unmap or IOMMU faults.

The delayed complete() can also race with the unlocked
reinit_completion(&dma->cmd_complete) in i2c_imx_dma_xfer(), or if
preempted earlier, overwrite i2c_imx->i2csr with stale I2SR_RXAK and
falsely fail a healthy write with -ENXIO.  Calling synchronize_irq()
before finishing a failed DMA transfer would prevent a stale ISR from
crossing into the next transfer.

[ ... ]

> @@ -1248,6 +1255,9 @@ static int i2c_imx_dma_write(struct imx_i2c_struct =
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
Can returning -ENXIO directly from this polling loop race with the
pending NACK interrupt in i2c_imx_stop()?

When msgs->buf[msgs->len - 2] is NACKed, the controller sets I2SR_ICF,
I2SR_RXAK, and I2SR_IIF and asserts the IRQ while I2CR_IIEN and
I2CR_DMAEN are still enabled.  Returning -ENXIO here skips waiting for
i2c_imx_isr() and leaves I2SR_IIF pending as i2c_imx_xfer_common() runs
i2c_imx_stop():

CPU0                                 CPU1
----                                 ----
i2c_imx_dma_write()
  polls I2SR: I2SR_ICF | I2SR_RXAK
  returns -ENXIO (IRQ pending)
i2c_imx_stop()
  clears I2CR_MSTA | I2CR_MTX
  i2c_imx_bus_busy() -> schedule()
                                     i2c_imx_isr()
                                       status has I2SR_IIF
                                       ctl has !I2CR_MSTA
                                       i2c_imx_slave_handle()  <-- misrouted

On adapters with a registered I2C slave, i2c_imx_isr() sees I2CR_MSTA
cleared and misroutes the master NACK IRQ into i2c_imx_slave_handle(),
delivering a bogus I2C_SLAVE_WRITE_RECEIVED event and arming slave_timer.

Even without a slave, i2c_imx_stop() disables I2CR_IEN without clearing
I2SR_IIF, so on a shared IRQ line (IRQF_SHARED) i2c_imx_isr() checks only
I2SR_IIF and can spuriously invoke i2c_imx_master_isr() with the latched
NACK status before the next transfer clears I2SR.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208181036.1795=
541-1-mehmet.fide@gmail.com?part=3D4
