Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984139;
	b=D6aU3XQHNWtcWuWwPTbxA96I3DwKGwIp/l+Sr2bkXn5hlV1IdovVNCTfM2xXcfdtUgjy
	 pO7mWOd68pqEdL1lQeyo+atoB3rPYp6f3cX2jxwSnP0Xdmju4cb1AacB6p1fqCXPnUFPz
	 ErJ6BdSiJ0YTwbc/+3qFBSKM4tzBbkHV+Sqzd7zKwXcXZkvJD0fpk6ciDdpRR/jcTfn0I
	 oOlDWrk7yeNMu2tgn5A/jnur0UKm1IRsSxpUxzZxQxzww6gNmyuXOl3GvVmDI2M3JxRd8
	 8t9DTgY5wP3XFX0ebxQukGsPrDE6W7B0wMEXp1kasa1VSn6pCOYXvLBrr54bWAhSYzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984139;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5Jaw906u06wTU0shvbYGOaZYhxAf+U2tN2KckBSOdVM=;
	b=4sjliyvRA+biC9IR7IrWGiJ59taClFTuq9o9+8tJriDvscsNWWkdvPh5ozBmE/raU0+2
	 mr2y2+E11VCdZ4n/uPBRoL6sjiB9yWl4jcZKntAf759XZa/FavhG2lId6TGR2YRN1fO8J
	 VxIpm8Mck9YrIZ5SpAoXTx9EQKyUnejtO4l7zfyHgmJqxWCwdGdPZX1p1A2zD3VfdGoGO
	 +I3QPc1AJfP7guAonLdv+93NP6MUhEnSKndK0Jfx/gGMNdGlbJmQbLzqFUIxNfnelShiU
	 vaIuaHnab0CLR6k1FK3YuDfMhjK9oGe9uqwzH34xFR1PocIuFPY4EDkZJgZbaWBjTXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mechasystems.com;
	spf=pass smtp.mailfrom=mechasystems.com;
	dkim=pass header.d=mechasystems.com header.i=@mechasystems.com header.a=rsa-sha256 header.s=google header.b=QwwopsRl;
	arc=none smtp.remote-ip=74.125.227.193
Received: from mail-pi2-f1.google.com (mail-pi2-f1.google.com [74.125.227.193])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0166606A31D
	for <imx@lists.linux.dev>; Fri, 11 Dec 2026 10:15:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0166606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mechasystems.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mechasystems.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mechasystems.com header.i=@mechasystems.com header.a=rsa-sha256 header.s=google header.b=QwwopsRl
Received: by mail-pi2-f1.google.com with SMTP id 41be03b00d2f7-ce19e138c64so1645a12.1
        for <imx@lists.linux.dev>; Fri, 11 Dec 2026 02:15:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mechasystems.com; s=google; t=1796984138; x=1797588938; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5Jaw906u06wTU0shvbYGOaZYhxAf+U2tN2KckBSOdVM=;
        b=QwwopsRl2bcaEyNq3iiqXNMhbDtNpaDiWxEseUv58j1dpujgGZCYPD7pyY6no0CJbQ
         0ayNIAX/rVdboadwNAYKIxzE27GPuZ71PIpJ2G9o/wfQJhn1HlEceU9ZsKeRAiMp9jOe
         ikVAuDj3r4Pxsur23v4IMp+Q0CGByZHPJoO3GEkuHEW3bYtYIgC3JgVowXYYtydTQOjS
         5HuZNIEkQLjw3ovSKmD4g1/NGOJEUi8/qXwUOtx3/ERFe5zHFSh+w8OUwG0OAYuEC514
         bWmKTO6p6vBl5UCqXcdCcuZ0T1/i+tu7xnrOkabKiPY1GdB8cGypd00S4MW5TLMIBOr4
         4L1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796984138; x=1797588938;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5Jaw906u06wTU0shvbYGOaZYhxAf+U2tN2KckBSOdVM=;
        b=qGvXKmFINBvYClthX/FK9dFlAentjDaXCQSHC61ZXK1k23LTbWsKhAdZ6iKEELwne2
         p7RsembwBjZHRYzCl/CgVTMKjlItgJC7jO52m2bs1y1f2+u8miyTvWURcucpt5Lw8KBM
         eZhOSUnIfeXzvf/dQNTFAz+DyOrHp/LkAN9W/ISvOCgnJaw97PW/dJ5uZeLyph/OhV9o
         ogaXZlNzbR151jJInc8kyrnk6AXYKXhjv2E+vU+Azs3fqYTNLn9wTrF0j39hz2QGYcPp
         L57qftonL9JxMJzEjRne3ZmL+y4wh6q0IvJcsjlECAO8gzI/7x0Xq8f3IbaaLqTxgwZl
         3M4Q==
