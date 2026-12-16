Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429134;
	b=1kejUlS4RdvM9w+7pu5pRICyQkw62eReEzWK+Pkwu4F6nIHgB7TMEu01pb/7TFWGTF5S
	 P6FKkEpt4E/Enw+WuwRgkNiu1JN+ua7bK90tXf4LywZgluEh0kU10gqlUlgOiYOGwtl1V
	 q9sv33b3JBZtlfjP4aHZpNa3aJabngKsBHbOzQ9GN0oubCM9me/783yL1voIz9V1qAIpi
	 6eFgyqiKvXDT0L8IK6jUqkBa3KUnCcx6yVZjFRT//8lj0DabLdaX6PXtSwMvvi6kKkZpE
	 34aL/MlqlBYdAvHC3wQjKZfLgYpi046Rh+Fqxt4t+CGos9nv/MvC0LqZ4VMyxhtVQTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429134;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7miNUv1SjkdgwyWHjvccs0MhsiktyU3T1oLyYzCqeVo=;
	b=h9hg7RAqlt6xrNmPO9bcNt1hoCRoo00AZm7dTJaWKVQ/55gySV2nG4pNb+4vM3/cAeVD
	 kSPL9BZH0bzTbxTvvnXk1ZDW6tV7LJyqOMPNwjDuSdv7i0HPqwm98q6lnlfNsQyi+G/At
	 8Qm+a7tx82zxdpaN7I1Orq+p0yg8+0zoghwIoiBcBv3+E9OijEdZDPH23WLdpfJn1Bugi
	 YV9qbhYCMDc5P0gd1TYI6hJZxM7vMISMMUlbI9jUkkalVc3QnJgOEgmcCNpRifXXlXYnp
	 HW1vTUqKo0ZZcgp5xvU74wCJjUtv9vTnBf1MCSbAHLpLDTV60VfepYpu2RBV3FGiwMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Qqf4TbwJ;
	arc=none smtp.remote-ip=79.135.106.102
Received: from mail-106102.protonmail.ch (mail-106102.protonmail.ch [79.135.106.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0D0B606A32C
	for <imx@lists.linux.dev>; Wed, 16 Dec 2026 13:52:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0D0B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Qqf4TbwJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797429125; x=1797688325;
	bh=7miNUv1SjkdgwyWHjvccs0MhsiktyU3T1oLyYzCqeVo=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=Qqf4TbwJAmPsK6E4vq/V4AHkLEzhEZJVuhjg1bWOJ9iCwzYYxjKcs7AGj/pPmn0RB
	 7NgeKRlVtlNYcAZ5hUDalROe3tmcCP/xYfvhQPlDpxOGwpooV8nG66oFW9eo0jgE33
	 +rWtVzg1y6AMmZ1/26Gcvv7ZEcTkPDiBWhAa5P95AwLg8SaRk1UPiEn7UH9i2+uqKV
	 ffN83WF6pJOV2i5Eb5w4fu5RDzU6kdnfpbnKp7uEnxRieRWQAYLFBlGfrZG2lm5Xjk
	 weJyRA5e7XZ0HyqqnLgamJkgb0ho9+kSHuqKtN505sp4vL/Rcwb0rMOiFTFQVUiuFN
	 MqvpZ0DFp4/AQ==
Date: Wed, 16 Dec 2026 13:51:58 +0000
To: =?utf-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
From: Minwoo Choi <binast.c@proton.me>
Cc: Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, Fabio Estevam <festevam@gmail.com>, "linux-pwm@vger.kernel.org" <linux-pwm@vger.kernel.org>, "imx@lists.linux.dev" <imx@lists.linux.dev>, "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>, Thierry Reding <thierry.reding@gmail.com>
Subject: [PATCH] pwm: imx27: Disable clocks if PWM registration fails
Message-ID: <N7vSC00efTO42cuCOxhJ8Org8kP55zLJW0d3uupwBeBp_mVIJ5Ag_geHxvUwcqnfEcyah_35h0j4REwR_0JbN_3bkAdInKmNwVN5g2zY98k=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: 05e3843191f663515845bb65585c4b9354308ea7
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

When firmware left a PWM running, pwm_imx27_probe() keeps its clocks
prepared and enabled. If devm_pwmchip_add() then fails, the probe
returns without balancing those clock references. For a disabled PWM,
the clocks were already released before registration.

Disable and unprepare the clocks on registration failure only when the
PWM enable bit caused the probe to keep them on.

An x86_64 QEMU KUnit test forced registration failure with the enable
bit set. The test clock prepare count remained one before this change
and returned to zero after it.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Fixes: 2cb5cd90f4cd ("pwm: imx27: Ensure clocks being on iff the PWM is on"=
)

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 drivers/pwm/pwm-imx27.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/pwm/pwm-imx27.c b/drivers/pwm/pwm-imx27.c
index 7c1ad15008d283d1e7c6d8d58489910833603301..9364f03188ee4f9d5221a3f516f=
7b01f819b1f36 100644
--- a/drivers/pwm/pwm-imx27.c
+++ b/drivers/pwm/pwm-imx27.c
@@ -421,7 +421,11 @@ static int pwm_imx27_probe(struct platform_device *pde=
v)
 =09if (!(pwmcr & MX3_PWMCR_EN))
 =09=09clk_bulk_disable_unprepare(imx->clks_cnt, imx->clks);
=20
-=09return devm_pwmchip_add(&pdev->dev, chip);
+=09ret =3D devm_pwmchip_add(&pdev->dev, chip);
+=09if (ret && (pwmcr & MX3_PWMCR_EN))
+=09=09clk_bulk_disable_unprepare(imx->clks_cnt, imx->clks);
+
+=09return ret;
 }
=20
 static struct platform_driver imx_pwm_driver =3D {

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
--=20
2.54.0 (Apple Git-157)


