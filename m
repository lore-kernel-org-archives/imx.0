Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=161.97.139.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796065803;
	b=O7fH70yoJc8LBXdq9MAlggHbUqNQIgGJ1wkdxZ4Krx+A137muZOXmlkOpbl2vrAnms8a
	 hsuSI3Rm2ZU5x4zaHBV+Y/iD5M35yGfhYlHOikMMIBEI70TdF9EmQLO9KufmpjOSngE2t
	 fdBglttbrHncduFvZQFIIRUBIVF5XGmJ6s638RZa7MCA/PpLgVESuhxkHX7hXifVBD6qw
	 C2FRoHOTSj8lqP6Arkk7Redis6GiP9qACc+IEth7OVeJTzbuxHRZs6Sf1qds1E2XZ4yAO
	 Fi6kHrS9GeoW3TALtOuCBzAuKAi+tsoAyMIgVYmCGz0G77SG+GBgnI7beRKredqfaMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796065803;
	h=DMARC-Filter:Received:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=rEzu8oe67GDzeQshNnfKmVU++PKImndI65yqKH/Xs4g=;
	b=NnlWrn7Bj3vtt+BhKIA2vXx/r2BiDdVmy5QSiMMXQNA/HLj5tM6G1lB0hmTofo83yAP1
	 B+sa5zcnNIgLZQADvY7T7IT1ittqmdhu907APqR0WE4PYZ1hE/Wbs80InZvCksAR/EPLW
	 D3yJOJMRd//N77JTJSjM/9BkKUyy7smpuaFnzWILkgo9mJYafMszOGFmoTdaxTUJAtFkl
	 Rp4icEFTvJGNYPUwfldn7z7Vbuk5FiHgVrDPDjzvDc/hWOWd0J22xroPBmX9G0s4xkILV
	 wygfz7PIlbGfQIIzWjva34icQCZiaxCgujhM86DkQ1iZStpHxGKGebmwmmrLci2Sknw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=Y6RewTPu;
	arc=none smtp.remote-ip=161.97.139.27
