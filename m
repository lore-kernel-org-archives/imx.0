Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498403;
	b=vi7uiJaTgqPP7DuKcjBJO+lCuCgX5N/FxV3Fs8NgE+wYppuDGm0/MVwl2uHkNJGVtCO/
	 bSegcUw6+oVHoqDiwGCK0jNeZK4pVRJo2M8EAbDpIioinVkjPPcnPtJK7TCLCAoTJfGLl
	 rh05PINe7t9ZDt76oiamQbVO/456W8g8sfuVO06mzXSkVViFNQwQdI/uKIBxdkReIo7CJ
	 cmWCLIdJC2d/U2FPD/QshtsDkr3kfqWvogEwTmq3IojO7kH3oH81XfUKsZuEia+x2VNrT
	 Zu+YA+6Wldq248rNa5GamloUsLsma8Erup9y6Kl0dlQ6B8PM3UHJsCODgH6JVcE8Fng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=puCsvY6a+n/rBIwNZKHSGOB0BjHaNBARHhR2kQQUVKE=;
	b=yUVYxbQDsNBngcBk+6ZKrqsybUm61/ITJVNHBeUlWyXyq7jHRZrFGtqs9Xt3ZdPMy40T
	 SA073hcUUNB6h/EvEGrU/LyjQP8UJULWqTlb9eLWQFIqCyZ1W5cW/oiAIqWf4aA/GzYlH
	 CFpDhuNCH+soNYXZi7OhXQZhZH8OB0XAmPG6N4BFcKL2tJ4/aHKBG+7e1XUbgRSqO5VJa
	 3lJ2HVavy/hy05DHR3/ruCIeEtsf9SMWNBe3Vb7DPuw4QsBo3GoGcyeuuFHjU3zcawQO9
	 h80br7DQQ9RzYCXmej+4Blc/Ys07Y00iZBcyC47O12vA2OtM1iTK+1TANeseftv7P2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yKxJNhT6;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7B6C606A69A
	for <imx@lists.linux.dev>; Mon, 28 Dec 2026 22:53:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7B6C606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yKxJNhT6
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b589050416so3906211c88.0
        for <imx@lists.linux.dev>; Mon, 28 Dec 2026 14:53:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798498402; x=1799103202; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=puCsvY6a+n/rBIwNZKHSGOB0BjHaNBARHhR2kQQUVKE=;
        b=yKxJNhT6hgBH5nRf+IEDkMwZoUuWF5CNh8U8Hf/5YLCiuY4leS5PHK9diwLFtgoYPv
         mt+ZeAidS5AxJtBGaBeHoQ5BjZosqlOmhXx72zbBJ24/OQcdqIBU4JXy0MrP4rqash1R
         ppOW84rqbdXwt++OTz03oqBmRYM4qRTwi2hMDYJITKwl0zmBdpTZl9d9cjeeY31k3mCa
         0a7cwbMPvCvT+uNoqobnrmogMelkletW/GOZgLNr8osPBW4i4wyD/Rgb+XmnJt5+43lH
         s+ShHWLX7C8jzBooVUUlTD2PC5hm+QTKeBQ1Gt9sp8BDlSgJCmDYui/yxIKY7mJGcYOM
         uvSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798498402; x=1799103202;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=puCsvY6a+n/rBIwNZKHSGOB0BjHaNBARHhR2kQQUVKE=;
        b=qk7JMRiJKJ5C1nUaw/lZzdf7MGgeXMb/wBE9GYvBKB/6GJV7lU9D6OLNteHKYPx2+1
         xNE/vsOBIF7E5o7o7uCcj4u+nkdyi60EKUJXg81toabkBWc+jWrw66GeODEGx8+2nWJ3
         PQ9hHVRvDgPcNBXqHFZGvpJC0HsySBJI40HzcyEi7+MqJSPJr48dFSEFEbirhe2V929W
         2FJWpVfHayf/j+vIwa8OLSlRjwiK7GMP5/M8ViiduGMY3yVVyjZ41eBv7igGRmMae+cV
         yinq91YKnd4Tk05I/DtRZDhDcY5zOIbYD/0qwsBSyUyMZHjLUbs/ieBiLKfMUJgadVnQ
         1akA==
X-Forwarded-Encrypted: i=1; AL+hErEc6CAeRxCGM6atSLDN4ZBWMmVSOSExjB0dyCTCn8Xg26BGoHkIHkwoVFwyuCfRxyQoKfw=@lists.linux.dev
X-Gm-Message-State: AB4q+uHIv0aNdKQSjLhUkqAMJPEB0O6ucIV00SUpO6L2VLE2hspU/8Gj
	EBFSBHeGa6Kgiw4m8qffFM2Pd3NpiLoyEEeSf1WWRP8Ydimw/LR2wYOG
