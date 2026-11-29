Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795934661;
	b=zF7oPSxtOkFCNoLesNss4bKC6eD9MTtDRXwfQY9f5lbOrv80ucXzyIq1x72EArCXXz//
	 1hRdOORzdgY47T5xpVichHDDHeJQLh/oXuRqA4AXfc02ci0yF8WljRrdsjmb/TT1vMV2A
	 QWNvliqgFA5EdEPiyji1JNO1yzmVCMTbgj8cyKkPuPdS65Ls1LTvTCTibn1qmeqXGX5XE
	 7cvzohi2EWXw+uDMoZm5TM5I8UqTAFseK/mAbzmX97AfN/mNDnebvVB5UFU8N7ZmVXYTh
	 Dyscnae2VdKzSHmJMWLThDkZ/RGxEN5N3TQy0dKIL+VV97fV8wPbskqO3OKN3C2nZEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795934661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=B2TQwJsyW5826Hr8LUWk/a7Eb4P0esuvBKc6AiI9Rdw=;
	b=Hz8r5D3oLEHJyYS3RdGy+5T0qdDdrC1eSluYrtHVu/iBvtOi3mSdZYYmapbaByMaeB4J
	 VSEmmugr44y2zPFTObuV5KaMOxB+ZDltU/2U/ntmwAv1UB7WqTJ0O1AgDhcOX9a2KlY6C
	 1494xmhbybwJkGP1g1zh1pBpTuHSj/GbncBCl7V4H8lxH+spRPIjhYI7XCbMPdIFFigu9
	 72MaLAuOBMZOt6F9GnjKyL0cVKPgQW//0nkYyMda7Erg9bMw0aScGxh1ioKip9xajAuV9
	 U7x0fcb2xaOaEFB+FdoJpdrGzGsneBPaAgUh5LWaJGWfGkTU2wR64IYNk94TulCQtoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x48wMlQU;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AB08606A323
	for <imx@lists.linux.dev>; Sun, 29 Nov 2026 06:44:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AB08606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x48wMlQU
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8c5ebbc5150so6366854b3a.3
        for <imx@lists.linux.dev>; Sat, 28 Nov 2026 22:44:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795934660; x=1796539460; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=B2TQwJsyW5826Hr8LUWk/a7Eb4P0esuvBKc6AiI9Rdw=;
        b=x48wMlQU0SWtDsCZRcBSrjCE08cw6oV7asoIVZ6vVI/P8+qj/h2bS607uyKimTzvum
         Eg87CqR07H0ynVpwFp3CSAnpGbPJy0Kd96eXDBv55XVSqtdfHi2VpRE3DRNa/ge+OfIl
         gDiHYHpHztQwCBJh2rWq/QZN65v6dlwHTMsZOkkA8sRTVA7MwxLgjMjmn1wks/9auwKV
         703TRnJiYDkg3AkibePGyAXp/u4DZoiRwrlqCvyuwm3x58bN+kUpXLITGMUKxVkHHft7
         4tycbsKjw0e0h9LALzU/5U4RoPzIUWR4Jqjmd4qUw32PQAeT/5lKh5uiQ3pLSc5VeHYy
         qaiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795934660; x=1796539460;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B2TQwJsyW5826Hr8LUWk/a7Eb4P0esuvBKc6AiI9Rdw=;
        b=F8W5aD1HgaJAflhPNphM2p9dKfVAzezb53xOjrH+Eo4q+X1ylrVGQnu0b2wRqM+V9i
         SR7iGxNcJU2QPLNfMvywYNRpoQaq/h5jN7XPJkQg+01YAHDgxGtyvczO9WHxGBsWlid6
         D1kS7PC7AbyuNFnZHptuquDyjHEgThsQ6qE/YiJwXgWnG8aFbTT8vxpis7htynrpGlfT
         OpSg+fZKKtMh4ikH0P1y8qmigg5AHf3vttrSmZi8TTniRexZOr1waDjCeO4X6+WoWeZA
         bDJTuXp/5oOegAhjJs5Hp9YLtF6KqB7UnaySM1C4woLVFObEImGqMi5o6OV+OBOkmhVz
         rd9A==
