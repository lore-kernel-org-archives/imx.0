Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075895;
	b=ydwC72oRHTiLXy6H9ZhVAx2SGfPvIEKc8HTwJRU8Vc50MyoKr2eeP7+7k/CinTLxwiHr
	 p4cJZ0+gWOpaU3Pj+agH92IrZkAJ4igsi45macSbmje82YDE4+0BZpkIFYHJhbDySWVkX
	 /MM23iW9APxWwFqbeb85giEyzO7pSwdt5SHn3Y3JxiftQWr5a51R0AyAMdntbbykX+mpY
	 j5f1902WwGILA4ZgKb0JFr6CcHRhWPoPR19wZdEseviBFtYgzZLDZ/R4uoLxYzaV3/2Jd
	 G+RAwu4K6pAXeICaaXW+rLROalyLVFUcbwhAwIfYzWxnWo1mWmiLMqYQeKffC6NuTGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9g9HrdPo3+dgMx7O3Dyuv+a4ujcoxAOYfH5L/0rlULo=;
	b=UYE8OhhTtaDaNYJD2WcPN2mHqdAPLOoPrsmN7x6e1YYQWiHOlcT/PP0NOyCccxNRDTh0
	 SdeL6Gv9TehItDHKTmP7lLocnf01b0mWUlW/6pP74MTWPfZ2EXJo7ny1K7Mt4DG7RnJlg
	 oVFVnozlfG4QLBHvNGhbSjeTA8brZoTBMGLVfoS5F4pww07ggnTzgQj95cVLvNmncQyjz
	 pwMqkBIxQpcfLe5F8C3Cc2ZIWaBvy5nnCXy/niTdeIVOp9uIE8rMZsZSNmCiA7OkgAB7L
	 0Fl8io1MYjHsG1W3TOThr8BCfXI3mb8vaB37dzA99iWgnkF/u+Kx4hgewhg544jZTOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="IXjrF8/k";
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 852D3606A697
	for <imx@lists.linux.dev>; Thu, 24 Dec 2026 01:31:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 852D3606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IXjrF8/k
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-734e9f2ab98so1527243eaf.3
        for <imx@lists.linux.dev>; Wed, 23 Dec 2026 17:31:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075893; x=1798680693; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9g9HrdPo3+dgMx7O3Dyuv+a4ujcoxAOYfH5L/0rlULo=;
        b=IXjrF8/kotmRoQ16m1pE13314G17qxfB9/yN6nY2hWliAQM+U5G5o1qJ979OT69ftj
         mRN3qR0Nk4eZc1tVdVrowza0t5CiZFgELHRX5fiG7x1Vrn2aRktE6KG167wp+Zm5DnBc
         0V9S1OeXhSE1nRglMEwKIbRQR0ENNWsPATSOhNOJZz4wcFSNd9bMumTG9+wY5HsxmJIO
         0PipjXfj2TINUEH0rz8i4z78zuQ7OyBsOpjXAJ9fWeKinfTfGs4TTeTnGCt1McbhtwVv
         WjE9D85bgrCQ04hF1baoCtvDR2tzJ8aWmjsnnlLm+8Kp34/qcyhrbXiQep5oCAyLaDO8
         FNRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075893; x=1798680693;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9g9HrdPo3+dgMx7O3Dyuv+a4ujcoxAOYfH5L/0rlULo=;
        b=oetfFv1ofhI642mKu+2Z6NnQ3xS3Bd3UPdCRIhF9UMV+c0hOJxL0JHYE+vYYI+Ciq3
         UD2ozinfhw7HItb+xs3a6SZ2ibSDZjFCSg1szAQnilNIRCuDxcV0Sgm5KvaszAonvbXB
         3yaM+N2g0dXqUpK+6jGGcuEpVLNRqnZ0TTFysDJc8TUFPLtA1TVPVwIdygW5JqgQ2GOC
         ydIpUELzxGLggleoOFN0vRKaDaF9pGMEfC3Lxw+hHL6EnpimcmtxdN/WsDzGisYl01tJ
         hQzr/YJC6jWGj6jpmnu0kW2iLb/iUGgpCtT5iV+ZgkQuecTlJq4qws9kF9ejnEXLhtqs
         l1xA==
