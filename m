Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837548;
	b=OJbgjEVpwkmD4xf/gXsUmGDSrBF/MWwRkr3yYsxGpY00EAg2hbeg8bfqfGLpSZsCQHe4
	 K5CFvspOH+TAJsqA4TjLZDF/5DzG1pLagvSPFhEF2SI52M6pWIQSKnhNmsC7FnirEoDW2
	 EuF635W54lOYKNFV9XU1b5HNXuiL5CF75VVRwurGHbIXbaY2oidrF2b76WzpP8j2AMOuz
	 UojK+5n4ZIVIvY2TOsoNMs/SLnVM9x7SLXnI/j818bZ14ZrzBXIS53v22Vad01BlzdUSO
	 XW+n527qtrR8O9X4jsXYc1s0XhLF6CE3b0T/gM5b6sPqkqpSnJq7Wz6LJhGMtc0ZfMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837548;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ANnEbKy5ExRLYbji4AEQ/CWKfNU15i/wteinlTApV+Y=;
	b=KYIWPgGCyGJ610diIpHH6b4mShsihHtcXZix0uOLTvnL6aA7Kuk2l6mU/pstJfDs22VU
	 i6Ujyy/jxS29WpRJEvXTIzgWkfwmOE1UgoK9MCzrz3syb0BuQjQlrmzkS81npDlHgG663
	 DfgBEN7kEn0DLbfbmls76JRx6S//wmsThpOYi1FNL5hMXOJ5Em/CwizW3S4BUZqiHrOEH
	 W1FJE9OzbdW6O15t6Tlr60hgbgsx7IDovQZQFY4Y3x1v7+Bu7uR6rtaxpp1Z2kj8ahhmR
	 4PSbaIX2lIlqIkQLUGpQ3L+qIvA6qwMlnV3BMxeV0FcwIzt6e4n/GSglHzWGDFO3dKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=fejIX0RI;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 276D1606A685
	for <imx@lists.linux.dev>; Wed,  9 Dec 2026 17:32:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 276D1606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=fejIX0RI
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 2DF5A40E0244;
	Wed,  9 Dec 2026 17:32:19 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id HlBIjnDcuYwC; Wed,  9 Dec 2026 17:32:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796837535; bh=ANnEbKy5ExRLYbji4AEQ/CWKfNU15i/wteinlTApV+Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=fejIX0RI/JEr2gp2YQNyfbo/0VEO0/a0QqOBWa9fL798nMD7mr6qKHhpl8EGafvLp
	 9vr92P88qaQMGvZuhfE5algEde1xCZ1HMNASOCbwro2VnLKgTvUoetJzTjF4WEBz2e
	 ExIuaEJV7n8AO6XtMAtGLRPj7PtAoEm14XtC0cIOltU4gvx3z+pO+38cOL7HVgvid4
	 e1wTCR+oBU6YkyXJ4bTPNmlRmwLcN2czp5bLadWLH9af1eoTfIbvjh5wc0nYWLDr8j
	 kJ31RUSdzly4jfkLk74UuCov629tybLDck+VJTpiEv3V8cwVxlgPLtDoooHMg96kP7
	 g+2uwyhv+a03TJml4FvMapGegQ7r3aVI0qvMB5P/4i7Qql3qUgPYf5Ylkve7ksdKRf
	 tlwldy+xePVw7iBgZia2MlN+6YG3JiBTCTiKkJpT9u1zlY/oxSrhXMa3sh5k1P/OgR
	 HncrS3x/nzInKJVkncYvF7ECZ/4Ta7nM61PXTcaT81LtKrTgJAmVfxp6AGI+HJdi8E
	 878zWWzMfkwvtjpnn5nDtIuaEBoiLZdIo29kCkgRxSjQhbmDovNyeCCRq2hOVr5QLm
	 f/Mefpuu106YHOvLW6zBSJey86JJtH1pRsxRVGn0NP6UWms1rtIjLa8Rx4v2scZG8N
	 022cYqSxUjnVfd/jVCkfxU/g=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 8914140E0268;
	Wed,  9 Dec 2026 17:32:03 +0000 (UTC)
Date: Wed, 9 Dec 2026 09:32:00 -0800
From: Borislav Petkov <bp@alien8.de>
To: Stefan Ghetu <stefan.ghetu@nxp.com>
Cc: Tony Luck <tony.luck@intel.com>, linux-edac@vger.kernel.org,
	Sherry Sun <sherry.sun@nxp.com>, Peng Fan <peng.fan@nxp.com>,
	Frank Li <Frank.Li@nxp.com>, Ye Li <ye.li@nxp.com>,
	LnxRevLi@nxp.com, imx@lists.linux.dev, stable@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] EDAC/layerscape: Allow building the driver for i.MX9
Message-ID: <20261209173200.GBaxmQkPcqTr6djac5@fat_crate.local>
References: <20261209150235.325472-1-stefan.ghetu@nxp.com>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261209150235.325472-1-stefan.ghetu@nxp.com>

On Wed, Dec 09, 2026 at 05:02:35PM +0200, Stefan Ghetu wrote:
> From: Sherry Sun <sherry.sun@nxp.com>
> 
> Commit ddb8a8a022b9 ("EDAC/fsl_ddr: Add support for i.MX9 DDR
> controller") added the "nxp,imx9-memory-controller" compatible to the
> layerscape EDAC driver, but EDAC_LAYERSCAPE still depends only on
> ARCH_LAYERSCAPE || SOC_LS1021A. A kernel configured for i.MX platforms
> only (ARCH_MXC without ARCH_LAYERSCAPE) therefore cannot enable the
> driver, even though it supports the i.MX9 DDR controller.
> 
> Add ARCH_MXC to the dependency list, as done for EDAC_SYNOPSYS and
> FSL_IMX9_DDR_PMU.
> 
> Fixes: ddb8a8a022b9 ("EDAC/fsl_ddr: Add support for i.MX9 DDR controller")
> Signed-off-by: Sherry Sun <sherry.sun@nxp.com>
> Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
> ---
> Changes in v2:
> - Depend on ARCH_MXC instead of SOC_IMX9, to avoid COMPILE_TEST
>   enabling EDAC_LAYERSCAPE alongside EDAC_MPC85XX on PowerPC and to
>   not tie the driver to the tristate SOC_IMX9 option (Sashiko review)
> - Add Fixes tag (Sashiko review)
> 
>  drivers/edac/Kconfig | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/edac/Kconfig b/drivers/edac/Kconfig
> index 4c70729..82f90c8 100644
> --- a/drivers/edac/Kconfig
> +++ b/drivers/edac/Kconfig
> @@ -322,7 +322,7 @@ config EDAC_MPC85XX
>  
>  config EDAC_LAYERSCAPE
>  	tristate "Freescale Layerscape DDR"
> -	depends on ARCH_LAYERSCAPE || SOC_LS1021A
> +	depends on ARCH_LAYERSCAPE || SOC_LS1021A || ARCH_MXC
>  	help
>  	  Support for error detection and correction on Freescale memory
>  	  controllers on Layerscape SoCs.
> -- 

Applied, thanks.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
