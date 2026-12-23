Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797991014;
	b=y5USugtqxiBsM6eP9AZm036SJX1TUg2WqYZhgHNd+tqAowbLId4oqo4TKtzcDMYjR/QK
	 1+WM8C9VGOwmlPHFs/UTfbFiSpVlT04JH83sgZBh0l7Lt8L53CDzcpYUD1ObK5Q+tgZCY
	 kAvMVFrGq1ZDPHRJXhy09M1SsT4Df10ULsaV3rlT0RC2qD0CBxxy54jBcFw4joucgqQJ3
	 oZBJ3L80YO5AsPv6s0KATlOtK5PN0pUcvS8G8QOvcLybR9zA2X0cpgeHYgY+qq93OMlcG
	 6VPbcdCmosN0semevVcZqV5IpaSaGX0oV9GxW4ss6we7IoYVAWJupVTDTZERRPnCK3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797991014;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=E7qo7drcbAFkcSfya4B2TAwTFDaHIKXM6Si1+Olafq8=;
	b=JrZiyvGDQhUFVioJYFQEQXauaFjGUHQBb5GZRi+mLzK7MYqUR1xbLXAPnsOB5paKT8vu
	 4MPJR7MVv6x9RHBQ3rGvBlR2VrBZcfGmd1GAqqpt6q+NiTngi+cJ84IyHJliohkTReI0l
	 xXLUWxMMsy5NnjH9/C48N5vr2YUnEDnO0/40lWr6/sG80yeWv5HicRAK88UGYDKCSCn01
	 wNokNc4U7mxXQDcuIakgyebvITbXjE5AihPZDbtxZ+A8S9RfStufI/wnSHFe028Fy96qa
	 PBPzYfnpQMfUZ+Dh+N6qmw0uNPCOoE5s0IVqN7EqW4U68idPNySVUo6f4BP+m23ZWdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iFKksFgV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E25DB606A31A
	for <imx@lists.linux.dev>; Wed, 23 Dec 2026 01:56:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iFKksFgV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FE581F000D9;
	Wed, 23 Dec 2026 01:56:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797991013;
	bh=E7qo7drcbAFkcSfya4B2TAwTFDaHIKXM6Si1+Olafq8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iFKksFgVZeNkgQc1Tkf6l69Ufieph5Vda5PlRvCFiCZk9SYrxAwA3nNB3QNNgjOz5
	 FrycgJbe49bjhuHU412bJIdvFSirhZlGWAiRjPxezNTn3xMfWZipl3Rw2c/BWN6SBW
	 7PMCjgJIJvu3Y+O2Qv2OkVT6UX1m+YOwQrWsO+iTG6pNYr34rJ2SZEx9CidebdwsXZ
	 kKkk0nrK6qmH4OxBtuKKED6UD5aCjr0Lwx+ECZ1CLdoufwAhsrA/0zwBtucqRxByBK
	 ogLOvaRqxQ6sXO81FNQGLxANDwuIRkUmfKQHkTS3I2dOBwnDgDsc40gzm4LetMfnp6
	 TzpUb9e/omORA==
Message-ID: <sashiko-outbox-285246@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v5 2/3] net: fec: ptp: guard PTP register accesses
 when PTP clock is disabled
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yaohan Li" <shunsheng1218@gmail.com>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261222015624.1526804-3-shunsheng1218@gmail.com>
References: <20261222015624.1526804-1-shunsheng1218@gmail.com>
 <20261222015624.1526804-3-shunsheng1218@gmail.com>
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
Date: Wed, 23 Dec 2026 01:56:53 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net: fec: ptp: fec_pps_interrupt() omits ptp_present guard in
  probe unwind
- [Low] net: fec: ptp: fec_ptp_adjfine() ppb =3D=3D 0 bypasses ptp_clk_on
  guard
--

commit 7542f7284a9988e68073c022168a2daf45b84f2a
Author: Yaohan Li <shunsheng1218@gmail.com>

net: fec: ptp: guard PTP register accesses when PTP clock is disabled

This commit guards the remaining FEC PTP register-access paths against a
disabled PTP clock and adds fec_ptp_clock_off() and fec_ptp_stop_outputs()
to disarm the compare channel and cancel perout_timer before clk_ptp is
gated or the PHC is unregistered.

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
Link: https://lore.kernel.org/all/AS4PR04MB9338186FE9722C04EA90955088592@AS=
4PR04MB9338.eurprd04.prod.outlook.com/

> diff --git a/drivers/net/ethernet/freescale/fec_ptp.c b/drivers/net/ether=
net/freescale/fec_ptp.c
> index 2e634d3effddb..268715f764b0a 100644
> --- a/drivers/net/ethernet/freescale/fec_ptp.c
> +++ b/drivers/net/ethernet/freescale/fec_ptp.c

[ ... ]

> @@ -396,6 +440,10 @@ static int fec_ptp_adjfine(struct ptp_clock_info *pt=
p, long scaled_ppm)
>  		corr_ns =3D fep->ptp_inc + corr_inc;
> =20
>  	spin_lock_irqsave(&fep->tmreg_lock, flags);
> +	if (!fep->ptp_clk_on) {
> +		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
> +		return -EINVAL;
> +	}
> =20
>  	tmp =3D readl(fep->hwp + FEC_ATIME_INC) & FEC_T_INC_MASK;
>  	tmp |=3D corr_ns << FEC_T_INC_CORR_OFFSET;

[Severity: Low]
Does the early return when ppb =3D=3D 0 bypass this ptp_clk_on check?

Earlier in fec_ptp_adjfine(), if (ppb =3D=3D 0) returns 0 before acquiring
fep->tmreg_lock.  Calling clock_adjtime(ADJ_FREQUENCY) with scaled_ppm =3D=
=3D 0
while the interface is down returns 0 instead of -EINVAL, so
ptp_clock_adjtime() overwrites ptp->dialed_frequency while the clock is off.

[ ... ]

> @@ -687,9 +739,15 @@ static irqreturn_t fec_pps_interrupt(int irq, void *=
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

[Severity: Medium]
Can fec_pps_interrupt() still read FEC_TCSR after clk_ipg is disabled during
fec_probe() error unwind?

If ptp_clock_register() or a later step in fec_probe() fails after
devm_request_irq() registers fec_pps_interrupt(), fec_ptp_stop_outputs()
clears fep->ptp_present while leaving fep->ptp_clk_on true.  The unwind path
then disables clk_ahb and clk_ipg before clearing fep->ptp_clk_on:

drivers/net/ethernet/freescale/fec_main.c:fec_probe() {
	...
failed_regulator:
	clk_disable_unprepare(fep->clk_ahb);
failed_clk_ahb:
	clk_disable_unprepare(fep->clk_ipg);
failed_clk_ipg:
	fec_enet_clk_enable(ndev, false);
	...
}

Because fec_pps_interrupt() only checks fep->ptp_clk_on and stays registered
until devm teardown, a PPS interrupt arriving between disabling clk_ipg and
fec_enet_clk_enable(ndev, false) reads FEC_TCSR with clk_ipg and clk_ahb
off, which can hang i.MX6SX and i.MX8MQ systems.

Checking !fep->ptp_present alongside !fep->ptp_clk_on would close this
window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222015624.1526=
804-1-shunsheng1218@gmail.com?part=3D2
