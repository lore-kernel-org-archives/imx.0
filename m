Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798562077;
	b=RFdiwJYvTWvHPJnvskCdCazylH+7o86VdaRUo9HahAi3xjVvQ9EEX8hI9qIkb94iEzyy
	 KHiWf220N/lHWLrvfKbPscpFkyL/oN8cmQPOhHxfEuaWsCt2S9KsW1ZMw/ghA4lP74YNA
	 iyDtxaXckkZ17FQb32WMYtrKlP2qRsX8Gt//MOjs3gQ3aJm91ouh6ZzYG1r08A+qbcNwu
	 4usAV7034SoFDuVzOBz+A4fD09PfUFeJ9LcG8cnQPYqb36nhadjAgBAtfCc+dlnHXQ2CM
	 ayxCeTnRhfus+pEvxl3dfmdsEJlVWmAwQugI3LykQKsbFftaGrQHvJKNs70R931jvvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HsCg2Zds7zKTHTH1b8AJGcdqTyFHTRCMDrsWi7zocTo=;
	b=J2Fqy09fe/AV7VtG8kNXSbxpqveknl+pTsus4zHLODtMpN6t1OZP3/rHWZ/KEv3cU+d3
	 YCnsqswh9vY8kb8vqmqZRntn+UIwY1j4oABYyu8t8rQT+l1825N8jximj98FrJVVXpn4N
	 Vn0ur7NiTqJ5YN6RHOMne8rnM2vEl2sZKFFAgm2Loa9Y9bBl+tHoBJWYeq5B5P199oApN
	 PpWikrcyW12M4mmXeJWNxnb1sisasKuHLwPTqSz6h12lgZIjdoB4EF/CU8kOTia7H37tr
	 I0dqhd+mTO4To01l1IaQZ2HwWjvHgs/75VJUox7lYlD9+077A2xw7WWYCibBlujoBJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=Gvzbh7n1;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C351606A31F
	for <imx@lists.linux.dev>; Tue, 29 Dec 2026 16:34:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C351606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=Gvzbh7n1
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so52665675e9.2
        for <imx@lists.linux.dev>; Tue, 29 Dec 2026 08:34:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1798562075; x=1799166875; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HsCg2Zds7zKTHTH1b8AJGcdqTyFHTRCMDrsWi7zocTo=;
        b=Gvzbh7n1/Bx5q96UZoKFwZHQImVTqn81uAsRCADm0ed9n/vx5KM9b/+Dz77ZtWQjaI
         TrqRfCf1IX8qpPCfgCt+a57wHVtVhsBLcmfy6GVuVLvHdvNG0o9YuDGk4czaQ/f4ZKUJ
         weWPn21plKl/Zbl2KU/APU2jJvJ2MfoV6wWVk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798562075; x=1799166875;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HsCg2Zds7zKTHTH1b8AJGcdqTyFHTRCMDrsWi7zocTo=;
        b=EIN82U5optIopjTF0MxwKI7R0DwgRvVif6005jRFQO0xxCT7UiIeh4ZecKYO2l5wog
         UXkNRjD5YiMUbZ5eBHizjkK4LCUijhveCbF/tTCI2Y5411dRrZQUhG6RtNgSW9YpCSqx
         jkyXWZt92FNEGIWLzZwzQMxhKfmnS2nLc18WI2+UaxysGO8bIdn2j6pAMc7X1WYJ9GAQ
         ruTZeL0tXvl4jFgt+RQrj9joQXkR/L/We/+hhCZDxuG9EZWjhrsTv2u0B0EdwwMGnjI5
         5FhN+eZNIGLnh37gmOiyXvkp8Cir/8yCqB5mqeAd4TRj5tUXeURwsyl1ZpQdYeRvSw3e
         2TpQ==
X-Forwarded-Encrypted: i=1; AL+hErEOC9edJZ4kOlbQizSL2/hMdtzWSDCjgPy/d00+RtkE2jb74qiVcxBKV/dwa5m6b/rouMg=@lists.linux.dev
X-Gm-Message-State: AB4q+uEAWiOB5u8nq5WNwK1qrHpgAI+cQkRUBCmiPoiqkDZpoo7E3SNU
	boevJVcE8IjVefAh1OTjDbDXpQBM+yYX8ZgABdBUgfBDHmDyjeGlL+O0dC8hGwCyxjY=
