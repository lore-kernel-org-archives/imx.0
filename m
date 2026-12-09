Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=161.97.139.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849777;
	b=ZVwmqQBDG7a6LdM6MHT/6vOD8IKz6QMHbq86jLbrOrMJotwTgYg57nv4Bln2XrzwGtVB
	 Kl3fpZHDlrLsHQAHqKxHgEi7tNKQ+HohM4mp28fzu0D0mfF4wRBD53dQzXdD0/sV4gGS0
	 oUsoOEMQ+hRFdqxDHjbkjempLU8njb63OgLljgOLLpZtJYclFQJ0JXJO9AS6wQbf+i4GR
	 PC7qEnWJPny+bPC7D76+QTiJE5uKMzq3k7ePTVOuJU8G0heGtC4ey/yIpfV5MYZ96U2vN
	 nNDjdaYo5bRLqSr53cCLLx/I35gfmdkxiL32A77XDCw+5yRv4dQfJOqtcbI4ZloYbYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849777;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=AJRpZ7YrbMoLT9mTkBCiT/cm7EjjS/K860GTdNx155M=;
	b=j4a8u41d97AtX7drtwuNHrA+6CWURLyCN3ZUh9HY6DMUSyhroxjZReCYelgY12ZuOg4I
	 5R8mzWLKXB1yecxronHOan96F8JKEjghzz4NajqkFq6jku6YsRdIk5j2x6fIr8lmR4Pr9
	 J5KtKrZPVcyQv2x7y+leznyCPlVdii/ZdYznuFJGwreFzg6aaJg2BesKA4eR9r+CRnvIC
	 aiqktl63Zgb/ulgdrNqxCkygGImhrjslnXW6kXM5L6IOhR5r8yxO/9oaID8Vq5szaJyVz
	 eIdido5akjpxj+jt7o1BjK4ESlSRxefadFeJyvf01enMWddaaS6ctRktrCjJZFufzyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=+FJ4MKqN;
	arc=none smtp.remote-ip=161.97.139.27