Received: from mail2.andi.de1.cc (vmd64148.contaboserver.net [161.97.139.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDAED606A31C
	for <imx@lists.linux.dev>; Mon, 30 Nov 2026 19:10:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDAED606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=Y6RewTPu
Received: from mail.andi.de1.cc ([2a02:c205:3004:2154::1])
	by mail2.andi.de1.cc with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <andreas@kemnade.info>)
	id 1xY6l8-00000004403-2zQ8
	for imx@lists.linux.dev;
	Mon, 30 Nov 2026 20:09:54 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:Subject:From:Reply-To:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=rEzu8oe67GDzeQshNnfKmVU++PKImndI65yqKH/Xs4g=; t=1796065794; x=1797275394; 
	b=Y6RewTPuLQoJOFq9t5WUJsBAeh2sHWalNPIPFcTlimJVPmuIZVl4sHvZArZlSsFmj03mvKNVjrF
	eU4djK8k4WDHFj3e0dUQSeo585IsxPDjivl5M4oBjC4ZuJ9ypwX4Tuj7oOd9Db53o/SDrzvEFrISW
	r20XhIgnArYdNI+j4Xfxewt9jzX9xtr1z8kDHYARJw9hgNFdHm0WqH5PwyPd3mtWOtP1XV7XsdZNe
	USfBH2dcMfjoNE96KvuSTcyktZ58Jb5l2OUYyAc6ivtNWCphry26SOQj6T2KEdbs9nJK0nMac0xbS
	ZPvEB34Y4alv3pxlzCbweu79dhNkDB2V0gWA==;
From: Andreas Kemnade <andreas@kemnade.info>
Subject: [PATCH 0/4] video: backlight: Backlight for Kobo Clara 2e
Date: Mon, 30 Nov 2026 20:08:06 +0100
Message-Id: <20261130-bl-aw99703-upstr-v1-0-986a15505ad7@kemnade.info>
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
X-B4-Tracking: v=1; b=H4sIAJrJDWsC/yXMTQqDMBBA4avIrB1IDFjiVYqLZBzbKcVKxj8Q7
 260y2/x3g7KSVihKXZIvIjKb8iwZQH0DsOLUbpsqExVW+sMxi+G1fuHcTiPOiW0taM+UIieIuR
 sTNzLdi+f7d86xw/TdH3gOE41dpkzdAAAAA==
X-Change-ID: 20261130-bl-aw99703-upstr-163cfacab9cb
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1412; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=5TTf4njByvKyNJJvquka86HfmdDV2ANWKtJQwzBgEGE=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrDcmnf5B05DiBjwbUXAK1P5B8NOXqLenVFudcE
 B8YpNJ6gKeJAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCaw3JpwAKCRCEYUX6QCjc
 8TriD/9d5ydfRMPlqHtc+1utpZGMpkBmtlPVPbT+KI7PEDFtZrRbKGZpAzvVcw+hZQsBjEYAQ+A
 NUg3+jP1RKmsyc0FELgY+OuKWnXOFpHVkINI78Nln3kKQDuJ8p+NEJ8LQC+gLQYcq6u0DtWNZOm
 a58kxQ4uv1BttAtiDIIQdYv57NHt/4t9uXRG25eS3PI2/n04bLnFBvEQXkdn3G2GmeVuwNGMoa6
 nvsni261kL3XbEiRXu1wnH4vDri6qb4hwqUqv3iSDPbZ18l4FnoXWaa4OUEwA2g4AlkHC2gMXjW
 va+ns884kCqPQNK1zdViFXWkQwjigeUyS6z30DDkfTQxPDRIJ76pMbuTbouvVz2V8WIJWARFx9n
 D1mT4dq1GYRkvmaL5unFa72wP8K8cmRjSTm7HkiK1uf1EYugQWuOrXagfBvko5rjgEdURHyJcHK
 ah8xOEXJl3VdE81/rdlynr7qL/0lKBy98nLGvHE8CKG3/TP0AX6jY8I0MY/dCw8TtTWPGsZ8FNZ
 KeNWbN0D5tatPRt6U1vh8vXZb9gmchyCLtuk+NCL4uPgFO3W7bPNezHQhwWtUNAI1WVo2EuhXcy
 84W/WqRKVb9XEgipgN/Z470ewfQUteycREheIjulzDOzOgOOChzhj0GWW0Cv4J05iDFlSkpAtyc
 rfkFa+xOJnFJNtw==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324

Add Backlight for Kobo Clara 2e. It has two backlights with deferent
color temperature. Label them to give userspace a hint what it is and
avoid referencing it by magic numbers. It requires shared
gpio support to be enabled for both backlights to show up,
so if these patches are independently merged, there will be
commits with only one backlight, but I do not consider that as
a regression harming bisecting.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
Andreas Kemnade (4):
      dt-bindings: leds: backlight: Add Awinic AW99703 backlight
      video: backlight: Add Awinic AW99703
      ARM: dts: imx: Add backlight for Kobo Clara 2e
      arm: mach-imx: enable shared gpios

 .../bindings/leds/backlight/awinic,aw99703.yaml    |  96 +++++
 .../dts/nxp/imx/imx6sll-kobo-clara2e-common.dtsi   |  34 +-
 arch/arm/mach-imx/Kconfig                          |   1 +
 drivers/video/backlight/Kconfig                    |  10 +
 drivers/video/backlight/Makefile                   |   1 +
 drivers/video/backlight/aw99703.c                  | 471 +++++++++++++++++++++
 6 files changed, 611 insertions(+), 2 deletions(-)
---
base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
change-id: 20261130-bl-aw99703-upstr-163cfacab9cb

Best regards,
--  
Andreas Kemnade <andreas@kemnade.info>

