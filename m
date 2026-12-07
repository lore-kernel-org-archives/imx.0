Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796608249;
	b=s1jMUNKt3AtnX0P9MteE4gZxU/fhadeTRaM6EKbMWGAH679TdbSZSnQsDCwby4KmQcW1
	 8I3U+MctkxHOVVwYPKRUAUxxk4l3cCVlW0BTcFkfeX6ogsnPHr1AbyCxO8MPLRvuyCVIl
	 SS8REhAv+eOSydwNfinMP0lzUwT44SGsMS5Ah4Dp6p2hZ1ncztCBVZNbfRsF2B1RbTrNo
	 IexXnreoK85BTsgUIReFDXEPKT0LWxkuj/nBPN+UwcRDf7fbE7YL0G4s5sr3kizcdOOYg
	 xerCrjOii6I1C6MNkaFCJAfljEmyDx5zFPJePWSoXANWhO/qhT1/mYH/UbWMzipbglw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608249;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Transfer-Encoding;
	bh=2dgixKsLJneFk7nb0BNEKURYZg870fPb8RXhNGbOHHc=;
	b=ZmRTZyfshT7sDzO39aBs47An9YMgJYHafqBoXA1KbYF0043RnUuOwgz2ulO03qUooxnk
	 GUz5x1yMjMsY+fnJrBCkw2IO1V88eRmYXJ+0JmGTsc3OoKsYMAtrc/qulf45DRNWDPG93
	 cBfyBq25imCPuI57rrM50EgQrLOlWliZ2M6Tcexz9dmJi/K7k4Tja/5LeHd35+8DMBYUq
	 rVfR5baD0kwjmbpEzrGAthql6JrW8YmJQGSYC0trG1wIaglKZNNu13wgjpCrpf9L3idDi
	 YpDNCMR3qGJwoUoadbVDwvP0sftOoxYlz4xsZmjxpUdpyKHx3KA9tdFz1qT3KZupeeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dpVMAHZh;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB4A1606A326
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 01:50:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB4A1606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dpVMAHZh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796608247;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2dgixKsLJneFk7nb0BNEKURYZg870fPb8RXhNGbOHHc=;
	b=dpVMAHZhaHB1grVfmaan092J2jlft/MQuAt14vimN8jQbPVA242dwkYtZGVXbSU8sgAIK4
	lawjnCDMKFLUkZAqT34ipOrQ2+Rvn56Yq+4y7Hdeto1vsDwL9+i05Um0pkbuB8ikngCOKQ
	+i2aENdEId9svuaiZpxAgAw793WROVA=
X-MC-Rep: binary re single
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-399-LGva4iQqNWm-M1YnAeCZ8w-1; Mon, 7 Dec 2026 01:50:46 +0000
X-MC-Unique: LGva4iQqNWm-M1YnAeCZ8w-1
X-Mimecast-MFC-AGG-ID: LGva4iQqNWm-M1YnAeCZ8w_1796608246
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93cb7f9bb86so538645785a.2
        for <imx@lists.linux.dev>; Sun, 06 Dec 2026 17:50:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796608246; x=1797213046;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2dgixKsLJneFk7nb0BNEKURYZg870fPb8RXhNGbOHHc=;
        b=EF/cJkIvuil3QvIKf0hKaEbkJEspHNDyE1Q4p3MIDJsed91XLRhm/M0i7tJi7kZXuG
         0mRpMytGDIke3+8ciVIreyt9culoFQZtxFjWScTztpPkZiHX2G1onRgwO4LlB3TdeAxq
         vE+TQuBDKVtLnXS8XU82LFm+mn682twyYrr/bk+1f9cVqtcgUrjrW2kq09F4Xg2mnTER
         kRzln0dGffsJeKmzmFNB/kxVAbh5Vrkk5dfoBhOaKAHIlAH7R4me0pHMYYdGhZyAGygG
         upPk7RIb3HM7Gw5YFJtqxpIjyPhXyfUiwDICLolZTeGtdkHlxoclelpwBbtqdGamTRI6
         SVlw==
X-Forwarded-Encrypted: i=1; AL+hErHcf1gwJbZp8IDb6ycdJJdISwKcDuEciwhaDWKQgqL1uHNgk+O7xzSe5yXaf0W5pmD4M0Y=@lists.linux.dev
X-Gm-Message-State: APuU4Z+7PFViUGfjIe8c786kCMjHbuCDm+sV8WbcYPXRYknzSiAeJqEj
	+4sDomLiSjDWGhDzGLL/oFaS9sMIlocWF4ZfE5gHno9aOXxYEqX7Ko6yVFH8/S5rq9sXXGObgyz
	w5TB52czvMsyMRobSt6W5GgZqprleNW2kR6mLfOX8jFF9XHgSCv0fJg==
