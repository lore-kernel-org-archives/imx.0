Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797512169;
	b=fPUUpCDOAS7hxnUZjk8VzLYJZH5KkcsMLFstWh4QWEXh1R0Kib9yXHMaEUcdna+4i+TX
	 JT6cKlMYWtPu/8HSjmtpPK0OJldLOfzPVCNQC/rRj+sD5iWEnJqfmcA/FQNGCzyAojm0y
	 qN5TCfmwFQZNGzJFE00H7yLX4cPwcZECDSKymJiiEbtzRJ/qS+Bs6a/NIEz/xNQzjc3yc
	 zba2iFxjJ1y8WixVCcX+mgYagpwOdto9FuJu4LwpmPVpGdrViwJvLYHAkZwkxf/CY8MWo
	 sj5VlyYGGRH/48D1RldBjBRyIY14Mn8L6/JzBuNr1QNXbGaus0d3pAknEZb7M0SWM2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=AAC7QZYROPXyukpIESYfwbKZxRQsXrBN048sWUkmc6k=;
	b=s6VaOCI8a3CssM92NSzqcyeXBIC2HGRWaW75gz3/hWA2czx9x3Z3Knr8QntoZoT8E7bG
	 z5+udEk8P6eLkzBHArFeXdysGpUTOYZ8KSJAp59fQ1nYKQbghZuG3JsBB1v+RHEck9Xsd
	 fc3F81TS+ZVnbSyChhIQ8uUP3FTnNpDjJWBiHG5IKq8sf8jagyzAmDhecB/3muIF64Jex
	 X+lKhyEvO0z6pWvf9JGe0RFkdAogBqf7G67vL/jUFCU/KGhLz7ytHR8RV9wBmiFAnjkci
	 bn3YTBiZ8mg9zsX5LDe1C3alqxDM+BxL/PPvpVpiF3xh/MmBgOM/r3YRwQGbTMcHzWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bjl0DOih;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8591D606A32D
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 12:56:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8591D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bjl0DOih
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3b00573377eso5561501fa.1
        for <imx@lists.linux.dev>; Thu, 17 Dec 2026 04:56:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797512168; cv=none;
        d=google.com; s=arc-20260327;
        b=cZWksBVndEu7nXtFL/yyUf0pplWmSNycL3kQ7sk9vx/LcLcJbXIgbnyA/JTOY4+Jlt
         DoquaAmrHC7RwX2cgGdTcYSItQlBUyOoNO6HZz6cNjzqNq1ZrrepQnd3xV11b5rj6FXO
         GSlBzF4ZW/mHy2sPjFq17V8z2wj7x1hq8N9U6T81ztWXkfy+lqhSqV/TnBDPB2U2US+x
         V4dtlNz1sQNrtthO/43oLal1gT4sS4NVbLToZ97FzzMpAKJU8NlamWmHSBhZrkRTc5bm
         2ddsYR5sGlEcLnAl0U7J90UjCQxysQ8sIxYjZVmkqe8ZOM5buSkhhQ/eYtmgBTi3f6ev
         wOGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AAC7QZYROPXyukpIESYfwbKZxRQsXrBN048sWUkmc6k=;
        fh=sNfrZkD051U6zTbOq7PwcHUUqcDDVLXDixI5J7AB7UQ=;
        b=VXrC3x9vCCzEd6kBiyqgi3ijnIxzD8sRhXM5oi7kWb6tC6mviGrwSQYCY4ukyJ6XiM
         sETVWBeeEuuLWvBkjdF3932BOMRScaXnM0ImyL1bI924ul5ltOB6IiFkeaqAlEjhUbLO
         CMc5UCD31Sp9OFpYRksl63yi47gwc7P9oycYMJI44wtuVqqst3/sPM7i8zpmI0xbmktQ
         pdJEc7i+rRN1+C7b4eVMDFjaPCOj8mmxPYnFqJ53uyFJXfWIYpCY04mWOOVeF30/FkcG
         3s805FJE7GuqhNyTSo7uIKXu7+i5aHu5EQSE5ZGZkpVIwU3w5Z00mo/EcmeDXg09cAKR
         04Og==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797512168; x=1798116968; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AAC7QZYROPXyukpIESYfwbKZxRQsXrBN048sWUkmc6k=;
        b=bjl0DOihmNUmClkizket99rcHS1qqQN8Bhb6QM/TZfmkoskNS86VPTK0CH4MvsQC3c
         3vjVQDqopYY0O/7mrlOJuXx0gOB9/ZBSdrmCW4sAZxchoh7f7oalxchSI9kPSvLJ9ja3
         4KX603RJESNpD0PR0iHzTsS/6h7BOAR89ozlElmaHV8y/jT0ymPzJ/w3OL5OLuUEjIKI
         GRptfNk7wwfUmx0wGIh56tgN4UlmyresmPn7GROyk1defnMGCEggySYmYp/yuElw8caF
         oqzo9001oRfz9k7OL5KgzXOWFqwm0xa5r8aI7Lu03RBauOHRY2H9UYef48YrAL+9vhvP
         w97Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512168; x=1798116968;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AAC7QZYROPXyukpIESYfwbKZxRQsXrBN048sWUkmc6k=;
        b=I7QdCNDPQt6HmR8R2/QFUslPcAw79t6R+/Va/+NSdBYSgcW2y3KLkQwTiklLqZ53Wv
         4n8k5qnryPsSxyXiC158VyghkFbld0E5dxhy8fh2+zh5Q6o6AmAqLM5cSMiyEZalJx6O
         nbLJHfbdZgCIzhH9ufdl/Onuy+JOHw/EVOIEXtm/5U2qLKLVr8RZV6KsrvgedL+6ZjNj
         eYDbt7oNBrqammZuo4LyHfT16CnsK1T6JKuWNpqRBT92iB+YzJm7t2OPMqTm9w/H0kEM
         Y/Wj77m+MWol2AAGJYT9QiMVW4lMoNwGCXoo/GLlQAD3LfVLtxqKk4sAEnwROpaDK+FY
         Jbpg==
