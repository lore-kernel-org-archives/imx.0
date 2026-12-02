Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226882;
	b=fwBwoloVBO3wLZ9OHKFd8FIuhyoHvpdgk5R5U932rTHM06fyny5zKknmBFGTCa/6giHG
	 vq34o4jSEQ5Jnu0d4RDXpztbmwOSRXZ0WOBUV3+LvK9O1H9mREKfDSS0gCdm/4gRdmdfa
	 zITceUotZxWObh4E8kYo7iZcI4mPZjNJAlnl0WRQe+OpSU4IQ9ZArFAA6xgiP67pVLTdH
	 7Hi4jmlFWqJxTWETuLJOwpNBL+v6drnJhVOO6aROM57JoWJEK9LN98T4wbTTFoIj0BGP5
	 Tq80Pl9kJarHycuFFcIQd5zKC5lsMK4KkhKQ9AwiUO2yUal4uQ+wBuMtohbWlML0G6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226882;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iN/MSzvHVOlL4wzZnMdHRhiKpz8bw4hKxL3dwXs66Bk=;
	b=DuMtG93KhWfO1aVeI6drR2lkMZxqpl9iATipU/7uHr2Ns3T5r7fmukuLXzmsIK1Z/EnR
	 s7EtOJw6e5P6OQSw4nfi1IayCzTNzNTpIWPXpACGKC5EFvhZShnVRDJMr1/UWt6dSbWy3
	 brLC7XrWSSzAIrdPCl6okJsSQART4W5sPiS7w7fdUke98wxDwHCb4QMF2LzzOX1NNoHPm
	 8mrwIm3QL997Z7BTmuGNlizIJ918lfdDjgbpVLPr3oaHt4AafYfNWHF7gaIbd8KmCfwST
	 CZTLY0ZSJ7zLkhOhjjCRcxfroNQoI6BRYwHer0NdE+NaW3SyR2up8WgdS4hi1IAsBrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=U3S665Ob;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55712606A685
	for <imx@lists.linux.dev>; Wed,  2 Dec 2026 15:54:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55712606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=U3S665Ob
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-491971ac844so11540496f8f.2
        for <imx@lists.linux.dev>; Wed, 02 Dec 2026 07:54:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796226881; x=1796831681; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iN/MSzvHVOlL4wzZnMdHRhiKpz8bw4hKxL3dwXs66Bk=;
        b=U3S665OblpBsiEEol65123KGN9vQywV7Xyr71AP+zt2Ti1HmZSR9L2ucSxORPZ+VeL
         cRyDfzr0NHA7VvTw18mY8KU8lloqwMiUrAtizC48Dje7hlldmYK+PtL8a89HqSTSrlZc
         FH3M6FL8AP3cZN7a0KP1bC9H0XcDQKuQ2azrY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796226881; x=1796831681;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iN/MSzvHVOlL4wzZnMdHRhiKpz8bw4hKxL3dwXs66Bk=;
        b=vG0aKxjMnHtq6hubn2kZhq8TcxhqDy3IMHflQ9falmN2n0No4Lq7ouqSkraM6MPKSz
         FqM7rl5V0l1oPfpoN7eWgqzPwKc+SmrkU1qBjdQnjpP3wPWfcjLCKUhS054iFb/VTQU9
         eR8lpn/TAcVITN33RwAP6QxaGX4jQ/6UjW7hUHhO/dQAsy9egzRBSBlsUUa3qAasz0w7
         cx2pdHeKVVtJ1BITjFDMHXmelwBnma3ffy7fQpcspPj0CRExEL2sFky3UZw3oLAi80NC
         IIO1UG2fHO40ZvHFgG1Pa2OM34377INH7SEgijuSkt3vs9s6lKwUy0mTPebD9Hg4zoac
         NWEw==
X-Forwarded-Encrypted: i=1; AL+hErEspV59f68kpBCJYFuqPd+WBZDRLyC/ZmCN0T1V8EsDcvrLjct0B+F9+hCbUdgC3CaOPC0=@lists.linux.dev
X-Gm-Message-State: APuU4Z8XOU/He7bBFFHW0+RS+X5kVov4XfMl2DoSxX487G/kY3JAUz7+
	PApPTrmJWJlCLmHFfPyqdL/5jTzlWEeo7jQb2jAXI/LbrKdW5jEm+OjRs7Hee4XuOYA=
