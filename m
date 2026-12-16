Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797460770;
	b=Nr9PoDE+OiUZHvET3a3xdFdCcWXqFAhL/BnLwThdA8z6EHAXcHjYkJXQqA7rxUzNy/LT
	 TWN5x5l9yer82l2Ucqt5u1OIoZFrERyQ7vzpINVzI7Fk086dZeRbE5MuDqJcIiVgOWxF1
	 zuWV6tcUCWVuyLo5IfsPqjuCN8OOn8CJz6+ZEFOrXumYlwwSCHfFiUeKJkp9y60wububD
	 E1t6JXK6pV0RXboVa8YbC3LVY/z3ItpZ7955etfz6s9EY/V2+5Q0jNUBKO5+GGwfrI9GL
	 cXmf4ZKIk9deFb6tSsolrmPnEnaxjYGBOMQ7krEp0LjTO1mmuJmxjnAszeF4xEK0+8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460770;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=B58EKuqykivisRRyTZEB8agvQDDKlSZN580ICys0Lws=;
	b=lblK6J5B5kHUQqhECrANHeuNUPkrt6FBUyTk6LNFVEEYY9DZ0FN/BwxsOJ9n4ZsFBQev
	 CPmfM391RYAJ/KjZjqLQoeyEbAAaQ7nRipB9G8Ff1DiDPQ62ig2f8oqxxOQl0BIG7pnuf
	 GSCGPoCBa6ez/k6PmY7l5Euz9HJukAjc/SR+MZbiRmUTrYPncGoUA14/8qY+gu4jEThoC
	 X1BisS6p+qRslB3ietShFU4GFfk1oaW/zAL/4wZaiFmMkL/0gBrKWYM7A609+gVG6Yb/u
	 y1TgR8zB4+J31cPI8pW4P5mWHTzwBg8SlG1gxpxq75SWKihyiK+Vak3e9m+2thj3pwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=li1SD4UT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.59
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012059.outbound.protection.outlook.com [52.101.66.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC1EF606A685
	for <imx@lists.linux.dev>; Wed, 16 Dec 2026 22:39:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC1EF606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=li1SD4UT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JYxB8++AJba3MzLBlof/sWEYiwCzb1UWPpfVZqepLoo49ltNPEw938HJj+Uq4CDA3OJ7IgVcIt7L0JTRVyp2KtvT3gKWBqrpyBOyIZ1rx6K7oQd7LtQYh9YltqfTeqJQXq5IbICwdaztzB16lpaEBXlmmTGPcfXlyPvvDnNvHNvfvE6fgEE6fAxOTa5m2R81NjnPOqphj9XHMb4gcq3uAcbWD1LKxZLszLGqm3kzJijfcN0cVKtm4HQy/rBg8uPoqYhpqotswPr3WgfUJACg9cYBpg7laKDTx9TAcBgSzDnSCTr1uxsT6bjUEuhoIg/k+4zLzowFgpoh4cv0X5NmNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=B58EKuqykivisRRyTZEB8agvQDDKlSZN580ICys0Lws=;
 b=vDZ6ji11APDLpR6BqW0zXfM+dOawWUAHwpuUaVR3nrvvTJufJB/AZu8sU6/NC8svQIxHat3hedJjstkWXPk6nwBX1DS2ReLtL7VxIFBFItoc6k3kYRj4IV3RlcjhpvKoBiZV78Fogkipd0kn9IGg9Ea0brH+Hh4oWF89mSo9PMcz6KAAcW9o0tdYI4IS0XpFzvXVqvgLuQ1TqMMg9sDwgcQZwmohoyLbyjYrzNPy+alG1K6HJQmXFjq09k0OpJaTKdL+jHnU9vCYtOh/2wm/JeIXERlxKB2N6K9upKZN03eXdPB9EQdE91CLq3aXhZFasi8t58R1AwIx+X4THAjgnw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=B58EKuqykivisRRyTZEB8agvQDDKlSZN580ICys0Lws=;
 b=li1SD4UTmpLB9094fhY/LwQWBMxjZcXuKU7K6AwNfwGuyIW0fceXCKn5Scj+Dhs/8DCL1wcIHBli0axN9J67ZgVXOKoXcqaEMZYSATdtdF1H/FRY0w3l7yYGq/w70UqrHS6eafmVuOBufWRRg5UflaWY5ODYvEjtJLBAwFU4lsU3NDdjvb7nO7xucJY02PzcwAvmVRcko9grRCc/eHVAdimrlH43yJmgo00Uj7+jEsNbvo9parJoiXDMNvkELO+OwvxWxSAG4TXR3B29I2CvIqv/NUOJ2A12fwEfVD4YvqejEdzP3qGtE1HxFf7bSMFR2/i5IsPp/2X2YQ4bOxh7gw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com (2603:10a6:20b:23::20)
 by AM9PR04MB8940.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 16 Dec
 2026 22:39:25 +0000
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0]) by AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0%6]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 22:39:25 +0000
From: =?UTF-8?q?=C8=98tefan=20Ghe=C8=9Bu?= <stefan.ghetu@nxp.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>
Cc: Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	Bard Liao <yung-chuan.liao@linux.intel.com>,
	Daniel Baluta <daniel.baluta@nxp.com>,
	Kai Vehmanen <kai.vehmanen@linux.intel.com>,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	linux-sound@vger.kernel.org,
	sound-open-firmware@alsa-project.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?=C8=98tefan=20Ghe=C8=9Bu?= <stefan.ghetu@nxp.com>
