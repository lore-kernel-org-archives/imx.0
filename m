Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075888;
	b=ca+Wey0XcyrSA+6cKyfiVGoz28kTfsLZNP4c9I8cvK0C+CC5pVhIa4vd6KZl60o9l3DC
	 diJBqm1nToWIAeOwEW2WA1Q1JSycsntjiC6c3SqGmW8Aa//vewYSCvR5bncrqglOetjhD
	 eXgvvep8NLvkGj9gEu5o0Ub7oTq74Zf07JchX84oFguQxtkyTG2Pd4tAlifE8Zgk9D1Di
	 eEvUQso7HmN+L1vCfdz6PlAANTK5GcCKqvj8jVrVljbEvtJjJG9y6W0C4S3r9Jwgrypkw
	 CER9EglvEBEOBXvEImJd2qmugpE7zb6J97fwZy8hSVQqqhARjchhRU1GMxX9TO5eB6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aH8wV93llQqG2tmQ7JpWi5N4QA6f4yJ2GyxmcIvu5D4=;
	b=EZTpQ35pTfDzyrT8Dj8dAlm5hQjYsB4EnwwPiPCycLc0eYCLFiyEgkrkdXLpP9KyaNrT
	 GtRtPHX94Y0i0cWGoMHvlPFVS63JKp9wM8jc2g/qvVcjNRT4MX9OEJfjO0zB8wjE63EYB
	 9nmjn5XuRff2eeqk8yucDHh/zCIdVdgRZSzROutntXh4naoxTKQYPppQLDdfF1wfLjTco
	 +a+0D/emvGGTsyxGzzpUFh/+WvSlY2ASStVGj0V/vzPbSSXwQ60gyt3lOJZa6JJXDF3/m
	 +1w/hYYUpOb2fgynrmh1Guh9ftiJMsAt0G2/d6PmqEfwMUByIWWsYMx3TWXIZ9twbeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pTGgoLuS;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7D1A606A69A
	for <imx@lists.linux.dev>; Thu, 24 Dec 2026 01:31:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7D1A606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pTGgoLuS
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-722d0f567c5so1361962eaf.3
        for <imx@lists.linux.dev>; Wed, 23 Dec 2026 17:31:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075887; x=1798680687; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aH8wV93llQqG2tmQ7JpWi5N4QA6f4yJ2GyxmcIvu5D4=;
        b=pTGgoLuS5ezkLtLBCwW2PH5KpK967KeVgfn3yBcC+55mTENsAIu1UDyunRojqOtUL5
         QSwALtkjKcVsk0pISlrtzgUmM+UU0Bv6owyhGdDw9ctw8AGAST4bWJUxJXMI5/Mmtn3n
         YBwVLzaLOt3G/YnID3dke4CAXhUIgx+R4pa80O/OpRy1MOtn/9KCru5ajQh5i+iEqRHB
         5mwTtIsHbB+CeC+u1cRc9QAlyhnCMwQserJ37Z1/WZ63L3ak5J41yPTUF8WayMNV1EWA
         dCr/eoQ4S7m/XT8/up8ql2n+YdSDgLE8vgYDBmL2n30Sfvwjt8945oZxn/6OhWFwEEN9
         o2vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075887; x=1798680687;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aH8wV93llQqG2tmQ7JpWi5N4QA6f4yJ2GyxmcIvu5D4=;
        b=BWwuxCLpn5/1YafX4Vf/xAvDp9d4xmO3YfaIROwXCiTARKucxVLZelQsTSvyfZaRiq
         koorI0/uOeQp9+RKGgG2mcx25llGEqFFLzLI13vpKDbRhZ6sSkII2IDTJPmBFRdXuKa/
         FVL5c9l5xStZpPmA3lKC9dSJ9BNHzugC5kkQMq0T6TCya6qpRy/cvLjP5fon2gy/vOiR
         XZfars4TJA1F6YhLA0tSS2JuHdLmn2i8+c7Zb55qYLm1O/l4+eK7kdTaEpt+oUvcZMa0
         oxSaVDtmLSLbJnzv7y2YhyB7v6ZPxp375D4VAtt1qOyQgDqEuSH0I1KSt7r5IvTRVZ7l
         lBRg==
X-Forwarded-Encrypted: i=1; AL+hErEpKjuo/xowJaI70c7oo/y9iBBMguHLq1R5r0PnlRSnI36Y7fpqSiL7enffXunMLlegy08=@lists.linux.dev
X-Gm-Message-State: AB4q+uF41BRi/ZI494DOCHJxR4kei41d/jboYhSrYZu5JqGbg+ks1c/4
	jMTP7yHjSRZkmsb3Qt7XUs2VaJBNmccDj7gdIW5qLhuVCgsdJR2Whsn6
