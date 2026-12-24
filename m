Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075893;
	b=yeSfHnIt4DbMSittGN6T21AZAqyDaS2P7CLvq1V8DsGJtZ/nYOdT/TxXIyNL/DF+Y6xV
	 q0TqizZqAePRSANuTzjViKxSfKhVMZTI32uYorzYS+1hpjbZhEzhJ4hW9gaEIv8Glw2n0
	 nNAtTK0IfjbQJm9TGfdKvbvXD2N66RJfth0blaT+y0ffdvZR8f37DU6+AoT9Fi//Wf2gD
	 CPTR5Ip+XLav25LGMKnT7pnNz/DChz6SvHj4HyRa+9CmKa1gs7SpABwclpRJZEQbe8bDO
	 H8pY7/ABg23omzS9v8nd1DZOJuWsFzHRtWw8uNvucd8SLimjFa0/PkHrHoFzDZ19O5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075893;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eBnmqSy1g/jh8ddp5Y67k1bNzXi2Q/uRAZSSK2r0duQ=;
	b=KWVsYGinURVOfaqDk+3+DRU2h+FsTr6/YTfdMe+2L5YfW6gRbkk/0AsoB8D8wFFJ9bV3
	 v5d1MjbmzRRYwnows5Zq4s/QuqVOs3rya6JIPBMj1UX9WCpJgJl+PAC6UaBhdHj3I+b2W
	 AaTk0dzFacqR1h3qpBuloexFg85Yvc22nD2qZyFXkIS6t4ZqzoDW2cF6m1c/lK+KAtudC
	 DqtRwOrzY/vNf5Fk43QDqrUW3TNLkhboV5X9ikA4Vps8T4lvEpy/4n3CmWbAv8wkFjl2S
	 1gTKRMU1xkfa4qfuxDn4u8K6ORTvSuiFl3Pn0bjJS0yXpjuEyRxGcExSkw3ggzg/pFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qL8omhoX;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D782606A69B
	for <imx@lists.linux.dev>; Thu, 24 Dec 2026 01:31:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D782606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qL8omhoX
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-864d8135184so1327983a34.2
        for <imx@lists.linux.dev>; Wed, 23 Dec 2026 17:31:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075891; x=1798680691; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eBnmqSy1g/jh8ddp5Y67k1bNzXi2Q/uRAZSSK2r0duQ=;
        b=qL8omhoXEKa1dDT9L92oa3ez5pn067vtShvN+y6mNIs/Njj/SQfd+43fglRTJz5hvt
         kxTdKNnZwiOZ60KGjKwyIPwLP6BKK6JD2C2DCsOyd1FSpPW+l2ir/Gt9phemFooHiQrA
         2jMyMKWaS0/hMGONZhGA/8Fz8KGJgxWrJBLZVyWjQAdUm5EBBqN8M1wnS24wV5OKnrXp
         1LgeEmnSwNJjm8dlqgKtfwnuUhphGc2RDU7g74h0iTAT1JyQwCTJ+RKCkpPEFBh0aCf9
         f5Muu+vSPxWPXAR2rZhx8k79Bx6zADsFPBHPecC5p5dz0OHbyGy1RtqMdVp/wSFpkl+G
         x1Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075891; x=1798680691;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eBnmqSy1g/jh8ddp5Y67k1bNzXi2Q/uRAZSSK2r0duQ=;
        b=YmERnKjBasl38GDklbsOP+971OTvxPuEJBjqb/nGGc7w8QHk+k8ws+ytQlMwJRNew9
         kdoNZkwVH/xoTxoBtpJC7/PL+r4SbZzFJTies2HCnt8VSLxerlY/28B3LzNq0yNxH7cA
         wGb+PMcpq+ZjQYnTX3hDBV86TMo7uhzrAmw4mdNi5g/db9BZtMF4ntP5sbFg+ozp+nMR
         So+LJIK81xq+FWY53kgj4dyHSV4PFnLH+L3UYRDJ6usIhvdNvV19R3UZJGGePsrGWflM
         XAyX+j7XfR50OVo07GbaEoe+Sa1IchSFWApZb2k0sKwrw77EOtV75OjTSYkyWvkrLbPM
         s4gw==
X-Forwarded-Encrypted: i=1; AL+hErFgc7qc4SpBEFFjLaH1a8sgxDC67VT0/WIcBatZIDOHVjmffNB7VuEs+gpHjBGjv4ulMvo=@lists.linux.dev
X-Gm-Message-State: AB4q+uGHLx6fcmeMzjWasYddq3SJI5upMlQb0ckw30Xl9HKYNqKmsZjB
	Lt76YfhQOzAXyNAqlLKBLQtOGpbo01r3KfjLd39ipCOqJr5T66WAgSb+
