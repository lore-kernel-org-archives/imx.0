Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999739;
	b=JgmbnrVbg4BMDc1XSBS8PbBnsXLo5HTLx8zun0Cv2f4cT+mEK/zkKt6CLil32zffphRX
	 TkaMLDvPJJaCUHZtrwYz2pABGXFEg19o0/QTfLQQMSl4X4rN7sBXpYkn50zcQxbyD+icM
	 Iwha4sjIuHoHh6LAodDiUchY4ovzGfV/YycL7bUGvzbUB2JG+Nt643f/3iqHV+efNPgQO
	 El1yYHD2gyBIbHaFTeEbzXmKfEUqTTYYATJ3IRSMBG3VGSJJujy8vDwPEP7kZ8pR9yh/Q
	 rEIHyJqUm5Dmoauj6Y/72yMHy65zh6LI29ZhHKBSsqxb4hUUaGk+jrCw9uwj/Gfe6LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999739;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=jNUQOj/gNQ9ZcaFMvWgDIYtAvh1gFamRN0aj3XImEJU=;
	b=yPCKmCND2xsM0YJKJzADbAXNGLtxZElGgV2Y3fDZsQV90IXwH/PUBbz48a4+5Z62nmwI
	 9SIwvhQVcZmVKrsdbwv3Sy2NmOQTYU/isKELNKAuAer3rc9I7FDjPK1iWBUd4SkYW4tGx
	 4FpR6tGswN3stSrvwbMz9SVL8InMHBXry8w2uWjGzwRXvZQx5oEcVVjUmSO+KzmLI3inG
	 6dDxC8lbz88YvRcO/jdaWo+9Zhv2O3uO3gQc2jLFv3p240UPGeUTbdc9yCpfpj8rahO91
	 g753eyjWEjTVQ3iZ5rAHPEtFJAJJqaEwHoNB0n38zQxp5j5EjarcgSr2V/Ot9SfSalQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=glVOsdN4;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FA2D606A691
	for <imx@lists.linux.dev>; Fri, 11 Dec 2026 14:35:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FA2D606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=glVOsdN4
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so725948f8f.1
        for <imx@lists.linux.dev>; Fri, 11 Dec 2026 06:35:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796999737; x=1797604537; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jNUQOj/gNQ9ZcaFMvWgDIYtAvh1gFamRN0aj3XImEJU=;
        b=glVOsdN4psKPgnHyZKm/p7uiExo1m0xyv7Bv43G/stWKnFEpmBv6dSUQ9752R9kPDi
         LezZ8KrLu17gdzkCQL27qZSjGVJQiwB6jRq7rGELkCHRb/AviX/0pE7vHVlKeic3aQDZ
         e58VdiYUxd4eylfjfcEjoS1fNjueIivvQniaw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999737; x=1797604537;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jNUQOj/gNQ9ZcaFMvWgDIYtAvh1gFamRN0aj3XImEJU=;
        b=JXNIA/J+3IVPt813wxopAcc+GOvVFz8SsXjD51O8HFYjID3bhgxUCZCnDlmCokCWV1
         4SyIIVivqBFghel1M2f4CWmx4M1UoA1tmi7o8wt0Kd1jA7n7+5aGjjZkGC/Cv/mj8drL
         FfKBx01bWtvfF0iZ5I/BtEivQAzQ0w5tT+UtHGLKh/Sdq4iqOZ8KrtYamVWVfJG/2+MP
         Xx/Q9YR5+o7P98m3vFDjkspzO+3Cs4nXQ9HYwPkujHD2SfYbcXrljrIUX8eNzkfvVYbF
         lpHBzntptDpZKA4e00uXdYCj1Pxq+FXW2lf5/pldgv4fikOyZKqXhjihHWLBEO/kC8BF
         pWwQ==
X-Forwarded-Encrypted: i=1; AL+hErGRax+KYTJLLWMtOepXy2L52Wjfc/0z4XbxDKBYrU6yzvQLea9F15a1wO1MYVTMMJQYxZI=@lists.linux.dev
X-Gm-Message-State: AB4q+uFuRd1ggwhVK1ltlHgJ1hPZSa7m47/pN9YPhx8UCzfFpPofZUZ/
	+viCohWW+MU0GSoTVZJWWNtZ7T2iJx003sYDCri3c43+MK3BGmrAUvI1r24zKfk8yWo=
X-Gm-Gg: AZFdTZdhvR0IEQYAuFYVo3eCOI4b8TZzeT7+5QWY/8bAcsAZiRsjiKbt+CnOO0Gjsx+
	VN1bE3Is5q0u8dgqO8zuOuO3SxChytJ9/Q95qq9G9gqiUwxh1hMcswrSQ/22fRaIpHFHhr0puqt
	wK/WzdY+gFpSecuKA50IlNnjR6+WSAEX2oTovC/WEvXk80e2ZlwUVz9CaQU0HAMciwVsC93b6w5
	P5pbRY10gXGuKBg9ZBp4ncvR6zv5NZVOdQ1EgXM1c5w7Rp7Ui7pJf5j/xosvgAZLUkmX17jJYhm
	s6Tgw2OpD09lDarOixnhQke4MSVYn0igom7rBlbB6JUtSwSPd2bI4Tb5swjxL8oUah+tJNJfq18
	0RKu44sphafx3RwazPu6qimwpBvek9sDZhrSPmJBegwl0/rsQqRvVbS3xU+O/wfgM4kRgzLumUj
	NxmU2Vi8Shmca3RjGOHRtclnxM5nHdvsLdS0MRrYYbZjuf7YZMg4wi1Nbvw7o6VVZJX26moYWeI
	/YtlRdMHhveWSVMOl+vip7EL/RfdgI2SaJbuXG1e+eeOg3Dmn47Dk9n6jIVEMj5EuTKki6AfNVB
	iNGcG6/+uyvOlFQJkTlpJB1ozIcIdFDQ2DThmWenskXJE7Z/m4duSxdDIaRtbAAsqctTHx3vxwK
	/34kxSb4cvTk5S+JaIPm6cGa+zVBfbxQ4oBXn9Maf8epohCcR6gPA+pYXEBUi1Bjl/c1OZRXkFd
	6Gy9o3L8oz26LFUzH/JFL9NSuPIl5R2A==
