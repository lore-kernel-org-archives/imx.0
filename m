Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985168;
	b=X+D1nzX5+qja58g2uElWaz9cqZXIaPHkB+zd024tthbc2Ebdb4lK/94A/pE3wyxf7ESK
	 PaHNhFJjT3SGGJM86sWQwkmLE8XI+Kv3Iq+D+zucH3U64oTBeENRh3U+89dcmH/gK3sgP
	 egroNA3ks9mxYRdAEWsLoYyVPrth7Mjc5qQYDn6yw2Js5Jn8o38/pXFdG0X+pc9ti+Z8L
	 3sRRkiAxS8B6YYk6Rn84ROq+qotE+utTA8nASZoHdZ4FyIGZOvQz8lFInDF7FcBTQ6OzJ
	 TyhcfQCO2EVgproI77Hahl3+5Z9bRfqq5THShPiIGvz8aQLpmzMXowUlVzv+EqjX1vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985168;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KWudXOwzrX832H4e4cGmOVqxM5ULkEysiTOqAaRnjWs=;
	b=un3L/0pPIOS5sMclucQhWLRqsTRNOO3OLIKyIk5KBjvRsgVveH0p5m/j9FTT6TqxtXH3
	 TK9S4l93hhLuQZkL89onJfyRIErp5aDgbPovjLrn22X3eOpoyqwbA9ShsTpLqL1/wk+Vg
	 TnMk/DnlNY5VmOuj+PiOo2k0m4HSwbaE84eQmHhfM0V7drtWOxlZO0E/KXYRygazyylq2
	 A779U5nXTuR2U1HiXA3vp/myZUFYdU9zslfG+d0xAlElZWmg6c5fzJVmYlK8Sp6jfjzFQ
	 gyzGq/C8K0mW6t6HwTmL+8zplFrLjk/SnLd4M8a1TTWwKvnRfSlxvapbN1Za+MckxSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cpljrx3v;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Krir9N0Q;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26BCC606A325
	for <imx@lists.linux.dev>; Fri, 11 Dec 2026 10:32:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26BCC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cpljrx3v;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Krir9N0Q
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pSwp3405971
	for <imx@lists.linux.dev>; Fri, 11 Dec 2026 10:32:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=KWudXOwzrX832H4e4cGmOVqxM5ULkEysiTO
	qAaRnjWs=; b=cpljrx3vJ5PyWd1y/nlZ7YYlGRVmHyjEvOYtqe1pju92CRSuJwE
	9s9LEiqk4fjxIaCMUU9h0r0CXxdAHvaF+e3RxJfvXIuis+6YNvDMm7g2mTdRlBWM
	bn4hmHCLBq5UsuQH8skvwjTUxrTXrxPDrO3KX6shS5K9p1a1v0R28JP1p87QjF5v
	hTdmDSE6GM6F4p4E8zmxmQ4qPi9NzwmQV75zdaUcS02DBkpqpQQv2uCgspDkNv8n
	JX5u7T0xzUZeqfYe8VjuSPBzOpRP3G0jpOK6ycXkTru7202DwdrLJERH2PGsCEUe
	LdhMCbE+AwgljVBvpNobfjvUgaLuWBpcuGw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xba4ae-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <imx@lists.linux.dev>; Fri, 11 Dec 2026 10:32:47 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d62b80650so22342111cf.1
        for <imx@lists.linux.dev>; Fri, 11 Dec 2026 02:32:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796985166; x=1797589966; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KWudXOwzrX832H4e4cGmOVqxM5ULkEysiTOqAaRnjWs=;
        b=Krir9N0QvsCmPTxy3zT0tACT5+9tXq+ayZufnqZobJlLwaEuwWwMwAC/KVZ9xpTDje
         GnNFyX4F2j2Bxy2AozrtN7fj2jJmBq71BgMxEEkSl8MdtEs69mbs8VSmVcAZRoZIChFu
         QR2sdLMyey0ThcxL63at2ZSaiw6oQh4EfLpro0wjXHFmMV1QhWy36PRePYziLsv2WieI
         IKoPyvvbziTO7zPbN1/aRaKdAb6jQwCfsp0blA0y3gbs2p9ZE02qB3WhIDgHSqd0QosX
         B37TcHvlwEH2n1ZPmlrRtSG/rchc2wOjkai+HWxvzXhD0tJP/BRLqKA9u4P3aaRTvjSD
         wBlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985166; x=1797589966;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KWudXOwzrX832H4e4cGmOVqxM5ULkEysiTOqAaRnjWs=;
        b=mV4MfJcqMZOJ35pmwJR2dym+bqoRRSZnGtO20FJV1cOvnA0Hr2xZnJDijdJMw0Z3lo
         WJEJxygzuJJNhBt1jtfZSzvUE7p+a/I3XheuNceM1kSUks5S5BrtYbojhHiCeVASG4Ky
         36kJNAmDcRU/WXC2dnhiP/WuH4GtcXhexGMsxWHx1HpdUwQOsnfWLviSLksKVWYwIs8c
         00dC8mPQA7s+7vTA9KbbsK5xc47+MRcyWgNz1vHhLwmkvp7frqfpGZyHXQx6rXSuuvOw
         EHllqfkUD9167AOuC8KNlFFQz/J+yvm6SOd1vfAUQtlRQ3z9zbiskc/BV9oCjaLHXKEq
         XYsA==
X-Gm-Message-State: APuU4Z8TPD7h7nHiijijNzI7e0w1hWo79B3D0QhabKFI6GqmgT68SQdf
	0BKDmtxPIDzwS5UJ+njg5U0HAuANnjypVQ0pgRPQ6ZfKJNuZlYNErjJ4BW/0LwzKorUcjgXNkBb
	rqBYDfoz54HoyWjQWMmjO6i0Qy7G1x6p3M4P2zLBnCMjRZauBTu1PdMg=
