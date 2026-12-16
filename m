Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797397266;
	b=SCjn+RhRGA6QNe2PYdGFrS3QK/ytuSs/SYsqhg+FuHB2E68Q/BQLroPSRFu+B5ar49c7
	 xesQI+oft/48g5Rr3VqbOc7F6UboBLCNaa1tibMqMTNeHXXFwCyUBtVrw25y4tjbR+f64
	 oyzHKNXnUMX88M0pBvec8PimkaSFxqftHXDf3qYVq0dWQoj4Rpve2BgzjRUHtHm8D9w38
	 B/dLvD1Lcq/du9nqFExQC54OAAS8deXDT1m/8nBMSpsYWccwOkBMbBEjLy0a2NU6pJimz
	 xfIo2vAi463yFGgmA0ofBf+8qITEio0stgnGnmCItuf9UN+wej7ne4LAVmUdVSs0trQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397266;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wwdBw3wJ4afh1YsqBuXItqfp092aRAfaxuBDEDGkyDI=;
	b=LreEwce2Au9BIZuzUiFI2hWIcLNIZG8F6XmOUpK1MJCieUdxCiUI76KmOXrbtbo0Kqs9
	 msAOzUfg5PELc/l9mpe6AxtNXi9UJBKrOZNJz8AB/Wdmiwg/ojS7OhZFWtBn1K+riJmu1
	 LQfPcKT6lQpC8eVe2dzIwIvvzbPMullER26gywlZ7U6Y3L0+kPcPmgv/h5/4V+Zg6tnoS
	 vhUYmfW60sG5wc2ZwZT4y8fkRwDnhSwWQHkHwgB9sMkP95Si3kh7CbewXVjRSzdxYj6Dm
	 ImTGkaYAivHVu9S/3SZQEtFRiwG0tP5NMqi+RpHARLB6eHeHdAfXK+3fbXfQgT6taBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nCvmaggC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A9BD606A324
	for <imx@lists.linux.dev>; Wed, 16 Dec 2026 05:01:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nCvmaggC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E0151F01562;
	Wed, 16 Dec 2026 05:01:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797397266;
	bh=wwdBw3wJ4afh1YsqBuXItqfp092aRAfaxuBDEDGkyDI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nCvmaggCelrUJbrVZfk2P9AMj6OJWamzmqB1/hWhke/MwgLP5nXPpRthLgZYms7vi
	 ucbBG4jBqs6KtM7/B/g8TS7o/ms1HH4dEXphGX9nIVOsm92lcEHKVSHV49rFGYLzyk
	 oXz3ft5spjiAVd+gVH+9VMRylkagbmzssltXsT5NA/5S3ImhUdfRtqfIJtpM3UZtRx
	 uSSUx+qprx8WdXTbvfoW3dXNwys3rRAIeOI6+SgsoVLz7NFhuEMi3jC6rG0DbldtdC
	 E1RU22gkAwPaeiy7rggPtaPv7WuQs9skDJuG9CLFTPvMioiYT2909ysVBA8/3WpjDI
	 HXn3frDGhZUzg==
Message-ID: <sashiko-outbox-272125@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v4 2/3] net: fec: ptp: guard PTP register accesses
 when PTP clock is disabled
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yaohan Li" <shunsheng1218@gmail.com>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261215050030.1809001-3-shunsheng1218@gmail.com>
References: <20261215050030.1809001-1-shunsheng1218@gmail.com>
 <20261215050030.1809001-3-shunsheng1218@gmail.com>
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
Date: Wed, 16 Dec 2026 05:01:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: fec: tmreg_lock contention in fec_pps_interrupt() MMIO
  polling loop
--

commit 5e4fa3e20b583ebc88b4550946c428295a1833fa
Author: Yaohan Li <shunsheng1218@gmail.com>

net: fec: ptp: guard PTP register accesses when PTP clock is disabled

This commit adds fec_ptp_clock_off() to disarm FEC_TCSR and cancel
perout_timer before gating clk_ptp, and guards the remaining PTP
register access paths under fep->tmreg_lock when fep->ptp_clk_on is
false.

