Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797356560;
	b=evVM6wUm2AjXkh9O8LwqUCjU9763qlzb6u+Amu9zGic0vv2aCb8V4GTB6jK36Be3F2Kn
	 XCASB139pJSk8RHOg2FkhGeKWebxNcYEXaxd6/A/Zh/sLj1dMTyUIqhHbDQ74mtYKaGpX
	 kR5MncT0Zr9lLLNYtobySxkkBIpUYtf5DFjBxgGyCMDg6nQ/4hmNYGsu9x2ogL1y1piU/
	 qrrn/CFg/y/rrge81XQZsBTzW42KpyKGu2XkZn5cONzYrU/sTfuWwofRijYEso0rbNO9w
	 Yu7Tz1XRLLno9YU7ZW+MkpMBKy/cv/gmiBOacoe8E0Jkvfyrz0mf3YaebAGqOByvpKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356560;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:From:Subject:
	 Cc:To:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=wsxvpPPgxg0F78lTnVNeXfr1XFo/VWeSPIyGftmlEzA=;
	b=xps3wkMgOWAUsHZDbLYrs6qQVmOVIe+db/Jubkl7s7LvJvfY4Sl8UoBJ3jyFbqu+NYK6
	 rP4cbste+xHoDuviQ2Wvt0Y9F53WQfO9GrtndQw9ljdpAEK330JkPdNq8cVK866Cv6rqG
	 iA9b+VaSxpagbVoXaifOzu7+R2z/XlRDFfwwbbisKXPerdA1HGMVble6eW37iGQO4EgGB
	 EIJZN9FPJD4EKqhKgOWTeUPgeT5i9jQrBTzGX64rasqRyfFfZrr5X9/A4Z96opnDP64Em
	 j5SghrljyxnR88Q/Lg62PKnLqXl/pnLO8+T7b6kob0ln+742bdSVJID7DZQLSFRVeYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=MTRmRORi;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D416A606A332
	for <imx@lists.linux.dev>; Tue, 15 Dec 2026 17:42:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D416A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=MTRmRORi
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 31C114E4191D;
	Tue, 15 Dec 2026 17:42:37 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E23BD60498;
	Tue, 15 Dec 2026 17:42:36 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4A5E3103C14C7;
	Tue, 15 Dec 2026 18:42:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797356551; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=wsxvpPPgxg0F78lTnVNeXfr1XFo/VWeSPIyGftmlEzA=;
	b=MTRmRORizcikacphz3yhSzShcHCEOP8Av4S0lMXe9ABrwvfGOpjqQHJ+S3l16ma6ho5E+4
	PlQo5Vw/C94Ysoe3sMhVN0mhiYbR5p8jJVnvvHOJKL7CJ+pMn5CoMhUXiHn/KvWIMjVJnu
	drOmiZFV+t9wNHPWqGBINBOU3iw8fOxSSpMo/18lltmPvNyIHZM3TMzlEdZ1xSQCYdAf6/
	0YwREdE7f2fvs3bgJ0sQAUAGfngj4x2iFKJt9q3YA/WFXtelU3JnRvmdXNdFx2/zV9bEeV
	aUWPqvxy5CuRzKs78l+LPpMYffgz2HrfoMF6xx5gtF09+nmwW65bHefyrs57iw==
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 18:42:19 +0100
Message-Id: <DNLHPVJY2A5F.1E5YNZ8Q504KF@bootlin.com>
From: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH v4 16/32] drm/probe-helper: add per-connector polling
 enable/disable
Cc: <dri-devel@lists.freedesktop.org>, <imx@lists.linux.dev>,
 <linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
 "Andrzej Hajda" <andrzej.hajda@intel.com>, "David Airlie"
 <airlied@gmail.com>, "Dmitry Baryshkov"
 <dmitry.baryshkov@oss.qualcomm.com>, "Douglas Anderson"
 <dianders@chromium.org>, "Fabio Estevam" <festevam@gmail.com>, "Frank Li"
 <Frank.Li@nxp.com>, "Hui Pu" <Hui.Pu@gehealthcare.com>, "Ian Ray"
 <ian.ray@gehealthcare.com>, "Inki Dae" <inki.dae@samsung.com>, "Jagan Teki"
 <jagan@amarulasolutions.com>, "Javier Martinez Canillas"
 <javierm@redhat.com>, "Jernej Skrabec" <jernej.skrabec@gmail.com>, "Jessica
 Zhang" <jesszhan0024@gmail.com>, "Jonas Karlman" <jonas@kwiboo.se>,
 "Laurent Pinchart" <Laurent.pinchart@ideasonboard.com>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Marek Szyprowski"
 <m.szyprowski@samsung.com>, "Marek Vasut" <marex@denx.de>, "Neil Armstrong"
 <neil.armstrong@linaro.org>, "Pengutronix Kernel Team"
 <kernel@pengutronix.de>, "Robert Foss" <rfoss@kernel.org>, "Sascha Hauer"
 <s.hauer@pengutronix.de>, "Simona Vetter" <simona@ffwll.ch>, "Stefan Agner"
 <stefan@agner.ch>, "Thomas Petazzoni" <thomas.petazzoni@bootlin.com>,
 "Thomas Zimmermann" <tzimmermann@suse.de>
To: "Maxime Ripard" <mripard@kernel.org>, "Luca Ceresoli"
 <luca.ceresoli@bootlin.com>
X-Mailer: aerc 0.22.0
References: <20261125-drm-bridge-hotplug-v4-16-822722850492@bootlin.com>
 <7aba37598d4850a088d008768f78ae46@kernel.org>
In-Reply-To: <7aba37598d4850a088d008768f78ae46@kernel.org>
X-Last-TLS-Session-Version: TLSv1.3

Hi Maxime,

On Tue Dec 1, 2026 at 11:32 AM CET, Maxime Ripard wrote:
> On Wed, 25 Nov 2026 18:50:29 +0100, Luca Ceresoli wrote:
>> With the upcoming DRM bridge hotplug support, drm_connectors will be add=
ed
>> and removed at any time after initial card probing.
>>
>> This means the existing calls to drm_kms_helper_poll_init() at probe tim=
e
>> will not enable HPD on connectors added later on (and potentially not st=
art
>>
>> [ ... ]
>
> Acked-by: Maxime Ripard <mripard@kernel.org>

Thanks! Sadly I'll have to drop your A-by in v5: fixing the nasty issues
reported by sashiko required a relevant rework of this patch, adding flags
and reworking existing functions to avoid enable/disable_hpd imbalance and
potential spurious polls on disabled connectors.

Luca

--
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
