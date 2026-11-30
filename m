Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796043463;
	b=ZUcigeVxew+9Tj3EOwikWhzxMzQZqMJ/U+QcN7RPnq0o8qb+dwXGt73JJpRRcQTnILP+
	 wuhozHrTLNDzVzm04jIww+V8WVn7WaXQuvG6mFt/FBYfo4vXWhYLbV5f8zAxI1+YV7zMp
	 6f+OzCp135sHLflpJE7E3YTSvUPSfT1338AlXRU7rZgu67P+03urchJTaWKyZiJ4VoXc1
	 d/F2zYnVvM09mwqJlRAs7cckL54C1SPpO+8I9RLYgLoOfainNp+nMRVge899hbDKz+XAE
	 EkDxG4GAqDvPd1TGe0zZROOkk/oD1lTPDyZNkzMYs6tekhr/D4XKbSlQ1v/11V5LNXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=YJg9F6H2ay73Udff2CQwnSh3MRlBU9xqcOvKh4zq5eY=;
	b=RCVyFa20XkC243aGRXk3AB6rUn5XlBB+UfNmjK2nQR09N+VDfetlhm5hQZ+z+H9nXxjh
	 Rzm/f9XRkjE6AtWDm60MPUUPR1yj6QiFoJdhxlvEiOG+9x5xHny7AiOtmI2f2fQ5kADe5
	 D1T5WAFrYCw+UrRfRNYszpgZEzGo8CcVnaDGU/0lMuYwfTcG2daMvrss34vUDMawCaIv6
	 V64FVIrjqHIbC3MG7bqdFdkqsUFTm0tQVyaicbIaUJdY/ilFK5oCocPrfpU+/o1Pfv/fU
	 jYBF5j7/yg7DsIsqLrgXPNQVfUF+lXKSqckKZhUgvjaO8Dy61DRCkeldOpV9+F4aRFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=thegoodpenguin.co.uk;
	spf=pass smtp.mailfrom=thegoodpenguin.co.uk;
	dkim=pass header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=JHxVPTwd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCF7F606A32D
	for <imx@lists.linux.dev>; Mon, 30 Nov 2026 12:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCF7F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=JHxVPTwd
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-9212a5a66f8so85578646d6.2
        for <imx@lists.linux.dev>; Mon, 30 Nov 2026 04:57:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796043462; cv=none;
        d=google.com; s=arc-20260327;
        b=SAy7WmrA7WoCjuGFPMHcO1VzmLmTnqT1qQi3+g8wN2z2ajq5qVm4L6BOAkPq8YrZ/T
         JlDbCxNyDjZGJjn84lNqDnYBETcxItO+dx3izvWl2ae4GWTyYUKb4ukAALV3BqyvGAAE
         gQB0VFDOG17J4OC/xXuVw+h48SC750qdaYnqwTXcGFgftblXQtIcAdH9NFHhOD5q5r3I
         76VRj9ITnln92EKFiDBXlSoUvId1aO9BRr++wDgs8X2UtRnT5EW9RZkmlaaWNi52/mgD
         5TmGBQJYT5SbHTD/S5isQx+5mp6f800S2VlhLf/kbHobwkJN/a2v6M9GHBN/jQo5OSIf
         kEvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=YJg9F6H2ay73Udff2CQwnSh3MRlBU9xqcOvKh4zq5eY=;
        fh=Nfka+jpMaOFHIIMJVsr3xpNZynh2A1eIhuoL+lMrud4=;
        b=loeNcr6kvKzitn5u4hhHLaeWIcXknQLHZkuFJK/ByzGfw7nGsbVpJzunpFvsaI+rF+
         2KfMqcCGcXOiRIPVM2ougrvcmyOUl3B2gZgTEEt3K0U3Hzwxh9Rt21wMxzq4/6dWj+Zi
         aRoh5vTMgl9gk+nGJOfFlRzNVPNbEjcySWoNFP0t0ZVyoCv8hSJhZWDmrCh0wMUSUHxA
         OFzGIJ32rFbN7snDpcUe2oH8LdpRUNMmOHPnYpcz5z7ylEWAiDKP2kGfJH5qtDcGYQVD
         jz6hZ9g1Biz8xDAhgMYBC99hIaoCjtZqoh5yX2/tazEPwrTadcwcR1iZeOej1ZeZIIkG
         L2MA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thegoodpenguin-co-uk.20260707.gappssmtp.com; s=20260707; t=1796043462; x=1796648262; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YJg9F6H2ay73Udff2CQwnSh3MRlBU9xqcOvKh4zq5eY=;
        b=JHxVPTwdz+7VtBTxG6EJFn/X04IUxXvdOqAP4ymsgPdNxLpdlduGfdOElrjHrWTBo5
         kgYE84cyCAHxp+cU1OjnzTM5v0FkBa5zdi4h3ZoGlRG8uUxV+oCokt3u4m700wlihYyt
         KjhVQR4IEUU65Gv5x22vZQGLZpfcV/LLXUsBhnIvyPWWF3L4XszY5hnsaiXThPE9Cyds
         5nFsiGJWyZv+3UrLD+b4PVDoZo7ik/JOFN7XCK8VjB7eaqdsRaICbVyHWb8xvFY/M/xE
         lpKZQFMxN+PkRUyO5NBQ4BTvgRTfmWDB4RYWStfBo+vvS8c9f1kgL8WylkkU3zIapBwp
         dpUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043462; x=1796648262;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YJg9F6H2ay73Udff2CQwnSh3MRlBU9xqcOvKh4zq5eY=;
        b=g6ia/BcIA9UvTrvwyzTI4bozpY7d5bcJ75O3eRc527xfQDfBNOKpaqPCf1D/5Eq931
         SW9INyME7mNkodve6QBcKTPQhciWxCAIhRPTWxIMU2Bvd6KSz09H+y8JTNY9J5cAsK38
         wg05mhYGYbrLma006GuAmBflH4nhEWgEDOA4Lx6I5uyNFulmnF0FEyU5LmAVK65mbnvo
         V2gJB6B7TkG/IQGmuKoRR4tLeAZEEZ6E1CMgfXdL2FJ+fCP0eF0FgsKF1LJGKAQCtT4W
         18c4k9eIo+EzxXMYiRir89087jSxXcRKxxYEr8QXZ6z9RfcSwZtZuh/JSWcpaMUTckUk
         BrSw==
