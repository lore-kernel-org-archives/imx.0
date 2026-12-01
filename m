Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796120533;
	b=235xKxnptl0X88C42a4zYCXbYVSu78QXEE9FthrlytbikiTOhpFO/8KDk+GqQopLO/3C
	 N/S38pr3gSX60/mq/0jNJAtVFeX/kcEfc+3OjZqke0shmZQjjc5bljJaEb7jjqUWkuD4m
	 F214hnk0cuxQxmN03SH4H1Xj4jgVnpQB9ZhH/nfomJ76+NGuV00o+iwpnIrq50cCNMOqG
	 15+vTGpgA3NF22dkhMIgEGFHtwEwTSZe55xCKIdNzinZm5cEQng4F2+o0WO+gi48lFdAE
	 RlgCN6G7p+smbz703AxKiv/CSz72/uwOW1snUqQ0o8JfmDmaQZqf/BBXLSUcBxLWvVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120533;
	h=Received:DKIM-Signature:Message-ID:Date:From:To:Subject:In-Reply-To:
	 References:Cc:Content-Transfer-Encoding;
	bh=2/pX7N8yjnsYlCsbPPkoS6b0YaJIWA0/pKQtUfRL9PQ=;
	b=kRNwFX1jWTNwWh2xG7DrL6yw+4ac3sENBM4eZ04Q9eir7XHqd256qKMskOfSg0eAQye4
	 4h2M4dStXTrB3DIOcYYZoDXiZ1u+qxNIhidWQeOKxjZsB1C1VnvnzUT6G/ciVawcGmxNu
	 ad6PbNk3VSg1zffKMFNSDFOtN8uWADw397XU8kCg7lONkG37oFaPPYO8ULLIMshuKhZqu
	 ZdydT733553G6Z35NcNCovYZU0zLaRToGkLbKoxZxqJRF4LDA14uzSj8UPnDpcg6Z5fvo
	 Ku8ht80hR55XpXMlQNje1K9be2V2pQEeNVftJNmWdOZg5fH9GIBczeM5HoE3+qburig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DUUuBAWn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E967606A31A;
	Tue,  1 Dec 2026 10:22:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DUUuBAWn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 092E81F000C1;
	Tue,  1 Dec 2026 10:22:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796120532;
	bh=2/pX7N8yjnsYlCsbPPkoS6b0YaJIWA0/pKQtUfRL9PQ=;
	h=Date:From:To:Subject:In-Reply-To:References:Cc;
	b=DUUuBAWnBBAEbc3P92XEjt9qbHgoRSeVsxAvDQDzmn8ed34K9IYxJCXEtT3/x8STf
	 kKBiHAqklaEPCJjOEZoh+rCnPppGPXKKnedD72ceCnVV3Sh8SqsEsXgEmX3U7JgWkw
	 EBZFwomU2WrUl7XEp178R0aGF19btea6FbRrC6jqVJpGqjPvMd03iKtJ+JY1YMtckS
	 t+Xd2yeGmQuKmx9nPbsOJS4m0hnU7XTG4CDqLGNv3Z9r+YeiahsHQtoNsaEcqc7vim
	 tsXncBWnpf1vcykLIlXN+Z3UX2TyjxQ83fvVLJ48pDYeN0kbwjkhWDtJHjFG1irv6C
	 WlZOiU8HbPd1w==
Message-ID: <73ba1765e6ce9e1160959d88b12a7dd1@kernel.org>
Date: Tue, 01 Dec 2026 10:22:09 +0000
From: "Maxime Ripard" <mripard@kernel.org>
To: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH v4 04/32] drm/display: hdmi-cec-notifier-helper: add
 non-drmm API variant
In-Reply-To: <20261125-drm-bridge-hotplug-v4-4-822722850492@bootlin.com>
References: <20261125-drm-bridge-hotplug-v4-4-822722850492@bootlin.com>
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

On Wed, 25 Nov 2026 18:50:17 +0100, Luca Ceresoli wrote:
> For bridge hotplug drmm allocations are not suitable because a connector
> may have to be added and removed multiple times in the lifetime of a card.
>=20
> In preparation to support hotpluggable HDMI bridges (and the
> drm_bridge_connector) add a non-drmm variant of the CEC notifier
>=20
> [ ... ]

Acked-by: Maxime Ripard <mripard@kernel.org>

Thanks!
Maxime
