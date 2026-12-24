Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075896;
	b=lJUKmGXY4/Xecm7av/8Alwf2shZ6kA2maNZ7glN9OKympDGs+KZvQB1Qewhdj8cR9ceb
	 emNHYB78ynlJYGd8b2bi6jMPClnifJHBZYfN4D0VUL2VAb995eGLgwYJbEvfHGpwhHYg6
	 pJZnHKdU8Eg8Dozv+zllQvEmeUl6SP9QUgP/2f8zdBSVRxJCyTVWO2CyCo8LiaODE8PIK
	 OvF+h1u0fkctBy85MWF5jwvzKKL/wjV8xRSYkRsijtlu04GbGnEFzXm9qeShFI+Ycf2q4
	 L5kUkaoiQNjC1f3F6hgjtKHKOGGRf2iZdcIJW6BEsKsLpW0BkD2NAmXgbyxvSsOoVoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/9zYfrDMyHO+QjS5ZY9MMqB+06g2D9a1hyfG6rqJDtI=;
	b=SSQx8moX/bkpOckqScPVVzd/zJIzRglmcEwTpNV8DmNX1FnctSCq5ToIT+MLCujFxMSy
	 wrCdGhbH62GfHyxV2GxZdx1B6L91yzx2xwNDk0aLp+KYBhKDEw50ICAY4RavoAQAWZunL
	 8jZYZuBBLjrVEk161Efj/Ma0ZfHAOJ4JnChhEYW8+stkqm2wHa+QkkMFF0BiH7v7gUnV8
	 eSpwNYbBssKGJayhLBCR4to2HAzrp5hRIscYs0so31aQuSUcub0XK1Gd/CQnhXVo2bZwd
	 k3ZcCgNqtqhJKDK1fJ/2jL3pIKTnkDaQ+cGgJOYBWBjnHZ4JygBReserFanddUm06ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hMqOiwIG;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E786606A692
	for <imx@lists.linux.dev>; Thu, 24 Dec 2026 01:31:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E786606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hMqOiwIG
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-73d0b393271so1091933eaf.1
        for <imx@lists.linux.dev>; Wed, 23 Dec 2026 17:31:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075895; x=1798680695; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/9zYfrDMyHO+QjS5ZY9MMqB+06g2D9a1hyfG6rqJDtI=;
        b=hMqOiwIGwyx7+MrQ4aSrKyvIIZxLm6adSf9lfpEwBAH2/H37tdYe0laadCeUTpK8UP
         uZ1VjekmHRYb3zN/fZztbsXGGfd+puYGMfN84CvgI1sNe13lI1Am2C9IWnvTBjcfv5Uz
         RSTvC3EeYyZ5BxTQUOwkoYjJKwttOhsfkI608vnYsO7BSnUc7Krwm/po8M/zfpy8zgO7
         ADmniHCkOvbqcXianrdWEcnKBdhpdox3SLiPYPRxgiReeDLjYV1P6oRyI/cFP9+m49d0
         gL4NtlgodY7f1bvQsyb00p6Mwi3JfpfT6Yl1191encQ8QW90M/yQ+/vMgKUPgcMgxpl4
         BmzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075895; x=1798680695;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/9zYfrDMyHO+QjS5ZY9MMqB+06g2D9a1hyfG6rqJDtI=;
        b=Jua/8afw7EGOQXvkWj368QL7guhcyV8h105EGF+tLk9ZGgvwSvjZSLQCcadf1+XKqM
         n5ltRt+h5C6NTfMcwWdNUYKsptRWPZPvttkND/IAXMXXI2rrwRrkKMgBfimT/nq0GiYe
         On/Yy5sVDZq4SAqucwm0HbUrWlNXH81emlVBvMXq4vs3M3wZWH41lsgZ8eAfDfmg57v8
         HT9CVK7fOtUQr4MO6e30xY/aFGSUEl6JOxNjc+TK1oRis5HPyRct3qD7BDmHsR0RhhmQ
         A/74YYEejM2Z10joPb10BG4rR4HWlnCdAiB9lh+TVJ7w2rE88A/pB3lVoWiAdDJKDXfN
         5N1A==
X-Forwarded-Encrypted: i=1; AL+hErEAvGTd4AXHYYqbmZk4sSQI+hOcoK7WtNrsDp09nt1zDNAgQyclKKbYTUOfsgL1267rS+Y=@lists.linux.dev
X-Gm-Message-State: AB4q+uEXdfLCEqd2AChQNVQzi90InqvvNtZ/RZ99txhBNMscg5LdYiOb
	bl5NamM+DAHzo/+lvXLZxX+C9WbIXTxltEk2D/ejlPf4JypPOZ33vPGg
