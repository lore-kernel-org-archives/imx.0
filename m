Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200116;
	b=Un26phEeG94TS15TM3JHoQYXTR4ELAfSk+DkUFID7CTxF8DNuxTui1+H+fGmdUwH8vew
	 BFA37neJZO95ZikIhS+9aiqVxdvYVQB4Ch/hW+VQ8htJ6RnX9ejjR03F+P1xKNVasejkm
	 ad8qfi13/VYY7LkkAfgyt5rsNqjAKDzw1dnUK8iFXyGRKpsnQl40KEbFG+7NZpMKAZtBP
	 APh4s6SwTQFUpoeqashdb1c3UtFqFheLma8KVfrolNpSAFh/hBh54cuINRG/nfQMDemRC
	 SGae9MeTK1jc59pJPEBLubukNmFmg2BO32ezmg6JPKUQBrHciR9P6OM9InWz6pz+/1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=31zPv5AiZEBECp06D8Qc76nA+WB9Yx0GCyZMlb5MX/U=;
	b=2F1P/8Uu+3w2j8GbEe86W3OWoyOIOyPTCdP+X9sSHEbaZVoa6uWM9ndAqstmpo1PeCZ+
	 3otVXm9Wd5ZvyqyNfsP6mIsMGbLjFQd5vyswV8ameFEz8EqYfWlvfO2MlNZGGmXMZPAXX
	 Jw0jO5GULZ+pZUj3DvXLXNcm14OPKzHAugXKeLc0Wl1f5QBzCy6e1PDJM7EG3nD0rhoGa
	 jyUy2alncJjh3CeB4BlLth4UC9CLY6kuZOP8Ihl/zuU9bYBJcPv1GWamgGt843qM+vNsn
	 oC7KLqzN1BE5N7UeORvbTtXAalH22VudnNOm2bvtof1JRdCv1EKep9NBPhEOaIWutxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rj6bRupy;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 934F6606A323
	for <imx@lists.linux.dev>; Wed,  2 Dec 2026 08:28:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 934F6606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rj6bRupy
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-14394530ec6so8549344c88.1
        for <imx@lists.linux.dev>; Wed, 02 Dec 2026 00:28:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796200115; x=1796804915; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=31zPv5AiZEBECp06D8Qc76nA+WB9Yx0GCyZMlb5MX/U=;
        b=rj6bRupy8HkXtYaCdHRSBkemT89Qw8KtqXjfDQQjuHtursYbFTXWIeTM/LaWXRY5UO
         m58O+L9OgFjHGnS+CNKfAELMciFLf5D01nEewAPzA5I37UU6EWzlp91X6taRv3kZ//Ls
         EAZFGm8bZk3lMjbmAbKplLOnMRrhgXht83OLr5wtbW1E34g/hQTOmct/bzmawrWW8qql
         JGeEy/teAY3O9/KTWRbn3dkDj4g3PgjOj7PyGQjCyJVfUC1I+92A9cdOWhoDIWipISrP
         RomvL6kxXEg5PfXPCuR66dfJHuijKlQ6C6kmHT2s8DtROa0N5qMpo6PuIWSnMvcPUfrL
         15RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796200115; x=1796804915;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=31zPv5AiZEBECp06D8Qc76nA+WB9Yx0GCyZMlb5MX/U=;
        b=F3yIabOj+7TfbkSNlWf9Zu/CN63b48hbeLzaGc9HbFf4yreuzfYnKALzIjtfFaYRA1
         fsyVsx8wVrUVwAV29sJHUWDEvtEsOF3xRnYpDa5+poknqyrOVE6SWYRHE+QNxonwUG+4
         vvtstnM7TJ4FJ27H0kat8fVFEZfzQVu3bTHzmaOcF35O8oIHVdcGtgiP9gWcpZn2C8j/
         epzcFRLODMbGNPIo88IzlPs1EuTyBdkQ1caM85xVkIno3+bTppoE+8hUGXizc5htBqLw
         d0nZ7WeS8SBbL6F4fHCUkMUh0+pps63YBvikTIVScV/+mQZNoHJLGJRwnCwAEFiljEA7
         Bfgw==
X-Forwarded-Encrypted: i=1; AL+hErG6KLQppAHf2nA2B3eOI9/c6WmsJEtohdHK4kM4WY9iOSxGBEYqLp8J42l/zrJK6MFu6qQ=@lists.linux.dev
X-Gm-Message-State: APuU4Z9wjYPp87MuFgy3+znly5kCAjNhUQonqHY87VMpPBJpSAS/+4yi
	DbUpJ7Ods9siO3M2sscs70ojoXP6D2RbuYmmX5WCIA/HX5Da41yqFVJA
