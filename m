Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479242;
	b=yrn2959gtKKf6IU1TsEnNouRw5cFiY3eZTIXVWZ5X99jYGlosPoXxrymfm0M9gn97Q19
	 9R4+gM2LkM3MXxJgz38oBp4xWWdCO+MMWhLskDLSFo9fcSXYZSB+lAcETJbvmiuo61zjo
	 pFcT9/0rBYXAVn2aZ/6VSeqSn5hlNsXHRoF2X2azorMGE3XscgyHhX7KxF3PZmhl4H7Be
	 IzcAdO4WB9ofE08AGqfVndD0YPQMT4XH9gqqGDPDYFJ4SUGG0qtlrOj1xxQPbI2JXWejE
	 O5N3zw3NyyP/JWjtPhHOGHmocIfCX0pOX9XqaoV13f5FnKiu21eLLtq318xtaEJQ8ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fK41tN3PDNzwT5DXPd43LC8J/F9QKOvgqF2OSGE1yfY=;
	b=Xx6Yih5uBBS5tFlpnOL7qvCkWX70y1bp2tbJkwd/yV+J/IaxJAT5Gsnao9iftcgZ6Ud/
	 rXge4JRpxJEQAspA3ufiHc9fMBdbXkvKQVufRcbw5UGrg0uurmRMtcfFkpLcE8LZzyQub
	 oC3UtNp8Rlqr1oDntWBobrShhC4sddDEHHltVMrvPURQEGTviXMhRdUe/5GUtvf/xgigL
	 uf0f6jtGS/y8mITTECUu1UnYgnEqqVxB8L8vNw2Cd/Gj4pz8x5gTjUftLuAUpp5Z8dGfT
	 QlMPEZXzad9fx4LYCMx5SF0r1ooYnrmTCSfCScIAPvtS06Kbcl0Dm8IRTzOPX0gczOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qP//PnTJ";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8DF4606A684
	for <imx@lists.linux.dev>; Mon, 28 Dec 2026 17:34:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8DF4606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qP//PnTJ
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so44906585e9.3
        for <imx@lists.linux.dev>; Mon, 28 Dec 2026 09:34:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798479240; x=1799084040; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fK41tN3PDNzwT5DXPd43LC8J/F9QKOvgqF2OSGE1yfY=;
        b=qP//PnTJummSrH8pE2gQ3vz8PsFHSbWLUhRmlYTtQ/FlIK8hmqEuAh2MugjzPpbf3j
         wSNDgEiNtkSg4vNl/y8vZSPr00S8jCAIIhHgeaW5DmebxtGtwQXjfmDFwlo39BDgYht+
         ooOk6yVIugq2nJzZl715ZsWw8goUunma277CbHPKt0JUGdAdbYhJ4iAisJ1oT1nKrzL0
         76mPqIemxem4Arsbd+Sw5/uCtpPyw85e1cJzJ2enQbqXmiVDYrfXwcc3hPtcD9TZC6ke
         eRyoz3QYLqTjGs5vTCmdwFYoXyWqljiRQlpkB45goXx6vrvcrqmXQsHOjswcgggNRvVO
         mHgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798479240; x=1799084040;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fK41tN3PDNzwT5DXPd43LC8J/F9QKOvgqF2OSGE1yfY=;
        b=AfxfaZSijB8FUZKPlzywhNuybmcPsimzu9LpkT0JyaaVeq29GJX2yC2a4G2SPj5B0s
         fSLmhVflg6zP+BPVGbYNCuAnNBVMFK6ecMQfrzs/6PEUtWD6tvWvYP9VhHryW28rKxHa
         ToL/YBQ8qyP7XOfZI7pFQHdpT8mxI2sl5uPqgtRK4kLZ9C8dkhh06Ws0VwSzc1HyrLQN
         RuVDLOBLVqHJYKBXRXE98W5rRh7aTjFy67RLtJ8SW7D4bXh1jaCEGMdWMZIyK5is+Bi4
         2PB7cRJ3a8YEtYfgnn+UPDiG2rAxKSl1/dEwFDnlYVG0jmCeh5B739BszYh0C7I+cqar
         dGeQ==
X-Forwarded-Encrypted: i=1; AL+hErEBiJTc6qhMpZ+8RTlHkG4n4WUJcFGBiy9vDf3Hbh8TKqlpEqssbJ4l7cjPK2eGPwWRsHA=@lists.linux.dev
X-Gm-Message-State: AB4q+uFvytp8/7DgbR65ifAFZ3gtm3Ju/IYcPwHXiQ5fNZttKAm+Lqxb
	tLcLEBUfK3/TAZUAd4hrI83wNTybeUfqlnIIApHbGLBiX1APmlOi2N+V
