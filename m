Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=161.97.139.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849777;
	b=v8z0ZabHTKpn+OuRyM5LgZTgHaOe6ZWKgj9D1DRxYvVpnydcKzxsLckc4NimnUjbAl8o
	 Ak+11VGLHg6GBvWsy3kG3H8ASEywd8DnNMOggXqzErvP7AceeZ7pr9G3IPAm1Wl9M3zx+
	 GodrzASCknMSss+gY/qj1hZeJtK9up02/mS8Q8DUe6MKraXL/2fYMPeHMXWv3TsaJFFzU
	 1cA8nU5K3/jao1GwjBS6crr6hIW+O6a6HkfTqB5kxIs8VIh5CJOcqTqFYKcDSC3fQMVbM
	 K19PYEnCd2CTLqBQqfSXwUF7NpL+6+Ds6wItR7pcL0ZLSWAihCMgkGySw9WtiKBo8nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849777;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=QsRhDpWrib1ozZs36Hdlzxp0ZGSAHBwfaVvMC4iLpJw=;
	b=vjqolwfac4BzKkaPWyH5wwllytEtaW9B/gcDXvUS6zCxsKRxaK52qqEgBXUzgs2EoXmb
	 NpY4LSn5JpgtzFKZfZNRwdeP4PWPkeNyA312CCDRQk5Uoh0kBnzrzl3wQoKMz+rxIOWZ3
	 naxq3gzArMzndytRJ3XZG/hRgz3ZzIoAjG0Vkk8GQrQggm21N4XE0QT2HURh39mNamSeW
	 MdbNezpqB/tWXMaKuJBJUKjAqMNYAO1e+vBpUzWFwx+nB4J+yTji4v2X3zfUgxcRzr1Kk
	 7kmkibeUys/u4umAzdAG2opkggqq09DAUma3OjnvxJPtIHSaYvYlA63AdqM5VCXHIfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=hPfR1rDd;
	arc=none smtp.remote-ip=161.97.139.27
