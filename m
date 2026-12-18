Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.61
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797558932;
	b=5V8lEdsYsIsx7KC0tlLhurosLCPS5GB/qUiEpWOmFj3wMzwPLIxJ7r6CqwPCkb5F6eyz
	 8NUxpb4xkw+GirMmg33cHaR+ByKB62fExoIEbSeSwsemr0cQSev+5vsdlW9Fg/ro+w+Bl
	 f0Baua8JvrNT6DlrA8FB7Twsgx9gEBmwCcanHg5Dn32Ftzkjkhc3l+hMUHKqn0tZqbKM2
	 5ADqKe0fwJjrWeBVcFJZ1imPCk+gp32cdO53+QIK8mjW4BhRMw6GMdaHS0N8iIs237K/O
	 /0jTF+ZJ5WFUhTa3nXAcvD3ZyPY4P6OXWx8P0Ks2RMVWf+hTvPobtJgn3cZ3xYVv8xA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797558932;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Subject:Date:
	 Message-Id:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-ClientProxiedBy:
	 MIME-Version:X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:
	 client-request-id:request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=kGhtL0yBrhR5CaNRLtjmjmbWtyGngLrybN0drHWqoKE=;
	b=o6X1rRtZdAwgY3nuv8UrwWi6T5NmEFLGxF00WAZZ3qiIEpu0fCF30t7TZA16d6ACglZ+
	 UKBireMpGDmwUQZK4XMluB13uASUHEbPwW9vsrU5VPESJBW2aBfL2SLIspH6VUfaOV73w
	 pvvAkNw+uAsuOn8YWciEIp3Wrf5AEFipS2Q41fbem9Oi5x/IZHAQCQNGkic6ITILviGWX
	 1LX2vJuY/XOAS1QHwWfbCJSd7KD6PJ5QkY1STqTmJsB18zv3QusRlY/d/tM/TQl9f9FyY
	 hR0zr5VSo1IaFDEpvHgkEFxsZAPhoS0CBCDhtiPRALV1GqnpJ91ZsjIPcHTL9ut5awA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=QNcIbwnf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.61
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011061.outbound.protection.outlook.com [40.107.130.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E94A6606A31D
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 01:55:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E94A6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=QNcIbwnf
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RgBFfuuC5FQQ2KwZ/iglzRG/qy0frNUJg0OXETz3oJ1khRRAMPkjHteAbYU7PZfx1JENMpYmc+A4ul0f3MgxIwlkR1pxLhxGPuKn3i1iIK/B9jeSra0fyAd7VaM9GbGpmAJG1BB8XHn+EWyGslqIAuZm2v8YEoQENOAjHuxY0FUzm4F1VkXwtN8irhQhZ5wg8kkKXaEoBMqXe8zPC2WzJYIXrYnZS6LLkSq6NJzfkj8qcqU3mVocpVQno5VUCHRQoHL1JIJgETTjjoOTAUckDxpLjG1amuUQCE0whvodFTdwSFmd3oi/HbHqtRppf7CncgBhbVdgj1gXpSTOUIgDyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kGhtL0yBrhR5CaNRLtjmjmbWtyGngLrybN0drHWqoKE=;
 b=yH/1R2WAn0uTNYYARy78RaCKVqPPn7HqxsYX7nDF5o0acYXztf1uNXhYVy37cawynKvZKZjcr2c3NHaxZCgFaHXDptcDF692kUan7LRhL6TuPVWUSly5Yb6Rh3AZMk2O2JGGWhOeCBfathzygSeBSPmNzky95+drfe5FNaUeUm0J1SG3chNxtJlZvc6abIrOMlIBeE3ZzaUUo3wdwUPTgBTfG8ItHOL5mDWKsRgfqJNOIdWrFaAnGnySF6uLf2RLbwCBh26aia23ivzX/7maHlDfNq7sUCYRF1YjWVDzFhHs3xb3pvMBZ5r/XziHEr/1cG7YReAJhZNaqLXTWalKaA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kGhtL0yBrhR5CaNRLtjmjmbWtyGngLrybN0drHWqoKE=;
 b=QNcIbwnfLdG/AqkG2laUTyVMnuWvFt3aONDsk1F7wK9dT5/sT/vA9mHlGnIyYHmtyRYY9k1ML2CDcnV+WRbLblD9iVxhNhVe07SyZPlVsVjWPVkwd3HA8cBO/YZeCpMnTlicUwFpYY0wC2OIcl+rsuBY8To64Tksud/9koBYRJHCA1L2hONd7aPVKKkEMFsKTkt7d0yvSmdKCfaJq/VFkmZL4wL0S7CCVAmnKBp4O1eCeZjXMS35it+8kwPD9EfqpFTWvh68Grqxrt4x1BX9wVTTouj0Dwnn7kqRzKAHS4KtfS46HsN809zKBFDRNVc/npSx9ZHyG4xxDu+Q+d8JUQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DB8PR04MB6667.eurprd04.prod.outlook.com (2603:10a6:10:10e::22)
 by PA4PR04MB7838.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 01:55:27 +0000
Received: from DB8PR04MB6667.eurprd04.prod.outlook.com
 ([fe80::e1b:d361:7aba:6960]) by DB8PR04MB6667.eurprd04.prod.outlook.com
 ([fe80::e1b:d361:7aba:6960%5]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 01:55:27 +0000
From: Guoniu Zhou <guoniu.zhou@oss.nxp.com>
Subject: [PATCH v7 0/6] media: imx8-isi: Add i.MX952 ISI support
Date: Fri, 18 Dec 2026 10:00:46 +0800
Message-Id: <20261218-isi_imx952_v6-v7-0-f745c3c4864d@oss.nxp.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAM6TJGsC/3XMTQ6DIBCG4auYWRfDT4XWVe/RGENxrLMQDDSGx
 nj3ovsu38l8zwYJI2GCttog4kqJgi9hLhW4yfo3MhpKg+RSC8kVKx89zfneyH7VjI/DIJUwjXE
 CymaJOFI+vWdXeqL0CfF78qs+rv+kA2PozAvV9SYbax8hpdrnpXZhhm7f9x813MYgrAAAAA==
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Frank Li <Frank.Li@nxp.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, Guoniu Zhou <guoniu.zhou@oss.nxp.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797559248; l=4135;
 i=guoniu.zhou@oss.nxp.com; s=20250815; h=from:subject:message-id;
 bh=FYxDoZxXiCX/ouCGrGB/yJ1dOuiUygvDOHX8PQPPZJY=;
 b=2SKFyNqcY37rn7UyAbZOqGdCtyapmpNZrFwtXkRb0zLw/Pg2HnbAKuxiz1loU06J9KY1LIPu2
 4V/+e106XVNCxWt98fCHGMEWQ2ACPzjB48vBEAK9KwJJdjKppxCafvh
X-Developer-Key: i=guoniu.zhou@oss.nxp.com; a=ed25519;
 pk=MM+/XICg5S78/gs+f9wtGP6yIvkyjTdZwfaxXeu5rlo=
X-ClientProxiedBy: SG2P153CA0004.APCP153.PROD.OUTLOOK.COM (2603:1096::14) To
 DB8PR04MB6667.eurprd04.prod.outlook.com (2603:10a6:10:10e::22)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DB8PR04MB6667:EE_|PA4PR04MB7838:EE_
X-MS-PublicTrafficType: Email
client-request-id: 7d4fd4e9-10d2-40fa-8796-20e1d456bba4
request-id: 459060ee-cdd9-4289-6d49-08df5ca9fca1
X-MS-Office365-Filtering-Correlation-Id: 459060ee-cdd9-4289-6d49-08df5ca9fca1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|19092799006|23010399003|366016|11063799006|6133799003|261021121427099003|261021123027099003|261009223027099003|3023799007|921020|18002099003|56012099006|261102123227099003|261022075727099003|261022115727099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	IyFJUXeEow0vUMncfLMhhmUCjg2dPvuIsE2ws/jaUdakctYNtK4uaafAkF3rSPxr0AnAa/mHp3WcmbWEi9dWeHWLe/ddIffiwokE2+b9dmrq6qYHaioD70loHriBfRMt2k8IkPW4aUDSD8U3/zUND58bpzTU4BJQ62NSYqr3rk+vcrWgs2WBalouSvE8tjLXqgrVsEwdLhZLu83sYxYtFoVATi3WKEJbei3Cfm5KSK50ngcMAYj2oYElmufaohXMzrIO51Hk0zcLVMlxRgNtpRCtzKwQYruaIFi35iYHR89Mt+2uEk0+CXl3Son86zZ2HiDibshKMY0vxuqhPDkSHlXtb+HfEW5qDV4AUG5J4HX5IbX4UgtXuhyPH/lFE03uvsFFM2P7XoidtnvWbjKa3kCHPnRxHyy/vnJszQq5NuYgE7cGwSeZ1oS96AnxeYTMgy8r2sLHcIWr4EIcFOVcipzpdtUF9Qd1ud4knQ0/li+LZ5HZMgJ4+E2jmA6tvOw1Ei1AqWo3jLLFSnFZXj7PbCI/56wNf+G2c+/+Lh4HNkFNgNQgSPXRcXSHuNrjrjRNGKyEm3GTfZC38k0Song4yTNocgGjb04KYd9a8fV5RBHb3zvJ75EnK7OXAK11oKriRfP0MaIUidAXJeSsea6E3rTaivVvyMpAm7sIIGCc7EM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(19092799006)(23010399003)(366016)(11063799006)(6133799003)(261021121427099003)(261021123027099003)(261009223027099003)(3023799007)(921020)(18002099003)(56012099006)(261102123227099003)(261022075727099003)(261022115727099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UGdORmY3MEFJd0toSmVRWnJuT0hnamlVU0dBajB4ZTNnYU5PYmM3cUFzM3FF?=
 =?utf-8?B?WmhNckFtaFhrTW02eGFOVFVyRStGWWtSdjlPaXhKTVd2dko3MFdEMndlY1lE?=
 =?utf-8?B?TmZFdzBFY3ZMRG8zUmQ0ZDZxczZ2VmdGWHUwcUlESURJaW10TXdjTlJVaFZw?=
 =?utf-8?B?YXVhR21jUzkvSHRpaGkyU2oxdFFWOWkzbUlIbWVEVlQxcCtYeE5NWWh0cUxx?=
 =?utf-8?B?aGxuVzlJRDU0cUVUYVE4YS8xTFhXOWtWVHlvN3c1c2EvY3NwU2F2UjIwai84?=
 =?utf-8?B?c1QzVkxqbVFTWmo3UWQ2cGZMeVNhME9EMm42Rlp1QmFlc2dFa2g5ZGRIdTln?=
 =?utf-8?B?Y3dRdDhSNmZPK0pWV3lKcThYMmdOdUhBL0prZXNSc0xWQU5EbWVQYnhSSENr?=
 =?utf-8?B?eXIwSk1Dc2Erc3g0aFlSRXErMnVQdGtBTjRsSVNaL2Iwa2tpZ2ZWb1pIZ2R2?=
 =?utf-8?B?c3NwUlpxOWNsNkVnSXhvV1BxUWcwaEFoNWRPQWhFbVJ2eGROcEtrWUh4clpI?=
 =?utf-8?B?emhWci9DdDhzeFgxK3daU3F5MFk4cURmVnArdGxEWnFvajhZUC95VTBka09B?=
 =?utf-8?B?eTlGY0lWYmErUzlNSU52NW1OdFlUU0R6N0J4UDJOREFBWWlQS2h6QlNYWVU4?=
 =?utf-8?B?YXlXYlNlcXdBNE5JQzFCbTRmYW5KbWcrcmNvdGx2TkY0ME5uY2FFOHlMR3ZR?=
 =?utf-8?B?RmgyZVNqby8rNG5tYTBJbGpablZXWlZPSTg0Q3BrR3FaTkd3WVgyM1IwNFV0?=
 =?utf-8?B?RXRlMnIwbTUzY0E5b3VRcDRUelg3SS9CaUFIOWE2VS9Mc2g2WDlvRkVHdkpU?=
 =?utf-8?B?NTV0dDk1UG5RY2w2T1FwcmFSeEV0TmQwa3FsTk1nelUwczIvN2FiUjdEc2hm?=
 =?utf-8?B?by9WYVJtQlYreXpVTGJJWVpNZFZ4RFRlTHBLL2ZPSUxaVjllMU9Tby9vQkZO?=
 =?utf-8?B?WXg3SFhueUkwRldBL2dBelBKQmtoMDJ5VkozQXpSbmdsRk83R09FVHlhK2xO?=
 =?utf-8?B?dUNNR3VpcE9XTGV5NDJyT3FIOXdCWlQ1Y2VKKzAxTkJrcWR5R2xsWjFCWEFK?=
 =?utf-8?B?Sk54aE1kQTNjR05JRGlQY1ZtT3BuUlBvSGxpYWlDSTM2RGRsWjh5QzJxNkk5?=
 =?utf-8?B?bTkxQytGSDZVUXFDdGRPYVRLRC9qU1p0VTI2SEtwOFR3MlZCTTJ4ZjRzMDJN?=
 =?utf-8?B?NU52aEhJMitKdnVNK3lCTGNvOXgvclZ2Q3k0MUt2SXJHZVNWNkUrOVJBMWVT?=
 =?utf-8?B?cHl4OVVmaHF0RnZ2eFhOeWMyeUFWN2t5SWc1NkRyNjl6WlhDak93V0dTL0E1?=
 =?utf-8?B?Zk9RZ01jaUhpZnZJTW0rM3pZUU9ML2NJdCttQ01IMzlsR1EvQk1rZ3ZxKzBl?=
 =?utf-8?B?UTZnTUx3bHBUNzdYeTB4TGRGNHJ6NmJldng0U3JlN0hpVVovVjQ1Qm5adExr?=
 =?utf-8?B?VlNmMlVtei9qQUFIYkxNaFFIVS9UemU1OWJPekl5dlA0eTZ1QzhLdGNmOFNu?=
 =?utf-8?B?NSt4N0NaQmdvbVFmd2cxSDBtUG9sMjlCaTc5KzJweDZ4a0RBOFg0Ymo4bmdF?=
 =?utf-8?B?RWg5dG5WWktkMzk3NFJ4d3dYTjRPNFRnbW45VG50MUJYbitDdWZMZmh3c1lW?=
 =?utf-8?B?QXhORXBxYk1PRUJMNVRwY28xS1FHR3doSHpsTVE1U3JSeU4rVkpEU0d3M2Vq?=
 =?utf-8?B?Q2l2SmdYOWlaeFViQWttdDVQdzlZMzVWR3ViajJldWt3UWw0YkVaMTk5SkVv?=
 =?utf-8?B?R0x0Qi9VZWxZOHFXRm9GT01LV0czU2NwQjJvaHhtK1hwc3lFNGV5QWR2c0Uz?=
 =?utf-8?B?a1MrQlhsOFhrbFF2SU12Rkk5WEpwdXZZVDZqdGFOdThrdDVqVmE3RjQwK25C?=
 =?utf-8?B?YjdEdzJqU3RScm5uY0VXWmloOU1rd3JKaS9QZnhJNWFHb1lmTzJsSG9ldXRY?=
 =?utf-8?B?S0pFcHVFNmJSelRhQ3JmcngvUjFqd21ZWlorRG0yQ0Uxd0Z6QmE3bGoxTmdo?=
 =?utf-8?B?S0M5SUl4a2t1NDh2UWg1cWtNbDBiclUzTFpMRlRIcUc5Y2szSG9zRTRjOGZm?=
 =?utf-8?B?dWY0UndWNjBpVFVBTEEzS1pENDRDZ2c5ekkxREtDSk9YbU9RVVZVTFh3Q1hF?=
 =?utf-8?B?MzFXK015Y0lZc0pBSjg0SEJENXA3eG9DckRTM0tadzVXL2w4SmxYaHRGUXNG?=
 =?utf-8?B?S1ZlcTRpekRUQy9qMzI3R0M4V3Q4dDZhR2h6TENiWjRVRE5FRDZUbDJiSVdK?=
 =?utf-8?B?OVhjRVF0NDNiL0Y3ZWs1a0ZJUCtRek9HcGpxVlNQR1RhdEU2UHFzUUpSK3pS?=
 =?utf-8?B?Uy9LSFJOaVA5Sk9sRTZDLzJIaFUrVUdxcVVvKzVNLzlHS05lU2Z2ZTVwMEc2?=
 =?utf-8?Q?I2ejuYNA897S4vRmYQQo19oHCXVjBSwZ5w2IP?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 459060ee-cdd9-4289-6d49-08df5ca9fca1
X-MS-Exchange-CrossTenant-AuthSource: DB8PR04MB6667.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 01:55:27.0115
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZXQ/n2lO+X2e5DSwfYfbLCIY3eFN3lnCugITMWxmXRlu8xEjopgxUqycopsGQUGKf124LTa8cNiBUDb5FoDm4uzr32Vt+nRulji8pPk+6jwZYIX34aYB90U4mKS2b8IR
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR04MB7838

The series adds support for the i.MX952 Image Sensing Interface (ISI),
which is a minor silicon revision of the i.MX95 ISI.

The i.MX952 ISI reuses the i.MX95 ISI core with the same 8-channel
pipeline and 4 pixel link inputs. The key hardware improvement is the
addition of RAW10/12/14 output LSB alignment, which allows the ISI to
output right-aligned RAW data directly, matching the V4L2 format
requirements.

Patches 1-4 from v5 have been applied and are therefore omitted from
this revision.

Signed-off-by: Guoniu Zhou <guoniu.zhou@oss.nxp.com>
---
Changes in v7:
- Clarify RAW14 handling and RAW16 passthrough (Laurent).
- Rename the RAW output helper to isi_out_raw_default_msb(), document its
  default alignment semantics, and update its callers (Laurent).
- Restore the i.MX952 platform support and RAW output alignment patches
  as separate patches after they were inadvertently squashed in v6.
  Keep Laurent's Reviewed-by only on the platform support patch, which he
  reviewed in v5.
- Rebase onto media/next (fd568e1139cc).
- Link to v6: https://lore.kernel.org/r/20261203-isi_imx952_v6-v6-0-ec7be34825aa@oss.nxp.com

Changes in v6:
- Drop the following patches, which have been applied:
  - media: imx8-isi: Reorder mxc_imx95_data to follow mxc_imx93_data
  - media: imx8-isi: Extend output format mask to 7 bits
  - media: imx8-isi: Support mbus_code filtering in format enumeration
  - media: imx8-isi: Reuse mxc_isi_format_enum() in capture format enumeration

- media: imx8-isi: Store native RAW output formats in the format table
  - Update commit message to explain that RAW16 is no longer suitable for
    newer ISI generations, where RAW alignment requirements differ from
    older platforms (Laurent).
  - Squash the former v5 06/11 RAW14 format definition patch into this patch (Laurent).

- media: imx8-isi: Exclude RAW10/12/14 output formats on i.MX95
  - Pass struct mxc_isi_pipe to format lookup helpers instead of pdata (Laurent).
  - Remove the NULL special case for M2M format enumeration and use the
    actual pipe context (Laurent).
  - Rename the format filtering helper to use positive logic (Laurent).
  - Clarify in the commit message that i.MX95 cannot produce V4L2 RAW
    10/12/14 formats because the hardware cannot shift MSB-aligned RAW
    data to LSB alignment (Laurent).

- media: imx8-isi: Select MSB-aligned RAW input from pixel link on i.MX95
  - Move this patch after the i.MX95 RAW format exclusion patch (Laurent).
  - Drop the isi_raw_in_msb() helper and inline the platform check (Laurent).
  - Shorten the code comment (Laurent).

- media: dt-bindings: nxp,imx8-isi: Add i.MX952 ISI compatible string
  - No changes

- media: imx8-isi: Add i.MX952 ISI support
  - Update register field comments to include i.MX952 support (Laurent)

- Update to latest media/next(0b19af378cd5)
- Collect Review-by tags
- Link to v5: https://lore.kernel.org/r/20261116-isi_imx952-v5-0-46de1d24efd4@oss.nxp.com

---
Guoniu Zhou (6):
      media: imx8-isi: Apply RAW output configuration at runtime
      media: imx8-isi: Exclude RAW10/12/14 output formats on i.MX95
      media: imx8-isi: Select MSB-aligned RAW input from pixel link on i.MX95
      media: dt-bindings: nxp,imx8-isi: Add i.MX952 ISI compatible string
      media: imx8-isi: Add i.MX952 ISI support
      media: imx8-isi: Enable RAW10/12/14 output LSB alignment on i.MX952

 .../devicetree/bindings/media/nxp,imx8-isi.yaml    | 18 +++--
 .../media/platform/nxp/imx8-isi/imx8-isi-core.c    | 13 ++++
 .../media/platform/nxp/imx8-isi/imx8-isi-core.h    |  7 +-
 drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c  | 34 ++++++++-
 drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c |  3 +-
 .../media/platform/nxp/imx8-isi/imx8-isi-regs.h    | 17 ++++-
 .../media/platform/nxp/imx8-isi/imx8-isi-video.c   | 81 ++++++++++++++--------
 7 files changed, 131 insertions(+), 42 deletions(-)
---
base-commit: fd568e1139cc43b39fad1108463d1f7681d82ce2
change-id: 20261203-isi_imx952_v6-0fdd231757c1

Best regards,
-- 
Guoniu Zhou <guoniu.zhou@oss.nxp.com>

