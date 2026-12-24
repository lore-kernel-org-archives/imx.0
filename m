Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798126483;
	b=4R+6wh3wIkxtZUHiOcP40Lmtpnkq98jLtHxgFx7hOKcYNyebE7G18aa2XBxf1KQ1RJQD
	 6Btkw1ttD2CE9FhF0Rd83cGVTn2XmwqQF2Ck5Etuyc5ltBwkHVnqlqZQlpDN6s51KIvtP
	 QattrfBy9glYa4C0ZhXc/TxG7lHyXj3OTurAAcgCxcvuKSdEOfuhHFM4+HxV6crZN7Qay
	 bxN9+FP53Nk/WMCTgiwCawaTDIk24hFLQPhwjZB5zUVKDbwlxeTOOoUcUDA1c8ziiNZFP
	 9Uf0RTi9M2EK4k+WpfmzuBKz1HOFIWwfbFK9KkryEWNBE/FOMIi+FcrjMD6apYb4v+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798126483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VskIClnsDv8HYJ9cURqLUYUdmcypBpWfZoxEJnpVIkc=;
	b=JXZpATOd7vRdt0llgVczsRL470KZC4ieM0E1sfJZ+rzd5EBfARDSY9TRFYug6kyCSSml
	 1zOTRK6ml7wmi71PnkfuzOX7SxnVS0dPHGLQq917xuYfzxnih1HHOumBK4FM7cdyEbu0w
	 LSYDVmjyyMKUmbkcjfbAT8f9APsUtzBvlPCUUEr8hum8U4oGqLA6LanSd5u4BEi4YPxat
	 po0xiqRni5qHGf+DthpyOORavlRU4ldOi0ShoRdVPglUraoA/7za4AwPleSwIl76BbcU4
	 agGnwDOkBtaTb1Y4WgIF7xXOMumS9FO3ze/qbAMSgds+kkii6tp6PWkoCkD85WchSVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C18pMOyl;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A3A1606A337
	for <imx@lists.linux.dev>; Thu, 24 Dec 2026 15:34:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A3A1606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C18pMOyl
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso1902762f8f.3
        for <imx@lists.linux.dev>; Thu, 24 Dec 2026 07:34:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798126481; x=1798731281; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VskIClnsDv8HYJ9cURqLUYUdmcypBpWfZoxEJnpVIkc=;
        b=C18pMOylZd+OoZV7UyA7fmB248SBGOZXAzlNWOx7ia041sMpWxB4AY/+V3STIIKPwQ
         lgTqC6m1kIZnXK6eMr2S4/caKfE9Smzt5SIQBTIVLrv+7Zh1VTn7ynK+XJdyHx+HfiJy
         dFXyVIungexfpF4NCglgIAO5X1Z6PNggiVIalMeKGwQHvUk1o0mNFfRYoXdnt2b7FHdK
         /eLvlCKhYYhQbzdZcnojcrXWs5mw3TK1zjmsjDlnLZ7Olt4rd1QQqPAovvlFhI9Iykhk
         /6vuuPxcr6TYf1a+JxPeMv58WRLnmVNugX3YxW8epHtWD+hEbLf/LDh9f/jQ8Zossx2u
         HqBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798126481; x=1798731281;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VskIClnsDv8HYJ9cURqLUYUdmcypBpWfZoxEJnpVIkc=;
        b=w0bBV16vNGcMGGY5zPhKU4E6blqWmUdOgzmJtv+RfVtx4NjjrRsvXh+Clq5YjTyHAd
         30B+L1Kkcmv3r1mdX3BF7BQctDSUl82ogPMA9jLkzItcMftSgMdE9il+cJA+n3tN/TE7
         oqJMIjkMCmypEKWIsmAFgBy04OkomTLEwpjEgIAxdiEbgkYsTag1+fUEVjkGl3Fqrv4b
         KmZXv3n5ipUcR/cBzaZWJ14k89AaUjNT1GRGEPgLfN0JRQ7dFnHyTVj3jt0TcH3WE0F3
         ib1C80Vf1Ahu01U+r13qjNwo1Os/Ydlm/afWi+dHjqm9XNcdrtNGzeVdlQ06j0Mmfz0b
         /zNA==
X-Forwarded-Encrypted: i=1; AL+hErEIXfW6wfgASh5AgOcM9q+tNjK+ycszCrdjmDs7efMMAATBPOxJwuz2TA/pdISiLhaLdeU=@lists.linux.dev
X-Gm-Message-State: AB4q+uHfi7rtO1D/LW93MWlt6sAGSduu2zE4qScNGROQHV316z8+DU73
	4/Z3PaKAOw48LbeUet28vO7UbFe7EFYbaHEDUAJv21pYnKs45DISKxZi
X-Gm-Gg: AZFdTZfz9LZQyXYSdNbOz5n3uazYTZazJgr0kJ2Qdp7CKn1ItU5yc+jPYTOrec4MeOo
	RYE9Stldc+QkE06OYpvweyi/2tyPVkeZ+ujwtyPxl7Qz0PoexmEx+G7SFJUgaGYRPO57BQtt5Tx
	POzpjnP3zolQGZ3vHnx9Dv/ZgETAD75tdIe3aFeI5/+xpUCK8ycdEcXRS/ypmobcNRjxJr5m+Z8
	JioXtXqkAH66EXJfBX1SwL9Zunuv3n+77ppE9SonrAA+UsjJXhc5o/WqcldbpUVPV5I18TAfMBC
	KaiSpn4rmKFZBSWyLN+j7sCX5FTaXK9+HeJsMi6stwbEieh1mS3BIWJnItTlYbRKLbEou5RiQZj
	185i8ZDZioIS4e8ZZl0pXZa56YQjo1EiJefdv/v5ffn6FNMNNGnwYnwu1M6W6b99scKSzg3jlqm
	rt6IKTA+51ZlnqeatMnBX9XgVVJtfB+cjIdQOU/DKqFYBneZ5Iz5Nop/ECskQ+jpI17/DZfbKYc
	jYAdaFKjE9LTi3cpJdEIi6pmgecw+MA+bT6SZo8Jrm35f9+4HnZj8uhDA027yPpweHvd1SzGgev
	IwvUPAhtDTs7h7GUn0Q1/q+q5IKr1E6+z6+3qgmReJ/LGf31Ahl/CxSZ
X-Received: by 2002:a5d:5f4d:0:b0:4ec:1f58:3286 with SMTP id ffacd0b85a97d-4effbcc109bmr17604128f8f.24.1798126481338;
        Thu, 24 Dec 2026 07:34:41 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm29877944f8f.37.2026.12.24.07.34.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:34:39 -0800 (PST)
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
Subject: Re: [PATCH v5 1/2] i2c: imx: wait for the interrupt handler when a transfer stops
Date: Thu, 24 Dec 2026 16:34:36 +0100
Message-ID: <20261224153438.320788-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <sashiko-outbox-271251@kernel.org>
References: <20261215182952.2883404-1-mehmet.fide@gmail.com> <20261215182952.2883404-2-mehmet.fide@gmail.com> <sashiko-outbox-271251@kernel.org>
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

> Can calling synchronize_irq() unconditionally in i2c_imx_stop() stall
> sibling controllers that share the same IRQ line?

Yes. v6 drops synchronize_irq(): the handler runs under slave_lock and
i2c_imx_stop() ends the transfer under that lock.

> Does synchronize_irq() need an MMIO readback of IMX_I2C_I2CR first to
> flush the posted write?

Gone with the call.

Mehmet
