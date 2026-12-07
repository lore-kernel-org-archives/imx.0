Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796608243;
	b=0ugFNhf5I2wnMXQfOWS8X6Yn1JVN2u40Spa76wDe8zo0tgdqdf0WzJLsZEKKJncipuIA
	 HdE9OHvI8tdNmnUbYNJljx+jqglCYGEDsEsCSCaTB4NmobkJLOujoFfT2M3Vh2Tpd812M
	 SRwgVri7/ffxp28w4IsP5AnafZCeWuCjs+4dMNk/UrAnD5nBjgy09GUkra8mVTsVsgdMT
	 YrQUuqB2VVx4QLyGSKXXAMBMeYps+4Fb+bMyLcqQI7aENdd2w/qvdVsZnYX0iN8Q+pz0k
	 /9EH1+QEdxKb1ws3iKDyEdYuYZ+VwVBDDu2WvDR/kwxNQNVNRL+5LggjyWUCLYGbHDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608243;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Transfer-Encoding;
	bh=XGFTSd83bkKvF0P9aNf8K+bov5Tb/oa3VibBEWaC/Gs=;
	b=gWnGbvVoeSFEaBOLUVjp0dyHz663UYynXqzhVXB2OvDfK4rrdd5b1NharrH6wPFuiRnP
	 NldZmKvR2WtYzl6JPrJNXQ9iFeoDwBu1WNf17uwxBF8hoF2sS+Ej3P9obOrdKNDMGsVTh
	 2QbeRhYbQsg0fpnNbtZweqBZ10anyT8j2abx2sqU28yhOH3F46ZnYp92GIArD+BZgs2un
	 ncUZFK+jxhdHq6bH4Qwbhb3ZtFVn7gaQIGW2S06l9+ME+tIAIpqnrlbGUYg0j8/hHhpOc
	 xatnvnsPGCeMf+L0BI4NvzmK0URtsM+R5vsti7f/EEZikVBeTbfIqhE2vxQW1wJkjuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=d0TFDAWO;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A645F606A333
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 01:50:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A645F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=d0TFDAWO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796608241;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=XGFTSd83bkKvF0P9aNf8K+bov5Tb/oa3VibBEWaC/Gs=;
	b=d0TFDAWOJ8aFshcB3IiBYPptUwW4TKWuNhBFzlfJ2Rb7DibAst0k03vN6a3mYOqigOcyPN
	0JCZS5mkfweMXd1M1nbjDAJFVn/CxPwSMby39lg2y3aZrGDSR+6Vjp8O8FwNzpeRs0qcrW
	80Aq8JSzr8+9QIk9rHRmLjgQacTn0Eo=
X-MC-Rep: binary re single
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-606-ERS4d2TyOXGW8zO3wTPfzQ-1; Mon, 7 Dec 2026 01:50:39 +0000
X-MC-Unique: ERS4d2TyOXGW8zO3wTPfzQ-1
X-Mimecast-MFC-AGG-ID: ERS4d2TyOXGW8zO3wTPfzQ_1796608239
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f32050e72so822169785a.1
        for <imx@lists.linux.dev>; Sun, 06 Dec 2026 17:50:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796608239; x=1797213039;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XGFTSd83bkKvF0P9aNf8K+bov5Tb/oa3VibBEWaC/Gs=;
        b=Oq/+6X5vcTBpJArbSz1v/e0f5GdfePZGQ3yOBuzG5L7b5frS/rSUluPdNatLR1tF9n
         PjhRiFWWEijnwB3TpM72HtGoj6zR4DWZ5dhtBWlXZVG4kSdWqGKv9EBeNplqb224xgVk
         2HvUKuPfyJcmAKyw+laixovCo3hqECBJBCDfn7GI6dUFKGXcbuwgSYrPpZIHz3SMYbJD
         RSFeJ2XdDTS8F4H5TFug4vAFvMFAqaNG9xgVf+lqlk2DVBv/yp3Ki94Fgt1i3TF59oHY
         XH4VlcHNgzMLfRnyHmJDo/vC+Jnk5MdaZNXN/ijpCh7eu02JUtOlkQvCU6PL7JQcf5BW
         xn+g==
X-Forwarded-Encrypted: i=1; AL+hErGZki8pfemwKMgZujJM+NN2OOUxKYKoPsVoY9NGYKHPTZdt+DDrwmt+LYNF7HlVteVNyOo=@lists.linux.dev
X-Gm-Message-State: APuU4Z+z8v+9p0lQkPgPnAX3Wj19+7ieHxwMmRen06dAn06zD1zw8YYm
	r5Q5kKBKJewfedZ+1FUl28Lidmi6AUbMdFdYp/utTPJCk5vRf+qva+BS/NfIB4BoFAmVoZBnQph
	wPqJg3p6cjrKglemi9MEo1CTFWmhvwLCNUxoOJdv1IWP5b7nwEgpSSg==