Subject: [PATCH 2/3] ASoC: SOF: probes: serialize probe point changes with stream shutdown
Date: Thu, 17 Dec 2026 00:39:10 +0200
Message-ID: <20261216223911.2511883-3-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216223911.2511883-1-stefan.ghetu@nxp.com>
References: <20261216223911.2511883-1-stefan.ghetu@nxp.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR4P281CA0183.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ca::6) To AM6PR04MB4472.eurprd04.prod.outlook.com
 (2603:10a6:20b:23::20)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6PR04MB4472:EE_|AM9PR04MB8940:EE_
X-MS-PublicTrafficType: Email
client-request-id: d0fa0f6c-d2d0-4888-8572-da674da076a8
request-id: 19955937-74b1-4027-15c7-08df5bc56ffb
X-MS-Office365-Filtering-Correlation-Id: 19955937-74b1-4027-15c7-08df5bc56ffb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|19092799006|7416014|23010399003|366016|18002099003|22082099003|10067099003|261022105027099003|261021123027099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261102123227099003|261022075727099003|261022113327099003|261009223027099003|11063799006|5023799004|56012099006|261009221227099003|3023799007;
X-Microsoft-Antispam-Message-Info:
	9T2Ovs8Juv09gjVZQwf7Dp6zo61PzFMd3/MliwU2zcvqSV7zQoq2tviuoBrZ3E9IxQ1WQiM/jk/QbE5StRlroYLPCt2oKtsrJeYz+COloMdiDsCeMhoDQ/6HAY+WuWJEsytS0PlX7T4EkJFZ+yJyWIrbz3anuszEKvBeMOhxZ576JO4zZbJnoQUg+wkjMFov37APRtA3NeYihAhNQPQjwKunryNk/igsy1zzlSnK4xBvNq2LoumMgs4C6Uc3JkCOS6lxZAbDWrcrPG5uZNInV8lNMafoDnqA7hN3yfYMnNXfxoNcYbV1L2fLuWLpXLzWVtYFcVayvLc0QnZKHtqaKS8dk/EA12Nz/G4VC5KSm7vJMzsLJO2y8C2QhZq66Cv6+QfK8nSrIqrfyPVoM/bcK+7dEjyn4xzylnFj8EzfCR5PN9+59SvUITvDuPRN/e3GLK1uoLMCTl2NRFq1tU2NF33RBrWczeNIq4p543alxt26M0IaEHM96yBzZ/ZwWSFAeUD2E+NTIf7I1+TYnZqt7Rpl/b5pVvju+mCOuO6apwacZio1ogNLZ8mN66I3v9MPDskUE3lMidZvU/aBCTy0YI3FVljxrW0K7fbYpnWz1v4IT205gXLggJ4J5oU1/hBcrMYdCWTEKeFD9jtzBnlq5auUCUGlLcMO+PM9hTiTC+I=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(19092799006)(7416014)(23010399003)(366016)(18002099003)(22082099003)(10067099003)(261022105027099003)(261021123027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261102123227099003)(261022075727099003)(261022113327099003)(261009223027099003)(11063799006)(5023799004)(56012099006)(261009221227099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Z2R0ODJEWDFoeWpqbGg1TjdXQURhbU12cHBXYytSQnRaMEFFcTZuOUhqa1Ry?=
 =?utf-8?B?MUZ3VmNGS2lzdHNPR3NSS2VhenJJWlBhMU5WTUFnam5oTjRSSVVKYml0QnBp?=
 =?utf-8?B?THI1R2Q0UkNrdjdqbEg5bmVGdUdockNrUVNuZFBkNGIvR1hQelJ5MTdmWi92?=
 =?utf-8?B?a0RCeW44TmI3VE9GTnIrdTJUK3lWWFVGY2IzSml2alNxSEVLazdkcTk4d1Q5?=
 =?utf-8?B?Z0kyanJKV0xOYUtEalVXRjVVUXdZbk1CcDAwRThNeURtNUZKdmpVNHBLSzdp?=
 =?utf-8?B?WFp1MmtPMncxSkNsN0V4S3g5SitpS0pNK2ZQWkdZTnFuWjFWL0lzanRRdjlI?=
 =?utf-8?B?b3pYQmI4RVAySDA4STFCaG4yZ2VQRThMT0MrZjBSREtMS1hrajhRUHNSd1RK?=
 =?utf-8?B?eDJ4ZzJaTncxV3BtTXA3QVBaeGtkZlc3NnlySUhBSXhJanRNRkhZRGZJNVVG?=
 =?utf-8?B?YTFPZ0ZNS0s3VzJFaUlrR1RvVVNVTStGZzZUVEJWWWFCTkRIRnpWd3lCRmhQ?=
 =?utf-8?B?Y0JXM0E2OURWdzYrbVc3d2ZlSHNwc0Q4SWJZamxQL0k4ZzB3R0sxQTF4NGNw?=
 =?utf-8?B?V3gxSHdBVm5ZOUxPNk9RRS91ZE5pMkJFK0ZTd0ZnUCtlWHRUbkxrRFdOMGNS?=
 =?utf-8?B?RzVjTnJObVA1YXg5dXFsWTJwREVtdW1mZ2ZMb2QrajJoc0Yva2lJU0xDVXVa?=
 =?utf-8?B?L2pQSDhvcSs2UnlLK0krYVQzSjlpY2tVclFLVEhLTlZSaHRaVVhOV2Q4djNz?=
 =?utf-8?B?NGJIakl6L2ExZzJlNnZaZ2dKdUIzbmZiVG1TSS9BbkVUUUk3SGpHSkJueHEz?=
 =?utf-8?B?UUVweW8wZ2g1OHZOWkFBc3RTZEp0Y2NXd21KMVpDdysyYkJIa2Y1MUhpTHFC?=
 =?utf-8?B?TXNTdml4dHVZcVdMT2JQd0gvRFJ3eFpFcUZGU1FZcS9NKzJHd2FkVUFRTFJu?=
 =?utf-8?B?eGJDNVlXZVk5dkVQYUo1b2J6cjMxcVRJWU5ONVl2cU1CeWpDZWhEZm9BNVFl?=
 =?utf-8?B?MVJuZ0NxZDBQa0FLalJYeUorOUJOeDlYcUdIamtkRGc5dmo4WVp0d05oQTMw?=
 =?utf-8?B?TUsxam1UWldPZG92aWdIcXNZcE5aLzBBMXBlOGhxc09yUkUwN1BLNHg0cTlZ?=
 =?utf-8?B?SzNCNGxoSk5uYkdza0M4bzhYTG80NU1IT0w0WWwzUy93S1c0eVg3MWVTMmlw?=
 =?utf-8?B?bWMzTzJPdXQ4NmpTbjN2d0ZsUlBmelF0WjBBS096aHV0ODNhd1hyL0xUWmxM?=
 =?utf-8?B?aUkzSjFtSTJKZ3k1Q2RCY1g3aUsrblQ5OXpTUzZ2REViUCt2MTVYQzNIcFdr?=
 =?utf-8?B?SWdxYWIrVG93d3FhRC96QjRLdDdrdENTQTVWblRUanQ5cVFUbWFmYXlsekRy?=
 =?utf-8?B?NXNaOUd2SEZ0K3ArKy9PTHJ3SEh6N3dqaU1US3hqR2h3bmZTYWxValJZbFll?=
 =?utf-8?B?eUx1MVRMekpRK0dueTJsd2dxbHdiRlIvK2lKRHRsR1FKQm9FVVVMVXZVQlBu?=
 =?utf-8?B?cE1hZkRRcFo3aGRGeTBKcUZzR1RlbXVqL2UwcGQ1N0FsdjRBSXZ4K2ttRDdW?=
 =?utf-8?B?N3RRZG00c2FseXFMNmFhNzBBRnJodE9ub3NOVko0MXBSdUx5cjBGcDdNcFZD?=
 =?utf-8?B?bmpvb2xSQWt0THhKam05NElvaGJ4QU9GdG1yb3RmWUk1YmNJRkMxbkRZV2N6?=
 =?utf-8?B?RFZibDh1SmYyVlp0c2NqSXhhcXFCQVJHd29MQzhPZW9uUWUyTlJLdkR5Zjgv?=
 =?utf-8?B?Tk1hc290bVNCQ1U1NkpOVjVNNWF4NEpuVUZVNzU5QlJYM2V5VVErVUREU24r?=
 =?utf-8?B?MFhwd3JlNkVybVA5b2tXK3lGRzFXa2xSd3Brdk5BWFRDMHhNd2g4RVFCdjNu?=
 =?utf-8?B?LytLNEF5dFk2WVowMTVIcWd4VlJ4bS9QL0lQYTAwNUFKNTV4SEJjY1JrVUJF?=
 =?utf-8?B?QThiNnpDM1JrY2hXOFdRZ2l2Y2ZjQzdOVTJhdkNocUY2dmNRZTRISCt5VHEw?=
 =?utf-8?B?UXhBUWN4WjNIZzN6VnJuaDVpMzZaclUrN2htL1FUZ3VFdTAzQjRCK1pQRGRz?=
 =?utf-8?B?cmpDZk10VVJjalFhUHpyRFYzVG8vejBXREJ2WmhKdkNZbzZMTUprc0ltVE9X?=
 =?utf-8?B?T2JGOWYvck9kNlZOL2dWS09QR2hDTDRmWjZoSFpVZGRYZUhNenJIaytId1hE?=
 =?utf-8?B?SXdYUU9WUW9oR0k3d3Q0SnpVWFQzaEd2cXBjY3ZMOEhwYUcxeUpVMEEyeW8x?=
 =?utf-8?B?eURoQ082SjNtQlRXbU9kTzB6VDBJbUlIWkdEMWlqdU05RUVUVjlsd2dtRjI2?=
 =?utf-8?Q?NY/ybjN5fkmiMqE+yo?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 19955937-74b1-4027-15c7-08df5bc56ffb
X-MS-Exchange-CrossTenant-AuthSource: AM6PR04MB4472.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 22:39:25.6546
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2CQUjAdzDD1s8rafLq63spPv9mRo3yaLQsLi67rgWN8NoWhTq8zeC4QcUMc+8rn1l323Z6o/cUeFynEJFRUDow==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB8940

The probe_points and probe_points_remove debugfs writes check
priv->extractor_stream_tag and then send the points add or remove
IPC. Nothing orders them against sof_probes_compr_shutdown(), which
removes all active points, sends the probe deinit IPC and resets the
tag. A write that runs while the extraction stream is shut down can
pass the tag check and then send its IPC after the probe has been
deinitialized, or leave a point connected that shutdown has already
enumerated and missed.

Add a mutex to struct sof_probes_priv, hold it in shutdown from the
point removal until the tag is reset, and take it in the points read
and both debugfs writes. User input and the read buffer are set up
before the lock is taken, so only the tag check and the IPCs run
under it.

Signed-off-by: Ștefan Ghețu <stefan.ghetu@nxp.com>
Reviewed-by: Peter Ujfalusi <peter.ujfalusi@linux.intel.com>
Reviewed-by: Bard Liao <yung-chuan.liao@linux.intel.com>
Reviewed-by: Daniel Baluta <daniel.baluta@nxp.com>
---
 sound/soc/sof/sof-client-probes.c | 63 +++++++++++++++++++++----------
 sound/soc/sof/sof-client-probes.h |  4 ++
 2 files changed, 47 insertions(+), 20 deletions(-)

diff --git a/sound/soc/sof/sof-client-probes.c b/sound/soc/sof/sof-client-probes.c
index 9a7be4083758..25c001e5e6be 100644
--- a/sound/soc/sof/sof-client-probes.c
+++ b/sound/soc/sof/sof-client-probes.c
@@ -78,6 +78,8 @@ static int sof_probes_compr_shutdown(struct snd_compr_stream *cstream,
 	size_t num_desc;
 	int i, ret;
 
+	mutex_lock(&priv->lock);
+
 	/* disconnect all probe points */
 	ret = ipc->points_info(cdev, &desc, &num_desc,
 			       PROBES_INFO_ACTIVE_PROBES);
@@ -94,14 +96,16 @@ static int sof_probes_compr_shutdown(struct snd_compr_stream *cstream,
 	ret = ipc->deinit(cdev);
 	if (ret < 0)
 		dev_err(dai->dev, "Failed to deinit probe: %d\n", ret);
+	/* the host ring may still be written by firmware if deinit failed */
+	priv->teardown_failed = ret < 0;
 
 	priv->extractor_stream_tag = SOF_PROBES_INVALID_NODE_ID;
+	mutex_unlock(&priv->lock);
+
 	snd_compr_free_pages(cstream);
 
 	ret = ops->shutdown(cdev, cstream, dai);
-
 	sof_client_core_module_put(cdev);
-
 	return ret;
 }
 
@@ -217,15 +221,18 @@ static ssize_t sof_probes_dfs_points_read(struct file *file, char __user *to,
 	char *buf;
 	int i, ret;
 
-	if (priv->extractor_stream_tag == SOF_PROBES_INVALID_NODE_ID) {
-		dev_warn(dev, "no extractor stream running\n");
-		return -ENOENT;
-	}
-
 	buf = kzalloc(PAGE_SIZE, GFP_KERNEL);
 	if (!buf)
 		return -ENOMEM;
 
+	mutex_lock(&priv->lock);
+
+	if (priv->extractor_stream_tag == SOF_PROBES_INVALID_NODE_ID) {
+		dev_warn(dev, "no extractor stream running\n");
+		ret = -ENOENT;
+		goto exit;
+	}
+
 	ret = pm_runtime_resume_and_get(dev);
 	if (ret < 0 && ret != -EACCES) {
 		dev_err_ratelimited(dev, "debugfs read failed to resume %d\n", ret);
@@ -265,6 +272,7 @@ static ssize_t sof_probes_dfs_points_read(struct file *file, char __user *to,
 	pm_runtime_put_autosuspend(dev);
 
 exit:
+	mutex_unlock(&priv->lock);
 	kfree(buf);
 	return ret;
 }
@@ -298,11 +306,6 @@ sof_probes_dfs_points_write(struct file *file, const char __user *from,
 	size_t bytes;
 	int ret;
 
-	if (priv->extractor_stream_tag == SOF_PROBES_INVALID_NODE_ID) {
-		dev_warn(dev, "no extractor stream running\n");
-		return -ENOENT;
-	}
-
 	ret = parse_int_array_user(from, count, (int **)&array);
 	if (ret < 0)
 		return ret;
@@ -316,10 +319,18 @@ sof_probes_dfs_points_write(struct file *file, const char __user *from,
 
 	desc = (struct sof_probe_point_desc *)&array[1];
 
+	mutex_lock(&priv->lock);
+
+	if (priv->extractor_stream_tag == SOF_PROBES_INVALID_NODE_ID) {
+		dev_warn(dev, "no extractor stream running\n");
+		ret = -ENOENT;
+		goto unlock;
+	}
+
 	ret = pm_runtime_resume_and_get(dev);
 	if (ret < 0 && ret != -EACCES) {
 		dev_err_ratelimited(dev, "debugfs write failed to resume %d\n", ret);
-		goto exit;
+		goto unlock;
 	}
 
 	ret = sof_client_boot_dsp(cdev);
@@ -330,6 +341,9 @@ sof_probes_dfs_points_write(struct file *file, const char __user *from,
 	}
 
 	pm_runtime_put_autosuspend(dev);
+
+unlock:
+	mutex_unlock(&priv->lock);
 exit:
 	kfree(array);
 	return ret;
@@ -363,19 +377,22 @@ sof_probes_dfs_points_remove_write(struct file *file, const char __user *from,
 	int ret;
 	u32 *array;
 
-	if (priv->extractor_stream_tag == SOF_PROBES_INVALID_NODE_ID) {
-		dev_warn(dev, "no extractor stream running\n");
-		return -ENOENT;
-	}
-
 	ret = parse_int_array_user(from, count, (int **)&array);
 	if (ret < 0)
 		return ret;
 
+	mutex_lock(&priv->lock);
+
+	if (priv->extractor_stream_tag == SOF_PROBES_INVALID_NODE_ID) {
+		dev_warn(dev, "no extractor stream running\n");
+		ret = -ENOENT;
+		goto unlock;
+	}
+
 	ret = pm_runtime_resume_and_get(dev);
 	if (ret < 0) {
 		dev_err_ratelimited(dev, "debugfs write failed to resume %d\n", ret);
-		goto exit;
+		goto unlock;
 	}
 
 	ret = sof_client_boot_dsp(cdev);
@@ -386,7 +403,9 @@ sof_probes_dfs_points_remove_write(struct file *file, const char __user *from,
 	}
 
 	pm_runtime_put_autosuspend(dev);
-exit:
+
+unlock:
+	mutex_unlock(&priv->lock);
 	kfree(array);
 	return ret;
 }
@@ -465,6 +484,10 @@ static int sof_probes_client_probe(struct auxiliary_device *auxdev,
 
 	priv->host_ops = ops;
 
+	ret = devm_mutex_init(dev, &priv->lock);
+	if (ret)
+		return ret;
+
 	switch (sof_client_get_ipc_type(cdev)) {
 #ifdef CONFIG_SND_SOC_SOF_IPC4
 	case SOF_IPC_TYPE_4:
diff --git a/sound/soc/sof/sof-client-probes.h b/sound/soc/sof/sof-client-probes.h
index 47d0582b8eb8..66469d4fff56 100644
--- a/sound/soc/sof/sof-client-probes.h
+++ b/sound/soc/sof/sof-client-probes.h
@@ -61,7 +61,11 @@ extern const struct sof_probes_ipc_ops ipc4_probe_ops;
 struct sof_probes_priv {
 	struct dentry *dfs_points;
 	struct dentry *dfs_points_remove;
+	/* serializes probe point changes from debugfs with stream shutdown */
+	struct mutex lock;
 	u32 extractor_stream_tag;
+	/* set when PROBE_DEINIT failed: the DSP may still write the host ring */
+	bool teardown_failed;
 	struct snd_soc_card card;
 	void *ipc_priv;
 
-- 
2.53.0

