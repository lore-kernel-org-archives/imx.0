Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075898;
	b=wZZb5GOdzMbsVnKdYnz9otQ6BIDc5+e4H6/YL/Ci5reeOQtkyeWFYf4V+M7ZvBFPVhlh
	 UIXQ04B0IgshlsR09cB0YqbYg9exHmGKZNgwPIPdgg9MbRvA4nloGcQr8RhPoTjNJeTuH
	 niPEBmcCJFKcemwkWnabJWPoUUXlvAFXyd7IVt7OZuFvCaSmDaeIWATmaFsM7eI2EhadI
	 ztOENdWRpmKIqiyXwsF9hCXg/u1WRUekMC3Kdd7ASUUNFF3GH9paGqH7aNLzBqIN2oDFW
	 OY8S+LGeG4oGNFhqylwaSEJiCQkIzBlDrjo3DhOJTS75I6LGyHUy+sB/cYCdtWdxs0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rQDJAnZSeUc8jNe8R5Tq/BLNJ/IFKJHIWELYMWADeQo=;
	b=AwrhwI2hT2XZKonKFNKi/nB0gRyWVQI/jS772RlLqZbBCX3L0/8YVd02k0xkzOG9nFru
	 Xgi1mkp92DSfKWp7iep0DPS2VI144UOe5DzEl+6nVT4uhHoGIdifWdK4Z6FN3csZFrT51
	 xQsad4sfIYWgfl+yogqN6LDmujZ57+B3vWPTZvw8X5R9qRnmEVdQLNWuUYYBX9I1dGBSd
	 bRdALqndmTsYfPHR4l1LHpOYshXgUaQQhNxaFRWEFohsM39R8BhQgnzTqX0t7kai/STiJ
	 nMaPlJak3lUqHFa5dWpt6gBLZl8Fp6qdyuTQuT8VmWAVORrIwBNWSlso4eJVJAA6wBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P7ecDl52;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BB57606A68A
	for <imx@lists.linux.dev>; Thu, 24 Dec 2026 01:31:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BB57606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P7ecDl52
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-86658ca4d68so1581009a34.3
        for <imx@lists.linux.dev>; Wed, 23 Dec 2026 17:31:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075897; x=1798680697; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rQDJAnZSeUc8jNe8R5Tq/BLNJ/IFKJHIWELYMWADeQo=;
        b=P7ecDl52iCgyKl5X41JOQYJjZde7+kRijvCCe7Yl2kQWg6rPeLnvG2mPo72MhwmnEs
         MF/61EAt35dVko5fW3PK4ZwcjHdrcV7f9BtkpD7I6QYaTQIxqHgDwPic1y3tUQ88HFNJ
         U6buy293Ne1FcipcMYgHicACDQemNjzBfYI46DU3mAUq6Zzd0jnPI2KhEb8FHQ6gWE62
         XprTuVnQ5I1YPHpfz9UaGTbKO4fYbZZXnMvAMZrnu9QMQCrpAEFFa3oCigX0SUttc3uv
         PcjTp3+jmZeVPdHM+fu0o7YrtQ4PBV2wkPvzUHEpb5MGjYhWfcWiP/S4x6f7pWPwmWrN
         gAbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075897; x=1798680697;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rQDJAnZSeUc8jNe8R5Tq/BLNJ/IFKJHIWELYMWADeQo=;
        b=Tm/+5pPXK7dbwLZA2qQMF03WzsHIDqOwep9mUwFF5ewY5Y9ZraKQTSq23kDYPoMLfk
         hYQIMcMtCg8sdVvsnOwvbdO+1s6euckOl1usDVO6NoA0b6oS2H+63J1Xp/qCR11Q3xI6
         DYgfMcNHhm/3InZ/4YPmWAFaPbAST7HEDd0VW2HbkWsczNyh59yFjprBriLQ8wu03RNv
         3UhXHkOhLgs63BGO3SlrekImJ4fBQFamlEnAqbQ0qxiWa3qYX27izxxrm0TsvoAD0I3N
         J2BY4qNndsK5WeTD35PZgH0z6rUHvwXBpCDLOrtWBNewig69eF2Jsmd6JFpg6IfMYe4e
         a9kw==