Link: https://lore.kernel.org/all/AS4PR04MB9338FA575C86EB22B071D85588572@AS=
4PR04MB9338.eurprd04.prod.outlook.com/
Link: https://lore.kernel.org/all/sashiko-outbox-256326@kernel.org/
Link: https://lore.kernel.org/all/AS4PR04MB93388C602C9956393B26A6BB88552@AS=
4PR04MB9338.eurprd04.prod.outlook.com/
Link: https://lore.kernel.org/all/179684288104.3148.2757972105626924328@ker=
nel.org/
Link: https://lore.kernel.org/all/179723042794.3136.11401010496797351553@ke=
rnel.org/
Link: https://lore.kernel.org/all/AS4PR04MB9338ADECB38BC89B9337DD2388502@AS=
4PR04MB9338.eurprd04.prod.outlook.com/

> diff --git a/drivers/net/ethernet/freescale/fec_ptp.c b/drivers/net/ether=
net/freescale/fec_ptp.c
> index 2e634d3effddb..cadc4dc087939 100644
> --- a/drivers/net/ethernet/freescale/fec_ptp.c
> +++ b/drivers/net/ethernet/freescale/fec_ptp.c

[ ... ]

> @@ -687,9 +720,15 @@ static irqreturn_t fec_pps_interrupt(int irq, void *=
dev_id)
>  {
>  	struct net_device *ndev =3D dev_id;
>  	struct fec_enet_private *fep =3D netdev_priv(ndev);
> -	u32 val;
>  	u8 channel =3D fep->pps_channel;
>  	struct ptp_clock_event event;
> +	irqreturn_t ret =3D IRQ_NONE;
> +	bool pps_enable =3D false;
> +	u32 val;
> +
> +	spin_lock(&fep->tmreg_lock);
> +	if (!fep->ptp_clk_on)
> +		goto unlock;
> =20
>  	val =3D readl(fep->hwp + FEC_TCSR(channel));
>  	if (val & FEC_T_TF_MASK) {

[ ... ]

> @@ -704,16 +743,19 @@ static irqreturn_t fec_pps_interrupt(int irq, void =
*dev_id)
>  		/* Update the counter; */
>  		fep->next_counter =3D (fep->next_counter + fep->reload_period) &
>  				fep->cc.mask;
> +		pps_enable =3D fep->pps_enable;
> +		ret =3D IRQ_HANDLED;
> +	}
> =20
> -		if (fep->pps_enable) {
> -			event.type =3D PTP_CLOCK_PPS;
> -			ptp_clock_event(fep->ptp_clock, &event);
> -		}
> +unlock:
> +	spin_unlock(&fep->tmreg_lock);

[Severity: Medium]
Can acquiring fep->tmreg_lock in fec_pps_interrupt() introduce lock
contention and hardirq latency when hardware timestamping is active
alongside PPS or PEROUT?

fec_pps_interrupt() now holds fep->tmreg_lock across the cross-clock-domain
FEC_TCSR write/readback polling loop.  That same lock is taken on every
received packet in fec_build_skb() -> fec_enet_hwtstamp() whenever RX
hardware timestamping is enabled, and held across udelay(1) in
fec_ptp_read() on FEC_QUIRK_BUG_CAPTURE SoCs.

On SMP i.MX systems, NAPI packet timestamping can spin behind the hardirq
MMIO polling loop, while hardirq FEC_TCCR reloads can stall behind
per-packet NAPI locks and udelay(1) clock reads, risking missed compare
reloads under short PEROUT periods and degrading timestamping throughput.

Since fec_pps_interrupt() does not touch fep->tc or FEC_ATIME* and
fec_enet_hwtstamp() does not touch FEC_TCSR/FEC_TCCR or ptp_clk_on, a
separate PPS/channel lock or synchronize_irq() in fec_ptp_clock_off()
after disarming FEC_TCSR would avoid contending with per-packet
timestamping.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215050030.1809=
001-1-shunsheng1218@gmail.com?part=3D2