X-Gm-Gg: AZFdTZe1y74es6vwDjgsFmJI6ntwmg13dT5+MXYhFr8Q0wjV92GSxvIzt7f1UDliz6B
	x63bvKu/+Rttgh6A81dQuHDSb06X4k/K2kpW8+0qvk1nYpbylbbHEmuYO9QcsNMaqLMbaRWgY6n
	vfvJQ/FSA5bfBpNvOXBv9MAzbI86tulq6mxM9aKUGIeOK1HkxtbQ8YRECaZrAcvNZmtwAlST6DF
	vGMepp/Pv4rPUBAecSVCd7eODicUDjmhJU2HuGzSxGOQwe7I4pxN7ogRCmBfz2k8b201jKv9UDd
	T+rXpo8XRV8FRPzKJLke+Q4w4zIxxcurn5yn1XkEyfRLMSusJ4g9Sbq+aozZ9Kail314BXMfV/S
	L1u4jOAymYJAe2b+WtpjS7cNCOG1nRJPAZoCe6Rke3fkFy7DDx1dSVAfqPivcHNR+TUicbukZ3f
	5iCSSqhMqP9q+rQBTklpOkJ3CzNrkYOVeToA4xmhhlBuvif7NjHN36jrMXDLPTw/KxcQEM60Xur
	9MuH4SpHD5AG9sls/oJFP14z7+f6RMECwybtJm7G5ESszDdzdtEuvMsqBuXoAdLoRZP6cYFgBoK
	dASHgRILwUfzjZQIGDrSDEEDxSbHeER+H3lbX1g4007JK2tU8r/24tJDWDC+U5+n4OE96zEswvJ
	wakL0kZrCP9kesT7etaQmnNt8ih99eImNzYQACo1W687znIdsGcACUSMs+8qckMNw7+e+HQToeo
	Z4U77Z9gKoSB97
X-Received: by 2002:a05:6820:1391:b0:71a:e389:9270 with SMTP id 006d021491bc7-73ac82668b5mr5599096eaf.79.1798075895444;
        Wed, 23 Dec 2026 17:31:35 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:34 -0800 (PST)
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
Subject: [PATCH 10/12] clocksource/drivers/timer-ti-dm: Release the systimer clocks on errors
Date: Thu, 24 Dec 2026 01:30:26 +0000
Message-ID: <20261224013057.3518964-24-oss.patchbox@gmail.com>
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

dmtimer_systimer_init_clock() does not put the clock when it cannot be
enabled or has no rate. When this happens for the interface clock,
dmtimer_systimer_setup() also returns with the functional clock enabled
and referenced.

Release both.

Fixes: 52762fbd1c47 ("clocksource/drivers/timer-ti-dm: Add clockevent and clocksource support")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-ti-dm-systimer.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/clocksource/timer-ti-dm-systimer.c b/drivers/clocksource/timer-ti-dm-systimer.c
index 3804c1234522..185e97d141dc 100644
--- a/drivers/clocksource/timer-ti-dm-systimer.c
+++ b/drivers/clocksource/timer-ti-dm-systimer.c
@@ -340,12 +340,13 @@ static int __init dmtimer_systimer_init_clock(struct dmtimer_systimer *t,
 
 	error = clk_prepare_enable(clock);
 	if (error)
-		return error;
+		goto err_put;
 
 	r = clk_get_rate(clock);
 	if (!r) {
 		clk_disable_unprepare(clock);
-		return -ENODEV;
+		error = -ENODEV;
+		goto err_put;
 	}
 
 	if (is_ick)
@@ -356,6 +357,11 @@ static int __init dmtimer_systimer_init_clock(struct dmtimer_systimer *t,
 	*rate = r;
 
 	return 0;
+
+err_put:
+	clk_put(clock);
+
+	return error;
 }
 
 static int __init dmtimer_systimer_setup(struct device_node *np,
@@ -390,7 +396,7 @@ static int __init dmtimer_systimer_setup(struct device_node *np,
 
 	error = dmtimer_systimer_init_clock(t, np->parent, "ick", &rate);
 	if (error)
-		goto err_unmap;
+		goto err_fck;
 
 	if (dmtimer_systimer_revision1(t)) {
 		t->irq_stat = OMAP_TIMER_V1_STAT_OFFSET;
@@ -418,6 +424,9 @@ static int __init dmtimer_systimer_setup(struct device_node *np,
 
 	return 0;
 
+err_fck:
+	clk_disable_unprepare(t->fck);
+	clk_put(t->fck);
 err_unmap:
 	iounmap(t->base);
 
-- 
2.56.1

