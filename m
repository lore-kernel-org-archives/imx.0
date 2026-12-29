Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565563;
	b=uofiBp1dgevK5JT0zsuAw4Iq4ea77b8MneMrXyO75yZHWnK7n5uRKUq5fcu0NS5bz1ET
	 yXmcN8bLXigVTDj2zk0KHc6fvoQ7j4gzai/xMx/6qsar0BA/kmA7w5Qgc1i5E7G2fkWHH
	 5bbmAUEiXBLbPfHgQcCE28h9HbhHqLH6DWkDqh5BY9f4BOopw/KdhkPT4rJ/OMJw/gwzn
	 poh1KBvqtdmHY3Fgw2c5dPKjGdQnE08A3QObRwAeBGMWqmWJRkU3Cr9SYIbiLbtImzOKC
	 Gf/Tr3Dxf9l4wOUitUlqrpproPIWeKZeDiHvX5C+rxd6M0V6jFWiHZm15medWKQt93A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0BCgsu9hBJSDlNnqJp1EWOH7tJTCwLS6jqGG543hjQo=;
	b=m5I9EIHhpsNKbJAuHN6lUhPUxAsW3/1AqnCaTzsDRxbYJlBt22p3CG7SiROrm5OUzo80
	 191v6NMXA4jCRUgbk0EEG/woB77YGiiQsg6bTFTJ/vgQBtbH/9L4Hi6vs3db3fzDZQzkb
	 WxNS6wTyT66N9DyaVBiIib0LPaLxLij3XHQx5ZomkZnsRA4vMh0PUqkRq2Rqm3sxw95ke
	 LgQaQTW0sxdF/fJ32JhNbEdK1MpgomBC3zLK27uYfdse4LNujk+VtqDfL6CqxN/9Cy2gt
	 nzc4nVFRSKYXiNrvIwWlRVW0rl6mdSJSjRp7tWQeb5Y+RmP0mkIf7mVIWL0wwMTiaDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=CJYp9jeT;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5911A606A683
	for <imx@lists.linux.dev>; Tue, 29 Dec 2026 17:32:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5911A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=CJYp9jeT
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4efce28383aso3906596f8f.1
        for <imx@lists.linux.dev>; Tue, 29 Dec 2026 09:32:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1798565562; x=1799170362; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0BCgsu9hBJSDlNnqJp1EWOH7tJTCwLS6jqGG543hjQo=;
        b=CJYp9jeTmAN0MuYsccSxx9V8/hcsI+QYuaJ7NvgOPn7TNXfCQo67DgLiVJ0vKVVADV
         aPD50fMqO7qbnXa19xt7DnpqmJkIhNUpMm31fWpyj3X+F/KQva9ErxZVc4iTyc03BClD
         jSKcjLMcG19u9+00P2zNK4A/Hfv13JCDuq5zU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565562; x=1799170362;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0BCgsu9hBJSDlNnqJp1EWOH7tJTCwLS6jqGG543hjQo=;
        b=vOmMJMM4yYftRqw/4oErxA/PP8F23QvovBbnblwwGNSxrNqw7Ce2EpGePeqI1wG37d
         4OgpvetCtg7StKUSqzURXpcqBerlRnUNhhwFBUT6/5yn3OhtgrraMklvpuc1LjmPhjzr
         ZVWUkjG1mU5jXUa8kYbVDqJu/S3AffNApo9atbSiWw/ui/17lJLIBP/UMETLeHRGaKEi
         nbuATzhHtX4+TRgaBfZbJLtmbIlOV4dRLIV3tcdpISCyv/k65nFQwaOr39ZPoSQQUzYM
         Asdlucu60ZcJgUIiKkg7st7PJPaKS7yhxRHf3xq0AhLQMx8sHWh7imnPTk+XKl5Z1vy6
         wuWw==
X-Forwarded-Encrypted: i=1; AL+hErH/XU/1cNGgI1wqgoTNePAeBBV4HgdJ6rSEBwmx+sYnnlubHya6BTNJznnB/GvHv2Ev6z8=@lists.linux.dev
X-Gm-Message-State: AB4q+uG8/RqzfmtwPadQh0SwyozdQvuniUa4y2H3f692zyqPBZ6mJKAJ
	ei6TFSdcw64iJDk3nALJXWHNe7a5W7A1UKine7TMTKFeRSeVz0jA/olEo+hOyTjbro8=