X-Received: by 2002:a5d:5958:0:b0:4ad:5e91:8fcb with SMTP id ffacd0b85a97d-4e33dee8194mr3649539f8f.25.1796999737274;
        Fri, 11 Dec 2026 06:35:37 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-82-88-50-146.business.telecomitalia.it. [82.88.50.146])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7ab52sm6229904f8f.28.2026.12.11.06.35.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:35:36 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: linux-amarula@amarulasolutions.com,
	michael@amarulasolutions.com,
	=?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>,
	simon.holesch@bshg.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Andrzej Hajda <andrzej.hajda@intel.com>,
	David Airlie <airlied@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Inki Dae <inki.dae@samsung.com>,
	Jagan Teki <jagan@amarulasolutions.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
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
Subject: [RFC PATCH v3 0/6] drm: State readout for the i.MX8MN display pipeline
Date: Fri, 11 Dec 2026 15:35:05 +0100
Message-ID: <20261211143522.1625424-1-dario.binacchi@amarulasolutions.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This series implements the hardware state readout [1] for the display
pipeline of the i.MX8MN (LCDIF, Samsung DSIM, Synaptics R63353 panel),
so that the splash screen shown by the bootloader stays on, without a
modeset, until a client draws.

The first patch adds the hook a panel needs to acquire its resources
when it is found enabled, without being reset and initialized again.
It is standalone and takes the place of the last patch of [1].

The series is based on [1] without its last patch, and on the fix of
the panel reset polarity [2]. It needs [3] to keep the power domains
of the display on, and a bootloader that sets up the pipeline as
Linux does [4].

Tested on i.MX8MN (BSH SMM S2 PRO).

[1] https://lore.kernel.org/r/20261127-drm-state-readout-v10-0-0259582d45a8@kernel.org
[2] https://lore.kernel.org/r/20261211135659.1610084-1-dario.binacchi@amarulasolutions.com
[3] https://lore.kernel.org/r/20261122205136.138173-1-dario.binacchi@amarulasolutions.com
[4] https://lore.kernel.org/r/20261207165536.1403238-1-dario.binacchi@amarulasolutions.com

Changes in v3:
- Rename the hook to atomic_sro_enable_resources
- Make the patch standalone. It no longer depends on "drm/panel:
  Prepare and enable panels read out as active"
- Reword the comment on the rate of the clock
- Drop the rounding of the mode clock
- Rename the hook to atomic_sro_enable_resources
- Rebase on the fix of the reset GPIO polarity
- Request the reset GPIO deasserted at probe instead of as is
- Drop the check of the reset line from the hook
- Rebase on drm-misc-next and on the fix of the panel reset polarity
- Make the panel hook patch standalone

Changes in v2:
- Rename the hook to sro_enable_resources
- Call the hook from the panel bridge install state added by the
  state readout series
- Set the atomic_sro_install_state hook of the mode config helpers
- Use drm_atomic_helper_sro_find_refresh_from_clk() for the mode
  clock
- Use drm_atomic_helper_sro_create_gem_dma_object() for the
  framebuffer read out
- Use drm_atomic_helper_plane_compare_state()
- Update the atomic_sro_install_state hook to its new prototype
- Save the mode read out from the hardware, as no mode_set is run and
  the PLL is configured from it when the bridge is enabled again
- Rename the hook to sro_enable_resources
- Rebase on v10 of the state readout series
- Drop "drm/bridge: Add atomic_sro_install_state hook", part of the
  state readout series
- Drop "drm/mxsfb: Switch to drm_mode_config_create_initial_state()",
  merged in drm-misc-next

Dario Binacchi (6):
  drm/panel: Add atomic_sro_enable_resources hook
  drm/mxsfb: Use the bridge connector
  drm/mxsfb: Stop the controller in hw_reset
  drm/mxsfb: Implement hw state readout
  drm/bridge: samsung-dsim: Implement hw state readout
  drm/panel: synaptics-r63353: Support hw state readout

 drivers/gpu/drm/bridge/samsung-dsim.c         | 130 +++++-
 drivers/gpu/drm/drm_panel.c                   |  23 ++
 drivers/gpu/drm/mxsfb/Kconfig                 |   2 +
 drivers/gpu/drm/mxsfb/mxsfb_drv.c             |  26 +-
 drivers/gpu/drm/mxsfb/mxsfb_kms.c             | 369 +++++++++++++++++-
 drivers/gpu/drm/mxsfb/mxsfb_regs.h            |   3 +
 .../gpu/drm/panel/panel-synaptics-r63353.c    |  23 +-
 include/drm/drm_panel.h                       |  10 +
 8 files changed, 557 insertions(+), 29 deletions(-)

---
base-commit: 973326bb9e75dd0eabf6a860b3eb61c09d50f5e5
branch: bsh-sro-rfc

-- 
2.43.0

