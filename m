Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895046;
	b=w81ePKfJYf9GGOqiC/RuTiozQ1wiJaHbvp3VquM7WLG710/acbD9awppfd4OsEYNUCCg
	 YhkEWrBlNqi0IP9zeKSIwTg+m5lU0d5F9Nhg1U4EK0Vq0d1abmfP9GJs2qRAB7WZD7xE9
	 OjDU7ig69J0qhCqdiFPm1w3YXV1qBN7MfgTxUGaSK6DN7MGbzzEr69e96ezSnJRw6XsAE
	 OTvplXAFuXXXMM1ix/s7y3LIpP16OyzLWOu4itc1ULk58KQSbi/ntHQnMnlAcapnj2e2F
	 n4Lo6A5PbmaLK2VwoBi2VSIxRa+6GPbkNRDDPLY48s4tq2iyou9y2z4OMk32zCy2AfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895046;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=jlT+FII3qvHNUSgiWlgiVuvlv1Bo+2TaCM6TKTeEkRs=;
	b=47d1dnRtRLoTpqlbjiV7w4VZgyNSkjYU9JyjhlJdcM8gzDBQALt+cV91ZE8hMNhGR5mU
	 aM9EKa+hFxE/ISz4rJ+LTgXD6j6CtcOwjNrbb+0+6yf0M/UVoki4a0Th0Vy635DztcjyP
	 +V2wtnzDd+tfvrU8Z1fL+PpRTB+7H3Tb5XM7OS2eybgsLwhwa0B+Q6Tus21Tw+3o16qx8
	 fVf77YNSH4UxvQ+4kkNq0IOFfmWb6BecTSEN4tydcTK7cpvoM+lGx4JgKCiVte8tY0nqO
	 SWqxlMy6cIfuVFUvIaxa0IDZzCBxZnM98yJm9Ep2Ttrw8qKLbqi96k6kyY2Fca59sBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gnNwMAWG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ABE4606A339;
	Thu, 10 Dec 2026 09:30:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gnNwMAWG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B846F1F00A04;
	Thu, 10 Dec 2026 09:30:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796895045;
	bh=jlT+FII3qvHNUSgiWlgiVuvlv1Bo+2TaCM6TKTeEkRs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=gnNwMAWGUdSsnwFFSBIQRxLNgE/CijkMzAHx69sCjwcRJqTXu0gisM254do1odasx
	 JfvS0beoEei0P8Usf3HOBOJYot2KVvsLZG3CDTuy/3giI+YPFttDsVsjnzNMPUqeCM
	 A976jNI5PRQm/1K1uyKPF91iY60tPBeMRtuW2rZJMhSVAhCd5XO7Fab2z5z2u3kpOS
	 unpwSSi8up7caT2gaE7HnhgGHeRSE5r9sSOY3UNzmvNPqKNedRyinIgvw8vVAuBmTV
	 EtxjdRKOWLujanklbUrmCXu3VRYy2xRf0sPslmsgN/BMrKWdKInK/Ags4jCrkUmmp8
	 7Fii00zwS+H5g==
Subject: Re: [PATCH net-next V3 3/7] net: enetc: netc-blk-ctrl: share ENETC
 port MDIO PHY address config
From: netdev-bot+sashiko@kernel.org
To: xiaoning.wang@oss.nxp.com
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, daniel.baluta@oss.nxp.com,
 frieder.schrempf@kontron.de, wei.fang@nxp.com, robh@kernel.org,
 claudiu.manoil@nxp.com, vladimir.oltean@nxp.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, krzk+dt@kernel.org,
 conor+dt@kernel.org, richardcochran@gmail.com, imx@lists.linux.dev,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 xiaoning.wang@nxp.com
Date: Thu, 10 Dec 2026 09:30:44 +0000
Message-ID: <179689504433.3148.8771148427419200485@kernel.org>
In-Reply-To: <20261207092735.3028324-4-xiaoning.wang@oss.nxp.com>
References: <20261207092735.3028324-4-xiaoning.wang@oss.nxp.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message presents this change as a pure refactor
  ("Factor out netc_enetc_mdio_phyaddr_config()").

--

net: enetc: netc-blk-ctrl: share ENETC port MDIO PHY address config

This commit moves the duplicated i.MX95 and i.MX94 port MDIO PHY address
setup into a shared helper, netc_enetc_mdio_phyaddr_config(). The helper
uses netc_of_get_link_id() instead of a per-platform bus/devfn switch. It
also adds netc_ierb_enetc_mdio_phyaddr_config() to walk the ENETC nodes,
in preparation for i.MX952.

