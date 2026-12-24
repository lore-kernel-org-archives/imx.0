Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798132182;
	b=XLUFWfrQr5363CqsLJ04qZLZQfpybx9fV1ZV8K0Cc9eWOMcf5AfQ0QGg990lacG6fWAi
	 ZCgQEBmD003EqX3xDv26G8nPrdpWZKIF6MjFAWtcA4EGS/dNy7tUU5xWtJ5rSDH/w/1Vc
	 MUc5OM5yx/5+lrBl6Yq672YPwO7wfDKO1ziZ4sqDqqOAvhnGts7tivEH8PFT1EVMJjxP7
	 4I6LO7XQGrQnfObK859MsNrcvrbB4Nmthsyl5lCjrJtKiO8ppyOgB5tR07uw//6kslbmf
	 u/f4YMsNyY7OwXEeagwry7bZgwf2uBOMc36GNBneyTSl6InbmC/Tl/XfPdcKoKgHJjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798132182;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+R7PoU8DxS94KMMEKH9mhAw4k0o1dPzXYWu7ZiAnjBg=;
	b=Ps9CLRfogOvVeaxi+34Cf96O61RffHEYozJNNCujmIkN9z0RWbU8/vh0nNaLmy1okhvw
	 b8GCi7B6ZmU4qXSmRmUuZ6TfoX7DMZOi2q0DSTZeP6YRwZt6w6Wy8IiUHmb6bjqFagmFA
	 bKYoV5Hh7C3BCyeXi1VLAvtGsjjJwGy3n6yalZwkn6j6MNN3FlSHKIaj7E+JnSaoYQEez
	 WMBLqI7PQvaw5o+FWaiiHh2MItwxIxh+00c1Vc5PSGjy+RRGrSiEJRGcKAgXcV6FxToIh
	 t0HkLxP2+h8tcrLtLcRg87gUbnULJkcUvwXDy6Jn3RQzEAY0SKBryOLP6m9g2+OWV4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0f6pKmDL;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67678606A321
	for <imx@lists.linux.dev>; Thu, 24 Dec 2026 17:09:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67678606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0f6pKmDL
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38af265f23cso5983923eec.1
        for <imx@lists.linux.dev>; Thu, 24 Dec 2026 09:09:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798132181; x=1798736981; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+R7PoU8DxS94KMMEKH9mhAw4k0o1dPzXYWu7ZiAnjBg=;
        b=0f6pKmDLEPSWvfs2sxXbYjsVoVWXuSwIfk2XLwJ3Yso25VRea0l2y8Y/rxSKsUIGnA
         eHxhKg0uKlO3b6lVj9i1U49n8ljhFXCkcN/wdcnveQk2YcWYpLK/jiIZWeBc2agnUQdA
         ZBs7adjPvKlOR5QNKVtWA4CY/dOhDV4eq9uT/iBILkDCCfoVqg6v8uR7E46keu+JgJYA
         d+z+XWj35sHeyLZVxrCnZuAtWw7v+vLkIL53mWwS13nhkp9lolFYmKctHZpvItOjKzHJ
         tdKzjSADpaixHUb476sxrHHav2VICdwKFH2SnxwwDRpjqZGc0pDaE3hOLoCU+eydkiKV
         04xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798132181; x=1798736981;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+R7PoU8DxS94KMMEKH9mhAw4k0o1dPzXYWu7ZiAnjBg=;
        b=VevI0VwhxeZFw78IxQzBbI1+sBPjrajRTF1HePBh5tJysBdPjd6IY4E11wBFTuKZcf
         F4KbgroznQGLmUXXMka5MhKvmS8DFjv6WyRS0Dv5iPJb8HOIHhTbI62UUyNmRbTGLFNg
         9NcHPfM3sKfbj+M3GOXBZnB5a/3RH1347jsoQPN3aP//5iykRplZvY+eEzu/Ld9BQab/
         ILBQLpFkF8qU3VCvQtsyS3iWHtFQX1vVU2I2DOVueB8ptFrZZcO5OyRxl87ETWiOI7o7
         9+Yf45euO2wtLf5GPSf3blLyshdt/SAg2WVspHK1f+ig6f/8iWVDmjVic/pr4PBFD1BA
         B0uw==