X-Gm-Gg: AZFdTZfqU//IbUU8NfXvZQ3mjXSNK3DKeQtKjqCRmTFjXyP06zb8L/LLkpKgYit+7hQ
	AOacIIFr+NBww8I9dN1DPWQf7N+KwnGwpK9uLhUCNrBY4CVeKFO5ApMhIpcpitiIoUkRYRbPDIk
	0cQQVrCaiBKOGlV5EkXHYZN7vDMnjjiDV0ciOF02WhdBhBhE5kU/gwb9yg5flgkrSj7axW15IJI
	Xzllv7i1UYcO8A+8zLwLIIge0jm2jSJJTHG+jUYJwFEDS6mse2BPJckag81O44s0US9WfLefsCP
	r/ny+QzJtxKOqlCeJQS0uZF2u/ahaDvYMSPS6Q/n4TwPcBUaLI9F15v6FjdpCxRQ7yYFOiNR176
	fChCKPjz8Bp8OteEux128DOLpn7q9uIcUC4I/6M+tsQPebLxOw55uDLgFHS4mI1AzsCy/notfD+
	8DjWa7QRY9Qx/zXnbGrhnOtbsgfc+37bFumnWJTLH2YH2lCqDlBmUBDwfJ2YDXH6pYIFH+hHuo3
	2C2OwerQHlk0/bf8wjoTBT10iCdPD52DTbTuE5ZhljfyxX652Eh0IV9Mbgg8Opysrm+ACVGzIos
	zs+eebeEh02AlEHiGv5UB3wAYdsY6GMDa+CDteHZjn4SxyWCj9Bv/b9VVII8nnaejlkf3tPAe3r
	OAgVOGE3FmNha4FZtw1kCV7WXv6Eb08A2cfN/4kaV1Yh7l+e8qzvGkO+HrAviq/Sb3oFTDJ/X3I
	GAA8l3UJQLYzPLVjmox7leVHg8NR/wJeJUIZ/WZTWYJw2NeRvPn43iHAeCnU7Pt2NxMA==
X-Received: by 2002:a05:600c:3110:b0:4bd:c0fe:61e4 with SMTP id 5b1f17b1804b1-4bdcf8c940cmr414984835e9.17.1798562074706;
        Tue, 29 Dec 2026 08:34:34 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm851597905e9.13.2026.12.29.08.34.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:34:34 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: linux-amarula@amarulasolutions.com,
	michael@amarulasolutions.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Andrzej Hajda <andrzej.hajda@intel.com>,
	David Airlie <airlied@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Marek Vasut <marex@denx.de>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Robert Foss <rfoss@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Simona Vetter <simona@ffwll.ch>,
	Stefan Agner <stefan@agner.ch>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	dri-devel@lists.freedesktop.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 0/6] drm: State readout for the i.MX8MP LVDS display pipeline
Date: Tue, 29 Dec 2026 17:34:07 +0100
Message-ID: <20261229163429.400131-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This series implements the hardware state readout [1] for the LVDS
display pipeline of the i.MX8MP (LCDIF, LDB, simple panel), so that
the splash screen shown by the bootloader stays on, without a modeset,
until a client draws.

It does for the i.MX8MP what [2] does for the i.MX8MN, and is based on
it. The panel patch uses the atomic_sro_enable_resources hook added
there.

The last patch is the open point. The clock of the mode read out is
the one of the exact 60 Hz refresh rate (72403 kHz), the mode of the
panel says 72400 kHz, and the video PLL cannot generate the exact
LVDS clock, 7 times the pixel clock, for the former. Without the
patch the first commit of a client is a full modeset.

The series needs [3] to keep the power domains of the display on.

Tested on i.MX8MP (Engicam i.Core MX8M Plus FE C.TOUCH 2.0).

[1] https://lore.kernel.org/r/20261218-drm-state-readout-v12-0-fa96143f4e5b@kernel.org
[2] https://lore.kernel.org/r/20261229161806.384921-1-dario.binacchi@amarulasolutions.com
[3] https://lore.kernel.org/r/20261229161234.381463-1-dario.binacchi@amarulasolutions.com


Dario Binacchi (6):
  drm/lcdif: Enable runtime PM before creating the initial state
  drm/lcdif: Stop the controller in hw_reset
  drm/lcdif: Implement hw state readout
  drm/bridge: fsl-ldb: Implement hw state readout
  drm/panel: simple: Support hw state readout
  drm/lcdif: Skip the modeset for an equivalent mode

 drivers/gpu/drm/bridge/fsl-ldb.c     |  69 ++++++
 drivers/gpu/drm/mxsfb/lcdif_drv.c    |  36 ++-
 drivers/gpu/drm/mxsfb/lcdif_kms.c    | 347 +++++++++++++++++++++++++++
 drivers/gpu/drm/panel/panel-simple.c |   6 +
 4 files changed, 452 insertions(+), 6 deletions(-)

---
base-commit: 77169582385d98c10c4504f725f3761242dbd202
branch: ctouch2-sro-rfc

-- 
2.43.0

