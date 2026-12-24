Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075877;
	b=2ANL4ggQRMHZDBgmFzHehkaN4KDrNgzmB7a1rumS73QLEFuOSA+AAAT1lKy12q4FRX4R
	 uiy8o9oMsE48l7IXaKuOtz9+8sKLTKvzS2iC67sYRBrQ0c3XBIgNJiLtWr70yAL7zEzUN
	 U0uPwgizaIDDXpgWokSXIdKAzlsHFMU1v2mp1C1QeS5FKXWmdJ5QxAheAZm7gHhfCyKjL
	 JpErT4oDW7cs4xizv1/n9Ru9NMQttwi9IazCnhYgMIjFkR3dUVfhett+4A5PteK0NcdQ+
	 4v4fn/Wbkc+Paw8plkgSrkas8dQiv9/Rps2oktssFZ4RsVWolbrPZOjjdb3n1AMsfOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K52UFawL49TJMbGFsQWEgaDQVLKwwGjJdf8dx6K8kP4=;
	b=Oyle0rOYjGv6kUdKF/3HsbYtbCPIDsgsxp+6hWpsqAAXy/OsRB9exawmGO1K/bqzz5oi
	 J5T/u9Aiald28z2XUvOz59QBE0I3R/MkIpqk2ioRGBKJogXatKCMKpu1ioRpvZ5FJyhOk
	 s0aLUzDNFUuPxacpAx+CAz08QqTQxLQNucZMJo8fOPu31ZpJL1sX84v8SjdLeiSYArtDA
	 /kO0+tMI8TZUvYA9Qkp2gA5iodbIlM016mjb5lye/ocax1L0x4EtGlzqYsYN+S173UxJx
	 BKafN01Ywp/lKHU9Ga+4wYEb/MHo1+Rvq8XMQIMLT9KgMVQRfKlRRjaHYC1XzBCJDjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sg1YuCQv;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C9ED606A33A
	for <imx@lists.linux.dev>; Thu, 24 Dec 2026 01:31:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C9ED606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sg1YuCQv
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-86448194350so1413430a34.0
        for <imx@lists.linux.dev>; Wed, 23 Dec 2026 17:31:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075876; x=1798680676; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K52UFawL49TJMbGFsQWEgaDQVLKwwGjJdf8dx6K8kP4=;
        b=sg1YuCQvqcLGyd3Bx+UO6dBqekevV3UhDFVfeN2EuizAgoGKCQdgSCJAmelhk2kAsE
         54G6F6niRbTR3om/WXTzpooJZI+PlOvxxE2oba84zcrp1BEcdKd92kEuYtYFiWoqq0+a
         b3Ep3XxeEqK7mLWLz7vcHLwb/8d9wBEMl3SuvjX3II0QfLTb6DTnjNJT/WmxILhZiRbL
         5Xz+5TZzHcfeHtmasHqaxR838aD02gEvQCKImJLqFFl+6FSlpfjQ6+HjZ5Y6vD6PiFHd
         Ds2mDR4g/tKiSzXwx6HYN/iJq9h7xrnR2PAy92kNlk5COVr1pSa6GEUba3GjIE5YmUIy
         snag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075876; x=1798680676;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K52UFawL49TJMbGFsQWEgaDQVLKwwGjJdf8dx6K8kP4=;
        b=lVVgcz20PgTiMhKxacD/kC+Pukt2vmJRqn9zkITdSiKFQZtQ/+Fu6FbXam0ejv0Olz
         XKbmRajnjWcWAfxDKwFS1bBrXDUHKOlwxANds2eyzJtIlFiNs0u4vpIF6y8TFFf4Q3O8
         FkKhHIgEKTvzNJGuVmJNVBKqegLf5nRNRaP8F+2fusCvCzTG1Dq7z84FCEq3YWXBBaDx
         ZHIVt52jFxAsLmymTr6rrgapCa0x4I/oNnat/qZpidxqzDRZnnrK02Tgi+MmcAwjLdov
         87i5/eNkPCLKZPCa8Iy2opTbi86wByUXylDt15/OfTW+SBYTrByQ9hiQyFn9vT4U9tKL
         UCnA==
