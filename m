Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796121388;
	b=A4PkkdLhvFWhVWRNXxrxhVS5C7PG71woUfsNauXU3sTaMqFUcpCgt5L03shT9XFxdddb
	 9uGm6AlKpv2buNqXO+A+dl7HsluQ1K+GSpYYfYVPN6hIZVPbM+cH8s22wpC3Fl3ZrL+wq
	 3uFfwhD5rz1O8qC2CIpHVs0N+p2d+ywX3ACSgUtp93Xfusum8t+drWcu4o94Vc8Dh8PKE
	 ezDbt7WPF1FYglC9aEnitffwZ3n7e2uzeC3aP/grkTzpsADfncCcHZrSH6GUhoC+6lJrf
	 rf0/oiDXQKZEdfT/kwDLOU2Q+bNzDwoQhDSiqP8k7w3iAdlAob3HK9FbGiCF0HJunJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121388;
	h=Received:DKIM-Signature:Message-ID:Date:From:To:Subject:In-Reply-To:
	 References:Cc:Content-Transfer-Encoding;
	bh=1pSjYuln1m2mkMJ+qgcV2iu9xInONXdMhXkbifzqy8c=;
	b=3hrZgI1MXVhiPXhbo2c4XXCNfaCTVOaQethrQ99gg4qZputamvbhFm5pC9YPIxxR4adl
	 HP3PyUCgLDXnnyaYX5eIGqoRINsE9n9Abz4j6gl053U2PwFB2+s7tf4d+VNsmn+nJLiRe
	 3WNCkBoTmJvggCamAT9ofcIgx7aR0CfrCYqwot8GVJTx61sTBsKnzS8jHPLMjnBUkF8CO
	 cVlG4sDP9k0h8YRXSKgtENgumjBllhbxwELlD5ovW6XZvtXI/HKe6aXrCaeiljVqjMGqO
	 5FSFTdrOWaT2jLyO4EjP3+pBEpusPbShofaGVZ2paO52jyCHBmme1dO7gbFzEhREjkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L2mZUOdt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17AB2606A329;
	Tue,  1 Dec 2026 10:36:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L2mZUOdt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23D451F000C1;
	Tue,  1 Dec 2026 10:36:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796121387;
	bh=1pSjYuln1m2mkMJ+qgcV2iu9xInONXdMhXkbifzqy8c=;
	h=Date:From:To:Subject:In-Reply-To:References:Cc;
	b=L2mZUOdttVRMjd9q+iqdxzIcur38EF8PqNmN35foRIdeKUPmnza+UppXW8nXLViBg
	 OW7GUGQJNPpTdhBmEHqpxMMZPH1UE3qZcWjBNAwDVavD876qznGEMyutaoqbvOkFIL
	 JFEvOUsEDPPrCFjuSgkDKf81f/2OVLk4tKv+XY5+vGo5FkYmxR7bvg39MFyW2Natck
	 DhO5wNzx3Vxg6BPCDvuDWtD9eNAyt1/P0FnugzuGnmy/x24ogeA0l+/XpjwDvU2Ff5
	 J77ukDlLP7c1LY7X5KaPd83a6uLo7vtm4bjbxL8O9zo6Xme40qn4uAktj631BHpDD2
	 /wPflsq4djFMg==
Message-ID: <343d26981df9cfb3ef4926acf389c70e@kernel.org>
Date: Tue, 01 Dec 2026 10:36:24 +0000
From: "Maxime Ripard" <mripard@kernel.org>
To: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH v4 21/32] drm/panel: implement .get_next_bridge
In-Reply-To: <20261125-drm-bridge-hotplug-v4-21-822722850492@bootlin.com>
References: <20261125-drm-bridge-hotplug-v4-21-822722850492@bootlin.com>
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

On Wed, 25 Nov 2026 18:50:34 +0100, Luca Ceresoli wrote:
> This bridge never has a next bridge. Add get_next_callback func to expose
> this.
>=20
> Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

Acked-by: Maxime Ripard <mripard@kernel.org>

Thanks!
Maxime
