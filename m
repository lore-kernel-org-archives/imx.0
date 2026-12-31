Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798749022;
	b=HFL+6XG6oxciEZCLL9oK6cZb5EvX4J8nApdTNnQE8LaQp2sLxqQdStkm/KmWogmCMn7i
	 KYBM0XbiTQJ2HER0vfnhcrcX0EK2mQFhbURqabLDOmvfSb2Dq2J0zTtdI54LvT0le81Nn
	 8sGBcCsmvw2Q36gACguWCE5fgBEk+3+qCovjTN3rnbfEWOKTlKWQMzBMsdCn/61SYJnDi
	 +yNSFRaEvuBb/7V8wkt5uNm3Q4C4YnzEtx32NuMz8P6VwGBMkqMiVqj7tgH96m3q7/w0F
	 HVLO8/DUFgB8HLbT7UCeaQIBSfli44ItASPzJWBB15qhUsgay135OmhIExkhQEU76/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798749022;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bTulQGjbd+77HTUYxf2z6cLA7LLj3jv743KyZ74H8VA=;
	b=RX5u8IQEB00dFpjVS9Fz19ARjrvXgENGWnJwvHjsI/959Y1CRvLSb/dTnOT/c2VSz13O
	 Aj8xVPeefEyhzo92fAk7jKjd7qv4yhvVIdTEKfB5rvH7tIQslPHE2h69XQe+lArKyW0S8
	 a8NV1IUzxsQ0FO5jNgf3ksa3vUkkh8Fvf3KI0u07AK2ECAjiX5QAuye7mo1+QqVm9ZtIK
	 JWctmv8Xpaak/AV2ptnVx7laZt1h1FCjexWwl+AXEs5DLM0wp1wFYjO9DjCz2eE4Z46QX
	 kMWLjhnH0O6r2jQhFCmHBQ0x512A/cfzrg8Q5lrRJRVJXd5KQvw9HvGqpMShguJBpaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KjpH6EnF;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC30D606A683
	for <imx@lists.linux.dev>; Thu, 31 Dec 2026 20:30:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC30D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KjpH6EnF
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso15354097eec.0
        for <imx@lists.linux.dev>; Thu, 31 Dec 2026 12:30:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798749021; x=1799353821; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bTulQGjbd+77HTUYxf2z6cLA7LLj3jv743KyZ74H8VA=;
        b=KjpH6EnFBff+uSjBkCppwxKl/fsJGm4syaYuVta344yMG/Iw2X0QNcKYhAuhVWNU26
         QGl9h+/0vKQF5JuJoHFgFlUDLVqEOpSC5fLjaHEFkDHCdDD1txwEW4Gvkhi6pEgI7ClF
         BQoonoYCenqm23m3EHS9qhDb/s663Parlzjclbp2Ae7pkXQIi4KFoibCha/Wk1XWszVJ
         S8phl2EE6imgycHxshRXoGF9kAMxh/+TcHOidxbLXowOWKZjmcqL9FuBhcDJH23+72Ci
         5ZOJZE7Djdx1e/QEmoTnWg078RxMSAV/fYxx4mgMYtHdR0NaDjwkNYs/bmBLu0c21XdS
         3AUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798749021; x=1799353821;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bTulQGjbd+77HTUYxf2z6cLA7LLj3jv743KyZ74H8VA=;
        b=q1AwI88ZGdiefmKkvWZTYUTjMgenFC/s0flUE1qv1RIV5JYz2vuKWFInao6pU0ahUQ
         eeItgGKl+xwTFHni115fZJpWBl2vd5bmU4q1pOGGGNgPdAubWfXJwsCz/7RVOQcaBUDz
         NSkgZYW9ny43XtLAJOaiy8vevhQUmaLrymKSh0D4gWRIitoHK8EHj60owyroOZ1JRSwj
         WyI/1yowC9/bYTTphDniBr7E/PuW5NgYDDGipr0AVhdbaKiwy7CXQqs1m2gTmo9H6Eu9
         tb8+IylTQFuQc4RN0sG/WNn+blsteKcwSwTJj7TDSwiVjfsCXXjGDbpNt4C0Er81gQY8
         Eojg==
