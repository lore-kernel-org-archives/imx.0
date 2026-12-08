Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.19.12.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716455;
	b=er0T2L8g18RSh8J4HcsIrWfivbaYs2fcRLcvdW7sDl8ADmj1tPNsVnga4zR8vZl9V893
	 ZMeztrhQP6QeUj4t8rr8xpcBukxm/BUjMCxtRX/FXqIEAFmRu3APZqyuh1IUlqhmFsIUK
	 QUtKy7GZ4ynNlZelNtyei2uC/PCSkwNctK7/FYmFtySEdsl1hxwbeCX3MpEM4aXyVaQse
	 gBISZauobzZVMgLKxESMnsdBhJ29liX7jC5BjgCtaWXnfQhYyx2Y9Unsjn8/GvDO8UHAO
	 a+VSqm3c6gWxr0CIPFmMDD9KjSNK4iHgu2uAKrQcBcv9SH3rA6RnZ1lFm2+jTQOT3dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716455;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-Get-Message-Sender-Via:
	 X-Authenticated-Sender:X-Source:X-Source-Args:X-Source-Dir;
	bh=W56Re8tyBGBJKkCXKvNv+zr/OeGoctP6yBDiAaWlZjw=;
	b=p1+yqLabPdwW8pfMvTFFZROW1CVJBEODW4yscZact+cnGFtF1ulxZQMW4YN7QRz+C+Kz
	 u7r5EXx0B1WHl3y4zoUb5/bsODzGHN03WQqwDnFQ6C3T3Y9ND8FuA2iu2iEUBWewZET8C
	 AOho21oqnnwJkx/hsaNb/VEiI3bWqDJEn+XF92+y4FxLS7NiNjNoeh+E3GdA/p2qyv40I
	 fM9NfecQRM+S4rLYJMRAnW30JZV3sEQ6hVR2knriHxt7f16ipXrnffwWAal2HYMIO0Nia
	 FZS7tVm/zLe4RY+0xo4wXG58/jDnrltcIPam89MOd9VFBBo7v1AqWvo4Nt2++S80vLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=norik.com;
	spf=pass smtp.mailfrom=norik.com;
	dkim=pass header.d=norik.com header.i=@norik.com header.a=rsa-sha256 header.s=default header.b=jrCuwwco;
	arc=none smtp.remote-ip=46.19.12.180
Received: from cp2.siel.si (cp2.siel.si [46.19.12.180])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EA2B606A31D
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 07:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EA2B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=norik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=norik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=norik.com header.i=@norik.com header.a=rsa-sha256 header.s=default header.b=jrCuwwco
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=norik.com;
	s=default; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=W56Re8tyBGBJKkCXKvNv+zr/OeGoctP6yBDiAaWlZjw=; b=jrCuwwcobp3IjFn6RSYq3Q7qSx
	D6Tnsm3Ad2hlVy4Vn6nfJR5E5WgUSnitUyQQwjs5k1yKnRNeh8SwG2uWy9B1kQNjPdi7E8VT/Xnun
	ZFtGgirZYyVkDNvFGENNH5ej1qy/AaxDz9EMoQRCSYBIxgQBS8HGVLAaeCVLJaZ51c5VvBw6a1/Mp
	dys3vB4vDbYtqhRsi6QWWcSD+1O0qf+PNPs1TbO7m12Dcs9x2PpZlDWYi6UAX/sBlk8ls9OXbhztS
	+HfsY66NzBjluPKMpFt8Wx9HBV2nN2hkA+rYEYRyNo1wPYYj+2cBN6lHMsI5ttml1QRUqhKSdVany
	D69DpbcA==;
Received: from 89-212-21-243.static.t-2.net ([89.212.21.243]:37664 helo=and-HP-Z4..)
	by cp2.siel.si with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <andrej.picej@norik.com>)
	id 1xaq1X-0000000GtRY-23Ov;
	Tue, 08 Dec 2026 08:54:05 +0100
