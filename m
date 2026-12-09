Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830326;
	b=deQ1VV3M9UrGAbZGLn+alA1i2iLnf3janTCvvUeOfhGCf01Wf5rc11yqkHdYhWmrtgF+
	 aEqEWIFrIh4UNGgwVLhLncD6x7oCasIb8R5Wc7vAaxmcHKgRbIEca8A80sSW5Dbkwh3sl
	 Kd+AA8vVGw1OhN5lvZdHkOPIgfDc8D1E0ZsJWNBAHvnb+xcc2biwbMGxwZfQGdIH34Eyo
	 Anv0zupCoeKe8NylA+ZW/EMzJLdigeYFwoAa7dLdDYWrjsrjWdVqNhziZYf4BBoRvqC8z
	 ShQk/KMEiL6q9yZX4h0cqXP31Ldd8F8O1f/VcqH2gwL0aju02i7NxRvP+howzBwXhLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830326;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zgprDer1xcgYSpPB1gZLD0udYCopXq9HCs7ITx3HH1w=;
	b=po5PoBKKRynO7l+soYJOwYbwkoD5t7I80h78LwVFp7Y3o8eeZ1vLBGUan5N5qMc8OA2B
	 FJpGdzJBQn1QB192SMKodziL/V+903a1Kxt0vnHO2s+01tUvlw02clVdXmBo8gG69RAEk
	 7oAxvMHsuaZ7r3WMgWl5LMlyptEWRv/vbIHpHi1gb1fsFNrgB+f8uGD+01ZyctDsrlDDo
	 s9yUsj0Un+9zbX2uNntPqA0SgHgUpQZis/Qj2cHzbfpfJPSagEvMSg9fPmDpCmHMVoCZs
	 HawICgLmmxah7oBfbWqZyEICjNEHPEm6bfhANzO3WuK+8Tc58dCjkh74Zw4BIOSzzZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lRcBp2kj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03B26606A32F
	for <imx@lists.linux.dev>; Wed,  9 Dec 2026 15:32:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lRcBp2kj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AAB21F00936;
	Wed,  9 Dec 2026 15:32:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796830325;
	bh=zgprDer1xcgYSpPB1gZLD0udYCopXq9HCs7ITx3HH1w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lRcBp2kjJLlwHYw0LPPWmFdjo+xqrhiCKQQpDLOX85Jd/Ua/D9WzFo5J532KHMSXz
	 sef/MexUrC1ZlJvsuLGH/HXi3lqn8r4X1qHNPtNrJkTQxylO6Zg5WmUyWEyvvO8prW
	 FAg+VlBmcyya+1O95ziW0oyxqv89NJuJ9loc3aZRvzXZ4w+P/WI1HFPFCzMapakGno
	 fwFikIpFIJ9bn8ySmiblPk0fZcrjIK2QSqNHT79Pfz9utio0rgHn1jCrf4qXnHrc+1
	 qYE6rQnuSv9FHU2X17+22D1bLIbQnXIqFysTdRlHZeZYuW5G694+PoB7kwZ0SSl4ga
	 MnbOO6KXTakgg==
Message-ID: <sashiko-outbox-259053@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next] net: enetc: Add VF workaround for erratum
 ERR053454
Reply-To: sashiko-reviews@lists.linux.dev
To: "Claudiu Manoil" <claudiu.manoil@nxp.com>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261208153150.2635334-1-claudiu.manoil@nxp.com>
References: <20261208153150.2635334-1-claudiu.manoil@nxp.com>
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
Date: Wed, 09 Dec 2026 15:32:05 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] net: enetc: SIBCAR/SICCAR restored too late after VF FLR in
  enetc_pci_probe()
- [Medium] net: enetc: pci_set_master() called before VF FLR in
  enetc_pci_probe()
- [Medium] net: enetc: VF FLR in enetc_pci_probe() lacks
  pci_cfg_access_lock()
- [Medium] net: enetc: ERR053454 workaround in enetc_pci_probe() misses
  PCI-core VF FLRs
--

commit be9ff4ab73bca3a0d38fc662d997935132ee96ed
Author: Claudiu Manoil <claudiu.manoil@nxp.com>

net: enetc: Add VF workaround for erratum ERR053454

This commit adds a workaround for erratum ERR053454 on ENETC v4 VFs by
saving ENETC_SICAR0 before the probe-time FLR and restoring ENETC_SICAR0
and ENETC_SICAR2 in enetc_configure_si().

> diff --git a/drivers/net/ethernet/freescale/enetc/enetc.c b/drivers/net/e=
thernet/freescale/enetc/enetc.c
> index e3aa117d323d5..7006bc0e33df2 100644
> --- a/drivers/net/ethernet/freescale/enetc/enetc.c
> +++ b/drivers/net/ethernet/freescale/enetc/enetc.c
> @@ -2548,6 +2548,10 @@ int enetc_configure_si(struct enetc_ndev_priv *pri=
v)
>  		enetc_wr(hw, ENETC_SICAR0,
>  			 ENETC_SICAR_RD_COHERENT | ENETC_SICAR_WR_COHERENT);
>  		enetc_wr(hw, ENETC_SICAR1, ENETC_SICAR_MSI);
> +	} else if (si->errata & ENETC_ERR_VF_CACHE_ATTR) {
> +		/* ERR053454: restore SIBCAR and SICCAR after VSI FLR */
> +		enetc_wr(hw, ENETC_SICAR0, si->cache_attr);
> +		enetc_wr(hw, ENETC_SICAR2, si->cache_attr);
>  	}
> =20
>  	/* enable SI */

