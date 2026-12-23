Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798035187;
	b=T0oegirdOL0RoEcC2sK3qDlOBeC8H8yufFpWs1DrQ24flGyivySTYZC1Y6GfFd3lcIZH
	 JV118+f+GkbFEaKi8h7jOfA5Eo1brlJfQ0k7EWaV1I7x+1svveWZD+tryUn143UIlfQF4
	 Rutd5ac7cSoF/oQhb+eYoc7nilJN8bUuTaATs9jJCLfAryj0YTBlv98yktjYzGz2Og/iY
	 sVviTtdWfGycjd6Vx+5W11g6cnU5mcgA0L2ieCyqawmKz6Tini+6/kKeLu7V/JnNYqgdM
	 0bKWNoZ4PcZdc6kNK+K6VhIEV4ID+z/yhrr50dAPBuHbmaNTFVmf++ZZcwnzFETyebQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798035187;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=40rdGzP7J89o+GNyB0OLXqB6nASGNNq1higDlOj8bwo=;
	b=YAgFQDMkszGP4gFpgxva10PUbvvqNI9TpCOE7VEt0UxXnWOZXH8cy/V4SuOXeF2JFNuF
	 xcjGWMlSxFpiwwgnxAoAF6eK6aZza5byuczh7gLs857XiJV2d+ZWaKSFPa/ZkigS3EOOI
	 9v2xQ+LnfpDNh+RaTAk44pMtBSvF2p4YMR+btHgOCsTSk0fjCpk2haRSt3FP5zPwBkaxq
	 f6UwXsWBMDc8xTzPweigy+9aYqnAkpHGmXvDyUWXjEqvXmADRV5n+2z9980gcdgHOdwoa
	 yj9TRN5W3dTgifZI7tMwKsmJ6lBPf4tyktYIob63GEsrUF7f89uk6avy/UU2/WGwbwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YZri3GVC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB68A606A31A;
	Wed, 23 Dec 2026 14:13:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YZri3GVC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CB5D1F000D9;
	Wed, 23 Dec 2026 14:13:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798035187;
	bh=40rdGzP7J89o+GNyB0OLXqB6nASGNNq1higDlOj8bwo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YZri3GVCoosw2h1rgBQG/MoLPK/CNKnluYd1ByCyVOHAD/6G4xx+Pn89O61JA33CK
	 ZH8JXOaq4MoLEnHVm62gwuO54mY7XdADN6/oOO1QypRk+14qwgv7xI8dGBLpideOhN
	 gZV4nClOenlplzeYjW1LmwQmVQ8bZi3l/6+LZmUJmbZ5Z9GlaonOFQMij8O9nYWS8A
	 riap2KhKbteO27GDPUk7LxqBTq3cwCu7lYnLuaIzPd3bhciTsZvc4zd4Zu6WarYcxh
	 f+5QY39TLtjrbe9hcmnqMAdsVVIeQzi1vwDLGHxuYM3ET0mnHQNkdXZk+JRpxsNgzM
	 RPp3b71U6FLSQ==
Date: Wed, 23 Dec 2026 19:42:59 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Pengpeng Hou <hppiscas@163.com>
Cc: vkoul@kernel.org, neil.armstrong@linaro.org, Frank.Li@nxp.com, 
	s.hauer@pengutronix.de, kernel@pengutronix.de, festevam@gmail.com, 
	linux-phy@lists.infradead.org, imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] phy: freescale: imx8qm-hsio: select REGMAP_MMIO
Message-ID: <ayvWpZ0CXhK59nij@debian>
References: <20261130131057.80313-1-hppiscas@163.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261130131057.80313-1-hppiscas@163.com>

On Mon, Nov 30, 2026 at 09:10:57PM +0800, Pengpeng Hou wrote:
> phy-fsl-imx8qm-hsio.c initializes an MMIO regmap using
> devm_regmap_init_mmio(), but PHY_FSL_IMX8QM_HSIO does not select
> REGMAP_MMIO. The driver can therefore be enabled without the
> required register-transport implementation and fail to build.
> 
> Select REGMAP_MMIO so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: 82c56b6dd24f ("phy: freescale: imx8qm-hsio: Add i.MX8QM HSIO PHY driver support")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்
