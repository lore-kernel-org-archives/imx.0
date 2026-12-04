Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381285;
	b=SIDHw4hZa/BdiGy3RdjA0Z3Gs4FiCxZLEDbFqYCWg9VMc2SCVAWyGpEwdJnrMEgSaSFI
	 xy4DK3LkCzMFssq8FY9CBxTSnOWAw2jaVb/xa2rhIzqKcQp3GYETvwH2YwMMv8CnUwJ5U
	 7xGtCCZoaI6iXDQof3MCAnXLc2qnbPiwbyQtGXDQqLx6/c4oRnGNCgNpPcCTFfYvWY/Z+
	 4loC8yW5oeE6XiBKF3UN5XWl6nQbjx5zsFl9QJznh/AEc5DnlBQSdr4DTVZRf7KGA056e
	 3YKqy47J5N7udCkNrMrTeMJ5o8AjII+iXY090cPxpEqnAttVwR6vZ17Ri42eW3SA7fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381285;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=PH6tmJdK9rGURguUWg394TeeLGGVc2HCAaMjcynEdzs=;
	b=ZmSF4GGvr8XxmAbaqL+/c7cgyEVFhvG+cQHYYd3r6G7sIWyo24ct2pFAD5BeCKUiH+1H
	 rc2y3okYmoaG6u/hQa7TArRCsOUe7JETAnO8GfaQKnBpX5g6OSeaV4npIpWEmejeQdDXb
	 rLsKO2Spm9HsCAgrB3HSApAgOufWoECj40KFi8RLbFWYzFnvABKrS6NxBs9rkjoKJN0HD
	 9k1uWPyc1dP0LBQLKetkHILKlXcC7zMYkSS6u4M5wABvw1gRa4aZAa9mAfYx5gppGwH/3
	 oh45V2xsa268dUqxE2nbAHfx2DJhUO1I97baXFoskoLVKsfY6Rvj9d+E3L4aq/aONlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=kXsWfsZ8;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74A26606A338
	for <imx@lists.linux.dev>; Fri,  4 Dec 2026 10:48:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74A26606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=kXsWfsZ8
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a32576da88so447820f8f.3
        for <imx@lists.linux.dev>; Fri, 04 Dec 2026 02:48:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796381283; x=1796986083; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PH6tmJdK9rGURguUWg394TeeLGGVc2HCAaMjcynEdzs=;
        b=kXsWfsZ8vzmU4XvyMq13aHZx0H0d3yqT3g+vKC5sqf2toQA6TTzVNO86dNd8vzykOR
         CD+ih9oE9JVGkjWMfKY9f2CJvnru2s/1LY7qLXN+/xMsXti3KJ4CCD0/Ei2/1fPAR+uj
         RukmoLj9cLk+ogXXHWIHX/oegH4r7MfDNlFTFnn6E4/QxjOZRt4KRhni+WE5CBnPn/LV
         eqUCeWp3yIBI9EYrzltN5XmgynaBzwVuzo1u+hzyomBy4GbuV8OUvtiqMz8Md73yo0la
         nHrDo6q0/fBmQq/5AokNiVK5sHuESqabES3ZmQWmlEIjxGhJ0SwNp9UXDHIdFb2eKdau
         QkdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381283; x=1796986083;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PH6tmJdK9rGURguUWg394TeeLGGVc2HCAaMjcynEdzs=;
        b=d2NZ6V9xdI8E2g1zvcTvevJ5bkzrpLYhAstKMin/e8vy911NZVou4L7cU4en/m59R+
         mExvgDAZqw1G5P0MGQxwMJZFR9jwVBY1RrwN3IM5HoC7H8qoiSybFNrCbPReEuc+nrmE
         oZ5TQZfUA2nx6+XO8nolO/zwtdM9WowItXvsrizucluNUFX64qNSkYowt6sOyiAfQ1bH
         CAtI5uode7i4i0iNhDBiwJj/qe1z9utjK3lIfzH42BMvXJrERTO4AZLj9+2heiGHA9Gw
         pkRAMHHgSn9RHH5sbyKm73XtfAme5jK3CpsuvGCAdfWUi7iJ5eaAAN7fxqkh2/rJgO37
         NuGQ==
X-Forwarded-Encrypted: i=1; AL+hErGJMCehruSackj1kShe7TLKFoPIsGUAWtWXJY3x+Bdjzct+Kqp/uLF+0sVtVe8MwHrlOa0=@lists.linux.dev
X-Gm-Message-State: APuU4Z+zkS0+SshaE3u3k3eQffRLASFD4EUc/mGMIQjbGhmfS5UvxChK
	lwqIwsWW2bYn+KnD6SNLl42xNoSF9dejjFR5gykigYBXlHIOLhz5fl9YW0ExVogwMvM=