Received: from mail2.andi.de1.cc (vmd64148.contaboserver.net [161.97.139.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE158606A327
	for <imx@lists.linux.dev>; Wed,  9 Dec 2026 20:56:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE158606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=+FJ4MKqN
Received: from mail.andi.de1.cc ([2a02:c205:3004:2154::1])
	by mail2.andi.de1.cc with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <andreas@kemnade.info>)
	id 1xbOhs-00000004Vol-1yXL
	for imx@lists.linux.dev;
	Wed, 09 Dec 2026 21:56:08 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
	Reply-To:Content-ID:Content-Description;
	bh=AJRpZ7YrbMoLT9mTkBCiT/cm7EjjS/K860GTdNx155M=; t=1796849768; x=1798059368; 
	b=+FJ4MKqNSQBPha7Lyl1h6EO9LhKnULdkftBahNP7xnVqGea6ci4BxK6eR8K5DVcOwaAJkCYvf6n
	13/rKhQIO16dnlqYsfW1AklTAp1bMsNl3k+E5QvIOsdPpcSdDj3A/G/u14eyOer2yAOGEFYOxBtMJ
	4B/hvEHE5BfnvWkb80LRgFajS6mNAqz+KQIiSpxeBTYL3mPtkmDPHywNISrzz5qupkc8aqzwjnkXh
	snK4ocWib8ajG6jWKm9QJHPUrFlVTy9aTwT8GSCHjui7yBP8MsB6hoUOjb5Ka949u5xRhjX+2fD0V
	N5rQxcTGh/Ge6Tjgd/z5Ly5zCM4rGj4z+L7A==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Wed, 09 Dec 2026 21:53:47 +0100
Subject: [PATCH v3 1/5] timer-imx-gpt: avoid UAF if requesting IRQ fails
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
Message-Id: <20261209-imx6-idlestop-v3-1-802ae284208c@kemnade.info>
References: <20261209-imx6-idlestop-v3-0-802ae284208c@kemnade.info>
In-Reply-To: <20261209-imx6-idlestop-v3-0-802ae284208c@kemnade.info>
To: Russell King <linux@armlinux.org.uk>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Shawn Guo <shawn.guo@linaro.org>
Cc: linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux@yoavmoshe.com, Andreas Kemnade <andreas@kemnade.info>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=1529; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=ngE0cqog4+OCRUWY/RdAO4I3Av0ll1ceWHi8uVUaofs=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrGcAqKwl9uHOZdPJ6YCnKIK2KDe8yjFeJFWgj4
 ayJTL0JNdCJAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCaxnAKgAKCRCEYUX6QCjc
 8be6D/41344wlzVxZMLC4CacN/jbD9DD58jkxsr6Ou9iUhmR7Y0hy4V+gD8FRmgg9WlDUa1cel3
 JhhODfr7YVHRW4EqIhXhiMxxa9/2pkqFzPYDDlI/KAumbI4Mmc3jQlaL7EvEiwQ0aBUnRmCPh5b
 08wKjUSwLMiA4LVhVfhM5JLxuORmEunHyXwsZddL+/PRPp+ln81RWWd6dEZh9iwlsdunG3j3/V7
 0qKSjlhxfreSGLhhNF87Jd74RL5fxJAl6bw3svKGun34/6yNFA0Dd4DdICBc4w8QMWXnMSihwky
 Y5cuMFIFDV7H/nNwcfczFr3gzrpGyUkTRyXuF03Ku0raADFgwwFnHkGoJO7IecjDRUpg/+VcT4d
 UVZxHCOrEyxAjiVYpPc62HkcerA2ud7IhVc67l3wJiT+NWVdeRl7q6BX0C86sC+qU3ly+8eOhCE
 mf6GNX9jUIXdEpOLcP4WEWr/gHzrFrUtYn/af1tN4DhJ6Oz5z0oS7IFfYj7XdctjYqGcen/4oT4
 BepgsFUm+gofeCSm2s7WSDDp1rk2tVg88fS//nowp2pMEHfwWuzMDgsM+V/rNqiX0E7Z1o22bBK
 D0y0p+cMfqjaaQ6L9VSJgq9BvdmeEWzAKPqad3ju6B/qtAs5Kt5hJqcTIT8r9P9pX9gHB+dg4ZR
 dxNJfUUQFkKWkIg==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324

If the IRQ cannot be requested, the clocksource is already registered but
imxtm is freed. It might be used from the clock source.

Fixes: e510d2015d38a ("ARM: imx: move clock event variables into imx_timer")
Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 drivers/clocksource/timer-imx-gpt.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/clocksource/timer-imx-gpt.c b/drivers/clocksource/timer-imx-gpt.c
index 8335bd7f8c6ce..9637bc3551eb3 100644
--- a/drivers/clocksource/timer-imx-gpt.c
+++ b/drivers/clocksource/timer-imx-gpt.c
@@ -271,6 +271,7 @@ static irqreturn_t mxc_timer_interrupt(int irq, void *dev_id)
 static int __init mxc_clockevent_init(struct imx_timer *imxtm)
 {
 	struct clock_event_device *ced = &imxtm->ced;
+	int ret;
 
 	ced->name = "mxc_timer1";
 	ced->features = CLOCK_EVT_FEAT_ONESHOT | CLOCK_EVT_FEAT_DYNIRQ;
@@ -281,11 +282,16 @@ static int __init mxc_clockevent_init(struct imx_timer *imxtm)
 	ced->rating = 200;
 	ced->cpumask = cpumask_of(0);
 	ced->irq = imxtm->irq;
+
+	ret = request_irq(imxtm->irq, mxc_timer_interrupt,
+			  IRQF_TIMER | IRQF_IRQPOLL, "i.MX Timer Tick", ced);
+	if (ret)
+		return ret;
+
 	clockevents_config_and_register(ced, clk_get_rate(imxtm->clk_per),
 					0xff, 0xfffffffe);
 
-	return request_irq(imxtm->irq, mxc_timer_interrupt,
-			   IRQF_TIMER | IRQF_IRQPOLL, "i.MX Timer Tick", ced);
+	return 0;
 }
 
 static void imx1_gpt_setup_tctl(struct imx_timer *imxtm)

-- 
2.47.3

