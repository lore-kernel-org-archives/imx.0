Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895044;
	b=iJQqFJfTZ8TdWpkCDhuv+ugbRtRTTrEaN4DUKEqR2tKxN7z7vtCdH6pTFHoyDR6WpUPj
	 nfGPfLXqY+s7gioy2Du/8vK9Be5K5gJwIiIsVToJ0+Bcsxwb58+fSZdvR0CXNAqw/WbOj
	 kR5cgA/qFI7vc3n/gHtpXCyRLROzBxSovou2u0k0vU97JCM62n8vQJ6rdRjCJf4oatysa
	 RsKY+SHnAZ8ewnJces+JenqdU4FaWRwDQ2EL7UZrMUge8/3X7CwRf13EnysuSgEMde2P0
	 cOMndN/Zd/BK8xmVjiHjh5tyEgJWPqbXAwpE3DAjuJQePwhKjWcax9CcqREfhLAmFKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895044;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=9iBdQCBZtH1oJ8q3M1qjsHm1L1faF8Q/68qU3qCmTcs=;
	b=3syM8e9VBsQcZ0vzlv0ItNtz04zLxW2akgVKDm0wBAL/tviJtBNrLEIT7se0lubc1uax
	 NJb5oB5ukB9eAgWRt8qJiuw1cUfMbWi2+CbxugPLNRM4hmjK0d3JQl521fHQ2WUCAARAc
	 kkkt7OOo1wkDrm1E2KoJ6KOb9JQvF7ytdih/a6TP0suK7YVJSlIWUxO4nFDWxLz4mYiKa
	 wbRjpToY/9swhb5v2krBodve4rCj4T00Axyyrm3vdtqyow7znbuvK+5ljZeEhjN9ZZiPP
	 9kjVoVU8zSpF/rxvsiSRMjF2BJl99Af1IXPDVWnTorbWpCTBgnHwzYD1UCHiWE6ku2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CKSGSsYz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EBF2606A331;
	Thu, 10 Dec 2026 09:30:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CKSGSsYz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19A6D1F00A04;
	Thu, 10 Dec 2026 09:30:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796895044;
	bh=9iBdQCBZtH1oJ8q3M1qjsHm1L1faF8Q/68qU3qCmTcs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=CKSGSsYzxKFQ0homThouNzO1MD5+ZWLPCJJqu6tuTHb03nOripkWdZ7OqFInV3XdJ
	 /yIebIbaMU+OGQ/32mbspBxHqzZhwbln+HXoKE+tFKP6DRD1vQWTslkd6SfElD49Qz
	 iUVPtEdrMz4oC4s+OnWc5SZrUDWCuH+7epZYINi/9xLGjF7AD9j7iayz/mDQFbsb1l
	 5I1AquhlOFB0K+Gu8mDsNXUr7D63FQszAi8VpfswqXb7nolssFNbet0BSs/J9SFsCO
	 veQncaIrH8Bg6cfHjew18ZrYaJa8GqFNIKIZSOLXet9hBnY2LmcjBQiPHElvEswf1m
	 BezYt16Gj037g==
Subject: Re: [PATCH net-next V3 2/7] net: enetc: netc-blk-ctrl: factor out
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
Date: Thu, 10 Dec 2026 09:30:42 +0000
Message-ID: <179689504260.3148.565272593504392367@kernel.org>
In-Reply-To: <20261207092735.3028324-3-xiaoning.wang@oss.nxp.com>
References: <20261207092735.3028324-3-xiaoning.wang@oss.nxp.com>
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

- [Low] The commit is presented as a pure refactor, but it changes error
  behaviour in the i.MX95 NETCMIX MII-protocol loop without saying so.

--

net: enetc: netc-blk-ctrl: factor out common link MII protocol helpers

This commit refactors the NETCMIX link MII protocol configuration so the
logic can be shared with i.MX952. It adds a per-platform table that maps
bus/devfn to link ID, and a netc_of_get_link_id() helper that replaces the
per-platform switches. It also adds netc_of_get_link_mii_protocol() for
parsing phy-mode and splits out imx95_netcmix_get_mii_prot().

