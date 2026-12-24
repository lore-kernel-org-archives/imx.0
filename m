Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075900;
	b=V2M6o/o1Gd3ZneFa1hxCQQfvbqvAeC/U3CkWRgZbFLFVEheAZcWkDDwm3P1bwPYk5se/
	 p4+dk1YlZ/2/SgmFOBkwd4kz5nXrQdMS+8IbCsQN7tiIDn4Grh35dPaQSqp9WJg8qdlQh
	 X7fAqhxZRyDlSFWlmJSpX+bajL7GmHQl1t1B/fpjPRTmJUGN9GWt0c3oirld75PH7ZBj4
	 5cvJ82dAmuPz0pEcqJirnjzZ4lLEjU/cEtHmjcs9wN/GyjF3qHw/EoGAKgxUrmc4BAlUo
	 qHEGoHhpgirain+tN605sppruBBxPqy8a1Vht4CHzGJn8sVSdCBgIkvExmR/27aSaAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0/GM6ndOagr0ncw/0GwCgLfSxbb9AK2XinsIApxAYOQ=;
	b=R5e8HuK8AfVDiNCRBsXO4FLOe53kM4tp8qJ94M77uE/Km1yQU/uz4BhnAIRF0bpZDd1q
	 KhPq4bWOilFfFMUfoz08nTbSXJeT69HpMMSaqH1+JbuWmNeKhv2Q4M4P2vMMhO4qPHlyg
	 ZVRQ70SK2a3j6o+8uzmYJryDOIx8jlIbrLLDqnyhFRDL7q0U3QXYI4GuK/Eaz+dpy5lkI
	 Rnf2IT4gSAkmNZx1uTPUo97nXxk7ezXBLmAC3XobPuJAwIJi9dphIpo8yZf6RhrQfoxQi
	 dhuhCOIQaj2nIJgD8v0Gp7CBzsSbC+xuG71nXUSsA48esQAurJskVn/0U50qBsT4yPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tnMVp79u;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4DCA606A695
	for <imx@lists.linux.dev>; Thu, 24 Dec 2026 01:31:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4DCA606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tnMVp79u
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-8665653f0b6so1579814a34.1
        for <imx@lists.linux.dev>; Wed, 23 Dec 2026 17:31:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075899; x=1798680699; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0/GM6ndOagr0ncw/0GwCgLfSxbb9AK2XinsIApxAYOQ=;
        b=tnMVp79ug0ADbFTGfdRXuQZrPTrZ7t9JMzSfRAsN4OONBCrC54eDCgZNwwu9n6E09S
         mBnNbGsdnYXloqvZ7ibVQbWFC9+2BSlKa2Tc0JigwJCI4HZhHJNNtaeDfQxxOfURqO13
         bfJglzox8EGIgQAqjRgDZnoQw5B6ZpEOQrHryzcu18YAA3N8qA5vGA1murnOuFMq5mUN
         djERjHg3di1buBHAB59CWy59oqoLCy5V12LVaNnANZVKd/zveTaafXuU+KOp0c1Mf3eS
         Nmlfk3+FYck3prmbT88gQ/mpgERtsyWs8rBIXYZvGZBYaXI3cZDW+juIfzswlsbvjPv/
         bsOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075899; x=1798680699;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0/GM6ndOagr0ncw/0GwCgLfSxbb9AK2XinsIApxAYOQ=;
        b=OBWd4Jrm3ta8drgTL0j4yyAVlg9xWr79yOAdp4mo7qdnVL01aHj51UjXuvYh7ZGRZd
         o4aAMWAbnRIlmPsLdhEJs+dzkIr3SgG5LwqL1gRqbLfCm9GvJFJCphi5Qz7dJjtci372
         v8V2yBL00i7K91gwK7M2gN1YzuvKn66qlNMJRQYrDbUVglCpLQlZaSo8RMDC4ohS9CbV
         vtrkpGKd9HwLBuWelvcnA1tHesjHYsJjbdSIBWWeXoLjwhb9PrlXYv/VHUJUyq8+coQ5
         ioWgD+S/sB6cj921hfQ8B7WlOlk8MqX6K+DIB2GOszKk3FS2SUHwSX3dR0G3mf62YKbO
         G+hg==
