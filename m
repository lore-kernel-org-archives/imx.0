Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796535913;
	b=eqyoQ6rsyiEuLo5zcFrm9j5wOIM9IZ9poQ3rTHs9gHNqn3JkC5/TgoE1GXRMGpynjj2M
	 UCbQnFjyp4D3vWOYh6JTOYxkDiWWElUiMIdi8WjYTzDURhM+bj/oXf6GIxULouackmqkZ
	 szrebGnhBmyRMtZ1nBC5n0BBEoFlaG2juVQ1aAdXBc/THoku8zcLIevG8hRRggOBJKca8
	 C6HeLq4ncP5kBNW/qcodx2/uYPWJgQ9uMAGjevc1csD/BO7jUa4vxdMUnkHWwKgrQtVHi
	 bllLv+dYiwu6txU5VbKSA/ZMTrQPOANAt+QNKg/Iuz2AH4nwVqvix+BgZppvDrcIvGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796535913;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MTobsMFQt9KxmOfK9IIh3kcDkLFzw/1z+gkLR6cSWl8=;
	b=kNcC/q+eU1Wnxlpbfs4K2szgtTr9vfJWtgJ4IFtBx6bxZnj5oRHI7oYJ0vuEyGLA1hqB
	 2YcjEFOP29wUiu1fZHYU6Mgbn+Jh3bffZh1s7m9fwJyO6Wehc7/sfMCRed2C+lElu6qzc
	 3aTXlHlBR8TUq+beOWgwbyVGiUuk9+C1JXDA2CDv25s4ds5jrUge9ahZcl/HpZdX7U5u6
	 DlEQLNw4qQ2+LcYJq9yYr/NyYnRPY41SvuxZsSkJOXo1jPZG6Ks2YCUQhuDblYyIxVIpL
	 ifbTimrfr2qi3PrUPDnRiUFOndwq7M2si2gBRD/BqvDIMWvZ0LtFFLS88VTRF2kjKrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hLSbfK9a;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22FDC606A31F
	for <imx@lists.linux.dev>; Sun,  6 Dec 2026 05:45:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22FDC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hLSbfK9a
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b589050416so2345985c88.0
        for <imx@lists.linux.dev>; Sat, 05 Dec 2026 21:45:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796535912; x=1797140712; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MTobsMFQt9KxmOfK9IIh3kcDkLFzw/1z+gkLR6cSWl8=;
        b=hLSbfK9aUF4ltX/OTD2hImmKBgdZ0tM5YOUu567JV65saWhUMgyzHU0eG38y3osvsc
         P5GQrKI60FPZmoNtAY3vrmzQxpKNaCo/Rg9BdGpIu7SCeFBXBc+iSZOtJJ1ogCjsxzNb
         DPEWEw6YaS1hCbRWwGV3lmY82hCBTbJ0n5oq6dyMoJqMH7Vc0U2144lO7Mll0rRgNqMc
         ZR0v0jofdu/fpk33cdDmuHnHJXn1zJDRySUviqCr84yqqZxLZicc9opyQHYhN/sPVMct
         sP5b0xk7iti6TjXXHdCDqk2/NVrqD7kk7DE8WJjnCOnIe3HzhEyOEDFlsRysyhP/uXRh
         FNFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796535912; x=1797140712;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MTobsMFQt9KxmOfK9IIh3kcDkLFzw/1z+gkLR6cSWl8=;
        b=UN9XSufJkIQyOve/4FTeNjPIyqsciwOO3zORO17cCx8MP2HZH2hNF/MlqroWU2o8Fe
         tjcG6EZheF6bMoi6k17B+ib6AzwJLl6kLn+wmn9VgryYs0O5NGdqTkMHiwzo/sAv7Gyu
         dZ1xKivYmCs7MrX7nyI9ZqoRMPHqso3+ekHVxFAVF4m8Hrwg43COIQ7gWeHpt5OH+PBh
         hSgs4bvvxidEWzK4R7otwsQ8RB85acyAndO9mIa0FrmIeka2m/5KMztQaSDq56x1gFPo
         u5QN6It7zIL+mN4lz9qVEQttcMxBmk8nFuLYq1wBPXxsUJcvtYCX7Y2BBW7rAlwgfCPr
         Y48w==