X-Forwarded-Encrypted: i=1; AL+hErFAVSLhBhHNB90EOueuqq1BfqQSFfmZV9InqyHuTxuEjgymSE2EtU5jCmJWYCuo500mUtA=@lists.linux.dev
X-Gm-Message-State: AB4q+uGtBX5j0cyAMgwDrJT845qDNrjcueReCxdHLjOuRJL8qql4QH4q
	NOp2069botP2sxLRq7YLWlHPgobG1IlMISBCr1aX6rd8ieNhgpqRFU8B
X-Gm-Gg: AZFdTZc9bJbzLiVJhzGve8hM1YS9AGHx4wqSl60C8GAHvpkfrIp/KAa4xWwkCeWGLZ7
	Pj6d7Tondqn3uN5QwG2kNnsmcDmNXfv7hBh6idgDp4mVBQVNmrCAfY/JlJN0XDqRotPLK/cPcov
	v0n4XycK5HjlIZX/kCFjzIyFBbkKOKajHnQDzs6P0IMnTgOrV/TxZs8V7BEg1zS3d5swcIMMfhG
	psKIlzl07gLLWp7DPD//dp4Cxmn49PQ9LMv3W+uHgwTbYoDjaQM4in+OfsXaLSODSgnPTq8nt1I
	vhTDr4NUSRPt3Y3xjZKJoWIxDPE/f/coP7ClX33jytdDlY/DqAkEcKBpC4steywaQPyKc6cv7ru
	tCi6LVSJtlpd19EhyGgSFe4dLljEuGkr0IBlPMZa8zOKrbqunvT6GjWW/tVPyv0fepIX43koOTX
	tQaEBVHbDqLm4bgp91FIojNsi79bRpZhHFv+/a08rG4Qh4i/ljHpUyr6QTVQoCuVzwiWSufkOyC
	Ta8KjI/7a8sc33tqKCrrjC9rsy/20vT3WZ63oPnQ50EJuU4L7AVlnJmPkOk068q0ZGfX7doyNDa
	+6wnuVB7kco4KsKUNXASmEfl5KMQIqPDee1bKaj0aBGqqH7Q4E8/NXRbcZN4mYiSmoqLGhwgSQo
	oDvfpEcz0vavOSIEjESfjw17b1EGq2xgrZMcCzZzA56bCqDebeYwNcuN4shnVB5abnh5PowfmbY
	GRlgro5DCkDrri
X-Received: by 2002:a05:6820:1502:b0:71d:a81d:7d63 with SMTP id 006d021491bc7-73ab49890d4mr5792205eaf.0.1798075893501;
        Wed, 23 Dec 2026 17:31:33 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:32 -0800 (PST)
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
Subject: [PATCH 09/12] clocksource/drivers/timer-ti-32k: Put a clock that cannot be enabled
Date: Thu, 24 Dec 2026 01:30:25 +0000
Message-ID: <20261224013057.3518964-23-oss.patchbox@gmail.com>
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

ti_32k_timer_enable_clock() gets a clock and enables it for good. When
enabling fails, it returns without putting the clock.

Put it on this path.

Fixes: 46b30515f97e ("clocksource/drivers/timer-ti-32k: Add support for initializing directly")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-ti-32k.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clocksource/timer-ti-32k.c b/drivers/clocksource/timer-ti-32k.c
index a86529a70737..115e6d27bc45 100644
--- a/drivers/clocksource/timer-ti-32k.c
+++ b/drivers/clocksource/timer-ti-32k.c
@@ -98,6 +98,7 @@ static void __init ti_32k_timer_enable_clock(struct device_node *np,
 	if (error) {
 		pr_warn("%s: could not enable %s: %i\n",
 			__func__, name, error);
+		clk_put(clock);
 		return;
 	}
 }
-- 
2.56.1

