Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.194.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819002;
	b=0pRczJxCRpsA/FF1OlICPJD6pWtY347mWWTAdSYknB1+xYJ8vG0hm3pr+JjuJThMWLC0
	 mgAv2QF+IPetGzzTSa6ODWyrT8zPjP/5pCTT9iLDiDtPrCuGWZQxb2Te8DmzKAp5aQEuc
	 T8t5lxa0aNSrDHM5P30MGdeXOZcODU/h4vwGKEaMOiEv2nH9Go00lK8S8SjX1ZTHg+eR5
	 ghPWn2lyzSxNWbNAhMKt8HscjoCw7AOrJZFo3OFGR26/IkX4ntvnCQq18kyWzkYLRBfOV
	 2B8NF0ZV8hCU8eboU4xAPsmkx19jptR/P4xH3Is6UtJFv8OPZHFOAuyNyTpbD4TvF5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819002;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=EFcMvGMwuRKFW9pZpGyRtkclA+5hU6H4Le7S55xKq+Y=;
	b=lzfxvaq/Ynevylfrq+WlUXzevQzhAEuj6ldKHOgraxMiN/Py1EakjYzERQ9qPAH4iG/Z
	 KlNlNZ5/EMDv2T6pb8WgeKrivrBlqh+bw/gMc+Fd4e1WZvO87Rkx+lvS9YTW45Cby4oW4
	 vZxEYrevajLclJ78svLNU82PFzLlkWxsj5s8iKkTV8BHWqUorhXtYjHXZ0SBZ9evzqrvN
	 eQ2mVrEwem934+ws2IJsRDeT9mP7Kt84LCTfzYivRkZwnMV1q4jnTQiofbksmkBzc1nGn
	 PdNWQpOfHdVHnJ+EwbLlqfZ47aXTa2OT9uC1E2qMX0l9JiPLt1p75VNc7tKbUSvhnGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dolcini.it;
	spf=pass smtp.mailfrom=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=rp+qVpD0;
	arc=none smtp.remote-ip=217.194.8.81
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A05F9606A32D
	for <imx@lists.linux.dev>; Wed,  9 Dec 2026 12:23:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A05F9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dolcini.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=rp+qVpD0
Received: from francesco-nb (93-49-2-63.ip317.fastwebnet.it [93.49.2.63])
	by mail11.truemail.it (Postfix) with ESMTPA id 3F68821548;
	Wed,  9 Dec 2026 13:23:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1796818997;
	bh=EFcMvGMwuRKFW9pZpGyRtkclA+5hU6H4Le7S55xKq+Y=; h=From:To:Subject;
	b=rp+qVpD0TYvfizZ/POnoUtBcVl8lVCN3BhCKK2CmeDLC6hFCrl/cOJrPiLfzVUMBG
	 tMbNUbTAIQd2ppzOXNe1bIzhBM1YSfIg2tbOCqESGo5JjkbRPOPvt570lvjRuBnXhb
	 bg+oRmdhlVNIFsW0en+mgVDP2QYuwSM4WRZDEfGWbbzeGDpBLbE/7ur93MZsZ2Ls/A
	 B/n8k7BpVUtPQJUXvkRg1Z0qHc79wwEKSEOXrj+LnVbm9ilgt4O4nKLzqhN/RedSQd
	 ShptMcA2LysuK8Lu01HV0hIu44+ZE39NxXnpjoAqIZV4aen6LlLCV12ROT9a8f8uFz
	 60VEH4RnPoGHw==
Date: Wed, 9 Dec 2026 13:23:13 +0100
From: Francesco Dolcini <francesco@dolcini.it>
To: Bough Chen <haibo.chen@nxp.com>
Cc: Francesco Dolcini <francesco@dolcini.it>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Ulf Hansson <ulfh@kernel.org>, Frank Li <frank.li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	"francesco.dolcini@toradex.com" <francesco.dolcini@toradex.com>,
	"linux-mmc@vger.kernel.org" <linux-mmc@vger.kernel.org>,
	"imx@lists.linux.dev" <imx@lists.linux.dev>, dl-S32 <S32@nxp.com>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>,
	Luke Wang <ziniu.wang_1@nxp.com>
Subject: Re: [PATCH] Revert "mmc: sdhci-esdhc-imx: remove duplicate HS400 bus
 width validation"
Message-ID: <20261209122313.GA73904@francesco-nb>
References: <20261208142201.19467-1-francesco@dolcini.it>
 <AS8PR04MB8820E6C86F3E51D20321F60490552@AS8PR04MB8820.eurprd04.prod.outlook.com>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <AS8PR04MB8820E6C86F3E51D20321F60490552@AS8PR04MB8820.eurprd04.prod.outlook.com>

On Wed, Dec 09, 2026 at 03:34:33AM +0000, Bough Chen wrote:
> > -----Original Message-----
> > From: Francesco Dolcini <francesco@dolcini.it>
> > Sent: Tuesday, December 8, 2026 10:22 PM
> > To: Adrian Hunter <adrian.hunter@intel.com>; Bough Chen
> > <haibo.chen@nxp.com>; Ulf Hansson <ulfh@kernel.org>; Frank Li
> > <frank.li@nxp.com>; Sascha Hauer <s.hauer@pengutronix.de>; Pengutronix
> > Kernel Team <kernel@pengutronix.de>; Fabio Estevam <festevam@gmail.com>
> > Cc: francesco.dolcini@toradex.com; linux-mmc@vger.kernel.org;
> > imx@lists.linux.dev; dl-S32 <S32@nxp.com>; linux-arm-
> > kernel@lists.infradead.org; stable@vger.kernel.org; Luke Wang
> > <ziniu.wang_1@nxp.com>
> > Subject: [PATCH] Revert "mmc: sdhci-esdhc-imx: remove duplicate HS400 bus
> > width validation"
> > 
> > From: Francesco Dolcini <francesco.dolcini@toradex.com>
> > 
> > This reverts commit 5cfc804ba9d30322288cdb7ffc42d8c851dc6439.
> > 
> > The removed check was not a duplicate of mmc_validate_host_caps(). The driver
> > sets MMC_CAP2_HS400 and MMC_CAP2_HS400_ES from the SoC data on
> > every usdhc instance, and the check silently dropped them when the board has
> > no 8-bit bus. Without it, every 4-bit host that does not set no-mmc, SD card
> > slots included, now logs:
> > 
> >   sdhci-esdhc-imx 428b0000.mmc: drop HS400 support since no 8-bit bus
> > 
> 
> This is just a warning message printed during host probe, so I don't
> think a revert or a Fixes tag is necessary.

I disagree with you. 

Giving warning to users for something that is working perfectly fine is
not ok. Every users (and it's a lot for NXP i.MX SoC!) of such interface
will get such a warning and waste time to figure out that can be
ignored.

The alternative approach, instead of the revert, would be to lower the
severity of that printk, from warn to info or debug.

Francesco