> diff --git a/drivers/net/ethernet/freescale/enetc/netc_blk_ctrl.c b/drivers/net/ethernet/freescale/enetc/netc_blk_ctrl.c
> index 658fab31e9ed7..4020bd0f6eddf 100644
> --- a/drivers/net/ethernet/freescale/enetc/netc_blk_ctrl.c
> +++ b/drivers/net/ethernet/freescale/enetc/netc_blk_ctrl.c

[ ... ]

> +static int netc_of_get_link_id(struct netc_blk_ctrl *priv,
> +			       struct device_node *np)
> +{
> +	const struct netc_devinfo *devinfo = priv->devinfo;
> +	unsigned int i;
> +	int bus_devfn;
> +
> +	bus_devfn = netc_of_pci_get_bus_devfn(np);
> +	if (bus_devfn < 0)
> +		return bus_devfn;
> +
> +	for (i = 0; i < devinfo->num_links; i++) {
> +		if (devinfo->links[i].bus_devfn == bus_devfn)
> +			return devinfo->links[i].link_id;
> +	}
> +
> +	return -EINVAL;
> +}

[ ... ]

> @@ -175,36 +208,43 @@ static int imx95_netcmix_init(struct platform_device *pdev)
>  			if (!of_device_is_compatible(gchild, "pci1131,e101"))
>  				continue;
>  
> -			bus_devfn = netc_of_pci_get_bus_devfn(gchild);
> -			if (bus_devfn < 0)
> -				return -EINVAL;
> +			link_id = netc_of_get_link_id(priv, gchild);
> +			if (link_id < 0)
> +				return link_id;
>  
> -			if (bus_devfn == IMX95_ENETC2_BUS_DEVFN)
> +			if (fixed_links_mask & BIT(link_id))
>  				continue;
>  
> -			err = of_get_phy_mode(gchild, &interface);
> -			if (err)
> +			mii_proto = netc_of_get_link_mii_protocol(gchild);
> +			if (mii_proto == -ENODEV)
>  				continue;

[Severity: Low]
The commit message describes this as a refactor. Does it also change when
probe fails on i.MX95?

Before this patch, imx95_netcmix_init() called of_get_phy_mode() before it
matched bus/devfn against the known ENETCs. So an available
"pci1131,e101" grandchild with an unknown bus/devfn and no phy-mode was
skipped by the continue. Only nodes with a valid phy-mode could reach the
old switch default:

	default:
		return -EINVAL;

In imx95_netcmix_get_mii_prot(), netc_of_get_link_id() now runs first. It
returns -EINVAL for any bus/devfn missing from imx95_links[], whether or
not the node has a phy-mode. That makes this path fail:

netc_blk_ctrl probe
  imx95_netcmix_init()
    imx95_netcmix_get_mii_prot()
      netc_of_get_link_id() -> -EINVAL

Before this patch, the i.MX95 IERB path ignored an unknown bus/devfn
(default: break in imx95_enetc_mdio_phyaddr_config()). That leaves the
NETCMIX loop as the only place where such a DT would now fail probe.

The errno values also change. The old i.MX95 loop turned a failure to
parse the reg property into -EINVAL. The old i.MX94
imx94_enetc_get_link_id() did the same through its switch default.
netc_of_get_link_id() now passes the raw of_property_read_u32_array()
error up to both imx95_netcmix_get_mii_prot() and
imx94_enetc_link_config(). That error could be -EINVAL, -ENODATA or
-EOVERFLOW.

The in-tree imx95.dtsi only defines ENETC nodes whose bus/devfn values are
in imx95_links[], so existing DTs shouldn't be affected. Should the commit
message mention the stricter check and the errno changes? Alternatively,
would it be better to check phy-mode before the link ID lookup to keep
the old behaviour?

>  			if (mii_proto < 0)
> -				return -EINVAL;
> +				return mii_proto;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207092735.3028324-1-xiaoning.wang%40oss.nxp.com