[Severity: Medium]
Is restoring ENETC_SICAR0 and ENETC_SICAR2 in enetc_configure_si() too
late after the FLR in enetc_pci_probe()?

Right after enetc_pci_probe() returns in enetc_vf_probe(),
enetc_vf_get_revision() -> enetc_vf_get_ip_minor_revision() issues a
mailbox DMA from dma_alloc_coherent() memory while both registers still
hold the post-FLR reset values, risking a silent fallback to ENETC_REV_4_1.

In addition, si->ops->setup_cbdr() enables the CBDR before ENETC_SICAR2 is
restored.  Any probe error before enetc_configure_si() also frees si
without restoring the registers, leaving ENETC_SICAR0 clobbered for later
probes until a PF FLR.

Restoring both registers right after pci_restore_state(pdev) in
enetc_pci_probe() would avoid all three issues and drop the need for
si->cache_attr and ENETC_ERR_VF_CACHE_ATTR.

[ ... ]

> @@ -3717,12 +3721,18 @@ static void enetc_detect_errata(struct enetc_si *=
si)
> =20
>  int enetc_pci_probe(struct pci_dev *pdev, const char *name, int sizeof_p=
riv)
>  {
> +	bool is_enetc4_vf =3D false;
>  	struct enetc_si *si, *p;
>  	struct enetc_hw *hw;
>  	size_t alloc_size;
>  	int err, len;
> =20
> -	pcie_flr(pdev);
> +	if (pdev->revision =3D=3D ENETC_REV4 && pdev->device =3D=3D NXP_ENETC_V=
F_DEV_ID)
> +		is_enetc4_vf =3D true;
> +
> +	if (!is_enetc4_vf)
> +		pcie_flr(pdev);
> +
>  	err =3D pci_enable_device_mem(pdev);
>  	if (err)
>  		return dev_err_probe(&pdev->dev, err, "device enable failed\n");

[Severity: Medium]
Skipping the initial pcie_flr() for ENETC v4 VFs means pci_set_master()
now runs before the deferred FLR; can an un-reset VF issue stale DMA
before or during pcie_flr()?

If the VF enters probe with leftover active rings (for example after
kexec/kdump or an unclean teardown), enabling PCI_COMMAND_MASTER before
reset lets it initiate DMA before and during pcie_flr(), risking stale
memory accesses or FLR pending-transaction timeouts.

Reading ENETC_SICAR0 only requires memory decoding from
pci_enable_device_mem(), so pci_set_master() could be moved after the VF
FLR, with Bus Master cleared before pcie_flr() as
pci_dev_save_and_disable() does.

[ ... ]

> @@ -3779,8 +3789,26 @@ int enetc_pci_probe(struct pci_dev *pdev, const ch=
ar *name, int sizeof_priv)
> =20
>  	enetc_detect_errata(si);
> =20
> +	if (is_enetc4_vf) {
> +		si->cache_attr =3D enetc_rd(hw, ENETC_SICAR0);
> +		si->errata |=3D ENETC_ERR_VF_CACHE_ATTR;
> +
> +		/* The FLR clears the PCI config space, so save and restore
> +		 * it around the reset, as the PCI core does.
> +		 */
> +		pci_save_state(pdev);
> +		err =3D pcie_flr(pdev);
> +		pci_restore_state(pdev);
> +		if (err) {
> +			dev_err(&pdev->dev, "VF FLR failed: %d\n", err);
> +			goto err_flr;
> +		}
> +	}

[Severity: Medium]
Should the save/FLR/restore sequence be bracketed with
pci_cfg_access_lock(pdev), and should pci_save_state() be checked for
errors?

pci_iov_add_virtfn() exposes the VF sysfs config file before probe runs,
and userspace config accesses only synchronize on pci_cfg_access_lock(),
not device_lock():

CPU0 (probe)                      CPU1 (userspace / udev)
enetc_pci_probe()
  pci_save_state(pdev)
  pcie_flr(pdev)
    /* 100 ms FLR window */       pci_read_config()
                                    pci_user_read_config_*()
                                      /* block_cfg_access =3D=3D 0 */
                                      <-- reads discarded/reset config
  pci_restore_state(pdev)

Concurrent sysfs config reads or writes during the FLR window can return
invalid data, trigger AER errors, or be lost across restore.  Ignoring
pci_save_state()'s return value can also proceed with FLR after an -ENOMEM
capability save failure, as netc_switch_reset() avoids.

[Severity: Medium]
Does putting the ERR053454 workaround only in enetc_pci_probe() miss
PCI-core-initiated VF FLRs?

When VFIO resets the VF in vfio_pci_core_enable() before guest probe (or
userspace writes to /sys/bus/pci/devices/<vf>/reset),
__pci_reset_function_locked() falls through to pcie_reset_flr() without
saving ENETC_SICAR0, clobbering SIBCAR and SICCAR.

When enetc_vf later probes, enetc_pci_probe() reads and writes back the
clobbered reset value, leaving the VF broken until a PF FLR.  Adding a
reset quirk to pci_dev_reset_methods[] in drivers/pci/quirks.c (like
reset_hinic_vf_dev()) would cover both PCI-core and probe-time resets.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208153150.2635=
334-1-claudiu.manoil@nxp.com?part=3D1
