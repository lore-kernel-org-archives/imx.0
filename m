Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226884;
	b=3qJC4AZVXDLS5aLfb75148C1XRXXbxtcNXnJtDlbxP244dODYvSTsJbOhYeE8uDFSOiD
	 4ne3B8dcohVvgI5u6xcW/k47FX72PDiDqn5mYAEBKlgWeC4kKvZbSzSYVHSe3NAB9KfWa
	 b4dIUU/rFuNXXXGm4hoy0aH+XX6puGvGfARcN3WdpL6WfIfUxX4SSQr0x589C02lHu/+f
	 ODghr3vPgtQAzH/5daKxG9bfwxVMkVm1rHTaGG+t4R10rLtf2y6Wo9QXIhlDAoGE5T2IQ
	 CtnYeYEuvFCV++hvCPuENptKsTwxaWhCyufTZqmxS1Cj2ikdAnl0fNLx5NlvwFokVJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ObyrYwPtKw3Fh7IaqDAbZjp8IOp2Bdg5ut31jTXVxv4=;
	b=lU3Z523QkIhtEKO7CVQtf4Kg53aGULHqi9sd5dkAjihBt50kXZQJ45q1kCl2afoqsJ+5
	 k99oZ9RYcubXbJ9hP/s7kZcc41LdzvfsXAVy7vJvPxeKboFdUhzywuxWK7NFLWBBd0cZl
	 q8s3VdlOPb9E3pPpP0rORwp9wiYeB0Uy9HJ86pvkp/cEIItxzqsiGob5gTSIp6x7KFsTi
	 knQ1hi+CP1GmaGhQk/kvO/hXR/lSAGTZwgmeF+RH5pm3WN7im5A8kS85iGJdZRirfTBpm
	 P07B8c8BIHiMihi71Z20X2YmaLf8oWcwxH0X0pye8+cOkZB4alF9Iu7xjHsYcfq48qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=UOtzf1z1;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B2B6606A6A1
	for <imx@lists.linux.dev>; Wed,  2 Dec 2026 15:54:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B2B6606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=UOtzf1z1
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-48e47347279so8163419f8f.1
        for <imx@lists.linux.dev>; Wed, 02 Dec 2026 07:54:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796226882; x=1796831682; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ObyrYwPtKw3Fh7IaqDAbZjp8IOp2Bdg5ut31jTXVxv4=;
        b=UOtzf1z1KZJa6lf1T5TaIfG2nUfmLCv8IjhfLU3gFjVA49Z0KS0xiFLvELsTT3nqi1
         5Xu1/q+bcm1PSm1VC0P+4+V1QL9ydjrP7OkKmOnsxrh1P8RBTkAzpvYSNJNap8kyJOBY
         vBttawFLljYjHamOlCbEEI3VbPaGqpOVnwIxE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796226882; x=1796831682;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ObyrYwPtKw3Fh7IaqDAbZjp8IOp2Bdg5ut31jTXVxv4=;
        b=COFZ7mVbOPOiZ903uIGXS6p05TrDTr/04MSCIggK5m5MiFrZ1o3v703OZBF1uRzFGD
         IfhhBIkhjv82j2joEzgxzP7fKsgqBNNsRMQuTtQodJrhz0r+cmzwipowBjXRiBXPFCxl
         j+JwThxVv2ISSra+leJkfzsGZdc6IYpDJ2YaxnVM6+t7huLCcSE8da9LZHlpRjwJsXxR
         xyfeG4p5R56gFdxsksvWzT9/sHsEktbGlUw9XG2MORtmiGM8XSwkPTWkMhiUKnLz0pPl
         sXOK65R05sXO2L8LH1imRBDDqhqWtwc0TZwmirRDMTKiIiLUnLa4X/qRNsZ4bqU7aRp9
         wUEA==
X-Forwarded-Encrypted: i=1; AL+hErFoqR1RnuBtV2NM5OvxiJDKshvFhxR2k4pr/bl6LfsZXeW1BvWcjqrc2xeC+KvzYV3fOzU=@lists.linux.dev
X-Gm-Message-State: APuU4Z+u26WHC7twcstlUvoxouQch1VXZcl+VqAvRFC2g37DpwCYIE+l
	E15ewv5NVHRTuf9NhXiio/o+j+meJzugpTE99cGRwmMIuhTZaxbSJm5sWY21qbSkmHc=
X-Gm-Gg: AZFdTZfAjINIEoJ5McXLQ9teWhZo7qrEmR6EneWmOQDBz4M031racd87fkmxHmSmceo
	S0FJJ9CZw/Ve8vrPY3Di2mVnDg92NLo1EGxvLbP4AB03sehdeFsRqQcQEAdfqaWC50FklMTqumP
	7UJL7N1PUZD00z+WcHzztwy92G0MpyKjbJlxeDpv/VjzhL9VRZEkLRcB3qHIpaOe44hBc+CqmBR
	qBUacoGvAcwDIcFJbktHUlAXEpu/q6/yBN+E2Y/ZbDYACmtXVBFqjJgLuaNyi6ItlxBfhDUUh79
	m9p9o1KAiQ64pVuV5tsUsWS5w7pz4ajGuV6ArFd7yLt8WwL648LdKp28jG/uK3Nm7jT/qUJXrsk
	BuUN5R+Md0ka0hDv/D2s6Q0PjeQE5E7wWJtDyjS3L93Lb1cFX4GIcal3aSwLjWcBhoOg9EhsIy1
	kMymyZH8Vwwc5F9jbRRgJVhPBXY0Tg9VWOTxkPLDMc1N+JdPnLihtVLHyr3YL3qDtB4kqHHXiM4
	nZPsLOKGvy+XhaM90I/MG1e21vpBpdNkpZWOEYIMWgIIDkWHr8aAJNTK3XqFl/Nc38Gxrwg7yUM
	Fd9LOL8/PNbR/F5Bjj4/Zrbvfme4QaHz3uEC6elffCv1RoB4wkQGr2FYs7dhO9OvSoVlaFUJ73Z
	bGQ3LWUjx7YVR+tQYra0B
