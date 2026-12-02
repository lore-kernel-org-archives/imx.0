Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=161.97.139.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796252367;
	b=L3aR+kajy9WgQK3R5nsLDF4sfaTgYC5vzg2FlDs2pTDu2pdyG+5DmHkKz5r22JZgRYTV
	 zF3w4Vhprb1Y6OXnkmaVaLvlXkuD8aKmTEEEkuVorAJWwPoYRcsZAtMRpGSmfJFnKFd7h
	 pijuxSA0xzc8anahrvaMTy2QmXaLqsQ+eZ6Akq7iyQicxO73g9dxABG7nxQB9w7k93apg
	 jVauaQ7b8Wma7aRaz55b3IdJQegq3iSfnJccU10Ll1etQxLy5GxOZBxcDK2e0Y4JjEGAW
	 Ld3kxLz43FW7CD9MbMSPCnBKlAr6nVOe+CTxzlJN3pOuifRvRJmplPhonK24JfMzOPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796252367;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Fsud2Lfv9JtpSZrJB1riSCrWC0Z2cCSZyyj2BZeFMZ4=;
	b=WoyJDMsf6QwGKnW5XLaQlf+7K/ajrSUGeP38Z6Zv5AivaZXJwfX63tnjdX4CYyzLaVSe
	 QsmeIPb5lpEEcVCI24qVFZ/uuckzYP2AxyXOycc9wAaIsV8F+HEQ4pCjWChPHGs3cQwC7
	 kwmzN2tr9I0869Sy4kNZhDRqXgHox91XlJT9SVmBZkxqGGqEQipFT/K+/BYTC/yhR2F1L
	 oZggIiHEEKJdD9GGBBzV1R0k9orTLf9vyu6w6OfnvSHyVD7MCbeRV+tGZ/p1eMaEhPEhO
	 EIybHCxNIDpjdoygd9XXqEvfVbg/OcA20vNuA2lne6cRp5fNd2wMZUETXerkpiXCCsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b="nTBNT/oV";
	arc=none smtp.remote-ip=161.97.139.27
Received: from mail2.andi.de1.cc (vmd64148.contaboserver.net [161.97.139.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45620606A69D
	for <imx@lists.linux.dev>; Wed,  2 Dec 2026 22:59:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45620606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=nTBNT/oV
Received: from mail.andi.de1.cc ([2a02:c205:3004:2154::1])
	by mail2.andi.de1.cc with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <andreas@kemnade.info>)
	id 1xYtIL-000000049In-2noF
	for imx@lists.linux.dev;
	Wed, 02 Dec 2026 23:59:25 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
	Reply-To:Content-ID:Content-Description;
	bh=Fsud2Lfv9JtpSZrJB1riSCrWC0Z2cCSZyyj2BZeFMZ4=; t=1796252365; x=1797461965; 
	b=nTBNT/oVxtI7crKQkdqLeCabW8yv96ytfuGwGlN0bRTpItrJaXDuI+maB3Ot4h8dm6z00Ph+SnH
	V4jEWsYR3c5UMv9Zkb5eF/581CUrU/v8spaREupEU6wDvgeU9XATmC1LtvdTBpN1ny0UbchLkeDWq
	186CFQdXGQYCoRtCu5xmgFTmGNkfOuTSSVJB3pZ6a21vFxXDsnFdJ33Dt4tnJcJPAAeHY9ExzW2ao
	6WySVopLQ0XUkUMim6LcgHX6olQk50ip8soQBiKDShjL9rJYpemyJAAphstlW1Zq/vKglgOz/3d0n
	ozPUZEtgd5irXlLpDTcJCg3m9xhy8aqz45Fw==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Wed, 02 Dec 2026 23:57:39 +0100
Subject: [PATCH v2 4/4] arm: mach-imx: enable shared gpios
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-bl-aw99703-upstr-v2-4-cc41570c0404@kemnade.info>
References: <20261202-bl-aw99703-upstr-v2-0-cc41570c0404@kemnade.info>
In-Reply-To: <20261202-bl-aw99703-upstr-v2-0-cc41570c0404@kemnade.info>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>, 
 Jingoo Han <jingoohan1@gmail.com>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Helge Deller <deller@gmx.de>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Russell King <linux@armlinux.org.uk>
Cc: dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-fbdev@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, 
 Andreas Kemnade <andreas@kemnade.info>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=576; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=SZDDq+kT9+NwzxJD5Yfr3A1GtjR6B3ouiNUf4z6+W1o=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrEKKJg4kkIWG+zD2OnDSDrZFUVOLnasdHaZxRU
 OOG+dOrudGJAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCaxCiiQAKCRCEYUX6QCjc
 8bKtD/4gDEuIuK4D9zldCzEJxtE/M4hFMPiLPAo80I5f4PVStycvHWx8xWY6mL6umTSkJ20IrH+
 mSkJENilHBu7hOwIh9LxL+ARBu8g85mfV3flz3dAs/eYXlazf869WVhIKBlqxmpc3xp6mdRgQlM
 QA8QNXic138DBFLxN23HZcHMqd+OAmRp9Zx+EAZevnwDxCon4aW7iqH0IKAhPEQCjqJkhczoLts
 aKrsCdq9BlbK0ZcAH5DSzAE3aK5gmKczCI3bU5N91K2TDmM7yvmYOYEfGvd2/QtScle+V8BI2If
 Nu4PRfYhhnNR6YeCFvrHHugE/n2wiHJBVQkNye493iEFxjkPI+9XTl4kFYLxvsWKrHQ38zkt+wt
 DsyXgf5CvmE7Of+Nj/5FsNMODpuQmXgTC6+6B59KGQ7XB+21VkanNl358lXGrHI71jzHol7Tq+9
 egXpmJzapEmk9VZKBbe+AW2/ONRMkNju9K5G0f6x1nYjIiNmo4KQaVaDnHsyO4/1xgGj2ZmrB7G
 /+BWeGWZmt8FFHiNxFtNsVk1KWFuUpj6yuiJ6EK07/lUEY0ZULjVScHiwtybnLHgtuwLctZSYCK
 IWfvsgidthVqXiOnDlfoBd5OBY/T/ZbK8xKFKivMSKGzMDe9TlUTYhYLNnqDE2nKxEApgAcLtSM
 xMS3GzRgpgJ4zcA==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324

Backlights of Kobo Clara 2e use a shared enable.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 arch/arm/mach-imx/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/mach-imx/Kconfig b/arch/arm/mach-imx/Kconfig
index 3f0521c652cb0..67b1e9e4dd743 100644
--- a/arch/arm/mach-imx/Kconfig
+++ b/arch/arm/mach-imx/Kconfig
@@ -10,6 +10,7 @@ menuconfig ARCH_MXC
 	select PM_OPP if PM
 	select SOC_BUS
 	select SRAM
+        select HAVE_SHARED_GPIOS
 	help
 	  Support for Freescale MXC/iMX-based family of processors
 

-- 
2.47.3

