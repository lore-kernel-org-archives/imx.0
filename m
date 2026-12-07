Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796608259;
	b=ETbaa09DJokLa3m+rw1SQ6KdqUrWAoAtyu2p/mQL42jeCswQ/B2tdG2Kswmr0zWgjF4O
	 hyzk5UrO5linA9wfc5HPZqAcp+m59AZh8ptkfMlJXy/57VJDaFG1n1po384+HZ1CSQ2B7
	 NJdsEchFEyESoJee6Fekkfgt0nJx0KUQL7J2iM84eTLakgqEFBDMxl9ybkebGbwm//RTZ
	 b+FgFpo/9WuC8p1bgOfjxNqPvxyIPjmZvvM8HabfpPJN+5bSUR0+tdolzujAF3Pwj5R2Q
	 rTH8a/3INlEioEdhvJsosuP3bBNorjdcFwc54KPoCphnp0HaIqDzp1JSi9+D4AcS/PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608259;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Transfer-Encoding;
	bh=IqJ/I3SBmT+TlF1a1ITrU4MQI0I86wIjm69bETpMeHQ=;
	b=b5G5PReTU9hAl026/ZkUZc6jFgvihSuQiucLVys22f6bdpLSBM4kcX45KPxFasMjhI+7
	 9Rg+YZM19du2SzQOLCMAQ3++pt2Y94y7s+oFT17ktl0VnCYNQeNKzpjtAYFX3V8WuC45b
	 4wepK0e3JocLwrmTk1bAZcjbNBqvsPW+MbqxClunjLTMPeOx04mFb2N27C8pDk1kwGNdP
	 QcKNhZrg230PNs3QJ5gwpNI876GCfk3lD3u3nhx4SW8vdh8hkNjuMKiB+AUgWdfOFZjwv
	 Zgghv/dIvcKCSnU4e6p9xtx25wKb4GSOdi5L+0PRxSKjhzCKdqkWN/dbChpqzMgFzgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Dba735RI;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9E07606A680
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 01:50:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9E07606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Dba735RI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796608258;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IqJ/I3SBmT+TlF1a1ITrU4MQI0I86wIjm69bETpMeHQ=;
	b=Dba735RIIwI7CSZTSNuScIGyKrnhqyXWpiFQkgwEwJZnvTPnMIqma96UTCx3w8V1eteu3G
	dFr/cQV3ECPVLSgz9m8bXYxB0KaRLHlok0DuHcBYmbt77z2qhHe8gmDbzkodQ9oi6NSS1y
	dJqI4+mpWaBmShtMWLjL44EJPz0ROhA=
X-MC-Rep: binary re single
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-193-o3IE-_LLMYOtM_KsuQ1HUw-1; Mon, 7 Dec 2026 01:50:56 +0000
X-MC-Unique: o3IE-_LLMYOtM_KsuQ1HUw-1
X-Mimecast-MFC-AGG-ID: o3IE-_LLMYOtM_KsuQ1HUw_1796608256
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9213659143bso59506426d6.0
        for <imx@lists.linux.dev>; Sun, 06 Dec 2026 17:50:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796608256; x=1797213056;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IqJ/I3SBmT+TlF1a1ITrU4MQI0I86wIjm69bETpMeHQ=;
        b=DtkNt0d9K1noFbAx7fiRJGGbxWeC0qNoEZeriJgemcdDerHsVjzVkgy5kzGOLq7e2P
         S8PVNohYEE1AlQGLJ7cO5qCthZvzNSUm+MnwggxsEmIsAIKqh/RoglU+g8kVqEH7ZLiy
         CQ6Ima4iCRdewIOR1OI78TwKttuLsTqThGLFbl2TWn9ZTvkbITwFI/HikSYvwYrAGH0+
         wVLPU7WbqCIg6m9OSW3YdaO54FqnzTFJo2uuOOMOQeh80eBGrIexzagjVz8bNv0mKu+K
         UxgSt9266d/iPlKBkPRemQoB8N1IONa7i3I2egFFwHHBxYVsl51nlJXi+64kUhzmdRF2
         CFiw==
X-Forwarded-Encrypted: i=1; AL+hErELCBa+aOzEpUq9tpgsaRhDwSkZfPUA/GwQHPZPGn0jPq52QXlRNyu/SOE3k+gBvRMuL68=@lists.linux.dev
X-Gm-Message-State: APuU4Z9f5liLU2CuaIGYjq5EnMncUqAGzHGMtmlqjXsP4Ofa0g9cT7/1
	bq09oN2O3FnLls/RRcwKzh+LHmGloFiek+8lmQpVoG1Nb+c7tVhNrSzZw1CMz1YPLirg4FSjnQz
	dh3WbGjEUW4NyjtWDJaIP+cWhUlkJrq+lfeXcbKQW2rJK+RtQK8o3EA==
