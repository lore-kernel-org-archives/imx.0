Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452548;
	b=D+2rbiHKDQXCXH+DmFvlshRU6dnhTk7Q15ll4bIvW9opt2jBl7YOJxT/gJnUbVtrJrTs
	 3/kHA1XO3nKExIRZzMhZEhyNptJJUGov8Qsrs00lUk2KPRta1IEk38cC6y737dfNFomPv
	 CXaxskQnKoV7Ad8bUiZi8aVFJ71N4y2X9Mmh6BXjcOF8BLJMqKtl/DD9BRuItONCe3IXZ
	 XrNvKGoxk0uCyJ332Y9lyg3MXAqx7aLNmh2BgX2EkYktTDV9vsnRRRlhlwihXfRiq0uXo
	 zJOFQqY+Ub+tiQ/9uEIIvEH+ZP4aLPEU84PAV7UJ0JZ/O2APEtW7yLrM4v+kPFZ/7mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452548;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sE4DeI0lSpH5tMkVBHO6WJ/+IGDpQI5jbKOLVu8mqzs=;
	b=Q3EJt3l+sOgdzzYargTubT9TVCTpDzpYSDKJ+m08MpyoPB3du0slnMEJtBrw9uOSD6li
	 Lwt+odU8t7IkY6VSdVCuv6M2mOubZvkylXg+eRoUh1AjERwja/ByS4CTvtEZS2Qfek0X3
	 mozOynQApD8cSqLieHdkrTH53aq7nVrgzV7AuX1yx0vLefTO94vtUc+iXjLaMpjHPLB/s
	 ktZhPg9j/yiQ1Ew76KkoDCkN5MVSPA3uPkkzOQaBaxnX9PQICxw5isdExXybnwpr/jVY9
	 q/RtbLjoK9AvlokPNywkU+wjYhr0GXffHG0ZFvxda2pxSqsg5lapPlV1eNTUQOIyD+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HsVbai3m;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3832606A322
	for <imx@lists.linux.dev>; Sat,  5 Dec 2026 06:35:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3832606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HsVbai3m
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3282db206d3so8723eec.0
        for <imx@lists.linux.dev>; Fri, 04 Dec 2026 22:35:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452547; x=1797057347; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sE4DeI0lSpH5tMkVBHO6WJ/+IGDpQI5jbKOLVu8mqzs=;
        b=HsVbai3mMdBX0v86tKKBAtD+sWAuNmmfrL69ZProCRW11oy/XnCW50G9/KS258Z7Y1
         msvgPXZ4TD/TBygcuqI1W+nU5z7JB/h26TuCPTBO5DI3HfQ+b/V6sTG/GgzNu943U3vx
         5dxymAnGVQnjhxvHOljBRz16N4YUFBLKurlZMcUFumyymfdjagMiHzw1tHGmEN7zpOR4
         Oxt8nAN7EWl+Nw2U6hZyst8Cz9zeJ+4XvHIpAk6RBo8wrfbCSTbNwJhrmzR1jJDIqZv+
         uZVK+Zi5rPoZIpHsU0Z2J20Ak8Kt2YlRWCAVUeH4dXzRRgrFPSkRTO7AddmYSMOsQrU2
         MOqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452547; x=1797057347;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sE4DeI0lSpH5tMkVBHO6WJ/+IGDpQI5jbKOLVu8mqzs=;
        b=N2R5AJkib+GJRP1y3tRtEoLiNSvbBevCXS8vdipfGNA0AhwYxAMJ5qaIoRE3vVid7W
         fprz0WaRHYebFD3VqSXu7dNh2ma3It42CmVNf+feINgm0QDtqb8XPwBpgIOsOLDbHBMj
         YlnVdot4FfEDA9f5TrKtGW7TFWcGRDFllyrGIpBGYdO0pXgoEk78BhMZb29gRX1InrNf
         sIOtFCNMyLgq7jj2xVWnFFCvS6l5anEqcKM2mBcwiRrpPvHeVVzhTXuHqQkqtAwPeZbU
         zPtPKdwEgnqaU9vxAwDW+MMoUHrjgvpG6ti9YHbp0mGYk1SX/LjVeXCcCYChkv71v3AR
         PfZQ==