X-Forwarded-Encrypted: i=1; AL+hErE4pd3KyNmjC1d+lSPh3kSs25uCSv/ouc7P9dIKXrVdGApetvyBCsetrGRvSEgH0h7Y65o=@lists.linux.dev
X-Gm-Message-State: APuU4Z+DC5x2e54XCrNTZFPNFKShLi/Cy5/ZFpN0iCjMV+PsYfCedwbk
	rGTkij+Ezw7bVUNqsaYIbP1g4jqLEjQEncb+7pPjn0y5kqBV3qPNBy17tYfaHbVfuzkTcJt0KWe
	l8ywnOrkvaNgvLKWUedmR3qqf3mGDzIp9WNPdQr1+5w==
X-Gm-Gg: AZFdTZeFCnWJ0b1zga4nDS7YlHhvTmV5CQayzkqlEIKjr3EGGTjwU6aB5bnz9IrmDPB
	P1YkW8zTaj3fgezTyjB448taKH++84h6QV2vwyoG1jCa1tHB8MMuURpzxpkCXKJjIB/5WhY5vfx
	0HSYcYfgq0EvSjYLxWx7Yl6pP4Q+rMBblFUUYrD3UOKDGN1lqCLvzXqOqvuOS61xTYGCK+tQj7r
	YLHiR93TxLmRN4MvLDTLzq0AjDe4HzahKmlCF8xd8OqSg89Oie08F8bjqXSSGpAE34nNsgVJA1s
	nLaV9kBzmKMSLB4DfvfPrXHZD22O7OG09/3hbVF21Eet0zCKUNdH739TyJKUq32ar6QkSCR1G0o
	wYO/gb0uwQbx7RT+qyQU4xDoSuCDd0h1DXTTnF1QvTvCrFNhwu4CUauFD7u+RsWXgIINIlMbXfA
	DpmcjfNsbN5j3TUJHYEQ6x7vUZhCP9rVU=
