Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.194.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044290;
	b=ofvMzERVPdKx3AQom209y8WaoRDYjPCCPo9fqx9HTDOyZQ64Nf5ZZlVRBt+GQwK3S+iS
	 aNsvzRM1uepsXjvExgE0rfgTIV90+xs0hgWpeK7d9nnOnnAk3DHky17S45H/nzwUyIu/8
	 hZKCZrZA6J9HmAlvzPW67iclM7gEiN7BOYwIEwbmrIJ8fDDOTntTHWkR9eFO/6f5sW+9L
	 OR53I6zio3dFnTyj1kJX2rd6CvDSG9dAAS9uhQ8AwVor6YLLu4dFBMOQaW9qZkyj8epdw
	 enpHsNFZR7rtRrhQZoML9J2c6syfdfwc/YhzCl+Y/tlWKWBtntFwf70p8Fkj5sbAYAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044290;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=tYurblPFLPR8wfh+tot7b28RFiIkQDtvBmg4SrgQ2VA=;
	b=IMjnHPpHLz4wH+6UtxFJd1lasaWPgl2KOMtaNXxs7XpRsC+Ga8IloDjW/DyZtSqz+KCc
	 oaFY8G59tKFWoLSo9zu2JJ0UPcNSWXVloPPVPl0SbaA7e34JIMiPfoMoqKGMkw7vnvmFX
	 o/HXae3oCKLIXgI/sBYO9L5G5RfGj08bNOlyBZRTZs/14s/KPrqa8X3T4zK4+La/xXeao
	 9y+dkRLuHrUsmm7PqWe5QZ958QlSJfO8Z65NVvbG3hR6xoqxWWiHhwVq2S2LHxkq9W/mo
	 +J+lyiHOheaa2r4hiu8KvHxCQgBlTzm5beEsxVq2uQWLpqq6cb9tgT0g2McpYNaadKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dolcini.it;
	spf=pass smtp.mailfrom=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b="GR8w/9SF";
	arc=none smtp.remote-ip=217.194.8.81
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C1C6606A31F
	for <imx@lists.linux.dev>; Wed, 23 Dec 2026 16:44:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C1C6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dolcini.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=GR8w/9SF
Received: from francesco-nb.. (xcpe-178-82-167-143.dyn.res.sunrise.net [178.82.167.143])
	by mail11.truemail.it (Postfix) with ESMTPA id 339F01F96C;
	Wed, 23 Dec 2026 17:44:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1798044286;
	bh=tYurblPFLPR8wfh+tot7b28RFiIkQDtvBmg4SrgQ2VA=; h=From:To:Subject;
	b=GR8w/9SFbojyjBHr57rkx9hu2+UkzUYHcmMItMJiZy+9hv1b9k5SQqz4fnNSqVNix
	 ZKnBoymFell/cEI/8rX0jc0vKvvGwi6bgatln7u6e1cmy+bXWHbLJf7h6b6QXNP5E9
	 c8NW13zT3l22wwc/lpsyL8au2TfRMK/XoDLQqJRny9BPBQoMKKVToMrSnEDmAS7wWa
	 FOURbikJO17gH0tBF3FHb1jSYbuKOrr/nVV5eoVDZlrsbivWOgILEVUWCS86qNoWin
	 KNXyNR3GRxWkEfkvvkFw82GWgAvwRTloz5Z0Pxo8IWV1i9KZ5IKQCxf2GtyH0JTZCZ
	 yYE182pwNKYaQ==
From: Francesco Dolcini <francesco@dolcini.it>
To: Francesco Dolcini <francesco@dolcini.it>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>
Cc: Francesco Dolcini <francesco.dolcini@toradex.com>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-bsp@toradex.com
Subject: [PATCH v3 0/4] drm/bridge: Add Thine THC63LVD827 LVDS encoder and 10inch LVDS panel on Colibri iMX7
Date: Wed, 23 Dec 2026 17:44:31 +0100
Message-ID: <20261223164437.382072-1-francesco@dolcini.it>
X-Mailer: git-send-email 2.47.3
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

From: Francesco Dolcini <francesco.dolcini@toradex.com>

This series adds support for the Thine THC63LVD827 DPI to LVDS encoder and
afterward uses it to add DT overlays to enable the Toradex 10inch LVDS panel
on Colibri iMX6ULL / iMX7 with the Iris v2 carrier board.

v3:
 - driver: name the struct drm_atomic_commit parameter commit, do not
   disable the regulators in atomic_post_disable when atomic_pre_enable
   failed to enable them (Luca)
 - add the tdx vendor prefix and the -v1 display version to the overlay
   file names, add the display datasheet link, update the GPIO comments
   to match the Iris datasheet, place pinctrl-0 before pinctrl-names
 - collect Acked-by tags

v2: https://lore.kernel.org/all/20261005095006.20290-1-francesco@dolcini.it/
 - address review comment on the binding (Frank), document the power
   supplies
 - driver: add power supplies support, enforce the input sampling edge
   via atomic_check, use bridge.next_bridge with
   of_drm_get_bridge_by_endpoint(), drop unused code
 - move the common part of the Colibri iMX7 overlay to a dtsi shared
   between Colibri iMX6ULL and iMX7, minor cleanups to the overlay and
   the Makefile
 - new patch adding the Colibri iMX6ULL overlay

v1: https://lore.kernel.org/all/20260908100230.83796-1-francesco@dolcini.it/

Francesco Dolcini (4):
  dt-bindings: display: bridge: Add THine THC63LVD827
  drm/bridge: Add THine THC63LVD827 LVDS encoder
  ARM: dts: imx7d-colibri-emmc: Add Toradex Capacitive Touch Display 10"
    LVDS
  ARM: dts: imx6ull-colibri-emmc: Add Toradex Capacitive Touch Display
    10" LVDS

 .../display/bridge/thine,thc63lvd827.yaml     | 138 ++++++++++
 MAINTAINERS                                   |   6 +
 arch/arm/boot/dts/nxp/imx/Makefile            |  12 +
 ...is-tdx-panel-cap-touch-10inch-lvds-v1.dtso |  50 ++++
 ...is-tdx-panel-cap-touch-10inch-lvds-v1.dtsi |  71 ++++++
 ...is-tdx-panel-cap-touch-10inch-lvds-v1.dtso |  48 ++++
 drivers/gpu/drm/bridge/Kconfig                |  11 +
 drivers/gpu/drm/bridge/Makefile               |   1 +
 drivers/gpu/drm/bridge/thc63lvd827.c          | 236 ++++++++++++++++++
 9 files changed, 573 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/bridge/thine,thc63lvd827.yaml
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ull-colibri-emmc-iris-tdx-panel-cap-touch-10inch-lvds-v1.dtso
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ull-imx7-colibri-iris-tdx-panel-cap-touch-10inch-lvds-v1.dtsi
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx7d-colibri-emmc-iris-tdx-panel-cap-touch-10inch-lvds-v1.dtso
 create mode 100644 drivers/gpu/drm/bridge/thc63lvd827.c

-- 
2.47.3

