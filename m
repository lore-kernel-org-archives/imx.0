Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=161.97.139.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849777;
	b=p5LpA57/auKV+pzs+/y/tmEaTCT4SKAd/nPkKbimoi4Kh683P2CGAm+AHGYMm/WSBwpZ
	 8N34mnvh0DWxBPv8tpRu7RXdb+rC2HNeQPUoxPvaQVivZboXOY/e9s+aUksHFyVroxQ53
	 eZTgANT3NbNzqX59K9sCwshqWutf2JTfGixqVKTaGVGlKwe5gM9chakG3s/C84GPDbrDU
	 5T0iAyWovSMtplyq3F/gYXdr42FlmCEZ1U5tBcSBu6/+AYq5Pa54hYiNjNLOod/8wNpjR
	 Csbn75KOP7Cr7nMfjl6NqTLJX/+ps3XvaAvEDgp9eaYZCnCOyFpK6wWP5eEIZcnBYRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849777;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=4lhqCV5xivBDzIbGTmrdRAhTvczNojv9sI//qHGL/5A=;
	b=eaJzU8gF3T7Ku+cQscnmHjos1xr5X7WNen/rK7xZVeuiL9ffoR/f0V4d9+plrAJTh4rX
	 j3TsbCBUCh+VkPGc1tjSVdPIZ00Qzo5+kCEVKQoeDqtvf57kGZnNoFWtFYUTVkqXAWwm0
	 pPao+KuOkDkCapVbgV5LO5LuDHtdQwNB+tY+KySjVDyhJ1aDq3EWyya4nm4uHrZpl+iKL
	 CIEM9oo22bYMG0724DpLZrB3WFqV+zNXBHGlYYlsO6tXVUhInIuR3JlIf4zSP2B8LfZLa
	 DuOvGwhIy17QQ/25ht06A0zAQB6jwmKCZZGHl+2CZVkYCA95mlTuxj/uTzntZMgSXPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=bNjJkDnU;
	arc=none smtp.remote-ip=161.97.139.27
Received: from mail2.andi.de1.cc (vmd64148.contaboserver.net [161.97.139.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDFC5606A323
	for <imx@lists.linux.dev>; Wed,  9 Dec 2026 20:56:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDFC5606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=bNjJkDnU
Received: from mail.andi.de1.cc ([2a02:c205:3004:2154::1])
	by mail2.andi.de1.cc with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <andreas@kemnade.info>)
	id 1xbOht-00000004Vor-1fbT
	for imx@lists.linux.dev;
	Wed, 09 Dec 2026 21:56:09 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
	Reply-To:Content-ID:Content-Description;
	bh=4lhqCV5xivBDzIbGTmrdRAhTvczNojv9sI//qHGL/5A=; t=1796849769; x=1798059369; 
	b=bNjJkDnUe4Jn4+bhwsVc6EHvTe4U7A91wp8MXuHJZZncNEap3AYO49aHb6MjP5ME7IQZXrKJc/X
	v2AcpAabrJBqG0Mxjfoa7nt+0Ww7XhnulJ9qNLvSpvMOMDDjF1p7FR9+RntRSdVHrhUNiPYmtTn7J
	+3eHNY0Gj1vIMT6Az/SWtmEUOC65gW1476HLLvX+NMLsStM/l6x4hxgLBRDublKDg/9HirzyyY85r
	LPYhXechV/SSySq20TuDWWdH3ncusbOrJaMfKiFLASeI/okgz2nNacQUOgd0cADzifdoAHeSpPGvd
	MjbHCuXwe1CArK3AapohxGKNe+dT491yC2QQ==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Wed, 09 Dec 2026 21:53:51 +0100
Subject: [PATCH v3 5/5] ARM: dts: imx: kobo-clarahd: Use 32K clock for the
 timer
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
Message-Id: <20261209-imx6-idlestop-v3-5-802ae284208c@kemnade.info>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=930; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=ZCMkkcv7W15uH/C2go8d7KjpE8/v8VYZpa3j7zYurCI=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrGcA3ZQG0rg45sW/V3yukUd8NfathO1qx88WqO
 YqRicxnkNyJAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCaxnANwAKCRCEYUX6QCjc
 8bmJD/9KVeOQi8LBgWxov0H0lgpP0e9xnmmS4bwwmkeJImJQcamQbpAUHRkysp9yaVtN/9U5fjN
 PwO3kv2q8BgJuibtN+4riN/pgIK2jo4KO8rus6T8qbd5Zho1+C9vu/rUAblcewnCUlnJUQZFUmj
 Mry5ilpOlROjviDXNkd84zsr8otrudrVqA6g0+aImSbTaYiB6KF8QGPtZWzTJi9qzTpnDGeXXzt
 TF9huTDkHWEliYVsK0j1Hfl2n6oKxmkF19qx9PTjSrs5XXcIkHI2fJbRQnUcosQe4AVOLAHNRc8
 qKTPB92daSkXoToWoOG28XL5MFJHj0NP2x8jYuF9LUZh7KmSPHqfEG9WJC9azKbr9TvpN3ir2lC
 LdUTbEj8kHeTu7lfkp/3GnQYqLSnkkVI4XDTfPH4udEPydkt3r1lN9rQ1TOrCM/J3x3guWPeVZ3
 mKrTqcMX5DKXXebTGk0pPmKje1Y5f2cmW7s8fGEJ4tvOa9kTBiIPJ8clf6JrlEywOC4q0Xhe9FY
 MZAQy9glOMzWeP0zPtpUxcDqgNwfC968W2B/SA118kIYUzeOtHdRpEDD7phh/N55nC2U7jqmnJp
 VTZ4JAgKNeXpPlRtgJUn2FRlvEWufg3RhkvuaSLpzd+w7G8vm5EIr+ZHZHbA/02TcxE8XSLH40f
 kPT6PSxhZ03Sixg==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324

To avoid depending on PLL infrastructure for timekeeping, use 32K clock
for the timer. Avoid changing the clock globally since other boards
might not profit from a slower clock in the same way.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 arch/arm/boot/dts/nxp/imx/imx6sll-kobo-clarahd.dts | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm/boot/dts/nxp/imx/imx6sll-kobo-clarahd.dts b/arch/arm/boot/dts/nxp/imx/imx6sll-kobo-clarahd.dts
index 1000ee8b807aa..8baa58f914b85 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6sll-kobo-clarahd.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6sll-kobo-clarahd.dts
@@ -46,6 +46,12 @@ &gpio_keys {
 	pinctrl-0 = <&pinctrl_gpio_keys>;
 };
 
+&gpt1 {
+	clock-names = "ipg", "32k";
+	clocks = <&clks IMX6SLL_CLK_GPT_BUS>,
+		 <&clks IMX6SLL_CLK_CKIL>;
+};
+
 &i2c1 {
 	pinctrl-names = "default","sleep";
 	pinctrl-0 = <&pinctrl_i2c1>;

-- 
2.47.3