X-Gm-Gg: AZFdTZcvnZwP3XmSf7cnWMNxXpwjxhpbLxkE7bHtNh+SVYEfjlIwB1ti+jhFjR+Tld3
	zeJFVp0BCjsRjlpadK3kpAJVrIOF3E58eUc2j58aphoMbD+xaLFeX6naKEE9Ptq0/rLw7N30fQO
	1CHWFDE36ICdSvX4ABU/aMyxRkN8+ajOYUhWZfAVf1s7kKENaouW1ehvm9Nu9br/8TGY8L1ZWR9
	FmTSHlnZMkRXSXShQAzcWK9EtHlPjQPlsCyGW1HD9RULMVBmX7sXmntKOJ+ojYu1T0Vlew/14RU
	5kxVqsUyldWkT6WqoyEHgRJuanPTme3klV/fYM7DDxdOY8ZKXoBQbpphI70KxGKlBI+SaP/TpFJ
	sKMyumzKEC9Y9rygnHqFsxN8pk42d09DL0VZbCnxpu4KeTk461jVt1OcwYh2OyNkBnJJy40b77E
	NVoFqIXKFcDfVg8tFekpegZmPQCT6g6QInJFgLPYQv+HfvfVBVyt5PysNNwi4jAhx9oVDKpgoAT
	oVWVZ661Bh7Ou6uJyccVA7g2nC9TI9fEgjP4ISiTAtz0oopf6FYjWN5KjQCX0qgDX8NLbJgszQO
	5xpMvRL0XKHgRBTWOATY/BF4UqSFpCdYPK62uORlMLclf3OVR6Fs5eZU8Tti2RRutUkrcBJP1Cq
	E6opnsZGBb9eQqx7CzJ3wPA0mKV18J5HVyDrBRPpME1qcL/7qkrqe0FJbQ/IWmILRlPVIKmKA8i
	dOF8GmUz1seURVYwtSZcOjSfD60KKIhX0Vi9roQBlTq1VM
X-Received: by 2002:a05:6000:2886:b0:4f1:68df:c7f6 with SMTP id ffacd0b85a97d-4f168dfc962mr12330511f8f.57.1798565561699;
        Tue, 29 Dec 2026 09:32:41 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm66924770f8f.9.2026.12.29.09.32.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:32:41 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Ulf Hansson <ulfh@kernel.org>
Cc: Lucas Stach <l.stach@pengutronix.de>,
	michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	Peng Fan <peng.fan@nxp.com>,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Ming Qian <ming.qian@oss.nxp.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Vitor Soares <vitor.soares@toradex.com>,
	Yiwei Lin <s921975628@gmail.com>,
	bui duc phuc <phucduc.bui@gmail.com>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-pm@vger.kernel.org
Subject: [PATCH v2 2/2] pmdomain: imx8m-blk-ctrl: detect boot-on domains on i.MX8MP MEDIA
Date: Tue, 29 Dec 2026 18:32:32 +0100
Message-ID: <20261229173236.457952-2-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229173236.457952-1-dario.binacchi@amarulasolutions.com>
References: <20261229173236.457952-1-dario.binacchi@amarulasolutions.com>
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

The domains left on by the bootloader are detected only on the i.MX8MN
DISP blk-ctrl. Enable the detection on the i.MX8MP MEDIA blk-ctrl too,
so that the display pipeline set up by U-Boot to show a splash screen
is no longer reset.

SFT_RSTN does not reset to 0 on this blk-ctrl, but CLK_EN does, so a
domain left on can still be told from one that is off. Reword the
comment of the flag, which only covered the i.MX8MN.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

---
Tested on the Engicam i.Core MX8M Plus FE C.TOUCH 2.0, with the LVDS
display left on by U-Boot and with a U-Boot that does not use it.

(no changes since v1)

 drivers/pmdomain/imx/imx8m-blk-ctrl.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/pmdomain/imx/imx8m-blk-ctrl.c b/drivers/pmdomain/imx/imx8m-blk-ctrl.c
index e1990adb05a1..2b8ec35e3264 100644
--- a/drivers/pmdomain/imx/imx8m-blk-ctrl.c
+++ b/drivers/pmdomain/imx/imx8m-blk-ctrl.c
@@ -89,7 +89,7 @@ struct imx8m_blk_ctrl_domain {
 
 struct imx8m_blk_ctrl_data {
 	int max_reg;
-	/* SFT_RSTN and CLK_EN reset to 0, so a domain left on can be detected */
+	/* SFT_RSTN and CLK_EN tell if a domain was left on by the bootloader */
 	bool boot_state_readable;
 	notifier_fn_t power_notifier_fn;
 	const struct imx8m_blk_ctrl_domain_data *domains;
@@ -1012,6 +1012,7 @@ static const struct imx8m_blk_ctrl_domain_data imx8mp_media_blk_ctl_domain_data[
 
 static const struct imx8m_blk_ctrl_data imx8mp_media_blk_ctl_dev_data = {
 	.max_reg = 0x138,
+	.boot_state_readable = true,
 	.power_notifier_fn = imx8mp_media_power_notifier,
 	.domains = imx8mp_media_blk_ctl_domain_data,
 	.num_domains = ARRAY_SIZE(imx8mp_media_blk_ctl_domain_data),
---
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
branch: imx8mp-media-boot-on

-- 
2.43.0