X-Forwarded-Encrypted: i=1; AL+hErE6aMo8c9/Q7l8W2I0H0rQRKvBP/TmzBQDH8N37Ewijhyb5UiBOCbCiy6j2h1H4VLtcB3Q=@lists.linux.dev
X-Gm-Message-State: AB4q+uEJsyAFjVsNe4RT2I9jhZgZpox7t4LFVF3dJvM+bQsekvP7L8l+
	Fu8cyfE7LNrKHzAIEYOHlKGAmB3IiOiZ+xKVyg96QPL+MoQRPsMhgL6H
X-Gm-Gg: AZFdTZeYtF1UqAo9XNh702wguDi3esF0icMbZcqundSIf/8TzOpt/A8M429pDLJeJdJ
	J8qLN2D4+jgq/5h9LpiSANswdk3HcKoYlEI6R/AsWOeZw2yWqSbamajB0caE6rerqXDawxBC+TX
	Ewz1HepUVPW+YnXgqMJrQD61xJUXhsoDYF+1BxOkshNvLUuuknzn10860lY33yr7E0pSvxleh26
	0LigDhdIxaDr2ri4mEjU5c/gLaP+LeGjYUK6m0yFqtbUveHQ48ecgAQaB7Mm1Hf+UnTHHgyXS9h
	dI66ruNjWzg6L5ZmXsgptUN6sJMwG+kE795gv1u1u6aarvvB5EzqdVsgZs75M8og+opeLNFXFQ6
	vvMVmBZzcjaviJ2jvgyVCjcLOCPlXPLs2reY9Exw975ukQ+nPR28jHetB3jI2HfZ5ypedwYdV8v
	rEE/RZGP/2/UBterpI18nwIKVhdwZeWPFZLXgWtboiYiznU38wskKZ6xyDVaEcAsyxfEcBi5FZf
	ypoPPCbNWVM7gKpo83w419+ZJYm6APfuA8O7m187wfxrMkfDh/1o4f6MZjBAr0XZWhJ4cvJlw1b
	3lzlrJ1oJy1HLzmuhwyBFn/e3hKAOYq9nBV4vNGaMtxPpBDUeZMG7QlLBDHKCXgW4UvjjUVD5BY
	NjnW56dytepPzv8EpFIyieE2Kfcasu+n+elNl1VGuT1TPJZgfCVqDXPHzHjiO3ZRFoW07TrFW78
	tGBmVytSsdiyLB
X-Received: by 2002:a05:6830:264c:b0:866:6b2d:67a9 with SMTP id 46e09a7af769-86684080f2cmr6193235a34.28.1798075898967;
        Wed, 23 Dec 2026 17:31:38 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:38 -0800 (PST)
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
Subject: [PATCH 12/12] clocksource/drivers/arm_global_timer: Put the clock on init errors
Date: Thu, 24 Dec 2026 01:30:28 +0000
Message-ID: <20261224013057.3518964-26-oss.patchbox@gmail.com>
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

global_timer_of_register() disables the clock on errors but does not put
it, and when the clock cannot be enabled it is not put either.

Put it in both cases.

Fixes: c1b40e447af8 ("clocksource: arm_global_timer: Add ARM global timer support")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/arm_global_timer.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/clocksource/arm_global_timer.c b/drivers/clocksource/arm_global_timer.c
index 5e3d6bb7e437..18983f387ba9 100644
--- a/drivers/clocksource/arm_global_timer.c
+++ b/drivers/clocksource/arm_global_timer.c
@@ -404,7 +404,7 @@ static int __init global_timer_of_register(struct device_node *np)
 	if (!IS_ERR(gt_clk)) {
 		err = clk_prepare_enable(gt_clk);
 		if (err)
-			goto out_unmap;
+			goto out_put_clk;
 	} else {
 		pr_warn("global-timer: clk not found\n");
 		err = -EINVAL;
@@ -460,6 +460,8 @@ out_clk_nb:
 	clk_notifier_unregister(gt_clk, &gt_clk_rate_change_nb);
 out_clk:
 	clk_disable_unprepare(gt_clk);
+out_put_clk:
+	clk_put(gt_clk);
 out_unmap:
 	iounmap(gt_base);
 	WARN(err, "ARM Global timer register failed (%d)\n", err);
-- 
2.56.1

