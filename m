Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797837635;
	b=wYA4VMpCCL94EhUKqUKGYNHI9+G1Ww5puZqneiyLHTav+hsv/dI38c1Zj+mwbIKNqDCi
	 yX0qkfni1CAIQpabbR6CaWRuyhmIQHqT3ExkB+wrgORLwCCtgLaYJnzDSTBZQrLlWm7YN
	 T6iMUYTxS4tP01AhBG+yKNwv78p5bjYzmNrlZMQ+UZ0PX/5B13NG8oEJXtfWNHB6Zhxym
	 IhLQrQEUOqYT1yu5eZyznwvXcXqbyaHWlnB4j/pVjkEriNl5y1ZT5eCt56QBhjOfPtBoS
	 Xv9vNgy144pVd4/wZGZVhVv/84ytDP9q2looGiVwJjoHrlzkgkKBgj0+95GWhVsQnQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797837635;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=PSx5WW6TcxFSmj0WXcryVbkGOs2ID/y3TNhy9WLCFcA=;
	b=4Zt9Dn6gNuOMek15HEHp7Zhnymh6HZwV/dNfl5AOyKtBa9X+6KEzth7N/mnCT66ykpun
	 ipOVWuOkyJ4UAtFweu7kOSiSyDnyUx41oeyvRNejBYL3kTQIjKo2/0FUU1DdD2nkAJHyr
	 xBTtLkjVtzlRpeGY36TjYIBvuhz6+4Sx0spqprLDaS16T4Jxaimcf318AW3wJyLLa5Z73
	 p4+yapFNYFaRFPZvCxmBJlwdwoI2Z87F9X5leDl//nldNHSCMKUnLH24n7p+EYP6RETlg
	 ZuVR8I9bGeiH+WBn0OKlIJ4yJJq1wi0p1rWoOVlM48nWopnAQngbv6jS9Tvgut1II0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=RpPIETWj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.52
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013052.outbound.protection.outlook.com [52.101.72.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA903606A333
	for <imx@lists.linux.dev>; Mon, 21 Dec 2026 07:20:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA903606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=RpPIETWj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Qze/0ah6GEQA5ZewbwhsYjYrTkit/9ZFTh8Iioem9udmI0fiPMq7LYV7L+v15OPj/LbTivX0+zW5R5GOkr3+TWamYMfzCF4gpZiW38JgS2ga7GMliE4lh7URaoJzCaR5/XYogc6h0maIZxybD+OIQubHHC3P/9ie4ruj6IAepaYNgwQBicQo6p2noCo3hnJfCauk9+0O6Fh2Nd+9ODEhTekXwefyldQeuP8JP/u7fQC2Lhk/3XDI8e0g7PjPbEMZxr810Nifgt/1/TYNloe6v2Gk/oY9dRA/aQZYvZwBI1YPG3p6k+7qbkHzXSLS033x17xpB1xkgeykJMt5+q/YXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PSx5WW6TcxFSmj0WXcryVbkGOs2ID/y3TNhy9WLCFcA=;
 b=b+2giqx1HMmmsd/+0m0AU28OhezqHZBXXUg40M/7f0L/SUMDZS7/h2xhkmi7s8K5kD22kZFjaH7Iv+xrZjFIRq4f7k+xdsM/hr/a6oO5Q12U9rcOP/t7IAxaUhMUprpezIGy+aBNoEJR6h2RRYR2OXxAj5TYtNoJWLvBlOcAa0IJh9/IRTf/DaqqoDEyDOLy0I2QTeiUhxrqWBatgC73rEF81aSmJpUWnr6bnBmHTlDuXPI+9MthniSezGcH3G1D5xgWM2O+KK7WOc08Z4B7qHuPOQEVVAvABY0qMWLp8iLefcCQg6fXbGsy8aJkVDdiu39i57HjSY37rRRKzW0Nmw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PSx5WW6TcxFSmj0WXcryVbkGOs2ID/y3TNhy9WLCFcA=;
 b=RpPIETWjs/Sooy0Q2kIZj/lozDr9FRxo3SabJKMPVV78YAOGd0LfOk9klSDDz6OQbhydBvbwj6nuM2+qVmOPF1bU3aMljMgPaDS1GBZRZZJOjvkcaYOM9pS/AhUWSyTotp8HoC6birC9LU4ChLEGqx0khk9OuIqNtSlGbP/W3HnOz9KEk2wR8+v83bR07LWNKs0/7QZTVBRUPWOA5z6CXEHE7+ATdJgS0bgrDkoUjX74NfOSMybjkZywRJFZrUWa+ASce/b5V8CYjLhfQaADQSJkgzLlmy8DdNOeaNpBCDctJVyBlJwe3U1hJ55wySj8PgYJ3E6G6vVjOIJW9k/Ktw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com (2603:10a6:102:2b4::21)
 by AS8PR04MB8436.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 21 Dec
 2026 07:20:30 +0000
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d]) by PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d%3]) with mapi id 15.21.0709.015; Mon, 21 Dec 2026
 07:20:30 +0000
