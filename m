Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796391095;
	b=ASq+h+PaVY+uS58+KhoTsJomquh1MYAzKLlHMrb4Anz3IGwnKT8Zaspn/io1fjyYMPZm
	 T0kCmHA6uAqsi0Bn+zqRih5yWlrHmcQuRX0eiUpXw21q/0u3GMKgEa7gfepWmC7qw52vD
	 2N3giqo0yhcjwImWg0cqAPwrqbQGmB2TSca19gYttEp+p4YnULAySjgo1zmEwNYO0CyyK
	 9fdNLYRb6GXu3uAV5BdQFMi5yOKJ3vPjSbtgaDKkpbbBn+xg8jqO8/d7uufQHqq9fDdm4
	 q7dLfBLWeiQXcU68URiejEJU/8TW57wKz/QoRoaMIykmVxAS2u7tHI+zBaV5cCv8K1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2DewvG7Fm2AaW4OaZIZ68qPfV19Kt+yBqIHtUXplDek=;
	b=lA96e1yBbc7e2nj5wWnX6ILSc9h2idyTJLUvF22+h2pih34/1USyrgo5cbThft2goLns
	 pVAoC4JtJLnqxSW5ubN8JX5p4C2+nMI/4a9xQP6f6bhIp436qAP8htCg4uxu6v8NfqgHW
	 75Z92feWh3oZM/7+ucxgRjXy13+aNOX+TwDSk2Kgp2hza/knVguu9EHPF0uylMqzJlnav
	 THMuuKY00u9cFg1MD3lTmFrx3mfWnb5dxhjJtF0bJTIzD02xzb5RhQhr/DsXUzkw2OMeh
	 vXd3MANK5uBeALC+ZD4XR1tmgyRbTkgYLsL6KbtxY8NVlUm0qX8NjT3SgDgW83fSyZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f2CXVXR9;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F693606A337
	for <imx@lists.linux.dev>; Fri,  4 Dec 2026 13:31:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F693606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f2CXVXR9
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so7721025e9.1
        for <imx@lists.linux.dev>; Fri, 04 Dec 2026 05:31:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796391094; x=1796995894; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2DewvG7Fm2AaW4OaZIZ68qPfV19Kt+yBqIHtUXplDek=;
        b=f2CXVXR94yqa5Cs6yXgBEHYgP4PueAnDH5VFGHp4GoD6TQ3AGdKK9jk/juy4FJbLzz
         MUkV0Rb00qcyg8xYbNnVDQvWBkAYgdo3DoDJ0EA47/1WXl330YE0zjDOqGj53aYKU8qL
         vjnCL1poXes5lQQYP2fjxUqj5XjmTdXoksKYdWTsSjQCO3uWJ2Kg1EPTAbOukp9Y/FrD
         UuvgBP23XX8ORz0Dc4TymHYJk/YPRYTbp/FuKdNrqrMbWR8KFZ+M11AjsfddLfFl14Tr
         6hyq69tJ2C9wWUEB/A7rQ2d1USEZsGkb9zMskInYJCHzI2Coyfip6Y4D6XdeBYae5dG1
         Ow0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796391094; x=1796995894;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2DewvG7Fm2AaW4OaZIZ68qPfV19Kt+yBqIHtUXplDek=;
        b=XEvZhuSF+z+q4A5BvMxUmtUeW2dFWV0sSYsmKpQ8yOikMACc8x0huwAUss8sQYrqqr
         WUQpHA9VKLglHUvbGIXrbAT6qTYFcv7o1GhKgvhTQFRg8xX1wbH+J2q7L7A+8lQ5sJHw
         w1GqTdG/9AGS4PPAC5QTYaLeGftxxsiwMf5Jy7rHZueTZ31UP5aTwROJ4PdtDouzz/qX
         8XWhZ6Y8ytqryXwrUDy3E9qlYKoL7sltpeFBVlNQbkPZgjnn2TwExriX5PebwDUIy0nA
         wr33VJA1KZn+0c0RkLqIrfF92Tn8w9+Hua2r2mlBrqMNKwHrcs8GwR1Pah2x1Y6YWQUq
         62gQ==