X-Gm-Gg: AZFdTZdrb0909I5wVBErv2zOT9+Z3ylUj9FKDGOTDEBfFTUknt6DC01tQiRl/dL03nH
	WR5ast5KuztPnv4MNcYTRehUpHzhiuXgtsnRQynAaNQ5qsfLOG0uclDJQ0VQSAZqByny3Gwvuwy
	3w7CvnaC32juERnU5guqOvLVY0pCbvctK9vdJAxaMYhOiv6yXkHJBXX6mhpC1LAJ4BF2jRd1295
	Hee5AbyCp3NWjaedK3626+vtbUqjeCnohhY9U/rkmyAsLo0H8g2nuu05JNE5WyPj2qbHP3/BbcC
	On0OuoKwjhdi4Ai2Cxnoq6yZpqFsgb6HTWCtjaQptV5jejCCM9c4UqO7yE+pWxHmo4YvibVw4qB
	Pgbq/p/O0yyZ0Ca3deF9QzkTo2BCMI9fMV8uirdRTosp6Y9tIUtn7cdFiKFGD+XdLkQWigoLN4D
	C7gIH5ImAYY6mzGpcscLhQFGjPYfOjGLXPcJ3Yv/S6Rudgeer+eg1H+TWejWX2UwMA7lyBl8ljU
	hq3FKRirGvCAblb/LrUVSvgm1l2mj7tTAKbcrH7kSRZn1LgtGVf0Cu2sYQtW1lNU/ZdyHWt582m
	ZrAdf3Z+mJ/oH/4HhxZ3mk93HX6EKu9/SeQegrSqFq/b3oOfYQZZFMZNZXAPsG9E6o3P4yu0pQV
	2GCoLkPwP4bSpvJ3hQHw4M+f2N5Qc1Bo6RlJdDawIurFA+wxeVLYdz1npcTUFsFjUSCiWCLlKcd
	onl3ggqPpVs6OY
X-Received: by 2002:a05:6820:6ae4:b0:731:3ae8:93a3 with SMTP id 006d021491bc7-73ac3c21c57mr5498113eaf.18.1798075886772;
        Wed, 23 Dec 2026 17:31:26 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:26 -0800 (PST)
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
Subject: [PATCH 06/12] clocksource/drivers/pistachio: Put the clocks on init errors
Date: Thu, 24 Dec 2026 01:30:22 +0000
Message-ID: <20261224013057.3518964-20-oss.patchbox@gmail.com>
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

pistachio_clksrc_of_init() gets the "sys" and the "fast" clock. When a
later step fails, it returns without putting them.

Add the missing error path.

Fixes: 84583983c319 ("CLOCKSOURCE: Add Pistachio clocksource-only driver")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-pistachio.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/clocksource/timer-pistachio.c b/drivers/clocksource/timer-pistachio.c
index 57b2197a0b67..8203a1618d81 100644
--- a/drivers/clocksource/timer-pistachio.c
+++ b/drivers/clocksource/timer-pistachio.c
@@ -181,20 +181,20 @@ static int __init pistachio_clksrc_of_init(struct device_node *node)
 	fast_clk = of_clk_get_by_name(node, "fast");
 	if (IS_ERR(fast_clk)) {
 		pr_err("clock get failed (%lu)\n", PTR_ERR(fast_clk));
-		return PTR_ERR(fast_clk);
+		ret = PTR_ERR(fast_clk);
+		goto err_put_sys;
 	}
 
 	ret = clk_prepare_enable(sys_clk);
 	if (ret < 0) {
 		pr_err("failed to enable clock (%d)\n", ret);
-		return ret;
+		goto err_put_fast;
 	}
 
 	ret = clk_prepare_enable(fast_clk);
 	if (ret < 0) {
 		pr_err("failed to enable clock (%d)\n", ret);
-		clk_disable_unprepare(sys_clk);
-		return ret;
+		goto err_disable_sys;
 	}
 
 	rate = clk_get_rate(fast_clk);
@@ -211,6 +211,14 @@ static int __init pistachio_clksrc_of_init(struct device_node *node)
 	raw_spin_lock_init(&pcs_gpt.lock);
 	sched_clock_register(pistachio_read_sched_clock, 32, rate);
 	return clocksource_register_hz(&pcs_gpt.cs, rate);
+
+err_disable_sys:
+	clk_disable_unprepare(sys_clk);
+err_put_fast:
+	clk_put(fast_clk);
+err_put_sys:
+	clk_put(sys_clk);
+	return ret;
 }
 TIMER_OF_DECLARE(pistachio_gptimer, "img,pistachio-gptimer",
 		       pistachio_clksrc_of_init);
-- 
2.56.1