X-Gm-Gg: AZFdTZcBrPTQCwUHy4hIJXI/h7+UqIj+6CJurbq4dWbu7p/oaGtsgw038jRT/1UoCU/
	a1HJdELAyq4JAKyZFVwBwWh5et/7SxTqPKMJ0h49jwJTAQBFn3TyfRYEpoApYxos70ap6qoQUQd
	4UvJTUec8NmMddzS5tDWSOKZ0p6cIX975Ws9/wwx7QVib2V9u63xtfuKyUAAxSmWsTKTwlHe+Sr
	lCxBD9LHMRRArPLqcCBRGKjOtYzQAfLrptFoKB98H5w4RAp+VFzDhUudRRGopFGljo84dRitDR+
	C8FS+nGjt7vJePZTzK/7Z7kMkuiRqbpcOmL+VFDHVCJDv6cCUmqZSr/Orn99DxYyB6PJ2IZhaJl
	m9PjW6Vj08trpmgGlhigVzR/vhU+9ecGq6NLGB5g+N2P8IrYuHEa4JrpspVYCgOvYrgBG2IDVf4
	eQyr9Zu049+WsfXe2iIsrQsKgH2oH+tlOG0OokJJdqaF+FD/GBdGsPRA32zV8LbwN0rpEyEPzN+
	x6vhA7s7vOpwMIYtIbAMKnokisEqMv8cowA5SyN2uqZXc7nIEi7Q12sgasaLZSlTBgHtacjM+Ua
	N7ohQNHs0NX728f4fw+C9qSUx2my8JMMEW2s3haZd243XUVg85G/YjfZwurh21mUQEuMZBvzzk6
	Sgr+fc1XyY4vqve45chFE
X-Received: by 2002:a05:6000:29d3:b0:4a2:6542:989a with SMTP id ffacd0b85a97d-4abb4b85a5cmr49520363f8f.52.1796226880643;
        Wed, 02 Dec 2026 07:54:40 -0800 (PST)
Received: from localhost.localdomain ([2001:b07:6474:ebbf:6962:3ebc:7df:e6bf])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c340df4sm88736914f8f.55.2026.12.02.07.54.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:54:40 -0800 (PST)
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
	stable@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Sebin Francis <sebin.francis@ti.com>,
	Stephen Boyd <sboyd@kernel.org>,
	linux-clk@vger.kernel.org
Subject: [RESEND PATCH v15 1/2] clk: scmi: fix SSC spread conversion
Date: Wed,  2 Dec 2026 16:54:26 +0100
Message-ID: <20261202155430.918884-2-dario.binacchi@amarulasolutions.com>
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

The spread_bp field of struct clk_spread_spectrum holds the modulation
depth in permyriad (1/100 of a percent), as documented in
clk-provider.h and in the assigned-clock-sscs binding, while the i.MX
SCMI OEM extension expects a value in tenths of a percent, as pointed
out by Peng Fan.

The conversion divides spread_bp by 10000 instead of 10, as reported by
Sashiko, so any valid configuration is truncated to 0 and the hardware
is silently programmed with no spread at all.

Divide by 10 and fix the comment accordingly.

Fixes: 77369b1e6a37 ("clk: scmi: Add i.MX95 OEM extension support for SCMI clock driver")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/20260901155657.6A5981F00A3A@smtp.kernel.org
Reported-by: Peng Fan <peng.fan@nxp.com>
Closes: https://lore.kernel.org/r/ZR6PR04MB375776A27E98F140534E8F7FE488B62@ZR6PR04MB375776.eurprd04.prod.outlook.com
Reviewed-by: Peng Fan <peng.fan@nxp.com>
Reviewed-by: Cristian Marussi <cristian.marussi@arm.com>
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

---

Changes in v15:
 - Add Cc to stable.

Changes in v14:
 - Add Reviewed-by of Peng Fan

Changes in v13:
 - Divide spread_bp by 10 instead of 100 as requested by Peng Fan.
 - Rename the patch title and reword the description accordingly.
 - Add the Reported-by/Closes tags for Sashiko and Peng Fan.

 drivers/clk/clk-scmi-oem.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/clk-scmi-oem.c b/drivers/clk/clk-scmi-oem.c
index be11d359b4ec..c1ebbdc6bbc5 100644
--- a/drivers/clk/clk-scmi-oem.c
+++ b/drivers/clk/clk-scmi-oem.c
@@ -39,12 +39,12 @@ scmi_clk_imx_set_spread_spectrum(struct clk_hw *hw,
 	u32 val;
 
 	/*
-	 * extConfigValue[7:0]   - spread percentage (%)
+	 * extConfigValue[7:0]   - spread percentage in tenths of a percent
 	 * extConfigValue[23:8]  - Modulation Frequency
 	 * extConfigValue[24]    - Enable/Disable
 	 * extConfigValue[31:25] - Reserved
 	 */
-	val = FIELD_PREP(SCMI_CLOCK_IMX_SS_PERCENTAGE_MASK, ss_conf->spread_bp / 10000);
+	val = FIELD_PREP(SCMI_CLOCK_IMX_SS_PERCENTAGE_MASK, ss_conf->spread_bp / 10);
 	val |= FIELD_PREP(SCMI_CLOCK_IMX_SS_MOD_FREQ_MASK, ss_conf->modfreq_hz);
 	if (ss_conf->method != CLK_SPREAD_NO)
 		val |= SCMI_CLOCK_IMX_SS_ENABLE_MASK;
-- 
2.43.0

