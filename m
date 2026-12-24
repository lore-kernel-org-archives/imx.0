Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075885;
	b=rKpOkSsgdvyyEQeuv9cJ1xMZ0mzIogLIxJlm2eZIIHYMfETurvlLs5CXBNQgQxRWCcGE
	 YDNSAYzmyuodEUjpilFAB+I/5Yyyga5dFb6pxQwLn4TxzJuFduMZiDKMpSLAKIUylef9Y
	 iU/1632bWNyNrMHQ16XJ9G4UouCpAg6lXWatcWcYsIqAl4q97CYut1bLZ/cggnGOwNQQc
	 zkyHinxtP99Jd0sxtV1JOWuec36ddEAn8n2ixutY37yPK0HtVWgxjXS1HJzQZsdTXkvd8
	 zDyMnxtmZVRKZcpauVgo3WD5rSlkfZzyhTdPgwP9ZEsmtINX4Kv7b69/Kw9Mv57ETZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vpQ98XTXZtFgEj7coWLanLcwKyPg13T8NrDGeoBKVhw=;
	b=YPYN6CmqRT+YrzFa1OqPbEsoZcgOJQ1P/V1YzuaT2jbl7UZ6BqIaWn1sfqdQ9/1OiK2k
	 k+MSzaaHEq1VnVzHyMDmACcZMlteIgA+G7Bgg34amrM6UlLbACn6ziFlR8c34RBf/cuHa
	 ILttPu+0/J3f05wZmAOI7t/hEDAkb2NnGOy0wjLMGu2YYIhV0GUe7ifSIDxr47wLxirWq
	 tdNnsBALfSQKy2KdZ2ecF0NDRVPNgLBPgCSu03REIt3TsnWUwCoAjWAgiG/LD5rHF4sLl
	 wOCXoCItao20TBjKxu0vOVbmH7cbJZaL+c68uzXstJVeBx1cQE533scit7TkC+ishQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H491ajhc;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71B65606A685
	for <imx@lists.linux.dev>; Thu, 24 Dec 2026 01:31:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71B65606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H491ajhc
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-86658ca4d68so1580945a34.3
        for <imx@lists.linux.dev>; Wed, 23 Dec 2026 17:31:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075884; x=1798680684; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vpQ98XTXZtFgEj7coWLanLcwKyPg13T8NrDGeoBKVhw=;
        b=H491ajhcmkkjK2GMUOZ4wI1Z1oYF7L08OD773G2x2KNvef6b9Rfqlqdf8RDJK2HUb4
         3gFQRsO3hQCt7IQVUc+QT7SvzEQKsqvZvMQMLdXJNGgXmk38vhVmkNvcslZsUZTOhbAM
         JMVCayhlQmQtHoA3E/8tuO0WjS3ovMffBd3NEOi74Jorc5U6bZA9U7z1XqbEZcBmzdaK
         Jcl1UmF0n/OaqXjGxcBF6buOOSqGi+C5OrWexGErizicaBSJ1Toz/+B+ipwGD09q6wYm
         NM5m44961znMtOBGsrD/snjy19iXNjk0xR0kRmWWV4uqDm7g5twwxR2ZGO3E30M6nbP5
         lgHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075884; x=1798680684;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vpQ98XTXZtFgEj7coWLanLcwKyPg13T8NrDGeoBKVhw=;
        b=XA8Z/Dw1Y2eHJcmNzhrlQWGaAP1WX6ThCK+2GQP8z7dLqdCRRAtAWiCQpdvvGZBVlQ
         ODTOW4j3If0LEs8foKl4Nauo8LINgJByPK/U1rQmsbldyJUnfH3bAjQx4ddoxlvwsdKb
         n0aWiKbqxXXUVvqrUuLt0us5iaKNbi+hJuEZnIcXDpNHjf81gF7FG47Tq3HOsgIlqupP
         R9lHoPWTM8VdCbiOTm1BEc2NfGiSG09pfcfN2MfcriPQ8ARPh1tt2EcwMXZ+CCxsUDrP
         TTFx71zsYdnWKIhuGxO0YeXB7Ff2o+do5ybFN4ECOX8wPo3xh80XAP5+OCC7tduCPNr9
         zh4A==
