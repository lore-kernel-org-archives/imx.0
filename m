Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798180976;
	b=vUxIJ3iF4o7yUxepPAx7zMbbBDWGvHMk2IsJTZeW4z6o3ZNtWtn/ViVW52yfIQodVONs
	 9jHsnZDhrx+F/ecgtpW03inzLZkeafVuLS6x96w5j43pLyInjIMnR8oYlGyjUjPm8JTRG
	 /4BC2fTcsBVwvSgitHGKr7zVkvAgLGklwSwdGtOfm54Bp4uxTwHh/BV86QG4veKqODN9E
	 lshjmNH3GfhkTRq4yGWY52mFo5K52ltI/9ER8RTjP5B60raUve6a+gyQ3WiOglI0ACpCA
	 GD78GPujwF5EVCzvnUq44phdnU+6PxeFHt7QClQx5SyYgq8kOfEGk2rpGZCbL6dzcZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798180976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jJ1SRfArGmwYTHmHA0hzVDvqxPRyP8kIAjX4KGbu9/8=;
	b=FOA5s/gVFRRp8MAykZvWYD65y99Mso0n89vYyxroXMVOMBsjwmTpuy62hGZkSFwXCjNN
	 zAOnfom3jZKZy9JBa20g+s9u84gsPVeFs5w+U1CU0fM2exf/Q4PZqqSo45K+yGyZz5pqw
	 IaMpXSpo0wNTQxfIffyrn+MxDH0waCz9NGUfXB1HuUver7CfHL/kbLEa994JuTnDH3Tgv
	 LSx/xfRIxNYei4rMafKvrcT2M4z2JXaidgHvA6Fce2hjZ5yLACqQVANuc6v6AEb0D0R/y
	 0E9FfdPjYvzGcHld5UVYNH/xQUphUf/ZS8fvUKlB3KFpKc0BER9rqkveMBuygI77nkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="k3bk/ul6";
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC944606A320
	for <imx@lists.linux.dev>; Fri, 25 Dec 2026 06:42:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC944606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k3bk/ul6
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386bd881d39so4215376eec.1
        for <imx@lists.linux.dev>; Thu, 24 Dec 2026 22:42:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798180975; x=1798785775; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jJ1SRfArGmwYTHmHA0hzVDvqxPRyP8kIAjX4KGbu9/8=;
        b=k3bk/ul6xGkiTR3cyrZFH1km8C1/HNgTYGg7g12+VMQEUB5YDxwhpVBDtPTQUScnJd
         ApaiJyoYuCI6ryRFvLr9dQwlunGUyeDHkct9PLfVo0HOqO7Fe0z8kN37ZUGbrFE0sW9x
         +YyPwwfZo6lZHTLBycDsrgek9cI8YnPaFNNCxDjOUCr/DjZ4EWH5POMFUZLsRcQh1Q07
         dJQl7SK45BQUDLJt874Zvupbss66jJClMQEndOUAha2p019KQam0k+Pt/OGF/+O7dnoc
         yu+wePB1p0CAAOC0uB3CHuAlsxJ0ap9rsxlo6zYPNZ8YGw3Vup7B2b+a4iX5NDrt7TO7
         l1bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798180975; x=1798785775;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jJ1SRfArGmwYTHmHA0hzVDvqxPRyP8kIAjX4KGbu9/8=;
        b=kPADnGag6Ne7j8TnkNboEHyFOeBgsAd9elvygOp13XjItnv5dC2Ng7txVG9GUiJtG7
         obtKjdpyMpaLVkkebtGLeXaDkOH0d0ZM6WzmCNLu2DXYg1m0VPoIMJ7wddj7MSL0ze5x
         f3a/sN7bsiPaQBz89mVglh6z9M6bQDpNiEYiYdfHmGI3STIh8wZEC5PDH+R8jIAIs6E4
         PnPLzBEXUesQTlXVsODn7SUAyxDJjZdTmQUqJPAL++h0CjxiPnQjV7eue0cUx1Kyfgnt
         Gj5OQ03j3tjm68kzukNM3cg3QlwkFFm6pI4SgMQBaOkwjeHQE6agdnWK1iDX15v0b2sL
         Adug==
X-Forwarded-Encrypted: i=1; AL+hErF2NZccv/P69B4w/Ztx7ut1J5jNc5OshUfLUk1EiADKR5zGKwI/HhZ0Ma1FHF5TXgwMdQ0=@lists.linux.dev
X-Gm-Message-State: AB4q+uH/n5i5YNDrAXNL2Snahcugj89gWg7cGPbdVCU3RkybP6HmhBZU
	JrxiATPdA2BGV+Hli2N7RnYzmvsmqYfmo6tWeGud+TfNlh36D9mRfz9E