X-Forwarded-Encrypted: i=1; AL+hErFUHsmJPHlXtSAD1ITqWtlPtdQE4S3YDouf1TT1Y44eMkBZ7CAmhpDgeJFdYcrha7HzSO8=@lists.linux.dev
X-Gm-Message-State: APuU4Z+eG88vI/B38u6/18y7uxm4iGj8c+LYcR2MB9i152JqOiC3jmeV
	L/pjSKXDuyq2wUeqWll96XMgp285iK9bww2iaJ55KrqOPqYE/yfnwp5J
X-Gm-Gg: AZFdTZdT2vGQMP/YnIClHWwkdbZXYuyOA2X0WSf5k+DdAlzU4TX8zBenpwg5fjNRGFe
	F0CY9qg7G7dYQPNcZUE1MUQDwNSZ0UHuqOhJBSS0QRA4U/P0bzrRmk+Os/yNr2iVukoNVy1WRe8
	8xahp2TkW69hYZeLQrqKUTYk6ShQPmhrzEeZU7KEGg8t7vrMuq6IcrqfCrPQ3Do9EkNyDHMTHWr
	NJgcEeDJD2haOURY/cGm3VidHSsaqM2LaHMbFbPZLA0QtGqPMlZBvyD2MBimWKOOWd3zCXJZcHZ
	IYucGMPRA8QkS4im9oTQDJx3Jxq96Vqh2K8COuAAnPPzESj9EacHeXyFr+bhj5uvdleWW8zJqFw
	pZqwXtYqpvRMkY8WlLVRSQ/UurZywGuUIyizeRznIYEeWmE6QiVIUvv8cRDQGRGarsCwdF/RAJb
	7gtaeOGpajtSFGQd7PSOcyHVdU4rom2/R0yvTzJPiOFSXjLeEgmup6v+/0wi88bRfSyppGF111E
	6iCedWleFkuS79hJRo0oUMYtQxhhHbMel5vICeXr+/Z7S8BK+04EgGdz8ODEGI514GkIPo3l/kT
	n1mnGSEJPe2YPgenQaeZd49CSoHfOx3tS9QQtMzjx/E/ItpB8gZ6lg==
X-Received: by 2002:a05:600c:628b:b0:4bb:81b2:c801 with SMTP id 5b1f17b1804b1-4bbeb8dc56amr36981665e9.20.1796391093741;
        Fri, 04 Dec 2026 05:31:33 -0800 (PST)
Received: from salem.tailf58dcc.ts.net ([2a02:2f0d:d408:6400:4cb:9010:ca11:1cc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea0b7f47sm37826635e9.0.2026.12.04.05.31.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:31:33 -0800 (PST)
From: Lorena Tanase <tanaselorena3@gmail.com>
To: bjorn.andersson@oss.qualcomm.com
Cc: dmitry.baryshkov@oss.qualcomm.com,
	konrad.dybcio@oss.qualcomm.com,
	linusw@kernel.org,
	arnd@arndb.de,
	luca.weiss@fairphone.com,
	ebiggers@kernel.org,
	michal.simek@amd.com,
	sven@kernel.org,
	linux-kernel@vger.kernel.org,
	imx@lists.linux.dev,
	tomeu@tomeuvizoso.net,
	frank.li@nxp.com,
	daniel.baluta@nxp.com,
	linux-arm-kernel@lists.infradead.org,
	Lorena Tanase <tanaselorena3@gmail.com>
Subject: [RFC PATCH] arm64: defconfig: Enable Arm Ethos-U NPU driver
Date: Fri,  4 Dec 2026 15:31:16 +0200
Message-ID: <20261204133116.22874-1-tanaselorena3@gmail.com>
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

Enable the DRM accel framework and the Arm Ethos-U65/U85 NPU driver
as a module, used on the NXP i.MX93 board.

Signed-off-by: Lorena Tanase <tanaselorena3@gmail.com>
---
 arch/arm64/configs/defconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 331ff5827dd6..0565af5624e4 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1089,6 +1089,8 @@ CONFIG_BACKLIGHT_GPIO=m
 CONFIG_LOGO=y
 # CONFIG_LOGO_LINUX_MONO is not set
 # CONFIG_LOGO_LINUX_VGA16 is not set
+CONFIG_DRM_ACCEL=y
+CONFIG_DRM_ACCEL_ARM_ETHOSU=m
 CONFIG_SOUND=m
 CONFIG_SND=m
 CONFIG_SND_ALOOP=m
-- 
2.43.0

