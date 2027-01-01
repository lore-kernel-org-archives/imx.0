Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790127;
	b=ZVIhXKdkz1P5HDiSpE29FBrWcR57gzYzRxx3QWBPDpzFy39HOFf6od+MQKoBfx7KJ0Tv
	 y8Fhm83LPotaBoS17oAm7anXIBqzyNxdxjHDlzVphsGRJlULuTHg+3KOxnzdbv7muy0Qm
	 sR7kI8xYM1CS4hV52HPN8Sw94C/UOWB8IvVOG0/jLjkdunEQxKHq5yREnSAXTGwNSNvG/
	 2NNyuuFOcEb7cgCotuJZarkk2loIp/lmC4PH+0BJCCEJ6lTNNgu2v3ux2hL3Hu8yM5roO
	 crSgyR32Dy6toaHtfoYvAKcIG0hGGMSTj3gO5N+0o4nHE/LGQYd0G/9VOpKXT9+yI4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NIBukxOebQYAlHh5/x8PRhEIosu5TprHLA9IO5jhZVM=;
	b=Xu31hO5Tswe5Hbt02hgm5GJRqYjshwadpAtK4wFVJXH0OWqMvrppqm91CrvDmkO+wgPK
	 EjIg5nxEO7RLBehH27jxVJvmwobBEPPXo2Wv/Yky6rd4yQL3kYcA24b/RFGk4uuCLr19p
	 qLCExbLX5PLzpyYORbGjFaoH1V2ldFn4hlhhfMRJorkcIIOnvsy/KsIOv6IDdNA4gVhIx
	 /yxrtlAdICQXgK0Az1m/a9VJfAzQ2bjGU2RMrWsyXDkFwgpwBNRpYXvk05QcVngsGpXbx
	 Dy1GQkBbiqev7OcfxU5N1ZZthrX0LnycaFEtJrA8s4D2pp2kdG99P09sMJgozDslneA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h3T12Y4x;
	arc=none smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADAA5606A31F
	for <imx@lists.linux.dev>; Fri,  1 Jan 2027 07:55:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADAA5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h3T12Y4x
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3c353f7919fso51356441fa.1
        for <imx@lists.linux.dev>; Thu, 31 Dec 2026 23:55:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790125; x=1799394925; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NIBukxOebQYAlHh5/x8PRhEIosu5TprHLA9IO5jhZVM=;
        b=h3T12Y4xSXaNeqXhG4BB1Snwpt5N0Te7alcl8/Ggx1NfQQ1mpDcnB0ccKhXpCnpaeW
         4Y/RfgxdJB1PurigBZ72fJLRnvwE1Cf52l1fB7zKut3cfhs8AfrOuQyW+RnIaM4IE9NN
         MHBMt73NAc35jBymkqhJfuH3UrJWqtvWJDki32KE+ORGFd2wbcEeMIYF7auZMCgFDfU1
         C6dUEjZN0yI7uRRiEsy1doWt5yCejLfSf9ilOoJzOUHpO845tNTZVmYEPJ5XutE8qPX2
         cm9eqhf1ksPT4FBImSkZNdn0ny3xn6adpV+npnksCH6hMVPosfxxp0yoMshwMtD2aKgr
         mqog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790125; x=1799394925;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NIBukxOebQYAlHh5/x8PRhEIosu5TprHLA9IO5jhZVM=;
        b=uIZtYMPkeCTJd66Q9eJWLeLkSZZxe9k/Gyv65oHbnnxmGXcubaSLM6k61nwIcJ+lJF
         XrVLl9kNdooDuZMXgpCThuSqnKa2zsO1/pfvPDsnCcwpvb0pC/ocaFBh24vs0rnC1g20
         ZR+zo8k105lRpgRbu2/rqRQj9OdAoF35VI2JKmvmJhAHUGuEjzrptkustL527tFKUA0v
         oxKapLVOr50rt0Rcuc6gEWLz/Pmm/N/LDAV4AXhxG6zHE459UT6x8MAq+R/oY4i/bKjH
         WWDJVy7Maw3GirKh2gec7h4VfZSB5AtuMkAUO6jk4+BdxuWvLm3vv9x5eE40LTjDrDS7
         /J5A==
X-Forwarded-Encrypted: i=1; AL+hErHUAqCFI9gord/blkg3KoXe0tYdPDWmlIcRn5VwCV1n+l17HJCn7MSGr6lXepT+qDh8+BE=@lists.linux.dev
X-Gm-Message-State: AB4q+uG1w/kceBXsEMauv60mCNxTPqBwqg55mvDtR+D2S5kKG8rBo0dG
	Jy6SekKCC5+jsdMlrL5J+VNwq5aM1yetL+N1GI08tvi6gHypCxvMFwOY
X-Gm-Gg: AZFdTZcFUERAWRgQ2WDprS+UAu5fDz7sKnllKedkLYc6EA9VAH075rbs1l33zoS/gP+
	z8i8s1TuSFauk+dg9eLyyAP620G7bF8SxqFxVYGr9gpXBZk0B+9Y2cizuHdQCBId5/BoLeeNVV0
	IY5sAtX5Ziyl/eq1rhjpCnkhtMNLtRb2fIrDTiWJlwnXe51+Y70cRQK11/CSVM4bNKKVe29k5re
	ZBBdWL2xktsJqE8eoDmoJMwsldR5AhZSDhlAb65Zb8jhKn2U3UY4BDCwqQC8EgAbweymqu9yL7a
	Y26AYOahFLtq4Mi8gC0SFZ21o0VldbLCaIxR+28kY+WCpZv2ILkyUo9ub8InN32r5KHtpTAU3MI
	2bQFPP/3SNBBObfoz6+ScsvG5sc08UkAqTsjUdJWf5PF7tUjnQX62q+pE/9FMkr5CGk3rLZxIQs
	Jr6naK0bkjlsZCdn31EDt7ajpu3IEAJtOUoEB3YRh/qkVKXyCjMJAxcdstRrhunSDlivYw+s8OT
	tU4qwvRTHpGkv8vViK1ug9K10PYf7JFDTr7RkgBzVUbzweigBdfJxdofJ8bZcZUZBHVDKe8qOVY
	T19Y339pYvfwRG4nd/jLTPdApbV0ydU+tOG2ceOYn9ioOU53v3bpjsUritWwdqwb+9ODs2v9WA=
	=
X-Received: by 2002:a2e:bea5:0:b0:3c5:42c0:101a with SMTP id 38308e7fff4ca-3c542c011a6mr58488701fa.12.1798790124827;
        Thu, 31 Dec 2026 23:55:24 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2026.12.31.23.55.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:55:24 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Haibo Chen <haibo.chen@nxp.com>,
	Cai Huoqing <cai.huoqing@linux.dev>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	linux-iio@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH 0/2] iio: adc: handle failed runtime resume in NXP ADC drivers
Date: Fri,  1 Jan 2027 11:45:53 +0400
Message-Id: <20270101074555.110-1-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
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

A failed runtime resume can leave the i.MX93 and i.MX8QXP ADC drivers
accessing registers before resume completes. The patches stop those
reads, fix remove cleanup and enable runtime PM before IIO registration.

AI helped review and draft the changes. QEMU injected resume errors and
an IIO registration error at the call boundary; no ADC or SCU/SCMI
firmware was emulated.
---
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7

