Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796121041;
	b=p+XuykAllAjh+Cxx1A2XSWAnZnbyDdYCPjJXkwLPggXfp6Aa7eHy1gNcT607+mepKM+2
	 oiwuxd3cQ0ArYifnwzJyeOK/JZJVIAgNf2vVIsu/ntBg3XKmmbpprP7MRBlWbf4blhy9F
	 24DWTY42puvvrLVNdo7UxAV0zcp2JNc3POyFwkIDLKLtAsYLTBS8aDdRExAlsGtm4OJOh
	 ZEF2+fFOyCgSMbaFnebxSm1AwJ012rkL7Z1sN4Tld6AsRogHvu4tbtqs50CRkjIDxnRXq
	 +1Cdq+JuRYK7fMhXkQkRzviuG/T2lhTo1K0bAat0Wwo3r/sOg5m/PULL7N1o5G6tY8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121041;
	h=Received:DKIM-Signature:Message-ID:Date:From:To:Subject:In-Reply-To:
	 References:Cc:Content-Transfer-Encoding;
	bh=H5UyT9sGoK/Eh6JLRnbKpqkY58YoVV2EsD7OP0mJF4I=;
	b=AxHG1cKQRZPrWIt3SaBCjzp0QEanHs2qfeVVfxOu74ouMqOrvlA/1JzfLqFE9G0t7t2C
	 JXuRvWcCItetucP7yCXiSFA030SpJItYCyusl5mcvAIonBXIT7Pr+KRom3XoC04obT/27
	 8Mxo+s+YKt2VHUBgXUN0ETpwCY+/awtLNk42ozQbW7L/5T2xi26ERydI2r2aTEjXGKdIp
	 xkQg9sV5KzXv92DKrdYjt7HtS3yuhS8wbiCCeBwsuf0GURzzXH5EiXDCRejO0EyDojRJP
	 NPsEVMrS9OY5cQrVzoBtipm4C2fWpqQWQJ9BiTlF6tzcCSiV2TjBEj76Fkf0Zio5bzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q0EDtDP3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF236606A320;
	Tue,  1 Dec 2026 10:30:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q0EDtDP3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED0BC1F00893;
	Tue,  1 Dec 2026 10:30:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796121041;
	bh=H5UyT9sGoK/Eh6JLRnbKpqkY58YoVV2EsD7OP0mJF4I=;
	h=Date:From:To:Subject:In-Reply-To:References:Cc;
	b=Q0EDtDP3gxD4XTy9bmHcaEFyplYiiT7CF/PoKJNL2EF02HOhW1BMblsHXnVqEmwZI
	 pMAlUXl5C1Nr1NjRv5eer6w0ViZxx/np0K8hKlsFA3mtyly4o994Yztmu1Rh5yBSPK
	 jkCjc1YJuedWb3kGG18ipD+sBGm9MnSJWjWybwyyCSmvp0Z8SrHkZwSysisBcvDMua
	 Be7572AMkiiY81GqBSQ1+KYEVp6nvtiHu2qrWD+VnGa9dF3fEsVtue0V7EiNJPKEwU
	 SsxBfEaYJWBTNQ7Vh3NLPi9KChVD40s9TRZY66cFLT711flldT9OPj0R8SwTopEUJf
	 ud8ZKANOM1Q5A==
Message-ID: <436ee5cc06367a432aec060163516d1e@kernel.org>
Date: Tue, 01 Dec 2026 10:30:38 +0000
From: "Maxime Ripard" <mripard@kernel.org>
To: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH v4 08/32] drm/display: bridge-connector: hoist error
 management to common code
In-Reply-To: <20261125-drm-bridge-hotplug-v4-8-822722850492@bootlin.com>
References: <20261125-drm-bridge-hotplug-v4-8-822722850492@bootlin.com>
Cc: dri-devel@lists.freedesktop.org, imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, "Andrzej
 Hajda" <andrzej.hajda@intel.com>, "David Airlie" <airlied@gmail.com>, "Dmitry
 Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>, "Douglas Anderson" <dianders@chromium.org>, "Fabio
 Estevam" <festevam@gmail.com>, "Frank Li" <Frank.Li@nxp.com>, "Hui Pu" <Hui.Pu@gehealthcare.com>, "Ian
 Ray" <ian.ray@gehealthcare.com>, "Inki Dae" <inki.dae@samsung.com>, "Jagan
 Teki" <jagan@amarulasolutions.com>, "Javier Martinez Canillas" <javierm@redhat.com>, "Jernej
 Skrabec" <jernej.skrabec@gmail.com>, "Jessica Zhang" <jesszhan0024@gmail.com>, "Jonas
 Karlman" <jonas@kwiboo.se>, "Laurent Pinchart" <Laurent.pinchart@ideasonboard.com>, "Maarten
 Lankhorst" <maarten.lankhorst@linux.intel.com>, "Marek Szyprowski" <m.szyprowski@samsung.com>, "Marek
 Vasut" <marex@denx.de>, "Maxime Ripard" <mripard@kernel.org>, "Neil
 Armstrong" <neil.armstrong@linaro.org>, "Pengutronix Kernel Team" <kernel@pengutronix.de>, "Robert
 Foss" <rfoss@kernel.org>, "Sascha Hauer" <s.hauer@pengutronix.de>, "Simona
 Vetter" <simona@ffwll.ch>, "Stefan Agner" <stefan@agner.ch>, "Thomas
 Petazzoni" <thomas.petazzoni@bootlin.com>, "Thomas Zimmermann" <tzimmermann@suse.de>
Content-Transfer-Encoding: 7bit
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list

On Wed, 25 Nov 2026 18:50:21 +0100, Luca Ceresoli wrote:
> In prepataion to add more error management code common to the HDMI and
> non-HDMI branches, move error management to be common to both cases.
> 
> Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

Acked-by: Maxime Ripard <mripard@kernel.org>

Thanks!
Maxime
