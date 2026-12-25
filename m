Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798201634;
	b=z0MWoYe7Q8QtDnHmvwa2GT39sy4xP5ZmewzU3AL25vkryjzRZclaEVDuX8gUAknKEU8J
	 jdYfgiLnb9Zbz2bFLtIsl+Wm57OlgAs8LcEgvc+9bX/YzN4QYmVeTX5xKjV3QJcnyfmpo
	 b+wyvU3nkOVsAmggojNmbWV2WEbcGvb4Bf2XO+nCQug/1iSMxxUpTV+U9c+TaeJrOuSSM
	 Bd+iXuhpcIY9210bn7/V0WsusQdkTBFszYHoFJEi/BDTzacmdSdZSezMlzHSxLJj8UrOj
	 rGQ0Hz+JieNj7CEaB20LHdDWUwljxTSCjxlLCfuABIdCQro4zZl2LEzDa1JcAooYw7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798201634;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eAqAQioh2HYbv+C930GhON7uFGueaik42R3Yund78M4=;
	b=ptFk7hRwPKmtXZLn+ODu2x/WzYQdeSJ/zOihtbYjmg5A1ep9QZIkph2uAmgaAgDK3n2x
	 nJPHognFwTn48eWofBV07ulhvKVuLSLo0tdsKoNZELlwF009K6OkdmgmGk4Euaopg/2El
	 Ycq3DCfxXo8b+OLQoXZpqmgYD096agq78GXbQTCwmxmuvhQinGkcjWIhCWsPK8vF/UBxu
	 N2FS3RqzVyKnpbVE3ZqXTsxUw7zH/9XL16GvArgyZHK7PPvQwu3os0L7HBddkaAtCZ2xR
	 v7CaqylGFHn8V0hrspopDQO7kJFsToFefNaFQsNvE6STg1dtjko7V0V0t1wB7MpBF+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Qf/smURc";
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3EC4606A327
	for <imx@lists.linux.dev>; Fri, 25 Dec 2026 12:27:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3EC4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qf/smURc
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f15bc78cabso196192f8f.2
        for <imx@lists.linux.dev>; Fri, 25 Dec 2026 04:27:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798201632; x=1798806432; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eAqAQioh2HYbv+C930GhON7uFGueaik42R3Yund78M4=;
        b=Qf/smURcoZ2btJ11Mv5qMzpDyKKiWzgtQ1a6w4DVeGow7gnQXFV0bvSsL+tmh+rErG
         Nl5dcCzkKVjjFByJ4X2hXjMsweSV5y0pcLdiV67diqWoFbYA9re/+hO1fbYXqJrajyE4
         ynKwzLGJMAfcxkxFh2q8TiZgIwplXGU8xfMQB4OBSrqZ+tV2YROolk8Ol7nDBv3gr7N5
         kbHREnvKomMg9CsBJB3R66yHKkn4a2HvW/cy2heVpD4NI9XPvSvrh8L9GpsTNRq2htnm
         abn0k3JSgmT1BLk17jfZWXJEMRYsj+y0dD+j0qRJKA7ssE51JdAv9O7GpjObuey++T5p
         xu1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798201632; x=1798806432;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eAqAQioh2HYbv+C930GhON7uFGueaik42R3Yund78M4=;
        b=XzC0Pm889INIKf7/fXW9Y04xyTZvTiNBiITm2hSEb2mIGY57hUt55qPl76nQKZakuh
         3vzkrfvv0je6P27k0ns4KsW17xaV+m4ZexiAZqfPtFxEoNafWSUv53It5HqxgYhPeDfH
         TJcFu/Crk36WLB24TuelONt7m/G2BV4Qj8rTaLTfYlbzrgeJMayj9ionR4canbCXTp/m
         bYhatviKVwtkFM9KeJsh4/Z5TlJvzHSz53AU7q8Qp94guf5AW9LrliijTSV/mnDlCHJh
         dmi1p06cgGlzBpW4UpgHq6e+kjb37Hf9NX95pBfnprs8b9SsMXs5cxy4SBNl8Dj5FX5r
         qOQw==
X-Forwarded-Encrypted: i=1; AL+hErHNIV+ag2K9H2cYGDNB9ZYeXLNfNMeWZg95LbWdfttKlKXG0t4AYe6FLeGPGgWhbwejQoc=@lists.linux.dev
X-Gm-Message-State: AB4q+uEqLPtLoeGNuItlLlMEOOerbftOwVBT/WJz53YlJyHcsevnnhfI
	RdCyr4mG5jPJ+4zkD1HEHlPqP/YOswV/fRzWq5TFnKFz+tbloT8Zuxtp
X-Gm-Gg: AZFdTZceIstepaZpkeCyUBtOedWOXFdk3vl7ndeue6KzwUSR94EQDdlCNqN8wcuBKms
	LLbJAIwlTmNd6qw0DcrcPs2rNMr9zl8OZxSgl0fcuepvjNS23Hn5y4Xvs65H5kjNBYWpXVWDWuo
	Mm/xiq/Z893SqzUkaMwAgyKYi8PBPnnW+Fi/goMP4bVtyXjDBB3Boi8MaKCCSTsWhy0ZMbDJG4m
	i3Ah/RE5vUDucBBn9LH+B6RSkilZF008fpHdz7TuAgx9Q4q9ljknn1ajSngBI832AHRILQdue/Q
	CFIgNRidKfcTUzlqo+knjci7T6nG0zUr6mIyDP9QXu6i5U3xOS10RmKKkJSxJX5VNDbGKAdlZU+
	4KS04yCD5hkyjm6vErg7/MwV6jZ2CLUNcBRvVxrHeVd4LsHAdhew3MmMPQXmKEpH+Qg6FGUSGGS
	u0JQMu60TYevAnTZX3v+LGqiJE6STDKvnW3hYdBtFpMLgnaKBhjF15h1fD5lQC8oM+Oapcv/Ab0
	2Zh7+41v2eh4JH51gF6xev6+87kkRdYGx+C/jTTnT97QdC1w3zscHGgpnG/xuQ1jg3AlsXceeYn
	FGMqVA+RjO1DP/xe20RK1wEmd42IBJPrJjoeJArKFrs/Pctn271CxEoL
X-Received: by 2002:a05:6000:2c05:b0:4ec:ba9e:bce4 with SMTP id ffacd0b85a97d-4f005e129b4mr20404934f8f.14.1798201632145;
        Fri, 25 Dec 2026 04:27:12 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm16115543f8f.29.2026.12.25.04.27.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 04:27:11 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH v7 1/2] i2c: imx: end a transfer under the lock of the interrupt handler
Date: Fri, 25 Dec 2026 13:27:10 +0100
Message-ID: <20261225122710.1360276-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <sashiko-outbox-288174@kernel.org>
References: <20261225104133.1249134-1-mehmet.fide@gmail.com> <20261225104133.1249134-2-mehmet.fide@gmail.com> <sashiko-outbox-288174@kernel.org>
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

> Does this Fixes: tag point to the commit that introduced the race?

No. v8 names aa11e38ce6fe ("i2c: iMX/MXC support").

> Does leaving I2CR_IIEN enabled in i2c_imx_end_xfer() race with disabling
> the controller at the end of i2c_imx_stop()?

Yes, the controller is disabled there anyway. v8 clears I2CR_IIEN in
i2c_imx_end_xfer() and corrects the comment.

Mehmet