X-Forwarded-Encrypted: i=1; AL+hErGPyADBnVpztKBG6jY8vJ1BZbTzNlPuC8V9KeHuIWZgMIVoUUZLI1OIMLpWyA8rPwETreY=@lists.linux.dev
X-Gm-Message-State: AB4q+uHGIN0hoAnsAeV2cqK/wGY4dgwJ8EiZhR4478706v/hb9XK5HNl
	/Npa58K08RcIuo2zo7habnds8mhjaJHQtTllX3EJirWNnjnS4Unbvqmp
X-Gm-Gg: AZFdTZeNMu5q3O/GVEb8Kb+Y+bbQBGwa199S/Vg6Xi8q8kqPkX+1BwxYjEat3IFNcGP
	HvLmDQUEtuKYWYTJExLHGW06AVNTBa6VnzYbzVi5ujuB7ipZ8BzRHsrF1108ts2Iv6j9hINeANE
	xix9B44cgx8SBVkvv1mmSKR2xD7U2ZRKSx7FcJCnsNIuxBimVin91fPbj7l+aUpD/UO8OjaUJtl
	l/op58lhO5qx8Erly0xYVnJRe5pygWvUtaHR9uWf3bu6JQyeC11aGQGNDF1Q1gH8Nr4WPEd1CjB
	yvscqCkpoVbfiTAD6D3jJ5H9lDG7r9n/6X4toBfGPNeNJyvG2oqVpS7enmfrtZUk3HlWyOfAxd4
	yV4QgHEE6vOx4lUWgYHHwVjfC1n7CSg3AJMSE1ECSFd+VuIzjeNrr9fzNEfON7kg+ZmhC9oEdj2
	3NMkibMt2N8iMILkp+lnnuJrMm4zaaMvhCsirh+AabZ3CEVhsmg0eGLsnasdN3QXneq7B3aVdm1
	hLpjCheq7tKYgZ3U+BRRGdO89eGZs+kX0X60BmBg5Hqf7KRzcQZAeUhhlPtEPNcw4sVMO3Q0hjL
	wEI7Hyoe+RwlQT3jGhtNfs+cUWsE0ZwhztjMkvkXJ/7wvW6Cng7jsEPYF7JGAUXZ6Sx9tkuF0Sv
	LS2U5b9T0AYFK5mLwHMIzfqa59R8IwPJNqWaDnc36LHqsqAWtjwfdRTh0L1iKYFvd46PDBMhSPr
	6i1cF863NkvIwW
X-Received: by 2002:a05:6830:3e04:b0:866:73e8:f747 with SMTP id 46e09a7af769-8668400fc39mr7899333a34.16.1798075876105;
        Wed, 23 Dec 2026 17:31:16 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:15 -0800 (PST)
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
Subject: [PATCH 01/12] clocksource/drivers/exynos_mct: Put the tick clock after reading its rate
Date: Thu, 24 Dec 2026 01:30:17 +0000
Message-ID: <20261224013057.3518964-15-oss.patchbox@gmail.com>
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

exynos4_timer_resources() gets the "fin_pll" clock only to read its rate
and never puts it again.

Put it once the rate is known.

Fixes: 415ac2e240f7 ("clocksource: mct: use fin_pll clock as the tick clock source for mct")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/exynos_mct.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clocksource/exynos_mct.c b/drivers/clocksource/exynos_mct.c
index da09f467a6bb..659629d5b584 100644
--- a/drivers/clocksource/exynos_mct.c
+++ b/drivers/clocksource/exynos_mct.c
@@ -518,6 +518,7 @@ static int __init exynos4_timer_resources(struct device_node *np)
 	if (IS_ERR(tick_clk))
 		panic("%s: unable to determine tick clock rate\n", __func__);
 	clk_rate = clk_get_rate(tick_clk);
+	clk_put(tick_clk);
 
 	mct_clk = of_clk_get_by_name(np, "mct");
 	if (IS_ERR(mct_clk))
-- 
2.56.1