From: Andrej Picej <andrej.picej@norik.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	kernel@pengutronix.de,
	Fabio Estevam <festevam@gmail.com>,
	Nathan Morrisson <nmorrisson@phytec.com>,
	Yannic Moog <y.moog@phytec.de>,
	Yashwanth Varakala <y.varakala@phytec.de>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	upstream@lists.phytec.de,
	Andrej Picej <andrej.picej@norik.com>
Subject: [PATCH 1/3] drm/panel: simple: Use datasheet timings for POWERTIP PH128800T006-ZHC01
Date: Tue,  8 Dec 2026 08:53:39 +0100
Message-Id: <20261208075341.1718159-2-andrej.picej@norik.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208075341.1718159-1-andrej.picej@norik.com>
References: <20261208075341.1718159-1-andrej.picej@norik.com>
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
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - cp2.siel.si
X-AntiAbuse: Original Domain - lists.linux.dev
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - norik.com
X-Get-Message-Sender-Via: cp2.siel.si: authenticated_id: andrej.picej@norik.com
X-Authenticated-Sender: cp2.siel.si: andrej.picej@norik.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 

The PH128800T006-ZHC01 mode runs at 66.5 MHz with 1368x824 total, which
is below the minimum values of the panel datasheet [1] (Ed.003):
70.0/72.4/76.6 MHz pixel clock, 1410/1440/1470 horizontal and
828/838/868 vertical total.

Describe the panel with a display_timing using the datasheet values. The
datasheet gives only the totals, so the porch and sync lengths are the
ones of the EDT ETML1010G3DRA, which has the same totals. With a
display_timing, panel-simple also accepts a panel-timing node in the
device tree.

[1] https://www.tme.eu/Document/cc3eeaa0c96a5ed98ea714eb7a1bab84/PH128800T006-ZHC01+%281%29.pdf

Signed-off-by: Andrej Picej <andrej.picej@norik.com>
---
 drivers/gpu/drm/panel/panel-simple.c | 27 ++++++++++++++-------------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-simple.c b/drivers/gpu/drm/panel/panel-simple.c
index a944c34642dc..3447c63f54c5 100644
--- a/drivers/gpu/drm/panel/panel-simple.c
+++ b/drivers/gpu/drm/panel/panel-simple.c
@@ -4189,22 +4189,23 @@ static const struct panel_desc powertip_ph128800t004_zza01 = {
 	.connector_type = DRM_MODE_CONNECTOR_LVDS,
 };
 
-static const struct drm_display_mode powertip_ph128800t006_zhc01_mode = {
-	.clock = 66500,
-	.hdisplay = 1280,
-	.hsync_start = 1280 + 12,
-	.hsync_end = 1280 + 12 + 20,
-	.htotal = 1280 + 12 + 20 + 56,
-	.vdisplay = 800,
-	.vsync_start = 800 + 1,
-	.vsync_end = 800 + 1 + 3,
-	.vtotal = 800 + 1 + 3 + 20,
-	.flags = DRM_MODE_FLAG_PHSYNC | DRM_MODE_FLAG_PVSYNC,
+static const struct display_timing powertip_ph128800t006_zhc01_timing = {
+	.pixelclock = { 70000000, 72400000, 76600000 },
+	.hactive = { 1280, 1280, 1280 },
+	.hfront_porch = { 42, 72, 102 },
+	.hback_porch = { 86, 86, 86 },
+	.hsync_len = { 2, 2, 2 },
+	.vactive = { 800, 800, 800 },
+	.vfront_porch = { 5, 15, 45 },
+	.vback_porch = { 21, 21, 21 },
+	.vsync_len = { 2, 2, 2 },
+	.flags = DISPLAY_FLAGS_HSYNC_HIGH | DISPLAY_FLAGS_VSYNC_HIGH |
+		 DISPLAY_FLAGS_DE_HIGH,
 };
 
 static const struct panel_desc powertip_ph128800t006_zhc01 = {
-	.modes = &powertip_ph128800t006_zhc01_mode,
-	.num_modes = 1,
+	.timings = &powertip_ph128800t006_zhc01_timing,
+	.num_timings = 1,
 	.bpc = 8,
 	.size = {
 		.width = 216,
-- 
2.34.1

