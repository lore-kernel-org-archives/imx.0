Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561094;
	b=LVfYNSEczpHalilKLUxMcwiBN4R2hhSair6FupIdXgx3ogFUry5xv9gO3azWR3yy1fuQ
	 wWg4UCIh82bnrXSXuK+pb2YA6GbF/W0o4pS14avatJf3cq6/mKu4KAFP4rBKx17Xw5Pa/
	 COTWM59ewssdBliVmZ6YLVtPDlrx54fAct/mJt2w/Eo3H3vFUuqC0205/DjJTEEY/OWvD
	 Dw6FLBb/0JwCsh4AbqesFx4WbsNO4Sow4zEIXxGZQLFSP4Nsj3iNpOxzr6o+gLcln5Cam
	 S7CQ/gaNuo2LUcs+1wW62kKucmEmrz0V6Yj9A4EBvPoDmwcp8deQ9VEtfB0gNb/RtAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=a2AatYbfbfVAj1gz38NI+peb181Coh230+GBgZ0jNP8=;
	b=jgquitd7054jNE0bzMkEG53kDpUHbM1iNi3pX1RFFlGK5TKHExNtvfI9RVYw7cFAhTL5
	 U8hSVehPJhfjSJvJ2jF3YEdq4TSaj8XHBkQWkxE3uLbmorvge3W4QTUYX1u7DIe4/2Mp9
	 B5yVlNWk8XveLjwDC/Sz6FcX0ORiG+kp8kak78rxNc/b7EhEGgth5b/kKJ9BZhPrUoFZ5
	 MT2FGJ+i83FaZifcE38fiLm6dEw6oyICv+fuvcXLXpq7iULlbhJkH1wl4sx+sVhQu994S
	 KqVIUd7VT48b132RSttDx5jTbmWjk31hQLOsSWpxVh7TMluQLshenNuWQEos+ZYuu+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=pVsdgCyd;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D901606A335
	for <imx@lists.linux.dev>; Tue, 29 Dec 2026 16:18:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D901606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=pVsdgCyd
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so52566965e9.2
        for <imx@lists.linux.dev>; Tue, 29 Dec 2026 08:18:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1798561093; x=1799165893; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a2AatYbfbfVAj1gz38NI+peb181Coh230+GBgZ0jNP8=;
        b=pVsdgCydlfqiTgxEC9+iDxxSz7YPh3J4mTs18AXmbh+ln9zG5S11NNXLll4aQtWJM0
         lUV+5o4pItTnPXU9PbtFecirdw0pF8jKabjniIaDmZfHgGCJuAyetv3VkWHTuiO7DIbB
         YGT9jb0m5uqXKs87X1Ziu0j37gmn8vnzgAM+I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561093; x=1799165893;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a2AatYbfbfVAj1gz38NI+peb181Coh230+GBgZ0jNP8=;
        b=wZjKlZHJyFkwo1MTXwjwhjXnWuigjkd/uSyWVE3czu/kaIwmFHlmQh5KdBMMzRKK4m
         T8jYw2Cd0CQAUuQ7HfN/HZC0UxyFSGBKZ3hNatMrHdIOQMRwiju7PpXcaAHcTR1rzQzG
         tjp9g8EsYuCZ2IJ8lG7MESAOmS5Qv50rQJVD2kdvEyeF6TRWIYib9leDvV7ugR/RNeVK
         3N6xd87KiFifxHb1bznJKVhzaDyO7eODr/veeX5Lq9HrqG3jDEhPXLOJ6mOMc3FNcRal
         OcxycdVc8LLqCnPn/IIe9p+37qC6SJJ8+tLhn6gNWVxOr80UgQPwcYTPNNIYv4Ag46go
         Ulpw==
X-Forwarded-Encrypted: i=1; AL+hErENBQUHC4IkmUw0nqHosMZGpTcpropACmJrJXeG/X+ucOaOkKdjRPCaYMWR/K1mkXG5PzM=@lists.linux.dev
X-Gm-Message-State: AB4q+uEkaXr4ojzBNspWhcy4jotoR3hRe6l4Y0SPzE+JQCHpuzw6WNbb
	c99v4Vy/MymoBA0d+IlB5fIkqU5UZgpoaS59tC0fB8uz3M5a0NDnrT8Vrvzyrk7D9UE=