X-Gm-Gg: AZFdTZc5Lu0FKJay/TKtnkxHp1bFEmHk5O2A09NY2DZv2/ps+j4QhZN2SGFSM13bMXZ
	MbMDGGdQ2hbW5tpLe4N8k84SGamZO1hoMWWh2n+ZCZWunZ1DxA/lZtsoFem97rE/fvJst2y3RbV
	OpFsXEIeqAxMRX8zOgeU35wYMRoulsc40gtHSExmzvTIeI7KPnOpZ43I68cB1N5JEMIZW/FPFIH
	/jjcg5iZH0NjfS2dzCZ/K/lRro8vW4/PQ/ZPmvkX5AqN7b4pwdVp1HdzUixSoGiG5P5VB3I1B6h
	dKb3Zq5wG5S80nOy4Mpx70G/9WIiRbowCu1gUlANV2cmCyqrBD9XwhydvMpmT0jFQ+pydSF5Mn5
	L9//3N6kgk5vQuex8zqmCQCp601zlNreCqFO5VetbjI9iSVoUp7gBYcBbeViJ5gKzpd8eDvJh5r
	toC0D+aC8Z49RE1xpuyV46O7Opw0aK7XbzMnDc8KZW5k8zIpD7kNSkSp5N
X-Received: by 2002:a05:620a:272a:b0:94a:b4d:b085 with SMTP id af79cd13be357-94a82676d15mr1277874285a.11.1796608255658;
        Sun, 06 Dec 2026 17:50:55 -0800 (PST)
X-Received: by 2002:a05:620a:272a:b0:94a:b4d:b085 with SMTP id af79cd13be357-94a82676d15mr1277871285a.11.1796608255060;
        Sun, 06 Dec 2026 17:50:55 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb (c-73-183-53-213.hsd1.pa.comcast.net. [73.183.53.213])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f389ccasm805771485a.2.2026.12.06.17.50.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:50:54 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Date: Sun, 06 Dec 2026 20:49:41 -0500
Subject: [PATCH v4 8/9] interconnect: configure all providers to use
 dev_shared_sync_state()
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-Id: <20261206-clk-sync-state-v4-8-5990a685ecc6@redhat.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1245; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=S31xnCOz9xauZ3M+xN4gwMnEe3rDF7yPNUYA47ZAChU=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFBG6E7lqzJax8+9aJG39x65UcOSYntnTlwalnbyx8n
 6CbzMsg1VHKwiDGxSArpsiyJNeoICJ1le29O5osMHNYmUCGMHBxCsBE5i1lZJjZsudh67SN1RzL
 E2SPHY40/LqOv9qKcZr4/+j0FfrhD3oZGRb0OzL0XEmb6ba9V7nRyGH+fOd9G1a9kA8w1nadxdz
 PxAYA
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 5PqHjAacz10nrRfma0XjGP-Jt3h6YVsekK_CVJTEFzg_1796608256
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

Set in the core interconnect framework a sync_state callback of
dev_shared_sync_state(), which is used instead of icc_sync_state() since
a single device node can be a provider for several kinds of resources at
once (clocks, interconnects, power domains, ...), but the driver core only
allows a single sync_state callback per device. Rather than have each
framework install its own (mutually exclusive) callback, the clk, icc and
genpd subsystems all use this one shared callback.

Signed-off-by: Brian Masney <bmasney@redhat.com>
---
 drivers/interconnect/core.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/interconnect/core.c b/drivers/interconnect/core.c
index 88b9f5552587..ac719026edc9 100644
--- a/drivers/interconnect/core.c
+++ b/drivers/interconnect/core.c
@@ -1203,6 +1203,10 @@ int icc_provider_register(struct icc_provider *provider)
 	list_add_tail(&provider->provider_list, &icc_providers);
 	mutex_unlock(&icc_lock);
 
+	if (dev_set_drv_sync_state(provider->dev, dev_shared_sync_state))
+		dev_dbg(provider->dev,
+			"already has a sync_state callback; it must call icc_sync_state()\n");
+
 	dev_dbg(provider->dev, "interconnect provider registered\n");
 
 	return 0;

-- 
2.56.1