X-Gm-Gg: AZFdTZcZWJ8dAZOqLKtCnhiDCBsIYtUzDdLIwci8UKoLffYlDkCub3OPZ9LGIbZddW5
	rOaPqiy2cYYBX3UH53ESjIvAx3QG/3oy66pT1xSvzSobQSGPc8UAnSKKrSHuLDNuP78e3yEf60S
	lgzN0p0v5jtAIBALkkA4jHQD29CeBMmd59AjqtQH1evv0/02aoLrf7k1ZZN4NpoDGcWzsz7srWy
	+lBd4+bVZTrZWKfPMTPGGZFQknH3wLCxKASySCvA36xA75alsHNTYvTp0hywSROrGcFhFRRqf7C
	kJkcEDLUAJcxEht2FGNTlJpsXs9flSJQE+COioDJf7NhCaR8V9ccNKkMWeIbrxUY6s4INkLAdY9
	OTi/wfuXMQdk5brRErR7+Ql0qwGLYensoGR4cyD//l3ASz4tU71dJG83u8FXjUKDXzgXwr3vZKF
	+boaCE5GggOwkurY1BLx2iwDiCHD6oaujSA+cWpZMC+UqfjxuA0lDHJkwxai7GIqT5KCmgKfWzB
	8msJ1Rqig3BluByCiE77fJ2ai81VPsbv3dMPYzBKljtRKGehEU7MOslV2pWrKi3yBsQ2KziTo1h
	mda9drcI+pjzpui5iB7BwtRDJIPSvR8gY0u271TVcF8zUR9UT2ngldAX0W+BjTPZyawYQ+8kmju
	X7o9Z+wil0S8fVnPOnYV9UFCpHtUyAKd7kzXSOVAgbqT9j/6NSUn7ahtKfFVwWcThx3j5krKMNG
	3gTA5n6S71YW7rHWrKoc+AZn8oY1P9O3Qt1A==
X-Received: by 2002:a05:6830:2707:b0:862:c685:84bf with SMTP id 46e09a7af769-86683efa73bmr6765099a34.4.1798075891641;
        Wed, 23 Dec 2026 17:31:31 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:31 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: Patrice Chotard <patrice.chotard@foss.st.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Linus Walleij <linusw@kernel.org>,
	Alexander Kochetkov <al.kochet@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Vineet Gupta <vgupta@kernel.org>,
	linux-snps-arc@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 08/12] clocksource/drivers/rockchip: Put the clocks on init errors
Date: Thu, 24 Dec 2026 01:30:24 +0000
Message-ID: <20261224013057.3518964-22-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224013057.3518964-14-oss.patchbox@gmail.com>
References: <20261224013057.3518964-14-oss.patchbox@gmail.com>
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

The error path of rk_timer_probe() and rk_timer_cleanup() disable the two
clocks of the timer but do not put them.

Put them as well.

Fixes: 468b8c4cf396 ("clockevents: rockchip: Add rockchip timer for rk3288")
Fixes: 5e0a39d0f727 ("clocksource/drivers/rockchip_timer: Implement clocksource timer")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-rockchip.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/clocksource/timer-rockchip.c b/drivers/clocksource/timer-rockchip.c
index 540a16667145..31adeeb13d74 100644
--- a/drivers/clocksource/timer-rockchip.c
+++ b/drivers/clocksource/timer-rockchip.c
@@ -153,7 +153,7 @@ rk_timer_probe(struct rk_timer *timer, struct device_node *np)
 	ret = clk_prepare_enable(pclk);
 	if (ret) {
 		pr_err("Failed to enable pclk for '%s'\n", TIMER_NAME);
-		goto out_unmap;
+		goto out_put_pclk;
 	}
 	timer->pclk = pclk;
 
@@ -167,7 +167,7 @@ rk_timer_probe(struct rk_timer *timer, struct device_node *np)
 	ret = clk_prepare_enable(timer_clk);
 	if (ret) {
 		pr_err("Failed to enable timer clock\n");
-		goto out_timer_clk;
+		goto out_put_timer_clk;
 	}
 	timer->clk = timer_clk;
 
@@ -187,8 +187,12 @@ rk_timer_probe(struct rk_timer *timer, struct device_node *np)
 
 out_irq:
 	clk_disable_unprepare(timer_clk);
+out_put_timer_clk:
+	clk_put(timer_clk);
 out_timer_clk:
 	clk_disable_unprepare(pclk);
+out_put_pclk:
+	clk_put(pclk);
 out_unmap:
 	iounmap(timer->base);
 
@@ -198,7 +202,9 @@ out_unmap:
 static void __init rk_timer_cleanup(struct rk_timer *timer)
 {
 	clk_disable_unprepare(timer->clk);
+	clk_put(timer->clk);
 	clk_disable_unprepare(timer->pclk);
+	clk_put(timer->pclk);
 	iounmap(timer->base);
 }
 
-- 
2.56.1

