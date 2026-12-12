Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797097964;
	b=LYMkl0aXX+jxVtyYwS4yl7ZsgGRi05t6OPaVIfeU7B2IYaIun159RpgsCitEM7LCUgNK
	 GDwO77ksl2X7dWYigmh83um/E3xTVlkA5Itzkua6fQ3zWf5AWqj1kIV1gXSXjUtDHv66V
	 Uje07gjlBmBrF9zKlpki6d+yyBipxU0JgF5/hhxrgH7s5kPuV5TjNP/wsfIo5NQuB2ayV
	 G7uoj8LX8dsXbxutjBLZJzSfFiIKCV2vU3twHxKY70zqmGxgwZLIY8c4isBXJyYfxyObV
	 KfishsN/5vj5FE6RmTFjVRl6al72KPBjl7lWy3sZpbYQy9RdRDoDPunDEGKrk31dn2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797097964;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Mf0HNvs5wFmZdZvqjMhJzgJw4Ywuch2z2swvkaQXP8Q=;
	b=RJS2bWF29NUDHUYaItKS6mbFWBlBfrCKp+snq7xTSaPkvU9NKOx+MhcBfNqWKT2fRV+R
	 Ad2HUpyugqGdrxvkcKtnCQkpTIX9fcMMFBZUCyYQ2dex+QtxdWjMBsgEQ7rrTTR10KlP+
	 4bDrXt2jRsKmwyKEmM8h4+oskZZTAq7cUYxSMRKjzhJRJnLUTyCc9TTO+Gt3WtY9T0Rx3
	 44PSMHDtE0UUiwLsrCEFzBXDR1yrsYs4NKXp5qZPMg9gGsCc2PRogeIpZrxmb3EMNgvIe
	 ziborTFlW5VtrCIgrZmQXjzoy4fa1iB+0vKAEwnFq8Y/dwB8AXYsO1dyruwb0vzp6Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lUkCOWEN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E0F7606A31A;
	Sat, 12 Dec 2026 17:52:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lUkCOWEN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 565901F00936;
	Sat, 12 Dec 2026 17:52:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797097964;
	bh=Mf0HNvs5wFmZdZvqjMhJzgJw4Ywuch2z2swvkaQXP8Q=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=lUkCOWENKrupnFMmv5J05cu8cRCxbP1WpF3wAH+dTmjuruNKwxaMvJY5l+nx62DPf
	 IaaLbmafCPUU6LzKlZewSzSrJxEyLR7jnDddyzhEf6MrADG4PeI7yWu+2SmP22x/4V
	 i3Tg5LVj1ybBQgKFgGjQHX/RQvs6r8GKSkz46iuTkGPIXnygcuJKhjTO4VUGE5lXzi
	 v89M7OomnQ78oR2mDEFQ4A1raDRGknjYwvCvqPswf41+J1UlYEMIqIr9OLqd+YctS4
	 oqWliSMDCDUEH3Uz7MPr8nJRX8eHtEw5YnPuYv5mL0VOjg5LGh6o1ruK0Atu9BCZ1i
	 7aOZjxwoZ4A8g==
Subject:
 Re: [PATCH net-next] net: enetc: Add VF workaround for erratum ERR053454
From: netdev-bot+sashiko@kernel.org
To: claudiu.manoil@nxp.com
Cc: netdev@vger.kernel.org, s32@nxp.com, vladimir.oltean@nxp.com,
 wei.fang@nxp.com, xiaoning.wang@nxp.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 imx@lists.linux.dev
Date: Sat, 12 Dec 2026 17:52:42 +0000
Message-ID: <179709796290.3148.616566864195111354@kernel.org>
In-Reply-To: <20261208153150.2635334-1-claudiu.manoil@nxp.com>
References: <20261208153150.2635334-1-claudiu.manoil@nxp.com>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The ERR053454 workaround trusts whatever SIBCAR holds when
  enetc_pci_probe() runs.
- [High] For every ENETC v4 VF (i.MX95/i.MX94 as well as S32N7), the
  patch drops the FLR that used to run first in enetc_pci_probe().
- [Medium] The patch reads only SIBCAR (ENETC_SICAR0) before the FLR.
- [Medium] The patch does the VSI FLR in enetc_pci_probe() but returns
  without writing SIBCAR/SICCAR back.
