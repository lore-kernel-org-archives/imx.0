Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796121096;
	b=me9AYnFgvjpfGI0p86QnRmHOObeLp5vh9jwHu3OsPPcvsx+rFUf4RxftJyk9Hpl4NiJc
	 rXc9kTXuPKajDxmhplsy6T9mPwC9Yc0OxW+Q3dOSY9617T9nSytQWiBWaZlBN+vmkqMAQ
	 UrvwYMipUK7KuGisPOQyNllV0Jp+GiE72oy5/pAtitDHei1BS7rBdGpZUS1Ex9SqoYjEk
	 Dqn2elXkbH/QTDNayAtBct4/j+ARig/0QCUqNhSSFu/z5LBs62TxdxnsHb/aUPvjionbm
	 o/Hlkl408LcZS+AMKcnYKC3VK/KWPPSSILQvmUH243wpCctEx75KG4HBuqfJBfjG6xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121096;
	h=Received:DKIM-Signature:Message-ID:Date:From:To:Subject:In-Reply-To:
	 References:Cc:Content-Transfer-Encoding;
	bh=OcvSMej0laeGBPR556Sjry0P4BbB4U/liiFaKBXbPx8=;
	b=C+P93ayaRXFIeBwr1XjTWm+4pNlVdqQz+1aop57qUgUWVoG2IPp/hXqnk5hJ50NxXGbW
	 hGTy8+W1x1Tv/g1QFRRYiRmXOnScUtTAgGMr1Lm2joEqDvJq7AZrEwX4aNFfMYSVg9C6J
	 On3XQKdtjCdDRNHEd6CSThiNM6+OYQGunWgnw2272SEDzBpptS32L2VP29VcDy9K1j4R/
	 kNJoCMOZm4WBDCTyP0hArW6IKhIG4tvwoICNnQIvgvlmT8ELxGgIVirdDCOTZ6B6zrrdN
	 SFdTXwGm+4b/9UYehK9NrfF5RbF8jqEAe3RAhlWJgJVaOtbJAq3whqvcUeQrcN2B8eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mPFUwb/0";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D214F606A31A;
	Tue,  1 Dec 2026 10:31:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mPFUwb/0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DB991F00935;
	Tue,  1 Dec 2026 10:31:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796121096;
	bh=OcvSMej0laeGBPR556Sjry0P4BbB4U/liiFaKBXbPx8=;
	h=Date:From:To:Subject:In-Reply-To:References:Cc;
	b=mPFUwb/0+xkfkB9i0pjy+hv7DvpUd1Kas5CVp9KLh+zwmVZiRosKQfbeOQrIWeUG+
	 pXVjyJaR1X7xFnECge3fNxcY70gxvGaR9VgZqhJk9UmXv3K2jty7aoE2Z+Wz3Uotym
	 W8RTZ3Xm5uN/EpZ5qBlwo1+N60Ws12J/90KH6l2BXIU409Xua/40aP+rTa9bRLVrMC
	 QWOr3B/sYuLzGH25M/DkmxsOIk1z+dypsP2ANLaO0WNtSw3yiLmz/eH6SVikjhI7rM
	 YiHTHRnmfVX8FXqyEz4cvWNoGzReujTwg+c/IxBGsz5XOwxrXm71ca05aivapTBg92
	 DgNumJPdPSWEw==
Message-ID: <41b142a15402d3a4a46039ea99db27e0@kernel.org>
Date: Tue, 01 Dec 2026 10:31:34 +0000
From: "Maxime Ripard" <mripard@kernel.org>
To: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH v4 13/32] drm/bridge: initialize chain_node list head on
 detach and attach errors
In-Reply-To: <20261125-drm-bridge-hotplug-v4-13-822722850492@bootlin.com>
References: <20261125-drm-bridge-hotplug-v4-13-822722850492@bootlin.com>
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
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list

On Wed, 25 Nov 2026 18:50:26 +0100, Luca Ceresoli wrote:
> When a bridge is detached it is removed from the encoder bridge_chain lis=
t,
> but the bridge::chain_node list head is not cleared. This is going to be
> problematic with the upcoming hotplug bridge support because if a bridge =
is
> detached from the encoder chain but not yet removed, when later detaching
> it the encoder code may think it is still attached, thus trying to detach
>=20
> [ ... ]

Acked-by: Maxime Ripard <mripard@kernel.org>

Thanks!
Maxime