X-Forwarded-Encrypted: i=1; AL+hErFo2uwT1N8hESKB3EEZajS08qyG5KRB0S1El4lUVVbFDvGsqZsBp+/tR+xRrtROUCZsK24=@lists.linux.dev
X-Gm-Message-State: AB4q+uHb2hfSsw6NJbVfzRi3faF2QH+3400vB/twVRLOJR+IiS0RGVtV
	YNnPnrYcrN/XK5RA/y9++ueO/Q0UhaYv59PVp9M0yfiMDewwfdaN3XoB
X-Gm-Gg: AZFdTZfMDwG3OjjOn5fFzaUAYvu2SQ1NDSoxXOMlN+1ZyxIxxYmAyRWFKN0ayaijiVm
	cbFB1ybHNST8vjdwASkfafH9pbEISxjztwRH25ORNLXO3PAqAKn22uni57n6o4dOgGFWRyNtBbv
	veX34S2kJxlWGZbF7hv/qkjrUwxtJNpk34PIoJ15dUB19g0RrDJa5h1yPhO6WiVkrtIwuwE2KC9
	5Z45XPvH53iaeq1TKK3FJ9QbR6/yRaxg1AXyMgbi8MfBFPfkPIinKpMGLhyS0KO+RTEwZuFP201
	mP9uyTFfvfKiUOtJF14QvmxgSA4x/53XYquX29+T1dUpC7Z5ET0ir4eHwREemmGYiORpL5aiZS6
	Oeqs91gXCRnEPyYs6Jue31yuxsgnS1wyz1hNK311QrCo6S2jbkp4udonU3PLNgyuIBHkFderH3o
	WLao9zPMQhP8F9hZrNIAtWBbTCgfyI+NE2hhS6miZv8AQ3DQBKDIMex9xWP2zxWG7wJEHSvCSRZ
	Vv8CO7lhy+S9ZWwpFojDOojnsPwdCV5Ki2tC4uxXjrfxhnv6crv3449yu2CnBcZC0ZSBiPAKuum
	zuEjODmt+aSYxjupeiT576nCsXTK0YjpR2Q=
X-Received: by 2002:a05:7300:3084:b0:386:b3e6:e741 with SMTP id 5a478bee46e88-38b27906c26mr45630242eec.26.1798749020792;
        Thu, 31 Dec 2026 12:30:20 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm95710841eec.0.2026.12.31.12.30.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:30:20 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Marek Vasut <marex@denx.de>,
	Stefan Agner <stefan@agner.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	dri-devel@lists.freedesktop.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH] drm/lcdif: free the IRQ before dropping the DRM device
Date: Fri,  1 Jan 2027 04:30:13 +0800
Message-ID: <20261231203013.3227143-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

lcdif_load() registers its interrupt with devm_request_irq() on the DRM
device, but lcdif_unload() only clears drm->dev_private and lcdif_remove()
drops the last DRM device reference with drm_dev_put().  The IRQ handler
therefore remains registered until devres teardown and can run with a
freed drm_device after remove returns.

Release the IRQ explicitly in lcdif_unload() before clearing dev_private.

Fixes: 9db35bb349a0 ("drm: lcdif: Add support for i.MX8MP LCDIF variant")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/gpu/drm/mxsfb/lcdif_drv.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/mxsfb/lcdif_drv.c b/drivers/gpu/drm/mxsfb/lcdif_drv.c
index 2be5a76..4457dbc 100644
--- a/drivers/gpu/drm/mxsfb/lcdif_drv.c
+++ b/drivers/gpu/drm/mxsfb/lcdif_drv.c
@@ -222,6 +222,8 @@ static void lcdif_unload(struct drm_device *drm)
 
 	drm_kms_helper_poll_fini(drm);
 
+	devm_free_irq(drm->dev, lcdif->irq, drm);
+
 	pm_runtime_put_sync(drm->dev);
 	pm_runtime_disable(drm->dev);
 
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