X-Received: by 2002:adf:e197:0:b0:4a4:14db:233b with SMTP id ffacd0b85a97d-4abb3678774mr70293307f8f.12.1796226882042;
        Wed, 02 Dec 2026 07:54:42 -0800 (PST)
Received: from localhost.localdomain ([2001:b07:6474:ebbf:6962:3ebc:7df:e6bf])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c340df4sm88736914f8f.55.2026.12.02.07.54.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:54:41 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>
Cc: Peng Fan <peng.fan@nxp.com>,
	linux-amarula@amarulasolutions.com,
	linux-kernel@vger.kernel.org,
	michael@amarulasolutions.com,
	arm-scmi@vger.kernel.org,
	imx@lists.linux.dev,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	linux-clk@vger.kernel.org
Subject: [RESEND PATCH v15 2/2] clk: scmi: reject SSC configuration out of the OEM field range
Date: Wed,  2 Dec 2026 16:54:27 +0100
Message-ID: <20261202155430.918884-3-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202155430.918884-1-dario.binacchi@amarulasolutions.com>
References: <20261202155430.918884-1-dario.binacchi@amarulasolutions.com>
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

The i.MX SCMI OEM extension stores the spread in an 8-bit field, in
tenths of a percent, and the modulation frequency in a 16-bit field.

FIELD_PREP() silently truncates values that do not fit in the target
field. Moreover, the conversion from permyriad to tenths of a percent
turns values below 10 permyriad into zero, which is then passed to the
firmware as no spread at all.

Reject these cases with a warning instead of silently programming a
configuration different from the requested one.

A request with no spread method disables SSC, so send a zeroed
configuration to the firmware in that case, without checking the
spread and the modulation frequency, which are meaningless then.

Reviewed-by: Peng Fan <peng.fan@nxp.com>
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

---

(no changes since v14)

Changes in v14:
 - Send a zeroed configuration when no spread method is requested,
   instead of rejecting it, so that SSC can still be disabled.

Changes in v13:
 - New patch

 drivers/clk/clk-scmi-oem.c | 25 ++++++++++++++++++++++---
 1 file changed, 22 insertions(+), 3 deletions(-)

diff --git a/drivers/clk/clk-scmi-oem.c b/drivers/clk/clk-scmi-oem.c
index c1ebbdc6bbc5..29acd2923fd6 100644
--- a/drivers/clk/clk-scmi-oem.c
+++ b/drivers/clk/clk-scmi-oem.c
@@ -35,19 +35,38 @@ scmi_clk_imx_set_spread_spectrum(struct clk_hw *hw,
 				 const struct clk_spread_spectrum *ss_conf)
 {
 	struct scmi_clk *clk = to_scmi_clk(hw);
+	u32 spread_pm = ss_conf->spread_bp / 10;
 	int ret;
 	u32 val;
 
+	if (ss_conf->method == CLK_SPREAD_NO) {
+		val = 0;
+		goto oem_set;
+	}
+
 	/*
 	 * extConfigValue[7:0]   - spread percentage in tenths of a percent
 	 * extConfigValue[23:8]  - Modulation Frequency
 	 * extConfigValue[24]    - Enable/Disable
 	 * extConfigValue[31:25] - Reserved
 	 */
-	val = FIELD_PREP(SCMI_CLOCK_IMX_SS_PERCENTAGE_MASK, ss_conf->spread_bp / 10);
+	if (!spread_pm || spread_pm > FIELD_MAX(SCMI_CLOCK_IMX_SS_PERCENTAGE_MASK)) {
+		dev_warn(clk->dev, "%s: spread (%u permyriad) out of range\n",
+			 clk_hw_get_name(hw), ss_conf->spread_bp);
+		return -EINVAL;
+	}
+
+	if (ss_conf->modfreq_hz > FIELD_MAX(SCMI_CLOCK_IMX_SS_MOD_FREQ_MASK)) {
+		dev_warn(clk->dev, "%s: modulation frequency (%u Hz) out of range\n",
+			 clk_hw_get_name(hw), ss_conf->modfreq_hz);
+		return -EINVAL;
+	}
+
+	val = FIELD_PREP(SCMI_CLOCK_IMX_SS_PERCENTAGE_MASK, spread_pm);
 	val |= FIELD_PREP(SCMI_CLOCK_IMX_SS_MOD_FREQ_MASK, ss_conf->modfreq_hz);
-	if (ss_conf->method != CLK_SPREAD_NO)
-		val |= SCMI_CLOCK_IMX_SS_ENABLE_MASK;
+	val |= SCMI_CLOCK_IMX_SS_ENABLE_MASK;
+
+oem_set:
 	ret = scmi_proto_clk_ops->config_oem_set(clk->ph, clk->id,
 						 SCMI_CLOCK_CFG_IMX_SSC,
 						 val, false);
-- 
2.43.0

