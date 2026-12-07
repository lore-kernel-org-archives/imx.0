Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651323;
	b=RmxB09+dtEYS6JtDMD42Bi9BR8nwMZzkeyZw4VxZWZe/UjGDv+wx0PuhS5YiQCv1mr7Q
	 LvLjcb2V8/6ApCaGg6Av6PY5gi3wPFq4HnagJVANJSsg/7qVfpfjtqKSt+cBfjvv1gNXR
	 Ds3XkBHGJitdwgyK11gL6MsPPJlzajXkn+zDZJYCNcFQ0/+lV44cWzdYqjIg1MrqgpOHI
	 bd9fkGrUE0vFBR42x/S+462zSiybWlKKUiQ6KI1jL+P9N9DRHDMZDPPedMQMinoCxJGAp
	 hwMHbtUkKd4Cg2kRihAQBTqOXL09wuERyYUCZzPZR7fJMujCyBCxlQ4LMcCdevocBsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651323;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=NKgafCGZlEOEDjXFLvq7sgCr9waGOjvczYEBcW65S8k=;
	b=KJHuDQA4aNGYLLl0OwcmwrUXEjxL3KqyDqn1dki76a1NY854yf+nxuVyBa20sJTexaYX
	 +YbmyTnxb7YOqjFNioVbNlunrh2gsdMRHFaRQ0F8gE2ruCC7BQ33NAJp3nSV8tZFLVfZY
	 UwSFEzWcrHcpy3BbwLjH9nBYTf+Y0HT2ZjuYWxRJ8fbhCve70mLhVEinwa2KzdzkbmsAp
	 W+/LIapaBScyVmtKhcoU/1cdPIuZFkL7Eo45Fo7L5KHyOywtkEm2/cwouRxIaE2XYlbHp
	 x71QKSiVpdBmts+Q9vwMGxyF1osmtpT56iPZ1mnfF+wlzVXV61HiuIPjQV3wp9+PloQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="MaQ1/xUZ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 177F8606A31D;
	Mon,  7 Dec 2026 13:48:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MaQ1/xUZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C12B1F00A07;
	Mon,  7 Dec 2026 13:48:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796651322;
	bh=NKgafCGZlEOEDjXFLvq7sgCr9waGOjvczYEBcW65S8k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MaQ1/xUZ0JxHB1g03ugBug8pt79zLGERdS1pHVTaefNLh5pNRddPHEPEJYHIPdPmH
	 /STauSLwL0UW3VjFvK+qBhwhvW9sH5VNliZhNQg7Vy872TpxfFs3LbmRvgcQT8RnIR
	 lx0PkY8ksDSccTcfe0vwTGecwxn2ec1cu+A0BrSdw3JicCkuT8UuixHGkFVLCiCpw2
	 WLhpKjAo0MvwupGSf4lJFYj9ceqGsVeyslCe7cK6ynP4IT/rllL6usqSSZLJ51b5tf
	 owgW0TAhAWVfRhaAGy/zHYjkdmn71Y+qBa16lKiiD0Cl6kLC9TQs8QNefl3+JTHuQf
	 zrF91p7TR3oTg==
Message-ID: <sashiko-outbox-254172@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] arm64: dts: imx8mn-bsh-smm-s2/pro: allow
 powering off SDIO Wi-Fi card
Reply-To: sashiko-reviews@lists.linux.dev
To: "Waldemar Rymarkiewicz" <external.Waldemar.Rymarkiewicz@bshg.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261207132310.120964-2-external.Waldemar.Rymarkiewicz@bshg.com>
References: <20261207132310.120964-1-external.Waldemar.Rymarkiewicz@bshg.com>
 <20261207132310.120964-2-external.Waldemar.Rymarkiewicz@bshg.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 13:48:42 +0000
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: imx8mn-bsh-smm-s2: inaccurate changelog for
  cap-power-off-card
--

commit 7deb501d7597fbdb2b4983bf2d15a3bb22814f68
Author: Kaiwen Zhang <kaiwen.zhang@cn.bosch.com>

> arm64: dts: imx8mn-bsh-smm-s2/pro: allow powering off SDIO Wi-Fi card
>
> Add the cap-power-off-card property to the usdhc2 node so the MMC core
> can power down the onboard SDIO Wi-Fi module via mmc-pwrseq during
> runtime suspend, driver unbind, or card reset instead of leaving
> it continuously powered.
>
> Signed-off-by: Kaiwen Zhang <kaiwen.zhang@cn.bosch.com>
> Signed-off-by: Waldemar Rymarkiewicz <waldemar.rymarkiewicz@gmail.com>

[Severity: Low]
Is the commit message accurate about what cap-power-off-card changes?

mmc_sdio_hw_reset() in drivers/mmc/core/sdio.c does not check
MMC_CAP_POWER_OFF_CARD; it already power-cycles single-function cards or
powers off multi-function cards via mmc_sdio_detect().

On the other hand, brcmf_ops_sdio_suspend() and brcmf_ops_sdio_resume()
in brcmfmac check MMC_CAP_POWER_OFF_CARD.  When WoWLAN is disabled,
system suspend will now remove the device so mmc_sdio_suspend() powers
off the card instead of keeping power, then re-probe it on resume.

Also, while brcmfmac is bound, sdio_bus_probe() holds runtime PM
references on the SDIO functions, so runtime suspend of the card only
happens when unbound or after driver unbind.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207132310.1209=
64-1-external.Waldemar.Rymarkiewicz@bshg.com?part=3D1