X-Gm-Gg: AZFdTZe7wCUd17rhUhTGryEYJDPbVr5O1jXjcWJBBpHdqxeTAFUJEpQEwctCMolM5eN
	r1dWIWKPJeOQUVrT0AheVrPnAvU+nrdgfojjbMVh1moPnQ34fb++stdrZwx+NQqUjaOvka5E8EJ
	IR8MNe+pdlKyW0xxU4F1ZhFplgBH7akqMMGrc3tjobaGK35OKZ/KJ7whqKdE9Ryg2F/EpK+gIFs
	2n7k0+YWPVCrUB5D1bsDKfUZ3AhchKp31jJDtAbm4u5OETUGTyLZZXwE/3m6Ll1/5z243NFGrZY
	Ls40RkOHrXHW5KcySBfzW2lHZaR2VRNaKBbQRGa1e9UrUI4eKQ5SlobA7boYMQNFMypBEZUCKWH
	3vooShCd0Hl/uQHIp1kuCBX82udMaGVkjM6WgHTzF1d84IyFCnaQltKFi6oUOBf4C5QKUgqNcEd
	4PMIymGik42Qc99g94xEjVJtjwFjTFHoR89pf0mHmIokKKdWAbmHW31gTI
X-Received: by 2002:a05:620a:1330:b0:93e:c12c:fbba with SMTP id af79cd13be357-94a82f283e8mr1411793785a.71.1796608238638;
        Sun, 06 Dec 2026 17:50:38 -0800 (PST)
X-Received: by 2002:a05:620a:1330:b0:93e:c12c:fbba with SMTP id af79cd13be357-94a82f283e8mr1411789785a.71.1796608238046;
        Sun, 06 Dec 2026 17:50:38 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb (c-73-183-53-213.hsd1.pa.comcast.net. [73.183.53.213])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f389ccasm805771485a.2.2026.12.06.17.50.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:50:37 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Date: Sun, 06 Dec 2026 20:49:36 -0500
Subject: [PATCH v4 3/9] interconnect: allow sync_state to be called for any
 device
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-Id: <20261206-clk-sync-state-v4-3-5990a685ecc6@redhat.com>
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
In-Reply-To: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
To: Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Georgi Djakov <djakov@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Russell King <linux@armlinux.org.uk>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 =?utf-8?q?Artur_=C5=9Awigo=C5=84?= <a.swigon@samsung.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Hans de Goede <johannes.goede@oss.qualcomm.com>, 
 Maxime Ripard <mripard@kernel.org>, Saravana Kannan <saravanak@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-clk@vger.kernel.org, driver-core@lists.linux.dev, 
 linux-arm-msm@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, Brian Masney <bmasney@redhat.com>
X-Mailer: b4 0.17-dev-7ca47
X-Developer-Signature: v=1; a=openpgp-sha256; l=1865; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=ssxml4z9AFw9OW1Xb24UdjP0MBOdP1Zmnnk6jU2+2rE=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFBK5OCl1y+Nz+c1tviq8/EB6olMQp+fuL+MJXEmuXz
 +mOXyW1tqOUhUGMi0FWTJFlSa5RQUTqKtt7dzRZYOawMoEMYeDiFICJpC5gZPhYvHBuLK+tNN8f
 rod/2q5dXnj3/+wWl6YFiVqpfx1WTfBmZOjmKOMVKY1kWSCSdOzE7r2bZqa+kzT1WbgrZH7XhgV
 OJYwA
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: AMOmWhSEMMshvxYzmcJ7Fb0FWsaC5IJGrhfpXiO2IYs_1796608239
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

A single device node can be a provider for several kinds of resources
(clocks, power domains, interconnects, ...) at once, but the driver
core only allows a single sync_state callback per device. In preparation
for allowing a shared sync_state callback to be installed, let's update
icc_sync_state() so that it can be called for devices that are not
interconnect providers. In that case, icc_sync_state() will return
early.

Signed-off-by: Brian Masney <bmasney@redhat.com>
---
 drivers/interconnect/core.c | 28 +++++++++++++++++++++++-----
 1 file changed, 23 insertions(+), 5 deletions(-)

diff --git a/drivers/interconnect/core.c b/drivers/interconnect/core.c
index 802f07e806d5..88b9f5552587 100644
--- a/drivers/interconnect/core.c
+++ b/drivers/interconnect/core.c
@@ -1253,12 +1253,30 @@ void icc_sync_state(struct device *dev)
 	struct icc_node *n;
 	static int count;
 
-	count++;
-
-	if (count < providers_count)
-		return;
-
 	mutex_lock(&icc_lock);
+
+	/*
+	 * icc_sync_state() may be called for any device, including ones that
+	 * are not interconnect providers. This happens when a device provides
+	 * several kinds of resources (clocks, power domains, interconnects,
+	 * ...) and a shared sync_state callback is used for all of them. Only
+	 * count devices that are actually registered interconnect providers,
+	 * otherwise unrelated devices would bump the counter and flip the
+	 * interconnect framework into its synced state too early.
+	 */
+	list_for_each_entry(p, &icc_providers, provider_list)
+		if (p->dev == dev)
+			goto found;
+
+	mutex_unlock(&icc_lock);
+	return;
+
+found:
+	if (++count < providers_count) {
+		mutex_unlock(&icc_lock);
+		return;
+	}
+
 	mutex_lock(&icc_bw_lock);
 	synced_state = true;
 	list_for_each_entry(p, &icc_providers, provider_list) {

-- 
2.56.1

