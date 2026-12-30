Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798643927;
	b=Szuzyde9zsLcHbJIiue45trzXX1CKAKIocyyLdmISzpSnJXnSHLaNQmWxoMpLSeI3YoR
	 scpy1Xuac/QHb03rmjGwZdo/27jzLIPoPsPbfO++129+epCoU3bkSljU+yeHE0pmfLHnG
	 rNkKwBclDTmnjNDXzggLxyhPjJAAtU5WGMmpOnaDZy8YbQSN0RwlbbJGYeK3NPxN1DYdT
	 EY0YR9kUIQeXWb8d8b6nYK0COcH50r6c8EKgPDQ0BtsHRfkOUpSnPRo+86Nx5W6x7YwCJ
	 jtdSLxiCz1/etARBKTnds3/maonWPjGGKD7NMNupmFI5qZ5HftnhGl6yaykhLcseshQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643927;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=oCIyL/Nw+KgZDTo9rBp8x5h97Nxs3G586TgAhJ7Ur2E=;
	b=tqmpVWBh/WVbAtaa1fxcTL3g8xrQ5aQW9+NgPkiLSZBYGpBAgymHyAWxOtRQ2wh5l+QR
	 i2EJvh5TrUVG0GFIHfuBc3LPGCGMOywBYRx1Fvxyy5gK1vTXJkjkox0CkCHPi1qLYyV73
	 //POm7LJE4nDQmuwUPwqJbGi66mrIKjJ4M00mZiVUNlMavrTeqEl8NZMbb6RMqz/2pH8P
	 dwKPZFlojRr2fydFEu5rnYJbdMfzg/kEmwsTIibg0IKJvdca8Xn4pR2UdfYanhybdU/8l
	 I/t1a4cSp6x0D3SVFtdcAE8lkT4eJmRkGdcUqTAdhwSO3MLGK0f60JnAGp1S1xWgefw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=nmWcCYCi;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=p5FXQEiv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.2
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11386606A687
	for <imx@lists.linux.dev>; Wed, 30 Dec 2026 15:18:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11386606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=nmWcCYCi;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=p5FXQEiv
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; s=arckey; t=1798643926;
	 b=knZvC9kl+aXjUBOVfatT5TbAFhl9xU9Zfo6LmruWaCbHp0Shr/IUiItw4IFuweXUcdbMtuYDa2
	  g+uIlUV+fq6PjeocMYHdaBwWU5AxLILkvTxUzY9dF7yPyq4DykvIU/9lke6OMKHbf8BHRDUEa7
	  L6w5YZGACGQJNFYXJnRt5+g8V57xO1WqzndSxceekWkbN+nzxeaPvlmjKrSCzMX6ORDYN1n57y
	  BjtgX7ae7kZuIbjiikecJ+lIt7igUFrdG36kT1YZDn+an4QPiV+1NzL9wxyx1YLbz53u5J03PM
	  LmvWzpzQSms5xnxApojb/vtq9gK8AbrDVxO/CLHR+DSQ4w==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; s=arckey; t=1798643926;
	bh=WebkGy7xaCEDSoxJ1HfkkJ8fA4XJ/En72LYJ2UG4NVk=;
	h=Cc:To:Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:Date:
	  Subject:From:DKIM-Signature:DKIM-Signature;
	b=UNBMgT2UbaLPCEv4a0oLN8+xIoyZJVYz42S8BV41j9n8PDVw3oRa3aIsFSHDH91k2cYm/sFOZL
	  L3aykkGvSSqbSIz0XV3xxNl/TLcLwnFAuyARItJAeG4ChVaGMUnTacB5gbP/hp2aIdR9Kc67LU
	  Bi+wJBM32umb2o/8tpcYl/McqoJZhn37gzB8MUIUMhbFKZ+6SdSdb0euCzbQilZK8fA1QqVOO+
	  Eo+Wnl1vlMjKVt/f0nP35HfnmZ5n4y1Xzrh+zVM+YAL6ZcVC4SPs8AxjMXAPXnmYcaQ1bBlwVy
	  8/gwHMddg5NvAUhWVJGetARw8uleDc7ZkJ60BQFqYUJAHQ==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Cc:To:Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:List-Unsubscribe;
	bh=oCIyL/Nw+KgZDTo9rBp8x5h97Nxs3G586TgAhJ7Ur2E=; b=nmWcCYCiot5pgNE+vYG369TJVO
	VKV+ciV8yHRM0XexSghrH3yM2eDO1t3YuP7GsFmieySHTzjUlbUE5MlKoqJOAvX6VTwW7pAZ/JD4F
	pewj3wZ2xtv0n7yhry/oBwigmmQw59JgAqfwNsXJEV5G7My8h/qsXdgI94cVlfjalwuQ=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-dx93.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xivRn-00000002KUr-2egr
	for imx@lists.linux.dev;
	Wed, 30 Dec 2026 15:18:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Cc:To:Date:Subject:From:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=oCIyL/Nw+KgZDTo9rBp8x5h97Nxs3G586TgAhJ7Ur2E=; b=p5FXQEivQpFcMa0oW2KpbXvni/
	FWhU0anUe5+LVkqqHTuhamB8CshRxUP8nhbLYH0qnSZBICsGhrhHot3fky0Jmzslo9AKJ8igP5lhr
	DIQSCZyElMAZjiyFI3RCWsLZESBJMb/wdltyK7xRxt7J4sVlEYmsi5P8JUR1ZqCiNmEI=;