X-Forwarded-Encrypted: i=1; AL+hErG/rYqMKziUAMQjQSEYfmnoAqtla9YHwFe7EJUw0iiZAnNPcYmqZTS0TVEEFRi4ADrJFWs=@lists.linux.dev
X-Gm-Message-State: AB4q+uEK4C1yPLDyVDqtb66ZhDzkql3D5+Zt2s4wtdeNi2K2pCRMklzn
	TrtAtF5INlm8yrkc0paGacOciedteMuwNmenZj/Sz6j+hjJ6PtH3QtWX
X-Gm-Gg: AZFdTZfhkFlpW+JqACfDPfO/aZghpGEO8q6ok/PYdy0MZpOKBcDrLr2yqOrJ3VRnZvP
	wD5Ph4p/lrxquUvn6XrfN0JwEynLafV2E/NPVaZS+Bd7m+nks2txMeuiAxOIK3ut/yMigfTR3RI
	n75ulIuMyw5y1XKy18bWIzwA96tWCPFRXD+Bc14IuHTQy4vjB2cG90PA5hPCVhcToO3umm4Y9eA
	n3BPxK6VAi/xhrWWnHpViXcJYfZ/0JBAnTB9IndpMbS/cOwOkDtQAWoSnobr+ZiS32Wx0/qDfjK
	ICrqtpM9lGf0186WBZggO+Osiu08o8tdOFikeeKDhbVq+3+IqO7KSF9V42DTymWcSAAf8iTMCBG
	gBTdMzgXyaHEAAaE2/tnCTP3Yv0hI8gEViVmPYV6RRI3ssI20Oz4rXOjSrolCsiYQwFwetxNpii
	0as3UouDTK8Pj4H4SfesFnsmAM153UA60hCwhi3wjJZYdbV79NwI/tkk1PdGmluwdTC2GeXPGwz
	/xUVgURF8zX3OBYPTn+BSzKWbNKaqi0i4DeduO60jEBCZE2CPvEf/HsdiDKFqxTdFEBbry1e6eU
	uf9/zXxxT7+S2tUk+oVvF89eOc4HJ7Ye3UzAvxjnpJ/zmcUlWgqgWY/SW20w/zulOAsZ9nuK0OP
	ftBWBLhTFQ1aP3OYgRgB7IZjkr42T1sGi3qR9AEwmJqtvlopd0UVVhu9XWpNnWqhvNhJGAODuDB
	bjwGgexk4dERPGW8M2uIZ7GIw7wqcUrvnh6g==
X-Received: by 2002:a05:6830:719f:b0:864:52e0:cca0 with SMTP id 46e09a7af769-86683ee78c1mr6925871a34.4.1798075884536;
        Wed, 23 Dec 2026 17:31:24 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:24 -0800 (PST)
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
Subject: [PATCH 05/12] clocksource/drivers/orion: Put the clock on init errors
Date: Thu, 24 Dec 2026 01:30:21 +0000
Message-ID: <20261224013057.3518964-19-oss.patchbox@gmail.com>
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

The error path of orion_timer_init() disables the clock but does not put
it, and when the clock cannot be enabled it is not put either.

Put it in both cases.

Fixes: c1e6cad00aa2 ("clocksource/drivers/orion: Add missing clk_disable_unprepare() on error path")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-orion.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/clocksource/timer-orion.c b/drivers/clocksource/timer-orion.c
index 61f1e27fc41e..c66968d8f145 100644
--- a/drivers/clocksource/timer-orion.c
+++ b/drivers/clocksource/timer-orion.c
@@ -133,7 +133,7 @@ static int __init orion_timer_init(struct device_node *np)
 	ret = clk_prepare_enable(clk);
 	if (ret) {
 		pr_err("Failed to prepare clock\n");
-		return ret;
+		goto out_put_clk;
 	}
 
 	/* we are only interested in timer1 irq */
@@ -184,6 +184,8 @@ static int __init orion_timer_init(struct device_node *np)
 
 out_unprep_clk:
 	clk_disable_unprepare(clk);
+out_put_clk:
+	clk_put(clk);
 	return ret;
 }
 TIMER_OF_DECLARE(orion_timer, "marvell,orion-timer", orion_timer_init);
-- 
2.56.1

