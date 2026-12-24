Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075882;
	b=izd8l248AnRCCP6LHWhQs4vWqxswED3+JmdolciNwiYP0u2Mf66zsuN779jIZnEMeRw5
	 wx/DeaIgmTh2tZ0meTnp9CtJqpkTG1e8Ti/bIzByCXHkf4FlPw9NhV4mCFPXBoydnszYG
	 yD+IuOVNpmbA2wUug1kGpH3FPoWhX97UME/SPOAKIyMCZOkh2a33hXiKVxa9D4gPl0Mkf
	 sho0qatlKSyZMi2kQZtg6WrMsK6TKfOMCkztXQCU/yaS6mdapOzQIg4geZky9w64gUODt
	 bEfWPk+OECULNWslz/ocyRrBcfNrPnZwnvJwMGjzXrJR1sdrYeP96FR4NkrLzrhVfRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075882;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dqaSXlNVNIP0TLQ6DJBJ802lnBMut/HIA2XP1U/mGA8=;
	b=2BmxOOiy7xQq5Laah3YAiFNXw7E7almeBgIHYijebFDoax/cvobjbVVTAboC+y1qxNJ6
	 QHKkpGkueTTj1EE8UzVPDdSVYC94bVhhi67FAtmAvPlwbWvv8J52/HRNsuMI5i9uolmn9
	 r5gRGa+x18eoKlJZt8McfxgJpZ1kkj7pBeZpzGuAEOfrkyAuLLIkliuy9au2JRUi7u844
	 35OmVHXXYHxx+CC5zmaJJJeEva/zPOiWegCUhWAUJydCQKzEYyg2CEvABGzWQzPkASXgj
	 3W3sbKWuYBh918Tp/PPdP0sZN6ariYQGAUMr5I1wYuFSx+fKgvWKKl1jf0N3EvgZ9zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bWglFXZ8;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10418606A339
	for <imx@lists.linux.dev>; Thu, 24 Dec 2026 01:31:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10418606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bWglFXZ8
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-7401ba7613aso360786eaf.2
        for <imx@lists.linux.dev>; Wed, 23 Dec 2026 17:31:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075881; x=1798680681; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dqaSXlNVNIP0TLQ6DJBJ802lnBMut/HIA2XP1U/mGA8=;
        b=bWglFXZ8SHwjhlcza6L+AYg0stwX4bMHiX9vWE0P1Ls7AfBFhQjp6kTo1nzJ334UsN
         cY8Ac2z8rhtGHt04LcKmG6ZX1PqETiFRwPgZqa/OUrWmwQ+XwvU5pXY1v4g9jeD6Ga0s
         zXOyMmaXJUfKHxWQaXwvdDPIggWV+awG6hv2M2+s/TOTjwBbEZedZyR6udLWcs6oL45F
         cCD8AFJ5n4R/jrA0MDIX4C2O6Aiu93yYfptLZWb3v9P9oeHNAaDyPisUn5bD5z4EfGdZ
         PJcMW43ZpXkxgzHf3SuIZeJOYF5vPwCM7W6S3nAV+as2Oryqt7g/w4EPuzRlQMzZrzli
         ewOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075881; x=1798680681;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dqaSXlNVNIP0TLQ6DJBJ802lnBMut/HIA2XP1U/mGA8=;
        b=Eox+1ut0zpTo77qPWZbEcmoEkUX1SqtWXyB8WSQ0oF/cp1sDVx+BV5GWhOU4UnuDa9
         pTq/HSbqPc1Uf2UxUauDcTUDY5Dgw3LGFq97/jD31UDS3wDld4g8ltrF0zOTEzPJ4c6J
         LfMQ238hED1CTfpc099IsUEj5sz2iPCuFtzJNv2px5fohrGAWj7UeeXA1Z1iORU3Ju0A
         i4G4DBZuOS5uZ+xLkOnOozDuOFK4Aw8smG2oX0ZZExP6/eOf5iI1Ueik30dbxc44I9nO
         B0soVxyUISE+7NsOSfWzYImw+yRszuEbHAm/iwWDtZWYYuFi/oTqMZaa8A2AvQiqbyxS
         fU5Q==