Received: from mail2.andi.de1.cc (vmd64148.contaboserver.net [161.97.139.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE0AA606A325
	for <imx@lists.linux.dev>; Wed,  9 Dec 2026 20:56:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE0AA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=hPfR1rDd
Received: from mail.andi.de1.cc ([2a02:c205:3004:2154::1])
	by mail2.andi.de1.cc with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <andreas@kemnade.info>)
	id 1xbOht-00000004Vou-1oTg
	for imx@lists.linux.dev;
	Wed, 09 Dec 2026 21:56:09 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
	Reply-To:Content-ID:Content-Description;
	bh=QsRhDpWrib1ozZs36Hdlzxp0ZGSAHBwfaVvMC4iLpJw=; t=1796849769; x=1798059369; 
	b=hPfR1rDdm6uTKsU5LfQqZTZBG1Yia3C9vZerZl8vmUZdtL+kzNNbsdwW1flsBDRXGEtm52/HYei
	lcuJj557s0WLIZFw+JYrWIVB+DLW9RbKQmWtnMYe7EeiUqbxYj7Abvn+dIYZdwmfdGFyPJqElz+e8
	2WEY5A77fl3kLWMvhwdQmT2MojDurL1rjr//ERfqL2DhLiNA/AeOqg1jI0SBhreWCgQwaRcFbNScd
	N76igsokmpUL6Zh3m3htQCk7tQsI/+agtAD+sFNOc/OTlR5PQhU8UvS+W1lNDqBASpWPHRUPLPXkD
	UB2nlq5kUywB1kWg0VO87ZidmKT+Qlh0EvZA==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Wed, 09 Dec 2026 21:53:50 +0100
Subject: [PATCH v3 4/5] timer-imx-gpt: Allow 32K clock to be used as a
 clock source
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
Message-Id: <20261209-imx6-idlestop-v3-4-802ae284208c@kemnade.info>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3305; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=4UKfgtyXETWjdTMQAKtHITNeiqh9sH8m1vbMTK0czFk=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrGcA089qx0btBhFInkcTmNZ1DhXJAxjVqExHRE
 Fl0KFT0XF2JAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCaxnANAAKCRCEYUX6QCjc
 8VljD/48oyrYU96KcMe/ITLY7CerimReDsDO5ewBMLjnUOZmHJitpWmUc7XTTC46uk8Wybey1wI
 UcM4gN+5fONv1f8KZGoK5Y0ZYoqYlI+0dM9LH4yEV2YS/evdz1nKRVtY7mNjZeEtdoTR8jvAnOa
 4C0Gp9C2pDwM70Bkcyn3lbaBtxlKDST7B9MLNHUaLXI+cyK3Vp0nU/NDBj/SI5FCshmfdm7c0Uz
 0uSTaiv9S1lCIqlVDghjDX8p2Eqee0b1kfqgEov2pMBUnj2eI7LIT56y3IPNCZWyPJV0xlvzbjq
 S2FfUdOklqFoBzsyHgSAWqi7VRK4xu/5btM8krE+3q3Zf5nIFBGrzReMJmLBK5Z5pTbbqUOFCCv
 rkd/UdIWIpSipYfdx6EDpp2wDZ3LDZ2T/j3mDjM0YAUWxK24UBiGckmoReybNrzFL5poutlyyA9
 X/xUAHMp2gOPaD1mAoGRUkh6GVwiE8SzfPwQa9OkK0i36BVZnZf0+nEOHmgEbWO4udBwaCBFuLA
 MGfRMqVJ1LFhHaOXKi6ZsQqDy2q2b8mRQjsoSXUFj9oZrG68TQ60yhykDrEVrxwMyQh000rqsIe
 OYZceRgI8UFE2ohuUGYrL9eKY/8VgZBv3pgc4mg8oEcEg4ED36r6viKvEwzUF3400kDiRuPSYWt
 SPe+C/yn4wEFLgQ==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324

To avoid depending on PLL infrastructure for timekeeping, prepare for
using the 32K clock by configuring the clock source accordingly.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 drivers/clocksource/timer-imx-gpt.c | 31 ++++++++++++++++++++++++++-----
 1 file changed, 26 insertions(+), 5 deletions(-)

diff --git a/drivers/clocksource/timer-imx-gpt.c b/drivers/clocksource/timer-imx-gpt.c
index 9637bc3551eb3..c0629e87cba5b 100644
--- a/drivers/clocksource/timer-imx-gpt.c
+++ b/drivers/clocksource/timer-imx-gpt.c
@@ -31,6 +31,11 @@ enum imx_gpt_type {
 	GPT_TYPE_IMX6DL,	/* i.MX6DL/SX/SL */
 };
 
+enum imx_gpt_clksrc {
+	GPT_SRC_PER,
+	GPT_SRC_32K
+};
+
 /* defines common for all i.MX */
 #define MXC_TCTL		0x00
 #define MXC_TCTL_TEN		(1 << 0) /* Enable module */
@@ -50,8 +55,10 @@ enum imx_gpt_type {
 
 /* MX31, MX35, MX25, MX5, MX6 */
 #define V2_TCTL_WAITEN		(1 << 3) /* Wait enable mode */
+#define V2_TCTL_STOPEN		(1 << 5) /* Stop enable mode */
 #define V2_TCTL_CLK_IPG		(1 << 6)
 #define V2_TCTL_CLK_PER		(2 << 6)
+#define V2_TCTL_CLK_32K		(4 << 6)
 #define V2_TCTL_CLK_OSC_DIV8	(5 << 6)
 #define V2_TCTL_FRR		(1 << 9)
 #define V2_TCTL_24MEN		(1 << 10)
@@ -71,6 +78,7 @@ struct imx_timer {
 	struct clk *clk_per;
 	struct clk *clk_ipg;
 	const struct imx_gpt_data *gpt;
+	enum imx_gpt_clksrc clksrc;
 	struct clock_event_device ced;
 };
 
@@ -272,6 +280,7 @@ static int __init mxc_clockevent_init(struct imx_timer *imxtm)
 {
 	struct clock_event_device *ced = &imxtm->ced;
 	int ret;
+	unsigned long rate = clk_get_rate(imxtm->clk_per);
 
 	ced->name = "mxc_timer1";
 	ced->features = CLOCK_EVT_FEAT_ONESHOT | CLOCK_EVT_FEAT_DYNIRQ;
@@ -288,8 +297,7 @@ static int __init mxc_clockevent_init(struct imx_timer *imxtm)
 	if (ret)
 		return ret;
 
-	clockevents_config_and_register(ced, clk_get_rate(imxtm->clk_per),
-					0xff, 0xfffffffe);
+	clockevents_config_and_register(ced, rate, rate < 1000000 ? 3 : 0xff, 0xfffffffe);
 
 	return 0;
 }
@@ -320,14 +328,19 @@ static void imx6dl_gpt_setup_tctl(struct imx_timer *imxtm)
 	u32 tctl_val;
 
 	tctl_val = V2_TCTL_FRR | V2_TCTL_WAITEN | MXC_TCTL_TEN;
-	if (clk_get_rate(imxtm->clk_per) == V2_TIMER_RATE_OSC_DIV8) {
+	if (clk_get_rate(imxtm->clk_per) == V2_TIMER_RATE_OSC_DIV8)  {
 		tctl_val |= V2_TCTL_CLK_OSC_DIV8;
 		/* 24 / 8 = 3 MHz */
 		writel_relaxed(7 << V2_TPRER_PRE24M, imxtm->base + MXC_TPRER);
 		tctl_val |= V2_TCTL_24MEN;
-	} else {
+	} else if (imxtm->clksrc == GPT_SRC_32K)
+		/*
+		 * if powered by that always on clock, it is feasible to let
+		 * it run in stop mode, too, allowing lower idle states
+		 */
+		tctl_val |= V2_TCTL_CLK_32K | V2_TCTL_STOPEN;
+	else
 		tctl_val |= V2_TCTL_CLK_PER;
-	}
 
 	writel_relaxed(tctl_val, imxtm->base + MXC_TCTL);
 }
@@ -457,6 +470,14 @@ static int __init mxc_timer_init_dt(struct device_node *np,  enum imx_gpt_type t
 	if (IS_ERR(imxtm->clk_per))
 		imxtm->clk_per = of_clk_get_by_name(np, "per");
 
+	if (!IS_ERR(imxtm->clk_per)) {
+		imxtm->clksrc = GPT_SRC_PER;
+	} else {
+		imxtm->clk_per = of_clk_get_by_name(np, "32k");
+		if (!IS_ERR(imxtm->clk_per))
+			imxtm->clksrc = GPT_SRC_32K;
+	}
+
 	imxtm->type = type;
 
 	ret = _mxc_timer_init(imxtm);

-- 
2.47.3

