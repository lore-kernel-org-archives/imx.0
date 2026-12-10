Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796903822;
	b=UGDFixbYpZf+S76m+SOjop01O7qAn+hN/XTduyN/DtmK29IoFBeGUnhoIi4upgELyHIu
	 zPGhz5Tpg4uYnqr5nzF7Jhw8uBxiRJG2b5DERMmabxRKFN+IzvBiJMXvJRrY66pCh4G3C
	 HVQDy6VXTYWSciaGv+wOdnF/MREiKwTIrGesNP3QoxA6DLoRX6lXZ8OdAFo377rjjPQHM
	 4CbZxqYReXFBvv09Kh2jQGjuSnzsYqa2YLarMW3cgmdV83ES+nmL2fZkAG4uaN5aZwwL2
	 hn5jbWFJ/2Ew7P0yl3Ksk4SDiShophC8S8Z37MDUrBAR9u0zgh2mLPPIoJ7QR5ji2iw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903822;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gMNDoZyMkJ3Xf9rHOjVdnd5AsQa5fCL66L8BlXu4h9E=;
	b=TQVOUd1HBd4Yr6SZIWqAgm7uv5boJXXtXit+DQH0sdEwaYTKj4TErve48hooLbSUHZd3
	 WuVi1Zm7ZOT6+/HMtZOXYE2YWwZWUUVCwq3aQ8VELsWDoaJ9RvIkI4z1WOldL0HlYZ2Ar
	 1y9tg4S8zWk8QL9FLoekiexdtrsuJrn4/zARIuIlQjpss7lrhZV4Uvo5e+7iYcInBFM3m
	 3AmoxiOK5lr6OVoE99AW9WP49qjxP8OnRXW9EC2LGlAwUQgsafw34w87m1lowjtumktkV
	 ka+zkJyhi6vRYOoSA/wNVUzYr2EE14kRgOixowu2KbTUaykMbQP+44E++aa5SG5Wvsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fbEtN6UF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 832B1606A68F;
	Thu, 10 Dec 2026 11:57:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fbEtN6UF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796903822;
	b=l7pQm+/iIIfBtbUwDf5GOjnqtwkK5fVVZxGifaKgRRFzjIFDpMtxP0Bjl+XhV6UsIjb/
	 FLHdg5s7JH2av5THXCHnnfYKoOcwYL5nveVlHkffxkwQqVkpJDn3HsTclQlzeCDapm4XU
	 bJHu4wo0nBAVA9Qkf8QFH9+y67mQAFKSl6ebwBQWXwAvXNtBYIo6zDfghhUBHU0Hl8hEG
	 H7FqO+MJ7HR8vk4lehi1YLuoSvHRMkTlWP+L4ATuQl38SRGzsXr/i8czFAmyydJTXRe8T
	 +6RzD6jh2eAxuJl5Ay6uZWWLCRDHvZvG+pMrGytBDal9dO/nVrkJ92KVILumhSYvTpQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796903822;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gMNDoZyMkJ3Xf9rHOjVdnd5AsQa5fCL66L8BlXu4h9E=;
	b=AkRCCURjnyL819rOybDvxmwD1fSMjIXK4sIYA59Ktr+HXqnwRBVw292w5QhzFnAoYu3i
	 zA2IbR44FKGIP4RR5JSHieuJEa0jlTdZR1pGMZb3Y310NRngmYcyolH9HwKtj/9FhzW7o
	 SzZCmXbZ4SDXpn6IOKW3A4ev3kOE2qOlunMshL4B1iHhRXn8TnYCKQTUNYlfhH44Hbmx3
	 uwjq97wQKqSdMADGde3s+IzUlgs5tdVq7Lvd+DPkLB3vhePExWS862tPGUel6v01TKThv
	 AKE9EV+rbbEA0ILcQd6ggPnGryi+77IktKF9s2sFzLEldVInrgEFsKKXCtetRVnnDlw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 826071F00A2C;
	Thu, 10 Dec 2026 11:57:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903822;
	bh=gMNDoZyMkJ3Xf9rHOjVdnd5AsQa5fCL66L8BlXu4h9E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fbEtN6UFYyhw5LPE+5cyChgeWM5SmppK3Xepxcg+WZ7pkdZWiMi7XN2fF0nkZE3SQ
	 fNYiJr4zgUHKyQibHh5NTTXKFP3jre0nIaQAvFjXw01yU9kO3RpKxC7DZ1gvZqpPpb
	 JtMnIjfv7xhNAtrrDL2ZPaOmSx8EIPyJhB+Stc+q9CzNlQVhaxoVFYMUgBOPRL7qNU
	 LVH0vDjK+K2raNqVDd0owTmqU6/JIb1NZmwRxS2n4Fi12RHyudujA3ZN/89d3las9L
	 WPxjWA1HnOEKL9sAyoRauLRN01sRiVAPFP/77oNhNw3nSxC2WII5FxjmjODQ7Jig2o
	 G6I/BrHEhEJ8Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0FAE151FDD;
	Thu, 10 Dec 2026 11:57:00 +0000 (UTC)
