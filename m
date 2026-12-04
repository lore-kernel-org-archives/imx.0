Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=161.97.139.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420858;
	b=gSBpUqF/hRlQxh4pqXcK/0Sgwji0ufbBiLZ0Ipe2adetUP6Og0mKfZ3UQWZVZsAvMnrG
	 3xZ+t4FLF5i6ibIfwerdZ1ntBvL+PGwV4gtd0VrKu1X3ibgTquaSfh9Lp/adXmtQrmbgU
	 Yx/Nxifb2e2Dxa9dUyQYXbuoROPxTfwhVakeYv68araFjsMWQ31vyb7VcbGQaH48BhMdZ
	 /W+0oJ2IzFdenUPtCLnHDIO8DP1GrNZwPVpWY6ZDRZO2WvWec3I8OytRpz2G+Zd6do/lB
	 zuUqXpb1zZPWG7sxcmNv4lsTeQl+W1LDDMK1Wbz0fJjuzH8tLQvb/Imueezs7rmE6qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420858;
	h=DMARC-Filter:Received:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=0HEqtl890LJ1M9KgnU+pyaKiLyUnAJQMwOUk14rU9Z4=;
	b=c4jTtPuzQBHr285YfTSp+C5GRyUAdSmjMzPOrW3xNtV8WlqeNEzqKi7JenE8Dwxaj3to
	 WLeYj22BijNfEULgt05ya69WFPenPpDVOV9B+ZquOr5EJPVIm3BHcwuQHBKLuP09WuEtK
	 dAv9lRfEPi7ZqZAFamiYSXjaEy5OcnN3cUa/CjujhcHu4h/JgntSf58h4J7VVSO9hW9HO
	 xpCY36a+J/52bpNDzuNjGL7cnlYevDuOZF/D4Uc1be6VRpogJ+cYcQ8wrwRd7x7wgTf3J
	 7GRQgthY36FCHPQKdzz1QvSjXGPS+gTgEYfpqwqoTzr3iDqEv6Fh1HKyHDD16jv22ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=6J5eufPx;
	arc=none smtp.remote-ip=161.97.139.27