X-Forwarded-Encrypted: i=1; AL+hErFkO3zdOUox2JvcIF5FVve0A+raTUBss/axrMxVe6DjusME4RZnmzxSZ6TumJyOQYH/4ao=@lists.linux.dev
X-Gm-Message-State: AB4q+uFVVwm9HLorEnkwt9OmA4blz92AsVC0NiyJ9Sa/U2iHk8aU+9mZ
	BiLTNab10cZ/SkuMha45GccA23iTAfBX/4iZZH2ICLtisyQeduvoIZbT
X-Gm-Gg: AZFdTZc+tLZMmnzYSLC1/4F91aeD8fYNPuE/U6aRZDFuSsz4mtBhua2z7qqIoGq9POt
	sanXwAPaYHdBAIggkyKqUT3oGeuUGGxOH0lQRovw5sEs3SgeJqonFSPeM/c18yeTv3/jE5oG95o
	Gfjq2WWpEnHIsAGThhE29mUINBa9KYFndpcIdnaVEmd6YIID3WIucPwqYrzm2VwlI7400qT8T9a
	o+5yirvBzVfa4CDlj7zVEhLwpt5+FxJyB7wDvKqBOt3vxXTy6YJRRsvEMPW+NiUqaM5qjpz7Yo3
	ABa5qzlRhWL56bAqF8QbJj5QtMEGoDfUxIdycIL/DjDGjifNAdXrzMM/IROp5viSUmWqKcT2Ixw
	7IMKjdv/UqZTOjDbqMY4EZ8zkjbn6jnX/fAOABOZ0KyM8FFXrY005MYU2YSrTsvfbHE3rosl4U8
	0CI+66vJEjJYzietcZV17hS0xNxinvwr5whq2Ufht02FuQXe5q6B6JAQX6Enfk5nHwxYbBliXkG
	DsohfWMT+gE4tTQHeUKfWn6GDhLmtUIC5h8DUHnv0nzIK9bwXZIXDWzDM8doGDfQdFTdAJkLZoZ
	LcLycekiAlPNy1aEXhKQPEDXZrWKneqD5KxTbmthJAgwZg==
X-Received: by 2002:a05:7301:e81:b0:38a:7078:1c21 with SMTP id 5a478bee46e88-38b277ea270mr13984812eec.20.1798132181262;
        Thu, 24 Dec 2026 09:09:41 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337c55sm52872410eec.10.2026.12.24.09.09.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 09:09:40 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Frank Li <Frank.Li@nxp.com>,
	Peng Fan <peng.fan@nxp.com>,
	linux-pm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] thermal/drivers/imx91: resume device before devm clock teardown
Date: Fri, 25 Dec 2026 00:09:34 +0700
Message-Id: <20261224170934.1874273-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

imx91_tmu_probe() enables tmu->clk with devm_clk_get_enabled(), while
imx91_tmu_runtime_suspend() disables and unprepares it. On unbind, the
device is runtime suspended before imx91_tmu_action_remove() and the
devm clock cleanup run, writing TMU registers with the clock off and
disabling an already-disabled clock.

Add a devm action right after devm_pm_runtime_enable() to resume the
device before runtime PM is disabled and the clock is cleaned up.

Fixes: c411d8bf0699 ("thermal/drivers/imx91: Add support for i.MX91 thermal monitoring unit")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/thermal/imx91_thermal.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/thermal/imx91_thermal.c b/drivers/thermal/imx91_thermal.c
index 081e9f812886..4f14c1b9685d 100644
--- a/drivers/thermal/imx91_thermal.c
+++ b/drivers/thermal/imx91_thermal.c
@@ -172,6 +172,18 @@ static void imx91_tmu_action_remove(void *data)
 	imx91_tmu_enable(tmu, false);
 }
 
+static void imx91_tmu_pm_runtime_resume(void *data)
+{
+	struct device *dev = data;
+	int ret;
+
+	ret = pm_runtime_get_sync(dev);
+	if (ret < 0)
+		dev_err(dev, "Failed to resume device (%pe)\n", ERR_PTR(ret));
+
+	pm_runtime_put_noidle(dev);
+}
+
 static irqreturn_t imx91_tmu_alarm_irq(int irq, void *data)
 {
 	struct imx91_tmu *tmu = data;
@@ -315,6 +327,10 @@ static int imx91_tmu_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	ret = devm_add_action_or_reset(dev, imx91_tmu_pm_runtime_resume, dev);
+	if (ret)
+		return ret;
+
 	tmu->tzd = devm_thermal_of_zone_register(dev, 0, tmu, &tmu_tz_ops);
 	if (IS_ERR(tmu->tzd))
 		return dev_err_probe(dev, PTR_ERR(tmu->tzd),
-- 
2.25.1