X-Forwarded-Encrypted: i=1; AL+hErE4XhfHWmS6OReeOWVZFl1pydHDhQ3z9BIcJ7bnBOTeH5B88HzkA6+yZxskegl1MVO0r34=@lists.linux.dev
X-Gm-Message-State: APuU4Z9rh9zQ80gU/4Nr/aEW7yKaZFKHWB4+DolnPdOduOvrOkiOiFTs
	aLsvcGzx125lkLkWBrYHGy4UeVmvRsiCG8YC/UZ3e1cSsEQIE3/Vt+Ce
X-Gm-Gg: AZFdTZcfNguJn8Jzmb7a4MAi7BHgKap63dcfqQcLbJEREwgfTu104XPmBwMqPywwMHH
	WmnU0bfN1U+fgz+t4+vvNeVX1RfPDKsuSqUZQU2wtEyNuRRKPrLUH9kjVh8COYKJkC31dnWzOTY
	CL2eeBKflrRy5mg0msShfW+bubLy8/ggkarz03ZzEvhnL9APT+I+bMN5CMos/7VYI6my0SkbpzR
	10L771usiP9OelTFwaIXZh+E7qXvcM8itkjfS18OxX8AZ6FR6Nq7EvTjryU5OK/Wg8VFPiJoO3k
	NRVKmb/kYwmoSpOUcq8lxYRD18HkM8iLxHVu0sWX+JrB1LSyb0qrBySiPPYvq0hCr7lKf4Lz0Ph
	r6GvMAoYc1DrVbv3J6RoTujCasiGE0ncGmhGp9u2nsg9ANIPqWOBFLnbm+UWxcWtclsgTRw9UEm
	cqgxSafLkLqopgM4mN/E3mY3wpxNZFzUCIjVvUaDdkCS1zAzh/qj1xupUbazGLWVWE7wmV9d3db
	NIDTzQqFCjfrNCZKrIs9PbIjqjPZ6FHXr8idob5o8UVGSGOoV0CuBO4QXHJ/UY60cv5h3Z7Kf4i
	eCiiKeYpFTwpQmsb0I/oXziYyBsRwHjw8ZsjWoebFiTZupnDD3dVDrIReTnqmqYdKhQQ
X-Received: by 2002:a05:6a20:51a7:b0:40a:5639:4a6b with SMTP id adf61e73a8af0-40a56394b39mr8377012637.30.1795934660471;
        Sat, 28 Nov 2026 22:44:20 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5cc3:11a:1ac0:4dff:fe8b:4a69])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cdebb45c972sm6872747a12.20.2026.11.28.22.44.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 22:44:20 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	linux-pm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] thermal/drivers/imx: drop the runtime PM reference on early error returns
Date: Sun, 29 Nov 2026 13:44:12 +0700
Message-Id: <20261129064412.2874472-1-congnt264@gmail.com>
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

imx_get_temp() returns -EAGAIN and imx_set_trip_temp() returns -EINVAL
after taking a runtime PM reference, without dropping it. The usage count
stays raised, so the device can no longer runtime suspend.

Drop the reference before returning on those paths.

Fixes: 4cf2ddf16e17 ("thermal/drivers/imx: Implement runtime PM support")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/thermal/imx_thermal.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/thermal/imx_thermal.c b/drivers/thermal/imx_thermal.c
index 1a57aa9dc900..3529b4a4cce1 100644
--- a/drivers/thermal/imx_thermal.c
+++ b/drivers/thermal/imx_thermal.c
@@ -266,8 +266,10 @@ static int imx_get_temp(struct thermal_zone_device *tz, int *temp)
 
 	regmap_read(map, soc_data->temp_data, &val);
 
-	if ((val & soc_data->temp_valid_mask) == 0)
+	if ((val & soc_data->temp_valid_mask) == 0) {
+		pm_runtime_put(data->dev);
 		return -EAGAIN;
+	}
 
 	n_meas = (val & soc_data->temp_value_mask)
 		>> soc_data->temp_value_shift;
@@ -342,8 +344,10 @@ static int imx_set_trip_temp(struct thermal_zone_device *tz,
 		return ret;
 
 	/* do not allow passive to be set higher than critical */
-	if (temp < 0 || temp > trips[IMX_TRIP_CRITICAL].temperature)
+	if (temp < 0 || temp > trips[IMX_TRIP_CRITICAL].temperature) {
+		pm_runtime_put(data->dev);
 		return -EINVAL;
+	}
 
 	imx_set_alarm_temp(data, temp);
 	trips[IMX_TRIP_PASSIVE].temperature = temp;
-- 
2.25.1