X-Forwarded-Encrypted: i=1; AL+hErHHHjy/QCmjLc1d01zPlgJUjprVsKHS0/vtZwk0ccgmEGbjV+Ylyb6vH6+Uc7KPNCFXPcs=@lists.linux.dev
X-Gm-Message-State: AB4q+uFbCqxYlAknpQtB4tR9QS6VP/XSQMUjAikug6RgXGCYuLAqQSi2
	tTqExmtDeIgpwsppcsl1OHsE71fevEFQz1UP9dqNmQoLXhFNImZFYwc3cuN+aVhpS3GFlYpeN9q
	uVjXAoWAbit60JryOdh4kLFXo8wZy/PKX3CZW
X-Gm-Gg: AZFdTZd68P0pnpgyn/Xw2ZNzJ5E2jJRcyH+O3rDDCmzKzrjubpiaP/JGfv7PjvPNCDh
	qE40M88/pbtq2U9ouZJ0//NLgez0vaS8mZWsFwfSBaHxWQukFhlTZFLGurZQAGI2JLUicHlFlSl
	lUisbkxPjmxepYVtIt17DocpuLrpCO6KB0IU5sz/B/H6f24G0y6A+t6fwkLkVlZjrO4fuA7aWJH
	2eMwI5guV/456UKlP1XfjZBx5RcUIT9YX4foIi9ukNQVqAkC/Uxn42VpYTtH3UYecbXZo5DJ+tw
	tncwdYfXc35tQtdPzv/hFoIkB/QpX+b6R25rWdWPygRSvwnT2FJTuoL7eIMLaoWQ/DxYeKXvkA0
	wfzwJQNniZeemDzZGChxDMaCkjfDlqQEvCMHbK0tJ6t/Ql2ItG4zn+7U2/6qBJ2x5tKDtdnRJYW
	unFJ6qhN7ega2PWy7BUkefDAc9lg1h9SeLhUZHrCAk44KOisk=
X-Received: by 2002:a05:651c:2546:20b0:3ae:6f2b:6caa with SMTP id
 38308e7fff4ca-3bba5b02ce1mr3542291fa.11.1797512167582; Thu, 17 Dec 2026
 04:56:07 -0800 (PST)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <cover.1797508448.git.stefano.r@variscite.com> <d4259da750721574b9b0996a0fcafd5be8bc80fb.1797508448.git.stefano.r@variscite.com>
In-Reply-To: <d4259da750721574b9b0996a0fcafd5be8bc80fb.1797508448.git.stefano.r@variscite.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Thu, 17 Dec 2026 09:55:56 -0300
X-Gm-Features: Aa3M54q1j3MA0yApAKKU03xTAeU0IuwqXqRelVgACOYIc7MXp4quI89XAMq9ESs
Message-ID: <CAOMZO5ACcjg67RScwkk4DCvG6mG79zhaEn8V4TCObcU5oCTMoA@mail.gmail.com>
Subject: Re: [PATCH v7 16/19] ARM: dts: imx6ul: Update Ethernet PHY reset
 timing on Concerto
To: Stefano Radaelli <stefano.radaelli21@gmail.com>
Cc: Frank Li <Frank.Li@nxp.com>, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, pierluigi.p@variscite.com, 
	Stefano Radaelli <stefano.r@variscite.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Daniel Baluta <daniel.baluta@nxp.com>, Joseph Guo <qijian.guo@nxp.com>, 
	Francesco Dolcini <francesco.dolcini@toradex.com>, 
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>, Benjamin Hahn <B.Hahn@phytec.de>, 
	Mehmet Fide <mehmet.fide@screeningeagle.com>, 
	Markus Niebel <Markus.Niebel@ew.tq-group.com>, Leonardo Costa <leonardo.costa@toradex.com>, 
	Antoine Gouby <antoine.gouby@toradex.com>, Hugo Villeneuve <hvilleneuve@dimonoff.com>, 
	Marek Vasut <marex@nabladev.com>, Qiu Guochang <guochang.qiu@cn.bosch.com>, 
	Shawn Guo <shawnguo@kernel.org>, Antonin Godard <antonin.godard@bootlin.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Stefano,

On Thu, Dec 17, 2026 at 9:51=E2=80=AFAM Stefano Radaelli
<stefano.radaelli21@gmail.com> wrote:
>
> From: Stefano Radaelli <stefano.r@variscite.com>
>
> The Concerto boards hold both PHYs in reset for 100 ms and access
> them as soon as reset is released. Use the timing validated by
> Variscite for both PHYs: assert reset for 10 ms and wait 100 ms

Instead of saying " Use the timing validated by Variscite", a stronger
justification would be to add the reset timing requirements stated in
the Ethernet PHY datasheet.