X-Forwarded-Encrypted: i=1; AL+hErFMrr/nXIFZuL+kdlBi/3rH2UmZ0VdTqBOSWYfgQLtcwrcgIpKtDICwYiFX/4yiA1eH+bE=@lists.linux.dev
X-Gm-Message-State: APuU4Z8ZYFqO+/MSx83rYTU66GFQfkqkKJLchDBZUNTB/qAHSx+su64h
	pfdAZggFMWm1IIZMHKSi/DdES9EAPjqvvhe0XsUhM2PCK5eWqUyfL2RC
X-Gm-Gg: AZFdTZcssP07LIIMfHF3ncnsYvNgMhYSuiv+vMcWpxfUW2lgCTZWdLqHZCePoGdfc+7
	JJx5B6XqYTYn3kgFDejMJZQtF/KLcSdsojYWNBXMDB/LvapJxTrUIRmvRQ4zsysTMZFSELaCH6m
	ViZsRUOfa6lzjpaKQxQGmz/XNt/jprEg/9zzagYZsM0Fmxf2WJ9iSNGhKvXOh/E+qGtFS3XRCyj
	Kp0S7q2H8Wlqci6WOODW9bYfGeDnyJWOcWHkES+Z0Z4bguPIdZ/JCMVH0gBuLVIe3G70Z7M4XZc
	+QMCz9Ie++RaHDh11Qpc2KSEO32O6+avfKnlXFHX2eq+ISXIL/17j7QSGxnSolzFbSzXKzo0+tM
	7yubNogBN0p5F6kW5hAPV3NT65BK8vF4WEZxo4Zt+teFwr35dIPolwTtXma5Z2f70vbCqHt2aWF
	1hsChn5yeCjer7NqbMQXN5Ew9oIkdPQyKZT7/rav4r+gjM98eHdiO754CCQ1rIy/W3J8FLUmjax
	2QpMyDu+RZckWQbvFb8mVVYB2OLEVS1URzL2rO8AhTA6P9jeON6k/KTbfcORIvwHTlUywkQn6mM
	cSQ6xhFc1tIJ+NV0ZYjyU5QXlSUmFmr3+RES1yx6/xzuB+Qy5iTwEx/iI877oG4CHwo=
X-Received: by 2002:a05:7022:e80d:b0:1b2:41af:c21c with SMTP id a92af1059eb24-1b5d711b4d7mr8911924c88.39.1796535912267;
        Sat, 05 Dec 2026 21:45:12 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6480265sm23377865c88.14.2026.12.05.21.45.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:45:11 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>,
	Richard Genoud <richard.genoud@bootlin.com>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	imx@lists.linux.dev
Subject: Re: [PATCH 0/4] tty: fix a stack overread and missing locking in serial drivers
Date: Sat,  5 Dec 2026 21:44:53 -0800
Message-Id: <20261206054454.2995902-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <2026120538-morbidly-rocket-6fc9@gregkh>
References: <20261205063536.2519566-1-praneethb2002@gmail.com> <2026120538-morbidly-rocket-6fc9@gregkh>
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

On Sat, Dec 05, 2026 at 09:21:55PM +0900, Greg Kroah-Hartman wrote:
> Your tool needs a lot of work, please be more careful.  I'm dropping all
> of these...

Understood. Please do not apply any patch of this series. The same goes
for "powerpc/pseries/hvconsole: Do not read past count in
hvc_put_chars()", which I sent today to replace patch 1.

I will be more careful, and start again with one patch that is tested
on real hardware.