X-Gm-Gg: AZFdTZcknM8ky3ukbjkWmX68eO5jZ+sEcIoWk0++tm7zrA0uV4QL1F2qGDVbQJ2cukY
	ghAOnviEmmqFdp5fa1JwEU9yqG8dXChvBpV7UcZlmaPKndi3LqN6p8dItaKrtzLMH0msQ7aE5do
	Fq0fSi0Ig8KKSp3wprGJfxEbJCzPTD9Bd+ALYJqtXONayR9oYrl+LjJzv/6hhkiklsFd5SHaJY6
	GpolTtlpQRL0AmujSC8LZJqanRBDV8WnKTJmj8XTSsP3XH6Sao8a2RkQXwkFnkQwQehQnYPrtd6
	BFUCQPbcWvqfVMSeScbLf+Zv+Ym2DnrvObTPWgPo5jSwu9Pqs2D2zIYGNT8p137fwTl/HQ1l8NM
	SL3j6sCRVTvhi8ufyh9O8qJqXWBn44WeUXZKd6dsFu1AqVaLbyPcR1tzI+Poy8kAD1QtdXVziqG
	lgbo642RWgkJDqnLGAHmwxZN7RBzk9ig7lmNdTmavOClXG27XGQTOcjwxM
X-Received: by 2002:a05:620a:2610:b0:949:71fa:5b0f with SMTP id af79cd13be357-94a82f1d96fmr1298551485a.61.1796608245662;
        Sun, 06 Dec 2026 17:50:45 -0800 (PST)
X-Received: by 2002:a05:620a:2610:b0:949:71fa:5b0f with SMTP id af79cd13be357-94a82f1d96fmr1298548585a.61.1796608245229;
        Sun, 06 Dec 2026 17:50:45 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb (c-73-183-53-213.hsd1.pa.comcast.net. [73.183.53.213])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f389ccasm805771485a.2.2026.12.06.17.50.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:50:44 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Date: Sun, 06 Dec 2026 20:49:38 -0500
Subject: [PATCH v4 5/9] clk: set sync_state callback for all clk providers
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-Id: <20261206-clk-sync-state-v4-5-5990a685ecc6@redhat.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1444; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=m9WMADNBpgy30H8Y0aUNrE2PAVybLrdGZDD6Axyxp2M=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFBK5FqS+RPu/hzacqqs03e/nZlurji+YFsn1NvmXFw
 fFs08VtHaUsDGJcDLJiiixLco0KIlJX2d67o8kCM4eVCWQIAxenAExkQy0jw/z5zOYSl9VUpmho
 cnPtvLDOdfVO0/t356+TNbr6lLtXlpOR4ZbAp02FKziEg6srOKeuWyW7yOCsmtisJGaTxqWsiSk
 JzAA=
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 6GDZn4TmKrmwkCYAoKtn8NruJ7BSfmDNzpKxSs7d-dU_1796608246
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

Set in the core clk framework a sync_state callback of
dev_shared_sync_state() for all clk providers so that unused clocks are
disabled once all consumers of that device have probed.

dev_shared_sync_state() is used instead of clk_sync_state() since a
single device node can be a provider for several kinds of resources at
once (clocks, interconnects, power domains, ...), but the driver core only
allows a single sync_state callback per device. Rather than have each
framework install its own (mutually exclusive) callback, the clk, icc and
genpd subsystems all use this one shared callback.

Signed-off-by: Brian Masney <bmasney@redhat.com>
---
 drivers/clk/clk.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 2b983fcda3d6..574a2609a5f7 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -4556,8 +4556,12 @@ __clk_register(struct device *dev, struct device_node *np, struct clk_hw *hw)
 	core->dev = dev;
 	clk_pm_runtime_init(core);
 	core->of_node = np;
-	if (dev && dev->driver)
+	if (dev && dev->driver) {
 		core->owner = dev->driver->owner;
+		if (dev_set_drv_sync_state(dev, dev_shared_sync_state))
+			dev_dbg(dev,
+				"already has a sync_state callback; it must call clk_sync_state() to disable unused clocks\n");
+	}
 	core->hw = hw;
 	core->flags = init->flags;
 	core->num_parents = init->num_parents;

-- 
2.56.1