X-Gm-Gg: AZFdTZcU0geH/fhCJrJlGyX/ZiHBRN8A0F1AS93KtnzUqRDYNBA2xk0rsn9oH04Gu7P
	ltoLa94bqiEwxthJ1gDQGKWP3tVXgXC++MK1UH7dZ+bFD9rSLnp9jkg/Qqx2RQlLuGKB065WjfE
	twKx7eq4U2m5SVyNlQodX2cCEYdm9zVCCWY2STULnTZDW7n6Mr2yTTehX+3jWELP6JLtrQam9VC
	vkEtfow8pftxNConcUxiccb04XMbcPr5bELQdNjrbEE2/wuF+8Nr5vyfqMZJtRKXzIcyxo66nQp
	MqnOllpc0x8uKtTXG546ngPFSSj4Xl9XM5As8Uc50oyU2A+f9Ym6hY+N7qVbpWSxkwNneUmU6he
	l8vlF1z0eqUXSPZeh2Cuvr1S9pTJfWoid3OLoDTXmw0atCRSSK5cM2lP0rtQqoL5RiEVEhmkygU
	aIxAM+UEYQmj5rw3OHmmJpyrxADWJZC00aWVZFqWvOtu/qLk52UXLKGTMuHqXxz+4P6AO+38JW/
	1TN2ZSaFYlUc7pG+RR3LpoTzorbDXvbY//80AODgWCiTO+yu8+ZZIudHT50RhiCtjpZ6Fd43zMT
	yxMUVC4w1hebOLXupifivF32Rzj/Xa7tLh2gOROAqI3CDWPOdFqxmeYuQWe3HvU/HSCgKJ8yltW
	HNYPOeCgL3YZxk1L+
X-Received: by 2002:a05:6000:2612:b0:4ab:c3f8:9f65 with SMTP id ffacd0b85a97d-4d1e86121d4mr3319564f8f.26.1796381283066;
        Fri, 04 Dec 2026 02:48:03 -0800 (PST)
Received: from localhost (p200300f65f125a08416a865ccfdfa883.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:416a:865c:cfdf:a883])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4d17435e11fsm4720069f8f.51.2026.12.04.02.48.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:48:02 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Danilo Krummrich <dakr@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Peng Fan <peng.fan@nxp.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	linux-clk@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v3 09/11] clk: imx: scu: Allow untainted use of driver_override
Date: Fri,  4 Dec 2026 11:47:27 +0100
Message-ID:  <2c1764e0e6be26c67cb27cdea57a42072f45cd5a.1796376468.git.u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796376468.git.u.kleine-koenig@baylibre.com>
References: <cover.1796376468.git.u.kleine-koenig@baylibre.com>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=866; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=Y6VOZUqTw+K0KBYZbH+gqEEZMnlfvl0Duc3lHhd/ogI=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrEppMRtuYD/NGb1kg64XUmP9m2CZyqucC4mQM9 OyYWiaprE6JATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCaxKaTAAKCRCPgPtYfRL+ Tn1PB/9y07dv6inIH0TwTyGxIkjsOhGBnQ8s8EEzVwbWE49pA0BZBs+QLcTyROE7yF3KujHoiXk fe7htYd77gzTz6cCMrCYilT9djCfghhZvzFmlCGtkk7MPGJFApnuPxcA6gMT7crNz+rukBGEn4f zP7Vss3MwjrV7ma2JhJ2/nJctF3cDuTw8PF8dcBbAOMVMDDYnnSWpXpVjEfaYPeq/cn5z219fZn POMvOOoFb93uYoMJumXNzlXgNMk+YRmGobdhsckvWy/ZuspPkc+mr6GlX71g3zOAGxmNu9CfLad j0cPM3tfdAtTpomGh51tc1EHynIdNCgmlUl8W9Fd7JDRFuVI
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

The driver makes use of device_set_driver_override and so should be
allowed to match via that driver_override. Note that the .probe()
function assumes that platform_data is set for the device to bind, so it
can very likely allow root to oops the kernel. This is not a regression
however.

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/clk/imx/clk-scu.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/imx/clk-scu.c b/drivers/clk/imx/clk-scu.c
index 0d034e206c6b..7622890d1124 100644
--- a/drivers/clk/imx/clk-scu.c
+++ b/drivers/clk/imx/clk-scu.c
@@ -626,6 +626,7 @@ static struct platform_driver imx_clk_scu_driver = {
 		.name = "imx-scu-clk",
 		.suppress_bind_attrs = true,
 		.pm = &imx_clk_scu_pm_ops,
+		.support_driver_override = true,
 	},
 	.probe = imx_clk_scu_probe,
 };
-- 
2.47.3