X-Gm-Gg: AZFdTZcjpx1snylI+D8hUgzyvkwnEbEPF9Vc5FzTmhiqIlFSeDexVOdeKsxTxuQXZi5
	fKLwOq2R2l1Bcy7nuDxAUgLWKZxaqWfktA+n+P46WlQ4wAwwEfL+02aNR+amS6lk59VL0p3XYGD
	2K9SapUIF0tPThwErxL1Bn8GggSnv8pLvuBFhVC7Nqabn/53jty2og80NUnHyox17LtZHoEzeZ3
	R3Rx8hS55RkWrP8ImzEFmIbwWrhDqCVTFghTM0CbqFBGAaLFCKAl0pW877OAXnjATy8pou/Zjw/
	zfRLN3m35Y/7sDkvJ7Bv376Pi6tP8ezFhQ3EbI2ik9fTBHTETpr3/TbdYoyO2Jx7yXedK1uWNv+
	K5IxiQrU/hd1HqQ39StEjw5nusxxwg3k7DiPnvibm7I2vmUwwefDr701EAZNRA38dZbQKkzW0K8
	zBzw0mAKU63g==
X-Received: by 2002:ac8:598f:0:b0:55e:29cf:65b8 with SMTP id d75a77b69052e-55e99144fcfmr39296811cf.58.1796985165988;
        Fri, 11 Dec 2026 02:32:45 -0800 (PST)
X-Received: by 2002:ac8:598f:0:b0:55e:29cf:65b8 with SMTP id d75a77b69052e-55e99144fcfmr39296441cf.58.1796985165300;
        Fri, 11 Dec 2026 02:32:45 -0800 (PST)
Received: from hackbox.tail37bb1b.ts.net ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34243caccsm4312275f8f.35.2026.12.11.02.32.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:32:44 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: imx@lists.linux.dev, NXP Linux Team <linux-imx@nxp.com>,
        linux-clk@vger.kernel.org,
        Linux Kernel Mailing List <linux-kernel@vger.kernel.org>
Subject: [GIT PULL] clk: imx: Updates for v7.5
Date: Fri, 11 Dec 2026 12:32:38 +0200
Message-ID: <20261211103238.1888385-1-abel.vesa@oss.qualcomm.com>
X-Mailer: git-send-email 2.54.0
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
X-Proofpoint-ORIG-GUID: 1atW9A--Mj12P5v4Y1ttAdqhgzwCeti9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfX33ay6GFS7xoG
 shh1Wmw6iixt8dBnSsZY5re1P0mI8TL/shq3IRIguQY+dxFWobZxWfMfS/9cGbfRAS7+y2Ya0iz
 vWFMpfxOgKC7eOkX3/XUe/Z/ZJko4FMNLXNzv6yld0MyO1VzkBXVpeblJWtjMzm6krj88xCiWpN
 nUEOEiUa3qSYMwQvMWAOhTJ73heC0infK19OhkQhtKwE11y3p/lykG0vcmpbu87T38AGwunkvkt
 2Vqc7HxwL+syLxxnY9KB8AuvQV/v/0XXlOCE62bIhJBJbw5I91kZ/WiJ3rd5O/4qJYCYU0wD57F
 a/kAFLXwaZe7H7E+9ueKG7wLfKUVg9O8hbR8tLlcc7zwvFw4+hVkC5JUE6Qd+7QE7vvTVLtLn3Q
 IK27gw+TK8iq2IWJ3XnJ/RFiO/6xNaNgdc/lkcoRoxRyTMZXBugJsyyDBy+gB/ITRFZe+mison2
 LsJuyzx/FM8hjp2D0KA==
X-Proofpoint-GUID: 1atW9A--Mj12P5v4Y1ttAdqhgzwCeti9
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1bd14f cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=Cb2_Q8YfTQsDjjc_npEA:9 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfXwK6kXgFxtmYf
 pvVFZhsLjVpwhEqLDWqNvq5igejKowIHbu6GmyolcQk6iiFUpUMuLUZ2GfoTZWlDC4zE+B2Oy1E
 wqTx0gEoTeKnXd8/IUvVRphSEgHCigk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110041

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/abelvesa/linux.git/ tags/clk-imx-7.5

for you to fetch changes up to ef22a96a4d7de7d67e91a766f1b47b40f25b1f57:

  clk: imx: imx8ulp: select REGMAP_MMIO (2026-12-05 23:58:51 +0200)

----------------------------------------------------------------
i.MX clock changes for 7.5

- Harden the i.MX8QXP LPCG clock-indices parsing: reject duplicate
  indices, prevent a stack overflow when too many indices are given,
  and return an error if the parent names cannot be read.
- Fix a potential integer overflow in the PLL14xx rate calculation.
- Select REGMAP_MMIO for the i.MX8ULP clock driver.

----------------------------------------------------------------
Abel Vesa (3):
      clk: imx: imx8qxp-lpcg: Reject duplicate clock indices
      clk: imx: imx8qxp-lpcg: Fix stack overflow with too many clock indices
      clk: imx: imx8qxp-lpcg: Return an error if the parent names cannot be read

Florin Pavelescu (1):
      clk: imx: pll14xx: Fix potential integer overflow

Pengpeng Hou (1):
      clk: imx: imx8ulp: select REGMAP_MMIO

 drivers/clk/imx/Kconfig            |  1 +
 drivers/clk/imx/clk-imx8qxp-lpcg.c | 20 +++++++++++++++++++-
 drivers/clk/imx/clk-pll14xx.c      |  2 +-
 3 files changed, 21 insertions(+), 2 deletions(-)
