Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797673142;
	b=Mq8Ar6bn7ZJTeeBRX/wzfhaxuruFe9uqCUuJ9J+hcykSBNhiNki4l/Nrz6nrzSIfWl2x
	 pO926CuPUI2rf4ELHIffDfKLIKOkSt44flSAe9w1v0wCyQAlIgSQHvISpIEaRQepkZaa0
	 F0CYeWE8jCM/bGkjuFtINh2JSuHXw8eV32updkEV4lt1jkM6nvq7pWFn75YTGOMu0iqDb
	 K5bTOA8VnpNw0xKErosw4jNK08l20AvrDgb+IKAI+NNadRRPNUl6wvEbEwEVMwVJdtAHb
	 H4eHNdXVbGkDxAP7/1cubMzO/CaVol4gaCcFh2Bh9kQBEClIaWu3apcRIIdfDCjBUeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797673142;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Tl05LbpbZp5a+d06jcYSoxHly+AGr9zvkgErRKlWjR8=;
	b=Ixk3UXb+cDxwf++aUPL2EWLFiyFyax+fPuKwN5C620uOyU6YVP1mG3b3ckBPmHSuSm5M
	 R5bGLo+RXDmoy3GjvDj/tzZPm62k4Kt6WuHfyE1sLuYABvMvMHg+W+KP83XMYV6VqIyC0
	 L5oQt2trCwJOM52z8s+SNR0wfOmgwnK/rlBWO+HpyAW+cVN/gyM1GNqc9IpFXFxKhM7H5
	 Xkn2iV+XNXGAKLjHOeDaXAnuRSZlGopchoOwyi5FR1txm1l0q9OC98rlx5e9kJbrLlIJ8
	 E7O9PdHqp8t+7T43HuPwywiK/QzhsFiUlpEAPZjnSxnqyGYXHkfI0kv4BVOXEb7d6zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L1b0zoP8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82C93606A32F;
	Sat, 19 Dec 2026 09:39:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L1b0zoP8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1754A1F000DB;
	Sat, 19 Dec 2026 09:39:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797673142;
	bh=Tl05LbpbZp5a+d06jcYSoxHly+AGr9zvkgErRKlWjR8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=L1b0zoP8Dm/R++anG7kB5248Z5gIHgxFv6m/olU0wH5OYO2veP9kMD3OKwiHAekQL
	 aMTJ+bTfokhZOrIH4w1LgwH2lEPEJ3f6nF9aJtXLJLz4i7N/P0JV4+k4SBFw73H0nf
	 mFgdJSKV+fgM4WHT5BBVzRSkxZ4Y83yDRZpCxqr35VS4Rk5BzKszMRACmThpHA7mlJ
	 m07tkl3XwfxZzwTF6j8yUxM7tFCDv5r+5IV148PR0XBTDr98MVV0tWPXe1isfdnGNJ
	 BpENqLPugHIvC4Oeq3Mw76OzysOqqoO2ZoPGGal3zQXKGfZINQXRj0CRXnDfBkfzsW
	 IK8bq9K1o1isw==
Subject: Re: [PATCH net-next V4 2/7] net: enetc: netc-blk-ctrl: factor out
 common link MII protocol helpers
From: netdev-bot+sashiko@kernel.org
To: xiaoning.wang@oss.nxp.com
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, daniel.baluta@oss.nxp.com,
 frieder.schrempf@kontron.de, wei.fang@nxp.com, robh@kernel.org,
 claudiu.manoil@nxp.com, vladimir.oltean@nxp.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, krzk+dt@kernel.org,
 conor+dt@kernel.org, richardcochran@gmail.com, imx@lists.linux.dev,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 xiaoning.wang@nxp.com
Date: Sat, 19 Dec 2026 09:39:00 +0000
Message-ID: <179767314062.3147.10685134387389935567@kernel.org>
In-Reply-To: <20261215065846.3525103-3-xiaoning.wang@oss.nxp.com>
References: <20261215065846.3525103-3-xiaoning.wang@oss.nxp.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In `imx95_netcmix_get_mii_prot()`
  (drivers/net/ethernet/freescale/enetc/netc_blk_ctrl.c), the patch…

--

net: enetc: netc-blk-ctrl: factor out common link MII protocol helpers

This refactors the NETCMIX link MII protocol configuration. It adds a
per-platform table that maps ENETC PCIe bus/devfn to link IDs, plus shared
helpers for link ID lookup and phy-mode parsing. imx95_netcmix_init() is
split so that imx95_netcmix_get_mii_prot() can be reused by the upcoming
i.MX952 support.