X-Gm-Gg: AZFdTZdme3IJ5joZSUsPcs9WlQqeVsrZqHXTD3aQP7LL9YaGscuQpTJkoshpMZi7/b4
	Xacx1+fkl0Eds0yXEWxb3k1AeBPYx9n4x7IYFVshkoTAo0BwhTwJdwXXWzlWdeLKu/pGnep1CgG
	blevRiudtpo+WLjsqvS1iNc3PTcl0dTgljMtKz9ZcJVf6vwGZ7nqEo8ZMPVt6vygkxeaE0Eh9nH
	PZ+Rtjm59W5fRv9T86fJMX0SWeHKaa5zMT3LExnfaW9F4SUTff0cIBRT4D6UoPWSpEpOjxyKR78
	KNVW3Csy7Z5Ut2wEtr97biOzy6lpZKMxdBSXOs153MRVQfbOtyZ4OpaLV2qJps79ArvOYC+Y1L8
	KJHTsnLVVrVKfvY1i7x7BXO0pTv16gibvN0/cZPsyAtkdoS0wxaLQPIvnubTeh9/S/E9B+0P/8C
	EaAItTQq1eERNl9q7OaRUAAy1rfXq3Kt6wbFvszaMZw4scsjTZIgtfQBcloHhEoxTGZnmtqsP3H
	uwlMtx3C3aUEIlMnDRl/NndY0k/IIxmMuQHt/doLlFAV7reAOaEaeS5xIwYuyevFvV9daodzjkF
	pt6so4KY7HXUWzRZ5YpL92NhSy8vbNdYl7qGhxkJDKYBfXZIptbqvpPU+LWM/sKk
X-Received: by 2002:a05:701b:42d4:20b0:15c:1679:1cc7 with SMTP id a92af1059eb24-1b556903393mr41283480c88.37.1796200114499;
        Wed, 02 Dec 2026 00:28:34 -0800 (PST)
Received: from prasanth.alps.lineo.co.jp (vpn1.lineo.co.jp. [203.141.200.204])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55681301asm91558185c88.8.2026.12.02.00.28.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:28:34 -0800 (PST)
From: Prasanth R <ragaprasanth@gmail.com>
To: Peter Chen <peter.chen@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	linux-usb@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Prasanth R <ragaprasanth@gmail.com>
Subject: [PATCH] usb: chipidea: ci_hdrc_imx: link to usbmisc to fix NULL deref on unbind
Date: Wed,  2 Dec 2026 17:28:20 +0900
Message-Id: <20261202082820.3764321-1-ragaprasanth@gmail.com>
X-Mailer: git-send-email 2.34.1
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

ci_hdrc_imx uses the usbmisc driver data in suspend and resume, but
nothing keeps usbmisc bound. After usbmisc is unbound, its driver data
is NULL and the next resume crashes. On the i.MX6Q SABRE-SD, with the
USB host port runtime suspended:

  echo 2184800.usbmisc > /sys/bus/platform/drivers/usbmisc_imx/unbind
  echo 2184200.usb > /sys/bus/platform/drivers/imx_usb/unbind

  BUG: KASAN: null-ptr-deref in imx_usbmisc_resume+0x34/0x2b4
  Read of size 4 at addr 0000000c

Add a device link from the controller to usbmisc, so unbinding usbmisc
unbinds the controller first.

Fixes: e14db48dfcf3 ("usb: chipidea: imx: add runtime power management support")

Signed-off-by: Prasanth R <prasanth.r@lineo.co.jp>
---
Tested on the i.MX6Q SABRE-SD with KASAN: no crash after the fix,
and both USB ports bind again after usbmisc is bound again.
Suspend to RAM and resume still work.

I used an AI assistant (Claude) to find this and write the change.

 drivers/usb/chipidea/ci_hdrc_imx.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/usb/chipidea/ci_hdrc_imx.c b/drivers/usb/chipidea/ci_hdrc_imx.c
index 282314eea..af5485e1d 100644
--- a/drivers/usb/chipidea/ci_hdrc_imx.c
+++ b/drivers/usb/chipidea/ci_hdrc_imx.c
@@ -170,6 +170,12 @@ static struct imx_usbmisc_data *usbmisc_get_init_data(struct device *dev)
 	}
 	data->dev = &misc_pdev->dev;
 
+	/* Keep usbmisc bound while this controller uses it */
+	if (!device_link_add(dev, &misc_pdev->dev, DL_FLAG_AUTOREMOVE_CONSUMER)) {
+		put_device(&misc_pdev->dev);
+		return ERR_PTR(-EINVAL);
+	}
+
 	/*
 	 * Check the various over current related properties. If over current
 	 * detection is disabled we're not interested in the polarity.
-- 
2.34.1

