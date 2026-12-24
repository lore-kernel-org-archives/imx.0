Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075890;
	b=kgqj/e7h73InBiFW5NvdxYR/WF8f/BShk2jfKYkV1WM8GVDIxxsS7kX003iifPrflOWj
	 KuT/FuQEbJxilMwOhYjxdv1KX80AeV/JVgh57iYghSRz94bvXQt5NuT7UR6Bfwgkx36ZL
	 OEcXhjGVUvSrx6kz2z/dtcdH6iMMVJb5EJ7mklU6UdWPp+aM6kCqQWmcHxJd7PwUf/yig
	 daEJ6dwXtc1h55xTH1jBV5xIMz3qCpGyp/SIHfDyFFa3RqU6RvoK99m8ejwZJr3jnpSh0
	 SYONvBGvvd8rcgyET3F/f/z9w8ymO/0TW8if55GTbsxRMHyZBqnENAZ9odQVsANSpUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=seNSG1HZjOcYf1tsH4V2pEoZVeB/4ni9AHqFZ2owYSQ=;
	b=Cll75Mo1dF2Nr++01BvvO8mb3U6m2YsgCiL54VuAmnLvarEfMU9SrxS4F2rq8dpx+OMe
	 Frx+3AFxKpt58e/+oiI+flfIR7GkfJxeQSmbD6GFgSFKR6PTkHJJKnTYIU2lIXfCXa3/G
	 j7q5YDp43VhLDtRx1WEleaokBR66eH9edD7+jcyCN7ajprXIOLk1wWpty2JOs+HBaGmp7
	 hMnz0heXsZxT3/wwYBJmW/dGmQIQuK4ItWzeQvh0JqweDSLd5nFcmr2zcYfLiEgyweM7w
	 wNWUOmgb+sfly3ygnYq1OyUErvd8LjjKssnlOVVtRtCH3LtQb5JX9MJfzhYJ9i1hssQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LdpUA+8y;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 774F9606A68B
	for <imx@lists.linux.dev>; Thu, 24 Dec 2026 01:31:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 774F9606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LdpUA+8y
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-86672d0af34so1044502a34.3
        for <imx@lists.linux.dev>; Wed, 23 Dec 2026 17:31:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075889; x=1798680689; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=seNSG1HZjOcYf1tsH4V2pEoZVeB/4ni9AHqFZ2owYSQ=;
        b=LdpUA+8ysw/BWHAI8yaz91ur11ZiSCmwzRDirAlIRMwuLMNNLiBOyJsZ3B9D4x8/0W
         8SA1dEhH4siL+2HIacKwhabTtrCPjoCtAa0UmcC2xEAoPTAcg+8CV9r6D/xpLNe34Bwg
         WHQZg8uq3mpaXkLtuwwq5r+cUGwpJbrWmiYU0rl7op2U8i/nvecWv8eDlaM7JsGp1dOl
         a0oFlVi8IbnGFlDpjsQegdWiV1T7aSrMuYdcIHeVg4+1sMVPA2IdKf0g/zHz278Ua59O
         KJP2RKsBbfWDtVW3qdfq+iEj4bo7oCBqbEgXt8cRQJjt3FrQk65N2x7vD8ZtcVg3NLgk
         yFrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075889; x=1798680689;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=seNSG1HZjOcYf1tsH4V2pEoZVeB/4ni9AHqFZ2owYSQ=;
        b=OwAL92JUiuL9GKAVzU9QGUNNshW7qO2uagbedKm+U5NcFp1o4UO0Lee1vQi3lVW50L
         laGtDJZCvOS/xnu7riYhuNfOz4cr+gG/K0zD8HoNUH5KgRXNpMvULIVHNXPmtQ9/UrES
         ziO5kXbT9QxzQ7w0JMqkB8As9oPcDHdRwhHjkhsN3mIMthHnRPzuf1rc9/e96f3gFSar
         bSG6RbCWDzzBps6ABFJDwsox5HQea/YdQYB/28b6soXtNNBrNvalaR2JWx3EQq1bkAJe
         2/STwTXvwEtBACgJqKFYq0S+2CiIkKegy74C1e7GIrqOs7FYvcMr1Ajl9llRR/kRkVA1
         WlMA==
X-Forwarded-Encrypted: i=1; AL+hErGyUllXCzja61wEAeEoOBmIrVKfzwkwwOBD38PYA7QDX3pJHFmsgJ28knPQj+A5oUT4Y8k=@lists.linux.dev
X-Gm-Message-State: AB4q+uHiLe7EhqYkVa1vazr3qUYe4y5HQoD9czAuI3Wtv10tckbf2bg2
	nnMP8GHixTzdtUp4ZyUKZ6C97gkgVXYhEoK8t8hPs6KFgQjyffqIaB5M