> diff --git a/drivers/net/ethernet/freescale/enetc/netc_blk_ctrl.c b/drivers/net/ethernet/freescale/enetc/netc_blk_ctrl.c
> index 4020bd0f6eddf..12476f7ddf41f 100644
> --- a/drivers/net/ethernet/freescale/enetc/netc_blk_ctrl.c
> +++ b/drivers/net/ethernet/freescale/enetc/netc_blk_ctrl.c
> @@ -480,13 +480,47 @@ static int netc_get_emdio_phy_mask(struct device_node *np, u32 *phy_mask)
>  	return 0;
>  }
>  
> -static int imx95_enetc_mdio_phyaddr_config(struct platform_device *pdev)
> +static int netc_enetc_mdio_phyaddr_config(struct netc_blk_ctrl *priv,
> +					  struct device_node *np,
> +					  u32 phy_mask)
> +{
> +	struct device *dev = &priv->pdev->dev;
> +	int link_id, addr;
> +
> +	link_id = netc_of_get_link_id(priv, np);
> +	if (link_id < 0) {
> +		dev_err(dev, "Failed to get link ID\n");
> +		return link_id;
> +	}
> +
> +	addr = netc_get_phy_addr(np);
> +	if (addr < 0) {
> +		if (addr == -ENODEV)
> +			return 0;

[ ... ]

> @@ -503,43 +537,10 @@ static int imx95_enetc_mdio_phyaddr_config(struct platform_device *pdev)
>  			if (!of_device_is_compatible(gchild, "pci1131,e101"))
>  				continue;
>  
> -			bus_devfn = netc_of_pci_get_bus_devfn(gchild);
> -			if (bus_devfn < 0) {
> -				dev_err(dev, "Failed to get BDF number\n");
> -				return bus_devfn;
> -			}

[ ... ]

> -			switch (bus_devfn) {
> -			case IMX95_ENETC0_BUS_DEVFN:
> -				netc_reg_write(priv->ierb, IERB_LBCR(0),
> -					       LBCR_MDIO_PHYAD_PRTAD(addr));
> -				break;
> -			case IMX95_ENETC1_BUS_DEVFN:
> -				netc_reg_write(priv->ierb, IERB_LBCR(1),
> -					       LBCR_MDIO_PHYAD_PRTAD(addr));
> -				break;
> -			case IMX95_ENETC2_BUS_DEVFN:
> -				netc_reg_write(priv->ierb, IERB_LBCR(2),
> -					       LBCR_MDIO_PHYAD_PRTAD(addr));
> -				break;
> -			default:
> -				break;
> -			}
> +			err = netc_enetc_mdio_phyaddr_config(priv, gchild,
> +							     phy_mask);
> +			if (err)
> +				return err;

[Severity: Low]
Is it intended that an unknown bus/devfn now becomes fatal on i.MX95?

Before this patch, imx95_enetc_mdio_phyaddr_config() skipped any
"pci1131,e101" node whose BDF did not match IMX95_ENETC0/1/2_BUS_DEVFN,
through the default: break case above.

Now netc_enetc_mdio_phyaddr_config() calls netc_of_get_link_id(). That
function returns -EINVAL for any BDF that is not in devinfo->links:

netc_of_get_link_id() {
    ...
	for (i = 0; i < devinfo->num_links; i++) {
		if (devinfo->links[i].bus_devfn == bus_devfn)
			return devinfo->links[i].link_id;
	}

	return -EINVAL;
}

This error is returned before the -ENODEV check for a missing mdio child,
so it goes all the way up:

netc_blk_ctrl_probe()
  netc_ierb_init()
    imx95_ierb_init()
      netc_ierb_enetc_mdio_phyaddr_config()
        netc_enetc_mdio_phyaddr_config()
          netc_of_get_link_id() -> -EINVAL

The probe then fails with "Initializing IERB failed".

For enabled nodes, imx95_netcmix_get_mii_prot() would already have
rejected such a BDF. However, it uses
for_each_available_child_of_node_scoped(), while
netc_ierb_enetc_mdio_phyaddr_config() uses for_each_child_of_node_scoped(),
which also visits nodes with status = "disabled".

On i.MX95, a disabled e101 node with an unexpected BDF used to probe
fine. With this patch it would fail the probe of the whole NETC block
control device.

i.MX94 does not appear to be affected, because imx94_enetc_update_tid()
already rejects unknown BDFs through imx94_get_enetc_id(). All in-tree
imx95.dtsi and imx94.dtsi nodes also map to entries in the links tables.
The later patch "net: enetc: add i.MX952 NETC blocks control support"
keeps the same helper, so the behaviour is the same at the end of the
series.

If the stricter validation is intended, could the commit message say so?
Right now it reads as a pure refactor:

  "Factor out netc_enetc_mdio_phyaddr_config() using netc_of_get_link_id()
  to map an ENETC node to its link ID"

>  		}
>  	}
>  

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207092735.3028324-1-xiaoning.wang%40oss.nxp.com