X-Gm-Gg: AZFdTZdFLPxN2lDoQLozfcYN8z16Ceq8oQOSXqNvZqiuCnLKNqraYkQiPWAVnbz32jM
	oxEOeR/Ld8cIAlBccd2cqdXJ19UR5s4Eb9wcpFaS653SSIB34QoRMz0J+a8waV/CAdxIr01oXF9
	xe4ZZMRLX5PwnEB4Dn+/MuCG9wzgpnwYK5yHkx/xYZICS2WYz2IEnoTs+wHm+n3+q9i4AiuTdD9
	atPhgwZqEt167UZ/ivlIko9SERC6UXbNwzjR5GJ34bXuoHHpCyPeAJ1EdloNnhFsvxtO2P+gS75
	OGAA6S8leGhBVVh7oe8IcNUSJ58rOc0kVB6AGx9Qm5sx11rHXOopmlZVx4xXUd7hF3vbfv/x0fl
	hqZjsgWnCnM8S4R/0tmHIWPZNKmkTs2xB1hb+B4nymBU7PogimE5OAGyerwZcffPlDe190x3SJ+
	XgRlsC1QissfbeYylyC5Ebx5a/snaSWy+YPJWqzeRetPtsFikZtZ6qa7CgO1RECTCziWuJ0BEJ0
	VNkJ4BueRp3a8IMRznPgml+R1ges2qmqtDkAdYUkW94h7cWNSSiVWDrGeVtVcd7EuMWY3kD28UW
	haYESl1462xG5OYdD4aoF5foWkEmq2SlIQrBz1cHwcoGTDr9uB2hfiA/D8iTww1YEP6yQqX7KHz
	knHiAPYLYaHXjBw1ch7aSK73MWksCwMEiAoEkf048KhVGIdzBXu5gBWIPa4YMZyYh5bJhBScr1t
	D8Xm7WP/cJ0G1Xm29WpT0tMtttgcccHx/SOIt2DjgifqGtNQ==
X-Received: by 2002:a05:600c:c167:b0:4bd:81fa:b086 with SMTP id 5b1f17b1804b1-4bdcf8d6318mr389606395e9.20.1798561092900;
        Tue, 29 Dec 2026 08:18:12 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm651180005e9.1.2026.12.29.08.18.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:18:12 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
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
Subject: [RFC PATCH v4 0/6] drm: State readout for the i.MX8MN display pipeline
Date: Tue, 29 Dec 2026 17:17:56 +0100
Message-ID: <20261229161806.384921-1-dario.binacchi@amarulasolutions.com>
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

The series is based on drm-misc-next and on [1] without its last two
patches, which are not meant to be merged. It needs [2] to keep the
power domains of the display on, and a bootloader that sets up the
pipeline as Linux does [3].

Tested on i.MX8MN (BSH SMM S2 PRO).

[1] https://lore.kernel.org/r/20261218-drm-state-readout-v12-0-fa96143f4e5b@kernel.org
[2] https://lore.kernel.org/r/20261122205136.138173-1-dario.binacchi@amarulasolutions.com
[3] https://lore.kernel.org/r/20261207165536.1403238-1-dario.binacchi@amarulasolutions.com

Changes in v4:
- Update the note on the bridges used with this driver
- Use drm_atomic_helper_sro_find_refresh_rate(), renamed in v11 of the
  state readout series
- Rebase on v12 of the state readout series
- Drop the dependency on the panel reset polarity fix, merged in
  drm-misc-next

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

 drivers/gpu/drm/bridge/samsung-dsim.c         | 130 ++++++-
 drivers/gpu/drm/drm_panel.c                   |  23 ++
 drivers/gpu/drm/mxsfb/Kconfig                 |   2 +
 drivers/gpu/drm/mxsfb/mxsfb_drv.c             |  26 +-
 drivers/gpu/drm/mxsfb/mxsfb_kms.c             | 368 +++++++++++++++++-
 drivers/gpu/drm/mxsfb/mxsfb_regs.h            |   3 +
 .../gpu/drm/panel/panel-synaptics-r63353.c    |  23 +-
 include/drm/drm_panel.h                       |  10 +
 8 files changed, 556 insertions(+), 29 deletions(-)

---
base-commit: 2f90014d388a396877f6292c70ddc7d7c3b1e4be
branch: bsh-sro-rfc

-- 
2.43.0