X-Forwarded-Encrypted: i=1; AL+hErEA9D75kr2MxhK58f4cxcE7ow39r59Rr3Hw0/9/Ec4WK/Humv861+uv0NlOouw7iBIZrcE=@lists.linux.dev
X-Gm-Message-State: AB4q+uG37T9vI2leDWUVbNsPTYHRvV6Mq9jmdsD26xLHKqQ1pJIKrLV1
	IbJFlGMbf67PDfDpdcH8ugnK63BBD2MVEoUtlb/69beSsAbYZXkl5ezE
X-Gm-Gg: AZFdTZdKxDTCSYBl7b6Aq7g8RISqzuTG4eHqp7av3H8hxejFXdmLVD2i5kn+oCarFPt
	u4UbYzRroeLqBw7EUScUCeYKLEtKWfrjlc6IqPGa1FGUBUYdOjOpq9P4AK7+Cu58Y82302NBaea
	8F0Z0W3tNoOFzrWF8hz4RsPQKG+x5HfaS//BeZKnIH9+a5vj+q4A8vYyQuP/ZTg6KhzmyRlGwGc
	bAWUz6s16lUgMDKINLnZUNY+CS2xpFQIhGgwpUttL8aA8MmkS4Oacl+W9jxVh7dfh+rx3cjzxe7
	psduQ24vYRODwjY3XMW+v1W1KIKtYgJ3jwgBMyh0+QZePZCSugi53riL7k+6bN8eTIRnTkTtwxy
	QipMVFxdZa3sxxy/3dI0Vs4DWnuNaruSWFJzmMwjB08KJ1Se/6Doroapcac4E1piECs487KlZPl
	QMqR/Du8qcKPPywU5iT+0HwTPrpbgXmGFp1/f8JvFpvp/FSG3cCzw+tQiL6smA9kf2GnjNCGBCY
	9FxEivmXO1ADHgdjAh7CJ1zDRsRM72nAcjUDL9uu9keEF+9mey6n8JSxFgA8KJrmAUOFzUZL7/l
	Z+XvsTX0S7K0KQTAobo0nQ0uaS833FttSGlrzdWHBsa5yWxaPozfJZcjwtoe3qRbqBxsIOex8eA
	fxTRc252xoGFjTbbpuMC8xQ/pN/zuz+E8XY96T5h93alClAPwyQUCrj1Q+B/ZQ1AXhN6ftYcvHA
	S4w2AXUf+dsZqM
X-Received: by 2002:a05:6830:a19b:10b0:866:74b8:d47e with SMTP id 46e09a7af769-86684081264mr4592492a34.30.1798075897304;
        Wed, 23 Dec 2026 17:31:37 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:36 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: Patrice Chotard <patrice.chotard@foss.st.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Linus Walleij <linusw@kernel.org>,
	Alexander Kochetkov <al.kochet@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Vineet Gupta <vgupta@kernel.org>,
	linux-snps-arc@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 11/12] clocksource/drivers/arc_timer: Put a clock that cannot be enabled
Date: Thu, 24 Dec 2026 01:30:27 +0000
Message-ID: <20261224013057.3518964-25-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224013057.3518964-14-oss.patchbox@gmail.com>
References: <20261224013057.3518964-14-oss.patchbox@gmail.com>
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

arc_get_timer_clk() gets the clock of the timer and returns without
putting it when it cannot be enabled.

Put it on this path.

Fixes: 77c8d0d6b3f4 ("ARC: clockevent: DT based probe")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/arc_timer.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clocksource/arc_timer.c b/drivers/clocksource/arc_timer.c
index cb18524cc13d..1f0e359f948a 100644
--- a/drivers/clocksource/arc_timer.c
+++ b/drivers/clocksource/arc_timer.c
@@ -43,6 +43,7 @@ static int noinline arc_get_timer_clk(struct device_node *node)
 	ret = clk_prepare_enable(clk);
 	if (ret) {
 		pr_err("Couldn't enable parent clk\n");
+		clk_put(clk);
 		return ret;
 	}
 
-- 
2.56.1