From: Xu Yang <xu.yang_2@oss.nxp.com>
To: Thinh.Nguyen@synopsys.com,
	gregkh@linuxfoundation.org
Cc: Frank.Li@nxp.com,
	s.hauer@pengutronix.de,
	kernel@pengutronix.de,
	festevam@gmail.com,
	linux-usb@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	jun.li@nxp.com,
	advaitd@mechasystems.com
Subject: [PATCH v4] usb: dwc3: wait for the port to leave RxDetect before xHCI reset
Date: Mon, 21 Dec 2026 15:25:44 +0800
Message-Id: <20261221072544.4187664-1-xu.yang_2@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR06CA0239.apcprd06.prod.outlook.com
 (2603:1096:4:c8::22) To PAXPR04MB9422.eurprd04.prod.outlook.com
 (2603:10a6:102:2b4::21)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PAXPR04MB9422:EE_|AS8PR04MB8436:EE_
X-MS-PublicTrafficType: Email
client-request-id: 50b297a2-879d-439e-b96e-92ef9315dc7c
request-id: f4888843-5b1f-4972-549a-08df5f32e4ad
X-MS-Office365-Filtering-Correlation-Id: f4888843-5b1f-4972-549a-08df5f32e4ad
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|366016|23010399003|19092799006|376014|18002099003|10067099003|261102123227099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261028144727099003|261026140227099003|261026121527099003|56012099006|11063799006|4133799003;
X-Microsoft-Antispam-Message-Info:
	lQnUBHIf/QToOwxplBAU9oy9j1Y+YVeSuj66DL1ostDoY6kW+eDzPdGHzQmX4Q3t89D7bN8YO4I9xO729uDR2xVQoMSKBtPUhy3Uli9nmS/83eGVH2kOoW6TsPnZlFr4g+LJNtDWWTUW+XQLTzm8+59dw3owvuuuP6dWvmy7EoiHfjvfXRugCjv9hKSfi91UCBeecwIjiKlxGr1Y2Br+Nq18llbxpoqI3clFxH5hg5G8vBDEOTbSxQuH1o1myR7Et/Q/VrEhTvst8tm8PTCLfSYnBMs7jnCpncrB/ehZ4ZfZIh4VEoBUC/2+mD9jSrcUhvNEyGvWv6YqgTCGow1L8uP3hFjRtPBgHbH0ilrt3DTAjBg9VxNGqNo0ffVkJkdAgpWaDwhF5ojRh9kT02teEPZzEl5npy+zX4HBGHd5BVp4F3CrSUd9Sa7AJUR0JUjAnHvUnLXYxFnbsxa/pGmWp2xIEv5pbVx/B2TAJTOBeZrG+kNpC7jnzhGvTjQAoS/q6M0YZ4PxQ/wVbm3LXRYU/Fa7ugx4VYIdZnHPszByAgym3XuROG7JcRRhcKFUQpbQZNUTA0W5jM6tjkeB/92vvfaNaqDiSMdQ/7T3/hFxyS+e6vTzF2Smh9A8rCuhyQJS
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(366016)(23010399003)(19092799006)(376014)(18002099003)(10067099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026140227099003)(261026121527099003)(56012099006)(11063799006)(4133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?bMeas7SZTH16Dr/a7y4t3HDpsVpZlGZcOcnD3khq0/yLAeeL4TDzCvgkrb4Q?=
 =?us-ascii?Q?2U1xqKeO/zKqANtnAZnLJToE6FYElOMq6XiFytEx4UV88jUPiIRqVhmWRdIa?=
 =?us-ascii?Q?3iFQUbNuQGdf0h1eTq0DRA7vYLjztpSb6K5JSsknbhjkPYmX2LPj1lZ3zP3x?=
 =?us-ascii?Q?x8jK/eLWroQS8aXhNZ6QmItI21DOj5QK3FEjazU24nUqYgSEbE6VcMIQUtbv?=
 =?us-ascii?Q?VhWC+oT34Qjzt6JfZ2+UbmTya0OeMgleDF8AnHochLlEcEcXunfJx5uVh/4D?=
 =?us-ascii?Q?IQF1z7MvRbXWPty8Jsz1B9+ZM7XobVKvGvxhWGqIRdQg9yycDzU6D6mSJ56u?=
 =?us-ascii?Q?NP4VUTD1bESy+FaP5hKvwEhJNxi5fdt8GpLdUtAq/gIbmSHtX2kN2wLpHSNw?=
 =?us-ascii?Q?WIjFgT5Kd1/2WnyPqQN+yP5c3LRr8lm5nL9jBobBQBGe9b0LkTAJQQ6CZ4De?=
 =?us-ascii?Q?iPK9YSf53SF/pF6OQf+7w1WH+X2fAybyL72h3hPtxh6yk70x0wK9CkU/dipW?=
 =?us-ascii?Q?kBhvK1X7rw97OFYJ0y6BmU7Zud3bzbkC0pfp5gevoB0ZuxKWo3TAfYqpTcIX?=
 =?us-ascii?Q?O4XoIElNq7jJebAyxnWYw+06UGASJvPQZ9aJ5c0gW59518qrA/8yuCryNIhv?=
 =?us-ascii?Q?Dly76at9YadGGs4tSHObwBb9M31OgRi+yyCNO/QfoCqiqVOqNo1rToe9rLR6?=
 =?us-ascii?Q?aDHB6oLI3GekukIdqJ3zbf4noVomDE1MEQbxR/O/0MgD9FN2G3FNv1vMGJ91?=
 =?us-ascii?Q?RpplxhO6kel+WYYnIOV7NZfeSmNT/mT0X8Jxk97f6Y2rCI4ZTYv2TeZziGUx?=
 =?us-ascii?Q?Vbo968U5y6s93LkKh6U/rKrlYpf4KWHIQB3P7S/xmaj32lfWusFVQ8SxQzNq?=
 =?us-ascii?Q?8Jr3VH+v+HtVEWVdgyO9s1JE+RfHAtArsRWd3Yi5/GeovB3rvq6NI4kCPkIm?=
 =?us-ascii?Q?5eEk05GoekCnNJxbjwTnHq5ErZfTkFoogO2gXcjoLiZWtHdsUHokvtMZLL5J?=
 =?us-ascii?Q?yVrgcD1D1f8B76YCAQwqt2B7/ARlTBaXNv47UCOXRu8AaKj53nV2a6GdxQFm?=
 =?us-ascii?Q?AsJOXBKM2wngDVhiQTsyTG2LCSav4NWoGeo5voOXKl14ScL2lYxyy+UQT48l?=
 =?us-ascii?Q?/uqRY7WQqcg66wYKqXWZ7uD16dL5wqfagyhE5g6/Al3DvoeRPntncoTWEL0H?=
 =?us-ascii?Q?x+TCD+UtrQxUN9kFE4qy0Yy2j0SPvvgM0mdpuMHrybVtbkNZUsU7jxo7jZ2r?=
 =?us-ascii?Q?1LSO51MajfZ5TvmveJT77socv0NaymBvnh/0em9bnyKGIYirX7mjpRFLpXJv?=
 =?us-ascii?Q?s4/9fC9vEINGnTWYIXvaOdM5aDoLGlLLxXtVB5RZGeIBW/FoGLSpvQo+94Fk?=
 =?us-ascii?Q?HzWmkuuRW1184AAV1R29QFXfCn+8wggczN9G5DTGAy31UP/ISqmLJUbR1yD4?=
 =?us-ascii?Q?vAXm5EM4tLYjZt3NrizmDod9eUSJ3o0IPl6bc3qLK5JNa74KUYOCjSnfcybo?=
 =?us-ascii?Q?uUWG3NOehTnWMmvlga9UWddNrKiaFMuDzuiE7SkFM/dYSUlGzs/eFW8gy5zh?=
 =?us-ascii?Q?oBxuFfkFHpSKo9UrPlwzCTliUTjnU3MbZ2mygLhAh86gqkQY0W9vHQEnLKTy?=
 =?us-ascii?Q?G8z+ROdp0mLm+JdWeSA/m5+0YHYBJiF0kMyWtU/4MtxtkeDRdW1ysDC/Ixn1?=
 =?us-ascii?Q?el2AMK/Nrk+2U3WYWY2FDjQ2PaR5eJBeZdHOaFPSAme0/cfogmTiul3Ad0ZN?=
 =?us-ascii?Q?xlWgi7WzSuN/r2QH7PIQ9s3lPr8ImGgrMW0mUifphejGyOQVgpPg?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f4888843-5b1f-4972-549a-08df5f32e4ad
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9422.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 07:20:30.2050
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pC8X8ghS+OiE9H+7xPgnEjyRMvmDfP0iW0d1TqT+m1y2ePQz9z7epw2ibBF9bt8jI1bx7SVR7biiXCZqLV3onihNIDbbvBE17A3UWQG/KvpDC9KAhZMaHEIsQBBAv7nF
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB8436

From: Xu Yang <xu.yang_2@nxp.com>

When the host controller loses power during system suspend, the port
state is not retained. After power is restored, the port starts in the
Disconnected (RxDetect) state instead of its previous Enabled (U3)
state.

After the controller is switched back to host mode, testing on an i.MX8/9
SoC shows that it takes about 2 ms for the port to leave RxDetect and
enter Polling. If xHCI is reset while the port is still in RxDetect, the
port does not issue a Warm Reset.

This prevents the link from recovering because the USB3 device may
still be in U3. Once the port enters Polling, it sends LFPS.Polling, but
the device does not respond as expected. After three Polling attempts,
each taking about 360 ms (tPollingLFPSTimeout), the controller reports
the device as disconnected.

If xHCI is reset after the port has entered Polling, the port issues a
Warm Reset and the link recovers quickly after the device responds.

Note that the link keep at U3 in system suspend state because the analog
circuit of PHY still remains powered on i.MX8/9 SoCs, while the digital
part of controller and PHY are powered down. Also between the controller
and PHY, there is an isolation module which preserve certain signal states
before they are powered down.

Add a 2 ms delay in dwc3_resume_common() right after PRTCAPDIR is restored
to host, since that's where the issue start. This allows the port to leave
RxDetect so that a Warm Reset can be issued, avoiding an unnecessary device
disconnect during system resume.

Closes: https://lore.kernel.org/linux-usb/CAAPs2HRD0tdyT8sz2phFUQhkSPQ_nx7+GSA=OimAqV4kxcyoeg@mail.gmail.com/
Tested-by: Advait Dhamorikar <advaitd@mechasystems.com>
Signed-off-by: Xu Yang <xu.yang_2@nxp.com>

---
Change in v4:
 - Move fsleep() into dwc3_resume_common()
 - Improve commit message
 - Keep Advait's test as no big change
Changes in v3:
 - Check dwc->xhci_power_lost as suggested by Sashiko AI, it's more
   meaningful than previous check condition.
 - Drop the addition of the needs_full_reinit flag in dwc3-imx8mp.c
 - Use fsleep() as suggested by Frank.
 - Add Advait's tag
Changes in v2:
 - Rebase to latest usb-testing branch
 - Add it to newly added dwc3_xhci_resume_quirk()
---
 drivers/usb/dwc3/core.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
index 46d793d20576..6b8c3d35bbc9 100644
--- a/drivers/usb/dwc3/core.c
+++ b/drivers/usb/dwc3/core.c
@@ -2713,6 +2713,14 @@ static int dwc3_resume_common(struct dwc3 *dwc, pm_message_t msg)
 			if (ret)
 				return ret;
 			dwc3_set_prtcap(dwc, DWC3_GCTL_PRTCAP_HOST, true);
+
+			/*
+			 * Give the usb3 port some time to leave RxDetect before
+			 * the xhci driver issues HCRST so a connected device in
+			 * U3 can receive a warm reset.
+			 */
+			if (dwc->num_usb3_ports)
+				fsleep(2000);
 			break;
 		}
 		/* Restore GUSB2PHYCFG bits that were modified in suspend */
-- 
2.34.1