> diff --git a/drivers/net/ethernet/freescale/enetc/netc_blk_ctrl.c b/drivers/net/ethernet/freescale/enetc/netc_blk_ctrl.c
> index 658fab31e9ed7..8b04bfd9dbc05 100644
> --- a/drivers/net/ethernet/freescale/enetc/netc_blk_ctrl.c
> +++ b/drivers/net/ethernet/freescale/enetc/netc_blk_ctrl.c

[ ... ]

> @@ -175,36 +207,40 @@ static int imx95_netcmix_init(struct platform_device *pdev)
>  			if (!of_device_is_compatible(gchild, "pci1131,e101"))
>  				continue;
>  
> -			bus_devfn = netc_of_pci_get_bus_devfn(gchild);
> -			if (bus_devfn < 0)
> -				return -EINVAL;
> +			link_id = netc_of_get_enetc_link_id(priv, gchild);
> +			if (link_id < 0)
> +				return link_id;
>  
> -			if (bus_devfn == IMX95_ENETC2_BUS_DEVFN)
> +			mii_proto = netc_of_get_link_mii_protocol(gchild);
> +			if (mii_proto == -ENODEV)
>  				continue;
> -
> -			err = of_get_phy_mode(gchild, &interface);
> -			if (err)
> -				continue;
> -
> -			mii_proto = netc_get_link_mii_protocol(interface);
>  			if (mii_proto < 0)
> -				return -EINVAL;
> +				return mii_proto;
>  
> -			switch (bus_devfn) {
> -			case IMX95_ENETC0_BUS_DEVFN:
> -				val = u32_replace_bits(val, mii_proto,
> -						       CFG_LINK_MII_PORT_0);
> -				break;
> -			case IMX95_ENETC1_BUS_DEVFN:
> -				val = u32_replace_bits(val, mii_proto,
> -						       CFG_LINK_MII_PORT_1);
> -				break;
> -			default:
> -				return -EINVAL;
> -			}
> +			reg &= ~MII_PROT_MASK(link_id);
> +			reg |= MII_PROT(link_id, mii_proto);
>  		}
>  	}

[Severity: Medium]
Is this behavior change for i.MX95 ENETC2 intended? The commit message
describes the patch as a pure refactor. However, the old
IMX95_ENETC2_BUS_DEVFN skip has been removed, and the new imx95_links[] table
maps ENETC2 to NETC_ENETC_LINK(2).

Before this patch, ENETC2's phy-mode was never read. Link 2 always kept the
default MII_PROT(2, MII_PROT_SERIAL), and only the port 0 and port 1 fields
were ever updated.

Now ENETC2's phy-mode goes through netc_of_get_link_mii_protocol() and then
netc_get_link_mii_protocol(). That function returns -EINVAL for any mode
outside MII/RMII/RGMII*/SGMII/2500BASEX/10GBASER/XGMII/USXGMII.

The rejected modes include 1000base-x and internal, which
enetc_phylink_create() puts in supported_interfaces. They also include
5gbase-r and 10gbase-kr.

Can such a DT now make the whole block fail to probe? The error travels up
this path:

netc_blk_ctrl_probe()
  imx95_netcmix_init()
    imx95_netcmix_get_mii_prot()
      returns -EINVAL

netc_blk_ctrl_probe() then returns through dev_err_probe() before it calls
of_platform_populate(). ENETC0, ENETC1, ENETC2, EMDIO and the timer would
all fail to probe. Before this patch, the same DT probed.

If ENETC2's phy-mode is MII, RMII or RGMII instead, link 2's MII_PROT field
now gets a parallel protocol. Meanwhile, imx95_netcmix_init() still writes
the SerDes settings unconditionally:

	netc_reg_write(priv->netcmix, IMX95_CFG_LINK_IO_VAR,
		       IO_VAR(2, IO_VAR_16FF_16G_SERDES));
	/* Configure Link 2 PCS protocol */
	netc_reg_write(priv->netcmix, IMX95_CFG_LINK_PCS_PROT(2),
		       PCS_PROT_10G_SXGMII);

Would that leave link 2 configured half for a parallel interface and half
for SerDes?

The link ID lookup also now runs before the phy-mode check. A pci1131,e101
node with an unknown bus/devfn and no phy-mode used to be skipped. Now
netc_of_get_enetc_link_id() returns -EINVAL for it and the probe fails. Is
that ordering intended?

The in-tree i.MX95 boards set enetc_port2 to "sgmii" or "10gbase-r". Both
map to MII_PROT_SERIAL, which matches the old default, so they don't seem
to be affected. Later patches in the series leave this code as it is.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215065846.3525103-1-xiaoning.wang%40oss.nxp.com
