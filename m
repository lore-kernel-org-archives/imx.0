Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075884;
	b=rIAyiH2Rq3G6DMjr71E+u77OBv39MKPDHHpaceOkYxb8KaYeXd3DFIp5wf6a3YNyQAuN
	 ESOCL9TEMtqI56NWiYVUcVq8P7RzsQAIVJi46lYP1FMPY5Rpl/Y1NogupVrP8hVvecZJS
	 LIsAcMcq5F79Bnv9ks77hRvhvuan/bEyaoczEhAGyaINvZZvOD5rS9dXuKHEvWKJskYET
	 t3lByHHOfI7pliu1msqKCh+vw7VpGa6Jy+dumF3AYyuilXC1BNAbUAZ/6jDpPnBERJsof
	 Nsz2a32daZoCqcrCHIUVnNjl8rpehTOrFZDlf96GrJpwAJdVlJ59US3XV5Yt3RqvLgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VzgWRtWjsnbq77SIeigTYnbNAdVHuti2IewqELwlkMg=;
	b=ZLmbvHfAsW5hlydhUQbzxDKQuAs9/jW0hmQHdkml4A70FzkRCEB4YTgHcB5+EIcI9Ve+
	 V4GgVrAVdxwbu6JVUney1mJP6FfWeE9d7hYInFGOmX7Gsc6slxfxqw05IAJYgxidZOl8h
	 dR+P40EUaNb4a2d/jh/omRvKgY0aabi27BKswh9FueXGM59FHNgBy5uVbNkFKOfEGlZZy
	 zNtpgMsVHr9mXRwYGLe6UFAFmgep/wIVIrTZbsD6HipY7144n03YBleP2dKupsQ+sEhp3
	 yK80GDpXL5LrwGhH4cg0kR8BOQZjrKykGP4NUdDK+zkEmzOLEi9UC5S13wYefcFX39g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E0mfRJvv;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 037C1606A682
	for <imx@lists.linux.dev>; Thu, 24 Dec 2026 01:31:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 037C1606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E0mfRJvv
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-866530caba5so1588969a34.1
        for <imx@lists.linux.dev>; Wed, 23 Dec 2026 17:31:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075883; x=1798680683; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VzgWRtWjsnbq77SIeigTYnbNAdVHuti2IewqELwlkMg=;
        b=E0mfRJvvxBj9iQFlfTCZUqnjZ2hFFtf2jCJI5ZHS16pVi2+Y3Nd4aUdiXJOMYicMBK
         2XJLanvhTZnnrEAs99Q8V2EDeFpuOsQDyZNpc3EJsDu8RVu7/y+T7iT3L7VlkDyFK2aO
         SM3r0ChtCTfvdXrICok2ZiagwMBdzgywFQjwNkimKFmuHI7IsXNOO6zE1YdUIVZofRWC
         Wo6p+zSFdqZtDTtCOwoyHeJ+vumLEM4SodJDbhTCcQw5ICXmATK1n3MVPbsuqg2epPeI
         l/D1IUUdDZfDEEx9BCQWmKANrdlgHUEWS20SSLycguVczNCs0OEWC9wXsQw8irgHkL4X
         3ckw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075883; x=1798680683;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VzgWRtWjsnbq77SIeigTYnbNAdVHuti2IewqELwlkMg=;
        b=giW0wsPNK0Q1qIfE21UPwqOPvE8OUHRETMGqS/sxwj+Le20W6zTPmt3Z4O2qIMQRjq
         E5oEKctHriGTZ8nAyh3hd5J7ARW5uv93g+3NUk+fAaMYrIzyoByVtvIxChGlEi2nEpPF
         IE/ewFP0bUInpSBpXUcf3+AZ68dOZOdYPngTiFijntZK4wUHksx77wzL6Et6nNVilZo6
         Nh6t+nQmgqYifHSDF7c2PC8eEZ9dQ9wg0OLqC1gFdBmXec+b/VVcbfOAJ3Tl1KOc4A41
         xHwp8Z0waba+Q6UQqAA099DhKeufb6eopgtXkzFwtsU2wFa1B8l3jTcox3BWJmcDZ989
         //FQ==
