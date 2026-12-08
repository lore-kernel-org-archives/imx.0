Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730574;
	b=PIsejndpRmGHhO/usqub3CW4PBTxGbCAgC6MPqdtHRAijavAj6YJNUBB7+jYQ/fIEIJ1
	 w8+/StOdIF6FVgU0Dg0hAE6eTauO8P6i9Ttp4Kyi6kAJg9mnaFpBPFYdBsfWeXugoYp0L
	 m7L5yAKxmvpVsBC0H3pCZ6yMUGtaHTFcWV5FwIkEokbEdKNANXGurBzljycF20oUwRsw8
	 gQ2RV3s4i9ZpqSu/tKWm5I3iGwd4xc0k8kzV4dU72+gRlLIVmJgkBoiRz00r23n8kr0pD
	 s0X7UJnqLEHtPsnp4JVbTXeRHHlY2zfdFTOKAslNgl93CBdiOsTjIMiiWcI5sxHHXwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730574;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LxfyV1qQB0UMTJ3UBBWcN2YIFwHi/GoD5hHs93Md6Y4=;
	b=IoxN702/K4vm5qvoQ6SyE/YppoJcZVEj164nj4LhHViyrTpsr1clUHZJYn3TqEjQ3DSx
	 amTkTNNi1D8xBFLpl1EmTvVORFyweFKhzGQN9OIV5n+lCLrhH2Bdp24AjLTUNzhctH/YD
	 q755UuBwCx1rQ2eyAVTlLOJ1gnauBz2MMvqCPrjv9Vz+Yr0t9JoXH4TotbvBmoneD0Taa
	 g6HLC3/GKqg0ZJId9Npc0gaYG+qnFMpTlgT1sqSv0PDRaQ45BlY3bE3bm6qnC0yoKfTDI
	 wVjhqgv75Yyy2Fyz8w7Yfc5BB3PKdHHvBIuudir2plNjJFds9iZrYrRfwPtdDELZ7AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GcmEtK1f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF220606A31D
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 11:49:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GcmEtK1f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42BDA1F00936;
	Tue,  8 Dec 2026 11:49:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796730574;
	bh=LxfyV1qQB0UMTJ3UBBWcN2YIFwHi/GoD5hHs93Md6Y4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GcmEtK1fVgLbocTGu3qnY60pS6V1da786kqGwmKnbi+BBNgPzUMkSEBziwmIkJHKM
	 sUOXWYiV5fLVZzjXWk3EFDYZmkJRf4E5GW+X4GOsK5xSOquCezsms5ADL/BEG8rE/O
	 G49R1DfxWaA+d50wuLS9RTUolgcTcfoXoTxbhPBnAfUq8hdCFglkh9NXDBUKxjd3Mc
	 rsfUhsyHgqYyVBJVV3um/dNYehfDday25lEiY2e3L2yGZtcMPziJyBas6WOAYWZlh5
	 qCz2LOduWJ8Y0mrhuJJR3kq+M3Ai3shOfK72G+Op6IBzHajTj1xF4eexq9eEzlKYb3
	 //MPUmqVLE8Xg==
Message-ID: <sashiko-outbox-256326@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2 2/3] net: fec: ptp: guard PTP register accesses
 when PTP clock is disabled
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yaohan Li" <shunsheng1218@gmail.com>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261207114906.2893788-3-shunsheng1218@gmail.com>
References: <20261207114906.2893788-1-shunsheng1218@gmail.com>
 <20261207114906.2893788-3-shunsheng1218@gmail.com>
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
Date: Tue, 08 Dec 2026 11:49:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] net: fec: ptp: returning IRQ_NONE in fec_pps_interrupt() causes
  IRQ storm
--

commit 45cb3dfe7ebdab767becc19c7de5eb1dec098715
Author: Yaohan Li <shunsheng1218@gmail.com>

net: fec: ptp: guard PTP register accesses when PTP clock is disabled

This commit checks fep->ptp_clk_on under fep->tmreg_lock in five PTP paths
before touching hardware registers, and rejects PEROUT disable requests
when PPS is active on the shared channel.

Link: https://lore.kernel.org/all/AS4PR04MB9338FA575C86EB22B071D85588572@AS=
4PR04MB9338.eurprd04.prod.outlook.com/

> diff --git a/drivers/net/ethernet/freescale/fec_ptp.c b/drivers/net/ether=
net/freescale/fec_ptp.c
> index 860f4b6955229..5b5a22804b2e2 100644
> --- a/drivers/net/ethernet/freescale/fec_ptp.c
> +++ b/drivers/net/ethernet/freescale/fec_ptp.c

[ ... ]

> @@ -687,9 +721,17 @@ static irqreturn_t fec_pps_interrupt(int irq, void *=
dev_id)
>  {
>  	struct net_device *ndev =3D dev_id;
>  	struct fec_enet_private *fep =3D netdev_priv(ndev);
> -	u32 val;
>  	u8 channel =3D fep->pps_channel;
>  	struct ptp_clock_event event;
> +	unsigned long flags;
> +	bool pps_enable;
> +	u32 val;
> +
> +	spin_lock_irqsave(&fep->tmreg_lock, flags);
> +	if (!fep->ptp_clk_on) {
> +		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
> +		return IRQ_NONE;
> +	}

[Severity: High]
Can returning IRQ_NONE here trigger an interrupt storm and permanently
disable the PPS IRQ?

The FEC PPS interrupt is level-triggered high (IRQ_TYPE_LEVEL_HIGH) and is
requested exclusively in fec_ptp_init() without saving the IRQ number for
disable_irq() or synchronize_irq().

During fec_enet_close(), fec_stop() re-arms FEC_TCSR via
fec_ptp_restore_state() when PPS is enabled, and fec_enet_clk_enable()
then clears fep->ptp_clk_on before calling clk_disable_unprepare().

On dual-FEC SoCs that share the PTP clock (such as i.MX6SX), closing one
interface while the other remains up keeps clk_ptp running, so the closed
interface's compare timer still latches FEC_TCSR.TF while fep->ptp_clk_on
is false.

Returning IRQ_NONE leaves the level-high line asserted, causing an
unthrottled hardirq storm until note_interrupt() disables the PPS IRQ as
spurious, breaking PPS and PEROUT until reboot.

Disarming FEC_TCSR or disabling and synchronizing the PPS IRQ before
clearing fep->ptp_clk_on (and re-enabling it only after fep->ptp_clk_on is
set back to true) would prevent the line from firing while gated.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207114906.2893=
788-1-shunsheng1218@gmail.com?part=3D2