X-Forwarded-Encrypted: i=1; AL+hErFs2PwBokOn8rLl20oKSpRyCGAtvUn7Z2SQ3anviQ7JgvIUwjaFKNpezeRyWIt/1BnGfWo=@lists.linux.dev
X-Gm-Message-State: AB4q+uGoINsuhO/XJMseMBPuMf+x4+3+iJScaApqwGE34wDnz9Us7oBi
	aK8FNmIwoT4V7Jqj2ThvDqgkdOVmphBPeu/kH/VxTFmcNcpLb1Wm7W9kwIdrxtWLayA=
X-Gm-Gg: AZFdTZcG7sN0aY5kMO5QpCv6dT8w+lfjGadqYkogGIQ/5ZAl+SqBpRQ52DHDP+PhKeK
	dpReu0uQ6tpbjoZhcwyl4zrVaJbiHKVLkiTjtel0nYnyFbB0CwyR3iWsdHwcLPURC2r5JfyRdao
	u297pyMhqggsUcqYcIj6uygi7EJuQyF/YOsMo3gXUaK7urHDCfy9lYRyAO5G4XQLcV+eYox1UCB
	VrNQ4gB1Rs3UAcRBkK5/9KjmaITosa1Mx7ZUgmCLi+xzlk4OkP/rqwEPd2NzzKhvz4ht30EQc6m
	/eOjI/Tav1yq8/CFHefoHKuMspR39M1+RPsUVIgjHMw+1VAaOaS/uNBdHsjx88e8s0/fQ7aITms
	EphXwybaw5L4vMrZSqWt0dYlNFerE0uT6MlDMks6BZEyklnvblIajUwslJEDGOl76R91q58PHFR
	bRF/lSfuDVRoGOwr9JpWkhOAsBfwOj3QYuny16peEPxWYQxAbdS4pzZ8xx+AN+PWJ8XGQPR9rqK
	aG6UTGE8r6aZjQYgOqNVdmbog19pbozqAR1igMX3UAm3c23UtSJHwl5/unixa9loFUw5sKs13tb
	RcPEUmfQY3w8SvgSmzsSDl9AHSylqWsXo3PTGUNBwmXFbKh3+xsLQ6c0XhgK6HVsBL7xsOs=
X-Received: by 2002:a17:90a:d003:b0:3b8:70b2:456f with SMTP id 98e67ed59e1d1-3b8c2fc01a9mr745153a91.29.1796984137964;
        Fri, 11 Dec 2026 02:15:37 -0800 (PST)
Received: from fedora.taild9c4b8.ts.net ([49.36.103.94])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bededf1fsm3010858a91.1.2026.12.11.02.15.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:15:37 -0800 (PST)
From: Advait Dhamorikar <advaitd@mechasystems.com>
To: Marek Vasut <marex@denx.de>,
	Stefan Agner <stefan@agner.ch>,
	Thomas Zimmermann <tzimmermann@suse.de>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	dri-devel@lists.freedesktop.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Mufeed Ali <mufeeda@mechasystems.com>,
	Advait Dhamorikar <advaitd@mechasystems.com>
Subject: [PATCH] drm/lcdif: remove generic graphics drivers during probe
Date: Fri, 11 Dec 2026 15:44:53 +0530
Message-ID: <20261211101453.146516-1-advaitd@mechasystems.com>
X-Mailer: git-send-email 2.56.1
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

A generic driver such as efifb binds early in boot to a framebuffer
left by the bootloader. imx-lcdif later takes over and reprograms the
display controller, but never removes the firmware framebuffer driver,
so it stays bound for the lifetime of the system.

Use aperture helpers to remove all generic graphics drivers before
loading imx-lcdif, as done for mxsfb.

Co-developed-by: Mufeed Ali <mufeeda@mechasystems.com>
Signed-off-by: Mufeed Ali <mufeeda@mechasystems.com>
Signed-off-by: Advait Dhamorikar <advaitd@mechasystems.com>
---
 drivers/gpu/drm/mxsfb/lcdif_drv.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/gpu/drm/mxsfb/lcdif_drv.c b/drivers/gpu/drm/mxsfb/lcdif_drv.c
index e2173c4d6fc2..c4215edd4663 100644
--- a/drivers/gpu/drm/mxsfb/lcdif_drv.c
+++ b/drivers/gpu/drm/mxsfb/lcdif_drv.c
@@ -5,6 +5,7 @@
  * This code is based on drivers/gpu/drm/mxsfb/mxsfb*
  */
 
+#include <linux/aperture.h>
 #include <linux/cleanup.h>
 #include <linux/clk.h>
 #include <linux/dma-mapping.h>
@@ -267,6 +268,13 @@ static int lcdif_probe(struct platform_device *pdev)
 	if (ret)
 		goto err_free;
 
+	ret = aperture_remove_all_conflicting_devices(lcdif_driver.name);
+	if (ret) {
+		dev_err_probe(&pdev->dev, ret,
+			      "can't kick out existing framebuffers\n");
+		goto err_unload;
+	}
+
 	ret = drm_dev_register(drm, 0);
 	if (ret)
 		goto err_unload;
-- 
2.56.1