Received: from [87.15.232.140] (port=64769 helo=[10.0.0.1])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xivRe-00000000IDe-3oyW;
	Wed, 30 Dec 2026 15:18:30 +0000
From: Francesco Valla <francesco@valla.it>
Subject: [PATCH 0/2] Use non-blocking mailboxes for i.MX remoteproc IPC
Date: Wed, 30 Dec 2026 16:18:21 +0100
Message-Id: <20261230-imx-mailbox-byvalue-v1-0-91fa9742d547@valla.it>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMTQrCMBAG0KsM37oDTSwp5CriIomjjvRHkrZES
 u8u6vJt3o4iWaXA044smxadJ3gyDSE9wnQX1is8wbbWGXtqWcfKY9AhzpXjewvDKtyb0Lnkepc
 6h4bwynLT+lvPl7/LGp+Slm+F4/gAX8NDXncAAAA=
X-Change-ID: 20261230-imx-mailbox-byvalue-71a46c676c46
To: Jassi Brar <jassisinghbrar@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Ming Qian <ming.qian@nxp.com>, 
 Zhou Peng <eagle.zhou@nxp.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Shijie Qin <shijie.qin@nxp.com>, Hans Verkuil <hverkuil@kernel.org>, 
 Andrew Davis <afd@ti.com>, Beleswar Padhi <b-padhi@ti.com>
Cc: Peter van der Perk <peter.vanderperk@nxp.com>, 
 linux-kernel@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org, 
 linux-remoteproc@vger.kernel.org, Francesco Valla <francesco@valla.it>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2277; i=francesco@valla.it;
 h=from:subject:message-id; bh=WebkGy7xaCEDSoxJ1HfkkJ8fA4XJ/En72LYJ2UG4NVk=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNmmCvsPWEk8s5Q86ejn1yyqvfbjGlHG3Y0HdYvuai3Kq
 J6+8jBPRykLgxgXg6yYIkvIuhv39sw1/5a2gfERzBxWJpAhDFycAjCREz8Y/uf+umZqdti/ZOFu
 /UP8KTaT+SQDXn4LmjzpVM6jifzvo1MZGQ4c+HHvaoRU9eevL5ycOae8mBBp4JvWsWFyxLtS51+
 zYjkA
X-Developer-Key: i=francesco@valla.it; a=openpgp;
 fpr=CC70CBC9AA13257C6CCED8669601767CA07CA0EA
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - esm19.siteground.biz
X-AntiAbuse: Original Domain - lists.linux.dev
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - valla.it
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-SGantispam-id: dbf3ca0d1de442add43ec7702862ddbb
X-AntiAbuse: ID - dbf3ca0d1de442add43ec7702862ddbb
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xivRn-00000002KUr-2egr-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none

The imx_rproc driver is currently the only one that uses blocking
mailboxes for remoteproc inter-processor communication. This is fine
for current usecases (i.e., mainly rpmsg), but blocks the introduction
of others (e.g.: virtio-can over remoteproc) that expect their kick
operations not to sleep.

Since the generic i.MX MU already transmits a single u32 per transfer,
align its interface to the omap mailbox driver and transmit and receive
plain u32 values instead of pointers to them. This allows hassle-free
non-blocking operation of the imx_rproc driver without the need to
introduce additional overhead to manage in-flight memory.

An *alternative approach* would be to add an optional mbox_send_u32()
- or even a generic mbox_send_value(size, val) - method for mailbox
controllers and use that for both the imx and omap cases. That would
probably be cleaner, and avoid the 0xFFFFFFFF / MBOX_NO_MSG collision
on 32-bit platforms mentioned in patch 1, at the cost of an additional
API. Let me know if someone (including the TI team) has a preference
here.

Note that patch 2 was submitted with the same goal - but a different
solution - as part of [1]; since then I decided to rework the mailbox
side of things instead of doing allocation in the kick path and thus
sent it as (this) separate series.

Best regards,
Francesco

[1] https://lore.kernel.org/linux-remoteproc/20261102-remoteproc_virtio_map-v2-9-26b300e01c62@valla.it/

Signed-off-by: Francesco Valla <francesco@valla.it>
---
Francesco Valla (2):
      mailbox: imx: pass u32 messages by value on generic MU channels
      remoteproc: imx_rproc: always use non-blocking mailboxes

 drivers/mailbox/imx-mailbox.c             | 18 ++++++--
 drivers/media/platform/amphion/vpu_mbox.c |  9 ++--
 drivers/remoteproc/imx_dsp_rproc.c        | 10 ++---
 drivers/remoteproc/imx_rproc.c            | 70 +++++++++----------------------
 drivers/remoteproc/imx_rproc.h            |  1 -
 include/linux/mailbox/imx-mailbox.h       | 37 ++++++++++++++++
 6 files changed, 79 insertions(+), 66 deletions(-)
---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20261230-imx-mailbox-byvalue-71a46c676c46

Best regards,
--  
Francesco Valla <francesco@valla.it>

