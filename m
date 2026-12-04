Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=161.97.139.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420858;
	b=kbn1y9cIWMWjaG2ckmzuoafnowDDbCdyjn/JKmnYOGjPrND8PGJoijISGRYp1sKdzJVU
	 VrVOgE44dEPZm8oPNfxYIs5Zzv2oBP+GdWsbLRvdevt1iGgWDCrGjZhw+4Jf2m/UyHRJX
	 r4A3lzOobcDEOqBx5Y8nj7aSZNCYrX8PTomW1x974vHQT25fql/k49O4t7T0FE1slvYda
	 AL+AVbRVvBF9Rj7cja/76PqQ/kb9nG0sM/Dhf4A3l4e0MjArltiUdsHk/Izwr+Y1kU0cO
	 2jmVfTVeg8Fn+IxRHJkcoO1jbFx5Vj4uqHHIp+BsO7lbHZtde89byHgLyka/x/RwiBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420858;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Fsud2Lfv9JtpSZrJB1riSCrWC0Z2cCSZyyj2BZeFMZ4=;
	b=0TjYw+vLJ81y2vrNpvpqmTGlXmcRz9dkbdEBzif3DJtXncDsRFqn9waEmvePWuzYnY9J
	 4lvwUFQ4ScVFF5l1Al7Ow/D6XHwMFdgc3OEjoSRuwIHA689KVGN3N4qZMXjTYMiE/gclx
	 L1QUaaM/eVPzSN8o5JAxAB5KPNnaVz4ZMuizHj+ruKGT7LcBWS0RR/U1xufD2yVm/pJpi
	 +oqux/MJFyXUNFBxBTX+0anNXUzytlbA5dFcTRuLxwHXus+uRP2B2f386IUF5s1do1C/u
	 4snYdFeVfqF2QH+OEIXzm4In9s1ktfhGowqBTNNgqyw0EMMmQTTgyq5zuJb0QB4q87A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=rm68Sm25;
	arc=none smtp.remote-ip=161.97.139.27
Received: from mail2.andi.de1.cc (vmd64148.contaboserver.net [161.97.139.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6079606A332
	for <imx@lists.linux.dev>; Fri,  4 Dec 2026 21:47:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6079606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=rm68Sm25
Received: from mail.andi.de1.cc ([2a02:c205:3004:2154::1])
	by mail2.andi.de1.cc with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <andreas@kemnade.info>)
	id 1xZb7q-00000004Dk9-0WGn
	for imx@lists.linux.dev;
	Fri, 04 Dec 2026 22:47:30 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
	Reply-To:Content-ID:Content-Description;
	bh=Fsud2Lfv9JtpSZrJB1riSCrWC0Z2cCSZyyj2BZeFMZ4=; t=1796420850; x=1797630450; 
	b=rm68Sm25VP1QqbJRj5tE4nY0ZX6AaeWwOrfXjw1abA4/Sze8RrOvMVDqYbG89MyUY7pZ6fIxdCR
	Ov4XD36ZEMFIFPENPvWzTboR6ZSG10+IBXTxz3WTa/m2ubcc9kYOUsFWiqk5lCjOIC5t45UXG4GGH
	aUgtPXgEHWBRHEUjy20AUsOP657CBvlatFRU/IIC2uCefDb8cZHNQRM7etjlksW09iaKGvuH5HDtT
	VQIE7t3yQE2q2Colld95Gt7eWhAP/vyGTwTx6tyAYyqQOv1DhDT/Qm64bL/tstMluhnPeuCxCv0Bb
	ZUCygJKsb/DrD75t3hhb/olH6zAcpkBodA4A==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Fri, 04 Dec 2026 22:44:09 +0100
Subject: [PATCH v3 4/4] arm: mach-imx: enable shared gpios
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
Message-Id: <20261204-bl-aw99703-upstr-v3-4-b98b78720ac2@kemnade.info>
References: <20261204-bl-aw99703-upstr-v3-0-b98b78720ac2@kemnade.info>
In-Reply-To: <20261204-bl-aw99703-upstr-v3-0-b98b78720ac2@kemnade.info>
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
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrEzSXViKLV//l9aJOUltJrutALmr43dO6St1ei
 yKPEsj2WKiJAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCaxM0lwAKCRCEYUX6QCjc
 8UxmD/9SAglAOD793kHp4h6ryWLHPOq5DYEbCt1hqMn6Ut4KjY7Kijxbh2I7OJbKvwtHet4vLuu
 GW5v/pZhTcDPTzgB03+m03O9dpYQRaiRyHnzeBtatyd1VtXDsyiI7cGl7gkR4KcYuBjWTVmX4Xw
 aU+n7xye9O0FYnDeIp6tVlvZAKb4EDQ90AgwId/j5dwxh3YXH5LKLeZxQqECsaEiVx1QtWX2Xnp
 pN0+J4dbg2YyehyBZ5Nspevs+OpAcXDHLDm3WmopFQNEbbf5IVq6S3AdhHJFn71xNYogygLgSbA
 lzElTS4kRHZCStHudMSH2ohnjvey7zQDp4gvaPlpuVahGg6PlWH07Q3jdEAKnP7eHviwKWUpTFv
 ziCnYrrppM4vKVXvy8kzMNlSOiea7Iy9jaNFIfvadSZyHSM39L8NlUERz+ZOdXvXK8KytAM1P0c
 A4JINY1gziZRqdVHjuBXv0G/B3PY70ktxo3M0GZEpvkQZp8JhIR7viQ3L15tghDsXMtzUwVpnkG
 mXIV9/nz5YJ+x2j+54W6raB9epNkjC34NWQXy7bQi7LImcdig1udf9OOyu+OJHbNH1R3TB5CdBo
 t5eNK/41kLmCeLEAnLsQWK9J50VDjJ8PeRRhjQzAz+oHNkNIgZNfNu1u+8xPldnODBbFOTT8Zbi
 6Za2buDnJmgwR7A==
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