X-Forwarded-Encrypted: i=1; AL+hErFrIhqXlnCrV4iemOl5mlJG+t/ARsaa6gnoWziJfDYa/c0OnkpNp+mosYMfA/vOXHi/kFY=@lists.linux.dev
X-Gm-Message-State: AB4q+uHVZamLXrOCowoDAfc6WLjbVAZ/CFZqfm5fDffYIGdVK3fm8xjv
	J9gPnM8uQK4T3/rOkk6jVv0zjQdQ0ny6ZHPyLWTueNG67u7syAMTvTfE
X-Gm-Gg: AZFdTZdSVv/tj0F8w7e7XMYM+DJWvUhFIxoF/ICcs/LUHVOBq/wDt7XuOrbY+dASlkP
	ZElWByVPs9RM7MGmK3pxVuVZ95nTfJtUSPTibJ5SX/nux2NCtPsxofGcjWpbva/GogYOFadhp6B
	7VOoMMEXy51mpy4KZ44TNwUFx3+/D5bj5gHWRaf3hHbZGABnh5m3mnZhmRXadDgp+FUTj5v8swN
	jCErQBBFjqTaAOMSlnClBwweKKQDUluY0nDcxXpePAMlng4cq8ke22fdzSJV/UnWilWaKrAq3jX
	IcW2WOy/YNwa/LxImzK6BH16galafIpHiE+B5xgZLo8wiSZ6UqbRla+3iTdAGw5mHz4xQUzuvfp
	RPTDO3wSQtWsJlFLTGfrzw+FT9jPs1DIYlfTmJJ+wiYuUrSZlIo8dGisIfaXLjzbJSWa/SOSg7S
	kCcfRYmNDCVnkGyKa1Is+reEnYXxHmomBnpr09eJeHS8+7yOBSWq1nfoMpJD0a1DzCqj+kn24vn
	Jm3N+Rd0OxRrO+QPBojihgtueRxfjD4xbnIGYy0ULd02MyjpBb8TyQZYo1auMfinRbmhvUzD3VJ
	roOL/thc3ZHkIT9sioEjsxcSpMLGF0hsQFnQv4qUGh5boXljcSuHzF5LApEfneqqikQyevn4P9i
	OTSGnFHv1E7vFNPADN6p5KwQMe9+VFdo/q6iUpqJrO1p79zKi/1qRvEGuwoTmwhzWP87BJDJ9+k
	JwWWQjs/D0Z+UUONf/0iR/x0+JNWFps/9zzg==
X-Received: by 2002:a05:6820:1384:b0:71b:3b7:f5c0 with SMTP id 006d021491bc7-73ac7d99553mr6117548eaf.66.1798075881039;
        Wed, 23 Dec 2026 17:31:21 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:20 -0800 (PST)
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
Subject: [PATCH 03/12] clocksource/drivers/integrator-ap: Put the clock of the unused timer
Date: Thu, 24 Dec 2026 01:30:19 +0000
Message-ID: <20261224013057.3518964-17-oss.patchbox@gmail.com>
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

Integrator/AP has three timers and the driver uses two. For the third one
integrator_ap_timer_init_of() disables the clock again but keeps the
reference to it.

Put the clock as well.

Fixes: beb5818bd012 ("ARM: integrator: move AP timer to clocksource")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-integrator-ap.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clocksource/timer-integrator-ap.c b/drivers/clocksource/timer-integrator-ap.c
index a4c700b11dc0..5f736b1ec9a4 100644
--- a/drivers/clocksource/timer-integrator-ap.c
+++ b/drivers/clocksource/timer-integrator-ap.c
@@ -217,6 +217,7 @@ static int __init integrator_ap_timer_init_of(struct device_node *node)
 
 	pr_info("Timer @%p unused\n", base);
 	clk_disable_unprepare(clk);
+	clk_put(clk);
 
 	return 0;
 }
-- 
2.56.1