X-Gm-Gg: AZFdTZcpO4928jhwrLT2gdYD+zk4WVXEWVMQhK4uWotvqlRpFuvN4sAoETnOH2YhIa2
	hl3b4lOFjCO2FeUSWbatc3zAwuCrSvpK+/lDOTU1ZH/wEoWoSay1TrBXATXO61k8HMbYufrNt9p
	DRY1g3S2tfAg5XeCMKAo16bjcmkdJYz6WLsB8cFq4m6EWr1mQLFEvVG3Z7+7LHNtAnnlUkpy7nX
	59mDu6DPj5LJv080uQGH7iJh5Y41AxKzKbmKuexWdzEO+l4cTC4LYFdtXS3hXE9hRGxMGT8HYab
	FxBvzzVnl80mM0IM3UDaUdUNLIZfiFqXu6MdA63BGfXxG+ldvfa9Tn8rKKxA+APSuiMwOV39DpS
	u+r5nnaIkUlJHfa9euZPnv7h9YEZfFQ/NXmFMzkbFExcvZzk6POfyE7fFLnBgMdjxDAFm4Gs/UT
	uiTw81X3/9JviryKXwVVNl1Ntj89BabHfE4hkehqAIZyuJbWtgopq0IIR+w6Mjm2pWGyA4GUqDa
	LiAXBG9avcHxFGeesZp0l5vLAP4ZhGPQoMBJwLKFrRiXovRl1w5qlyZU8Z4nEhAQE1oDyNBQEpm
	Sy5hi0rtVEJUG67HoIPuLNr7cg496pidNnwBCQIFk3x3Cl+Q9yUo9IwuQMn7PablRA7o6hQbhpa
	AetxMsWy6RcVXr62+Dh0TWfwJv5GO0EdMk5udQfp7TKuIJMX4OXMdk4VPhS+JpHr9tXr1xkYeYA
	nCeH1dWDaaORTuPhcuscuS57ViUVAslHZE1g==
X-Received: by 2002:a05:6830:6414:b0:862:a48e:24d7 with SMTP id 46e09a7af769-8668408ee70mr6272644a34.23.1798075889435;
        Wed, 23 Dec 2026 17:31:29 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:28 -0800 (PST)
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
Subject: [PATCH 07/12] clocksource/drivers/qcom: Unmap the event registers on errors as well
Date: Thu, 24 Dec 2026 01:30:23 +0000
Message-ID: <20261224013057.3518964-21-oss.patchbox@gmail.com>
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

msm_dt_timer_init() maps the registers twice, for the event timer and for
the source. Commit ca140a0dc0a1 ("clocksource/drivers/qcom: Add missing
iounmap() on errors in msm_dt_timer_init()") unmaps the second mapping on
errors. The first one is still leaked.

Unmap it on every error before msm_timer_init(), which starts to use it.

Fixes: 6e3321631ac2 ("ARM: msm: Add DT support to msm_timer")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-qcom.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/clocksource/timer-qcom.c b/drivers/clocksource/timer-qcom.c
index ddb1debe6a6b..8154f8491310 100644
--- a/drivers/clocksource/timer-qcom.c
+++ b/drivers/clocksource/timer-qcom.c
@@ -212,7 +212,8 @@ static int __init msm_dt_timer_init(struct device_node *np)
 	irq = irq_of_parse_and_map(np, 1);
 	if (irq <= 0) {
 		pr_err("Can't get irq\n");
-		return -EINVAL;
+		ret = -EINVAL;
+		goto err_unmap;
 	}
 
 	/* We use CPU0's DGT for the clocksource */
@@ -222,19 +223,21 @@ static int __init msm_dt_timer_init(struct device_node *np)
 	ret = of_address_to_resource(np, 0, &res);
 	if (ret) {
 		pr_err("Failed to parse DGT resource\n");
-		return ret;
+		goto err_unmap;
 	}
 
 	cpu0_base = ioremap(res.start + percpu_offset, resource_size(&res));
 	if (!cpu0_base) {
 		pr_err("Failed to map source base\n");
-		return -EINVAL;
+		ret = -EINVAL;
+		goto err_unmap;
 	}
 
 	if (of_property_read_u32(np, "clock-frequency", &freq)) {
 		iounmap(cpu0_base);
 		pr_err("Unknown frequency\n");
-		return -EINVAL;
+		ret = -EINVAL;
+		goto err_unmap;
 	}
 
 	event_base = base + 0x4;
@@ -248,6 +251,10 @@ static int __init msm_dt_timer_init(struct device_node *np)
 		iounmap(cpu0_base);
 
 	return ret;
+
+err_unmap:
+	iounmap(base);
+	return ret;
 }
 TIMER_OF_DECLARE(kpss_timer, "qcom,kpss-timer", msm_dt_timer_init);
 TIMER_OF_DECLARE(scss_timer, "qcom,scss-timer", msm_dt_timer_init);
-- 
2.56.1