X-Forwarded-Encrypted: i=1; AL+hErHAOlHP0Xiih+xc4Co+7F8p7ofTgwpn7yg8H/fOmMWeLVGKo+WJdQqi3+gRl/4QSWdnGH8=@lists.linux.dev
X-Gm-Message-State: AB4q+uEFsYSFbBFEk0xaCR/BRY1aK4K7u/y5yaQsgO/duDRg3RoSmqhc
	UiZElPufaLszLMQ44zhxNF3hyuAQ1c7WaKvZJ04iPNS8SjtXDkyIoEJK
X-Gm-Gg: AZFdTZc/kVnESLYdVHOXxm20VRFerP+OSHryVpvcfqfL8SjBaQ2sQqUnpqgiEtdLGjp
	+s5t8SVD169/HfEXSWnTLndarX2PBxbN/XUKrbkAPNNLJRl/VUA6ww74ciBu1hxxtYoDYPd1ATh
	lSXrDFXnP0xHex49eCPNhR8lETV8h2WrXyaOsSExS9bRAXoLbWPzRbqzblvsQh5vLZpogSkuU6/
	ye6K6BCjj3BkoKCiJtQ7VgIEQJ3XF+hJ3602rtT0nHqbcDxg0DnXnpMuZMLeQuuCKRtG5JjZhP9
	BZzTHKjIPK3bCFoxdrED/Wwrs74CeE6M2D7UYO9DsIZTTRvDlYlcON08NoJnqDYTYNqGL5gsBsv
	y1tFGNlZupywZwrBT/JbAfT5JL9Dc3PHkDeINc34Nq3KREvv0+5Px25eaMlsCEnoi+Fpdu5oIwW
	qj+Ce5U88ZEh7S/jNLlAna1QntKpTKM9HeMRIFjNXibjOB4uoNgJeJ94v4S5cF6wX8LIijjJwtB
	wwMz4F1nZskj21nqCirj9ZeQvuAPNh9Ee2vT4iG2YIpU5Sb66FwJkLcYn2omkQIINBiEeWJWx2O
	QoftPTY0R6BF7KiXJIgLGYnj9dYfBGfETLdqG7OZ5ohOgxG+Ju3zXRtxaasBzFyIgK8=
X-Received: by 2002:a05:7300:d084:b0:369:21a:dcca with SMTP id 5a478bee46e88-387520dbfe2mr4070830eec.10.1796452546997;
        Fri, 04 Dec 2026 22:35:46 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm20884183eec.7.2026.12.04.22.35.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:35:46 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Richard Genoud <richard.genoud@bootlin.com>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: Praneeth Balasubramanian <praneethb2002@gmail.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	imx@lists.linux.dev
Subject: [PATCH 0/4] tty: fix a stack overread and missing locking in serial drivers
Date: Fri,  4 Dec 2026 22:35:32 -0800
Message-Id: <20261205063536.2519566-1-praneethb2002@gmail.com>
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

These 4 patches fix bugs that an LLM-based audit found. The audit checks
code against the rules stated in kernel comments, such as "the caller
must hold this lock" or "drop the reference when done". Each changelog
explains the rule and the path that breaks it.

The patches are independent of each other, and each one can be applied
on its own. They are against next-20261204 and also apply to mainline
(007722b8211f).

None of them was runtime-tested. There is no reproducer, and I do not
have the hardware. Each one builds without new warnings with W=1, and
checkpatch.pl is clean. Details are below the --- of each patch.

Tools: GLM-5.3 drafted the fixes and changelogs. Claude Opus 5.5 checked
each one against the source and rewrote parts where needed. I reviewed
every patch.

Praneeth Balasubramanian (4):
  tty: hvsi: fix stack overread in hvsi_version_respond()
  serial: men_z135_uart: do not release an unrequested memory region
  tty: atmel_serial: take the port lock in console write
  mxser: take termios_rwsem in mxser_set_serial_info()

 drivers/tty/hvc/hvsi.c             |  7 +++++--
 drivers/tty/mxser.c                |  1 +
 drivers/tty/serial/atmel_serial.c  | 15 ++++++++++++---
 drivers/tty/serial/men_z135_uart.c |  7 +++++--
 4 files changed, 23 insertions(+), 7 deletions(-)


base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.25.1

