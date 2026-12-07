Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796608252;
	b=qi/zvTfBYCO4xLeMJiemjH2opinNtQNRQcQE0Dl78lzXwcduCgWOPKZNgbRxJ2wcN8u0
	 czMdsdz1Vviy1jWSziDpufL0YK2UemrWtgJbCJZ8x3em3GjfXu/r7OdmKQb58CccYGTS4
	 VUHFFaqRWNqkipOZt7q24hzM3RiaDO1JUdFT7X9qCRy05m4sU0aoZzxqJpD4LHidstC38
	 cdh7RKHgDCyTUPQmAY/w8WKjtTXfXt9XeHENJPxfNr9KhiyIKGujOUrNt9XRNndN+aJQ2
	 GcN8deqTGpIIwx1OC7v/pWkVrmCf93IDv652Vp/I6JD+FIlTtJK11EEOQ+PXigcCujA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608252;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Transfer-Encoding;
	bh=zoE7cPqa5a0Z8Hbhh4eg3zK9hCOwz6Etue3NaKZ32Pc=;
	b=XKFJRjTE/dLzFN4SJ+d5zjzSeTRA4ehlztflPI6iodWZ8FjHbRCHEv0xHUvoJc3dLZ0s
	 EtsFiJ0dRMglBWeioiQTKV7Vwm47gvA0H14yNLnz29hJZxjJYhcNUTMKLvA3PFGHMunZY
	 ttsCVVxcBONYIz3RZDcNGJbVZ7/157l2MKkTA/P8uxT3HWTroXWrImgw3r+Jbhnqsetym
	 evNXgcmDSlOl+poI0952h0ESfTw0N8emnxdcy0XgVfT9OwOWwUr17huL4dpqKNQJdPi6r
	 U/iyTN/z/+PN2nXWZNwmzqO1KAoAFCGSFK5puYgagIDnDb5c0lkirpOhjr6Imipofsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YtkhXQOp;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A4E7606A682
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 01:50:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A4E7606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YtkhXQOp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796608251;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zoE7cPqa5a0Z8Hbhh4eg3zK9hCOwz6Etue3NaKZ32Pc=;
	b=YtkhXQOpud1ryET1mzuUnymTA9ph/67cUevb2hmHeJZnN2RPmySIt1kFxcQuX7swMq56qc
	hFHrI69AckPTTKzCKxT0hxLyIIG3AlU4dkbBKCU6W22MRJawJwXiXlSZL1ykjjUL/7xz4U
	9SPi67qnfbybW19unBGszP+HgBh83Vg=
X-MC-Rep: binary re single
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-618-O723-GfzONq3rB7A14yFbw-1; Mon, 7 Dec 2026 01:50:50 +0000
X-MC-Unique: O723-GfzONq3rB7A14yFbw-1
X-Mimecast-MFC-AGG-ID: O723-GfzONq3rB7A14yFbw_1796608249
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55e5b2b411cso6249651cf.2
        for <imx@lists.linux.dev>; Sun, 06 Dec 2026 17:50:49 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796608249; x=1797213049;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zoE7cPqa5a0Z8Hbhh4eg3zK9hCOwz6Etue3NaKZ32Pc=;
        b=CTky5+6zj+GaCnvKYVhDaB6g2PhlE/SGgLrwz1dDck+/HF/QgqegcTSMY99LPON6tq
         u26wD7MlGYoEu4YGi4QSG/umQuXP8j+8aq98Gqt/QCz3a71o1P6Qu1IM3cJVGf0L2wib
         Hzh18jsqP8SUG3/vP0WGLROmm1iPGkwL004baZrnfu9uc0cU2RACgRl2QCWwhAqDffyD
         iJt+bZjpr9+itc8IRCQG1ZDb+KV2kFHbPBFWX/rX0N8yAAGpGc8S37Ll3iA4q9N8W3gu
         iF94yFFfJACAWpz3sCwYlRiujX8HU2dpqF7n5M4GdXioipFVswFsW7EftO33/YvDliJ/
         gGxg==
X-Forwarded-Encrypted: i=1; AL+hErE5FwJf84O/k1ksHhg3f6g1XYAvLEoZ9t7wVZW4WKjeiiPQpH5CzhnzRe2OTC+P9wrZRgY=@lists.linux.dev
X-Gm-Message-State: APuU4Z/BXONdPy+UTc3mIjGrxeghnkjPd72pTB+abkkQBfBx1aNvgPFm
	5JLNPer4HlCs4f/jSeQk68SvH9yvzGt0/m0FtBVQCTgzQwlFaFygs5wjEIL3WpTIrTpXAVvpdXg
	GAVTRjzvKTs8eFR1sFWozlT/cpM3a2l9/XmVRseJ4nZtBImp9oMuL2g==