X-Gm-Gg: AZFdTZdoMfVYSQOhzVrJ51/k3gVLtOY/dzKg5Yz9h3y6jAOwbXY2rjW33DsAF81yqWb
	Xx+ulo0XAQaOKDrfXlyXleDwOiyfyZwMOhUUQH7MXb8RgdRG5iPildkYYB543Qrnq8FFjKs9PZd
	PlSMBCUNyc2Fs9jUBaATsAxk0Mm6yglwfUcjw9ECMzYKMqQym7umDnmHGK5dT9/I9a9uvJKtP+z
	f4V/ih3euaB02ZyxVRVnm5VY8M9RziE3iuTp9XRifmecHthi2ycLKoc61DZqY278PyMGJvxPjh9
	HPKfai3PboyEgeeggc1m4gSE1CPjNNxbzs+Thih76/hIO1f1HBrvOxA3ALiiOlV/vL9XTRYJSEu
	iFycRrST5W31KnBnPwIB0B7UNx9Eg3n1+U/JEfVWIV9RPyez9gp+YzBimRzVxFfGlP6zOpHxglZ
	eiV2AcVC9WgqwHLuJ2XWm3Zj4VgZ3SDOyyv4H3M1vvFkws6hlhJc0slGP+MxMkRRT9ycLKM4jYT
	OfcjjwmdeRt3XTMugztOEaVYTGTwckRloWmdft6hIMvnsTe95a93aIe95Hjp7JDTtvyXsIwHGAi
	yJ2sdkUPfbeyRpgjrjGqNmHypAGRV9yTCGr6IbCj4EdugriieK8SONGp+vJiaZd8uLXmlCGW5tM
	WWbC3I+L1x1cBWMtaFzCjIsck8FS2dxjAso8XsGf4kWsDyoWZNM8nNEEvB13ahLHTcXJB9dGu0s
	e2I8xDATjkpIKphDAnjzOtVXrU
X-Received: by 2002:a05:600c:6287:b0:4bd:9759:e14 with SMTP id 5b1f17b1804b1-4bdcf85c5cdmr328887835e9.4.1798479239928;
        Mon, 28 Dec 2026 09:33:59 -0800 (PST)
Received: from machine.tailc46b99.ts.net ([2a0d:3344:57f6::1031])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm524457655e9.10.2026.12.28.09.33.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:33:59 -0800 (PST)
From: Luka Panio <lukapanio@gmail.com>
To: andreas@kemnade.info,
	Lee Jones <lee@kernel.org>
Cc: Daniel Thompson <danielt@kernel.org>,
	Jingoo Han <jingoohan1@gmail.com>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Helge Deller <deller@gmx.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	junjie.cao@linux.dev,
	dri-devel@lists.freedesktop.org,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-fbdev@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 2/4] video: backlight: Add Awinic AW99703
Date: Mon, 28 Dec 2026 18:33:55 +0100
Message-ID: <20261228173355.56119-1-lukapanio@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216153239.4107a2ef@kemnade.info>
References: <20261202-bl-aw99703-upstr-v2-0-cc41570c0404@kemnade.info> <20261202-bl-aw99703-upstr-v2-2-cc41570c0404@kemnade.info> <179681574315.43862.5332645907446183833@kernel.org> <20261216153239.4107a2ef@kemnade.info>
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

On Wed, 16 Dec 2026 15:32:39 +0100, Andreas Kemnade wrote:
> hmm, it is defined in patch 1. I cannot reproduce it. Did something on your
> end mess up with the parallel submission of two drivers for the same chip?
>
> In general before doing anything else, do your review comments indicate that
> you are fine with having two separate drivers for AW99703/6? Looking at the
> diffstat for adding AW99703 support to the AW99706 deos not look like much
> similarity.

Some context for Lee, since the two series were never linked on this
thread: I posted a separate AW99703 driver in October [1], and Daniel
asked for it to be folded into aw99706 instead [2]. The result is v2 of
"backlight: aw99706: Add Awinic AW99703 support" [3], which Andreas
tested on the Kobo Clara 2e and gave his Tested-by for. Both series add
the same compatible and the same awinic,aw99703.yaml.

Andreas is right that the register maps indeed have little in common, which is
why most of the AW99703 part is per-chip data. What the two chips share
is the rest: probe, HWEN and supply handling, DT parsing, the brightness
write and the enable logic, and the fixes that go with them (the chip ID
read before HWEN, the initial state fix Andreas sent).

Lee, Daniel: please tell which way  you want it, and Andreas and I will settle on one series.

[1] https://lore.kernel.org/all/20261016162912.64581-1-lukapanio@gmail.com/
[2] https://lore.kernel.org/all/atX2Sf4GJNFYq2ZY@aspen.lan/
[3] https://lore.kernel.org/all/20261205005118.884885-1-lukapanio@gmail.com/

Thanks,
Luka
