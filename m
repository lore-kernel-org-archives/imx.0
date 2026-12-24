Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798090054;
	b=IUtSJtEtUvSkWL/yed2gZJCnk6L+UjxSZATiFijkk8xhcnbcFZLDteIhqfcMPDl3RKXy
	 ExR/VS20FeXNF8eDx7fshcN6pKDKVpmvCB4TKinb2ArLGbdw/8kKukjgaw6IosFptuNRn
	 vFe6PKvTN8xryDZW0ib3VHP3r1mqUVXvX0I/y8KToPqVcT4VpOoatuxht0T0aqyKshgkt
	 sy/hARv4zAQbCVraluOi7NCYxfMlfO8eQKR2ToyDnGlI6xrRhVW6r2uj7CiaO0+x2hthX
	 I+r2vGEBOqjRvHX418j7dufyzWITZr1rg+tdaV6RBoJaZUC3xcQCdwFaiTtqGu4uvWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798090054;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=flpYYoBQCeGUFE1eWOuFNhS65G3hNsNECl1wKd4Uov4=;
	b=MJV+ljLfDWtTyQ1CQAT37uaiaMGoegjwCWGt7v9sdhEgSXrz7he9mlxnVp1qkRZ7XzCI
	 RcYkprXdkdWx7mZI7aqFvNxLFlNhE5q6jr4KSVLkOeVNFEgMohK2dGsnlB1QW1pvQWaod
	 QApOlCFG/eMMXA2VhMPJ0JkinhwzbPyU3GEENy9aHQJMVjxzcq6+gIcIr5AmR+J5X/G4b
	 0HUaPS4Ckpe3vKKkxyA7ZCI1oln2wDLeE8TYZBZdwUJjsb3AU1fiKSHAKGbSI2c6Wt59k
	 r57eI4EriG3/tvJg//O6fDqd1ZzgcKQxaQ9p29x/0e3JyC442sKKqG2pPLpYIHdlE2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L7ALXbEs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2A6D606A31A
	for <imx@lists.linux.dev>; Thu, 24 Dec 2026 05:27:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L7ALXbEs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A27F1F000D9;
	Thu, 24 Dec 2026 05:27:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798090054;
	bh=flpYYoBQCeGUFE1eWOuFNhS65G3hNsNECl1wKd4Uov4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=L7ALXbEs3rNBvtvx0z/ZhK4qcTMJP5A3RkitqfPSnKDvejh9CxmapH77PVgA7sG6P
	 dg29q80Rte64DeDADK/wWT2vjOp/6p4ZyHmEmkNa0+W/hMrzch2P5yMPcVwjlEJ/Su
	 MCv+FvJCRyQUHU7NEutVPJCEu+zGittfCfLzU6hd0Vof6KJrAwDjVCAGJU8VvKwIil
	 evNTrEFjb+HVC4NeMWr0Iypv+2r66Zuu0f7raTif2oRCjAK1QB04HKCDG9nQ3ujYCO
	 zvT7YEgtPcaFKTqoGQxm+DTof1KZjvX6dgtStHk0q5sc0SG6AIMvlguiN5BqxAxf71
	 tmdW3mrY0ux0w==
Message-ID: <sashiko-outbox-286895@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] spi: imx: Disable interrupts on PIO transfer timeout
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuichiro Goto" <goto@k-tech.co.jp>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261224051718.108597-1-goto@k-tech.co.jp>
References: <20261224051718.108597-1-goto@k-tech.co.jp>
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
Date: Thu, 24 Dec 2026 05:27:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] spi: imx: unsynchronized intctrl(0) on PIO timeout leaves ISR
  UAF open
--

commit fae713a80cc091d177e0350fe65631c7a22607d7
Author: Yuichiro Goto <goto@k-tech.co.jp>

spi: imx: Disable interrupts on PIO transfer timeout

This commit disables SPI controller interrupts in spi_imx_pio_transfer()
when a PIO transfer times out before resetting the controller.

> diff --git a/drivers/spi/spi-imx.c b/drivers/spi/spi-imx.c
> index 90d5b635c3822..0c2dc05f60bd3 100644
> --- a/drivers/spi/spi-imx.c
> +++ b/drivers/spi/spi-imx.c
> @@ -2012,6 +2012,7 @@ static int spi_imx_pio_transfer(struct spi_device *=
spi,
>  						transfer_timeout);
>  	if (!time_left) {
>  		dev_err(&spi->dev, "I/O Error in PIO\n");
> +		spi_imx->devtype_data->intctrl(spi_imx, 0);
>  		spi_imx->devtype_data->reset(spi_imx);
>  		return -ETIMEDOUT;
>  	}

[Severity: High]
Can spi_imx_isr() still race with this timeout path and write to a freed
rx_buf?

Neither spi_imx_pio_transfer() nor spi_imx_isr() holds a lock, and the IRQ
from spi_imx_probe() is not saved in struct spi_imx_data, so nothing disabl=
es
or synchronizes the IRQ on timeout.  On SMP, spi_imx_isr() can still run
after intctrl(spi_imx, 0) while __spi_sync() frees ctlr->dummy_rx:

CPU0                                    CPU1
spi_imx_pio_transfer()
  wait_for_completion_timeout() =3D=3D 0
  dev_err(...)
                                        spi_imx_isr()
  intctrl(spi_imx, 0)
  reset(spi_imx)
  return -ETIMEDOUT
__spi_sync()
  kfree(ctlr->dummy_rx)
                                          spi_imx->rx(spi_imx)
                                            <-- use-after-free
                                          intctrl(spi_imx, MXC_INT_RR)

If the concurrent spi_imx_isr() sees count =3D=3D 0 and txfifo !=3D 0 after
intctrl(spi_imx, 0) runs, it also calls intctrl(spi_imx, MXC_INT_RR) and
re-enables receive interrupts with dangling buffer pointers.

Saving the IRQ in struct spi_imx_data and bracketing intctrl(spi_imx, 0) and
reset() with disable_irq()/enable_irq(), or serializing spi_imx_isr() and
timeout cleanup with a spinlock, would close this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224051718.1085=
97-1-goto@k-tech.co.jp?part=3D1
