Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824935;
	b=LQDMF9vDDROpbdKW9tv0Stmdnty2albXh5kXoIIvEIIZSlxgkkxZvgPJlZzNUlsEoAut
	 BooVQxd3HIoZEC4AYndz5At83sMoPhceFMv0MdGOil2wdYhlDEkKR/LyPRN3pdUX6YNpi
	 rqtUQVzdZsxLfbR4Z+UFvElewIqDzYRNd98W2Em71zp7SFj571lwZjtMaUDq5Uj9qdrkq
	 d1lqSYZ2nl7Aq7GxBQYClHcxxMXOIivvbySd42cmpIn2oi9Nmo1Lh/Rbrd2ERXyJz/44q
	 f+8VIvDNIv24FLxHtqyMxUN1f2F6HP+M6jnvo5yQmcV2a3m4jdFxWMPJSgOycydT0HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824935;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lcRMirNmXnGvL4+2AuAXEJl9hOro1YULAJvx9X9sBt0=;
	b=Dleo0F0Ez/njVFa3eQmnwihbTO7jRp4F/BzPL3JcLIjhpJmtK1BlhewkzI2RfrmmylgS
	 CRDsu8LeICtl9dg4JwNY0auFdOgv+tF6oFka/UFkjdtyhMgAca8zJa0/wtIvX87glevhb
	 U5OgeFLNCg16tToWyaMivf/Gi5tEI1h/MC1hMlxd9aX6HGDmVICruDvhIsFch8VxkctlW
	 HhaXoFKi/AUMcLsiETCN6ab6rzUUKi1tzxArq9AxGIOMaw8/M02SX/rV/FcGOTGAzj12W
	 y88CLPvPgrHsQMr0cjJh3ptS9l4nitipZ9IJKggZT7yUohsuBIRILsC51Wy3L0ihwyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HxWFKuxr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8936606A31D
	for <imx@lists.linux.dev>; Wed,  9 Dec 2026 14:02:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HxWFKuxr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44FF01F0092B;
	Wed,  9 Dec 2026 14:02:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796824935;
	bh=lcRMirNmXnGvL4+2AuAXEJl9hOro1YULAJvx9X9sBt0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HxWFKuxrlV06u4tRg8C59zVQJqCZprvCoDiR41b4qydPChxoA3nXp6MpIWabklw1V
	 3/IcIjWRiieW2+h2Tsuw1jjLhd+caY/+JJQu3egZQq6ZXnl31McTkQZWoBFZWl9aFe
	 xd5VLh1Vrh/zJaWqbqx9z9mMAJehNqjwWBxQNZQ2/adJ1y5CSjZu1556HKABKhfW3e
	 ke7hDQImLw9ZF2wrqHvEehq4lBObwoR2ZtyLow5ckTzy3/wp9shfBshdw117jeIBXY
	 5T7XwnQBp9HZhEvJ6SyEmfPjZXeMEa72wI4epqHbu3h4mMCGITw0gv5wXHAxK6+j/n
	 cKgEtfAXaWbxQ==
Message-ID: <sashiko-outbox-258869@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] EDAC/layerscape: Allow building the driver for i.MX9
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Ghetu" <stefan.ghetu@nxp.com>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261209134536.296821-1-stefan.ghetu@nxp.com>
References: <20261209134536.296821-1-stefan.ghetu@nxp.com>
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
Date: Wed, 09 Dec 2026 14:02:13 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] EDAC/layerscape: SOC_IMX9 pulls COMPILE_TEST, breaking
  EDAC_MPC85XX build
- [Medium] EDAC/layerscape: tristate SOC_IMX9 restricts built-in and
  minimal i.MX9
- [Low] EDAC/layerscape: missing Fixes trailer for commit ddb8a8a022b9
--

commit d55a61e575719d88a4bc76736b0efbeda2139949
Author: Sherry Sun <sherry.sun@nxp.com>

> EDAC/layerscape: Allow building the driver for i.MX9
>
> Commit ddb8a8a022b9 ("EDAC/fsl_ddr: Add support for i.MX9 DDR
> controller") added the "nxp,imx9-memory-controller" compatible to the
> layerscape EDAC driver, but EDAC_LAYERSCAPE still depends only on
> ARCH_LAYERSCAPE || SOC_LS1021A. On i.MX9 kernels the driver therefore
> cannot be selected and the i.MX9 support is unreachable.
>
> Add SOC_IMX9 to the dependency list.
>
> Signed-off-by: Sherry Sun <sherry.sun@nxp.com>
> Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>

[Severity: Low]
This fixes a bug where i.MX9 DDR EDAC support was left unreachable.
Should it include a Fixes tag?

  Fixes: ddb8a8a022b9 ("EDAC/fsl_ddr: Add support for i.MX9 DDR controller")

> diff --git a/drivers/edac/Kconfig b/drivers/edac/Kconfig
> index 63f263c4263d7..3efcaf609efa6 100644
> --- a/drivers/edac/Kconfig
> +++ b/drivers/edac/Kconfig
> @@ -321,7 +321,7 @@ config EDAC_MPC85XX
> =20
>  config EDAC_LAYERSCAPE
>  	tristate "Freescale Layerscape DDR"
> -	depends on ARCH_LAYERSCAPE || SOC_LS1021A
> +	depends on ARCH_LAYERSCAPE || SOC_LS1021A || SOC_IMX9

[Severity: Medium]
Can adding SOC_IMX9 here break PowerPC builds where EDAC_MPC85XX is
enabled?

SOC_IMX9 depends on ARCH_MXC || COMPILE_TEST and is sourced on all
architectures, so PowerPC with COMPILE_TEST=3Dy can enable EDAC_MPC85XX=3Dy
and EDAC_LAYERSCAPE=3Dm together.  In drivers/edac/Makefile, both
mpc85xx_edac_mod-y and layerscape_edac_mod-y include fsl_ddr_edac.o.

When EDAC_MPC85XX=3Dy and EDAC_LAYERSCAPE=3Dm, Kbuild compiles fsl_ddr_edac=
.o
with module flags (-DMODULE and PowerPC module flags) even though it is
linked into vmlinux, and emits a W=3D1 shared-object warning.  Both drivers
also match "fsl,qoriq-memory-controller" on QorIQ PowerPC systems.

Depending on ARCH_MXC (or ARCH_MXC && ARM64) instead of SOC_IMX9 avoids
pulling in COMPILE_TEST and preserves mutual exclusion with EDAC_MPC85XX.

[Severity: Medium]
Does depending on the tristate SOC_IMX9 option unnecessarily restrict
EDAC_LAYERSCAPE on i.MX9 kernels?

Unlike ARCH_LAYERSCAPE and SOC_LS1021A, SOC_IMX9 is a tristate driver
option that builds imx93-src.o and soc-imx9.o, neither of which
layerscape_edac depends on.

On an i.MX9 kernel without ARCH_LAYERSCAPE, setting SOC_IMX9=3Dm prevents
building EDAC_LAYERSCAPE=3Dy, and setting SOC_IMX9=3Dn makes EDAC_LAYERSCAPE
unselectable (including on i.MX91, which uses "nxp,imx9-memory-controller"
in devicetree even though soc-imx9.c does not match fsl,imx91).

Sibling drivers such as EDAC_SYNOPSYS and FSL_IMX9_DDR_PMU depend on the
boolean ARCH_MXC symbol instead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209134536.2968=
21-1-stefan.ghetu@nxp.com?part=3D1