X-Received: by 2002:a05:6214:3a83:b0:921:30d0:14c1 with SMTP id
 6a1803df08f44-92134a5d8b5mr642493416d6.28.1796043461809; Mon, 30 Nov 2026
 04:57:41 -0800 (PST)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261125-acpi-mtd-v1-0-42ad2f645bee@thegoodpenguin.co.uk>
 <20261125-acpi-mtd-v1-2-42ad2f645bee@thegoodpenguin.co.uk> <DN8E7IDQ3FMA.C1F6Q88WCQJV@kernel.org>
In-Reply-To: <DN8E7IDQ3FMA.C1F6Q88WCQJV@kernel.org>
From: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Date: Mon, 30 Nov 2026 12:57:30 +0000
X-Gm-Features: Aa3M54oukolaST3QxU3isSbw9kbduP0DGCi_etP6gp1oqynrtkV2EP5aXXJAc6M
Message-ID: <CAA6zWZL4eO4cyyi6M2eEyuqaae7EaOSiiw3RLv_rW4j-t5vJag@mail.gmail.com>
Subject: Re: [PATCH 02/10] mtd: spi-nor: Use named initializers for spi_device_id
To: Michael Walle <mwalle@kernel.org>
Cc: Miquel Raynal <miquel.raynal@bootlin.com>, Richard Weinberger <richard@nod.at>, 
	Vignesh Raghavendra <vigneshr@ti.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Takahiro Kuwano <takahiro.kuwano@infineon.com>, Vladimir Zapolskiy <vz@mleia.com>, 
	Robert Jarzmik <robert.jarzmik@free.fr>, Alexander Usyskin <alexander.usyskin@intel.com>, 
	Joern Engel <joern@lazybastard.org>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, Michal Simek <michal.simek@amd.com>, 
	Nicolas Ferre <nicolas.ferre@microchip.com>, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
	Brian Norris <computersforpeace@gmail.com>, Kamal Dasu <kamal.dasu@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	William Zhang <william.zhang@broadcom.com>, Anand Gore <anand.gore@broadcom.com>, 
	Kursad Oney <kursad.oney@broadcom.com>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>, Han Xu <han.xu@nxp.com>, 
	Paul Cercueil <paul@crapouillou.net>, Harvey Hunt <harveyhuntnexus@gmail.com>, 
	Keguang Zhang <keguang.zhang@gmail.com>, Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>, 
	Liang Yang <liang.yang@amlogic.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Manivannan Sadhasivam <mani@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Stefan Agner <stefan@agner.ch>, Lucas Stach <dev@lynxeye.de>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Linus Walleij <linusw@kernel.org>, 
	Kyungmin Park <kyungmin.park@samsung.com>, linux-mtd@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, 
	imx@lists.linux.dev, linux-mips@vger.kernel.org, 
	linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, linux-arm-msm@vger.kernel.org, 
	linux-rockchip@lists.infradead.org, linux-stm32@st-md-mailman.stormreply.com, 
	linux-sunxi@lists.linux.dev, linux-tegra@vger.kernel.org, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Content-Type: text/plain; charset="UTF-8"

> Honestly, this is old legacy code and it's not expected that there
> will be any new entries. And I'm not sure this improves readability.
> Since they don't use the data pointers, this is not really needed
> for the conversion, correct?
Yes, that's correct. This patch is not crucial to complete the task
outlined in the cover letter; it's more for completeness to align with
other arrays and can be dropped. I do think it improved readability
but I do not really care if it goes in or not.