- [Low] Commit 24579bb24660 ("net: enetc: Enable probing of version 4.4
  devices") added the ENETC_REV_4_4 / NXP_ENETC_VF_DEV_ID entry…

--

net: enetc: Add VF workaround for erratum ERR053454

This patch works around erratum ERR053454 on ENETC v4 VFs. On these VFs a
VSI FLR loads SIBCAR/SICCAR with the register map reset values instead of
the IERB values. For v4 VFs, enetc_pci_probe() now skips the initial FLR,
saves SIBCAR and then issues the FLR. enetc_configure_si() later writes the
saved value to both SIBCAR and SICCAR.

> Signed-off-by: Claudiu Manoil <claudiu.manoil@nxp.com>

[Severity: Low]
This isn't a bug, but should this carry a Fixes tag?

The S32N7 VF entry (ENETC_REV_4_4 / NXP_ENETC_VF_DEV_ID) in enetc_info[]
was added by commit 24579bb24660. Going by the description above, those VFs
have probed but not worked since then:

Fixes: 24579bb24660 ("net: enetc: Enable probing of version 4.4 devices")

> diff --git a/drivers/net/ethernet/freescale/enetc/enetc.c b/drivers/net/ethernet/freescale/enetc/enetc.c
> index e3aa117d323d5..7006bc0e33df2 100644
> --- a/drivers/net/ethernet/freescale/enetc/enetc.c
> +++ b/drivers/net/ethernet/freescale/enetc/enetc.c
> @@ -2548,6 +2548,10 @@ int enetc_configure_si(struct enetc_ndev_priv *priv)
>  		enetc_wr(hw, ENETC_SICAR0,
>  			 ENETC_SICAR_RD_COHERENT | ENETC_SICAR_WR_COHERENT);
>  		enetc_wr(hw, ENETC_SICAR1, ENETC_SICAR_MSI);
> +	} else if (si->errata & ENETC_ERR_VF_CACHE_ATTR) {
> +		/* ERR053454: restore SIBCAR and SICCAR after VSI FLR */
> +		enetc_wr(hw, ENETC_SICAR0, si->cache_attr);
> +		enetc_wr(hw, ENETC_SICAR2, si->cache_attr);

[Severity: Medium]
Only SIBCAR is read before the FLR, and that value is written into SICCAR
here. Is EaCAR guaranteed to match EaBCAR on v4?

The commit message describes the workaround as:

  read SIBCAR/SICCAR before the VSI FLR and write the values back after it

and justifies the shortcut with:

  since the driver uses the same attributes for buffers and for the CBDR

That holds for v1, where enetc_configure_si() and enetc_setup_cbdr() both
write ENETC_SICAR_RD_COHERENT | ENETC_SICAR_WR_COHERENT. On v4 the driver
never programs these attributes. They appear to come from firmware, and I
couldn't find any EaBCAR/EaCAR programming in
drivers/net/ethernet/freescale/enetc.

If firmware sets EaCAR differently from EaBCAR, the CBDR/NTMP commands
would run with the wrong SICCAR value. That starts with the RSS table setup
later in enetc_configure_si(). Could ENETC_SICAR2 also be read before the
FLR and restored on its own?

>  	}
>  
>  	/* enable SI */
> @@ -3717,12 +3721,18 @@ static void enetc_detect_errata(struct enetc_si *si)
>  
>  int enetc_pci_probe(struct pci_dev *pdev, const char *name, int sizeof_priv)
>  {
> +	bool is_enetc4_vf = false;
>  	struct enetc_si *si, *p;
>  	struct enetc_hw *hw;
>  	size_t alloc_size;
>  	int err, len;
>  
> -	pcie_flr(pdev);
> +	if (pdev->revision == ENETC_REV4 && pdev->device == NXP_ENETC_VF_DEV_ID)
> +		is_enetc4_vf = true;
> +
> +	if (!is_enetc4_vf)
> +		pcie_flr(pdev);
> +

[Severity: High]
The early FLR is now skipped for all v4 VFs, including i.MX95/i.MX94 as
well as S32N7. These VFs are reset only after bus mastering has been
enabled:

enetc_pci_probe()
    pci_enable_device_mem(pdev);
    ...
    pci_set_master(pdev);
    kzalloc() / ioremap()
    enetc_rd(hw, ENETC_SICAR0);
    pci_save_state(pdev);
    pcie_flr(pdev);    <- waits for pending transactions first

Can a VF with stale ring state DMA into memory during this window?

None of the enetc drivers has a .shutdown callback. On kexec,
pci_device_shutdown() therefore only calls pci_clear_master(), and the SI
enable, ring enables and BD ring base addresses stay programmed.

Take a v4 VF passed through to a guest that then kexecs. The host does not
reset the VF, and the guest has no PF that could reset it. The new kernel's
probe sets bus mastering again.

Until pcie_flr() completes, the VF could write received frames into the old
kernel's RX buffer addresses or fetch stale TX BDs. Those addresses are
valid in the guest's IOMMU domain, so nothing would block the writes.

Before this patch the FLR ran before pci_set_master(). Could that order be
kept for v4 VFs, for example by enabling bus mastering only after the FLR?

[ ... ]

> @@ -3779,8 +3789,26 @@ int enetc_pci_probe(struct pci_dev *pdev, const char *name, int sizeof_priv)
>  
>  	enetc_detect_errata(si);
>  
> +	if (is_enetc4_vf) {
> +		si->cache_attr = enetc_rd(hw, ENETC_SICAR0);

[Severity: High]
Is SIBCAR guaranteed to still hold the IERB value here? The commit message
says it:

  still holds the IERB-programmed value at that point

That seems to be true only if no VSI FLR has happened since the PF created
the VF. Several paths look like they can leave SIBCAR at its reset value
before this read.

First, the new err_flr path below frees si without writing the saved value
back.

Second, enetc_vf_probe() can fail after enetc_pci_probe() returns but
before enetc_configure_si() runs. This happens if enetc_get_driver_data(),
alloc_etherdev_mqs(), si->ops->setup_cbdr() or enetc_alloc_si_resources()
fails:

enetc_vf_probe()
    enetc_pci_probe()          <- FLR, SIBCAR/SICCAR now at reset values
    ...                        <- one of the steps above fails
    enetc_pci_remove(pdev);    <- si->cache_attr freed, nothing restored

Third, other code can reset the VF. vfio-pci resets the function on open,
via pci_try_reset_function() in vfio_pci_core_enable(), and again on close.
The sysfs reset attribute and AER/DPC recovery also reset it.

In each case the next probe would save the register map reset value and set
ENETC_ERR_VF_CACHE_ATTR. enetc_configure_si() would then write that reset
value back to SIBCAR and SICCAR with no warning.

For VF passthrough on S32N7, the host's vfio-pci reset runs before the
guest's enetc_vf probe. Does the workaround have any effect in that case?

Writing the values back right after the FLR in enetc_pci_probe() would
cover the in-driver paths. The external resets seem to need a value that
survives an FLR, for example one supplied by the PSI.

> +		si->errata |= ENETC_ERR_VF_CACHE_ATTR;
> +
> +		/* The FLR clears the PCI config space, so save and restore
> +		 * it around the reset, as the PCI core does.
> +		 */
> +		pci_save_state(pdev);
> +		err = pcie_flr(pdev);
> +		pci_restore_state(pdev);

[Severity: Medium]
The FLR happens here, but SIBCAR/SICCAR are not written back until
enetc_configure_si(). In between, enetc_vf_probe() already does DMA while
the registers hold the post-FLR reset values:

enetc_vf_probe()
    enetc_pci_probe()                   <- FLR, nothing restored
    enetc_vf_get_revision()
        enetc_vf_get_ip_minor_revision()
            dma_alloc_coherent()
            enetc_msg_vsi_send()        <- message fetched by DMA
    si->ops->setup_cbdr()
        ntmp_init_cbdr()                <- sets NETC_CBDR_MR_EN
    enetc_configure_si()                <- SICAR0/SICAR2 restored here

On S32N7, could the mailbox fetch with the wrong attributes make the PSI
read stale data and fail the request?

If so, enetc_vf_get_revision() would fall back to ENETC_REV_4_1.
enetc_get_driver_data() would then select enetc4_vf_data (333 MHz sysclk)
instead of enetc4_s32n79_vf_data (500 MHz).

The v1 path in enetc_setup_cbdr() writes ENETC_SICAR2 before it enables
the ring. Could both registers be restored right after pci_restore_state()
here instead?

> +		if (err) {
> +			dev_err(&pdev->dev, "VF FLR failed: %d\n", err);
> +			goto err_flr;
> +		}
> +	}
> +
>  	return 0;
>  
> +err_flr:
> +	iounmap(hw->reg);
>  err_ioremap:
>  	enetc_kfree_si(si);
>  err_alloc_si:

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208153150.2635334-1-claudiu.manoil%40nxp.com