X-Forwarded-Encrypted: i=1; AL+hErH6nUD5muHGvGFylvwebJ6iZ0xvNI8iu62sOl9LE5mWXZfdN8L+eWyl2RsncMfZ0eUPfTQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uHz5Ndfva7x6vRZnW4w/oeiY9qG+zQEvDN7imDTnEI523THiInl
	ETE8wnpsDvulbOr9DZf8jo9swCsyAB++hQkoqcvJOr6DRPGvth40pV0N
X-Gm-Gg: AZFdTZd7pVL51hapuKCF3ZWpXafdgZOAYiIXZNdhFBKCE8KF23QiIEDdjghYZ5bQ4yc
	gLf9IEsWikO2wCDca6sbYuT9g4Il+niMiAaRB2KF1ZF2vJFUe35ClgJIlUWVbvhPQu+uIWZBluq
	THOSPQ0GNRVK1TA/EX27PQKkcA2o4uLTqXnz2YRdAUI7/HSTB7HakWTQHPtmAOd9eWJNkQyV/aw
	zP2GeEczBZv46GRyEwAq7X+bQp/OUXGcQBM1uVsBSBcya268EG3tp87vVNPi1M9PnOqkoLfYB29
	tpBk4FzVqcxERinfsCUQ/WrM0LbvDDUGUcxvp2MZNObZlIvrzIpXVBPrwGMXzMsaAEaP6D2BNa9
	miYEEfaRbPDSPNsf16UiZk0hAUrAufXscvsNg8riaXtPZMDnXbYJ6F8aFuxjwKZcjlW9MgvnkSf
	ReN0OYYomukvDT7j4yfh9jLPXfuj0x7sXoWYJna3YW2Vgmfzvc9kaOGUTCjpRQYbueQSPjFBgtA
	XmgN29gNAETCGrcUVg3fprP1LVDySLnMJRHDpwaIJMUrNKaT292o/O5KmxG8IbD1asBWpTeYBCL
	KKVbABvUx/WQ5IK1mBCR2v6pT5xyzbqvAcJH2Wmpv7GlWlVsToaVyJ7YqOMwa6o26iuoArjZDON
	Uu5r5+tO/8qO7WvFMbhBFIOS+mcqRI+fUyl90ZUInFm4SbTlzPmNfZtiKKfYlcHKzkfTnT0Su+1
	ssGEXxEbLgOvqD0Q==
X-Received: by 2002:a05:6820:6ad0:b0:726:f21d:d307 with SMTP id 006d021491bc7-73ac6d376b2mr5932908eaf.59.1798075883042;
        Wed, 23 Dec 2026 17:31:23 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:22 -0800 (PST)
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
Subject: [PATCH 04/12] clocksource/drivers/imx-tpm: Release the clock when timer_of_init() fails
Date: Thu, 24 Dec 2026 01:30:20 +0000
Message-ID: <20261224013057.3518964-18-oss.patchbox@gmail.com>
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

tpm_timer_init() enables the ipg clock before timer_of_init(). When that
fails, it returns with the clock enabled and referenced.

Disable and put the clock.

Fixes: 3825603a8076 ("clocksource/drivers/timer-imx-tpm: Convert the driver to timer-of")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-imx-tpm.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/clocksource/timer-imx-tpm.c b/drivers/clocksource/timer-imx-tpm.c
index 92c025b70eb6..78f9ee161deb 100644
--- a/drivers/clocksource/timer-imx-tpm.c
+++ b/drivers/clocksource/timer-imx-tpm.c
@@ -199,8 +199,11 @@ static int __init tpm_timer_init(struct device_node *np)
 	}
 
 	ret = timer_of_init(np, &to_tpm);
-	if (ret)
+	if (ret) {
+		clk_disable_unprepare(ipg);
+		clk_put(ipg);
 		return ret;
+	}
 
 	timer_base = timer_of_base(&to_tpm);
 
-- 
2.56.1