X-Gm-Gg: AZFdTZe/0cqv7S0/iq3nU3FeShMrqTRNC8baLi61VuBMjwZC7IxKIbLkRcoLv7nKSGU
	5QgI2mltx7D/fhsAUSjmDVARHeRA5XTc0V9JGkW3Eo+St7l6WHgkuP/jumcTF1w1FweelJcLn5S
	yPuiQixQOce1i0/mJgzfj8QSMz43D/rTsUrE8LVICW31pW3iq42U0r3LVgV+PlSqnmnVDM9o5WQ
	Y9NfHR5qhHy1GSvtRJFrBwRBJ4ZQ0DSRjdbY1RRwQh0/CNOhVOr/iX5J4AlKUNcXt16yo22rowk
	iqZbQIBiBoMIfaU8FvRc/4ChrQUdg+LZX7qAp/vXB6bLjtfbc6Hqn8VadeKnY6afoyL4qJmcC6s
	VBi5srndg+nwXhkwoN6uTO2nNEvRC8yXkzw92dMFK6WU3aIEPyWMKq/cGUuMUZ9C2hXyvK6WD9a
	Jmbm7jcRRXucqUneh3gzkhrvkJqAWbUZqy2U2HK+kQHbZP5pkJXXFRVMQUSm03RKLFs/3F9rHrI
	6s52z8spU9dxz/lnJc/ihg3ecJAAE1/flKKPLXzkfWOTPc94r8RL1Bi0zdPVmm+9MY3hc4rXLPu
	nDofFG3MgCN/CL/llf5Qlxe6yQv25NITCztx+Xa9eo/ajqI=
X-Received: by 2002:a05:7300:8c2c:b0:38a:44df:5d21 with SMTP id 5a478bee46e88-38b27905219mr15134119eec.25.1798180974751;
        Thu, 24 Dec 2026 22:42:54 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d065532a6sm23124141eec.25.2026.12.24.22.42.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 22:42:54 -0800 (PST)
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
Subject: [PATCH v2] thermal/drivers/imx91: resume device before devm clock teardown
Date: Fri, 25 Dec 2026 13:42:46 +0700
Message-Id: <20261225064246.147738-1-congnt264@gmail.com>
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

Replace devm_pm_runtime_enable() with pm_runtime_enable() and a single
devm action that resumes the device, disables runtime PM, and then drops
the usage count with pm_runtime_put_noidle(), so the clock stays enabled
for the remaining devm teardown.

Fixes: c411d8bf0699 ("thermal/drivers/imx91: Add support for i.MX91 thermal monitoring unit")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
Changes in v2:
- Hold the runtime PM reference across pm_runtime_disable() in a single
  devm action (replacing devm_pm_runtime_enable()) so teardown cannot
  re-suspend the device before clock cleanup (Sashiko review of v1).
- Link to v1: https://lore.kernel.org/r/20261224170934.1874273-1-congnt264@gmail.com

 drivers/thermal/imx91_thermal.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/drivers/thermal/imx91_thermal.c b/drivers/thermal/imx91_thermal.c
index 081e9f812886..834f4cc739e7 100644
--- a/drivers/thermal/imx91_thermal.c
+++ b/drivers/thermal/imx91_thermal.c
@@ -172,6 +172,19 @@ static void imx91_tmu_action_remove(void *data)
 	imx91_tmu_enable(tmu, false);
 }
 
+static void imx91_tmu_pm_runtime_disable(void *data)
+{
+	struct device *dev = data;
+	int ret;
+
+	ret = pm_runtime_get_sync(dev);
+	if (ret < 0)
+		dev_err(dev, "Failed to resume device (%pe)\n", ERR_PTR(ret));
+
+	pm_runtime_disable(dev);
+	pm_runtime_put_noidle(dev);
+}
+
 static irqreturn_t imx91_tmu_alarm_irq(int irq, void *data)
 {
 	struct imx91_tmu *tmu = data;
@@ -311,7 +324,8 @@ static int imx91_tmu_probe(struct platform_device *pdev)
 
 	pm_runtime_set_active(dev);
 	pm_runtime_get_noresume(dev);
-	ret = devm_pm_runtime_enable(dev);
+	pm_runtime_enable(dev);
+	ret = devm_add_action_or_reset(dev, imx91_tmu_pm_runtime_disable, dev);
 	if (ret)
 		return ret;
 
-- 
2.25.1