X-Gm-Gg: AZFdTZf8wk2/czxdYE3V1Bj2aX6Avfoa9V7lWEXtEiO1pUTIbOYJoYfpKeHIIipYmvT
	Qncy/cSQTC3al+m+Xrnj2VUHvACsghZkow9pEnIlOwBy8Fca3g7m6/W5tSihMibzCptc0qp1vNv
	gXq8DvzilPlQmDsqjFdCh8IwMy5MQiaHXLDPPVaFMHLHArXI0pQfPd/rvv3vjev1/D1+nasyFNW
	Nwseg1zYtDjJ9cRf0VZztDh/1bFwMsgNNd+eNYJz3m1FLdmBReGxT7wBmVVdOVye6F33qa1+dBL
	Q11liCUSdA7PoM+7TQnGhMTmfF16Cd8krpI0E0+N0+v+9weW3bS3v9RzNW4Dk5845dZscNRMt1B
	c8EXe40JoCNWgIsrY7HJJzWupHpFTkRKVCupcDfepTKrrwwKxuRgIAvtpng8quQNnccE+FZhYns
	Utr5yJjLAc1ROxJovCh19wdBhD4lfajjpfpFji3Kut8h7BVq8ZsnC6GJnx
X-Received: by 2002:a05:620a:6f06:b0:949:8bd3:544d with SMTP id af79cd13be357-94a82ddac9cmr1161798185a.58.1796608249156;
        Sun, 06 Dec 2026 17:50:49 -0800 (PST)
X-Received: by 2002:a05:620a:6f06:b0:949:8bd3:544d with SMTP id af79cd13be357-94a82ddac9cmr1161793585a.58.1796608248529;
        Sun, 06 Dec 2026 17:50:48 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb (c-73-183-53-213.hsd1.pa.comcast.net. [73.183.53.213])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f389ccasm805771485a.2.2026.12.06.17.50.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:50:48 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Date: Sun, 06 Dec 2026 20:49:39 -0500
Subject: [PATCH v4 6/9] clk: qcom: remove icc_sync_state() callbacks
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-Id: <20261206-clk-sync-state-v4-6-5990a685ecc6@redhat.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4818; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=RLvw8UyEqDWcA7I9HPidKeycknEDY71wY3/D6Y/7Ulw=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFBK4rNEpxz/AK9pux4Xz+Pr3XqzfcFOnQnbCnJn0J7
 +mYlOUrO0pZGMS4GGTFFFmW5BoVRKSusr13R5MFZg4rE8gQBi5OAZjI91xGhh+ijAU7axWnWD/b
 NGOb4sud38+Gvvx1i8llx78o9wcTrX0YGe7EvnO/k/S8qFb8zZHZs/+8W/mXW1kh9YPj7l+CD6f
 sSOMAAA==
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 7sbXFR2l76f8eQ6mC7c7dhc0OliJcI-nMpwa15AKt3w_1796608249
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

Some Qualcomm drivers currently call icc_sync_state(), and it's no
longer necessary to set this up since the clk core framework already
configures all providers to use dev_shared_sync_state(), which calls
icc_sync_state() and clk_sync_state(). Let's go ahead and remove the
icc_sync_state() callback from the qcom clk providers.

Signed-off-by: Brian Masney <bmasney@redhat.com>
---
 drivers/clk/qcom/apss-ipq5424.c  | 1 -
 drivers/clk/qcom/clk-cbf-8996.c  | 3 ---
 drivers/clk/qcom/gcc-ipq5332.c   | 1 -
 drivers/clk/qcom/gcc-ipq5424.c   | 1 -
 drivers/clk/qcom/gcc-ipq9574.c   | 1 -
 drivers/clk/qcom/gcc-ipq9650.c   | 1 -
 drivers/clk/qcom/nsscc-ipq5424.c | 1 -
 drivers/clk/qcom/nsscc-ipq9574.c | 1 -
 8 files changed, 10 deletions(-)

diff --git a/drivers/clk/qcom/apss-ipq5424.c b/drivers/clk/qcom/apss-ipq5424.c
index 1662c83058bc..1a2ee0ad164e 100644
--- a/drivers/clk/qcom/apss-ipq5424.c
+++ b/drivers/clk/qcom/apss-ipq5424.c
@@ -248,7 +248,6 @@ static struct platform_driver apss_ipq5424_driver = {
 	.driver = {
 		.name   = "apss-ipq5424-clk",
 		.of_match_table = apss_ipq5424_match_table,
-		.sync_state = icc_sync_state,
 	},
 };
 
diff --git a/drivers/clk/qcom/clk-cbf-8996.c b/drivers/clk/qcom/clk-cbf-8996.c
index 0b40ed601f9a..5adfd77c1822 100644
--- a/drivers/clk/qcom/clk-cbf-8996.c
+++ b/drivers/clk/qcom/clk-cbf-8996.c
@@ -249,7 +249,6 @@ static void qcom_msm8996_cbf_icc_remove(struct platform_device *pdev)
 
 	icc_clk_unregister(provider);
 }