Received: from mail2.andi.de1.cc (vmd64148.contaboserver.net [161.97.139.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66DE1606A32C
	for <imx@lists.linux.dev>; Fri,  4 Dec 2026 21:47:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66DE1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=6J5eufPx
Received: from mail.andi.de1.cc ([2a02:c205:3004:2154::1])
	by mail2.andi.de1.cc with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <andreas@kemnade.info>)
	id 1xZb7o-00000004Dk0-1zIB
	for imx@lists.linux.dev;
	Fri, 04 Dec 2026 22:47:28 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:Subject:From:Reply-To:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=0HEqtl890LJ1M9KgnU+pyaKiLyUnAJQMwOUk14rU9Z4=; t=1796420848; x=1797630448; 
	b=6J5eufPxdPofdrO1CwS7jm6EbQ3hQnkA85yVhG8XdhgSbdDgqnKA0lEG/D96lQw4dOtY/8il1mw
	EB3uXhhYE3wlGBR2i3rYrDJlFYWPGlgPbjQRgeoDww9boT9tU4rVExFnlNJFXzxoOnMcm/oru2FWJ
	caYXjRKHZAt7OwzRmx2cbXLqFprJ/TnIdkkSLWjSuj7MgHe2DiIGizDCHPIBSt1uWElxHFCUHDvMN
	+inaFGMAAfQ7Rt6Vnh1+Oo9Oxaf2gO9lzZ9E8FR4di+1OTg9nYCmoDcJ7abziHzUNLKMkieH0duPk
	CwZ2f40KXrIIl0q0pYWZtCMnUfVaogwmDdmQ==;
From: Andreas Kemnade <andreas@kemnade.info>
Subject: [PATCH v3 0/4] video: backlight: Backlight for Kobo Clara 2e
Date: Fri, 04 Dec 2026 22:44:05 +0100
Message-Id: <20261204-bl-aw99703-upstr-v3-0-b98b78720ac2@kemnade.info>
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
X-B4-Tracking: v=1; b=H4sIACk0E2sC/33NTQ7CIBAF4KsY1mIGKK248h7GBVBq8Yc20KKm6
 d2FujAxxs0kL3nzvQkF460JaLeakDfRBtu5FNh6hXQr3clgW6eMKNCSEAZYXbG8C1EBw2MfBo9
 JyXQjtVRCK5Teem8a+1jIw/Gdw6jORg/ZyY3WhqHzz2Uzktz7w0eCAYttKQnnwGVd7S/m5mRtN
 tY1HcoLkX6MdH4YNBlaF4RXoKGA4suY5/kFXh1KPwkBAAA=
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2269; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=2rHRQgMTTXDerKw1cpGRgB3H751UuIpC5iBF/KVR9nI=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrEzQ5eZnV12aB3XaaB+OZfumor2yyejPvq2EoT
 e/60+m6kSSJAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCaxM0OQAKCRCEYUX6QCjc
 8ZR/D/94lxRdGooBDZKQYWErBEO2iWLb6jRUcCiH3E/lOmHDtC8IWsyKOPagnUtzaW38PqZ9Y+F
 wGrBsUM70WOho/w1sjjYqrCFxSM9bSmLhv/FRvnF46Hye+CRVmQ9mrq98vIOD9p4bu11oqvuQ6N
 x1wGTbM3irdvE2aRCfvaiq+yiifrRBZLp5VkutWTlWNc2KKAkfunzB2jMoi7A+ez4sS3nNoDGOW
 IMGPOGU6jyG44LHqtn5uSwyv5BLCS0RJ6uf2oQpcAzQWHj1uTdPv/H+cqyoEZ9kFnnguzo9WPZu
 2f7CDFhZsGxCkbHwxtJRuVIKci+GkvHsxdE34EiLgNnDjh+UyQFSqrWzIL/2qZC6taEGXk0X0Zn
 EzCBzD8e/aPK9sw9FdJmE0oRyUAfVbHm3id2XJskTpJ1uAR9Dy5iOP6lM5qmeD1ycGV8LGV+8wl
 3pxkF0BnpLny9QD1IazN9Fr/jZSOu0lQWp1SSgF8K1966jlJGcufp3MtYq3gtyd5CiyNYTaeKRK
 yxATVuB5pHWKDDPJE+TGt48GZgy5h5s/7IkHZBppJSQYPlHSir1IRYv7GNzoa6ZnZO1DZMM1Oxx
 ieOD+n9m1S8PoGBNttdJ6HBXqWweRMOr8SulUuWOwQ4jkEs2SYYpiNTgkaR+iEyLUz8r8j/sD0u
 rUnSce/hlX8DV9g==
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
Changes in v3:
- remove common.yaml due to not implemented properties
- remove unused struct members
- keep enable in sync gpio/regulator state
- ensure regulator gets disabled on remove
- track register initialisation state to ensure
  backlight is only turned on after being properly initialized
- Link to v2: https://patch.msgid.link/20261202-bl-aw99703-upstr-v2-0-cc41570c0404@kemnade.info

Changes in v2:
- fix number of zeros in binding and code
- remove fading setting (maybe add bit later with a proper sysfs control)
- remove runtime pm and set regulator/pin directly
- use generic suspend from backlight class
- add some more error checking
- fix gpio error handling in probe
- use named intializers
- remove unused includes
- Link to v1: https://patch.msgid.link/20261130-bl-aw99703-upstr-v1-0-986a15505ad7@kemnade.info

---
Andreas Kemnade (4):
      dt-bindings: leds: backlight: Add Awinic AW99703 backlight
      video: backlight: Add Awinic AW99703
      ARM: dts: imx: Add backlight for Kobo Clara 2e
      arm: mach-imx: enable shared gpios

 .../bindings/leds/backlight/awinic,aw99703.yaml    |  94 +++++
 .../dts/nxp/imx/imx6sll-kobo-clara2e-common.dtsi   |  34 +-
 arch/arm/mach-imx/Kconfig                          |   1 +
 drivers/video/backlight/Kconfig                    |  10 +
 drivers/video/backlight/Makefile                   |   1 +
 drivers/video/backlight/aw99703.c                  | 467 +++++++++++++++++++++
 6 files changed, 605 insertions(+), 2 deletions(-)
---
base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
change-id: 20261130-bl-aw99703-upstr-163cfacab9cb

Best regards,
--  
Andreas Kemnade <andreas@kemnade.info>