X-Gm-Gg: AZFdTZc25zsKLGQ+Sg3GG6fgHzwXxLs2PjHUjoWgcgf3D0T5evT9CcQKQGYWa4h5aca
	VOqXCfoapgEnNUjotnmsUbbIB+UCgMAGcdD6hqapNtO98IxFlADGNEKa3xUFp7kq6ktC5eAXdRx
	IkkU4C3IXJ4hx2ypkP1sEDyzsM6CjjxfpFXM5muQumbvOzZon3tjN/Zf0gXVLD/67ux1Lv6hYD9
	ToxmFbh0FSGYkesFMbM1YajDyMbbBRmr+JRN4R5i9ZLtASf1BO3GsrsHzI7m2oqp7HSNMDxex76
	eZqVX3XjSnRbAJYKneN5b/0qL74hGgty++MD7fa936pqdJnsJ2Xd+ZS81IwWkz1MKZCPk7IMLXn
	nZ8RS3j16GzfFuW/Cbn8QYJpcFaZw5mO4eI9x10bOckYQZWJxtPx5dgpFHcZKipjS6Wn3gPxEvs
	Dv7FyfGhh5GEHKs2KfIK7c3odwUxTUSgalzjjXdQ+jKr4VTXZR9r9r2tjx5ZActbgDVlsjcWFC2
	R365ClG5YQbGFjZ0qD7IW5wlvl9yO7q3/H+dIm/+aF8BxeTTCJyJrzVgmZ2Vm8pvHwmvgebomwL
	wZ9VNp55wivXiCuLwop7jGRPYDkSncFLz90FcsPLnvzcAQVx5p6bpZhAmAxPENXTAAegLD/kTtl
	8pB5/gMreMaTAWad8iRuCCaesjiSbrgkr81nHM3mOOxGXMFGmA9iQriO3r6UVxqwArVqQSiZ2L5
	hg
X-Received: by 2002:a05:701a:8155:20b0:1b7:7abc:76f9 with SMTP id a92af1059eb24-1c9b6b6c45cmr20033720c88.12.1798498401709;
        Mon, 28 Dec 2026 14:53:21 -0800 (PST)
Received: from localhost.localdomain ([177.37.182.76])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm85607251c88.7.2026.12.28.14.53.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:53:21 -0800 (PST)
From: =?UTF-8?q?Paulo=20Jos=C3=A9=20Rolim=20Braga=20Filho?= <paulojjj@gmail.com>
To: Brian Masney <bmasney@redhat.com>,
	Ulf Hansson <ulfh@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Georgi Djakov <djakov@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Russell King <linux@armlinux.org.uk>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Artur =?utf-8?q?=C5=9Awigo=C5=84?= <a.swigon@samsung.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Hans de Goede <johannes.goede@oss.qualcomm.com>,
	Maxime Ripard <mripard@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>
Cc: linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-clk@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	Alexandre Mergnat <amergnat@baylibre.com>,
	Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Xuyang Dong <dongxuyang@eswincomputing.com>,
	linux-sunxi@lists.linux.dev
Subject: Re: [PATCH v4 1/9] clk: implement sync_state support
Date: Mon, 28 Dec 2026 19:53:08 -0300
Message-ID: <20261228225308.14967-1-paulojjj@gmail.com>
X-Mailer: git-send-email 2.54.1
In-Reply-To: <20261206-clk-sync-state-v4-1-5990a685ecc6@redhat.com>
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com> <20261206-clk-sync-state-v4-1-5990a685ecc6@redhat.com>
Content-Type: text/plain; charset="utf-8"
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

Hi Brian,

On Sun, 06 Dec 2026 20:49:34 -0500, Brian Masney wrote:
> - The sync_state callback will be invoked for each clk provider once all
>   consumers have probed.

Thank you for this series. It fixes a boot hang that I can force on my
Radxa Cubie A7Z (Allwinner A733, sunxi-ng clock driver).

earlycon does not hold the clock of its UART. If the UART driver has not
probed when the unused clocks are disabled, that clock goes off while
earlycon is still printing, and the board hangs. To force this, I kept
8250_dw from probing with initcall_blacklist=dw8250_platform_driver_init
and booted with "earlycon keep_bootcon":

  without the series:                      hangs (1 boot)
  without the series, clk_ignore_unused:   boots (1 boot)
  with the series:                         boots (3 boots)

With the series, the clocks of the main clock controller are kept, as
the log shows:

  sun60i-a733-ccu 2002000.clock-controller: sync_state() pending due to 2500000.serial

In a normal boot, one clk_summary capture of each kernel shows the same
hardware state with and without the series, so I saw no unused clock
left on by it. The only differences are mmc0, bus-mmc0 and their parent
ahb-store, which go on and off at run time with the SD card.

The kernel is v7.4 plus Allwinner patches from the lists (the A733 clock
driver among them, now in mainline) and local ones, one of which adds
the CPU PLL clocks to the clock code. Both kernels have the same patches
and configuration, apart from this series. CONFIG_INTERCONNECT is off,
and I did not check the power domain part beyond booting.

The whole series was applied, but this tag is only for the clock path:
patch 1 here, and also patches 4 and 5 if you want to add it there.

Tested-by: Paulo José Rolim Braga Filho <paulojjj@gmail.com> # Radxa Cubie A7Z

Best regards,
Paulo