-#define qcom_msm8996_cbf_icc_sync_state icc_sync_state
 #else
 static int qcom_msm8996_cbf_icc_register(struct platform_device *pdev,  struct clk_hw *cbf_hw)
 {
@@ -258,7 +257,6 @@ static int qcom_msm8996_cbf_icc_register(struct platform_device *pdev,  struct c
 	return 0;
 }
 #define qcom_msm8996_cbf_icc_remove(pdev) { }
-#define qcom_msm8996_cbf_icc_sync_state NULL
 #endif
 
 static int qcom_msm8996_cbf_probe(struct platform_device *pdev)
@@ -349,7 +347,6 @@ static struct platform_driver qcom_msm8996_cbf_driver = {
 	.driver = {
 		.name = "qcom-msm8996-cbf",
 		.of_match_table = qcom_msm8996_cbf_match_table,
-		.sync_state = qcom_msm8996_cbf_icc_sync_state,
 	},
 };
 
diff --git a/drivers/clk/qcom/gcc-ipq5332.c b/drivers/clk/qcom/gcc-ipq5332.c
index 4625b447c235..042d2a8017a1 100644
--- a/drivers/clk/qcom/gcc-ipq5332.c
+++ b/drivers/clk/qcom/gcc-ipq5332.c
@@ -3307,7 +3307,6 @@ static struct platform_driver gcc_ipq5332_driver = {
 	.driver = {
 		.name = "gcc-ipq5332",
 		.of_match_table = gcc_ipq5332_match_table,
-		.sync_state = icc_sync_state,
 	},
 };
 
diff --git a/drivers/clk/qcom/gcc-ipq5424.c b/drivers/clk/qcom/gcc-ipq5424.c
index 32243e110b27..c606a22c80e9 100644
--- a/drivers/clk/qcom/gcc-ipq5424.c
+++ b/drivers/clk/qcom/gcc-ipq5424.c
@@ -3311,7 +3311,6 @@ static struct platform_driver gcc_ipq5424_driver = {
 	.driver = {
 		.name   = "qcom,gcc-ipq5424",
 		.of_match_table = gcc_ipq5424_match_table,
-		.sync_state = icc_sync_state,
 	},
 };
 
diff --git a/drivers/clk/qcom/gcc-ipq9574.c b/drivers/clk/qcom/gcc-ipq9574.c
index 6dc86e686de4..491e27f8d78a 100644
--- a/drivers/clk/qcom/gcc-ipq9574.c
+++ b/drivers/clk/qcom/gcc-ipq9574.c
@@ -4134,7 +4134,6 @@ static struct platform_driver gcc_ipq9574_driver = {
 	.driver = {
 		.name   = "qcom,gcc-ipq9574",
 		.of_match_table = gcc_ipq9574_match_table,
-		.sync_state = icc_sync_state,
 	},
 };
 
diff --git a/drivers/clk/qcom/gcc-ipq9650.c b/drivers/clk/qcom/gcc-ipq9650.c
index 8c09a757c11d..376a39e408ca 100644
--- a/drivers/clk/qcom/gcc-ipq9650.c
+++ b/drivers/clk/qcom/gcc-ipq9650.c
@@ -3536,7 +3536,6 @@ static struct platform_driver gcc_ipq9650_driver = {
 	.driver = {
 		.name   = "qcom,gcc-ipq9650",
 		.of_match_table = gcc_ipq9650_match_table,
-		.sync_state = icc_sync_state,
 	},
 };
 
diff --git a/drivers/clk/qcom/nsscc-ipq5424.c b/drivers/clk/qcom/nsscc-ipq5424.c
index 5893c7146180..23b9d37da550 100644
--- a/drivers/clk/qcom/nsscc-ipq5424.c
+++ b/drivers/clk/qcom/nsscc-ipq5424.c
@@ -1331,7 +1331,6 @@ static struct platform_driver nss_cc_ipq5424_driver = {
 		.name = "qcom,ipq5424-nsscc",
 		.of_match_table = nss_cc_ipq5424_match_table,
 		.pm = &nss_cc_ipq5424_pm_ops,
-		.sync_state = icc_sync_state,
 	},
 };
 module_platform_driver(nss_cc_ipq5424_driver);
diff --git a/drivers/clk/qcom/nsscc-ipq9574.c b/drivers/clk/qcom/nsscc-ipq9574.c
index c8b11b04a7c2..05a4b517718b 100644
--- a/drivers/clk/qcom/nsscc-ipq9574.c
+++ b/drivers/clk/qcom/nsscc-ipq9574.c
@@ -3100,7 +3100,6 @@ static struct platform_driver nss_cc_ipq9574_driver = {
 		.name = "qcom,nsscc-ipq9574",
 		.of_match_table = nss_cc_ipq9574_match_table,
 		.pm = &nss_cc_ipq9574_pm_ops,
-		.sync_state = icc_sync_state,
 	},
 };
 

-- 
2.56.1