From: Ghennadi Procopciuc via B4 Relay <devnull+ghennadi.procopciuc.oss.nxp.com@kernel.org>
Date: Thu, 10 Dec 2026 13:56:48 +0200
Subject: [PATCH v2 4/7] MAINTAINERS: Add entry for NXP S32N79 MRU MSI
 controller driver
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
Message-Id: <20261210-b4-s32n79-mru-msi-v2-4-1a6a67d990c8@oss.nxp.com>
References: <20261210-b4-s32n79-mru-msi-v2-0-1a6a67d990c8@oss.nxp.com>
In-Reply-To: <20261210-b4-s32n79-mru-msi-v2-0-1a6a67d990c8@oss.nxp.com>
To: Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Jassi Brar <jassisinghbrar@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
 Rob Herring <robh@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: echanude@redhat.com, aruizrui@redhat.com, Radu Rendec <radu@rendec.net>, 
 ghennadi.procopciuc@oss.nxp.com, clizzi@redhat.com, 
 NXP S32 Linux Team <s32@nxp.com>, linux-kernel@vger.kernel.org, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, linux-arm-kernel@lists.infradead.org, 
 eballetb@redhat.com, devicetree@vger.kernel.org, imx@lists.linux.dev
X-Mailer: b4 0.15.1
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796903817; l=1137;
 i=ghennadi.procopciuc@oss.nxp.com; s=20261113; h=from:subject:message-id;
 bh=TGWSHsjcNvwvVF58e0FF3Sb/Hu0aQy6wZkw8vUJoYwI=;
 b=AcDTia+DWbApyxilEj61zRsPOt+mHjcScqIasAMilrspqmQ8frAP3MjYixkBrnmLdEV8grsW1
 VpLvYKorxJjBs1IsnBhLeBwAxosG5vTuUJQOiJDLHhL5LGHcmmgrRGi
X-Developer-Key: i=ghennadi.procopciuc@oss.nxp.com; a=ed25519;
 pk=hNLk4ZpONFOVJg3NdDWRU2LtaL+HBg4W2I1KU0+XBmo=
X-Endpoint-Received: by B4 Relay for
 ghennadi.procopciuc@oss.nxp.com/20261113 with auth_id=1509
X-Original-From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
Reply-To: ghennadi.procopciuc@oss.nxp.com
Content-Transfer-Encoding: 7bit

From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>

Add a MAINTAINERS entry for the NXP S32N79 MRU MSI controller driver and
its devicetree bindings, the MRU MSI controller binding and the MRU
binding that its child nodes use.

Signed-off-by: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
---
 MAINTAINERS | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 05b2d9e36b6d..5c7a6a0d9503 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -20397,6 +20397,16 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/extcon/extcon-ptn5150.yaml
 F:	drivers/extcon/extcon-ptn5150.c
 
+NXP S32N79 MRU MSI CONTROLLER DRIVER
+M:	Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
+R:	NXP S32 Linux Team <s32@nxp.com>
+L:	imx@lists.linux.dev
+L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
+S:	Maintained
+F:	Documentation/devicetree/bindings/interrupt-controller/nxp,s32n79-mru-msi.yaml
+F:	Documentation/devicetree/bindings/mailbox/nxp,s32n79-mru.yaml
+F:	drivers/irqchip/irq-mru-msi.c
+
 NXP SGTL5000 DRIVER
 M:	Fabio Estevam <festevam@gmail.com>
 L:	linux-sound@vger.kernel.org

-- 
2.43.0


